Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796156540;
	b=kqZyW2q1cdPYYN51moelL8tLN9X2L+5t8ptVwWSStsicA9iSNc8v79GHOiLEzDaT1mvK
	 fuhrzgs2YcbqPy7GM6LDZb1xCvpZ/2Ii/0BJtzVmUUUn9bn5p8gl4TFbmByX8FPJTuNvQ
	 Ehez6hEChaBcwhRTkkwfWgMN78tg3X9lO/OkNYGskr9PNYpd15yc2gYv095oAFBExlXqD
	 IeK0GM3KpS4llmBXkhL1db7zqaFyODPuw33iFJ9MnLToqf2CvFHyIlnxAY81eUbsWHbte
	 aiie+yjlyZMzM/Skyx4mn5VmvVFcdUkkEB9iE3z0agYN4uiTj5bz9vu8gASCxnzeX3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FYA+yTHJbaxA+67SYUEu6ZSgJRQxoXqhndKddvRvfqI=;
	b=MomE+p1LCCBZB3jMhH3z+ylSSXagszCy9L4N3T5TmhJb1oD7pc96JTHMAmK8inlNGOcp
	 RJTipvUJnEqPaXPvxZw9jdnfr+dX8QjELjS5sBnlk+8gUd4rxu37SElJHroHcOxHw2E6z
	 aLesJzf8vjPDTE217c6dNPIjrGbEQfywhl6Im3V2kqXeeIwjZTanpgIA0AXduVdoczBjv
	 WLg9y39XvgQkMHGE1NZ0+IutPVn8fmT77drcjlHYIOKZ7fHYvXXXleq50bwDZ6NhfUVLW
	 UPzjc7W/T/HpG2sJ0s0tpEbFeTAqD2rfY6hxfJlU1Ucfp5hccPyKClXeTOk6Rf+1/rA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=feHDS44A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09AB5606A327
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 20:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09AB5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=feHDS44A
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso8222051a12.2
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 12:22:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796156538; cv=none;
        d=google.com; s=arc-20260327;
        b=h17G8VpoHgMl8QaYcj3kldtf8YA7Q5uDp6XJiY+c6Sd8hzLAU2Kwb4TiVAGV2y/dqu
         DiZYsc0IBvM5dfvzPU6YJ7USsvrpBhz4RjIG9xstu17Qrsr0qJyBkfkIHaxplxSZ3Q58
         JTyx5hpfkyicm/4qtuSDfQ/bFR7pV4wmdylQJt72zrxWZsOi21mhEUreAs6BSHIXGpO8
         HlKEQsAEC1bQ+zI4BUAAE4iKWwQVvCVpUcsr+Xeb70aO2sEJdux/Xxn1TvS/ZvWNWVv1
         sCuIgLIYiQXvMLEmopiJaOJ+5f+PlY1jBK58Ea3VyvJxF86uAXFr6lPORafp2NIbiEjs
         mQjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FYA+yTHJbaxA+67SYUEu6ZSgJRQxoXqhndKddvRvfqI=;
        fh=wlIWKhBSFvKd02jtX1KbiLONV4HoTCAQKSjK1kC7Dhw=;
        b=aO9bfgxM7EzQquCIuSnUr2qhHBLy6K+USzCfGR0wQit5Ycaf5nV5+ZTBEB2lGRPhdI
         95Esodvfo0qTkvRSo2pn9R0yVssFzAO+mAvktST40U6cR32NUrW+LIONS4zNY0o8YDk8
         UZrc154+HwVIHHnFaXUyTlFrcNBX4sivBNkNXMITkkH7tmMQMmuX7Hvjhno6+pia5FcM
         glXtuTRmyCfWvP4OyL2BNr+TEb15rU3YhKyE9wRXq/F12jqwRL5YPtt7gSnSYGaWFtd5
         YOy5L7k3iae0gydK47YohK2bSotXHNXNT1QiCqCoZDK5N6fbhFBjxvoUQQqP516zn2ay
         S2mA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796156538; x=1796761338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FYA+yTHJbaxA+67SYUEu6ZSgJRQxoXqhndKddvRvfqI=;
        b=feHDS44AVqM+7+7glFDNRYVkJZJEpQ73h974LPrnr8enG9HGjhV/x07yKGnPuEseJn
         e649jAeQUK76JSzbVe3PWOIEELOBA/PO3PFyKL1/YIMQszFojiZiR/AOBFE5pHe1y+ti
         rViCdYRdfaDFgFGK2wnZ1VoG7SsY4Cyto8IltsmChh56nwaH3flQ4N2D5xbLDcRPDMxw
         67POoQVFdq1AeCLGb/+os/KCK9Ebh+gw+TlGPKBduWISsvb2Nn+VlR2YrOgejkxSSYow
         xdWAs6IGbc9m79h4R37r3V/rqmqQhp043LkLleT4DJDrLe2oXsgUTPsG/M7KBX5/+QCr
         3dgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796156538; x=1796761338;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FYA+yTHJbaxA+67SYUEu6ZSgJRQxoXqhndKddvRvfqI=;
        b=RHeVbAPNaSKVzxZj76JOZDWN6vd7SEcBOuO90qGo0H/Et9dgu8gJNzoNMtHbrh0aTn
         74bl8BZnppIm6OXreYMkOvCDSuTwFc9ozDKnooCNmB5N6XZeZVm5aeeGAjoFz+TOlkRt
         RrMf+tFnDxHZAApQ7ZgVxvVZsjH07XIE8t87mb283aA1almUtXA+u6/ygZK9xVgPrf3Q
         HENcHmiLXdtBWgiqrTJd6KdPtO8B2yHxM1+Y0lLkmOjK+tyXi9kKlcUDvZT+vtF4u6Ku
         9dTrogNIiCzCAuqzrLTQl4b3T+MyknLiVbHX5RsVvi2LiKTvHKe9BQvia3qBrzclQTDa
         HGRQ==
