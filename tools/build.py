#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""从 smali 源码构建并签名 CarWake.apk。

依赖：python3、smali（baksmali/smali 的汇编器，需在 PATH 中）、jarsigner（JDK）。
版本号在 tools/make_axml.py 顶部的 versionCode / versionName 中修改。

签名：优先使用环境变量 CARWAKE_KEYSTORE（jks 路径）、CARWAKE_KEY_ALIAS、
CARWAKE_STOREPASS、CARWAKE_KEYPASS；未提供时自动生成一个测试用密钥。
注意：测试密钥签出的 APK 无法覆盖安装正式版（签名不同），需先卸载。
"""
import os, shutil, subprocess, sys, zipfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(ROOT, "build")
ALIAS = os.environ.get("CARWAKE_KEY_ALIAS", "carwake")
STOREPASS = os.environ.get("CARWAKE_STOREPASS", "carwake123")
KEYPASS = os.environ.get("CARWAKE_KEYPASS", STOREPASS)
KEYSTORE = os.environ.get("CARWAKE_KEYSTORE", os.path.join(OUT, "keystore.jks"))


def run(cmd, cwd=None):
    print("+", " ".join(cmd), flush=True)
    subprocess.check_call(cmd, cwd=cwd)


def out_of(script):
    return subprocess.check_output([sys.executable, os.path.join(ROOT, "tools", script)])


def main():
    shutil.rmtree(OUT, ignore_errors=True)
    os.makedirs(OUT)
    unsigned = os.path.join(OUT, "CarWake-unsigned.apk")
    signed = os.path.join(ROOT, "CarWake.apk")

    dex = os.path.join(OUT, "classes.dex")
    run(["smali", "assemble", os.path.join(ROOT, "smali"), "-o", dex])

    apk = zipfile.ZipFile(unsigned, "w", zipfile.ZIP_DEFLATED)
    apk.writestr("AndroidManifest.xml", out_of("make_axml.py"))
    apk.writestr("resources.arsc", out_of("build_arsc.py"))
    apk.write(dex, "classes.dex")
    apk.write(os.path.join(ROOT, "assets", "xposed_init"), "assets/xposed_init")
    apk.close()

    if not os.path.exists(KEYSTORE):
        run(["keytool", "-genkeypair", "-keystore", KEYSTORE, "-alias", ALIAS,
             "-keyalg", "RSA", "-keysize", "2048", "-validity", "10000",
             "-storepass", STOREPASS, "-keypass", KEYPASS,
             "-dname", "CN=CarWake, OU=Eta, O=Eta, L=Hangzhou, ST=Zhejiang, C=CN"])
    run(["jarsigner", "-keystore", KEYSTORE, "-storepass", STOREPASS, "-keypass", KEYPASS,
         "-sigalg", "SHA256withRSA", "-digestalg", "SHA-256",
         "-signedjar", signed, unsigned, ALIAS])
    run(["jarsigner", "-verify", "-certs", signed])
    print("BUILD_OK", signed, os.path.getsize(signed))


if __name__ == "__main__":
    main()
