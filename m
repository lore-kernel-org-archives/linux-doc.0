Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248491;
	b=mjn8Cpk+qvpNPfo2pruSbSj57N9WYoGmG3tStCWA09Q+X87xeyAKyB2lp6fmgYpxMVgD
	 fB/anSTB41vfmpmdjzEhVpgSTsQFh9lkhpCAtztfAdEAQOVsvzn/v724qLJblDxj5NcNs
	 72KeBahks9sVeRGeFPlF1jCfP3tjMqHmxpgvj17rXYu5/D2Mxk6AqFewaZ+LtpWXaIVtt
	 wb5gxn0zc/+D8Q7dXhqaW9b6FcjYZCB28htN9NLkY/GgR5c0e9zFgSb7iKzuHDd6n0dR1
	 lwu/5MNUjeockjzGoGYxdSRNFKOvzGPHcogKH7sjhcEuF5oMM6pDWe6DZLHaQIo87nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dWuKQPn0h/uBdpYiH/peSDhg4F12Eh8ulCpLExrxc+o=;
	b=M1sC7SLrvbQEq3Ii0zcMNHpv6fPxjw2wZAAohbOlIGz7ZjszLSW0jjPXRkvjUXsw44i+
	 RJTQRN2/LWKdklFam4huqyPYScKAMjGlhNYBfdwMRoG+9MRVkysTE5I1hXdNgegaZ2b+n
	 FgTF1xo4cnMky4CSwXh17YWOC9KPqVKXfz43a5qjB4WGp4eQ9uA2ROexwtX6A2hdJBp0X
	 cL5Gj92DEghVXWCECUg9GQynWMB5XRnQBEJT92n9A0rdwdEhjesDCbQ8aD0fRi4eZ1Bd6
	 9uvhNbo0HX3dPwhZEtjsVnkjJZu46KxVc3WWVX9+QfdS39hv/UnWgiKHElD4MpkE2zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DJMcsRaC;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3684B60A2612
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 21:54:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3684B60A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DJMcsRaC
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso2949594f8f.0
        for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 13:54:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796248489; x=1796853289; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dWuKQPn0h/uBdpYiH/peSDhg4F12Eh8ulCpLExrxc+o=;
        b=DJMcsRaC6h08J3rv4Oy93wIc/4P+gNki6EV6J1CFkfF4q+czhBj+vKXViy/IGbLES1
         KwuGz5fW9yef1bC90/5Km4pv5UmXEJp2avG3FpJMwVztuXE88XIkFjXoxGqxJh9KmIp4
         CNXH0fDRDW1JZYUwSh4JOlSnYYAACPbiqyFQgGu0X3cts6VCMFRn7f9UnL1mIARMTJNB
         8xdic+ByMGdHGi6DeN1g3KLW4raktFuQDfLWUTWFN6DWpoDYl42aD+/Gv8QDv+84mY3j
         w0Ymf7QWrH40xkbRXjdFkwRgFbmrdPywnktpu6kU3h5gHlKcfXbHDVLxPSXXRXSlDJ2f
         7Kzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248489; x=1796853289;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dWuKQPn0h/uBdpYiH/peSDhg4F12Eh8ulCpLExrxc+o=;
        b=qrAP10rHsI9Usfn5z7F+Y1RR6aZ+mwpnbHGwlrE5dUmSu1fh27hx8qcE5pDRPKa0l6
         /2OD79I+IW4y5aGua2kC2WbgRcGNf9UKNa/nWVkA8oeeATG+pPG/SqIs8u9oKd667gFp
         DrUOSvasTTYde/Voa6vHScl1vLOTCIR/r2/G4g8vi5rZCr0Z6unohm8uyc/kEXlyTi5T
         hP1JfPC9ORAw6Lqn1wq4PwAPfkug2HiqIoWob7sX49oUWvZx3moKSszeYUKbuh2a2FUq
         1IQGNJ3PROfIUr0xn5E+7VEVAKRTMtwpoetEkEU3UkE51xwvVIkSBJsiaDnLlciRXJWN
         jyew==
