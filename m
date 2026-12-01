Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796157812;
	b=U8VCUaxkvrViV+xvspirzgElTF3OstWdKTe+Mbss/L1ZV6AYZbeF1HF6AKLx6Nht8o3j
	 dWB7J5KgaFh/WzaOcBdXYNODA5DaPF1aoOeH1LSaU8wz1ZMRWCoC6w+wtkl2t4VizHOOs
	 +6bOugVOH5O4cSIJEYUMHjRqqon/DIb9V2un9s/wxaiYSZIQL0ko8JURCQrAIdE0IJNdI
	 c6MP/pYM0+cdyNrtedDA9Xx5mt6pDDLaSPgN1zg1UdsUKtmcAGc/WdVUMp+gonedPc9LS
	 T11Wc/RHVFTyW5xftIHW71bSh0V6RPGC01e5GGBWWeCm+GUJciVkD6ohE9zc8cbH0fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ljEH4LBSPD8Lyh020yl6N+tZfH7lJcocddmBb8Qn/qU=;
	b=WnOS/yDVv7iEZL53IQk++JuISYMk+GfA4yJ761lPscmZxcG5BMiRt7OEkt4YWWPHz4NV
	 ehL5sBDI3QgDKGaUsT32QtK2NhjcrglXCc3JLKz58qzarwdm5c4SiYjuI41hZjsW2hSak
	 wlj0rCQxfiKdwZVUe/4tl6UcF8bqzPXFgmor338+eeUMeYnlA6/m99umESox+hIqxrx3b
	 SwGhwjEnDeD7OEY6nubQUA0OBoDmaMT+HbS3mlSUeVDWasK1E3IQfoyZjbPsnLdIvnIq2
	 H2hQ7IUp0SgEhi98nL0dTiNCJbLgnweauLqQHRgL8Pft9cVSW0gU0uaMIRcOgl8JlZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LXOg/B8K";
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A24DE606A32D
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 20:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A24DE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LXOg/B8K
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c126fa1e3aso1136624e87.2
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 12:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796157810; x=1796762610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ljEH4LBSPD8Lyh020yl6N+tZfH7lJcocddmBb8Qn/qU=;
        b=LXOg/B8KmEnh9Yk3RsENDVrRSiNZ5vnALY259fefQq06XuWTkpsPcYazucWSg+7prp
         q7kJ4Mz7FIkyHiDfDuzMQ7zIb4oTYs6O7JO3PYlVe4mSTvHzjwkwtuZcJ5CrTfa/DxZr
         1hHBLfgMyvbxtczfuUukaYdxRL47+9jUpx4aunD2Cl8wv+Y0ypbmfB7qYIvCaTjbPOd5
         qSWFT9ECU3XGsHv9ErPACNVYTqXjX1fwsYTfsHhCappXcDrCLxQHsb7HsJZhlA2FK9Ly
         6sP5350TF0F6lw4hrzIkX7OFUonGsXyfFsCUKWW0PUb+38lI/a2sgujoARwPbS2Hok5u
         bZ1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157810; x=1796762610;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ljEH4LBSPD8Lyh020yl6N+tZfH7lJcocddmBb8Qn/qU=;
        b=BLtIIZ+JWIENDcdbYS2bJ+pDJLehBHoJX6eZ5j2Nn/Iqt0TCYaPl+3QCmx7C0OMz+6
         9Q7tOnsb4Abkjcop9leMjlreqOoAUkyWLa+y5k7c6P8gdUTcztr7vWg4yxGyub5xEXKN
         iaSmZjvY0ropOvym/HwwDrRzUNSOjcOVD7exK77Wh+6rAPxLGOxZo4jI/eq9XRD9+Ti8
         KDqzW8SGgk/A10Eo7LJPaBRn5bhkLbSWZDaUMcVCL8snC6AJJAuKWXCrHH8TJlde67eh
         z3ZFko4UG8mw/8gMhsWjLnvIqmfLppXOyZ3ASvmo6r76ssPSu63beqCeRnZz3NNNTFIe
         FkGg==
X-Forwarded-Encrypted: i=1; AL+hErGqiN37CEswkFRXTu9tqvGsEBKhIt85Ol6gYJ0lACFU/4TLKsC6PJmrPAj1hH/6MGKQOmoM0oBpWYI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZHbxvnFMP0PaDDfsfIQwxZrC4F/fZFtdg4lAUzRrwjcuh9NLn
	LAPUxPQO9+5E9WeZXUGR4dti/x9XIuNpCBHqaygJtgAj8+OefsekinIJ
