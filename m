Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480709;
	b=3QZFfRF2C+vBjf0CZ9gmmsYZqH4uafBjYeSzfDRJXSPNIgMPRu8AfUdPSctNijVQNjVv
	 n5W8S67BGUvfytCHekiZCNuVb63yAWQZGV3h2aHa0wP6m3tScejDDIRdfy2M4DVZLtbwd
	 0UqIqV0iws4iii+QfGv/oC0ggg/ry0oesoGw8QLpDjHkWW8sm2cnp/WufJdQgxWiVFxl3
	 FaRoEEQTr5gLfhPydRqI/1pew7mGbOwI7Kvy8huZp+FGzHH7Ypyb0wNJuYeeKDOBGY/KR
	 /wXHF9CUvFfopnoxyNWm/0BLKNPjkvQlh3Y2wYrmniXlEKETqFOGIqMwBXF1WvCt4Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8iOPPzkuwU1A190popXXo43PAEj8Gvh3YHiUiKLp9L8=;
	b=UHAWhcA+D7MPwgxJVk4PxJMZkdb4+UURYVZfVPfp9MxRZdZ5pUPSeaL4T6hu8TnRmjOQ
	 HKASASRVn836mkg4+wGST+eWc5DKRgNHIzh0kjJLboMXfqeJzd/DMqxSuKoEBO6tKd3lS
	 NmO/7KxZseNNPXGhu1V7IY0XkVXxTYnbWEp6vpc3yNOon9NoQFJaCVwz164zpPzH4IUkh
	 sDERTfxGPprV+5FD08XtFt4JI0YXaE5jI0At8eaEPT894zk3KQhcy4xghYe+7qdUVBMRY
	 c56nAkxomKJ2nmDke6/qWF+3Pbzf6omT9PUfpxe1iqsfQb0nUGGyY4mUVXkZ9JDP+zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vmF42AJN;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE54606D07E
	for <linux-doc@vger.kernel.org>; Sat,  5 Dec 2026 14:25:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EE54606D07E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vmF42AJN
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso17582365e9.3
        for <linux-doc@vger.kernel.org>; Sat, 05 Dec 2026 06:25:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796480707; x=1797085507; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8iOPPzkuwU1A190popXXo43PAEj8Gvh3YHiUiKLp9L8=;
        b=vmF42AJNbaSX/rQzF0HT9gj7yzQ7vwzJoK/nl3qijrAN10U05P9MlK6TdyhxJuKC99
         AOFq+FVRxiRfFE68evGVFD4hnb6BLV5ngHwtzBekkHOsey9NkCrSn/NqtKJ2hyRZJZ+X
         ZmZP3FuM+RNkdtBCIHwCGm+uMfMRWPZhJZHj3qI+nu9wCxHzf74ujxAIFPmQxQsW1Yia
         OKjc/22zYAzVru6r+904NRNEmDLK4RY5SB/0ENzQeg/LLZH9iV+wbfFxRqU/5lJIDYqn
         K2a7N/8npYwj8wgbxan8qKaVWvdUWHHTesQ2EZsZEn7dDholU+gYZzlys/ozebaPO5RZ
         sI9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796480707; x=1797085507;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8iOPPzkuwU1A190popXXo43PAEj8Gvh3YHiUiKLp9L8=;
        b=q/deXlLJf1LCsnC5k0+4aYg/wgTEp+/Y+g/4Yc65rjEiWhxIHfNy7lSc1CnjiMSAVS
         Lu4O+fLYy5kdWflJP0nU8I5+xHvnZMwtkx6YAr+fDljGTvrqB+mrg6cZIeG4idArAlxK
         Azq9hJy6pdK6fuOXgp7xPcvqSZwK+4srxh6MYDxBnMPLEltEUzNCigPYlrac0zqIH0Xq
         ViuXUYWOq1Dee0baoK6v05XexPIyyp8RhqBMQGPUyJMYJTPKqmazzB3fLNrGu9Qs742a
         inZqHOTKQwUacV7RYZpiMTff75a3IqmnFtEzL5oq9Bfogn/nDu6VLluG496v3JQoRZ9E
         mNsg==
X-Forwarded-Encrypted: i=1; AL+hErHqxmwTuCFx5YyHrZ7gMRQQ6GmYovK9QXNRfD6ZyMX1itARX13r0wd1EjVweI+ufXCPHCFvCyqioMY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+7S4FsdWidFGeM0hhkC04GXTHy62cX5d94T9IV7cBuX57b3bsE
	0aHBZxFGg3ACrM4QUCB2c4EzfUp1R6AS2tbaq/cj/Mrj9b17xUjksMVz
