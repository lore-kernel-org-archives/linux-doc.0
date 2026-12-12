Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797089692;
	b=cCcB8zSii7BIBoK0DXBdiKnVr6h4itdk+qAS5RzBOxTujb8ukXZvwwJ0JZMvsnZ1tM6p
	 RcttknDzJnzYMb/bOtZ1RiPsG3og2lipkb+02nJ59QKwDd6lz+VW2/B3de8YOb1lo0zOC
	 T7E+DdN1rExCV6IRR3y3qDgL18quYSQY9cygaPLzIob4Hh70ZvHI1elE7oXc3CKzTI2bJ
	 Wja8oAi3aw/eKdL/okKv91s9Bi3QMJFGJHo+M9d8FlSYChiOM8vkib4LP/dCukWPD1Eq/
	 q3J934o3A80S7HSZc2JkPormnwAks53BtZePRg7HFy4Cv1QsGQoqn1Q0HFA/h0WeO/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9824nTEWXNpN63cpo8iwzU5DK+Mmr5QS6XUWf9W7cBo=;
	b=hqrQsFxeRkRMRAO4c9mmnuqwZyev5uO6ZWWaEHIFmwt68LeHeaU8cCeH2cTwtpQMc1kw
	 /22ogEK85tl+G1aKFQOHxdRLNSgmGVj2a4yCcibK3BZ/IDEGVRufCfrj5JleXeFN7XLBh
	 Kd6y8mPZz3avqNM5d0i+4mxOOSnTcQLv5w/TfRuytoLHdX5bQq3vkZHxvbuHgJcW7i789
	 6yWQlZmShJ8K43JBohxEWb3lko8au0MVApCflhNaN1f1Qs6PyuLxo56nTv4jBG00UBUxP
	 VzmLxeTmn/A0Y5UMJ9WKAv4AJ3y1tjVGQTzLjpBHLIEHi0dxpnMcoug+ILBgNtM1MXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UzhY3OL9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2ADF606A32E
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 15:34:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2ADF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UzhY3OL9
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso2408911a12.1
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 07:34:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797089690; cv=none;
        d=google.com; s=arc-20260327;
        b=Vm9IK9AiFhAxty9i/kLpyY95/ZWRqbg0FSAC9FutjY8A0LC8d845fSP/7KeGzxtz/R
         w9vM42R0ef4PmmJgennUXU+NRsnHl03uw5X8lXfBDDhxQeQfubkgTUurhr53feEHOeEZ
         4+rKqyUFaKvL3g3dYlRT32oQ5GRLfdrg+80Jo14vciiPELytjcNTusINJ8tHjSZt1fg+
         xPbdiaUhGiAhqIGLkUc72F/AamSVZSDPo9hP+5BehgmUvOvOXRuG0q48gI8ni5DU+wge
         B6id9r4QFmC44rE+7NbjLrzB5l5U0wX4F78swRCXmk/kQA9qVdokVny2Jvok6zgN36mZ
         pq/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9824nTEWXNpN63cpo8iwzU5DK+Mmr5QS6XUWf9W7cBo=;
        fh=1t7PxBX4beQ73Qze9bYLalaHSQH40LeaP6eZiNkYICY=;
        b=doEgDITpQqIssrZD1ougL8FVCatc7T0BSaDXY3hielKtmWBDCzJ91UslRrpSHlhBOa
         BWz/ocq8H5c4BvsAWK9KIsvr7sBakCEuvLE3Typ1ruBq2o9MJ/DvwJG3VQE/AvT0TeOd
         y5SvUvHfHGQ951zPJNH9w8pzbX9l8N/H5e2NdTLHSsRaCRRp42u+9o1Qqs2Dr5I6ml9H
         jVoQWgTRn/3OjEXaAoIvb+L2lflPQGYGRxjxEjAvJDkOQXfMDQafgR6z5awSpmyoRh0k
         rOZEu8MrJRiaZIBysLQpy4ekNMu34H9Q1DsCeANiHTsUFapsnizL+HXNb6wLqIgP1Wvi
         BEkw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797089690; x=1797694490; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9824nTEWXNpN63cpo8iwzU5DK+Mmr5QS6XUWf9W7cBo=;
        b=UzhY3OL9EDhjz/xaZitwTSRDkiWKUp7HFHrMMbtb4uCRgp5hrCHiEqrljUAswgQDon
         SxitdH9FCZ8BE2MzM04ANmilZdP+YJFGi+qXwwqFGtI8TcM1nQ83ING3I6sfjDK4lq3l
         T7GBKZvoBKKNFkTVoidKbQNVzpDrm1fX1DZ2CNV/zRdKQeDaGR+Gt+8ZRMvrOvzwUuKI
         3I45tHlNf/qoYC0JMDqGnAAgsLarcfNjB3+Opm1E+9NaJJAggrrYgt8uuIPrEBeKM5EI
         +rxL7efmn9r5teCijS43bIoBakHWNAveB7sTXda/yi7BvW2J+eJ8tMfHzY4BcXguQWy4
         n0Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089690; x=1797694490;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9824nTEWXNpN63cpo8iwzU5DK+Mmr5QS6XUWf9W7cBo=;
        b=TTMnyEjdNAn6w3cR7RaZu0kJLj3ICq+LrtKK99X9mM8fweAzX1o/iPHZDcuxz/6y6b
         peZtlQixIY6FqBb1eSmB9N+7Admhf5GsTxz3zNpFtxGRDE/UmghrkPMWwS3aSRM72gJf
         s7Dwb9cxCgZJpqs2IkzgpqCjsl3a6B1mBQvMGXH8p0vc/CBZIstd3OnLyPVmhF7U4WKK
         VA32LUC6LXJuGnMylnhIVM9GttAWng18cUZL9ZQtRn/GJAcoIxc6BtoRxpXDQ2UWfvqY
         e85lJnrjRxDYXO2ptS9aX6GHHqAzbCa/d4CCQBrEteXIO/k9QZ1w/lBOrVISGU2dVueb
         +Skw==
