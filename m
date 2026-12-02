Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248485;
	b=yumVwsTgtP8QoxCH2asWZyVGerjl97g3c+eY8Ermy6oUkDaKxsf9ZirHZzLzita2lkRI
	 GKPQbFoudDLb5cfrA3RV0SSm4RI6xUxA9ENyaUdhnK17nrOR70bXr953FsaHam4wQzzNY
	 A5c8JemoOzqNdznFVir8NoZRYsCrJ1g6lJ4TQPVIZB4B33Xo6PkAaHm3aB3M/zFI3Mn+H
	 9A7eAUgFkO0cmNL5KR8WKEIH7xJjuGPgLWnGRBco5Bmm2uNlZrI+JlbreSiY3ulGuxi8I
	 q2GbUUrY7XxNUh+Bl1OKwcJfaJfgpQ31KgVW+phYCJMN1EShk55X9/PJE8tIvnc1xaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lTjGM8oX8Yax9DAxdQE2clWkcZSx/WgrtTlGxS/ILgI=;
	b=zYPmF1JJZn+kixGIbdJFIBRPOJdfNGa6Oxv2EZ8T3+vjo0dQ6EJNCOMTTTuelyp7RMjo
	 v3u6gQSv6QS9KmEl/HQWe/gUpVipfW6KOZ66IWM/vnf+EsRqBkUTfzSqY2yObSeEk52k2
	 coIZKlP5I7n23ATopj1h3umeNfSss97vkropKE5ujal9hWHxDxLQuoQf9FU+NT7eJam9Z
	 JqbCRn1WG2+a3O5G3DqdJcBp5fhMwbIBsCh0suBvH6A9XzREYAFOMg6QV3+X6nmQREZmU
	 1RSZj73imbcnRsRxT6Hh220TJO2kruWcupGCr3NqGSc1xO0w+Dtwa97pvoSAh9s0BWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HkPelISg;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 668CA606A68D
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 21:54:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 668CA606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HkPelISg
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso2949558f8f.0
        for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 13:54:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796248483; x=1796853283; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lTjGM8oX8Yax9DAxdQE2clWkcZSx/WgrtTlGxS/ILgI=;
        b=HkPelISgKBAp0VItIYb3vpViniUpCMPmKtFUkw8eeES8S+vGqLjiVGUjArQbwDtfQK
         HIQTm8MC5G0E2m+aBCkKmo3KGhx0lNwxeBPOZE6rWQx0TFtY2c1kjIsNOA84S0jHd7rJ
         CcoQYFKRmXo3R8Bfz58HuPW1NxHFuuRVHPe7o6LFe1PpJs56ZKdr1XVKF3yeDMI2hJkL
         cvxhXqRYkQbATF74oInkgVB5eIMNI3Sy+ul0lz/9poe+aNKawcnWM/TZqPT1AvkgVKtA
         1Lua68TPNc0+4UvmNZArwOtlQC457zztQx/PBQUWNU1iI1L/5HRya3DDhUSBhGXDHtH6
         HHAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248483; x=1796853283;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lTjGM8oX8Yax9DAxdQE2clWkcZSx/WgrtTlGxS/ILgI=;
        b=TEjz75Vt6y2VNGoBe39moJ/VLXtDdstkIjVLncD3JjymFQYYs/fGH6QVS24Y9VBKIH
         vhAno7w2OOe+RhjsNQEcQvRUbZMHgok6iAK6v3vqIPWvnlOapwnI0yCwqf3GqiKgCYxa
         wPjmUeohyW6lRWBdIrSOUGnE09G35WnIk9TsVw9vHW+YETSZ4BqQUoZw0uV8iBT8jVNJ
         KNq8SIvljizZqiLcqH3ik04mE+plGPWRhzR5DmsbtEzjNOk2sarCzcX2tKc8dNRYtqut
         qSNorqleh2JXkpCMLr3EuOmkPClDZ2gl+guRyFBRlmBzl5UDng6ibB1EIooWH76HhvTz
         DDqw==
X-Forwarded-Encrypted: i=1; AL+hErGHDnFMJ3cfNsZZzxr2EsNuYI7sknSGCOYJdyODLw15ZT/CeBW6Aa7ohTVyhoNBDy/rhCh3HDR9rLs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9LQE6De1KMExnMvLX7iOwyfOpn5PeK1BUB0Ie1BdeQMWVm3V4L
	PID4k2Kwk1wS7KIXEn6T8+0J/ccrWjHNfHvbD7AkDTn6p3PaAmb9wPtR
X-Gm-Gg: AZFdTZf87rhrIU+aXfrKBeN9QtsiUnfV43yXOdzNPvD6pFts9Vpa5Cc6/aCEGru+Rjq
	nmV67PkrPYECnztUJRrNop+Wj99PxL5tvDjCZobHAmV5o4K0aHYS+VKDhRHpzZCN/f37kjQjbHs
	qYMtnWf8wXHRaH+LuaEjrRNX145u54rbBdxWIeuAGEvWcOeOJk4dk/EQv8xCtfIFfGy4v6TTjb6
	RcDh07KWaSsbLQAS9Pvef8//4BzsGnQRq2mRkOeaeyzkPO+wF2kv2Y30cZIxD1BVwd6UWJAf+Dm
	yJLEHyZ6wK3qjSOZJuBtxdI/66nuKrgdy3d0N2IOeT1Gdgv9TT6yUhFc32c5yiydkFMDP/UQP9q
	EQMAuiZ/jFcGh6zqbrInO1AMfm6yYnAWF/1phndaAimOsVtnl853fRHAQAFO9TbYtIGyyiIiqOP
	xdoeaLFFvFjlea+GjNCxA/pr5XcVeJcRV7YVwNk4X1cPHVgc46z/bZZ7CCEIk5F+/w4urQ1NxtP
	w2ME8xjiXYb9qi152x6HAsCRhg9IHO5EJYINkfw1+vtMRmXr9DreQiNwmxseXlXceD3/qgMXNWn
	FIgiBr9R6KNtNwiXUUGVL3q9
X-Received: by 2002:a05:6000:2f85:b0:4a7:557:fcc with SMTP id ffacd0b85a97d-4abb8ac1227mr71116094f8f.53.1796248482749;
        Wed, 02 Dec 2026 13:54:42 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm78560708f8f.1.2026.12.02.13.54.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:54:42 -0800 (PST)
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
Subject: [PATCH v4 1/7] fs: use goto out on error in vfs_fileattr_set()
Date: Wed,  2 Dec 2026 22:54:21 +0100
Message-ID: <20261202215427.798262-2-koray.fra@gmail.com>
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
2.56.0

