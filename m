Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.190
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838236;
	b=nyQ6Vbx12Ht+sEkERRa+WqmI5sD0l3d/raVQWCHxexS2DjBt3Tk+Gqvyf7mVAm2hWQyq
	 llhXccbep/44Bj19aF/Iut7zzjuWqNz8Nxc83ef+56FrGPj9rwHt/nZ7WlKnSIgvacwmE
	 kEXtu7WCip8XFayqCNfx+ON4BAIn9UFo7h7t/OdoKcq9hFrwh7Ck9ySi41BLIkmEmlatr
	 V8KOzm9jIiTe8IkrYHlavdbIFIJkCr1m1QXH+hwSKh8FjvFaLJi7oJwDKtOuUtBhYk/jE
	 oCPTLsBKv9P/3uHUES5cbWvyzg4GXFfdDjVdWt7xFTWBYKw919NWdZHiZdrlib+aKrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838236;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=eD0xj83XND3QKtDk0qrSO6wflmfDdiuNjxS3bA9jdrA=;
	b=jpqH0+eausYUbPJKMuaeBOiSv4f72rO2uQoKORQSTc9f5R9mna2G6DW4HnczjDw93c1t
	 z+478yyY1guZCW+BsADrGBr9gdlWkl75/aWBqGvfMLcMUtYizC137MtVO4SbQ8/HWxltc
	 fVFoxWynpq1iIs51vCfcOX1Cpp7Bjk0XuwepXZJVh9wfFYKJfzJYB0ToU1u0j9ihzjVe7
	 ora6/5Q+HC5kGJgww6xkla08T0ruUQNDd7F2TIo5cW0XPZzPbXTAx6DE/aUOerqBcVXfU
	 uEPQvcDEocKSuuOIwCk8OuQ5wU6BrkJDkoknXyLLxwkxodRedIpCszEbiweVFJSlWbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=XUnQPxV0;
	arc=none smtp.remote-ip=203.205.221.190
Received: from out203-205-221-190.mail.qq.com (out203-205-221-190.mail.qq.com [203.205.221.190])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 172E7606A31A
	for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 07:30:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 172E7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=XUnQPxV0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797838212; bh=eD0xj83XND3QKtDk0qrSO6wflmfDdiuNjxS3bA9jdrA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XUnQPxV0/NDG9/ERr/xocT6G4x3ajpb0p0AawS164TamzjUS7NGrW5sc/SCwNxqCW
	 v/cfY4DfgNgbIZZZIBynqoT3T0lyyAc6YgMcdpzgqdBhy9kQo91RilBgj/6opUDi7l
	 XqcpxORwsMnJJLMb2Eo8JBYDANpygoiq617Z5Hm0=
Received: from DESKTOP-FHCFD8R.localdomain ([61.185.212.140])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 7760021A; Mon, 21 Dec 2026 15:29:54 +0800
X-QQ-mid: xmsmtpt1797838206tlhk6memn
Message-ID: <tencent_03380ECD711A49EED3D2DC705BEE41986008@qq.com>
X-QQ-XMAILINFO: NGZp1yYNf7Y+uewPT0S3PBQHiuPvjLR2M8yKhdEmeDH0xvq361Dw71m8BzuQ4Z
	 NP1xaOcKxvBSYz33XW1d7dZ5Jz+LZcWCzdXCjDIKVcQ0oK3ZjexP5iSamXxjrZNOg227S/S2h697
	 4Ri3WwKPJPRHbNQlAMzWFEGT6fbXWTLBjJZ1Zo3XUixmvJdji6y0vCcffEaBl5Pck7rPWotQTobY
	 2O/l4E0jGYaXfcCDt21I5EGNnwTL5gGosSxy56zF7DK+fzju9mvLendBAjSyuBtlhexZ4VEKefIM
	 4Em7DIlRXJmRXqS0TkeHEf1kGzLuxLZnAap2YaYDiCDKAbamlesJ1AFBwAhysvte+VUXIwwecGbm
	 MzzvtTAHW1lST0fddTWKH0LfYr8U+A5RWq7SQzxhnbsMa+46J0IJ4KiAjAXU307jVmQE34mbOS0i
	 UKIjBTTbPV7FjnY1/o1v5ASkS//5kBKuKXsjakw5TtyCD+zRfweJ1VTwLDiSVbbZy3Wz/EUzKLbe
	 2fX6rDSPC4MA+PWO2f5L/HqZIam29Ox7McC3dnSchZ2CMwiZ19TL6ho+9T9Zcfb3++CpGAUzbSiU
	 hLm8KIGDNSv2vCQ+FCv+kGWQHw8nL5giA8clmNLj1Phl3fhTf9Hcw2o5vgJ52SX0RlcVENyT7df/
	 8e2nPnKMQY+pv/sZejoQy/2g03UtG/5laf9WUQzWqKVAQt5Js4QEsX2PMF762StBdDQRVzp5hx5C
	 dWyLOQ8nuUJm2TnYl1O3Zclxo9M1hoQQgXyphfmrLRBpiXh/j+KYUcLKi09U+m6pq34ImHO4zkx4
	 Q3bwEkX+l9uQVSsAoMUzRFEXLiuXEUtxYtvp3mUCXP4tR+fvjqZvR4O5nJopp2v/TFXKFsEWvaQz
	 ruXPj/Pf4Ys7ALIpBX6E6m7M1cvhkq5IE+c4cMbIx6xSjt5rvwOSz1qvzqwksLeuG5tTYk7jzQNn
	 uC4TEPnCG2MoBa8M0XoQjLjadIRn2f2QwLAha17jU2yaENR3Y9K24tDe5WpY8Avy9ZVWkaWXeyk7
	 Q7ciYQUxtAOl3xLmeUb3JQ4YHV4W+aLvh4J0SvAU6MDTLQBYh3dLoRI6W07AZX2qeBgRv6wSux5d
	 udzDRSiz/Xw1Xm8PxfhU8yjpvpysi7a4V3h0VX7zMOCF0jFPy37sA4PdraRttsxYqlraEv
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Yi Dongquan <1050663363@qq.com>
To: linux-doc@vger.kernel.org
Cc: alexs@kernel.org,
	si.yanteng@linux.dev,
	dzm91@hust.edu.cn,
	corbet@lwn.net,
	chao.liu@processmission.com,
	Yi Dongquan <2206114165@stu.xjtu.edu.cn>
Subject: [PATCH 1/4] docs/zh_CN: add eCryptfs encrypted keys translation
Date: Mon, 21 Dec 2026 15:24:59 +0800
X-OQ-MSGID: <20261221072945.199503-2-1050663363@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221072945.199503-1-1050663363@qq.com>
References: <20261221072945.199503-1-1050663363@qq.com>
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

OpenAI Codex was used to prepare an initial translation draft.
The submitter reviewed and revised it and verified the HTML build.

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
index 000000000000..e3caae7a2822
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
index 7c28d003fb0a..6c6bd3517b34 100644
--- a/Documentation/translations/zh_CN/security/keys/index.rst
+++ b/Documentation/translations/zh_CN/security/keys/index.rst
@@ -14,9 +14,9 @@
 .. toctree::
    :maxdepth: 1
 
+   ecryptfs
 
 TODOLIST:
 * core
-* ecryptfs
 * request-key
 * trusted-encrypted
-- 
2.54.0.windows.1

