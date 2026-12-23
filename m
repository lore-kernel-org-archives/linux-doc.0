Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026362;
	b=1a5IuOh3451fKqyx9QEcDUOTPARdIToy31FtdhdAxHof3yqMB93KaUPwsqoQ3M47cMqy
	 fjWrdGLylHFAAPzq3CPGeqpGiJaVh4xw0uPwz+XASr3kCWN78hutIDWEJ6WnZHQ13aVOI
	 pA7T8AwfRFLHumNM2g0gcIGIaX2Btjri2qO404JPHPTVZuwgMIMrgspmnJPLRdX0skJYR
	 Qfbwmh4hDE4PbWx4w1ahMpRdbkITyiROuIXPCVVoYAom6ShKnQio+wLP6rsEAo8b2CInC
	 tMxsmc4XydbY/97uO0egatJefGDK15wfn9iVCGYH2p016QiB54m5kxwzCvz6S1bnRqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026362;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=nJZipc7fxM+PBGOTmxvGzlenSrblBh6crqe1Wu8VEoM=;
	b=QVSBCbRKDzZchhG+pnWkzELw8Wpp6dOs+mFbjrYCHkFRFZTUOHKvC2ZX5qmokWgfurL0
	 ekGxAdPM9WgtZpZENV+dXlOe1s54gMU/GWRX3qrLhzUs6HpHyvtU7d4Q50ZeeSqn7qO+9
	 JeDgD9vedlpSOczZ7uIbelGeRiGq/QpdULuOy61JUL6lwSdeSGEpNEEk8CkcWdHdlO+C+
	 IE/jhDXjt7BdL147RSkslOqFHSxYmeNZyCvLb63Ykwu+PQDcToZvCGG1Q6oAlaDSbZgt+
	 PN7al5K3yFuMCmh+6dofWXBe5EYKypzS4JFmEYA3oo2fi31lW0qjS+fF8xkthcV6C2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=V+M1rhlF;
	arc=none smtp.remote-ip=203.205.221.173
Received: from out203-205-221-173.mail.qq.com (out203-205-221-173.mail.qq.com [203.205.221.173])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6EF9606A31A
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 11:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6EF9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=V+M1rhlF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798026354; bh=nJZipc7fxM+PBGOTmxvGzlenSrblBh6crqe1Wu8VEoM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V+M1rhlF271+DwvP3bAaZCCx522Smz85p/f/wLSXU4Xt4Y2HvtlP0Da0BH9wUPDT1
	 wL3Uc+62byP5R6pFAE6r5R/887jWv60K4SE6GGfyKbPycvM5RLTCWB7BV/pkAdIiFn
	 AveSQlidhZjoTj4fn0swrhx2Z044jmRjDUKk3Lo0=
