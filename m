Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796564964;
	b=FkFaXHeSmNrybOJkcre0b6/siCHYPBYkpbdt3m1U8qBBiLcWPxmdmo8Wox+t3etHf0wr
	 1Q1PIawXql5Wt03AJ6uIIaXXpdvy7p4jAegbAIIrPl8O9j7rlOKml7r3ur84/jJjUMttU
	 TAf+t7z3xICz78oZKfEXvZspPq6/BJ/NTIQuK/VmbFsGt12jgQRPWB9V2uQR6HA5+fNan
	 V8XPKjNXyGX+5ekwGyG3HaWgQiWjBR8yq9OGlyqgN9Dp8vdt7nlppIYbclwirjshX/UwT
	 xblwzanoCBL90qz6MxKUbeUU0Jwot/QrRD2b+bx4vV8iLO/NXZQMM29qX84+4Z+7lew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796564964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cQUGuPz5uzh+NJJRLejQj2schX1q7Ur6wQitgN0GSPo=;
	b=GA9UnolxK+ExNy3NDtey36yeaw9ZN/ZrUMZSYS3DMaeXmHdPGF+2R63PsOo46N6Ds6Xb
	 hgCXsXl5AMARjBpRNF8CE2ZNOpjjPNd5JCcJs3PUPXrqJEMy/5WaaMUoPj8nTXLh2IG1q
	 U9ghYlbZPzpHNG+SKOwuBGDqwj3VvKealVNBFq/WOIOvRmDoR2zRmX4vfT32J813DDDX2
	 nUCC+ramsmvvRJyb6uBYdlTrleP5bH+suy7ARqfZdK35FKkh9rcz9BnL3ZQyrer7O1SqS
	 lAqbPD4I/FJ/zCpGffam3OxbgCDj/Dndx/i00I54t2lLpdrZIzmDmPt5n3c/tcjbWyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vYs5olmt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60C7A606A685
	for <linux-doc@vger.kernel.org>; Sun,  6 Dec 2026 13:49:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60C7A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vYs5olmt
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b8786bb305so2989532a12.0
        for <linux-doc@vger.kernel.org>; Sun, 06 Dec 2026 05:49:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796564963; cv=none;
        d=google.com; s=arc-20260327;
        b=IzhBBOiBe9mSMSLwVSYDPRt18Do5K8LTAP/rONoceNyQfFXVtJujXvvHni0pAD2JZB
         dHw7CbXhkTAORohOokZYcu19uLvOpaghKWKUaNGFlGgkEnI+DrC/fCt7c5zCQktK23t5
         tP1+I2IkkDBiI4NTp9ahbtaHk/JIN8VfqTvPSXapEUQoiioTwXIXWWfvc/dR2QyHAoPH
         x+tNoV5lcmJlUow4IH8MmxxzTYERFZ2juy6Mh5GKJY/2GFtNtrDbKdgyfzJ7cRUF4EJ0
         2Hgoq2FzMxoFF5bK7zh1TAa/O5f/74aDQLuOzZepvuxejl6sBMttTKNAxo4zepHZ4rDA
         oHMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cQUGuPz5uzh+NJJRLejQj2schX1q7Ur6wQitgN0GSPo=;
        fh=cEbAC33HQY4LGqmK9T6c7EvKUsj0o12Y9dWoTr5/1n8=;
        b=ZvjbcAsMp53WUvwNhToQ3vDVWUYQSEcUmscJ5RulZ8yFyesrfJvqrC8t5vTbrbUgff
         60UzJaa0/KWgJuLFCHuKybRKphcVuYHoGqEs4KS5HvB7RrzEYSYbZIip9ZHmjv5eOV3G
         jmU0KoCRBCAubBYCkJYBvzzsKqlYnVQeQromUDIxpwaMoDWMV2+hbjsm9vBGz618Vbsr
         IuyYQ0Mes/s8YtnRGaVQ3heoqHNduJ4Y/KgSxHz9OF+UHCZSLQg0DR/BjpIQSh/WkD/E
         o8egPuJ5tgfQ9ESWa/L4tTV1y02hQRHSj8bW5yywCjOJPugkd146nyGYVfbHgiBUhgWQ
         jJEQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796564963; x=1797169763; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cQUGuPz5uzh+NJJRLejQj2schX1q7Ur6wQitgN0GSPo=;
        b=vYs5olmtiCLM6dHUfIB36mvEv70YpOTTylxUPTGFfCEhS0T5dtuI040xv+qUPuKsWX
         eHv6tAb9f7pbjr3HUHJi7D7AbLn9KZdVU+qcd8AJw7uRbdCqVzhZdb+6LnQRsLvlXkWi
         wkj1eNROFCvbg36Pt6HTDF0DAZbb/HKkT1ocax9ll3m/HH3Efwlc/rCVx+FB5BBQAmam
         gZkJPeAoELVkEPzujLUyE+/sOwyWy26HwNKDFta4cvTMKkVIJko/DyYsTL7+YztOMR/O
         IaiJheyo2OADA81ok/SGLLTPBNmSBEK1wodDxPy4qAXFOQRBevTGz/bYOZOTjAmEf344
         4bfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796564963; x=1797169763;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cQUGuPz5uzh+NJJRLejQj2schX1q7Ur6wQitgN0GSPo=;
        b=nULcXO34aAuqrYtofvdCbrXq1tTpr3Wjtf9K6+P4isc4/TitPLtFt2RS3HLVx3JCsg
         ru3Vxax1LE6tBxXkOs93xmakJmccFBAFbvVsGkSzN5f8CQUNqUhYaoGr70ykoDQU7KmE
         rJaQCzcI8xBXk1bClEuvf+uUqBIyoz32F6T6ldBbmeNZUZkBQrsMLfaCSnqwn4okc8Ir
         xzWZAsoogF7iApQ1K2srYEj+6AJgeYX9A9iiLCjG8Op9uM2nUh8rWEUqpdM5Ap8CvWtJ
         1k7ZgxT9SuQ9I+/enkbXaNdRZaQ3nAAhlSFeIs36s8EB3ZBD6r/rUspW8gpQZVTsN9on
         9jtQ==
