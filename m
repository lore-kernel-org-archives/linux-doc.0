Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796508531;
	b=Rl5NJUNTBZcA9YM3pbc2KTeBKyhNgOmGtvuK/CZ+cTHNpVPe+Qcx/MdvKOQCnAfedG7c
	 mttbpnq7L1JNW0eKGZ4bIpQcMq65EFppd7Jtk3kG2Emz/dCvjHT5Wb8w4QQMNGkPeess/
	 M6XJEenkgOuNVZYYh0HmSnR9pEGnAFfLFY8+Iei4WIbkWgtxSPPOwbj2iPiQGSw82oNqV
	 96tYYnYttNWoYEYqfDDBk7g/NsX/8B1u7RAqVxolMUccztG6qoeuBD+4Gdu3LX/ce1eQ+
	 lNWpSHMQtKtkJLVy7haQKRRviUFq3vGHajLyQLz9TsSOTu14XpfGOpnxRoujg0lkE+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=a0s3vy7M6q+gZoko2sCSgqUcf2jv+OLAJVX5USVpWjc=;
	b=PDSfKWljyPABTtR3f8ecVC059PQIYzAy4DxFRE0j0HqwkdyyFb+hXXBqGpQjCjSZtYWy
	 ZLlyXkyjyj3YzTFVEjOov7vmisSFOpIt23EF6BW9kbmtuHJP71ryO3ktxejrYNXbUYSIk
	 ZkS5x5bNiQWNCLlWqhHLKAlPY/OWAKcQMAVNInQPwKS7CkG0CKjkP+1Sq511gASf1yIrW
	 BK0+Beswg03mW7epgY0BVImtzAi5C8hACKipPCrmXl1pABD0MJRrbIPNwh6fARadXWrqn
	 9IQlwj8E9Qk9wEYFptUihC/A9avoq4Gk9lWP9i11c+jQuBEx57N0+SMojhzXHTz9cWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8DYVxPr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0648606A332
	for <linux-doc@vger.kernel.org>; Sat,  5 Dec 2026 22:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0648606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8DYVxPr
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5545be03b2so50981466b.3
        for <linux-doc@vger.kernel.org>; Sat, 05 Dec 2026 14:08:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796508529; cv=none;
        d=google.com; s=arc-20260327;
        b=R4JrqumAwmsgpkyY2+xaE0H7RoaxE5ZCQA64tWSpYJ7EKPVZcMzrqR7rC/i+en73Hc
         nPB7o3ehd18eTldYk/9DLr9qz2KVhSmIQBwIEZOR3u4iuDAWWnRfABwrkpexFXg+RY0H
         B0Uw4XoQSl7C8xAotDv1QRIk7Y/EA7LuPvFJ6i8PhZNb9l5n/D7NNxgy4yYJ/L67RJ6a
         ZfBzuN5dUUFlTKOT6Lwls5NgD/ZTR+XjoST8zyoTlwXNnArKm3u8gp4oDCcI8YOoPtq9
         LIGOfhYTm246MXlMyxy9CkHNn5sgHmhY8KMmMqcfbOV+ivsIRCsfE/m2VB87DC1m19hH
         9EBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=a0s3vy7M6q+gZoko2sCSgqUcf2jv+OLAJVX5USVpWjc=;
        fh=mt92UMBsCc4s6+N2rN7O9AX5iGDSS26sz1yTxM8a1Zs=;
        b=MqpfO9/v218NHIISKyc1nA0o+19sFG9WeTdZdgMAFkIuXs8/a0Z8hwacgcv+biuPYz
         IyiragIk97OwnsmlVvnqvZYTdxjDCs6YR7VC9zJVqIvjq30aCV0zYYRk0DHI4GDNkVo1
         sUdnNxcRhXNWbQuWfDc3XAzEAEd36I5OHpfZvpjItFBc6nVxw8tAm6eTOEcgXtQbaDzB
         2memfIZyASi5rs8Nbn0n4ErAxYAfE8oS/5XdHcNsqHO1zl1fS3QtyrbSaS3Ay/GtMsRa
         4DMCtzA5ZoVGvf0zC+UaMUrXcuIAFqEjhGD9b7Ij8PAuzKgQf4pbG0VPS+HA4GlVEkH7
         FX0A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796508529; x=1797113329; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a0s3vy7M6q+gZoko2sCSgqUcf2jv+OLAJVX5USVpWjc=;
        b=I8DYVxPrmOPBOxMpAL2rumLep/cO/wUAjeNId2zEkj/LuiYrla5dCRqVD8TVpWZXa/
         dzJ7FNzGj5hc7JFtMjMQDPtDjRU2uN5fM2EIaL+zoa8fqL7kw49swmp0gJ2FaybGf7Br
         BhCpA1Q6EiOosoBpCTURJ+f6XFToSkS2Ql+VGCOGIcSS54MBABbjhFVTGnrDBBPyCbjI
         BeM/n+f3s+u9Hoy3U6OJ4m43jj0UPNW1zautSHjaZQvAdXE6xczIANp/0fEY/ZzgyIG4
         EqgggLgQ6MJw0VnigXbWV8Xo1uMuPeDaA9O/MyrjJxEzdISOC/MulTfgekTiN9+fZYJ1
         gR4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796508529; x=1797113329;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a0s3vy7M6q+gZoko2sCSgqUcf2jv+OLAJVX5USVpWjc=;
        b=DHDBZ/VUox1J1/ZcP1ATUilUu41dyYitzNa4br6CkJRm8C9fC1tJCWUyomt2bvwYXt
         5Zq/hekJRnt64tMGh5WUBAWNdFjpy91giudteqSUrJwy5dar9Yk6wI/M2beFDT3hUess
         GGA+z88Y6xUdKvabK6lHRZENT1dPGqTorUKIvrYeeB9UW11hmmgrd2jStioXIFgBzvKT
         uaGVlsT1+hE+d4XY0reCbdCbku1gKZpuwMcwk83OibMkxk90uvQ6MjJMzPwJXJ3tsFtv
         b2PmjsFtgjPGY2ugh25HH9Goy4p0PZPNEp/VPMSgTGK3lDo6+2bsOC5xw/vpnKtwmt/E
         Nclw==
