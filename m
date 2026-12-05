Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480707;
	b=Gy50sgjpl51QjrnXf2HsQ3726d9UEpJJUypCy84vPe0NAoI6+PDQCBvNlOYlry4NWE1m
	 FgzU+1CX3iJlxEhjb/5MGvtPnKankHfNmPemGHVhUv5RkMStuuZucrk45IJstWlebAOfI
	 D7/41kiunoUWqWIKlAazIuJ0kGqf1D/w5H6LhjDwqlfFM7ydnXhgYeNio07XRWlzfF8gz
	 ln1784IxUyiHFznNTyRmbgXzXXhZdb+myY5BJwzvk6VJbigu6OgeQiMt4XzCi0guxoYta
	 /PnBXcoz1kXLoEg182Pw50IMgQNKkBRs2wj4e8GfdGLKRHGrcxDSK3p1QI7Bu7y8/TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cBSDOEpHp6fGnLhu/JvbA3a/VYza8KhbvdWc4wLZSb8=;
	b=Ban9EDH9Ic6CwDEEMq+ilUPy7HYrsRxptOhrG3pKpy1OHiuGaBtxmF4StjnotBDcJc9X
	 TUpA+B45GheHCC7S3fu5thhGHClZuqT0uCMNSDQhp764ahlyplqle1JrYj29U+nje6aLJ
	 7aTOTUrYUux+iCKtUhIQ1/eYOQZCzynkF22RKkgAvYvZkE5kxAObtaoH4/uFV8rOOwvZH
	 dlXjtu/7dW7XVVu2FDm6UE7qdv3tCBUQHreUucx7xIkm10qw8by/O1ll7PPY61UTa0LI+
	 z0kfPpkNmKYxNz8+2Sh6V1mhHHho4MXjywL6h3eqPRtxFXMeheLqgLDoASfEMSTX9pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQNB8+2Y;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9E61606D056
	for <linux-doc@vger.kernel.org>; Sat,  5 Dec 2026 14:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9E61606D056
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQNB8+2Y
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1196393f8f.0
        for <linux-doc@vger.kernel.org>; Sat, 05 Dec 2026 06:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796480705; x=1797085505; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cBSDOEpHp6fGnLhu/JvbA3a/VYza8KhbvdWc4wLZSb8=;
        b=kQNB8+2YuSZwZkSnq3Zm+X9wpIyyMmh6/jPdzUWIqUa1+7a9AmaQmyJiKJx4lP0XiU
         DRfTH9rxX9wJ9zb2J6scEIxIXzrG7GyCO381EsqhwdI9QDhYo93OGjTKrjQ5Da/VZOc9
         M/tgS6BnqQoP4Qehl8D9bBNCgtGfnf6IXAPWhHy5SAORZL/d7LuapfENU8DlBQBJJdss
         CfIVAdZPfis5XEd6idJuj794PLAurr//BFFK/8nInguGWuVc3ssP/ofGK9d6371iZ7Kf
         F+TYOAzlqqT0sOdA6Y2C69VB/Ix7QXL0r6xr2pfSftf5G3HrcT1SN3y6S20feQCor9+z
         796A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796480705; x=1797085505;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cBSDOEpHp6fGnLhu/JvbA3a/VYza8KhbvdWc4wLZSb8=;
        b=0NOTjwOfTxF6Nn9Jg1Fz6o4ZKDa2+xWW9VxYQVP4NDQ19XedNWlwFRbSZuLdG2mcXK
         IHl5uvhl3wHAJcGVwn5pZEvnI+BiPzuZHh+CXsERI7VKTJkked7h+VFR79YbzNFPmrng
         kSBWV3z3CfQUR0bNqNT+8Urpty1FZxGakrS+Xk4HJ6Fo5Ge7QmImRfbJH/XokF3fJI2H
         FsBbBrIy0JpRK7/K0ButSB6MSEBif+R0fp/r6AIoYzQZsmSvczWCxzZ2W9FGp7Gnrtaj
         MoIEwS6dsABkzowU6X3O6I/Vx4aUu0Ssc3DwY0tFqn5G15bkRx6XRyti9OYtbtdP/jOh
         1nKQ==
X-Forwarded-Encrypted: i=1; AL+hErHkI7SiGbnNY81t2idcUT71vJmlTumky7ba3IQTFG/FpDkFARpyxvwMb0M8xLfRXHQ5jTvfjh/y+RU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYtGfDywkvmJSxWRmPWiW42KsjAyiJqa5vJtuo//Yf1fgrTw/Z
	dM4Rg8taq7Q//p5NnARiaJsYpZWOfyE7Ni8XCPt4gHYDScR4RUbdVyIK
