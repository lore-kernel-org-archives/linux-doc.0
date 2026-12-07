Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687547;
	b=VL7kwvuqZ0hKBkDTR6H7U9lhDgw4p/U7jgqRiCMljV2Mmp2jOCeGwlbgch2kyYZCUwho
	 iwqTVw4l7hqfnLYCdamvu/Z77QZnZdOtvIr91rHYSWbfSwOiI8GYLZGxQRXZWBPPE+JYJ
	 Q+cmeNFNuVfd5scsVLGgRofaN85Nf1waPGyhnGnw7fpaQWjKEkzhQxO0YM3YFMfWTP6nq
	 8E8xvrNWpV7ocslidq+61ohi/3tkN6vnMmuyASvpSv6LkSJUDx7CjUA7Q7bWgDPprZfDL
	 dkbJef4TvBMq50BrIBE+JdoBm49bgOLQZ1fetR7kBip3srFOk7QC6286J+hbdquMyQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
	b=oA7D8TzLX6F7quMz/ksV7mHZyz07/9qG0loditiCHFkrjtHs245Guuol5O3ssk+pShiV
	 mNZQqbvtYQmNxzoyeRrsr6cKWW5CcvHpYxa+KKxjVqFA2r0aGTYml79yx52TBM79PCQes
	 ZV+jbq1Vr+iJupey8CP7j2ScWQ1H+WeYdtjV2d26NX0pLrT+f8sjGjKXaSWhuwkxUxZD7
	 E/yDJG2i3Ph/AUk8NfKPzr0jhS5V/GvO4fYdF0FMxJNUe7Wv7617p+C+l9HYX/vco3mHX
	 TpsOMzIL2N3bTKtG3SZCB0q3+pD/aW52nJdNnWwO2PSjZ1p6J+3YNDx8MI3k8hlGXFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mTWrggDi;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 841C160A260E
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 23:52:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 841C160A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mTWrggDi
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo272846f8f.0
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 15:52:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687546; x=1797292346; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
        b=mTWrggDisZSw5cbOz1wsaXIQSq2h67tmEN8ND43V6KnMHd6jTROpe/5X1kpmtpXjUn
         gxXFZB9QUdYQr52R07ZVPPEvVbi6yqfkdGT9cStAS+IAVnYPEGGGe+QpeX3Xc3hCL+DL
         OjBrrD1mHQua0/VW3dd7pukdDv9Cu8PZxYwS9+inxCGxe2e+Qwvfl3+ITxYIrGHyhHuz
         TALJaYMR9NI5k4nSydNx1hPH97cV7aGYdbr4MksodNzzdvsGXBRzdOmugtX8sr6QhQYD
         he1DGVwnINmgyn+N7vwvMOJ0y0w6ybhFwYONmdjGJVxIGe3zDa6/UzT2RejhMuvogcAC
         sBUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687546; x=1797292346;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
        b=a8UCb0X8Lb9fRjRI6av/Dbr65hHAYWcr8Mesp12UY0Nq8Mp0MupwzQ20p1q2OyvaNh
         GRtEq03SG4TaPCAusr3jAPqu9h8lruz9przzsuld+nO+9l3OIZAaREeSm/Jq754Z7Snz
         dkafouYLgH9ipKIltQbqzzO5eIpwHA7lASrOkqvjWPzbPguN+YaMP3ZLyzg55LU7dkmO
         CCyXA817H59o+9sQum970f7U84VORGB2sRW2i38SJoZjj2sSo3pfPB3MYsuFIEY6UJoP
         LeWoyFuSPMa0iluE5ol0a8xwvQ57nmKWP+CHOm/9BvoMne77FfCjoiAItHpVcKlclfHp
         NkuQ==
X-Forwarded-Encrypted: i=1; AL+hErHAhYj7OqMRvS/+yWScWSbZ1e6mQlpzDd9/B9yxD2u9gdNvJQWTo7rUPY61QtJQU5l+IjSIX0lwC04=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8M73M8i9M/inevjGgTrLmf5qj8UYh0yTrPadEIvyXFynsC33y
	4fwoN8LF3RS8H42E30SAUR/VgCEpzcncjn7uaUxRGdovYWHx2z9EgE+3