X-Forwarded-Encrypted: i=1; AL+hErGgHwMgOZ69T9hKbq2ZBKVkxOOd2Nd0+RcPQ6yU4lRLSw10+bGLM72waNHwA/151fW0DwP0AQpCfT4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/e5+5y2sDHSmuasJG/pKJ0MGPdkd+KSlkzxaG5AQgNnry9wttp
	RdDr9ScOoLLifJauwpmlX+TOLm5Onq+WpW++tnhcoWXx1a2b2q0CS26Y
X-Gm-Gg: AZFdTZdzxCyZ6jRpbf4SNo/oA0yD+bDOpi3GtmK+vK09NNa40KqfTfgsLGuQla8cTNr
	lbnnmcpJ7+VevrKoR3Z+Aoqzx1bFoWGtmgv0ndWiovulgmIy9UTitjKGBRZIEqLQPrF4/mAgrRM
	CxeOd7SodqgPfCF4FBxuBJInXtIjQSHb26pQsAxznplmgxjWxVnQXkYuqFs4I/Z+WZ8LS2d6mBn
	Xh8Oqbm+N4wWekAgN1K7Tmfp6Is/VH+fo3gyruWMKANKjntNh+TgICe8uOZ7jS0wxSH9gxJBLfQ
	SloeQFeifaSt5ncBLaqY/Uk+PtnpPfF6JClq2jxylp54qSy6Xp7xy3wzocuiqgnSMsaiCMhx4Zn
	o7JCqPNKG+vz0Pt5U43l7UD5ZWZOjXaDm/CVCodjoF0SYWNNz3no5MUNzXOrwz7pR6Qeki9zftL
	nun9Tp4J5XzSJztBK3/yg/7KAgG47drxJ7JXOANAQPZO/GbrtuBBqoJw/juQgNNSUTNxh3VnI2h
	AleMiikUrXt9+XhG5pylVs8W3Zl7PE2PZoxiZtv9xb49nGQoZ38RU6ObGpetAQm6fJTJUHdF0hU
	XEWQA0yJVF88VwssvLScMH2C
X-Received: by 2002:a05:6000:1865:b0:4b8:75e5:301d with SMTP id ffacd0b85a97d-4b875e5306amr60224358f8f.0.1796248488608;
        Wed, 02 Dec 2026 13:54:48 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm78560708f8f.1.2026.12.02.13.54.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:54:48 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lauri Gates <lauri.gates@gmail.com>,
	Christoph Hellwig <hch@infradead.org>,
	Dave Chinner <dgc@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	ntfs@lists.linux.dev,
	linux-nfs@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v4 4/7] fs: advertise COMPR/ENCRYPT xflags in file_getattr()
Date: Wed,  2 Dec 2026 22:54:24 +0100
Message-ID: <20261202215427.798262-5-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202215427.798262-1-koray.fra@gmail.com>
References: <20261202215427.798262-1-koray.fra@gmail.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT and update
fileattr_fill_*() helpers so file_getattr() and FS_IOC_FSGETXATTR
advertise them too, in preparation for upgrading fs/ntfs to the masks
API ([1] and newer versions).

Since FS_COMPR_FL is read-write only with FS_IOC_SETFLAGS for some
filesystems, put it in FSX_RDONLY_MASK but not in FSX_COMMON,
following the FS_XFLAG_CASEFOLD example.

Since FS_ENCRYPT_FL is read-only with both FS_IOC_SETFLAGS and
FS_IOC_FSSETXATTR/file_setattr(), put it in both FSX_RDONLY_MASK and
FSX_COMMON, following the FS_XFLAG_VERITY example.

Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com/ [1]
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/file_attr.c           |  8 ++++++++
 include/linux/fileattr.h | 18 +++++++++++++-----
 include/uapi/linux/fs.h  |  2 ++
 3 files changed, 23 insertions(+), 5 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 3b3e84226f71..5e8979e2bb44 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -39,6 +39,10 @@ void fileattr_fill_xflags(struct file_kattr *fa, u32 xflags)
 		fa->flags |= FS_VERITY_FL;
 	if (fa->fsx_xflags & FS_XFLAG_CASEFOLD)
 		fa->flags |= FS_CASEFOLD_FL;
