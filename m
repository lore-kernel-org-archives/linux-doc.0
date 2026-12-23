Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032609;
	b=HqJem3e4nRGpzNssc01rILg593vO5B0txL79DBVj660op53WNiVcddvg96sDX2W/eZs6
	 IWQoUigeBNz+yNcx51HV0B4xbz+mevtlaEHEgNYzP/fEou6W8MGBU3Wk/H27aY4FpVci3
	 UC056XEcooH3xM7a62OoIixdcLy9BRpHAsIYaH912aqZed4QiSivjma8vz4qrQ/c4UmW7
	 I3crq+XciZgbtaw4+Ln7gpoj4CBIkDIKQdiU51LA7PykCrIt9+9EH63rmmeozMMdzSXaH
	 4m29rBQq3yQ4gXzKjpOq9+nxxVsciBGNFYWrs8xbIL6bGXh05kJ3JmW3kmhHVMYiThQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032609;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=nJZipc7fxM+PBGOTmxvGzlenSrblBh6crqe1Wu8VEoM=;
	b=TCNWOaodOSjUFKJUd0lnCwg9FxZ7Telvk2RvDvsreUovkFGTz3wbBcoD82mxGuzDg7go
	 uUK/fwNMjIsr1itNCs3vCts0VIACYHo5QkRzVyqus2wRcunD5vdROCBb3LU/njBfx5CNx
	 VGC3LkPbs9aKohrwQsn8b6Xqjfc1NW28FE3dOOt02S5Amtoj/DqkpyGzTftt4X0fLuLXO
	 lT9xLteFZQvO1xBd6EejSQlIno8tz8f/fWrRZBdHluJ0UBcI36j47wklNkqN7DIZayX0O
	 NyKQD5vBYBGjoVZKFjVmqZsAiLijSKDyfmHehOYAxo9Y3ugKdZgAXL/bn8wZtY2+IHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=O0FtsPgy;
	arc=none smtp.remote-ip=203.205.221.202
Received: from out203-205-221-202.mail.qq.com (out203-205-221-202.mail.qq.com [203.205.221.202])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7658606A336
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 13:30:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7658606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=O0FtsPgy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798032605; bh=nJZipc7fxM+PBGOTmxvGzlenSrblBh6crqe1Wu8VEoM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O0FtsPgyM5eVbVQt/tCX99M42sGuAqL5KuhpYKT4X0LKNtAmHb9KJpKuj0Ltu3lm0
	 pIcYrx9EU5MqJmt3Ftj5Gdh78Zwp8MO0AL/gUk/2roIzVG4yH1X96scjFwzrfWAhxB
	 oQ3VJavSOsCTjvrfEPVqU8Q39tfRzMNK5yt1ayG0=
Received: from DESKTOP-FHCFD8R.localdomain ([61.185.212.140])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 773838B5; Wed, 23 Dec 2026 21:29:51 +0800
X-QQ-mid: xmsmtpt1798032591t7h772um5
Message-ID: <tencent_30FF718A9A273440DCB7A549E0C0DD313009@qq.com>
X-QQ-XMAILINFO: MmpliBmRb3iCiMHTqYaJ4AxpOa+kfzj7BkD7l39S7EdU5IO5GMqR8AzPpo3ZdV
	 hEUKLry83sfM71ub/FgK5graGd6wzgh9tuxyiXPg3mlIX3AxoTICiz+ZsTPmW7ywxgZW5IJIvU3c
	 Hpm2H8QpW5icHCoFI/r37q9V95O3wMFizX843+bwLkcbQm5LEC93oRs3cquOcmMOW91hshnczeXJ
	 fUMovtI5EXtA9zsdG+kEbqw2hf4oj5hHEDXvc0yKho78GYUCPskEEvKoOKbd+/eT5dUB3aNgovJh
	 dM4vtmv5fPF/Po/wIZyX2qo9p3B1WNiAUlEUc4OIlHYqSbYnUeo63R8/RaDzk/mp+J7SOWgG1r3r
	 7ghCp67ydp2Tf6QuztupRIxWOJiSA2UZB4zvtzDuGZdnyVSdCj9XV0kcaDftFg7+chJklrGYwQCP
	 WCKTG+82hQwJ9P9D0iaUcM0dzjQycdR4CC85DXkrO9APaU0tpJW7Lzn2qthY7uXzGBwgAEPTBpVn
	 Y5fxJO2zp7uBz0vcJSAaj1X85e+aEBixRrlkWsKbp52LJ41N0JVXmrEBJ/pJ3xS7GekJZOGi1bAI
	 9N3AceA+8nup/qd7aNGXETlMBRHgF0JBeyLpNUWUhqkM8v4BuWT3DAP1WggukRsN+P2HAXWscUbU
	 FYortbSIno8kRev9cYTuLUcf3juyGM3QpqAh6ZnhP2l3I7/PIFKGluMnXDZwcrjpjMC/6jAQl3uW
	 RTAiDgtfbBpi1oNnJ12z+OCpzfQAPdeuK72oqbVBnPNpKsNRMNU70PAE/oRv1fQV8WansdxR1MTy
	 BhGHQGKB8cexypzul64CRiNAy9YSljzuBRuWHQx680oJvtAHGHddeiRCP2aG0rmk0bA+Tt92NiHA
	 tonWHKxAsLPKD6dx+7U1ldpifKngrqkvF+Q9zBwW16U0N3ljPTflW0KtORWFXB87rbJIqM8JrPvu
	 Gj3mKmxwrKn2Pu9UZqXf7NCt+BIjJGN/aEhbUqBbbIEVcnWglwB7jVxiN27rbGu0lnUWQuyR1waC
	 HlVdytxYFcQvFokNeyebP/cxmUQB2D+BQQ95D5tUTntqW6nmVZ6bAQrsyHvsLmQ2tgxW6WxwgLDo
	 tO8LfGwLPJJPg8L0WLipPSdhQ+W+4z/xlGy75P784dV+07Y+w=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Yi Dongquan <1050663363@qq.com>
To: linux-doc@vger.kernel.org
Cc: wy@wyuan.org,
	alexs@kernel.org,
	si.yanteng@linux.dev,
	dzm91@hust.edu.cn,
	corbet@lwn.net,
	chao.liu@processmission.com
Subject: [PATCH v5 1/4] docs/zh_CN: add eCryptfs encrypted keys translation
Date: Wed, 23 Dec 2026 21:29:39 +0800
X-OQ-MSGID: <20261223132942.23540-1-1050663363@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <tencent_718370F09AD53412DC2FA403E012DCA13009@qq.com>
References: <tencent_718370F09AD53412DC2FA403E012DCA13009@qq.com>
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

