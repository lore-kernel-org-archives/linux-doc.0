Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796513699;
	b=hLWK9nc7nIAZhbDC5WbbFvsAZ60siNyHEu7yCQtykIzr9fXg45J5pWUVbq+O82ilXGKl
	 Gk5Vy6PehZwCbTv2MpD5bGdcJIVxmg6jyBiSgIKvrmGjbxhorsdynjWYBbMdBAHX9hmrv
	 Jis1lnv++YRftYRb5aRqFsmK9b/4S8Ya5QTkYDGrFd01+ukqz5syAgfV6Um+9cgLnE7XE
	 YlbIOOtXdKWhQRaWNwjLQTaANH5etSnhsNKgo7BqJB3Lhq6aoLMHKZqHc+oD0ZhC3pXPv
	 pcIHRFVn8qENXfInhF5MXtYc6IvQj5BKZGdvUvPkvTDcF7wpwAU7PRHxs3Jac8yYdAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796513699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:To:Cc:Subject:From:X-Mailer:
	 References:In-Reply-To;
	bh=6R5Qi7vCgJlk8rBjK6GO5kTHDD4pEW4bt4Jk8VjhVy8=;
	b=3G0pMjuPWTey2l97OvwhC97ZYtmv5TZx1DbAlRz5Ms8vkHr2XUNer4G+O9j/VvkP59/U
	 Mn+NMIarjFfrJ4iYaoGzEA7eR1rU7v4p5CkHqwPsakCkMmO1ZKeT9Zxkv6wE7E0qkDb6A
	 ic/8Z4R/Kk1d7TqbxBJ3DKgFgCzHQNljKBuOINAATx5Sra38Bl2uuf5R5TCuSR0IXbkgl
	 UU5OrtONNNkCfcqg55OGijoop2NMtNEkNxhvHICnNkO9UVrgLhm40uPl07DCd88+v902B
	 jK3NhY3oPN7kNX2XI8ZVWVy/5mvgi83+pvVgiw5IHcBAVWC6z05SezsTx8GyS9UEqjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DWF7M4F+;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9984D606A322
	for <linux-doc@vger.kernel.org>; Sat,  5 Dec 2026 23:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9984D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DWF7M4F+
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1350989f8f.0
        for <linux-doc@vger.kernel.org>; Sat, 05 Dec 2026 15:34:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796513697; x=1797118497; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6R5Qi7vCgJlk8rBjK6GO5kTHDD4pEW4bt4Jk8VjhVy8=;
        b=DWF7M4F+Tvp2OZ30LajG3QSkooOag5DKti4qR3TVGE5LCDwrNqqRZXN7yKaTOENjEd
         q7zERbYsKtcfHm2ireEa5JEjuH7jySuk0fEqWTg8mMwten2rtdzzDYVw6+AXzOha9zg8
         ygjd+OqMvXNzyWi6fPsO0Y0r9y7q81DFpMN5YohNqGJvk5hxIAyvAZSJlgap3ZlC5o96
         3nhJzGMLU9jjc2Iu0UG2JmflAyJHYVdHDMj6fE0PuYfUlTRwASfu+WwV+gcbdhJfw2jS
         ZdkS0P/aGw0AEAUXzDIc5fnFhTMK5FRTU+gmLFAnKBqNEyKjxBDzRswWSZhMhzwpxk56
         2pcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796513697; x=1797118497;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6R5Qi7vCgJlk8rBjK6GO5kTHDD4pEW4bt4Jk8VjhVy8=;
        b=ZSSrAhBdlvDhx7hPPqbZjikQWhPdzLLofL6LWasdtaGuQGzfJwVzLfinVz/Cyu49nO
         XMMJN6OwKOqcyTRyXMeacOx64PmDO/mVXOwyMjuxiy5HAGG55NOeJbxdfVwmvnlwl4jP
         OuCouw7ZJ2/hMEZ9Ow+tgp8mL/Lw0/lZxUzYFBsq2Iht2AYzo8pWcexyDLKwshmKu6do
         amgKbtJGY9tb1M5lbXOc3GvKILBL4cPbrrhREf/a7BWeyURfVGpNxmFsk9wdfWO51CUp
         e+eBDf5RnYffnlWxSwTxc+Rv3az2ibjs8+Lrk8wQTecu5SXp/5GR3SSAD9kY0t49cTmG
         yOhA==
X-Forwarded-Encrypted: i=1; AL+hErEaDmQT1zweY5EPQOoBkRXKPrdKN7b9jNOGrSD+t6Sw9Rcr2kBJLhM9+qy0MusvyzgjGb3V+3kLGao=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0EXP11ofXF5/DYw2o+lNcIx17QD+61dnd0L2vkQ2aMGmLj216
	NkglJw0xpb+ZBYIQjC3ffZ5YxDfCaG3CTPdj63HSTOPu5QfcDANgz6Nf