X-Forwarded-Encrypted: i=1; AL+hErEbFV+nsBUaho8oxvZ8HOxI41cPtEmL3NgkhgGRJNXInh0lNw6XdIGAdOMOyptHHuTlXlCE7xbcjQU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHbGB/rgR/G6y1GE8RQZfRkrFQacDfzVqSc5xIh2tn+kACKCDj
	kkSeRrJ5eLdSVBZSLt15Y/XMicZ2R5WVgP2ziN7fPvWSuWD4Q7S/YzieWkqTrC5u6F/vdN8+Rw/
	U3E68UoVjw6TVHezu2rmi0wIwxXCBluE=
X-Gm-Gg: AZFdTZc2y1FNFT0toa+DkHWx3nIWzvfQtUBUpRbvbjoy9hvT3n9bSM7iY0JJLJBzGvT
	uRzG19kNORu5R+I70vcPkEkY4yfpIZICY4lKlvxA97hDi/idtulAaBnPU7BJjP7yx6yOHy6z5L1
	M//q8neLsz5t5Aq/bJy9ixgzTJ+abmIdFKvi1fYqjB4I5izi0yk46AxS9PlRcH8cQ6OxEet11zL
	Rv5aG270LvBUTdQgdftnV6Vbx0UhFNn0SQhuwTO5DvCvWGFFPP+UXVvjCWd+XUyd5Gh1XPhSxE2
	TOkv59bE18yCxiP7Uz7DFuvkGKRKa2VCgW08CYmcxiLULbP3H4cSt2A01KogD/lX6X0TdoGsLKY
	K0teKQzoZJQDUMmStiN+lBODIkkN7r5oJmiiNgc3nNXKw1w/DYZMs6jxQKqgNQ1V6ng4Gsw==
X-Received: by 2002:a05:6402:13cc:b0:6bc:31f7:146a with SMTP id
 4fb4d7f45d1cf-6bcc116162amr3675642a12.26.1796508529156; Sat, 05 Dec 2026
 14:08:49 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-8-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-8-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 23:08:37 +0100
X-Gm-Features: Aa3M54ouEBnKni2hlDx95e96ZUnkM9KYLY79cedlxR46ZW0G-RMpVAcBimORig8
Message-ID: <CAOQ4uxhX6jOwMJ=NEi25QvUG2Rb4LVg2zFO7nKqYLDUoB1SR8A@mail.gmail.com>
Subject: Re: [PATCH v5 07/12] fs: add missing FS_XFLAG_PROJID xflag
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

