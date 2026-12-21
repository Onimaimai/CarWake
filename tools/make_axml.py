#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""构造二进制 AndroidManifest.xml（RES_XML_TYPE）。构建后用 apktool 反解验证。"""
import struct, sys

ANDROID_NS = "http://schemas.android.com/apk/res/android"
TYPE_STRING = 0x03
TYPE_INT_DEC = 0x10
TYPE_BOOLEAN = 0x12

MODULE_DESCRIPTION = "CarWith投屏时语音唤醒转为车机端小爱(等同点击小爱图标)"

# (ns_is_android, name, value, type)
TYPE_REFERENCE = 0x01

MANIFEST = ("manifest", [
    (False, "package", "com.eta.carwake", TYPE_STRING),
    (True, "versionCode", 121, TYPE_INT_DEC),
    (True, "versionName", "2.20", TYPE_STRING),
], [
    ("uses-sdk", [
        (True, "minSdkVersion", 26, TYPE_INT_DEC),
        (True, "targetSdkVersion", 28, TYPE_INT_DEC),
    ], []),
    ("application", [
        (True, "label", "CarWake", TYPE_STRING),
    ], [
        ("meta-data", [
            (True, "name", "xposedmodule", TYPE_STRING),
            (True, "value", "true", TYPE_STRING),
        ], []),
        ("meta-data", [
            (True, "name", "xposeddescription", TYPE_STRING),
            (True, "value", MODULE_DESCRIPTION, TYPE_STRING),
        ], []),
        ("meta-data", [
            (True, "name", "xposedminversion", TYPE_STRING),
            (True, "value", "93", TYPE_STRING),
        ], []),
        ("meta-data", [
            (True, "name", "xposedscope", TYPE_STRING),
            (True, "resource", "@array/xposed_scope", TYPE_REFERENCE),
        ], []),
        ("activity", [
            (True, "name", "com.eta.carwake.SettingsActivity", TYPE_STRING),
            (True, "label", "CarWake 设置", TYPE_STRING),
            (True, "exported", 1, TYPE_INT_DEC),
        ], [
            ("intent-filter", [], [
                ("action", [
                    (True, "name", "android.intent.action.MAIN", TYPE_STRING),
                ], []),
                ("category", [
                    (True, "name", "android.intent.category.LAUNCHER", TYPE_STRING),
                ], []),
            ]),
        ]),
        # 配置只读出口：carlink 用 ContentResolver.call() 读取设置（绕开私有目录不可读）
        ("provider", [
            (True, "name", "com.eta.carwake.ConfigProvider", TYPE_STRING),
            (True, "authorities", "com.eta.carwake.config", TYPE_STRING),
            (True, "exported", 1, TYPE_INT_DEC),
        ], []),
    ]),
])

pool = []
pool_idx = {}

def intern(s):
    if s not in pool_idx:
        pool_idx[s] = len(pool)
        pool.append(s)

def collect(el):
    tag, attrs, children = el
    intern(tag)
    for (ns, name, value, typ) in attrs:
        intern(name)
    for c in children:
        collect(c)

intern("android")
intern(ANDROID_NS)
collect(MANIFEST)

def encode_u16_len(n):
    # UTF-8 string pool 长度编码：<0x80 单字节，否则 [0x80|(n>>8)&0x7f, n&0xff]
    if n < 0x80:
        return bytes([n])
    return bytes([0x80 | ((n >> 8) & 0x7f), n & 0xff])

def encode_u8_len(n):
    return encode_u16_len(n)

# ---- 字符串池 chunk ----
string_data = b""
offsets = []
for s in pool:
    b = s.encode("utf-8")
    offsets.append(len(string_data))
    string_data += encode_u16_len(len(s)) + encode_u8_len(len(b)) + b + b"\x00"
while len(string_data) % 4 != 0:
    string_data += b"\x00"

header_size = 0x1c
strings_start = header_size + 4 * len(pool)
pool_size = strings_start + len(string_data)
sp = (struct.pack("<HHIIIIII", 0x0001, header_size, pool_size, len(pool), 0, 0x00000100, strings_start, 0)
      + struct.pack("<%dI" % len(pool), *offsets) + string_data)

# ---- XML chunk ----
def res_value(typ, data):
    return struct.pack("<HBBI", 8, 0, typ, data)

SCOPE_ARRAY_RES_ID = 0x7f010000   # array type id=1, entry 0