+	if (fa->fsx_xflags & FS_XFLAG_COMPR)
+		fa->flags |= FS_COMPR_FL;
+	if (fa->fsx_xflags & FS_XFLAG_ENCRYPT)
+		fa->flags |= FS_ENCRYPT_FL;
 }
 EXPORT_SYMBOL(fileattr_fill_xflags);
 
@@ -71,6 +75,10 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 flags)
 		fa->fsx_xflags |= FS_XFLAG_VERITY;
 	if (fa->flags & FS_CASEFOLD_FL)
 		fa->fsx_xflags |= FS_XFLAG_CASEFOLD;
+	if (fa->flags & FS_COMPR_FL)
+		fa->fsx_xflags |= FS_XFLAG_COMPR;
+	if (fa->flags & FS_ENCRYPT_FL)
+		fa->fsx_xflags |= FS_XFLAG_ENCRYPT;
 }
 EXPORT_SYMBOL(fileattr_fill_flags);
 
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 4db19556981a..898511c04f3f 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -8,21 +8,29 @@
 #define FILE_ATTR_SIZE_VER1 40
 #define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER1
 
-/* Flags shared betwen flags/xflags */
+/*
+ * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either UAPI
+ * flavor. They must NOT include flags that are read-write via one API flavor
+ * and read-only in another (e.g. CASEFOLD, COMPR).
+ */
 #define FS_COMMON_FL \
 	(FS_SYNC_FL | FS_IMMUTABLE_FL | FS_APPEND_FL | \
 	 FS_NODUMP_FL |	FS_NOATIME_FL | FS_DAX_FL | \
-	 FS_PROJINHERIT_FL | FS_VERITY_FL)
+	 FS_PROJINHERIT_FL | FS_VERITY_FL | FS_ENCRYPT_FL)
 
 #define FSX_COMMON \
 	(FS_XFLAG_SYNC | FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
 	 FS_XFLAG_NODUMP | FS_XFLAG_NOATIME | FS_XFLAG_DAX | \
-	 FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY)
+	 FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY | FS_XFLAG_ENCRYPT)
 
-/* Read-only inode flags */
+/*
+ * Read-only xflags via FS_IOC_FS[GS]ETXATTR and file_[gs]etattr().
+ * The respective flags may still be read-write via FS_IOC_SETFLAGS.
+ */
 #define FSX_RDONLY_MASK \
 	(FS_XFLAG_PREALLOC | FS_XFLAG_HASATTR | FS_XFLAG_VERITY | \
-	 FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING)
+	 FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING | FS_XFLAG_ENCRYPT | \
+	 FS_XFLAG_COMPR)
 
 /* Flags to indicate valid value of fsx_ fields */
 #define FSX_VALUES_MASK \
diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
index 337bb00b0e64..54d970dd30dc 100644
--- a/include/uapi/linux/fs.h
+++ b/include/uapi/linux/fs.h
@@ -295,6 +295,8 @@ struct file_attr {
 #define FS_XFLAG_CASEFOLD	0x00040000	/* case-insensitive lookups */
 #define FS_XFLAG_CASENONPRESERVING 0x00080000	/* case not preserved */
 #define FS_XFLAG_PROJID		0x00100000	/* project ID */
+#define FS_XFLAG_COMPR		0x00200000	/* Compress file */
+#define FS_XFLAG_ENCRYPT	0x00400000	/* Encrypted file */
 
 #define FS_XFLAG_HASATTR	0x80000000	/* no DIFLAG for this	*/
 
-- 
2.56.0

