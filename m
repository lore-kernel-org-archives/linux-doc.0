Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687549;
	b=ph/A1og1VCerhR37ceNAGrxFuv7BOFue5zbHuuky41qMnjELkBQ3fro5LyjcODMqBGBX
	 leffV+mRo4SxHxIfe3mHWhc2WR5DDkZvKefIWWlQI0w5H+vdnWBhJ7eQtLv7wxNGY0qAg
	 N3LFyQDAtxKk02+OrX5s6qx1ocI9sHWe8oW813PAAhybc1ANiA7Rm8DqETcQOIqOuvYZt
	 PFGwOMFDf59+BG1t+C2NKdNhBRTSb5kW6sWBI3y48jD7LvYd1oWXpWthAPugKt6ocZgRj
	 NGj0cTbotA6HI/03cYSzOKildhS3XNAHXniCogZwzh7CQ7d9aAO8iVivUW9PamWvejQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
	b=i9GK9PLLtORUebVGhm2SNu01an+uvPpUnSJqciNdBpd6YEodWqiUQwQLajQSMT3mQ8PX
	 ZDGyvfE0i9yPta29w5jfsNstrnF2aOClhI/YLCBdDI+anGk0hl65/rAFb9gcmmgfJEeGc
	 rqMmQzk9BD3Telirqc6ypjsd6ZKwz36w5wdJZ+reY5Q/S8Pq7P66WwKWoSWDl/kdctJD5
	 ZG9Ozhl+KPCaeRoJGCwXj1gQw1489p/Rq9tEhaTyUfKKFpyPRegxSXhOpFGszO4YKysQm
	 2zx0w5jPlYiTKtkwijq238gEpEb8KJe1HdahqeYRJ5FqK23K356FZ7m9eWHyUMaW6Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=deeGBEdF;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BBA260A2636
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 23:52:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BBA260A2636
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=deeGBEdF
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a358881793so2285468f8f.0
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 15:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687547; x=1797292347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=deeGBEdFo3mpvy7hUqlce5GMM+PzYGR7uVySx5Ps9mhwAZ+iOEVtN0FOOrRpO/RY7I
         x7bcgCXGvL6GluJDvEHXBeSROFHVq3dv/hIwLCKkS/YqIIMrZ6XDOccILH72WFtAr9FO
         a6ufCO0uOBFeZ0IDVf7/9MpdIWw+I1rSy0CXuEgTsERZQxuyzNr3WP3vGZxc46mHnWQs
         Nw7gbEL8ArjKN0TKSPsTouHVadRoff8GreATW85rCKwAOdBCF03leyY22KFn6lR+muyP
         s78UwkHs/V7qSgUZI9ZeDBn2TsOXphK2hsevatKYW84CsIV0XwLKPXIJE4NSYVFFk+n+
         PGZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687547; x=1797292347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=AsihTAiq6YllFvP75sD5+BUI2IgVjCu6WY3jbMYMHabGblI+enSJnhqP7CpUVV+KdU
         CxMymc3IThhYRBdY+V4ytFQZL1jJZUDfKRir6Og8oHc3h0OFfXN9Dh6nvkIRHGJtrUxl
         DjChkDL0swq9BkWtsMXgg/lTJUcbKKLFErV7mR0czANWTUfr/nuAsIDUbU+vXPgCts13
         M9SI2DzL+DVqAdAHWJFpTdA98msND3hx4IP2lz8W09G+pY+208zm9uLm9Vhk8QPFMEcx
         V50crA4+zh1UEWD/qQy0AK47FQK4sAcawicIKxC0DpCscQJVjqC6YVbIf/NqcX3kWP0R
         BD/Q==
X-Forwarded-Encrypted: i=1; AL+hErFPReyBLCMnhYWroQnUpOwPvMcJXZV90LQy5SSGDDgzkvx7BjfvFti3egyjQUJb3HRbVkr9HtL8eeg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAuyQyQ7NGWAaeoKaqz3UXHPiQH3mO2GAborbpHZZDxQGrPhta
	Wp22QMtFQ57NOwr4QqtXhmlDKLsc10Iw+ol9DWYuCKxCdenfQSjM+Q1r
