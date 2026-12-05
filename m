Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480694;
	b=b9h2df7agxtyDK20jI2T16ho7HzInw48SEiMqDBm99wiwGkuVhfmCe0aOJQUw4Del769
	 3ustsng8TQZ6LuyDu2GvrDW8F71yZRSZRItp5wz//0CmK7xHRDo2njN6dxG9nUpHfw1uS
	 YbzQzzd6AmC8QC3jG4/YSNRwMvWBc3a09x1k69MOh1wUI5EWpyIOB39xeaNBIoSx5rgpj
	 Qp3mPtADEBLyyKA5rQovSKrpweWoVXFUVvpv4vw7XV3yQGbhdos0lS8opq9GIRUiL+vPG
	 loy3dY7FQMFUgiWitTTf3YE74oZQdPt8v0LroifOGOtlycyVIFvtINymgbxK7Ky/YJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EQkE+esG007/BvNXjXEymFLPj4tpYL3A4hxMrheo6C4=;
	b=2HOQK8JqkvzUlNX689p49t7OfcCAacXBr6TvtJwf7o97VuIn6o71IFtzTkxdw82/omB1
	 F5vSDcJLn+gT1gDm8zkuGecQjVW9QXpuz3BZWV4R3g1dlYifAv0oaS3sjH4Qcp4qgv0yP
	 LarTXkh7Tu3qldxkURWowvmnz0vYv6959dwPSplnTU3qSFrl9J/fThWdGhH9fXKPf31gS
	 JFqZMgz8frquhPDz3a9ZiLuFfNME4yKMHJ6u7/IUj3AkMc7EdQVfIYSrGEVJO8CQTfWZ5
	 Ne+EYmiks08yHdVlG1uaS4mNyhagBYM/n++pwl3tXEFACeXXhu+1X2G11C7vE6kYdUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cZFF21n3;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F7A8606A689
	for <linux-doc@vger.kernel.org>; Sat,  5 Dec 2026 14:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F7A8606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cZFF21n3
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so1587924f8f.3
        for <linux-doc@vger.kernel.org>; Sat, 05 Dec 2026 06:24:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796480693; x=1797085493; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EQkE+esG007/BvNXjXEymFLPj4tpYL3A4hxMrheo6C4=;
        b=cZFF21n3Mff/+H9V/758QB/hsN4A9rhT9lf7h/MEV+NoUHFxMsVgag2smN9wRXgMdv
         dKrI0mc09YybyjLANiPlhh2ggw06U5QQsyAEcRU92NT/p4cLpAuOcvXIvOBF8EZo+RzT
         pPs9e2jAMkfXOTBa0kTjvA9hiM59N6UtKNWoQw2aBXRnAKaAXngLN+KDfK6AwH3eYGax
         I+CqcAtoBga2G0N+YfCNd3iYT76AOaBZcAEngaLzyfoEV88wOvTy8sQch/F6bL3bxy3W
         l0PmQLCSRQIt2mH49eZ6MPR9bztrLkTEAYjhrKC0zeaqwed0tyXdZCSbPUpKb8KWQ+k1
         R6NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796480693; x=1797085493;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EQkE+esG007/BvNXjXEymFLPj4tpYL3A4hxMrheo6C4=;
        b=toLKAX6rJOfCgB1BpgM79denkzNuGfLggwhOOyEAjw94Fnc2MJ6dR7btYaBuHzwmdB
         xjxV9xNxDc6FnxmYm1384vTfRvgysr1vuU8jLzCofulUBqZ0uutRbMbL2E0LM9/2ucIH
         6bo1fBzu/xpnhZPKu+/JmLL75zzxoOF2cUvmPleVeyePnxQ6ooSvZlD1mFA9Ke9NR4dI
         5VhSH2PTwdch36bMRCaxWQu7MR+G7mysqAd/OyCk7MMKNpiOV80et3PXE+YyhDfcQt9f
         onsmiPyP5CRZIkdXaIztv4qsp/tEK28+bY+YubMcVWRFhxhFw1jKa3hpHNdihQ7HD9I+
         9Oiw==
X-Forwarded-Encrypted: i=1; AL+hErHurtIqy2CcKH861nR2bl/z4foPO16stFeXjQ6eh75QD0GtXKUhEaz4KlebPiDdtjURntAT6IIpKxI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7gn5Lkfckf24F9TVflxMiVUN4f+A4JiLdqmPgNhVQ8HTmwUMh
	ErRNdynqrVj+rmjP8/7GIrypIxzxSv0dhUMt2nsuPuXXm14pR/EHKVel
