Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796072687;
	b=UJzC6xtuAevQyQlyxaqe5JEn+ZdZ0BAVTv9yVV+9FeW8NKON45YEmSfVOy0JMlIxCyz4
	 ASVSYongAk5+7jeLpkuWOSJa8lsNqtNFTyNyIN5eHbg7dL8jCK3kHj196yaVTTX5zObJv
	 ylwBv2ytdcMWk2tFVrbm1zaX509kcj+xzb/JsBroTFJ4/8J/vtrrJ5wvZQydX4e6FMl4z
	 ESFgSVNSbVdoTEQEjpnYNDlMH9iwJ8cme5d1UOSaCdtWewLHDou7yXHKsevCe7mzoMzdb
	 xMOGtwlNZTeI+CRZ7blmckoScZQAGeY0HM9Ksl0h2bpREYn8z8ER1fVsl8QZuo37c8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796072687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Jr5ZTV74xxpdP+cgdC97dO1ONHRJmgjcxaje/hqOZkQ=;
	b=cgGOunTwf0RZK05ws1Jrz8mLUpQ0tZXG3WC2X4oCGXsxNhp3zOet+k88t0DT+LEAvnXa
	 3N1n/k2KuDuslNhWioGTG+f6syI7mUBB4/fv/5KYBpssGvxxqQBYPQCB2/vBxHiaxBAq1
	 daUz/BJgN6Jd7Sl5hlLMzw85tpSahX+TjCBXbZQBmF7pOIIQIkeP2zlyuq0LQ28KepPoA
	 +mMsbix0So/nfkhzItkXCBr7g0ihxEPi+w41cPd8nNDI9R80JdThTpjGDlSA71iU9CZDa
	 1RmH3CikLbTKDb+HA6K1qtW8vMnNGrbbEfhQtKuwVVYk+52JqMDsMqcnMo6iSg9GIoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O4jrY7ya;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C8A606A337
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 21:04:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49C8A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O4jrY7ya
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so12803369a12.3
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 13:04:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796072685; cv=none;
        d=google.com; s=arc-20260327;
        b=IUYnovYk6Fy+FKX1bGSKdP6ZOgCVQ+dco4OurohHl4IZc6il0Jj5zpSQ2PxfmSIxV0
         mcMgCZ3Ys/FKSe6fWjbyrYxoBb0qWGnVXU+0DZnwfijqVLvpJ+w52IXZNtdPIvQi77xB
         qHmc2JCO7NO0L08iH92sr7Z5BOgujRbyTHSxn7RgX9GqNnjbmS/+bEfw3RjtCpjflB4K
         2rKjfvHzcXEPM/R+0br56NVGPcYZjB28gm8OfcVPq8kaREFfyyiUPAysbHa2U8Gw9Baq
         O2DytkBv0ZaBCxUjYxYJctuCQjEyI1DaPHqkhywl/cvGAmM20Xh8f0hUmWwKStX8gQz3
         cP1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Jr5ZTV74xxpdP+cgdC97dO1ONHRJmgjcxaje/hqOZkQ=;
        fh=LmsOjVakY/8rEZ9WfR9uebUBLxYoYCWN3eTV/8NQLdo=;
        b=FqKaFgYj4uGOaugs/w49Lk5sA4w1nnbEM2O3hhNn9B+kWy7b1wgJJw/mub5z30+DKT
         C0pWW+2QtdaV5D1bq7T+5ORqsN53mJ8AoO27Xs5ZhnK9z6MITKPv1b67hveBMmTkcrzW
         vqDRUThmO+VnciFgYPjHYo2phsmcRF/d+kblMy5OgZKgWf0WFUyM+a9Y1VivjYcsMOgU
         yXGUINOlKxVKijTS16khzKtKll7ouR8WstUCJZE/qGPY/VA/hTyJhli4GwmVBau7ushm
         5O3k3pOKN/ELIrX6kYc2acmmYW304d18tmpsn7PGgQ8A0KYuoK4KbcOjK7VqjE8sXhNU
         v7VQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796072685; x=1796677485; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jr5ZTV74xxpdP+cgdC97dO1ONHRJmgjcxaje/hqOZkQ=;
        b=O4jrY7yakYszGdUx/W6hxVuUlKfdK+OJQFN+ndvpzBnHGuzuvMf8GrxPGDCl3TOJ4N
         0Mdq3m070WUPt+V+eTl8/KLQDJpTx6AOilTDKerzvUZ0K3+ZpCHW9sVftRsjiA6o4naz
         iLuh58jFe9C/CJT+thVL0YGMTsA6SNHt9lNQGaW8zKKVM04JMiJBTKHa4lPRIGtKuHSE
         RkvcrtBhiv4CLPFW/Z1mH6ttHfT4xu4+S/mHjhzms8EbWcthR2TaNkcU2+oZQVgtMRmg
         yQmeMNVAV80/raPi/XR19ZI3d8tK+AC2kN9N5pBOSdCb30/OeILMcYQl/TMd9DS6u3jm
         +4mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796072685; x=1796677485;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jr5ZTV74xxpdP+cgdC97dO1ONHRJmgjcxaje/hqOZkQ=;
        b=ZF+WfDaFI5AEnX4goZ7WB5cPmvPMsvnhUUmpQex4xSNm2Z6GCoueecX68vNUMuCLLe
         p3TU3hWX6MUuau0biLRSHaxeT/aXvovAzdVyL7s8OIaSBhny/Zp+6cpEjitRcaYV4lF4
         EVwaNrOnMi90dbnrDX6zaTBEvTm+MFyBkwHu0UxjKAHc6ijz36tJoArLrfit1BmKrSxG
         a9vuZj8AL1j2nK9E8m8HBm2vivrQRCV+A+g7WJ1UFWUIFXh168Cl1VxsH4Lnmv2dt4lo
         O5334UiIPaZ8RC6Ec7neF7LYlj34b7f+ZuTGkbmiLA+dp7qE+hejmjOj8ak4NFOV+Pea
         m51w==