On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> Add FS_XFLAG_PROJID to the UAPI header and include it in
> FSX_FILEATTR_MASK so file_[gs]etattr() with AT_FILEATTR_MASKS can
> advertise, set and clear the project ID using masks, while keeping it
> out of FS_IOC_FS[GS]ETXATTR and non-AT_FILEATTR_MASKS callers.
>
> Add FSX_FSXATTR_SET_MASK to specify xflags that are settable by
> file_setattr with masks on non-masks filesystems. This macro is then
> used to validate input xflags in fileattr_set_from_masks().
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c           | 32 ++++++++++++++++++++++++++------
>  include/linux/fileattr.h | 12 +++++++++++-
>  include/uapi/linux/fs.h  |  6 ++++--
>  3 files changed, 41 insertions(+), 9 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 8b9785447e72..7bfd7651d1d8 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -138,6 +138,8 @@ static void fileattr_to_file_attr(const struct file_k=
attr *fa,
>         fattr->fa_extsize =3D fa->fsx_extsize;
>         fattr->fa_nextents =3D fa->fsx_nextents;
>         fattr->fa_projid =3D fa->fsx_projid;
> +       if (fa->fsx_projid)
> +               fattr->fa_xflags |=3D FS_XFLAG_PROJID;
>         fattr->fa_cowextsize =3D fa->fsx_cowextsize;
>  }
>
> @@ -208,6 +210,13 @@ static int file_attr_to_fileattr(const struct file_a=
ttr *fattr,
>         else
>                 fa->fsx_extsize =3D 0;
>
> +       if (fa->fsx_xflags & FS_XFLAG_PROJID)
> +               fa->fsx_projid =3D fattr->fa_projid;
> +       else if ((rw_user_mask & FS_XFLAG_PROJID) && fattr->fa_projid)
> +               return -EINVAL;
> +       else
> +               fa->fsx_projid =3D 0;
> +
>         if (fa->fsx_xflags & FS_XFLAG_COWEXTSIZE)
>                 fa->fsx_cowextsize =3D fattr->fa_cowextsize;
>         else if ((rw_user_mask & FS_XFLAG_COWEXTSIZE) && fattr->fa_cowext=
size)
> @@ -290,8 +299,11 @@ static int fileattr_set_to_masks(struct file_kattr *=
fa,
>                 if (fa->fsx_extsize !=3D old_ma->fsx_extsize)
>                         new_rw_mask |=3D new_xflags & FSX_EXTSIZE_MASK;
>
> -               if (fa->fsx_projid !=3D old_ma->fsx_projid)
> -                       return -EOPNOTSUPP;
> +               if (fa->fsx_projid !=3D old_ma->fsx_projid) {
> +                       new_rw_mask |=3D FS_XFLAG_PROJID;
> +                       if (fa->fsx_projid > 0)
> +                               new_xflags |=3D FS_XFLAG_PROJID;

Where did this > 0 come from
All other places including fileattr_fsx_ok() treat this as
if (fa->fsx_projid) or
if (fa->fsx_projid !=3D 0)
if you want the uglier version of fileattr_has_fsx()
which I anyway suggested to convert to use fileattr_fsx_ok().

Other than this nit, nice readable patch, so:

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.


> +               }
>
>                 if ((new_xflags & FS_XFLAG_COWEXTSIZE) &&
>                     fa->fsx_cowextsize !=3D old_ma->fsx_cowextsize)
> @@ -326,14 +338,14 @@ static int fileattr_set_from_masks(struct file_katt=
r *fa,
>         u32 new_xflags =3D fa->fsx_xflags;
>         u32 new_flags =3D 0;
>
> -       if (rw_user_mask & ~(FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK))
> +       if (rw_user_mask & ~FSX_FSXATTR_SET_MASK)
>                 return -EOPNOTSUPP;
>
>         /* Do RMW. */
>         new_xflags |=3D old_ma->fsx_xflags & ~rw_user_mask;
>
>         /* RMW filesystems only expect writable fsxattr xflags. */
> -       new_xflags &=3D FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK;
> +       new_xflags &=3D FSX_FSXATTR_SET_MASK;
>
>         new_flags =3D xflags_to_flags(new_xflags);
>         new_flags |=3D old_ma->flags & ~FS_COMMON_FL;
> @@ -357,7 +369,12 @@ static int fileattr_set_from_masks(struct file_kattr=
 *fa,
>                 }
>         }
>
> -       fa->fsx_projid =3D old_ma->fsx_projid;
> +       if (!(rw_user_mask & FS_XFLAG_PROJID))
> +               fa->fsx_projid =3D old_ma->fsx_projid;
> +       else if (!(fa->fsx_xflags & FS_XFLAG_PROJID))
> +               fa->fsx_projid =3D 0;
> +       /* Strip PROJID now that we've used it, old format doesn't have i=
t. */
> +       new_xflags &=3D ~FS_XFLAG_PROJID;
>
>         if (!(rw_user_mask & FS_XFLAG_COWEXTSIZE))
>                 fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
> @@ -443,7 +460,8 @@ static int fileattr_set_prepare(struct inode *inode,
>          * namespace. Enforce that restriction only if we are trying to c=
hange
>          * the quota ID state. Everything else is allowed in user namespa=
ces.
>          */
> -       if (!fa->has_masks && old_ma->fsx_projid !=3D fa->fsx_projid) {
> +       if ((rw_user_mask & FS_XFLAG_PROJID) &&
> +           old_ma->fsx_projid !=3D fa->fsx_projid) {
>                 /* Caller is not allowed to change the project ID. */
>                 if (current_user_ns() !=3D &init_user_ns)
>                         return -EINVAL;
> @@ -488,6 +506,8 @@ static int fileattr_set_prepare(struct inode *inode,
>                 fa->fsx_xflags &=3D ~FSX_EXTSIZE_MASK;
>         if (fa->fsx_cowextsize =3D=3D 0)
>                 fa->fsx_xflags &=3D ~FS_XFLAG_COWEXTSIZE;
> +       if (fa->fsx_projid =3D=3D 0)
> +               fa->fsx_xflags &=3D ~FS_XFLAG_PROJID;
>
>         return 0;
>  }
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index adb586e21fd5..8dcabbb294fa 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -52,9 +52,19 @@
>         (FSX_COMMON | FSX_RDONLY_MASK | FSX_VALUES_MASK | \
>          FSX_DIRONLY_MASK | FSX_MISC_MASK)
>
> +/*
> + * Writable xflags for filesystems that don't support masks.
> + * The VFS converts masked requests to FS_IOC_FSSETXATTR format, which l=
acks
> + * FS_XFLAG_PROJID and uses only file_kattr.fsx_projid instead.
> + * Include FS_XFLAG_PROJID here so masked callers can use it to select p=
roject
> + * ID changes on unmasked filesystems.
> + */
> +#define FSX_FSXATTR_SET_MASK \
> +       ((FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK) | FS_XFLAG_PROJID)
> +
>  /* All xflags supported by VER1+ file_[gs]etattr() with AT_FILEATTR_MASK=
S */
>  #define FSX_FILEATTR_MASK \
> -       (FSX_FSXATTR_MASK)
> +       (FSX_FSXATTR_MASK | FS_XFLAG_PROJID)
>
>  /*
>   * Merged interface for miscellaneous file attributes.  'flags' originat=
es from
> diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
> index d402db1a2254..337bb00b0e64 100644
> --- a/include/uapi/linux/fs.h
> +++ b/include/uapi/linux/fs.h
> @@ -236,8 +236,8 @@ struct fsxattr {
>   *              suggests a preferred extent size for new allocations. (i=
n/out)
>   * @fa_nextents: Number of data extents in the file, read-only. Filled i=
n by
>   *               file_getattr(2) and ignored by file_setattr(2). (out)
> - * @fa_projid: Project identifier. Used by quota systems quotactl(2) to =
group
> - *             related files. (in/out)
> + * @fa_projid: Project identifier, value of FS_XFLAG_PROJID. Used by quo=
ta
> + *             systems quotactl(2) to group related files. (in/out)
>   * @fa_cowextsize: Copy-on-Write (CoW) extent size hint in bytes, value =
of
>   *                 FS_XFLAG_COWEXTSIZE. This value suggests a preferred =
extent
>   *                 size for CoW operations. (in/out)
> @@ -294,6 +294,8 @@ struct file_attr {
>   */
>  #define FS_XFLAG_CASEFOLD      0x00040000      /* case-insensitive looku=
ps */
>  #define FS_XFLAG_CASENONPRESERVING 0x00080000  /* case not preserved */
> +#define FS_XFLAG_PROJID                0x00100000      /* project ID */
> +
>  #define FS_XFLAG_HASATTR       0x80000000      /* no DIFLAG for this   *=
/
>
>  /* the read-only stuff doesn't really belong here, but any other place i=
s
> --
> 2.56.1.dirty
>