X-Gm-Gg: AZFdTZcuKPrWxHTvlW9TG8IGkmHN+rCNMk7Sg+3PJ/hjR7obRnVYagmAas+TNgJYH8P
	VqwLCmnZpqOwwrb/CRJcW9JX3TaNCrwAVS4t5cI94gaD0sK5ounpO4J9H1Y+meqtHMN38mgQAoy
	b/XvFAmYFj1exBZ8WLTG42oVtu823SFokbyOUPxOi7qvCrMavJ5rj3tQtMrG7PKMd9KNjLQGhoH
	PgTazbQ+3nm5akOTZgYt2fl2OP4c30LsQ8//3BEBtP8DzXpyY4EeuMrSDsd4MNLdvRX8kN0vO8w
	vJLOJIDlwhtDvn5e6axp/exiiyRSGbnOGAuq3J8mUr7HCXij2rzeyqCxZYnMpiYwcknxU8aUco0
	l/UJhGceLivzB0TIH2I/DSYo0M3Q4PWn/vuDGALOFHE7hujVHFyBeoJAewDw3Qbh/ZwYBykvFWL
	G3FsX48dwD++qOzy9B+mNKaPTUaCgK5iCZEIrRTxp2+gOsQDt/xFJGRTPWk6IFCWRQ+2C9d87JZ
	KaNZs42iIVEyFH7TGcKemwhVnIAEcmPg4B9egJ9ttSVUuiWXOVmRo/2uyMnUoSB87cpvFAkA3pN
	2F17nuL+b5siX6y7iiBv2T8f
X-Received: by 2002:a05:600d:82f2:b0:4bb:6a5a:7834 with SMTP id 5b1f17b1804b1-4bbeb8ae149mr104240185e9.20.1796480706882;
        Sat, 05 Dec 2026 06:25:06 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm10776969f8f.55.2026.12.05.06.25.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:25:06 -0800 (PST)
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
Subject: [PATCH v5 10/12] ntfs: switch from flags to xflags in ntfs_fileattr_get/set()
Date: Sat,  5 Dec 2026 15:24:09 +0100
Message-ID: <20261205142411.164484-11-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261205142411.164484-1-koray.fra@gmail.com>
References: <20261205142411.164484-1-koray.fra@gmail.com>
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

Switch ntfs_fileattr_get() and ntfs_fileattr_set() to use FS_XFLAG_*
xflags instead of FS_*_FL flags.

Add macros for NTFS specific RW and RO xflags.

Add fileattr_fsx_ok() helper to let filesystems that support xflags
check for unsupported xflags and value fields being passed.

Signed-off-by: koraynilay <koray.fra@gmail.com>
---

The robot suggested the _ok suffix and it works very well IMO.


 fs/ntfs/file.c           | 48 ++++++++++++++++++++++------------------
 include/linux/fileattr.h | 30 +++++++++++++++++++++++++
 2 files changed, 56 insertions(+), 22 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 7882e256133e..68e66e7912ca 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -150,6 +150,11 @@ int ntfs_file_release(struct inode *vi, struct file *filp)
 	return 0;
 }
 
+#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
+			FS_XFLAG_CASEFOLD)
+#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
+			FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)
+
 /*
  * ntfs_fileattr_get - inode_operations::fileattr_get
  * @dentry: dentry to report the flags of
@@ -159,27 +164,27 @@ int ntfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 {
 	struct inode *vi = d_inode(dentry);
 	struct ntfs_inode *ni = NTFS_I(vi);
-	u32 flags = 0;
+	u32 xflags = 0;
 
 	if (NVolShutdown(ni->vol))
 		return -EIO;
 
 	if (NInoCompressed(ni) || NInoWofCompressed(ni))
-		flags |= FS_COMPR_FL;
+		xflags |= FS_XFLAG_COMPR;
 	if (NInoEncrypted(ni))
-		flags |= FS_ENCRYPT_FL;
+		xflags |= FS_XFLAG_ENCRYPT;
 	if (vi->i_flags & S_IMMUTABLE)
-		flags |= FS_IMMUTABLE_FL;
+		xflags |= FS_XFLAG_IMMUTABLE;
 	if (vi->i_flags & S_APPEND)
-		flags |= FS_APPEND_FL;
+		xflags |= FS_XFLAG_APPEND;
 	if (vi->i_flags & S_NOATIME)
-		flags |= FS_NOATIME_FL;
+		xflags |= FS_XFLAG_NOATIME;
 	if (ni->linuxflags & NTFS_LINUXFLAGS_NODUMP)
-		flags |= FS_NODUMP_FL;
+		xflags |= FS_XFLAG_NODUMP;
 	if (!NVolCaseSensitive(ni->vol))
-		flags |= FS_CASEFOLD_FL;
+		xflags |= FS_XFLAG_CASEFOLD;
 
-	fileattr_fill_flags(fa, flags);
+	fileattr_fill_xflags(fa, xflags);
 	return 0;
 }
 
@@ -207,8 +212,7 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 {
 	struct inode *vi = d_inode(dentry);
 	struct ntfs_inode *ni = NTFS_I(vi);
-	u32 allowed = FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL |
-		      FS_NOATIME_FL;
+	u32 allowed = NTFS_RW_XFLAGS;
 	u32 readonly = 0;
 	u32 linuxflags = ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
 	unsigned int new_fl = 0;
@@ -219,43 +223,43 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 	if (err)
 		return err;
 
-	if (fileattr_has_fsx(fa))
+	if (!fileattr_fsx_ok(fa, NTFS_RW_XFLAGS | NTFS_RO_XFLAGS))
 		return -EOPNOTSUPP;
 
 	/* chattr passes the unchanged read-only flags back to us too. */
 	if (NInoCompressed(ni) || NInoWofCompressed(ni))