X-Gm-Gg: AZFdTZfT72OCBGbI/dxNZN8bArXpWZwickYgIFyOl8zZTm74BoA355y8HoAoOgU+7dk
	G7uwTdf1Js0jUyp0kiSOuiGeQjBi4CaLSExscQ4Fj2NNR5iHOTBtnayXcQX/JynDlxVjaSG7Iup
	N/80Nlr9Pf2Y4VuqNBVh7mYDyJomHV5hUGKsuxg6iOxwiwmO9oq3uRpTxSLx+RRxECMB5cZRtP9
	Aw9I1UWr/m0KSf8BnW7RdNJMTHx53I7rHj1PVqjmXVKQ6O5Nx8v5FyBL1Dv9zm6Kxe3i468dcf3
	rq9Mey9Ds5mCGaASMr2YA43axi3O4Ekc6lRgSHQt1Vmojx4tJouCKcg/jxlbehvAMujklCA+NXz
	TfZrFNLkekEVWdUpaSQaZChxXeILyVU8TKcOIO6Ul7/Sz/sep6zNFQKKnF9VhO7VaK1QD4S4HQn
	F8QIAexGQ+TAft8ml35qW6lDWnlqeBRbdSWuYuR1z9XeYVwuP8nun50WTMizivbo7mmvS5oqglg
	bBojLGrMJT3mTs3oN4GT7T6aG6a2+LXkHHHCvLVc1gR5wFshfRnYSopDbjuJl2fnetfG/ZtQYCZ
	gbbfRLSKwDPtnHTaFXjFRvN4
X-Received: by 2002:a5d:6e49:0:b0:4af:cd40:6fcb with SMTP id ffacd0b85a97d-4d1ecde332dmr7630370f8f.57.1796480692972;
        Sat, 05 Dec 2026 06:24:52 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm10776969f8f.55.2026.12.05.06.24.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:24:52 -0800 (PST)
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
Subject: [PATCH v5 02/12] fs,overlayfs: rename FS_XFLAGS_MASK and shorten other internal macro names
Date: Sat,  5 Dec 2026 15:24:01 +0100
Message-ID: <20261205142411.164484-3-koray.fra@gmail.com>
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

Rename FS_XFLAGS_MASK to FSX_FSXATTR_MASK and make the internal xflags
collection macros' names shorter so the code that uses them can be
cleaner and more readable.

Add an explanatory comment for FS_COMMON_FL/FSX_COMMON, FSX_RDONLY_MASK
and FSX_FSXATTR_MASK, so it's clearer which xflags they include.

Also add FSX_EXTSIZE_MASK to avoid long lines caused only by OR'ing
FS_XFLAG_EXTSIZE and FS_XFLAG_EXTSZINHERIT.

Don't touch the names of the actual xflags macros as those are exposed
to userspace so they can't be easily changed.

Signed-off-by: koraynilay <koray.fra@gmail.com>
---