X-Gm-Gg: AZFdTZf3Nd5aacBXSqxyE0xnf2Y8RTxUCld6anq8gctC3uCCirakIa0Mnk4heV2c110
	RKyrUbcoofMTBHqfFGjzu8XycOVefJ/T/spFzkcnXF4D7NdHl88a+GwMA3QC5mXATfEcEefYC5F
	q7zykSAK9NRkm9FybUsfXm29QOR4MBOt3NJIYDZC9dX5kCQMzYNZ+bWKW+yAleV7ydnKXZu9+JC
	dz717smI0ErY5xsKP2w2be9xXsoYsESYIALTaPhJldIMrOr4q3BO8xX5vVCl4RQ0TsOiFDbNNP8
	BoRuhOoC+mTnlwn+8RUVovLVUPA7p8qJ2J3SJ2uiubIbHbhtnXW5RX5+1gL+mxulaKwMEDz2f6w
	BZ7nZ/knYMSHdPBj5AQyOH34hsL8vv4NwAQg+p2WLFEc7HnV1jxgxOJeQhgogxTvNtUMbC73TIG
	KeDp+0oX1eX/MgBcZYDPMjLmsjhAc7JQrmrGzLxhNOwCIJudzjXt4XXh3NLKH0BiRXt2oN6nfaT
	SHD7OEgcMEtFaM7WK9cAQuTOjbqAAJLkf55tSo42MX6hKw0XDaO3oIN2jc6t7GGeV3g0mSw1dr/
	UdzA4Bs0zoIxytyCpMbzMbgvxIFoiVfFSVyxrFzdYiQnwDyJFHrqXIL2zXE4S2at2DF/ejNmrjC
	9B6h9XBlQTPT9X7rvn8p0K2qmVrUsv3O1lMCReMtSgRT5mta/M0RbvJ1RBh7sP+AIH87eO06Be0
	5zkw==
X-Received: by 2002:a05:6512:1315:b0:5c1:5974:8a54 with SMTP id 2adb3069b0e04-5c1bc6f6f1bmr10921757e87.5.1796157809565;
        Tue, 01 Dec 2026 12:43:29 -0800 (PST)
Received: from Lauri-G-Pro-14-M4.intra.lakuz.com (n2vuxegclodz2eptmkr-1.v6.elisa-laajakaista.fi. [2001:99a:2ab:bb00:9cc7:5f2e:4be8:a88b])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd064420sm9195357e87.71.2026.12.01.12.43.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 12:43:29 -0800 (PST)
From: Lauri Gates <lauri.gates@gmail.com>
To: Amir Goldstein <amir73il@gmail.com>
Cc: koraynilay <koray.fra@gmail.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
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
Date: Tue,  1 Dec 2026 22:43:28 +0200
Message-ID: <20261201204328.30892-1-lauri.gates@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
References: <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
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

On Mon, Nov 30, 2026 at 10:04 PM Amir Goldstein wrote:
> However, a filesystem can only report a new flag after it has opted
> into masks, so if a new flag requires converting many filesystems,
> it may not be realistic to maintain the freeze rule.

For writable flags the freeze rule may hold if a filesystem can set
has_masks without first giving every FS_*_FL flag an xflag. The
FS_IOC_SETFLAGS fallback from my first mail does that. With it, an
FS_IOC_SETFLAGS call that changes a flag with no xflag
(DIRSYNC, NOTAIL, ...) reaches the filesystem as the full
read-modify-write request it got before masks. Every other set call
becomes a masked request, as in v3. With the fallback, ocfs2 sets
has_masks with only its five xflags, and all six of its other
FS_IOC_SETFLAGS flags still set and clear.

A new writable flag then needs only the masked ->fileattr_set() of each
filesystem that adds it. That filesystem sees which flags the caller
named, so it can tell a change from a bit the VFS carried over, which a
get_only_masks filesystem, fed read-modify-write requests, cannot.

My last mail said get_only_masks lets the may-share series drop the
fallback. For read-only flags it does; for writable ones the fallback
still seems needed. Could v4 take the fallback alongside get_only_masks?
On top of your diff its condition becomes
"fs_has_masks && !(...)" in fileattr_set_convert().

With both applied and ocfs2 setting has_masks, not get_only_masks, all
my checks pass, including the six ocfs2 FS_IOC_SETFLAGS flags; without
the fallback those six fail with EOPNOTSUPP. Tree: v7.4-rc1, v3 1-3,
your diff (zero rw_mask returning -EINVAL as in your tree), the
mask_to_rmw line from my last mail, the fallback and the rest of the
may-share series; x86_64 under QEMU.

Thanks,
Lauri
