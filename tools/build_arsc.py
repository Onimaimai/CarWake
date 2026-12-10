#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""构造最小 resources.arsc：包 com.eta.carwake，一个 string-array@xposedscope。
仅含默认配置。构建后用 apktool 反解验证。"""
import struct, sys

PKG_ID = 0x7F
PKG_NAME = "com.eta.carwake"
TYPE_NAME = "array"
ENTRY_NAME = "xposed_scope"
ITEMS = ["com.miui.voiceassist", "com.miui.voicetrigger", "com.miui.carlink", ]

def enc_len(n):
    if n < 0x80:
        return bytes([n])
    return bytes([0x80 | ((n >> 8) & 0x7f), n & 0xff])

def make_pool(strings):
    data = b""
    offs = []
    for s in strings:
        b = s.encode("utf-8")
        offs.append(len(data))
        data += enc_len(len(s)) + enc_len(len(b)) + b + b"\x00"
    while len(data) % 4:
        data += b"\x00"
    header_size = 0x1C
    strings_start = header_size + 4 * len(strings)
    total = strings_start + len(data)
    return (struct.pack("<HHIIIIII", 0x0001, header_size, total, len(strings), 0,
                        0x00000100, strings_start, 0)
            + struct.pack("<%dI" % len(strings), *offs) + data)

global_pool = make_pool(ITEMS)
type_pool = make_pool([TYPE_NAME])
key_pool = make_pool([ENTRY_NAME])

# ---- ResTable_typeSpec：type id=1, 1 个 entry ----
typespec = (struct.pack("<HHI", 0x0202, 16, 20)
            + struct.pack("<BBHI", 1, 0, 0, 1)
            + struct.pack("<I", 0))

# ---- ResTable_type：默认 config(64B 与 aapt 对齐)，entry = complex bag ----
CONFIG_SIZE = 0x40
config = struct.pack("<I", CONFIG_SIZE) + bytes(CONFIG_SIZE - 4)

res_value = lambda idx: struct.pack("<HBBI", 8, 0, 0x03, idx)
# 关键：复杂 entry 的 size 必须含 parent+count 两个 u32 → 8+8=16（aapt 实测）
bag = struct.pack("<HHI", 16, 0x0001, 0)       # entry: size=16, flags=COMPLEX, key.index=0
bag += struct.pack("<II", 0, len(ITEMS))       # parent=0, count
for i in range(len(ITEMS)):
    bag += struct.pack("<I", 0x01000001 + i) + res_value(i)

entry_count = 1
type_header_size = 8 + 12 + CONFIG_SIZE      # header(8)+固定字段id/res0/res1/entryCount/entriesStart(12)+config
entries_start = type_header_size + 4 * entry_count
type_chunk_size = entries_start + len(bag)
type_chunk = (struct.pack("<HHI", 0x0201, type_header_size, type_chunk_size)
              + struct.pack("<BBHII", 1, 0, 0, entry_count, entries_start)
              + config
              + struct.pack("<I", 0)           # 仅一个 entry，偏移 0
              + bag)

# ---- package chunk（header 288 字节）----
pkg_header_size = 0x120
type_strings_off = pkg_header_size
key_strings_off = type_strings_off + len(type_pool)
pkg_size = pkg_header_size + len(type_pool) + len(key_pool) + len(typespec) + len(type_chunk)
pkg = (struct.pack("<HHI", 0x0200, pkg_header_size, pkg_size)
       + struct.pack("<I", PKG_ID)
       + PKG_NAME.encode("utf-16-le").ljust(256, b"\x00")
       + struct.pack("<IIII", type_strings_off, 1, key_strings_off, 1)
       + struct.pack("<I", 0)
       + type_pool + key_pool + typespec + type_chunk)
assert len(pkg) == pkg_size, (len(pkg), pkg_size)

# ---- table 头 ----
table_size = 12 + len(global_pool) + len(pkg)
table = struct.pack("<HHII", 0x0002, 12, table_size, 1) + global_pool + pkg
sys.stdout.buffer.write(table)