X-Forwarded-Encrypted: i=1; AL+hErEDolPKjGMxxB01kXt9cnxAI/xvrQuXSBmi7548OypGWYWoGMP6uJbKXlM+EpxSsGLWcwRbvsGhffo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+bUmfDLdp9mcNB+4uoOvW7vr/CzOecj4reH4XTMbOq1KLqU4Uq
	9dw5XWBDV6XI5mUgDl3YsICb8FtTti/MTdoUH6rnQ8rdKmyvMGEc7MHYfW5j3rDmEefT4DsnKos
	V9vqEIRAzoAMRxJcKlYZRsXEgO5t32g0=
X-Gm-Gg: AZFdTZcX/rFbxtiKX1RqT0iAzHOSYD/r3bacuFIgYjoJOR9JkUt7xRtillgTINsu4EY
	Ri6rPAh5zbfwTrelkvv+xZpbN57/bU3+wTdXx19MXv/6XEj3xbYzOkmlFCPWAYeuo/BhIf3B1cD
	isgt+u8UzDeweYxKp1WcGwhwx1FEVGwOdrcnDGNU2rxPh6614pVoO/0n3uGuEKXusCJYASDLTa0
	pM3Epg9NT+nFi2Ct8B2I2npwPn777MTN/QMekd6UtEUED1qc0l7AebWvVVGSYjoeBlnY9yvkbyM
	B877n8npwK9lcNhv9QU9wxrMSWzBpDmdp6RBn9gYkBR97yccc6qPpCefzsUwLPD8llM2JL3DZzH
	tfnOazgytlNvq3HuX4j/IrncK7SGftjhpkIgyuVkeaC+VEsl3CsHia7gCAhpQgIe96STXgw==