X-Gm-Gg: AZFdTZeowC0O9w8hdSCvivM2pgMix5lloc51q6i1RBqJmivSZl7I0m5kB5GCOR6UAsy
	FM0VYHVEX68rb/kkmEM1Uabq4Jb8wb31xbXqS2RWvFjd0tjyNIH9A3XoW8bf9vce5NoiL753lzg
	x/cATvAWwUFbjnZQvirhshwCcZFWmeYUQuG+xIFwUrgWJwrt31hf7wLZEah8TcBWKQ1NXL7Q6S0
	5e1MRp6y8ju1M5JS3JKuQs0t8DCHoIsP1nEVdshq1YqMxBhR3Sd4PzHwqgcphnChnkT3YD61uED
	rCNJ9ZmA/WqauLtLqPVWl1aNhlzafwr0h0MvhGY10y9gudw+sYTw3MrEFVMC9T/gFdk1AkLtosV
	vvwN2yf/ccCV0al65Lytr+mGRVQEvriIlYRGPHHtQ/AkDMQEvBNdgdPEchUfNww/c250iL+IYee
	D8t1aSkvGow4xuHknZ7qSgRhaOaIIICQzgGT0JumIybGYUGdNzh3W2IatDbvfw6WCWs3rJQyUue
	GFk/DKCOjCqhkzQRHreM07QBqJxS6iPvNPEybkTiRXToO2/8mKIi09ZRb3RmJ7TQSHUt3EUjX19
	e3bYhf+PEqeOJ9yQJxFz91/zJTUgNp6QzAB/rS9UjNIuZA==
X-Received: by 2002:a05:6000:298e:10b0:4a7:557:fcc with SMTP id ffacd0b85a97d-4d1eae453b1mr6993929f8f.53.1796480705072;
        Sat, 05 Dec 2026 06:25:05 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm10776969f8f.55.2026.12.05.06.25.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:25:04 -0800 (PST)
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
Subject: [PATCH v5 09/12] fs,ntfs: advertise COMPR/ENCRYPT xflags in file_getattr()
Date: Sat,  5 Dec 2026 15:24:08 +0100
Message-ID: <20261205142411.164484-10-koray.fra@gmail.com>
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

Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT and update
fileattr_fill_*() helpers so file_getattr() and FS_IOC_FSGETXATTR
advertise them too, in preparation for upgrading ntfs to the masks
API ([1] and newer versions).

Since FS_COMPR_FL is read-write only with FS_IOC_SETFLAGS for some
filesystems, put it in FSX_RDONLY_MASK but not in FSX_COMMON,
following the FS_XFLAG_CASEFOLD example.

Since FS_ENCRYPT_FL is read-only with both FS_IOC_SETFLAGS and
FS_IOC_FSSETXATTR/file_setattr(), put it in both FSX_RDONLY_MASK and
FSX_COMMON, following the FS_XFLAG_VERITY example.

Since during FS_IOC_FSSETXATTR and file_setattr() (without masks) the
VFS strips these new xflags (because they're both in FSX_RDONLY_MASK),
ntfs sees this as a change on already compressed or encrypted files and
rejects the operation. Fix this by checking for fa->flags_valid.

Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com/ [1]
Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---

Amir, I kept your RVB since I just copy pasted your change, but tell me
if I should've dropped it.

Thanks.

 fs/file_attr.c           | 8 ++++++++
 fs/ntfs/file.c           | 3 ++-
 include/linux/fileattr.h | 9 +++++----
 include/uapi/linux/fs.h  | 2 ++
 4 files changed, 17 insertions(+), 5 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 7ca19364d8c9..fe420e350bc7 100644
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
 
diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 50be49f4c913..7882e256133e 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -227,7 +227,8 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 		readonly |= FS_COMPR_FL;
 	if (NInoEncrypted(ni))
 		readonly |= FS_ENCRYPT_FL;
-	if ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL))
+	if (fa->flags_valid &&
+	    ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL)))
 		return -EOPNOTSUPP;
 	allowed |= readonly;
 
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 3a8a00545686..4779aaf81b9f 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -11,17 +11,17 @@
 /*
  * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either UAPI
  * flavor. They must NOT include flags that are read-write via one API flavor
- * and read-only in another (e.g. CASEFOLD).
+ * and read-only in another (e.g. CASEFOLD, COMPR).
  */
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
 
 /*
  * Read-only xflags via FS_IOC_FS[GS]ETXATTR and file_[gs]etattr().
@@ -29,7 +29,8 @@
  */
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
2.56.1.dirty

