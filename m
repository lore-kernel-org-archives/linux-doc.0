Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067884;
	b=e8osjRrw7gwfU1KoKke0vvlL8PxXChJNyHr3hWRSTnPerCUONaT1oAxqJnFUccDmibzh
	 lgBkPJaBVnRb1HKVdwWdrwCIV8cOv9bdO2bhCNIXyuYrNYzbIEyd7rUufp23NevM04ekq
	 ShopLPdlHYvFMSEIjPyeqpLTT0ZE0mfEa6uwbKSyGwJfys3LkuQC3pbkCG63RvJI7jlNH
	 x8Wdwia1fgHRdbvcDUkGmXXRaPAO0emIffaMUvOxWSmh8Ew+xzXtv2cY27Zw01BMkAPmX
	 21tWvYHhICPGJmxr54JZvVam/a7zisfhYgZoit9soMae/4cFLZrg/ZGwWP8Qv4U6Pmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hoUN+hRKKXpkIo4fh2Z5QGa+KntrRVSBHtTCVAa5YjM=;
	b=r6uwS5WtmkqbfLKwzfvzYt+PYJIDQUaPypnCwLEnrEypmOPqxmTUJbNZbZCWYKAnmXpv
	 yPKElfCXAAEsToxjPuTtj3CVjjaVo3GSfllc/roHJjB3K6tbg5SR0u5cMr8tHmDB+HaQ/
	 k4/J28aN0mZZ5uxkY35ECeCzI0MXSw1w4v2RsoAJLKibnDPgJsp+JsL6X9qcFuai71bsQ
	 5Jb6U+ApNLiFohgd2xwFPnwvdF5EtzBfHDw2UwqTXr4FOyvycY8+1M3d0qqeX3tizVy+r
	 DMoPYsjdKOMEC2e9XpyCeA0ZiQAvLZjjEy3XKwte3S1QqRoD0dSL6OL7jwIQPjHNweA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="u/ex7EjK";
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3FBA606A334
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 19:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3FBA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u/ex7EjK
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3ab4354db11so107558181fa.1
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 11:44:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796067882; x=1796672682; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hoUN+hRKKXpkIo4fh2Z5QGa+KntrRVSBHtTCVAa5YjM=;
        b=u/ex7EjKM7C1tp695lQ0hQqEx717PbIy4FwKfZp2plMIWCC1x/+klMCtUlSWFC9kuO
         EiBGUTbHrUmAilPLFX54YvvqbAWtxsFBJEPdRNOW8ZZZKHH/q8HpbO6gyqoq5wzbAuUm
         6El3/AmazS5PDFg1n176/BUwRLk2AqN2rLXzOI61gbVOf8YpjPIyVABPQLs9OsDl68m/
         4UaioNJSJ4luxtKzx2e5mw2FrxTttImI72cBx715BXIgt4AOonYOWYa532kvEkMNpEXj
         7yqzsyMfk/9XUZecxzF3tjO8de+M65k62LL0L2VNj+PbWBaqxOspiz41wwTW0pnot1vS
         g98g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067882; x=1796672682;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hoUN+hRKKXpkIo4fh2Z5QGa+KntrRVSBHtTCVAa5YjM=;
        b=wlJ3kPgrwP01sE/6Wk2IL0wsbyCinNkVIdFizmSOnWJyglI9CKuLAok/uDQpCPxQWR
         d0G3n3bNH2PEEf59IUoJ4AC6XlXmSalbEI5/UquO1YpGZbTLwl/FrnWLKSa4fs/lss0W
         wJhW10/V8TUEDPZ5vuV37XRtz70SrPcvVJ/UpZkNeJzVx0pf4GKZNIZumaMmnEZ7SuTE
         VXR9ZVkbO19gLRo23qBemp7ZiO92TW046orfUd1zgxZxqF4Z6Er2Hm81p9m5fBPQz7/C
         87oyudoxkgCYXxtTe1tk4l7XCIfbz6rSMgvwbgBtXI1fvL+Aph1gqxsh1/AIgGHEV8L+
         Zfnw==
X-Forwarded-Encrypted: i=1; AL+hErHqIpSZgvA02ewk7APcVsDoPctpyoMg0Ur1NNAssN15/pYscMaEGG8TUetSd1cyfbWZ9NubGRjtdvU=@vger.kernel.org
X-Gm-Message-State: APuU4Z81XOIkEiOhvieNqkM08o06mmPiIfY28RS+/tAk/OmH7OBK7dCd
	jN0PfGblu4TwARi2imtoWIQuhU0Xr7e6JuzT2S0fNqwQ2fvYLcC8VhSj