X-Received: by 2002:a05:6402:13cb:b0:6b5:709e:2196 with SMTP id
 4fb4d7f45d1cf-6ba37ec43e9mr26435670a12.40.1796156538030; Tue, 01 Dec 2026
 12:22:18 -0800 (PST)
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
 <CAOQ4uxjaUDL3psCOP0Lekrr-RoLL1j3g15OZNUWPaZ0EAo_YbQ@mail.gmail.com>
 <DN8PW80456E4.2VGKHJYNQRGJX@gmail.com> <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
 <DN8V29K4KGG4.DIS2Z9VGT34B@gmail.com> <CAOQ4uxjjRWmUuSVP8fx3H+=QBY_x789eXBg1N8EotJF8_V-dSQ@mail.gmail.com>
 <DN9NOW6XVVRI.3M8UC7677DWI@gmail.com>
In-Reply-To: <DN9NOW6XVVRI.3M8UC7677DWI@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Tue, 1 Dec 2026 21:22:05 +0100
X-Gm-Features: Aa3M54oj-d3LyFAUqnwRz3v0K6CKB5ViQpEOtQPfU_NHy0JGK6AEFsEDF3p4gq4
Message-ID: <CAOQ4uxiyTc1z9HZSAapcmwA-QaZi9FMFBOu5i6D0JU7Cv=G1ig@mail.gmail.com>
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

On Tue, Dec 1, 2026 at 8:51=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Mon Nov 30, 2026 at 11:54 PM CET, Amir Goldstein wrote:
> > On Mon, Nov 30, 2026 at 10:25=E2=80=AFPM koraynilay <koray.fra@gmail.co=
m> wrote:
> >>
> > ...
> >
> >> > This is exactly what I was looking for.
> >> > PROJID is only singled out in one place (here) when defining the mac=
ro
> >> > and a comment above the macro explains why.
> >> > From this point on the macro describes a trait, which has a very cle=
ar
> >> > meaning, without mentioning any specific flag.
> >> >
> >> > Good job, bot ;)
> >>
> >> Yes, though, when trying to change the current code to use it, I'm not
> >> liking the name too much, since it seems like it's a subset of
> >> FS_XFLAGS_FSXATTR_MASK, while it's actually not, since
> >> FS_XFLAGS_FSXATTR_MASK does not include PROJID.
> >>
> >
> > IDK, you can try _[GS]ET_MASK
> > it's a more accurate description.
>
> (definition reminder:)
>
> /*
>  * Writable xflags used to check and convert from masked request to unmas=
ked
>  * request.
>  * Includes FS_XFLAG_PROJID because masked requests use it but unmasked
>  * filesystems that support fsx_projid don't know about it (because
>  * FS_IOC_FSSETXATTR has no FS_XFLAG_PROJID bit).
>  */

If they don't know about it why don't we strip it?
This comment does not explain this at all.

Let me try:
/*
 * xflags that can be changed on a filesystem that does not support masks.
 * The VFS converts a masked request to an FS_IOC_FSSETXATTR style request
 * for such a filesystem, so these are the writable xflags of that interfac=
e.
 * FS_IOC_FSSETXATTR has no FS_XFLAG_PROJID, but it can change the project
 * ID via fsx_projid.  A masked request selects a project ID change with
 * FS_XFLAG_PROJID, so it is allowed here and converted to fsx_projid.
 */
> #define FSX_FSXATTR_SET_MASK \
>         ((FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK) | FS_XFLAG_PROJID)
>
>
> Which of these do you think is better?
>
> FSX_FSXATTR_SET_MASK
> FSX_SET_MASK
> FSX_UNMASK_CONV_MASK
> FSX_UNMASKED_SET_MASK
> FSX_CONVERT_SET_MASK
> FSX_COMPAT_SET_MASK

FSX_FSXATTR_SET_MASK is ok.
None of the other names make much sense to me.

You could consider FSX_FSXATTR_MODIFIABLE
named after FS_FL_USER_MODIFIABLE.

I don't think it is better than _SET_MASK, but I could live with either.

Thanks,
Amir.
