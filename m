Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827224;
	b=D7GSQQUhRNTvIQDgPKt8vsQ3T/j1K3HKJ5ZZiEH5iaGjaX8yGUdIProbwWBM4McwCm0y
	 lNiM93BzsCx7z3kXZEXVwY/tRkBUjNnPy5dZZyWid9tCme7vp31Jwez0iq/HaxFXi9KRm
	 fNiHyJI9eJG+GwY7xpgrTZI1fa6MIN966IhrAGDHwAPZAooA3XA2oVMbPefO8cklyTcLW
	 WypYFuTNhbgk+7LjTNtwtUzPKzZ9e9vJHuEeEZnChq/28zUVdKn+o9I1ZjxmFhMycXP1P
	 YrCC1W1SaT72IfJIA2MsMayKVkOMiEocgItzRdUipRIftcjujjZxGpUUEuoxnatToWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZSQhod2pawDGF1AcACfrBtSG1POugLRSJPXGc3hPHBA=;
	b=KILxZ75YNqHtnrloDxjSZh6Q2JZR9ta7MJlq/7TrYL2nepszJCxtSiLuocKOwiSiioQ/
	 n/4P9xH9UzDy6cccvmBBEjGrzTkWr3I78up+pJlOHA+PMv4Aj274/Suca0bGQoI00MEwB
	 SJq6Z5JPqVEAlNS0au+S1VXi7E5p/C5GjbQI4xrFyLfODTEI/nkyvYqgOJtql4mgLI/0e
	 BCqBgstCmtaJwtU+fuNkklBIs/Y/m36y5FdNEhAA/6Zvcmml5qvn+YqjBVA26oq1Js9se
	 3E1PR8wynhELLSHwNGYU5Duzsli9C9OWJoIf6mY328WDOeI9vMhWVugxiJS6ZvZIpOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x08Hhopn;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C60B3606B407
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 14:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C60B3606B407
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x08Hhopn
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-49412eb1474so725056f8f.3
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 06:40:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827221; x=1797432021; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZSQhod2pawDGF1AcACfrBtSG1POugLRSJPXGc3hPHBA=;
        b=x08HhopnJcRrTINsAshcW2zEHTcq0ytK2avZR41fmWif+6HJx/lzAiCi49mjJvyoqn
         W21OysoIrvcE7kZVw7iX/5Htu6M4RilBmHzcQ3Tn5PRURfLMBsAMI2nFwIWgYhUYLk64
         WoAHtVCVULijCt3/y9Hl2iMQuA6vSMS3FEPix5Szt4U80UWY0P9ox01AA/WnOUqWLpd6
         IetpP3eXr1oGzII5UVXSOin+dc48f0/esuu2Zv356pfyBHR89JiYR6ffC3/e/D2yuqYe
         jIYmfKNR+lZA+djSt4U7t6oCoTMkggxU3FIrNn70uSXqni5To1fxfm3WF4epH8oO4O7o
         yTnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827221; x=1797432021;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZSQhod2pawDGF1AcACfrBtSG1POugLRSJPXGc3hPHBA=;
        b=RCQ+048rEMvlPJcbU4E/xGmCVXi8xYTfalFHFUBjBwlkcgUGcxZUBwDE1aui212oXo
         k+M+qW1tH3CoVE5tnhgnLAfHiw6FL3xOKzNllqtyIOvCrCfe2quZ+CqwvloIeurUICGp
         lBqwB/vQXLoycwInR8mN8W40hmJKX9OmvYXl4G4jD+vpAy9bjcqjKwKJROnIA5IylGMC
         lTzb+xBvCzvbJuvPTIZz1QOU/bD/tJ5F9IHr1gcVozTnAhLjDKVYZZJ0625XwbcmUPPB
         OKnoH4PCjxfed1nfrqeyvoNm+hAAM9fCuin9Kjz8kMSBl3OQB12+FaYV5fUaH1V1fzFx
         ElnA==
X-Forwarded-Encrypted: i=1; AL+hErFkth52GhxZ3rA2eOlv+Ktm2VrluUArqURGk2pz/CldrUo3a+fj/TC00oD0XHD7FIlDi9EJJqyTwY0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWQFKKLbRQE0vu4Fx7Wm42UioS4s+Tl3Vt2vE+ucoVRoNFrzxe
	SgvEHFm9Z7qpFBFzvrmpEEYdqCqRaZx9B9jjJlF+6KrjlO4BrONvUJ4d
