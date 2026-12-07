Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687545;
	b=I51NMbOYqSRJXkAkOxMTz1CoHqKD0sPCwpqwruDR25dUohWP5hRF0EgnjlbQcqDva53b
	 ToN8yJzjdUKdE1nMQwBD4GjovcfJGFPDd9bKvmo3QLu1YxKidLweiMAVSidCMdpkTD7G6
	 qV+3bl20i9yIVW9ZtSJSPH6PAR/DAhXrQXukqfuYcar38YT09kTkjKG3CKr4AmMaMnaLl
	 b7pFrlJnENLV5ZHhAopQPVEBLEdZ5eRKj3DT30SD53DmBEyh5vBO6561HybD10HfKAGmB
	 X/Mui/OenMRj574WtwIksUxcFcfdjPP8k4tbjh4fDRIemtduU2EuQTTr2HlvHYQU5vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
	b=pZvJ/lD99fptZfFQC4YWABkSzUeSP7pzItjkHhhWUMJvRq2Agg2nYGP4/YPglDjU/dUu
	 Nj1afLZbOzpRewyCgxWxUVsm71YCRAjvipov8+u4U2HsaSWNzaY5FBrzkrYR0myvVU5BR
	 0Kqy2OwfzgitDC6np8JR76ia92uPT0WAlzATionn8uqyzCrfJajLCNKbJ/WeX8MC4jE8+
	 fCpG3AsqoYEEObWbrkEuzPGznJRmIYvywy0XIZpArBTNTwPi5jHozsfF+Eo1UChqTSZlr
	 s5/REqkHUZNdfGFR0XW8Hy6Bvj2yJhSAX3ur5tKWrlWu+xKST1EOQtFL6t7DKsWrFZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZ2LuH0c;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52E5D606A695
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 23:52:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52E5D606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZ2LuH0c
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso24840505e9.0
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 15:52:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687543; x=1797292343; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=sZ2LuH0cdc3eTX2n2l50+9Pr5nX7rbVDmP5CUkOxpOv/2s3aor4lkWbhSeSPYp7QxL
         EXKy6CGDZSvMf6ZuS681o+yYhe+2T7jqhAUv1IwKO6+OqvKu5e5pHZzGCivmO1OU/LYn
         Um9ogZBePhS/1/Mb79x+pVmmkKqsaWCAH2JJFXIl7tdFv64Y646ZOyXaK0pAspLWsVDC
         gG2R1bveRpVXJrNOq1H/E0euaAbDGK++qRUsJsmIJwt4x1dhP2oz8uI8LOVHykhLaPX0
         cNIhSlOSsW3S+3p+REyg4F7uQnXNnjiEC0e02dwTTBrcTsLmCy5yjcJZ3W+/k855r6KU
         3sog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687543; x=1797292343;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=Yllbr+xTucSibzNZkJIj9dcOuzAyhJEj1sOzePj/7v/sGqp19X2mZr/V6ApzIHi9bK
         Ko4ozOWLEV8bqEUYCKYDZ4xHSJ10mXd5OPTXNJKRxhgPtMptue39rk26CCzKoeymri1P
         PPed5eFYbtahmVoXGaiDtQ67pl3zo7Zx510eo/5ZPgq7AWXUrk5C9qSy6wNVmcH2ErlB
         NskfueTwLElQWN75n5FX8FXZJtMX2DUswfiHhCjBd65CXVHQqcaZO+8oyaBEmToV0hUQ
         tj66K1+hNsSMu21ORsrVP0C5MOQCoEg91zFnbAtbwrgx1XpbnlVyvV4nCKt/2gDNZmRc
         ROXw==
X-Forwarded-Encrypted: i=1; AL+hErFiX76LIHvgRTiEcA6V/Hu01mMfFFQez+IyitHHx3V/B2YaqIoK0LLvfXUaU/MPB+WOvPCYZjI/xO0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hwekMF3+e0NomZU5z9SDnk/XgoGIj/tN54mVqe43+KUKyhh+g
	dUMluy1SBCGflSA7PtQRjJVi4iSkFuEebmu1rZa3zxVZCk0bjbV73VGp