X-Forwarded-Encrypted: i=1; AL+hErHt2rEGcOwDmvIt5sNG0T2YZ2vIn/ELIMHfOG0j/YSdluOmPUVfIFRGSD5O+gmMjmYjWKcpKHUkiqo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkAR2ueanXA3pJXiFqvbkHWIvCvXx9O+Kp4H9I/IRX2vgVXo9y
	jMoWH9MXGDLVN2Yb+t/HnnRDkHb0Yu+OfllChpb1gasUN6x4OXxDGwvNIUdMMd/nQnWl9/KIkhE
	9NnmQjb9SeBEx5GOMORLt0b56s90LuZU=
X-Gm-Gg: AZFdTZeW2JgVx8cY9bg9lhn8QBIruBcgotnw1puM01VDb/+g8zWffwTozmjCmpJjPqU
	/ZmJPSNFkPy8va9OOBpO/PBh58aNgl9GMrlUTvzpT2fvggM6XBex2JgG5Itlsr/qx8VhUeObrcK
	rhbeIiPaw9ExAlp0r29ur4MjRekoNC2ERTr4zSr8rAKNw4TLdw6yA9luB7cm5nOkk2upn5Uotc2
	pTUrVmVggQcJywUImXVtrSeg3vMwG81fyi1BNbWokU5EhzEryDZAl30CSUsPyBL4eupdEqHwW1h
	lnpRkAXyOZLSXZ4/TbLSVINTe6JPM4ggBAmG9uOvGfHpndR0wy+0Xbp3bHlfrrXoc7vS9wzfYCJ
	cFyuWZEifcGN2/7ZlxMH94cJUxUPokqrYwdgqOMSxIJk0nn9HeYBP679sh2hIEjQAwcIqRg==
X-Received: by 2002:a05:6402:241f:b0:6c3:4ef2:dade with SMTP id
 4fb4d7f45d1cf-6c3c5ddb3b8mr593960a12.13.1797089689922; Sat, 12 Dec 2026
 07:34:49 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209143951.211723-1-koray.fra@gmail.com> <20261209143951.211723-8-koray.fra@gmail.com>
In-Reply-To: <20261209143951.211723-8-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 12 Dec 2026 16:34:38 +0100
X-Gm-Features: Aa3M54qh7cbNCTyMaSLMzFMS4_UYJ5zu-IQk6qVrKF3kcysN_ocXreSItkJjaZY
Message-ID: <CAOQ4uxjhwWHYxX1Pi=ziJrY1OPVKkhPca_5AwOTTfV=65UaE3Q@mail.gmail.com>
Subject: Re: [PATCH v8 07/12] fs: add missing FS_XFLAG_PROJID xflag
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Paulo Alcantara <pc@manguebit.org>, Jonathan Corbet <corbet@lwn.net>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 3:40=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> Add FS_XFLAG_PROJID to the UAPI header and include it in
> FSX_FILEATTR_MASK and FSX_FSXATTR_SET_MASK so file_[gs]etattr() with
> AT_FILEATTR_MASKS can advertise, set and clear the project ID using
> masks, while keeping it out of FS_IOC_FS[GS]ETXATTR and
> non-AT_FILEATTR_MASKS callers.
>
> In fileattr_set_to_masks(), change FSX_FSXATTR_SET_MASK to
> FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK since FSX_FSXATTR_SET_MASK now
> includes FS_XFLAG_PROJID and unmasked requests don't have it.
>

This part is absolutely non defendable and non maintainable as is.

This makes FSX_FSXATTR_SET_MASK mean two things: the writable xflags
of the FS_IOC_FSSETXATTR format, which does not have PROJID, and the
writable xflags that a masked caller may select, which does.
The FS_IOC_FSSETXATTR conversion then cannot use the macro whose name
says exactly what it needs, and has to open code it.

Please keep one writable mask per API, the same way as
FSX_FSXATTR_MASK and FSX_FILEATTR_MASK:

/* Writable xflags in FS_IOC_FSSETXATTR format */
#define FSX_FSXATTR_SET_MASK \
        (FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK)