X-Gm-Gg: AZFdTZcS4zERmmjKVGTzrplmaz/8HgiOi7OZ+eAvGwlz8Oy+kNngpwUZ+4IYehRfSa2
	Y48aVHbuRapDSAcjDIp7C62i5Yh8ofr6n59cxxtfLbf/WtyeNuUPZquvqK0guGasPTIu/SgwSuP
	dEAd+1YhMFHW52YRKq88GXX5oMPt573zAqO3+7k3X4bpUFEE3dsE75zs+Zshfi4x1bxdkX6WlFL
	a+LxNQ3t6o6hdjQBQ+/5uYbp46+fsCP/nC0E02tIzqi7gKE2JG5+m3GnXKmL7l3MNIrDJaDWWRp
	fyH8f3wkMjNXDVX+cofveCOxecIY62Vs6BP3tCsInkNF98eSaOXRt8vVU+ws2MFXI7d5zMhzo0C
	8Ca9bSft61LpyW7VKOzsTsURXY9aHBa4dAO8k76vg+7VFjmg9L9jxDW1RtPldMpc3bVlmMKGvc6
	bfxXf4TnqxMmwwnXMYPtNx1RYsBvjq9r3DQN69/v6yds/R3XFtsmePkBq3+OV8Je1HPG/jepfoY
	YeyXRzkjRwEPNMvwQt7Bo+nSKQJTFE7KsUrKGNg0ftVh2/m+2CLsL9xHeSndIMoD3uJEtiZ6iz5
	/utM2K8dOK+mvOd8XEtSbrQJ
X-Received: by 2002:a05:6000:455a:b0:4c8:802e:4300 with SMTP id ffacd0b85a97d-4d1eab661fdmr16544403f8f.33.1796687547583;
        Mon, 07 Dec 2026 15:52:27 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm34475722f8f.9.2026.12.07.15.52.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:27 -0800 (PST)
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
Subject: [PATCH v6 04/12] fs: factor out fileattr_set_preserve()
Date: Tue,  8 Dec 2026 00:51:57 +0100
Message-ID: <20261207235205.2180813-5-koray.fra@gmail.com>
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

Move old flags preservation from vfs_fileattr_set() to a dedicated
helper in preparation for the addition of masks to the fileattr API.

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- move size macros move to the UAPI masks patch and update subject;
- add explanatory comment above fileattr_set_preserve().

 fs/file_attr.c | 31 ++++++++++++++++++++++---------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index a9a9b1c0f1de..f814aed6668b 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -175,6 +175,27 @@ static int copy_fsxattr_from_user(struct file_kattr *fa,
 	return 0;
 }
 
+/*
+ * Preserve flag bits/xflags values already present on the inode that can't be
+ * set by each ioctl, thus they wouldn't be preserved during each ioctl's RMW
+ * cycle.
+ */
+static void fileattr_set_preserve(struct file_kattr *fa,
+				  const struct file_kattr *old_ma)
+{
+	if (fa->flags_valid) {
+		/* FS_IOC_SETFLAGS */
+		fa->fsx_xflags |= old_ma->fsx_xflags & ~FSX_COMMON;
+		fa->fsx_extsize = old_ma->fsx_extsize;
+		fa->fsx_nextents = old_ma->fsx_nextents;
+		fa->fsx_projid = old_ma->fsx_projid;
+		fa->fsx_cowextsize = old_ma->fsx_cowextsize;
+	} else {
+		/* FS_IOC_FSSETXATTR or file_setattr */
+		fa->flags |= old_ma->flags & ~FS_COMMON_FL;
+	}
+}
+
 /*
  * Generic function to check FS_IOC_FSSETXATTR/FS_IOC_SETFLAGS values and reject
  * any invalid configurations.
@@ -290,15 +311,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 		goto out;
 
 	/* initialize missing bits from old_ma */
-	if (fa->flags_valid) {
-		fa->fsx_xflags |= old_ma.fsx_xflags & ~FSX_COMMON;
-		fa->fsx_extsize = old_ma.fsx_extsize;
-		fa->fsx_nextents = old_ma.fsx_nextents;
-		fa->fsx_projid = old_ma.fsx_projid;
-		fa->fsx_cowextsize = old_ma.fsx_cowextsize;
-	} else {
-		fa->flags |= old_ma.flags & ~FS_COMMON_FL;
-	}
+	fileattr_set_preserve(fa, &old_ma);
 
 	err = fileattr_set_prepare(inode, &old_ma, fa);
 	if (err)
-- 
2.56.1.dirty