def attr_bytes(ns, name, value, typ):
    ns_idx = pool_idx[ANDROID_NS] if ns else 0xffffffff
    name_idx = pool_idx[name]
    if typ == TYPE_STRING:
        intern(value)
        raw = pool_idx[value]; data = pool_idx[value]
    elif typ == TYPE_REFERENCE:
        intern(value)
        raw = pool_idx[value]; data = SCOPE_ARRAY_RES_ID
    elif typ == TYPE_INT_DEC:
        intern(str(value))
        raw = pool_idx[str(value)]; data = value
    elif typ == TYPE_BOOLEAN:
        lit = "true" if value else "false"
        intern(lit)
        raw = pool_idx[lit]; data = 0xffffffff if value else 0
    else:
        raise ValueError(typ)
    return struct.pack("<III", ns_idx, name_idx, raw) + res_value(typ, data)

def start_element(el, line):
    tag, attrs, children = el
    # 按 android 属性 id 升序输出：部分 ROM 的 PackageParser 用二分查找属性，
    # 只在有序时会取到 exported 等布尔属性（无序时静默拿默认值 false）。
    ordered = sorted(attrs, key=lambda a: ATTR_IDS.get(a[1], 0x7fffffff))
    attr_part = b"".join(attr_bytes(*a) for a in ordered)
    size = 8 + 8 + 20 + len(attr_part)
    header = struct.pack("<HHI", 0x0102, 0x10, size)
    node = struct.pack("<II", line, 0xffffffff)                       # lineNumber, comment
    ext = struct.pack("<IIHHHHHH", 0xffffffff, pool_idx[tag],        # ns, name
                      0x14, 0x14, len(attrs), 0, 0, 0)
    return header + node + ext + attr_part

def end_element(el, line):
    header = struct.pack("<HHI", 0x0103, 0x10, 0x18)
    return header + struct.pack("<IIII", line, 0xffffffff, 0xffffffff, pool_idx[el[0]])

def emit(el, lh):
    lh[0] += 1
    out = start_element(el, lh[0])
    for c in el[2]:
        out += emit(c, lh)
    out += end_element(el, lh[0])
    return out

# collect() 先于属性字符串 intern；需要在构建前把属性值也丢进池，保证 sp 的 offsets 一致。
# 做法：先完整跑一遍 "预发射" intern 所有值。
def intern_values(el):
    for (ns, name, value, typ) in el[1]:
        intern(str(value))
    for c in el[2]:
        intern_values(c)
intern_values(MANIFEST)
# 值加入后重新生成字符串池
string_data = b""
offsets = []
for s in pool:
    b = s.encode("utf-8")
    offsets.append(len(string_data))
    string_data += encode_u16_len(len(s)) + encode_u8_len(len(b)) + b + b"\x00"
while len(string_data) % 4 != 0:
    string_data += b"\x00"
strings_start = header_size + 4 * len(pool)
pool_size = strings_start + len(string_data)
sp = (struct.pack("<HHIIIIII", 0x0001, header_size, pool_size, len(pool), 0, 0x00000100, strings_start, 0)
      + struct.pack("<%dI" % len(pool), *offsets) + string_data)

# ---- 资源映射 chunk（按字符串池索引给 android 属性名配上 attr id）----
ATTR_IDS = {
    "name": 0x01010003,
    "label": 0x01010001,
    "value": 0x01010024,
    "resource": 0x01010025,
    "versionCode": 0x0101021b,
    "versionName": 0x0101021c,
    "minSdkVersion": 0x0101020c,
    "targetSdkVersion": 0x01010270,
    "exported": 0x01010010,
    "authorities": 0x01010018,
}
res_ids = [ATTR_IDS.get(s, 0) for s in pool]
resmap = struct.pack("<HHI", 0x0180, 8, 8 + 4 * len(res_ids)) + struct.pack("<%dI" % len(res_ids), *res_ids)

lh = [1]
start_ns = (struct.pack("<HHI", 0x0100, 0x10, 0x18)
            + struct.pack("<IIII", 1, 0xffffffff, pool_idx["android"], pool_idx[ANDROID_NS]))
body = emit(MANIFEST, lh)
end_ns = (struct.pack("<HHI", 0x0101, 0x10, 0x18)
          + struct.pack("<IIII", lh[0], 0xffffffff, pool_idx["android"], pool_idx[ANDROID_NS]))

total = 8 + len(sp) + len(resmap) + len(start_ns) + len(body) + len(end_ns)
data = struct.pack("<HHI", 0x0003, 8, total) + sp + resmap + start_ns + body + end_ns
assert len(data) == total, (len(data), total)
sys.stdout.buffer.write(data)