X-Forwarded-Encrypted: i=1; AL+hErGyyJ41uO7wV3x0WdsNaEM20olFojShTVl0LNDqkVMSQ8GmPnRJP3IGt9KN1SRxmlpZwSYGinBUbPg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3gPibh/dlAMFmBppcT19gXu6HIkvTo9Mnjp0v/uv7NGYyNvO5
	ukVyO7Ccx5AgHy49q7570mA7Fw3c4kUiR0WIYugolE0tGRmDi9rjB+xXlCiKfe+yQ0P1zpc1G9/
	k50FkTsLfI6efD/LrFUI+xg/S8YssKBQ=
X-Gm-Gg: AZFdTZc9gTkxl0dRgWZlCqbG2zMCDVQ0EBIqeInMKg1/gkOkgDAJnQ0AD21g9MxzOKe
	U1GrqneZdAGiKZyzayMvLPnHLhSvJVU9YjFqBodMl+xsPflqsrg9d9aQ2E6FCIdy5moTzVQRLZS
	5HFM0LcNCkEgp1dbczNujytDS+He/YpnSrOG/VkZ1AA0fa0h/y+x5ugTSZxpKqdLl8t/6WEd1Uw
	ZxT4CWyZBSCHb2uDw4n5URZtFcbHa9Ph+Ti2x/2RE5CWuD5pSJLAOOi52dGgfpndRgkVgiU4ZuR
	Y3pPugIopAzdcW8kw25T8wTBEyyToMszZv9XPjE4bddpaxjtVX/hHgZ6X2ayonVtSNTr8yv2Mls
	5M5vPj88vhXk1rCn+aDATpTT4lnXbw7hAdzMI1LT8/kcZ+fWK7oXoYRRCxpI2IgWWXzFIyQ==
X-Received: by 2002:a05:6402:42c7:b0:6ba:bdfe:e46e with SMTP id
 4fb4d7f45d1cf-6babdfee623mr17967235a12.44.1796072685313; Mon, 30 Nov 2026
 13:04:45 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-3-koray.fra@gmail.com>
 <CAOQ4uxi_c-8Yu=X2xGow-Z0pnT0z5Qg6ioGg+hJtiz+jVakG8Q@mail.gmail.com>
 <DN80U8EGA94O.3CSQDV5GXEV75@gmail.com> <CAOQ4uxhb3bfsctKMtNZMEx35ofBw6rzsLP8SiX27TroscuQeTw@mail.gmail.com>
 <DN8I9NR5BOCA.2HY15ESL5G31P@gmail.com> <DN8IDPJTPASJ.26LBOB3ISEKXT@gmail.com>
 <CAOQ4uxjaUDL3psCOP0Lekrr-RoLL1j3g15OZNUWPaZ0EAo_YbQ@mail.gmail.com> <DN8PW80456E4.2VGKHJYNQRGJX@gmail.com>