X-Gm-Gg: AZFdTZcWcZZs7cFPjrCqO8xBg1Mqp7NLVdgkdVKEb/sDF57Dvjb0hzy3ZjT/zUN66pk
	L45NodSArrVYj6W34C5tzDkEyFtjOUBEuXtUz0z2kxU1dFfhWN6HUHKWDDwM18jiUkaXeQDgf0j
	NZdayoncn9gv1jdRFYCduJZI9IVSm98pGMOwgu1BLVgx3ZjJ5jQ+myHkKETHMD0Pyp2C1Cu9dx7
	OAgdQ09Oeftgpfxgub8ye2tkyG+47NhmIuMsMB4S7e7elo/RtuLCo9cxU6CSY+mX5rDrdBUS+au
	ELiFw5/Ya5+fg4E7RrBEiB5XqbzTmefc92LfiAa3nQ5k5NuysGyTylXl66C+Pof40bMZj8HF+4h
	X6bky8LhGqeP5uW+KSAGV4LeXrRtsxh+YoTZtfIcxwu9Lnb/vwIyNHC956onCPIQv1KD2NY5Lle
	/TvjsjNBO0erQM5txn36fGZbgOs+b20GTR28JVurHuA023OslHrCcRPZpxz6LH/kG9izGOtDxff
	D8guyW5EmoW9+CivoMjWBqvYk2s4LVI0kjBjymluOfZQgBOzuQ5D8MQPrdKZm8OstpW3mFSVuXe
	+ObqIynUo6s28KOm4B7cubva
X-Received: by 2002:a05:600c:3510:b0:4a4:fc8c:cfd9 with SMTP id 5b1f17b1804b1-4bbeb8e0e88mr217844065e9.25.1796687542579;
        Mon, 07 Dec 2026 15:52:22 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm34475722f8f.9.2026.12.07.15.52.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:22 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Cc: Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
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
Subject: [PATCH v6 01/12] fs: use goto out on error in vfs_fileattr_set()
Date: Tue,  8 Dec 2026 00:51:54 +0100
Message-ID: <20261207235205.2180813-2-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261207235205.2180813-1-koray.fra@gmail.com>
References: <20261207235205.2180813-1-koray.fra@gmail.com>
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

Switch from using if (!err) { ... } to the cleaner if (err) goto out;
in the main body of vfs_fileattr_set().

Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>
Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/file_attr.c | 45 +++++++++++++++++++++++----------------------
 1 file changed, 23 insertions(+), 22 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 3b249a0a6b36..0f2975c9b7bc 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -285,30 +285,31 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 
 	inode_lock(inode);
 	err = vfs_fileattr_get(dentry, &old_ma);
-	if (!err) {
-		/* initialize missing bits from old_ma */
-		if (fa->flags_valid) {
-			fa->fsx_xflags |= old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
-			fa->fsx_extsize = old_ma.fsx_extsize;
-			fa->fsx_nextents = old_ma.fsx_nextents;
-			fa->fsx_projid = old_ma.fsx_projid;
-			fa->fsx_cowextsize = old_ma.fsx_cowextsize;
-		} else {
-			fa->flags |= old_ma.flags & ~FS_COMMON_FL;
-		}
-
-		err = fileattr_set_prepare(inode, &old_ma, fa);
-		if (err)
-			goto out;
-		err = security_inode_file_setattr(dentry, fa);
-		if (err)
-			goto out;
-		err = inode->i_op->fileattr_set(idmap, dentry, fa);
-		if (err)
-			goto out;
-		fsnotify_xattr(dentry);
+	if (err)
+		goto out;
+
+	/* initialize missing bits from old_ma */
+	if (fa->flags_valid) {
+		fa->fsx_xflags |= old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
+		fa->fsx_extsize = old_ma.fsx_extsize;
+		fa->fsx_nextents = old_ma.fsx_nextents;
+		fa->fsx_projid = old_ma.fsx_projid;
+		fa->fsx_cowextsize = old_ma.fsx_cowextsize;
+	} else {
+		fa->flags |= old_ma.flags & ~FS_COMMON_FL;
 	}
 
+	err = fileattr_set_prepare(inode, &old_ma, fa);
+	if (err)
+		goto out;
+	err = security_inode_file_setattr(dentry, fa);
+	if (err)
+		goto out;
+	err = inode->i_op->fileattr_set(idmap, dentry, fa);
+	if (err)
+		goto out;
+	fsnotify_xattr(dentry);
+
 out:
 	inode_unlock(inode);
 	return err;
-- 
2.56.1.dirty