X-Gm-Gg: AZFdTZfV8l3U1+iYA76TOVk9zbnn67t+ZJfDyKWl0V+5GnRcDek7gJkvtbkfOlZ5WYJ
	M5Co63exc9BIHpBAvZAYtD8JZPF9566FR4XVMnAXiKAepflLzJHwt+FhHwi3JhGaVSSTyzQqkW4
	XP/hmuw0EubzVj5wjTHC4ldO6dizy6AQDf+BxSZwdeee4s0RY1BiT8/4FZbsqO7h5v87m2Q+9xt
	qwhx4nDfh9B8E6PMm0LoZdvapNIOxjiWfWH7XxLFAFNId700pNSpw2qopxnP4ai4+33oLnWLqWQ
	UkfLPsCm/dEx18csIDjA7bycAhsek/rckdRYG4oMfsN2k5lotvQ2iGKsb7hMroPOM48ViPBjASt
	ecLCojna5pB92VzISnvLYZeJoJmX1swudHcWhoQh9c98xcQTmJ+Px3xcYoM/4YCUY55ZX0nS3zn
	2CmyCZxvYduaNiyxzeZiIkilIq1e7xqzx4bsmGZGXJEnOPIa2NIddfewQbI8jPjxeZzxw29SmIV
	0uZnYp53CfceQdEVJ8jBXApIPK49n5cA4qR368YGtd43OjrXh8UVZazk67one4t/0N0mBiVKdno
	EiFnr+IgeP0ChWJVwZYCJpKwDg==
X-Received: by 2002:a05:6000:178d:b0:4bf:2f91:dc71 with SMTP id ffacd0b85a97d-4d1e9b208e1mr13185715f8f.42.1796513696964;
        Sat, 05 Dec 2026 15:34:56 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d168a63852sm13389752f8f.0.2026.12.05.15.34.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 15:34:56 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=fe9055f17f573ee46d13474a5d7074beb4586a3644924d54c0df95c89156;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 06 Dec 2026 00:34:54 +0100
Message-Id: <DND6YDOL0ZNG.R3W78UPSIB7@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Eric Biggers"
 <ebiggers@kernel.org>, "Theodore Y . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim"
 <jaegeuk@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J .
 Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Miklos Szeredi" <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, "Lauri Gates" <lauri.gates@gmail.com>, "Christoph
 Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v5 07/12] fs: add missing FS_XFLAG_PROJID xflag
From: "koraynilay" <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261205142411.164484-1-koray.fra@gmail.com>
 <20261205142411.164484-8-koray.fra@gmail.com>
 <CAOQ4uxhX6jOwMJ=NEi25QvUG2Rb4LVg2zFO7nKqYLDUoB1SR8A@mail.gmail.com>
In-Reply-To: <CAOQ4uxhX6jOwMJ=NEi25QvUG2Rb4LVg2zFO7nKqYLDUoB1SR8A@mail.gmail.com>

