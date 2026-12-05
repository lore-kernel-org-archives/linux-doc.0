Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480693;
	b=KCRXZniDT5cEKkymlNJ4NOBsFzbMVc4FTOCHIhuZyBn6CQIUy26sobSinG1B61U0cvOq
	 ZSUDXAMgm71gT4+d/Nmr5LsOoKhgLFFnvRhcbwhJ5Q4SoxvX3y5bU6uYaSeAQxL0Binpw
	 ZB8zwggfN6xn6a+kTIpLCy1OGsxPtYbQAVE3N8lK4QOCgy22bNfJvF+yWHZH7GnyF4RPC
	 b1n67SzYshSl9MAsOfcYhziMHXIyt57qVujWnzdjoi/vTGsdjSkyCVMnp0C1YateIycO9
	 TP0hSX+hGdW/g2f967Z/VvpzthQOiTuVdxiVbnX5zO7HU0c5THwglrNkbksH2Ok5iVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
	b=WdnUCXGu5ilSS5o3AcxCrsdUCCRwEN7DOSuDoBqdSCKJi9p17CIwt+vqcP8kiZkpx9LY
	 MjqJaFCLVz1C7Oduf9rCpSm52cPDhQBy4V3oXA/0OP6IUEmu+zXXAq0p4E+MMa1vaRcZw
	 Auit4xOTm1fIZ6DS7au+8V6BZ1lSliCe4KTeyejitqxVLc0rPaNR735NYa5/JMvrq4WUW
	 RNOtWEULamq7EsHw0Swii5/2t99xiZoy/Roo8jb8mPstCbgVyr0/tcfs7W5psgwprCgbb
	 pSimP48casZEnsSuHTdkv+zSlWNe0Cv+XgoP911fvBG3MsNJph/zZtJyAjuvGlG7yIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="y//Px3HH";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD0D606A691
	for <linux-doc@vger.kernel.org>; Sat,  5 Dec 2026 14:24:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFD0D606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y//Px3HH
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-49412eb1474so948186f8f.3
        for <linux-doc@vger.kernel.org>; Sat, 05 Dec 2026 06:24:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796480691; x=1797085491; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=y//Px3HHdFWz3y7tZIO4/Oj/6ovrqwoOz+qO6XargpWcsRaai5WWsnU2aRohONFUB9
         4Y/5sWR3ztaYxxNl8gT/kHdqobWjWD17hdq6aIvQeTF3aEcVJhhaiPGAlkNUaNjCTrt1
         rLmkE+UHwzMSHQkav/SILivZAyMXtReUPBC+G2wvNhloud/dGiAjmtlSNA7z+zNhvPGI
         JKu+TEiDuo244Iz+ltwHD7XsESeX0O4H027JdoGCcNZlQ5s/5vnXA+7P4jePg5fcvt4Q
         vw2Q3AWbCgDF9phliB+9ked38smzPlk68DT1e3s+D3e6ACEgp11AXcNDEekgz6iO8UYM
         /l8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796480691; x=1797085491;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=XdgMSWI8UYArLfQC48paFUZchPkWx93oNyt87TwPcaXopvU/mdJDCX3S8gj9Hf2NjC
         9dN2c2T3qwRAoQpCUWmADXouEL+bktX8vjTYuhwPhcTdiXYYeWdEheK+o8WPuU+fAdfd
         REfs+Zjr5BlJr+YE0sPlZYi9gaVmwTXvEIOGZgHNejX4doRxhIoPdC7bpxrbQHWA4dvP
         3JLf+EhrT2taLLNJ0jJJCB9g0jo3FCgbVecco67ZCeLmp/S3jFLQZluHXXpnyAV7CZHh
         yPQ2BBgbdPDjPuTknJmtmKrGQmv8q60N8Gp8HQ+2YiOj1CpAvGlH2Fn1qY45qNKd4Ach
         hSbQ==
X-Forwarded-Encrypted: i=1; AL+hErEw0ZJEjW4DgdTBI6kvGWlYxX7MPIS7pvl7eo7VNS2I/K35SDouWWh646e3WD/aHsPOqrvfBueqZBQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOSssu2cLZbtgPCSEbCG8NYT0HKn0lb26yBREoqv4wbZ0PpiCf
	4JRlT2EHyvbKtQLLpPImfNGd6A0VFNkZvG8HOHikmv7NJ5bnH2hmDnb+
X-Gm-Gg: AZFdTZes37VYQbfC1qTSWSG5sPPhZHopVw8HCkNQfdLOTiFQasHRtL17EhR8wkS7MzO
	svmocK/JAi4BmSMOwfVduk72d3TlMmhD7ngNLvQni/FWSltnVtoqWj+I6MFLZP8LZlBleL/Dlrj
	N4eV0cKISQdtcAEiLWQQsz1jb1dOpIw7+H0RhBLYmKm4nktnav/RWYkBNKuw4Zcc0QsninG+R2w
	Yb3RI02zVvTDNqt/dPzkIVntLDrx6krCEC5ffE3G0t0dwOBNf/z7uWSoPdKWCbmeoCz2Bx61tNG
	MN+ifC13wgFaEswYaLnQSrVYbMIt+XlNLsRVTl4ygeAdjRMxghmY/QCp1Ojeovpbh6VgnTbO4Rz
	Qq68iBSCgygKRHInS5Syl0oaoopP4IefcOcpICjD6Lxzm94PLxcQ60LpwHst/K0/J93AwpJvwXa
	9AgdNjM5hqBUDUCtkTwYqSIPBc9AoqHpjw4yFgnSWx8Tydrbj3lx8CsaWGuMDJZScsw1vOzmeNj
	9AIwspwUrmbqtfeRa9a/Ez8TRkATuth85ZnhAskylgkCl9SNZqRyzyXFFvNDThQ8H4WRYcVpElG
	UF3GlEHKmF1QvYQKyiaDqQ5a
X-Received: by 2002:a5d:63cd:0:b0:48e:7b12:ac9f with SMTP id ffacd0b85a97d-4d1eb7d825dmr7656366f8f.40.1796480691154;
        Sat, 05 Dec 2026 06:24:51 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm10776969f8f.55.2026.12.05.06.24.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:24:50 -0800 (PST)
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
Subject: [PATCH v5 01/12] fs: use goto out on error in vfs_fileattr_set()
Date: Sat,  5 Dec 2026 15:24:00 +0100
Message-ID: <20261205142411.164484-2-koray.fra@gmail.com>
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

