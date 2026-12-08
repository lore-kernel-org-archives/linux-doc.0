Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751972;
	b=4n4OcUHm9rovRVch/ZGzx2et/88CYX74Mt1eL/rdmPPw3B5QOQ+RxFXVKymxLj4wW7a3
	 Kefaq7R/YBSwI7yqkBbuFTPir9AdhNR7nfOqYgwBtkc3z2F7KddA3bBtx44mvbdpDvuKt
	 gaYPOoqMMqSn5tJ9E/BAStzi3qpEgD98I0AiBfEPF6SI0kZ6T+TFQm9E6jupM+TZXMPok
	 ylBEk5yIg70E6k5xir+4X3yAyyqxvMitsz0URQFkYJ9z88GqeXKFd7Qnr5NQuArx9Uz+T
	 Xu96qde5ndBaNrhkZEzxm3B8wP/rA+YGy0j7yyQPm4cr8JjHoBl+YopktDpaZKI+/Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
	b=ATTg5a2lucVc38um/XemShNyG2JE5aHTD96MnfYWFjdjJwOdGmbCMWybzsgDzbVy19S9
	 ONH6DYqsXxLuGWOyxRlU67yLHkQj0+DMvJrYJMqCFKJmW4n1qzMZjKI2Ti3WqhNmzHz/B
	 RRmp1lSVSJlRWq8N5sxs9j7C2843havW4VaddttfQ3/9ujJp3KSMJULU/cYnmeUrno49z
	 GyPUZD5Xr+54WrLDYjuRk3F0wbR9OldBEwfJS44sRNiPT5K/QstsNtOwM5ljtZ/YIpAWW
	 AFGUGwWwYwy5TeGTV93KoUA/enK94KdVyeLQ7J0FOoaxqOaEFtY3xuWlUQ/c1Nemnkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yO+KkTvF;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA6B606A69B
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 17:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAA6B606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yO+KkTvF
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso71083f8f.1
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 09:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751970; x=1797356770; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=yO+KkTvFKhSm86vap6UgVGnn9orOSO6btrddtaF/ACZfNE5PXAGrrPhOkmlMstae5d
         XYt/Dj5iWl/AmoNO9AtH4paUnG4g1v1dN3OJUa599AQA9m9Pm+2yB2vdSnICfpTmykZF
         HZqS5DqQ+BB299Tgs3XDvBxT9I7cFeE6Gq+0KFJizUl4M4YPpZl0ovP1nL6ccYtciDUp
         GbnHGbnhCiu0xhefJlMSjOisCIlNwfIuhazUdmsjSUZkbxgEAcPlKUJ6/wLH9N93ziQl
         6iM0+oZIvW5C8+HbdgU366HKqjLyxybfV/498rGrfkbhNqUTHmzv27pMZglUdMa5iYTE
         0Zeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751970; x=1797356770;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=SKNpTbs8+sdVH06GD7Sg7llVLakeGMvpcmi6y2iF9DEeRXVJzN0hNbYv88g4ooAZk9
         b/DBO+CW5q7ZxgiSRuYrP/NWvcJiPd3dWF02vLiVoZAJMKWQqgKaIilQP00Wj3i8+R/n
         6/LpR49IQeiank4yY/AjV+WVMXLwdFqbAScUJ4aBHrt/zc33ZZ8xd2M5zFVwPF8rx7Me
         g3/V9LD978EFafdHy+K/FfHLrldgMx/CIrdi4a2r8WSgf9d9WDcn/4euIwDb1wG73eN6
         /NQWC7ybFSMh5M6i79yYDarPhrPTnxFjFWvlzpK48coPx75uouCm4Hgeb7eLhTrubRy8
         Rnlg==
X-Forwarded-Encrypted: i=1; AL+hErF+bkjM9on6VVfFpiZrVB30vCxhWH9/GK4BMo6pk5okQL7vxajASgB7OlgeVkSAWSODm9wEiUNIwFM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkP4T5RVUDik7yCd7oeuZ5OgJicZ4ppyUkyaLNeZ1HC+cUXfeM
	jvYrXoVRBvVZF7PYq6V4FE19zeUjvOVmlMFEThGW3t1O4oM5jZhsw4Vc
X-Gm-Gg: AZFdTZcXn/enDfVlV4l26iNs3GdUzds0P4z6raX16m0ndKqoZ3w4714aTLo7daLGh9I
	sc+6hMcqg9Z21BP4nvIP0JwWxYKkHhobw3MAXJKbUkD1Iszi7KiLIOn6hOCwfVpm/q3/ODtQuou
	x1z6TqscxlOHElMEYfM0hvoKSdYWEMdfyEux+kzYCFpsm4Tt7zojqL2Z5MJnBZnqS8xmF7pdfuD
	sHRYNhdh5bpVgv6Y5eofXjmFrWP2C+s+HhAspRF32eiD2p44dBEaaM84kUzWXP7SvaJEUoVW6Pg
	XLrU9FA1xe4Nr+UgY2a7H9Z8IUQZ49DPNbLSG+ZeyPWSM7hRXiR0eWFeZJQmicfEsN9FZ+oV0VB
	rkPDFqA0JvS7cEMF1ooislPbFVvvqTmyUXPA/VStJ+4rKcgkhfEiXhx9wo3Z80aw3+CkGJY7ZB4
	cK7fXx0My2UxX0q/eFWlww0BstRmLtQdXS7k6bqAj/55nvymRp58i7tdq7SYg7dKG4+fPTeMviF
	cQSTD4yjHdo/Eb1m+vaIzK5xYJM7iovxemoEwCRhiwRqD4pG9CAlsTd2VbmKMFyeNv6/bmzZonc
	ljkTE8509mClnK8c4Zwx2htJ
X-Received: by 2002:a05:6000:2997:20b0:492:b1c5:6db4 with SMTP id ffacd0b85a97d-4e04c020eddmr83806f8f.26.1796751969981;
        Tue, 08 Dec 2026 09:46:09 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm462977f8f.46.2026.12.08.09.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:46:09 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>,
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
	linux-cifs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v7 01/12] fs: use goto out on error in vfs_fileattr_set()
Date: Tue,  8 Dec 2026 18:45:46 +0100
Message-ID: <20261208174557.468649-2-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261208174557.468649-1-koray.fra@gmail.com>
References: <20261208174557.468649-1-koray.fra@gmail.com>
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