-		readonly |= FS_COMPR_FL;
+		readonly |= FS_XFLAG_COMPR;
 	if (NInoEncrypted(ni))
-		readonly |= FS_ENCRYPT_FL;
+		readonly |= FS_XFLAG_ENCRYPT;
 	if (fa->flags_valid &&
-	    ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL)))
+	    ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT)))
 		return -EOPNOTSUPP;
 	allowed |= readonly;
 
 	/* Case folding is a read-only, mount-wide property. */
 	if (!NVolCaseSensitive(ni->vol))
-		allowed |= FS_CASEFOLD_FL;
-	if (fa->flags & ~allowed)
+		allowed |= FS_XFLAG_CASEFOLD;
+	if (fa->fsx_xflags & ~allowed)
 		return -EOPNOTSUPP;
 
 	forced_immutable = ntfs_is_forced_immutable(vi);
-	if (!(fa->flags & FS_IMMUTABLE_FL) && forced_immutable)
+	if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
 		return -EPERM;
 
-	if (fa->flags & FS_IMMUTABLE_FL) {
+	if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
 		new_fl |= S_IMMUTABLE;
 		/* Do not persist an immutable bit derived from the mount. */
 		if (!forced_immutable ||
 		    (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
 			linuxflags |= NTFS_LINUXFLAGS_IMMUTABLE;
 	}
-	if (fa->flags & FS_APPEND_FL) {
+	if (fa->fsx_xflags & FS_XFLAG_APPEND) {
 		new_fl |= S_APPEND;
 		linuxflags |= NTFS_LINUXFLAGS_APPEND;
 	}
-	if (fa->flags & FS_NODUMP_FL)
+	if (fa->fsx_xflags & FS_XFLAG_NODUMP)
 		linuxflags |= NTFS_LINUXFLAGS_NODUMP;
-	if (fa->flags & FS_NOATIME_FL) {
+	if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
 		new_fl |= S_NOATIME;
 		linuxflags |= NTFS_LINUXFLAGS_NOATIME;
 	}
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 4779aaf81b9f..d62b1cafea84 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -99,6 +99,36 @@ int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __user *ufa
 void fileattr_fill_xflags(struct file_kattr *fa, u32 xflags);
 void fileattr_fill_flags(struct file_kattr *fa, u32 flags);
 
+/**
+ * fileattr_fsx_ok - check if fileattr flags and values are supported
+ * @fa:		pointer to the input request
+ * @supported:	bitmask of supported FS_XFLAG_* xflags
+ *
+ * Used in ->fileattr_set() by filesystems that support setting xflags but do
+ * not support masks.
+ *
+ * Return: false if @fa contains xflags not present in @supported or if any
+ * value field is non-zero while its xflag is not in @supported, true
+ * otherwise.
+ */
+static inline bool fileattr_fsx_ok(const struct file_kattr *fa,
+				   const u32 supported)
+{
+	if (fa->fsx_xflags & ~supported)
+		return false;
+
+	if (fa->fsx_extsize && !(supported & FSX_EXTSIZE_MASK))
+		return false;
+
+	if (fa->fsx_projid && !(supported & FS_XFLAG_PROJID))
+		return false;
+
+	if (fa->fsx_cowextsize && !(supported & FS_XFLAG_COWEXTSIZE))
+		return false;
+
+	return true;
+}
+
 /**
  * fileattr_has_fsx - check for extended flags/attributes
  * @fa:		fileattr pointer
-- 
2.56.1.dirty

