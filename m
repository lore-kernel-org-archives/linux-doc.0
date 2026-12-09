Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827210;
	b=3apWErtBs6do1dE1upcPGJmXYxUZc2TlTXfcCLqxYRFjsqys1WU8v1ibYm5RCR41Zxsx
	 /4+I5TYTK6XnnAMeZsUSL5oiGiBWOkAESSaYRGG0whR9eTThMt61Ho99AI6G/oo/Votxr
	 pdwbwp3XbMjmPncgAkvDepj1nwkcM/gyqiS004wMLoI8+o9bJPPdv0I1sLgO5EVNpUpvM
	 Ig62ubHI+ljI3f2ka7/3TEmORC97UcfnYGVFRpC4iGE1Ckcl1q0ma6ngHw9h9r0DdDQiI
	 UhBD/5V/Ag3u/Vq/T/yUdr3VG3RUTBdAGMDhnzGx37uymi+4FILAimBigQAB6CmnIEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
	b=MnJFUs+uRWsxhdSaJ6mx2yP0RHc3kYUxWLPpZsZXhfkvfja5w32v02DgjSf/CThiYbPa
	 lKh0I/QaHDwYHSWAbr2JrqUH6gDZHZ95qgwDWACpwAzljDgwsDehzfh5zWgyNJHSbkwKs
	 zXD2r6ZAqePxtxvhy7qvA7ynUiqr/j9AITGfr/DJmGe2OQ/s2B1LSDuaYT3IV0yXv24Nu
	 9RyHukHubamq158RmEftedCImWt+OdZyh/k3cHlowoHWzzjme81XXoFp2suWUCSNIfwHp
	 7PCAJ8ukWj+estx2nXeVWECTfZsC7JiQGMUL8m/20IKlCE5nNGsON5EQ3yOFQHWp7bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SJ1DKHaM;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD6E60A262F
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 14:40:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFD6E60A262F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SJ1DKHaM
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-498f5fa5103so550306f8f.2
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 06:40:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827208; x=1797432008; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
        b=SJ1DKHaM0MshBWUzzpgwLUikULYCi1J6ogaaHV71FbepBIU+dYR88iDGlDYKRzfxuG
         SyErg3DrA98xwx8WXOFXIYdIaLVmMD6vaHJiFNJHMyFuMTqR2Sjc918jwd1e/Y7nBQ3z
         g2iWcPuCnb7iWbbY83RDmPHwb7DfIM9Am1eMYf4pdYYFFR/Re1S1XoKF7i3ObqMjqTBG
         sPjIqZRIHcEcznPnCJ9J518BG5lIKQmzQiW/1O2w+6md5PbAfMVxdMR3aeQjaGf+twml
         C4b5GhlgPkt51EwJDNkvPWxwdDOqW/egUO0i+YYxMS3oO6pfWzeMZx519zC5MAOzcumk
         SxUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827208; x=1797432008;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
        b=MhHkIdIAH0k7G9d0I2gXb1E9dowOsj/gIzf4ZhCXJTRJQrKacq2h4zLYuneT9fwNEm
         ICGoKluaE+uGz64+bpc8KMPn6ou0lNGawe9h5CGRIwLM04abN2NglfI/dUIcbn7mLljC
         aX4lvkV1HOaHh2+JXhXSf3V/3vC56SuEsFwuZ9xpcjIfIBtn9bXTV2peaqANDJs/Bg0H
         T5u68yD8SxMreSO80+z86/Jj4N8S+RO58rn7dYCwvxZFi/Z7psu+uYUUUvovXswiCHGm
         ecChnFDXysxF3OmZwR/tyeCsb84rd8kqqCSciDq4rNAxClkztsWAVhPWLa8Je/+xLKHB
         bB/w==
X-Forwarded-Encrypted: i=1; AL+hErGpA58rAnI+J+gsS87RiZ3ibZW3WVRFthRDIiTfO/nAwWTJWe45/oshFxBm64Im2N9nud2WHLMmuy0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5P1Gut6PVqWqaKlLPTffvxw2BHLn7jeDMevKJhW0K5DLAqd05
	Bkcx4bMOoMpEX4vMrUAmB4gTZih6D+ce9W+vCv9Nsc8nvPVGfG/sZSZ6
X-Gm-Gg: AZFdTZdTucdniRB73ESQaKYfkyqBAEP84I2vMmymiDF/jetFJzDYsI4LVJrsG0EL+dw
	wcOnimLzcgd/uYon8b8rtPKVnEU3UBDJuSoVfrKMJjczcpb88jLTILHmt41dEC5adMfHESTHM1G
	B013FYPX7qyQ+3Jx4We/BblAUP6NbBGv7utdMBLnuCkApd/3mXVLKzL4sVDYiWuKFZmoQWF+KQQ
	nL30XKwpyRRK56SscytA8sSgTZ0MbloxhfATvSf7Ie/u5rq0MGsq7+SOS8oSK90mKdOJz4PLZG5
	BDLLjup1J3EP9nN2C5Oy9mNP+86d0EFTUfuf3av0gYudRhIge4S9d9huJGH5d+0znS6kYzeCA40
	+yICrgPMs9oACFcOnj0Oh2c0asp+gE4VFjrLiU/N7SoeJBciUutuCuQgN9OcuNtCuS2WgxMYSK0
	5FZz5rajh6TcHyo73U8OjP/D9wkiN9Q3uDbrJ90k/A8Q3ZfopLMkOvV9ILvM3gWtvDjzcMF8V2k
	j09EKjF9BtCBqdnXyhJ8LHs5qjaBQvqBP+UDyJIbZ5VxGbSbTYsxigAu9t9Wcgp4YgYblVUrsVN
	Zh4XoMkphIrsMKb0Wyut8YO7
X-Received: by 2002:a5d:4691:0:b0:4a7:557:fcc with SMTP id ffacd0b85a97d-4e049ac0207mr4887820f8f.53.1796827207557;
        Wed, 09 Dec 2026 06:40:07 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm6256065f8f.20.2026.12.09.06.40.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:40:07 -0800 (PST)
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
Subject: [PATCH v8 03/12] fs: switch fileattr_set_prepare() to xflags and refactor projid check
Date: Wed,  9 Dec 2026 15:39:42 +0100
Message-ID: <20261209143951.211723-4-koray.fra@gmail.com>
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