In-Reply-To: <DN8PW80456E4.2VGKHJYNQRGJX@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 30 Nov 2026 22:04:33 +0100
X-Gm-Features: Aa3M54oM4FVK_jlgEZpzwsMu3Hf5id-wXwtWl2sRd7yfV_963rQO7N_K2Z5jRbI
Message-ID: <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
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

On Mon, Nov 30, 2026 at 6:22=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
...
> >> >>>
> >> >>> For PROJID, personally it could also just be put in FS_XFLAGS_MASK=
, my
> >> >>> concern is that it may break programs, even tho fsx_xflags is alre=
ady
> >> >>> expected to grow (as per your 276e136bff7e ("fs: prepare for exten=
ding
> >> >>> file_get/setattr()")).
> >> >>>
> >> >>
> >> >> I am too concerned that this would break programs.
> >> >
> >> > Hmm, I'll ask the robot a bit about solutions to this, but...
> >> > what about adding an exception for PROJID that it must never be set =
in
> >> > fsx_xflags and only used in rw_mask (so for chattr -p)?
> >> >
> >
> > I don't think this is the answer. Let's see what the bot has to offer.
>
> So the bot said that keeping PROJID outside of FS_FILE_ATTR_XFLAGS_MASK

Don't you mean the other way around?

PROJID is in FS_FILE_ATTR_XFLAGS_MASK and not in
FS_XFLAGS_FSXATTR_MASK?

> is the best solution, and suggested adding
>
> #define FS_XFLAGS_FSXATTR_RW_MASK \
>         ((FS_XFLAGS_FSXATTR_MASK & ~FS_XFLAG_RDONLY_MASK) | FS_XFLAG_PROJ=
ID)
>
> to be used in the code/docs.
> I'm not sure this is the best, but it would simplify reading the code.
>

This is exactly what I was looking for.
PROJID is only singled out in one place (here) when defining the macro
and a comment above the macro explains why.
From this point on the macro describes a trait, which has a very clear
meaning, without mentioning any specific flag.

Good job, bot ;)

> Also, could we change FS_XFLAGS_FSXATTR_MASK to FS_XFLAGS_FSXATTR? (and
> so also FS_XFLAGS_FSXATTR_RW)

This reduces readability considerably IMO.
There needs to be a clear separation between the
flag macros and the flag collection macros (traits if you will).

> And I'd also change FS_FILE_ATTR_XFLAGS_MASK to maybe only
> FS_FILE_ATTR_MASK, so it's not too long.

Losing the FS_XFLAGS_ prefix is not good IMO.
I did want to offer a change to FS_XFLAGS_FILEATTR_MASK
to be consistent with the rest of the collection/trait macros.

>
> And at this point, we should consider all _MASKs to be frozen and only
> expand FS_FILE_ATTR_MASK, with the exception of converterd FS_*_FL
> flags.

This is something that we can definitely document as a guideline -
use the latest v1 syscall uapi for new flags, with the exception of
xflags for existing FS_*_FL flags.

However, a filesystem can only report a new flag after it has opted into
masks, so if a new flag requires converting many filesystems,
it may not be realistic to maintain the freeze rule.

Hopefully, the work on the may-share flag came just at the right time
to allow for the ro_mask exception, so observing the guideline for
new read-only flags seems doable.


>
> so:
>
> FS_XFLAGS_FSXATTR would have the ones that are in right now + all new
> FS_*_FL converted ones (same for RDONLY and COMMON, etc)
>
> FS_FILE_ATTR_MASK would have all FS_XFLAGS_FSXATTR + all new ones
> (MAYSHARE, BTIME, ...).
>

Yes, it sounds like we are converging :)

> > Isn't PROJID in FS_XFLAGS_FILE_ATTR_MASK, but not in
> > FS_XFLAGS_FSXATTR_MASK?
> > Is there more to it than that?
>
> Currently it's set like this, and there shouldn't be anything more to
> it.
>

Nice. Looking forward to v4.
I hope I have some time to rest before, but probably not :)

Thanks,
Amir.