/* Writable xflags of file_setattr() with AT_FILEATTR_MASKS */
#define FSX_FILEATTR_SET_MASK \
        (FSX_FILEATTR_MASK & ~FSX_RDONLY_MASK)

and use FSX_FILEATTR_SET_MASK in fileattr_set_from_masks() to check
the caller's mask.  Then fileattr_set_to_masks() can keep using
FSX_FSXATTR_SET_MASK, and the long comment is not needed.

This is the same split that I did for the flags in my fileattr-fixes branch=
 [1],
which I am planning to post regardless of your series:
FS_FSXATTR_SET_FL there is the flags counterpart of
FSX_FSXATTR_SET_MASK, so please name them consistently.

My branch takes your COMPR/ENCRYPT patch (reworked, with you as co-develope=
r).
Note that it allocates 0x00100000 to FS_XFLAG_COMPR so FS_XFLAG_PROJID
needs to be re-allocated.  The branch should also simplify the rest of
your series,
in particular the COMMON/RDONLY rules and the ntfs workaround for ENCRYPT,
which are no longer needed.

Please rebase v9 on that branch and let's make a few rounds of review
on github until I feel that the series is ready to continue bombing everyon=
e.

Thanks,
Amir.

[1] https://github.com/amir73il/linux/commits/fileattr-fixes

> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
> v7 changes:
> - fix regression from v5 that would make masks filesystems clear PROJID
>   on converted RMW operations.
> - (drop RVB because of this change)
>
> v6 changes:
> - move FSX_FSXATTR_SET_MASK initial definition to the VFS masks patch;
> - change `fa->fsx_projid > 0` to `fa->fsx_projid`.
>
>  fs/file_attr.c           | 30 +++++++++++++++++++++++++-----
>  include/linux/fileattr.h | 12 +++++++++---
>  include/uapi/linux/fs.h  |  6 ++++--
>  3 files changed, 38 insertions(+), 10 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 4bbba686ca3d..da149f79e760 100644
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
> @@ -207,6 +209,13 @@ static int file_attr_to_fileattr(const struct file_a=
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
> @@ -283,7 +292,7 @@ static int fileattr_set_to_masks(struct file_kattr *f=
a,
>                 changed =3D flags_to_xflags(changed);
>         } else { /* if (fa->fsx_valid) */
>                 changed =3D fa->fsx_xflags ^ old_ma->fsx_xflags;
> -               changed &=3D FSX_FSXATTR_SET_MASK;
> +               changed &=3D FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK;
>         }
>
>         new_xflags =3D fa->fsx_xflags;
> @@ -294,8 +303,11 @@ static int fileattr_set_to_masks(struct file_kattr *=
fa,
>                 if (fa->fsx_extsize !=3D old_ma->fsx_extsize)
>                         new_rw_mask |=3D new_xflags & FSX_EXTSIZE_MASK;
>
> -               if (fa->fsx_projid !=3D old_ma->fsx_projid)
> -                       return -EOPNOTSUPP;
> +               if (fa->fsx_projid !=3D old_ma->fsx_projid) {
> +                       new_rw_mask |=3D FS_XFLAG_PROJID;
> +                       if (fa->fsx_projid)
> +                               new_xflags |=3D FS_XFLAG_PROJID;
> +               }
>
>                 if ((new_xflags & FS_XFLAG_COWEXTSIZE) &&
>                     fa->fsx_cowextsize !=3D old_ma->fsx_cowextsize)
> @@ -361,7 +373,12 @@ static int fileattr_set_from_masks(struct file_kattr=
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
> @@ -445,7 +462,8 @@ static int fileattr_set_prepare(struct inode *inode,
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
> @@ -490,6 +508,8 @@ static int fileattr_set_prepare(struct inode *inode,
>                 fa->fsx_xflags &=3D ~FSX_EXTSIZE_MASK;
>         if (fa->fsx_cowextsize =3D=3D 0)
>                 fa->fsx_xflags &=3D ~FS_XFLAG_COWEXTSIZE;
> +       if (fa->fsx_projid =3D=3D 0)
> +               fa->fsx_xflags &=3D ~FS_XFLAG_PROJID;
>
>         return 0;
>  }
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 164d8273d5a5..8dcabbb294fa 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -52,13 +52,19 @@
>         (FSX_COMMON | FSX_RDONLY_MASK | FSX_VALUES_MASK | \
>          FSX_DIRONLY_MASK | FSX_MISC_MASK)
>
> -/* Writable xflags for filesystems that don't support masks. */
> +/*
> + * Writable xflags for filesystems that don't support masks.
> + * The VFS converts masked requests to FS_IOC_FSSETXATTR format, which l=
acks
> + * FS_XFLAG_PROJID and uses only file_kattr.fsx_projid instead.
> + * Include FS_XFLAG_PROJID here so masked callers can use it to select p=
roject
> + * ID changes on unmasked filesystems.
> + */
>  #define FSX_FSXATTR_SET_MASK \
> -       (FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK)
> +       ((FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK) | FS_XFLAG_PROJID)
>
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