X-Forwarded-Encrypted: i=1; AL+hErGP86UM0p+8Ha0dGkAcYY5Xdd0qpLF4bC616vVYKXnuwx4lx7guSjdhmy53suo7gyRJg/LTV/OIZyc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqrLQxlxHTt8jpDsLrgDZtA+UBqUmSlIiNPp02tGix82Ia7F7r
	od8oNURUhm1mwoblsAX3L4zoDkCC7BfRkvdwgAl+0TIyrAg2cxZ3kxFTCNnIrVxw29FjMAm+PoD
	YmG2V0ggjv1zwZCWcXfdYFsYt6m2CsuVCSR8QALa/sA==
X-Gm-Gg: AZFdTZfoGrcXGA/LWYrCWbbWFUjB9FB6qtQdsOSFNeuniefYMcq7ICkx7Cl2ZEYErD1
	TXP/dx3jDsDWH6TioZ7SZbfzV8CIBtFDnvgyzckEvKF55FG+ab5vAdaTVR9OtpoqdJJcfVhA479
	EBc9yD2VPRRc5S5D/ZSTUNxWKoaAh7cNKmgTYuj6RwzQt1QidXfEUy6P0Sej0fYD0dKH//eRasI
	EcWJ5gv6xyrwdeZXEeXLWgeTbyCrJp5k8YpBKqzkrVG8E73eDl1i5cZBSfMVJGC4Le1QLI5JnsO
	8kh7URXfOv8ZktAyq1kUG9x2iKka5HYn1rmEuyHubATfcawYhgH3bgbSxXjuxDD0V866ECvuy6T
	LV9I2ahfRWSL3FXuCB5edjx3nURV5xKVdG/veKx2wU3kGP5mDMOTBl7DYb6eTZ4Z/sbFLLg==
