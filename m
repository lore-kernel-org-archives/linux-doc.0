Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795920212;
	b=UIjnUAn92Ic7XF8+qvvJNs2bnTkGe8lLdJWxSD+dFdTg3gZ212ydniLP8UAxgRlqCK28
	 p2+J/TceDUoH1AgU7A60RnBDmCcTxivZbEgpWHuOEVYykqee2c6VLI8H3jor1gR+cu7cz
	 8EgziLktx4DYQuOkZAoEbN/B0YrW5TBwlqWG4ZAU8ikEj2LniPytp/1tckUEGteeI3OZp
	 eHudyQHOmHgtTFyEU+t2C9XaCECDwA+w7R21uA0ShBLkGu3jw/pMXlTSEFUmxbYrgCoBy
	 jENlinpDKe6Jq3aJutYf1h1JvOJQ/bTjLVthNVNENl5/xJnENXm/rMDklx06I7cN1Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795920212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mfpEhfbyhPi8fEOS+N1QHzNJFz4cU/NZgKWTwuKYJ+M=;
	b=b56w2Df4sN/ehj+SEOOzxt5bnP5NYNMZmtjLAb5+o4BqfjbMfYKGXK7lB1zdbNHHFbjW
	 BfaVJ78iDEabb5qCn3H2AayPIcA4dFR5qRwycYz8xqjFhBQ8bncu5pGvmfKrzb6kqT3cc
	 vqFam0KaEvHLRadDQDBTBJLdAojj0bL7aGudU6pKA+wEk5UcZdUzTdk+BiIGqDet4gMlL
	 UpZ5wd7tLxSdEAPfz3Q7qzE77S/asdh4dqS3E1ZwQOFr8M1Z4b+MwzYzZ4ZYjvzWXT9BT
	 ShVImv5LWlhsaEV8AL2ZSm4hCYG+mruhDNck62GqSmy4Xc492KS8LMhbNF5yvAtEUzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0fSQRdE7;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C23C7606A68C
	for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 02:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C23C7606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0fSQRdE7
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so95159735e9.3
        for <linux-doc@vger.kernel.org>; Sat, 28 Nov 2026 18:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795920210; x=1796525010; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mfpEhfbyhPi8fEOS+N1QHzNJFz4cU/NZgKWTwuKYJ+M=;
        b=0fSQRdE7qkwEoPatP0uwNSzPwAcK54OhJ7HG6Lsa6xE5WIHGK674gIWkcgdBYFh9Co
         uT825bCjE+f2QDnx45FLOQhL3QGAOWZv5m2epeyCxL58fVQZkeJ8Nt2OIJ7upmBopfgc
         bvVmpcCQGr1JyLejGGhxtT0Nf7DwRvmuJLDqI6EoVTsyxrI0ia6ZqlvHJHaAzF7qoy8e
         kF5KaoYQG44Gt3xvCDxl60rvQhico7bK/zbXfU3CH+DjGumhTJq8eLTJuCxNtkaWBoIT
         NSwWE70LcabHGd45eLsGL2DEUrpoFSRDwK0f4U/0g/QxGLXvoG8WNnLI809U5XNQZHxD
         Vsjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795920210; x=1796525010;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mfpEhfbyhPi8fEOS+N1QHzNJFz4cU/NZgKWTwuKYJ+M=;
        b=XzwV/cvmKA1QXoJiRCk3H/viXc8fH18Tvgz5ntdMYTPFfiO2gYw1zeGmvROvL39lcJ
         DCpu7DHcXiTEG9kLoUSaBEZlBAMjcNTUCPB46DcsgJU5jRwb5+H09a2k+bPsxf2aM71A
         37+tjCdQ2WNSD8pP8eiJ1YjZHsN/syf+si03CoWnb9KY0yxEE8dKEHYf9lCHp2Rw01ZT
         V9yPmvzHkMHmuYxKzB0tz6PgxrYFr5H/bFZhZiwvc0rsQqX0tET/5ZQzdQ4lFS6T3Ns9
         XaeceOGvJurCXYbzqpXVwKaVzaWfLOfNDtXYJgbgUnNPmB5xDwuMbC0hyx4fk+k+9fD1
         8nBw==
X-Forwarded-Encrypted: i=1; AL+hErFniz38v41fo/3Ho77hb9IbgZTYfZppkIq0z1yUk7Gvw3SCXCd23vAqY4s+SXB66DFGbn/V63pqfYA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/xHcqiNKfR8PjcI8//la9OLqe6maPPKMFkKkdWBiMvJLLxW9ct
	GEkJ4f8vVrXzGJkr9GwUsSjHQD4p7PCjwO2qbfejwATfxNA63KzWFvZZ
X-Gm-Gg: AZFdTZeMDWGbGn646uLnjYHWG1UoR+sNYatgOhjpfjTCbtXMqhGzOlslxqodXyJBJdx
	PBb+77vasK0NAAkE211+0mQ8pHlkHBri3wYtg2Kn6Vdw2GQChIhryutHBKoCGCqIAY6SFT+eudS
	5XIdiY5IORK7KrS02HcklvK0SEB+7VIcwYNA6f54azXFgMhhLF8BBVqiPN+qyVQq4Y1FTjnRACD
	J4Oqq0gCXBx0VG2JgOFCje+MO8uZ/g35xWWyuEJ9O5bjYm0wq7cfss4V3+BHrO0n9sh2Tm8NGEk
	1fADAeOErFLzfSpgwmANmufiOrIvE1g1pqgB27PH/KFPUv79MNf6kLkglNwEwQ8f/zbmGEyPckm
	xSdHF2M/SSHBP4S00FMm0IK+YfqLg+5fgcYhnes0mSN4AwAkDvRIzFk0EkuPm27d7bawZAQAtaY
	ICs9RyF0W4AVYQGqdS7VjoVh3iVqHsi8jCzGjjME05W/Fc8NKTqEr0lZrg4SENw24ocLHtocBao
	JaNjM4I+JlMuflVv6rHa0bDNzVCamCm090OfhCUsnvaQF1fh5fZIBA8/2Da6ovp3E15RtT43tA0
	0Sm/RLq/gMndkAZHTa4niuzqaPjN7VjX6ywJYp4UIOi9uw==
X-Received: by 2002:a05:600c:3113:b0:4bb:693e:4c8e with SMTP id 5b1f17b1804b1-4bb88816a53mr622456625e9.21.1795920210127;
        Sat, 28 Nov 2026 18:43:30 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110ba3sm46551960f8f.35.2026.11.28.18.43.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 18:43:29 -0800 (PST)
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
Subject: [PATCH v3 1/5] vfs: use goto out on error in vfs_fileattr_set()
Date: Sun, 29 Nov 2026 03:42:29 +0100
Message-ID: <20261129024233.2361718-2-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129024233.2361718-1-koray.fra@gmail.com>
References: <20261129024233.2361718-1-koray.fra@gmail.com>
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

Signed-off-by: koraynilay <koray.fra@gmail.com>
Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/file_attr.c | 45 +++++++++++++++++++++++----------------------
 1 file changed, 23 insertions(+), 22 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 833e03810b24..40d6518f1d8e 100644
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