Received: from DESKTOP-FHCFD8R.localdomain ([61.185.212.140])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id B6E16E04; Wed, 23 Dec 2026 19:45:46 +0800
X-QQ-mid: xmsmtpt1798026346tywduzh63
Message-ID: <tencent_70B0386FCDB81A70EEE7D20070C4EE059808@qq.com>
X-QQ-XMAILINFO: MC6m07AaSFhrHSyCploRKLVdimUgBPcSH9bYQsoVMjLCWJsqmXgdrk+4lmE5/b
	 o1QoVvl/EM+dofYjxR39isWkOmotqB4OV4iRQ54XqU/UKnuaNeGd/g8mXIodTyOK0wB9LJ/1dBvv
	 2a2i7GalvTTxyTcBMSlFkhpO/6S344/gCaeZ/Pkf7zK1AIqgjtABBAYwg7FO7Ed8J2e45ZS0jBkO
	 rCmL0rnKAddInat99KZxBzX9KI2/jABVHwV6vwhO92+KQ1uDQPkvlq/qCGsbrpsrJTroVQk+GmY0
	 nFnytiK8PEycbcXr3QrjWM9pyk6hPKL7XDAf6RtOFe9O62lM8vVDIJyfuaxVEi1Y59/UNe1lcFGw
	 N3/mnKiwJXqk2Mp1ocg/ySEe1Zq27G5PpPoTkOlEXYVNlofvjhBzgekhVxlMwHQ+lpFFfsUopnw/
	 ZX5/u0HCFQOQ+xPxYb7M+kHGotLBs7kpQ8X9ZQE9Xx8tnvvRff6uM8+kaj0taIYtlIz0FaVg9/mU
	 jzpTp6dFzACCwDmmzpQrRY3/lJjj7Tu5iHGWzPKpG5ttA8dyplMABmqQRjHNNlmawaID4EYVl4Ma
	 NijQtawj1RR5cqLxnf2j/ZVzqVCtT6MDEqziypnYuYfVJ4ZuXcdupLQk0U/9yHQ7A4tYoDeEi1lq
	 bAJW0eRhU15vs6CAHJ0ydCEGKo5xqeQILOCsy7fZBN42iwZ4q9wWlbfH7F4+d4uL/52rd7meFAvv
	 kin0R33qUvZfZoOV9FQEFllRJkp3KRruzfZiF9swcePyOGSjCXoPxj+fqhplPaqnL6uvjOGXIHxT
	 DB48pPRc4X8CFv+hIHIQroaK4uWKHcgFTHIe0pRr130Zn3K96TF8TzJo3Rdeha9/vu1pQtDu58U5
	 H/2XdLrW6uRKIMQFGNtnj+9EC5pcPKhTXaBPt89lX4mLaXZWHIJt9T3yvAOW/hGHGhLGrG0CCBUr
	 aSOO8x6p4IBNX4pFFwElqGn20irjkWVD18xNVbUwj5GyJQbP7dIRNv0ffQreBQ8+pBL0uuyqGegJ
	 BB2itVjiLfZc73DE7l5FCWWcDlAULCmVIZ8qX8OxmWooO8rdWILdy0qwBN0SM3Dd3HeuZxuLlQXw
	 3VESXWPD2Qp7A6ysEh+CIUqJmVTdLEHfx6BfbOZoB5GbvXEyM=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Yi Dongquan <1050663363@qq.com>
To: wy@wyuan.org,
	alexs@kernel.org,
	si.yanteng@linux.dev,
	dzm91@hust.edu.cn,
	corbet@lwn.net,
	linux-doc@vger.kernel.org
Cc: chao.liu@processmission.com
Subject: [PATCH v4 1/4] docs/zh_CN: add eCryptfs encrypted keys translation
Date: Wed, 23 Dec 2026 19:45:40 +0800
X-OQ-MSGID: <20261223114543.3243-1-1050663363@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <tencent_98DCA9A4D3E162DC0F311B70509B0F357209@qq.com>
References: <tencent_98DCA9A4D3E162DC0F311B70509B0F357209@qq.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Yi Dongquan <2206114165@stu.xjtu.edu.cn>

Translate Documentation/security/keys/ecryptfs.rst into Chinese.
Add it to the security keys index.

Update the translation through commit ff348763775e
("doc: Fix acronym "FEKEK" in ecryptfs").

Co-developed-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Yi Dongquan <2206114165@stu.xjtu.edu.cn>
---
 .../zh_CN/security/keys/ecryptfs.rst          | 76 +++++++++++++++++++
 .../zh_CN/security/keys/index.rst             |  2 +-
 2 files changed, 77 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/translations/zh_CN/security/keys/ecryptfs.rst