X-Received: by 2002:a05:6402:909:b0:6ba:8541:e530 with SMTP id
 4fb4d7f45d1cf-6bcc213d29cmr4018351a12.45.1796564962476; Sun, 06 Dec 2026
 05:49:22 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-4-koray.fra@gmail.com>
 <CAOQ4uxiuzwfhXMNFFvKL6ad43VU3pD7goY-SvntruazWEB9D3g@mail.gmail.com> <DND71XDB6WWM.2PTVHQZ6269O0@gmail.com>
In-Reply-To: <DND71XDB6WWM.2PTVHQZ6269O0@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 14:49:11 +0100
X-Gm-Features: Aa3M54qMlH8pqH6-oHOCiKCbgX1uavBt0p1aeDPUmP8tja-Onm1r8TVzZiFHLJo
Message-ID: <CAOQ4uxhjiQxtWAbUUs5M+rJRiucczPaZAn-8j5V8AhhCbw97ag@mail.gmail.com>
Subject: Re: [PATCH v5 03/12] fs: move fileattr sizes out of uapi and factor
 out set_preserve()
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 12:39=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Sat Dec 5, 2026 at 11:15 PM CET, Amir Goldstein wrote:
> > On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
> >>
> >> Move FILE_ATTR_SIZE_* constants from the user-facing
> >> include/uapi/linux/fs.h to the internal include/linux/fileattr.h.
> >>
> >> Move old flags preservation from vfs_fileattr_set() to a dedicated
> >> helper in preparation for the addition of masks to the fileattr API.
> >
> > This is a combination of two very random unrelated things so no.
> Fair.
> > Please move the move of flags to the definition of VER1 unless
> > you have a good reason otherwise.
> Yeah, I did it like this because the robot suggested it and I thought it
> was a fine since it's a preparatory patch.
> (Moved the SIZE changes to the uapi patch now)
>
> >
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  fs/file_attr.c           | 26 +++++++++++++++++---------
> >>  include/linux/fileattr.h |  4 ++++
> >>  include/uapi/linux/fs.h  |  3 ---
> >>  3 files changed, 21 insertions(+), 12 deletions(-)
> >>
> >> diff --git a/fs/file_attr.c b/fs/file_attr.c
> >> index cc1621d3b710..77e2f1bc22ad 100644
> >> --- a/fs/file_attr.c
> >> +++ b/fs/file_attr.c
> >> @@ -175,6 +175,22 @@ static int copy_fsxattr_from_user(struct file_kat=
tr *fa,
> >>         return 0;
> >>  }
> >>
> >> +static void fileattr_set_preserve(struct file_kattr *fa,
> >> +                                 const struct file_kattr *old_ma)
> >> +{
> >> +       if (fa->flags_valid) {
> >> +               /* FS_IOC_SETFLAGS */
> >> +               fa->fsx_xflags |=3D old_ma->fsx_xflags & ~FSX_COMMON;
> >> +               fa->fsx_extsize =3D old_ma->fsx_extsize;
> >> +               fa->fsx_nextents =3D old_ma->fsx_nextents;
> >> +               fa->fsx_projid =3D old_ma->fsx_projid;
> >> +               fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
> >> +       } else {
> >> +               /* FS_IOC_FSSETXATTR or file_setattr */
> >> +               fa->flags |=3D old_ma->flags & ~FS_COMMON_FL;
> >> +       }
> >> +}
> >> +
> >
> >
> > Excellent way to make the code more readable and break into
> Nice.
> > understandable pieces but this non trivial helpers needs a comment to
> > explain what it does, similar to the not trivial comment that you added
> > above FSX_COMMON.
> Ah yeah, makes sense.

And for just the factor out of preserve (with matching subject), feel
free to add

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.