--fe9055f17f573ee46d13474a5d7074beb4586a3644924d54c0df95c89156
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Sat Dec 5, 2026 at 11:08 PM CET, Amir Goldstein wrote:
> On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
>>
>> Add FS_XFLAG_PROJID to the UAPI header and include it in
>> FSX_FILEATTR_MASK so file_[gs]etattr() with AT_FILEATTR_MASKS can
>> advertise, set and clear the project ID using masks, while keeping it
>> out of FS_IOC_FS[GS]ETXATTR and non-AT_FILEATTR_MASKS callers.
>>
>> Add FSX_FSXATTR_SET_MASK to specify xflags that are settable by
>> file_setattr with masks on non-masks filesystems. This macro is then
>> used to validate input xflags in fileattr_set_from_masks().
>>
>> Signed-off-by: koraynilay <koray.fra@gmail.com>
>> ---
>>  fs/file_attr.c           | 32 ++++++++++++++++++++++++++------
>>  include/linux/fileattr.h | 12 +++++++++++-
>>  include/uapi/linux/fs.h  |  6 ++++--
>>  3 files changed, 41 insertions(+), 9 deletions(-)
>>
>> diff --git a/fs/file_attr.c b/fs/file_attr.c
>> index 8b9785447e72..7bfd7651d1d8 100644
>> --- a/fs/file_attr.c
>> +++ b/fs/file_attr.c
>> @@ -138,6 +138,8 @@ static void fileattr_to_file_attr(const struct file_=
kattr *fa,
>>         fattr->fa_extsize =3D fa->fsx_extsize;
>>         fattr->fa_nextents =3D fa->fsx_nextents;
>>         fattr->fa_projid =3D fa->fsx_projid;
>> +       if (fa->fsx_projid)
>> +               fattr->fa_xflags |=3D FS_XFLAG_PROJID;
>>         fattr->fa_cowextsize =3D fa->fsx_cowextsize;
>>  }
>>
>> @@ -208,6 +210,13 @@ static int file_attr_to_fileattr(const struct file_=
attr *fattr,
>>         else
>>                 fa->fsx_extsize =3D 0;
>>
>> +       if (fa->fsx_xflags & FS_XFLAG_PROJID)
>> +               fa->fsx_projid =3D fattr->fa_projid;
>> +       else if ((rw_user_mask & FS_XFLAG_PROJID) && fattr->fa_projid)
>> +               return -EINVAL;
>> +       else
>> +               fa->fsx_projid =3D 0;
>> +
>>         if (fa->fsx_xflags & FS_XFLAG_COWEXTSIZE)
>>                 fa->fsx_cowextsize =3D fattr->fa_cowextsize;
>>         else if ((rw_user_mask & FS_XFLAG_COWEXTSIZE) && fattr->fa_cowex=
tsize)
>> @@ -290,8 +299,11 @@ static int fileattr_set_to_masks(struct file_kattr =
*fa,
>>                 if (fa->fsx_extsize !=3D old_ma->fsx_extsize)
>>                         new_rw_mask |=3D new_xflags & FSX_EXTSIZE_MASK;
>>
>> -               if (fa->fsx_projid !=3D old_ma->fsx_projid)
>> -                       return -EOPNOTSUPP;
>> +               if (fa->fsx_projid !=3D old_ma->fsx_projid) {
>> +                       new_rw_mask |=3D FS_XFLAG_PROJID;
>> +                       if (fa->fsx_projid > 0)
>> +                               new_xflags |=3D FS_XFLAG_PROJID;
>
> Where did this > 0 come from
It came from me checking > 0 for all 3 fields, which then I removed but
didn't think of changing this one.
> All other places including fileattr_fsx_ok() treat this as
> if (fa->fsx_projid) or
Yes I agree that's better, changed.
> if (fa->fsx_projid !=3D 0)
> if you want the uglier version of fileattr_has_fsx()
> which I anyway suggested to convert to use fileattr_fsx_ok().
>
> Other than this nit, nice readable patch, so:
>
> Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
koraynilay

> Thanks,
> Amir.
>
>
>> +               }
>>
>>                 if ((new_xflags & FS_XFLAG_COWEXTSIZE) &&
>>                     fa->fsx_cowextsize !=3D old_ma->fsx_cowextsize)
>> @@ -326,14 +338,14 @@ static int fileattr_set_from_masks(struct file_kat=
tr *fa,
>>         u32 new_xflags =3D fa->fsx_xflags;
>>         u32 new_flags =3D 0;
>>
>> -       if (rw_user_mask & ~(FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK))
>> +       if (rw_user_mask & ~FSX_FSXATTR_SET_MASK)
>>                 return -EOPNOTSUPP;
>>
>>         /* Do RMW. */
>>         new_xflags |=3D old_ma->fsx_xflags & ~rw_user_mask;
>>
>>         /* RMW filesystems only expect writable fsxattr xflags. */
>> -       new_xflags &=3D FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK;
>> +       new_xflags &=3D FSX_FSXATTR_SET_MASK;
>>
>>         new_flags =3D xflags_to_flags(new_xflags);
>>         new_flags |=3D old_ma->flags & ~FS_COMMON_FL;
>> @@ -357,7 +369,12 @@ static int fileattr_set_from_masks(struct file_katt=
r *fa,
>>                 }
>>         }
>>
>> -       fa->fsx_projid =3D old_ma->fsx_projid;
>> +       if (!(rw_user_mask & FS_XFLAG_PROJID))
>> +               fa->fsx_projid =3D old_ma->fsx_projid;
>> +       else if (!(fa->fsx_xflags & FS_XFLAG_PROJID))
>> +               fa->fsx_projid =3D 0;
>> +       /* Strip PROJID now that we've used it, old format doesn't have =
it. */
>> +       new_xflags &=3D ~FS_XFLAG_PROJID;
>>
>>         if (!(rw_user_mask & FS_XFLAG_COWEXTSIZE))
>>                 fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
>> @@ -443,7 +460,8 @@ static int fileattr_set_prepare(struct inode *inode,
>>          * namespace. Enforce that restriction only if we are trying to =
change
>>          * the quota ID state. Everything else is allowed in user namesp=
aces.
>>          */
>> -       if (!fa->has_masks && old_ma->fsx_projid !=3D fa->fsx_projid) {
>> +       if ((rw_user_mask & FS_XFLAG_PROJID) &&
>> +           old_ma->fsx_projid !=3D fa->fsx_projid) {
>>                 /* Caller is not allowed to change the project ID. */
>>                 if (current_user_ns() !=3D &init_user_ns)
>>                         return -EINVAL;
>> @@ -488,6 +506,8 @@ static int fileattr_set_prepare(struct inode *inode,
>>                 fa->fsx_xflags &=3D ~FSX_EXTSIZE_MASK;
>>         if (fa->fsx_cowextsize =3D=3D 0)
>>                 fa->fsx_xflags &=3D ~FS_XFLAG_COWEXTSIZE;
>> +       if (fa->fsx_projid =3D=3D 0)
>> +               fa->fsx_xflags &=3D ~FS_XFLAG_PROJID;
>>
>>         return 0;
>>  }
>> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
>> index adb586e21fd5..8dcabbb294fa 100644
>> --- a/include/linux/fileattr.h
>> +++ b/include/linux/fileattr.h
>> @@ -52,9 +52,19 @@
>>         (FSX_COMMON | FSX_RDONLY_MASK | FSX_VALUES_MASK | \
>>          FSX_DIRONLY_MASK | FSX_MISC_MASK)
>>
>> +/*
>> + * Writable xflags for filesystems that don't support masks.
>> + * The VFS converts masked requests to FS_IOC_FSSETXATTR format, which =
lacks
>> + * FS_XFLAG_PROJID and uses only file_kattr.fsx_projid instead.
>> + * Include FS_XFLAG_PROJID here so masked callers can use it to select =
project
>> + * ID changes on unmasked filesystems.
>> + */
>> +#define FSX_FSXATTR_SET_MASK \
>> +       ((FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK) | FS_XFLAG_PROJID)
>> +
>>  /* All xflags supported by VER1+ file_[gs]etattr() with AT_FILEATTR_MAS=
KS */
>>  #define FSX_FILEATTR_MASK \
>> -       (FSX_FSXATTR_MASK)
>> +       (FSX_FSXATTR_MASK | FS_XFLAG_PROJID)
>>
>>  /*
>>   * Merged interface for miscellaneous file attributes.  'flags' origina=
tes from
>> diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
>> index d402db1a2254..337bb00b0e64 100644
>> --- a/include/uapi/linux/fs.h
>> +++ b/include/uapi/linux/fs.h
>> @@ -236,8 +236,8 @@ struct fsxattr {
>>   *              suggests a preferred extent size for new allocations. (=
in/out)
>>   * @fa_nextents: Number of data extents in the file, read-only. Filled =
in by
>>   *               file_getattr(2) and ignored by file_setattr(2). (out)
>> - * @fa_projid: Project identifier. Used by quota systems quotactl(2) to=
 group
>> - *             related files. (in/out)
>> + * @fa_projid: Project identifier, value of FS_XFLAG_PROJID. Used by qu=
ota
>> + *             systems quotactl(2) to group related files. (in/out)
>>   * @fa_cowextsize: Copy-on-Write (CoW) extent size hint in bytes, value=
 of
>>   *                 FS_XFLAG_COWEXTSIZE. This value suggests a preferred=
 extent
>>   *                 size for CoW operations. (in/out)
>> @@ -294,6 +294,8 @@ struct file_attr {
>>   */
>>  #define FS_XFLAG_CASEFOLD      0x00040000      /* case-insensitive look=
ups */
>>  #define FS_XFLAG_CASENONPRESERVING 0x00080000  /* case not preserved */
>> +#define FS_XFLAG_PROJID                0x00100000      /* project ID */
>> +
>>  #define FS_XFLAG_HASATTR       0x80000000      /* no DIFLAG for this   =
*/
>>
>>  /* the read-only stuff doesn't really belong here, but any other place =
is
>> --
>> 2.56.1.dirty
>>



--fe9055f17f573ee46d13474a5d7074beb4586a3644924d54c0df95c89156
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxSfngAKCRDmj22qf5IG
XNJIAQCCmNUQV1j4Q/PvNw7/1lOX2/XhUUP0Nm5aJuJm0IhtZwEA8coNAxPmF/F2
CuH4vJTdjT++MgP+vPuW8QAdvqkJzQ8=
=x01o
-----END PGP SIGNATURE-----

--fe9055f17f573ee46d13474a5d7074beb4586a3644924d54c0df95c89156--
