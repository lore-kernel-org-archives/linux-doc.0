Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827206;
	b=0w0uQGQ1nGNff/YOr6cd7s99zxod2iHSRvWpecYAtNcZ4cPKPvxTSHmvZwKHo5oA/Ld8
	 VhvRLd0tQ2H6Cy+ommK3lhAFnKATCMcGbmEn/y/rG8i5E+i0nDPhIQ7708IrVzRihJHB0
	 k31yJ8Z/IjYcvT2cUTOwnVqdUSwgwSFEq9fNlFuC3qvUbii4MexdSiXg76eFSVFPdwVij
	 Q5EjSUd5f/924bzKzMcdJk2qrTn2juEG+SdotJYmGGJhiIDUQePp36LReL//cQqLksvUu
	 y13mmnKHtfK2qKCG3BblDeMsDMx15Nn0vVnv8d/rHw5bMe0djk4b0Lve+xgJ+B5av3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
	b=scNmY4uPEDtjynf8N6BRxAi/nzWY7ERBwkqnJZm193nUKGaS+mPZ8Hq9kr3fCtKK5bS7
	 nVSlRIyeVWxZDnKpuI16caSltsN2ZYvISi6X5bu+TK7R7xp6/kZ5DHGLZDbR89zCXCR4k
	 06rI6VGEFzL5BprsQQQmHK8+sJBNdGNPBqrBgfDToGkLhMN6JJe5b2yRZjK4WJqthQQuL
	 eb+d9GSsW1mbKULKSFRIcDo0E5xk7CqggsLqLhf6HZa99E5cbGdZRMskbpYzhFEjixZA+
	 kTX29etgqqwsSti8HiqbSSx/TBfJ/voqmB6rqqaDuSNiwP+oJiWWodRfWJw5CBxgD2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qgveiqCC;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3C16606A6A2
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 14:40:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3C16606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qgveiqCC
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo830132f8f.0
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 06:40:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827204; x=1797432004; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=qgveiqCC9y8wloi7sZCkLN7wmIgVt5O4TilhdUei4+ujMzMVygtrQLs149HXEIMdza
         tJEFfPDc56WC6t9OXAZp4IMBNj6M48nrA7fFv1us/cHU5I7OSydQoCHE24DUxnYglg2p
         /tRzLWUJpYZgGno5/9yt90KuIa5pbnE3PUzChy7+hpw8qOd7oZpeEUEkNqt8R/MEP2qW
         L13VSfqNKVWpasEVd1mdLM+Qjn74XmeO9TFtheTUaScYclXfEeHCWL5uX/B7PLn1RwhB
         /xlH8JgonH2hyIiB6Zt3t+74ttowg0ybH5EHs4c0zGKgSC3gkv4t4e74/CEHjtUOmJVH
         brIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827204; x=1797432004;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=XVXoGTI0kvwT4GOIjwv2uMgL34CEuKjjBMZQISsmm/6e4fDL+T7YnIOs+6AdFYqaWu
         aC9GahskCJ8e1XBrqmJaIuIuGg9iSItC6Jfrrly0dwhVR44CWTAPxy8DFvYdWcEG8RIh
         hpXoUzie1+eRVP0FUphpwETX5vtrbuFPwLvNG5pOTzQA/BSjOMRzBMZ+N7HYJJW6Fi12
         2XYC6b4xbXVJGt2E5/xaeY+yd7Ox+McSEKPyY/q2JWDB/QV8+U0v9WrMdGJUdsQZCwAk
         AuD7T0caIazF9DWdZI+KSAYJfgkbDd8cQxd7hoaFK3+tTw2r7i1WUV/ZZv1CkMAsNEqa
         DmUw==
X-Forwarded-Encrypted: i=1; AL+hErH5EAmzggf6+PTCoWc0ORiWNG0GUiTQ5ebOpfM7wnWLbsIJQFoI6BZHUF2QsFTVith8pyyhAqTdm1w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiVdBob+8f6YxLHSuviH5zMlMvEjRPeil1lHYuV8OU41xTkdyc
	/Vpsc9p552gxKZ6HkUXnFrCYR/kuH9toi7l8lcxRVMIYNY328BfUQ2+LIbqsFi9H
X-Gm-Gg: AZFdTZe+LoEMVyaNY1X+YISXnM2wcPUpv9Olq6h1Ix4v/1BzmejV7ZqUjNlVjT0H0qC
	8Lavfc0oQOi8QHdGpv4+a2YomqI+Qa3TiJrPk+VZoPoaqR2LrdcOf5lDiPwXrJD6KH/Y5PVtmvH
	gvKmlmkK4JBZtNtUZRLpqWUFAMLBGRJv71Tl6SBz79NO9sLaVOiYShvCNaWMtpD8ardu26cWMk/
	pmBKR+sOiiGt8sK7sT76BF2l25XZ/1lGryHxuuLEd8BV6Iy6dRu1s3uPxR7ieVcryDDdvgs1gWV
	s/YJHmzii0IaCiO9y+7HOsV2TQ1jdcA9kxqWbgK+veIxNV0qAEjIcf/s8IxpkCpaEYdsPg3Q5IL
	MsDCoiP6R+QNflCOonDxUDAyVdQHT+SSGQEd7rLwCZ3O0dpkoPfjin9HDGLiNJ0DdCmDU9k5JCH
	1Ks6TU1E4hTmMirmxkDR9Lz+MBhCSe40hfiOkBEYG9HiBPzCc70VYy31SZKJb9PYYumOPINv8xd
	ZMOcD/5hTka3StzZkzBFHYGh55aY0hI/x+P7O3hYYKumuFEL0GgaSV98pZeDg9866ftofZ8y6q2
	S0gZC80ra6D4B5FoW+ExG0Ms
X-Received: by 2002:a05:6000:2601:b0:4e1:7594:a89a with SMTP id ffacd0b85a97d-4e17594a8eamr883866f8f.2.1796827204242;
        Wed, 09 Dec 2026 06:40:04 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm6256065f8f.20.2026.12.09.06.40.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:40:04 -0800 (PST)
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
Subject: [PATCH v8 01/12] fs: use goto out on error in vfs_fileattr_set()
Date: Wed,  9 Dec 2026 15:39:40 +0100
Message-ID: <20261209143951.211723-2-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261209143951.211723-1-koray.fra@gmail.com>
References: <20261209143951.211723-1-koray.fra@gmail.com>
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