X-Gm-Gg: AZFdTZc2JDE7OLo88TA8BkQydo9pIeZsQSOJXS/ta5U2Evgb4X+zCCcwnklEpNFOPUg
	otCvOT+/yck5FTuLfVGZdHWnntCw8j1ixuCMnEiFioVHrdssnTQLZvhiF2A0ZxmJcWqY2yBVS5K
	EGtV+ZJgeS9YTjwO4MoA8ETVMijq8LY+zuu5Fi75LtkRfHTqlidvAXVyJBD+mUqBoztbEj0Vhts
	HooKrJuncvAM0kuYdkEGsCOQzbTylxRcaR/075AE20L3DEvcpju1Ppmepi33X8NSQ+NxGiMEkjq
	dr6jlzMxNCbI4xeQh9+EXCCdNpq8oMP5PV2pKBZ4xn33GpPm0XJf/86jAhuExCKQrs4zIniq1fi
	4SHy1VE+gNpe8jU8Szpg6rr7Pev6N9J1gz71ccKhQ5tcgJ6UoxjoFuFBqCtOKW0ShghgRsvWmbZ
	BPEVBk4VSm7/CA3QZy5HPTgYovurPNAwgmu0zbHXhrpoOYYj+R8FJDiCKFTUaSTXlle74Gm6Ywv
	h6tX/VKgL+2UqtRVxcUnvt4pkFLMJhjuh2whC3VDuYOYOK4w2XAMvzTJOmRp/wC5PnYuk9DPItm
	d1cQxXRpOjoxUZbe2ngz7UdUD3DbtjEtAkdDgcmweOSU1w==
X-Received: by 2002:a05:6000:460b:b0:4bf:2f54:8389 with SMTP id ffacd0b85a97d-4e04b4a3653mr5155092f8f.9.1796827221201;
        Wed, 09 Dec 2026 06:40:21 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm6256065f8f.20.2026.12.09.06.40.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:40:20 -0800 (PST)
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
Subject: [PATCH v8 11/12] ntfs: support the fileattr API masks in ntfs_fileattr_get/set()
Date: Wed,  9 Dec 2026 15:39:50 +0100
Message-ID: <20261209143951.211723-12-koray.fra@gmail.com>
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

Add support for the new fileattr API with masks in ntfs_fileattr_get()
and ntfs_fileattr_set().

To check for unsupported xflags in the masks, add fileattr_fsx_masks_ok()
helper and use it in place of the previous checks in ntfs_fileattr_set().

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/ntfs/file.c           | 67 +++++++++++++++++++++-------------------
 include/linux/fileattr.h | 31 +++++++++++++++++++
 2 files changed, 67 insertions(+), 31 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 68e66e7912ca..f20fa46c0d61 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -185,6 +185,9 @@ int ntfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 		xflags |= FS_XFLAG_CASEFOLD;
 
 	fileattr_fill_xflags(fa, xflags);
+	fa->fsx_xflags_ro_mask = NTFS_RO_XFLAGS;
+	fa->fsx_xflags_rw_mask = NTFS_RW_XFLAGS;
+	fa->has_masks = true;
 	return 0;
 }
 