X-Gm-Gg: AZFdTZcvxLV9N9ufKvyLqU3uGoLQPGuZmkNQUreq1h2jaDiwH7FK/nuBeIfWgPpjEsi
	U+VVcq5Te9afC35XUsDjIMe2h5ugqo/tjXXDQf7fFGrO0OxvQaKFhAZFsfrjUESRxGgQ1ZCxWFj
	FRMqM/+KxG1ewedS52TzaCO/1bX0y8cL5a5tzBEwCPn6OPN5bvisHHEFxFwjv9lgGcxfJohRio9
	2MjoBv4TwRSI57Ws24RyfRY9bC6bvEb07lTqNYLLYx10uHhdAFvPHqyNLb842rxA2/DP5ifng2T
	+f/6MIuk/p+AE4FTYhulkj/pKdqKf5z7PA2P1E7y4pxrH4pL7/eplpcdty26W02nDMLNE/lG5li
	Ii8r6SJ0vKoKVaDDCHmN+Z8y+YFWr/SCJUPmmJe/LB8sJJJ9c6VGkFurlbFUU5OjgPRz8Y5jUOn
	fmA8eWWFnpCsEOShLB1srxLhv00+t0j7GpxOTaZ6sOP04mHyHl35R8Xg4BCxa/lOZwSiNccnA8q
	uGBCZhNRwBw/TssIc07gwA45Wm3HaDZ1UuteVISDT05qgGF6CjmjKkdL7V5M8/dMz7A0RpNvGI+
	pfJ/ZtEn5x0WEwUn+bMHSGy7
X-Received: by 2002:a05:6000:40e1:b0:4bf:2fa1:3c44 with SMTP id ffacd0b85a97d-4dd81a5c860mr1916072f8f.14.1796687545929;
        Mon, 07 Dec 2026 15:52:25 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm34475722f8f.9.2026.12.07.15.52.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:25 -0800 (PST)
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
Subject: [PATCH v6 03/12] fs: switch fileattr_set_prepare() to xflags and refactor projid check
Date: Tue,  8 Dec 2026 00:51:56 +0100
Message-ID: <20261207235205.2180813-4-koray.fra@gmail.com>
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

In preparation for the addition of masks to the fileattr API, switch
fileattr_set_prepare() checks from using FS_*_FL flags to FS_XFLAG_*
xflags and refactor project ID value check to be cleaner.

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- reorder before fileattr_set_preserve() patch;
- restore fscrypt_prepare_setflags() flags usage and add TODO comment;
- move xflags_to_flags() addition to the VFS masks patch.

 fs/file_attr.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index cc1621d3b710..a9a9b1c0f1de 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -185,16 +185,18 @@ static int fileattr_set_prepare(struct inode *inode,
 			      const struct file_kattr *old_ma,
 			      struct file_kattr *fa)
 {
+	u32 changed = (fa->fsx_xflags ^ old_ma->fsx_xflags) & FSX_FSXATTR_MASK;
 	int err;
 
 	/*
 	 * The IMMUTABLE and APPEND_ONLY flags can only be changed by
 	 * the relevant capability.
 	 */
-	if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTABLE_FL) &&
+	if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
 	    !capable(CAP_LINUX_IMMUTABLE))
 		return -EPERM;
 
+	/* TODO: change this function and its signature to xflags */
 	err = fscrypt_prepare_setflags(inode, old_ma->flags, fa->flags);
 	if (err)
 		return err;
@@ -204,21 +206,20 @@ static int fileattr_set_prepare(struct inode *inode,
 	 * namespace. Enforce that restriction only if we are trying to change
 	 * the quota ID state. Everything else is allowed in user namespaces.
 	 */
-	if (current_user_ns() != &init_user_ns) {
-		if (old_ma->fsx_projid != fa->fsx_projid)
+	if (old_ma->fsx_projid != fa->fsx_projid) {
+		/* Caller is not allowed to change the project ID. */
+		if (current_user_ns() != &init_user_ns)
 			return -EINVAL;
-		if ((old_ma->fsx_xflags ^ fa->fsx_xflags) &
-				FS_XFLAG_PROJINHERIT)
-			return -EINVAL;
-	} else {
 		/*
 		 * Caller is allowed to change the project ID. If it is being
 		 * changed, make sure that the new value is valid.
 		 */
-		if (old_ma->fsx_projid != fa->fsx_projid &&
-		    !projid_valid(make_kprojid(&init_user_ns, fa->fsx_projid)))
+		if (!projid_valid(make_kprojid(&init_user_ns, fa->fsx_projid)))
 			return -EINVAL;
 	}
+	if ((changed & FS_XFLAG_PROJINHERIT) &&
+	    current_user_ns() != &init_user_ns)
+		return -EINVAL;
 
 	/* Check extent size hints. */
 	if ((fa->fsx_xflags & FS_XFLAG_EXTSIZE) && !S_ISREG(inode->i_mode))
-- 
2.56.1.dirty

