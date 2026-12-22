Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.164
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929353;
	b=x5eoJ4WYKAL3CZX4wEfldjYE2Njdd6uaWJYXZCZfotHEoG1XC4tts9guRKJENcGzmbjh
	 RsNjxrrUNlJfWG4yYjonzsC/WEi39UZNop73vTCjuyYhk5NEOu3dBDPGVNmjorLLokVqP
	 Nit2iRrzUQ7Z49p9C9rwPEuSvvPDLAkKNI5uQAp6X6iR5eO7x7oNCQRjvIc9kmNmioWsC
	 shwZ7Y4Hr1ogaE4SOpS2o3dx8NSLyVStRdIGG4uJEIovdMQiwiEB0ODMFqRTcge8Vlkjd
	 rx/1k/pW+ZxWNUo14ttv5R8/AlaTKbueldDwacvMVkWaOY8SiDE2/ys6WwBO5lYAwuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929353;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8OiP3oe1q7SbzHiwpFKnm3WsZHq+BiAmVTNSZe+vK+g=;
	b=kjtPhmCAc4stEv5Bs4zWXyFGF4leLy7lcbcGF4+3a6p6js0nA6rIikKR7y5lchsGzN0x
	 0LRGP5hAGua447RNMkl4vc2pgpgvoe0elxvKZqs36A1fVolQjwD8K6Rqt7x4eEjtQUfZ7
	 1rgaJff+IphQCwX9bHap9VHx8QCN6C5zGlY6FAziOtKZB4UjSDXuLHVy67LQfPkEDspxX
	 Ihqb6ygg6wNvtYcUby4M03YNfogIRI3rrotJ8bpEx/LdVt0FEGPsMqLVuhOEeSepotKRk
	 tVZa6nzchLclTeyKRIrXbyPcy1jTAIdKxFc08GwS6uYEQJi2zGaW45Q/5hyphNOz/Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=sBgzYcaM;
	arc=none smtp.remote-ip=203.205.221.164
Received: from out203-205-221-164.mail.qq.com (out203-205-221-164.mail.qq.com [203.205.221.164])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A500606A31A
	for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 08:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A500606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=sBgzYcaM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797929350; bh=8OiP3oe1q7SbzHiwpFKnm3WsZHq+BiAmVTNSZe+vK+g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sBgzYcaMoaV4feHEsrf46JdL20FKss48iw45iDBh/sHyo+CtfDOMDPOTu6geQoZoT
	 OPP2qZwLiyUN47VW2ity3Hvz7nog1Vum1MUQ9zNOuGL5s5lG44t9StorLoDyu2x2rN
	 bVfVy/a0KD7JlFq1egE+t+ihurfVl1tlSqTyJ9U8=
Received: from DESKTOP-FHCFD8R.localdomain ([61.185.212.140])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id C391D49B; Tue, 22 Dec 2026 16:48:57 +0800
X-QQ-mid: xmsmtpt1797929337tmvemlb7x
Message-ID: <tencent_7F1F61FEE2D0369B6A64B9DF48C3C3EDBB0A@qq.com>
X-QQ-XMAILINFO: MLndokwGveMiwe+k733l2SEuwZNgPmCQmHmVyWVH4nCSK46R+0YoRXP61f/NcQ
	 qvqhOuIauRZsoBZHffjIO6NJUdmBvjQ44UQF1FJ+tNUIAs/wRlrmHs/hWE1rSIutkXR7XG35ZLWQ
	 nNCF4EalstCDNahvOfEPc9pnX+OdfP0td2djH+v7lQikr7zwL4TZSf1NWnk805mHAOnkWRaJRKdq
	 AlhwSsDeMbVHcGyXtPYmt+pB9c3nAVWgnqVGIntt07BN/cGGjYSd9HXW6IvyO5BHVJbB76TIIbSX
	 Pkq5zwPPf+Ks7sKmOXiCjHLqrKHd6JEFwvGuS19J4mkpeuQig/rNexmTLaDTMcrHK8ul28bSJu8w
	 fKXuwYHbvnfRFzh/oZpyn0+TFkg7HqFJfhMpD67dF+o6hqPqONNcG2Dr6Q29D+Or+jlKp5BAKnId
	 Cj9X2thj7WsMgvyhqDigSCocUbGuoYnX0BSAYm5h+85tvh5uE2dFljsGwpeqv/Iw3FSo0FJEpTG7
	 A0nM68JeaviwwKm0+6H1/dBKLEgcwmo0zQDW6bN5OEyoNaYc2idYQfd9+fawTvBKZ0g3FL5fip6z
	 zQqI5S7RvxVDHrJSxejvFEPpRxBO6s6h4bUnHSHtVfDlXDTcn3U6yWT+lHygcMQsCepUEwHxnaaI
	 vDTqwuKg7nzjj8V5+0xxyLzQl2ARmwKgYa/0XW6xXZB+JXE3aKknXkr2o3UJK2LfmyD6mPj5trch
	 he9tB/Qu006UrjCb2dcU6mTrjtYMejGZsrUO0Un7aH4XHsL2uO6TGSLVfKZFhD2AdjFaCSpe49Oi
	 gHXnA3xxbVP4KlZOrRIjRoKYwvbDCaKicXDDOPYW24foPHJFkJSBo5uMGynRB7sdHq91B8EzaZPy
	 mOAWdomPFgPyUH4pqsZhdDxO1BTcf4i+thm1kjCVGudFtbKiHtpBiFb2P4A2I/vzL0zQBzyTUgPJ
	 R8yocu0P/Ly5mfpEyvKCP3hyN1GMQYonQLo2i8cagsxCI6QI/Y32ee+Zlmi6Ex6YhMlqhSPg/a17
	 G/0SeSbUbDkRKsk4s9dJGBEV2ctqSv7RKD+uDynYNBp0hI/pnsrJOJ9zu/hZtTND9qVP6ePf+t/H
	 /jbHwGN4vFcYTXG7I5orIhs/MGz6VePJki5Zdw8gDorcuDqO0v64Z8eh6E5r51wQoFubjf4ha9dU
	 +IeyVi3DFoXltLhQ==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Yi Dongquan <1050663363@qq.com>
To: wy@wyuan.org,
	alexs@kernel.org,
	si.yanteng@linux.dev,
	dzm91@hust.edu.cn,
	corbet@lwn.net,
	linux-doc@vger.kernel.org
Cc: chao.liu@processmission.com
Subject: [PATCH v3 1/4] docs/zh_CN: add eCryptfs encrypted keys translation
Date: Tue, 22 Dec 2026 16:48:52 +0800
X-OQ-MSGID: <20261222084855.209875-1-1050663363@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <tencent_C81D77666924384E773C4C6F1CBD664C0D07@qq.com>
References: <tencent_C81D77666924384E773C4C6F1CBD664C0D07@qq.com>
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