Sorry, dropped Reviewed-by: Amir Goldstein <amir73il@gmail.com> because
I added FSX_EXTSIZE_MASK.
(Wasn't sure if I could keep it or not)

Thanks.

 fs/file_attr.c           | 16 ++++++++--------
 fs/overlayfs/copy_up.c   |  2 +-
 fs/overlayfs/inode.c     |  2 +-
 include/linux/fileattr.h | 34 +++++++++++++++++++++++-----------
 4 files changed, 33 insertions(+), 21 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 0f2975c9b7bc..cc1621d3b710 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -102,7 +102,7 @@ EXPORT_SYMBOL(vfs_fileattr_get);
 static void fileattr_to_file_attr(const struct file_kattr *fa,
 				  struct file_attr *fattr)
 {
-	__u32 mask = FS_XFLAGS_MASK;
+	__u32 mask = FSX_FSXATTR_MASK;
 
 	memset(fattr, 0, sizeof(struct file_attr));
 	fattr->fa_xflags = fa->fsx_xflags & mask;
@@ -122,7 +122,7 @@ static void fileattr_to_file_attr(const struct file_kattr *fa,
 int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __user *ufa)
 {
 	struct fsxattr xfa;
-	__u32 mask = FS_XFLAGS_MASK;
+	__u32 mask = FSX_FSXATTR_MASK;
 
 	memset(&xfa, 0, sizeof(xfa));
 	xfa.fsx_xflags = fa->fsx_xflags & mask;
@@ -141,12 +141,12 @@ EXPORT_SYMBOL(copy_fsxattr_to_user);
 static int file_attr_to_fileattr(const struct file_attr *fattr,
 				 struct file_kattr *fa)
 {
-	__u64 mask = FS_XFLAGS_MASK;
+	__u64 mask = FSX_FSXATTR_MASK;
 
 	if (fattr->fa_xflags & ~mask)
 		return -EINVAL;
 
-	fileattr_fill_xflags(fa, fattr->fa_xflags & ~FS_XFLAG_RDONLY_MASK);
+	fileattr_fill_xflags(fa, fattr->fa_xflags & ~FSX_RDONLY_MASK);
 	fa->fsx_extsize = fattr->fa_extsize;
 	fa->fsx_projid = fattr->fa_projid;
 	fa->fsx_cowextsize = fattr->fa_cowextsize;
@@ -158,7 +158,7 @@ static int copy_fsxattr_from_user(struct file_kattr *fa,
 				  struct fsxattr __user *ufa)
 {
 	struct fsxattr xfa;
-	__u32 mask = FS_XFLAGS_MASK;
+	__u32 mask = FSX_FSXATTR_MASK;
 
 	if (copy_from_user(&xfa, ufa, sizeof(xfa)))
 		return -EFAULT;
@@ -166,7 +166,7 @@ static int copy_fsxattr_from_user(struct file_kattr *fa,
 	if (xfa.fsx_xflags & ~mask)
 		return -EOPNOTSUPP;
 
-	fileattr_fill_xflags(fa, xfa.fsx_xflags & ~FS_XFLAG_RDONLY_MASK);
+	fileattr_fill_xflags(fa, xfa.fsx_xflags & ~FSX_RDONLY_MASK);
 	fa->fsx_extsize = xfa.fsx_extsize;
 	fa->fsx_nextents = xfa.fsx_nextents;
 	fa->fsx_projid = xfa.fsx_projid;
@@ -247,7 +247,7 @@ static int fileattr_set_prepare(struct inode *inode,
 
 	/* Extent size hints of zero turn off the flags. */
 	if (fa->fsx_extsize == 0)
-		fa->fsx_xflags &= ~(FS_XFLAG_EXTSIZE | FS_XFLAG_EXTSZINHERIT);
+		fa->fsx_xflags &= ~FSX_EXTSIZE_MASK;
 	if (fa->fsx_cowextsize == 0)
 		fa->fsx_xflags &= ~FS_XFLAG_COWEXTSIZE;
 
@@ -290,7 +290,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 
 	/* initialize missing bits from old_ma */
 	if (fa->flags_valid) {
-		fa->fsx_xflags |= old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
+		fa->fsx_xflags |= old_ma.fsx_xflags & ~FSX_COMMON;
 		fa->fsx_extsize = old_ma.fsx_extsize;
 		fa->fsx_nextents = old_ma.fsx_nextents;
 		fa->fsx_projid = old_ma.fsx_projid;
diff --git a/fs/overlayfs/copy_up.c b/fs/overlayfs/copy_up.c
index c147ad155b79..20f369863faf 100644
--- a/fs/overlayfs/copy_up.c
+++ b/fs/overlayfs/copy_up.c
@@ -220,7 +220,7 @@ static int ovl_copy_fileattr(struct inode *inode, const struct path *old,
 	newfa.flags &= ~OVL_COPY_FS_FLAGS_MASK;
 	newfa.flags |= (oldfa.flags & OVL_COPY_FS_FLAGS_MASK);
 
-	BUILD_BUG_ON(OVL_COPY_FSX_FLAGS_MASK & ~FS_XFLAG_COMMON);
+	BUILD_BUG_ON(OVL_COPY_FSX_FLAGS_MASK & ~FSX_COMMON);
 	newfa.fsx_xflags &= ~OVL_COPY_FSX_FLAGS_MASK;
 	newfa.fsx_xflags |= (oldfa.fsx_xflags & OVL_COPY_FSX_FLAGS_MASK);
 
diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
index f1c6df39d0ae..92df4f5c071e 100644
--- a/fs/overlayfs/inode.c
+++ b/fs/overlayfs/inode.c
@@ -709,7 +709,7 @@ int ovl_fileattr_set(const struct mnt_idmap *idmap,
 static void ovl_fileattr_prot_flags(struct inode *inode, struct file_kattr *fa)
 {
 	BUILD_BUG_ON(OVL_PROT_FS_FLAGS_MASK & ~FS_COMMON_FL);
-	BUILD_BUG_ON(OVL_PROT_FSX_FLAGS_MASK & ~FS_XFLAG_COMMON);
+	BUILD_BUG_ON(OVL_PROT_FSX_FLAGS_MASK & ~FSX_COMMON);
 
 	if (inode->i_flags & S_APPEND) {
 		fa->flags |= FS_APPEND_FL;
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 09e32b84e02a..79371aa93a61 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -3,37 +3,49 @@
 #ifndef _LINUX_FILEATTR_H
 #define _LINUX_FILEATTR_H
 
-/* Flags shared betwen flags/xflags */
+/*
+ * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either UAPI
+ * flavor. They must NOT include flags that are read-write via one API flavor
+ * and read-only in another (e.g. CASEFOLD).
+ */
 #define FS_COMMON_FL \
 	(FS_SYNC_FL | FS_IMMUTABLE_FL | FS_APPEND_FL | \
 	 FS_NODUMP_FL |	FS_NOATIME_FL | FS_DAX_FL | \
 	 FS_PROJINHERIT_FL | FS_VERITY_FL)
 
-#define FS_XFLAG_COMMON \
+#define FSX_COMMON \
 	(FS_XFLAG_SYNC | FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
 	 FS_XFLAG_NODUMP | FS_XFLAG_NOATIME | FS_XFLAG_DAX | \
 	 FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY)
 
-/* Read-only inode flags */
-#define FS_XFLAG_RDONLY_MASK \
+/*
+ * Read-only xflags via FS_IOC_FS[GS]ETXATTR and file_[gs]etattr().
+ * The respective flags may still be read-write via FS_IOC_SETFLAGS.
+ */
+#define FSX_RDONLY_MASK \
 	(FS_XFLAG_PREALLOC | FS_XFLAG_HASATTR | FS_XFLAG_VERITY | \
 	 FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING)
 
 /* Flags to indicate valid value of fsx_ fields */
-#define FS_XFLAG_VALUES_MASK \
+#define FSX_VALUES_MASK \
 	(FS_XFLAG_EXTSIZE | FS_XFLAG_COWEXTSIZE)
 
 /* Flags for directories */
-#define FS_XFLAG_DIRONLY_MASK \
+#define FSX_DIRONLY_MASK \
 	(FS_XFLAG_RTINHERIT | FS_XFLAG_NOSYMLINKS | FS_XFLAG_EXTSZINHERIT)
 
 /* Misc settable flags */
-#define FS_XFLAG_MISC_MASK \
+#define FSX_MISC_MASK \
 	(FS_XFLAG_REALTIME | FS_XFLAG_NODEFRAG | FS_XFLAG_FILESTREAM)
 
-#define FS_XFLAGS_MASK \
-	(FS_XFLAG_COMMON | FS_XFLAG_RDONLY_MASK | FS_XFLAG_VALUES_MASK | \
-	 FS_XFLAG_DIRONLY_MASK | FS_XFLAG_MISC_MASK)
+/* Flags for fa/fsx_extsize value fields */
+#define FSX_EXTSIZE_MASK \
+	(FS_XFLAG_EXTSIZE | FS_XFLAG_EXTSZINHERIT)
+
+/* Flags supported by FS_IOC_FS[GS]ETXATTR and file_[gs]etattr() */
+#define FSX_FSXATTR_MASK \
+	(FSX_COMMON | FSX_RDONLY_MASK | FSX_VALUES_MASK | \
+	 FSX_DIRONLY_MASK | FSX_MISC_MASK)
 
 /*
  * Merged interface for miscellaneous file attributes.  'flags' originates from
@@ -69,7 +81,7 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 flags);
 static inline bool fileattr_has_fsx(const struct file_kattr *fa)
 {
 	return fa->fsx_valid &&
-		((fa->fsx_xflags & ~FS_XFLAG_COMMON) || fa->fsx_extsize != 0 ||
+		((fa->fsx_xflags & ~FSX_COMMON) || fa->fsx_extsize != 0 ||
 		 fa->fsx_projid != 0 ||	fa->fsx_cowextsize != 0);
 }
 
-- 
2.56.1.dirty