@@ -212,65 +215,67 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 {
 	struct inode *vi = d_inode(dentry);
 	struct ntfs_inode *ni = NTFS_I(vi);
-	u32 allowed = NTFS_RW_XFLAGS;
-	u32 readonly = 0;
-	u32 linuxflags = ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
-	unsigned int new_fl = 0;
-	bool forced_immutable;
+	u32 linuxflags = ni->linuxflags;
+	u32 rw_user_mask = fa->fsx_xflags_rw_mask;
+	unsigned int new_fl = 0, mask_fl = 0;
+	unsigned int new_linuxflags = 0, mask_linuxflags = 0;
+	bool forced_immutable = false;
 	int err;
 
 	err = ntfs_emergency_state(ni->vol);
 	if (err)
 		return err;
 
-	if (!fileattr_fsx_ok(fa, NTFS_RW_XFLAGS | NTFS_RO_XFLAGS))
+	if (!fileattr_fsx_masks_ok(fa, NTFS_RW_XFLAGS, NTFS_RO_XFLAGS))
 		return -EOPNOTSUPP;
 
-	/* chattr passes the unchanged read-only flags back to us too. */
-	if (NInoCompressed(ni) || NInoWofCompressed(ni))
-		readonly |= FS_XFLAG_COMPR;
-	if (NInoEncrypted(ni))
-		readonly |= FS_XFLAG_ENCRYPT;
-	if (fa->flags_valid &&
-	    ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT)))
-		return -EOPNOTSUPP;
-	allowed |= readonly;
-
-	/* Case folding is a read-only, mount-wide property. */
-	if (!NVolCaseSensitive(ni->vol))
-		allowed |= FS_XFLAG_CASEFOLD;
-	if (fa->fsx_xflags & ~allowed)
-		return -EOPNOTSUPP;
-
-	forced_immutable = ntfs_is_forced_immutable(vi);
-	if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
-		return -EPERM;
+	if (rw_user_mask & FS_XFLAG_IMMUTABLE) {
+		forced_immutable = ntfs_is_forced_immutable(vi);
+		if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
+			return -EPERM;
 
+		mask_fl |= S_IMMUTABLE;
+		mask_linuxflags |= NTFS_LINUXFLAGS_IMMUTABLE;
+	}
 	if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
 		new_fl |= S_IMMUTABLE;
 		/* Do not persist an immutable bit derived from the mount. */
 		if (!forced_immutable ||
 		    (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
-			linuxflags |= NTFS_LINUXFLAGS_IMMUTABLE;
+			new_linuxflags |= NTFS_LINUXFLAGS_IMMUTABLE;
+	}
+
+	if (rw_user_mask & FS_XFLAG_APPEND) {
+		mask_fl |= S_APPEND;
+		mask_linuxflags |= NTFS_LINUXFLAGS_APPEND;
 	}
 	if (fa->fsx_xflags & FS_XFLAG_APPEND) {
 		new_fl |= S_APPEND;
-		linuxflags |= NTFS_LINUXFLAGS_APPEND;
+		new_linuxflags |= NTFS_LINUXFLAGS_APPEND;
 	}
+
+	if (rw_user_mask & FS_XFLAG_NODUMP)
+		mask_linuxflags |= NTFS_LINUXFLAGS_NODUMP;
 	if (fa->fsx_xflags & FS_XFLAG_NODUMP)
-		linuxflags |= NTFS_LINUXFLAGS_NODUMP;
+		new_linuxflags |= NTFS_LINUXFLAGS_NODUMP;
+
+	if (rw_user_mask & FS_XFLAG_NOATIME) {
+		mask_fl |= S_NOATIME;
+		mask_linuxflags |= NTFS_LINUXFLAGS_NOATIME;
+	}
 	if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
 		new_fl |= S_NOATIME;
-		linuxflags |= NTFS_LINUXFLAGS_NOATIME;
+		new_linuxflags |= NTFS_LINUXFLAGS_NOATIME;
 	}
 
 	mutex_lock(&ni->mrec_lock);
-	err = ntfs_ea_set_linuxflags(vi, linuxflags);
+	new_linuxflags |= linuxflags & ~mask_linuxflags;
+	err = ntfs_ea_set_linuxflags(vi, new_linuxflags);
 	mutex_unlock(&ni->mrec_lock);
 	if (err)
 		return err;
 
-	inode_set_flags(vi, new_fl, S_IMMUTABLE | S_APPEND | S_NOATIME);
+	inode_set_flags(vi, new_fl, mask_fl);
 	inode_set_ctime_current(vi);
 	mark_inode_dirty(vi);
 	return 0;
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index c57b0482fb07..c25ff99708ee 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -131,6 +131,37 @@ static inline bool fileattr_fsx_ok(const struct file_kattr *fa,
 	return true;
 }
 
+/**
+ * fileattr_fsx_masks_ok - check if fileattr masks and values are valid and
+ * supported
+ * @fa:		pointer to the input request
+ * @allowed_rw:	bitmask of supported writable FS_XFLAG_* flags
+ * @allowed_ro:	bitmask of supported read-only FS_XFLAG_* flags
+ *
+ * Used in ->fileattr_set() by filesystems that support masks on set, instead
+ * of fileattr_fsx_ok().
+ * See Documentation/filesystems/fileattr.rst for the full filesystem contract.
+ *
+ * Return: true if @fa satisfies mask invariants, only requests modifying flags
+ * in @allowed_rw and only contains supported xflags/values, false otherwise.
+ */
+static inline bool fileattr_fsx_masks_ok(const struct file_kattr *fa,
+					 const u32 allowed_rw,
+					 const u32 allowed_ro)
+{
+	if (WARN_ON_ONCE(!fa->fsx_valid || !fa->has_masks))
+		return false;
+
+	if (WARN_ON_ONCE((fa->fsx_xflags & allowed_rw) &
+			 ~fa->fsx_xflags_rw_mask))
+		return false;
+
+	if (fa->fsx_xflags_rw_mask & ~allowed_rw)
+		return false;
+
+	return fileattr_fsx_ok(fa, allowed_rw | allowed_ro);
+}
+
 /**
  * fileattr_has_fsx - check for extended flags/attributes
  * @fa:		fileattr pointer
-- 
2.56.1.dirty