diff --git a/Documentation/translations/zh_CN/security/keys/ecryptfs.rst b/Documentation/translations/zh_CN/security/keys/ecryptfs.rst
new file mode 100644
index 0000000000000000000000000000000000000000..e3caae7a2822a79745fce935a6568b8dc5e1a50c
--- /dev/null
+++ b/Documentation/translations/zh_CN/security/keys/ecryptfs.rst
@@ -0,0 +1,76 @@
+.. SPDX-License-Identifier: GPL-2.0
+.. include:: ../../disclaimer-zh_CN.rst
+
+:Original: Documentation/security/keys/ecryptfs.rst
+
+===========================
+eCryptfs 文件系统的加密密钥
+===========================
+
+eCryptfs 是一种堆栈式（stacked）文件系统，它使用随机生成的文件
+加密密钥（File Encryption Key，FEK）透明地加密和解密每个文件。
+
+每个 FEK 随后还会由另一个密钥加密。这个用于加密 FEK 的密钥称为
+FEKEK（File Encryption Key Encryption Key，即用于加密文件加密
+密钥的密钥）。该操作既可以在内核空间中完成，也可以在用户空间中
+由名为 ``ecryptfsd`` 的守护进程完成。在前一种情况下，内核
+CryptoAPI 直接使用 FEKEK 加密 FEK；该 FEKEK 根据用户按提示输入的
+口令派生得到。在后一种情况下，``ecryptfsd`` 借助外部库加密 FEK，
+以支持公钥密码学、PKCS#11 和基于 TPM 的操作等其他机制。
+
+eCryptfs 定义了一种名为认证令牌（authentication token）的数据
+结构，用于保存解密 FEK 所需的信息。目前，认证令牌可以存储在
+``user`` 类型的内核密钥中。``ecryptfs-utils`` 软件包提供的用户
+空间工具 ``mount.ecryptfs`` 会将该密钥添加到用户的会话密钥环中。
+
+随着新格式 ``ecryptfs`` 的引入，``encrypted`` 密钥类型得到了扩展，
+以便与 eCryptfs 文件系统配合使用。采用这种新格式时，加密密钥中会
+保存一个认证令牌。该令牌包含一个由内核随机生成、并受上级主密钥
+保护的 FEKEK。
+
+为防范已知明文攻击，通过 ``keyctl print`` 或 ``keyctl pipe`` 命令
+获取的数据块不会包含完整的认证令牌。由于认证令牌的内容是已知的，
+该数据块只包含加密后的 FEKEK。
+
+使用加密密钥能为 eCryptfs 文件系统带来以下好处：管理员可以安全地
+生成挂载所需的密钥；在系统启动时，待 ``trusted`` 密钥解封后，再向
+eCryptfs 提供该挂载密钥，从而确保挂载操作在受控环境中进行。另一个
+优点是，密钥只在内核层以明文形式存在，因此不会暴露于恶意软件的
+威胁之下。
+
+用法::
+
+   keyctl add encrypted name "new ecryptfs key-type:master-key-name keylen" ring
+   keyctl add encrypted name "load hex_blob" ring
+   keyctl update keyid "update key-type:master-key-name"
+
+其中::
+
+	name:= '<16 hexadecimal characters>'
+	key-type:= 'trusted' | 'user'
+	keylen:= 64
+
+``name`` 由 16 个十六进制字符组成；``key-type`` 可以是 ``trusted``
+或 ``user``；``keylen`` 固定为 64。
+
+在 eCryptfs 文件系统中使用加密密钥的示例：
+
+创建一个名为 ``1000100010001000``、长度为 64 字节、格式为
+``ecryptfs`` 的加密密钥，并使用先前加载的用户密钥 ``test`` 保存它::
+
+    $ keyctl add encrypted 1000100010001000 "new ecryptfs user:test 64" @u
+    19184530
+
+    $ keyctl print 19184530
+    ecryptfs user:test 64 490045d4bfe48c99f0d465fbbbb79e7500da954178e2de0697
+    dd85091f5450a0511219e9f7cd70dcd498038181466f78ac8d4c19504fcc72402bfc41c2
+    f253a41b7507ccaa4b2b03fff19a69d1cc0b16e71746473f023a95488b6edfd86f7fdd40
+    9d292e4bacded1258880122dd553a661
+
+    $ keyctl pipe 19184530 > ecryptfs.blob
+
+使用已创建的加密密钥 ``1000100010001000``，将一个 eCryptfs 文件系统
+挂载到 ``/secret`` 目录::
+
+    $ mount -i -t ecryptfs -oecryptfs_sig=1000100010001000,\
+      ecryptfs_cipher=aes,ecryptfs_key_bytes=32 /secret /secret
diff --git a/Documentation/translations/zh_CN/security/keys/index.rst b/Documentation/translations/zh_CN/security/keys/index.rst
index 617e39739b7c0c741e63570a16393e1f0bf929da..e6fa2e582cb6ea2b8dd24c30eafdbf41f09e62ef 100644
--- a/Documentation/translations/zh_CN/security/keys/index.rst
+++ b/Documentation/translations/zh_CN/security/keys/index.rst
@@ -11,9 +11,9 @@
 .. toctree::
    :maxdepth: 1
 
+   ecryptfs
 
 TODOLIST:
 * core
-* ecryptfs
 * request-key
 * trusted-encrypted