X-Gm-Gg: AZFdTZfXQGcxqTj4quc2pDY404OFAMW3wdznK7kyf/rrofA7vPzf32K4+QaI3W+YXGQ
	tmSsCSYgKtcTFrFjgESBpxft8Z1BsYhX9G8nPVu7V67mC0gu5BEfS1EOtE0v/cVfUJ0pNVVLTUJ
	fv1I2cVkFWzMzPC7Zu3Z1Vc3X2dLbc+8WD06TrDTDhBwtoGQ556Hul3DAPs0OveefC3WrIkpxL+
	sJze/SJxBqi+uOznKP6jmt+6N0I9NXs+skkn0Y9cjCWrlFc6ZIXvvSeX6Nb0OtLiwgXfuPp7FMv
	12rI5ipnKKf9byiXNwAZA0oPU2AA7HIhKwaeanDLeq3wGsKhxcvQpXZAROxfNOQuMEKVQGCAdwv
	WMzFSwcM3Zmnlr+4iLgcCseV3QMXKEKL2RVhZdxwzxYKMrOkb1bvme4TRNlOKmAHObVOBlCivMD
	tYuRg3IDadMob7i4035OtPMdZo/sMAGOUL8K/5yj7RzElmGnSF17rmH/CrEOsNTp9AneVAHqOiA
	pKv23YY+oYq/pabm0Vnwsl4TKkbZdcT9L0/waOXC+qs0Nxv2zSkoqFqatYcB+DaUuIrGLOCq/Ri
	/bdPcKOZrMT2B8rFXj5NjIVAioWyyKZ71dPL/wmivcSmxhMP/lST0DBnQOUjXFwdYkoYn7h0NwM
	9R0idbsbehkOWw6xYfh48RaCYMItgrtvySrLAOgB4/vsu5cptwsAYlj4o41s=
X-Received: by 2002:a2e:a805:0:b0:3aa:f8c7:d10f with SMTP id 38308e7fff4ca-3ae7f8d52a9mr93907481fa.3.1796067881691;
        Mon, 30 Nov 2026 11:44:41 -0800 (PST)
Received: from Lauri-G-Pro-14-M4.intra.lakuz.com (n2vuxegc87delgtevwp-1.v6.elisa-laajakaista.fi. [2001:99a:2ab:bb00:9c18:5f1f:cf38:e609])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3afa4fd8fe9sm40821241fa.2.2026.11.30.11.44.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 11:44:41 -0800 (PST)
From: Lauri Gates <lauri.gates@gmail.com>
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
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
	linux-unionfs@vger.kernel.org
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
Date: Mon, 30 Nov 2026 21:44:35 +0200
Message-ID: <20261130194435.61572-1-lauri.gates@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <DN8RMUP6F5CI.2KSDF5TMCRO1X@gmail.com>
References: <DN8RMUP6F5CI.2KSDF5TMCRO1X@gmail.com>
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

On Mon, Nov 30, 2026 at 07:43:54PM +0100, koraynilay wrote:
> Hi, can you try with this diff and setting both get_only_masks and
> has_masks to true in ocfs2's code?

Tested. With your diff, FS_IOC_SETFLAGS sets and clears all six ocfs2
flags again, so the may-share series can drop its VFS patch.

One case broke: on a reflinked ocfs2 file, file_setattr() with
AT_FILEATTR_MASKS now fails with EOPNOTSUPP, setting or clearing
NOATIME. fileattr_set_mask_to_rmw() fills the unrequested xflags from
old_ma->fsx_xflags, which then include the read-only may-share bit. That
bit is not in FS_XFLAG_RDONLY_MASK, so it reaches ocfs2_fileattr_set(),
where fileattr_has_fsx() rejects the request.

Could you fold something like this into v4?

--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ static int fileattr_set_mask_to_rmw(struct file_kattr *fa,
 	/* RMW filesystems expect to not have any globally read-only flag. */
 	new_xflags &= ~FS_XFLAG_RDONLY_MASK;
+	/* Nor xflags FS_IOC_FSSETXATTR lacks, e.g. MAYSHARE. */
+	new_xflags &= FS_XFLAGS_MASK | FS_XFLAG_PROJID;
 
 	new_flags = xflags_to_flags(new_xflags);

PROJID stays because the code below reads it before stripping it.

With that line added, all my checks pass on xfs, ocfs2, overlayfs
metacopy files and ext4. Tree: v7.4-rc1, v3 1-3, your diff (zero
rw_mask returning -EINVAL as in your tree), the may-share series
without its VFS patch; x86_64 under QEMU.

Thanks,
Lauri
