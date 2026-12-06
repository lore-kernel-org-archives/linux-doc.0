Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796564434;
	b=JuIJluaehor07+bdwK1uiCzqfrQjSttzHWGfmlpiG+hrBORxpuwQ7o26t+l7Zh9yIUuk
	 lx1joAobHsOosGYV3twpfPQ407bG2snuuYDe1KvhmVFiNHzgYLQiWipKuLTN1M3pJYh29
	 FgQyCwvEdx9doUxouuf1iFJsYFRLs/awu7ErfMf7bcG1jOI4z2T+rrUydESR95YOprqLu
	 8QD2vso9D7voctXaFCfJToCjJHgkQFQbWr1KIqXJ/E7IPe3QXiKmsZP0mfi/PoBBd+oQ7
	 8yrC8W5d/rqJOcZxUOfHtdlpVCffJmCzAYhv84SEar25kB8CuptF/OOn+PNQKOtWHIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796564434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jqIiFYN06of2UV6bOc9XHu7fW8HostUmcsHyEcghIYs=;
	b=oO6iDlTuodwyjDkJDsTXahzM3Wqjnjz/WDXO3zO1dITRMc4xqGVVOWnivzRT0x+GoSUk
	 TEboR/ko7CkGmOnLIEbLOZgbUXUUzGt8GE32XewOrkgar3/IR0B3TKTeLZye3oIKte+GF
	 3FuOqnAYeCqvm+K9xANzGkXvr4oL/xm/ycC0W2WepccH/3Z5J9RB/XHIpGZvXTSonRJo0
	 4E864a7oKyDC1usjK4OguM+aw+DD0xNcIo0LHbYPBU1VNIUd6S0cImMJ8Kl5U+oMc+AHk
	 X93Y70Rd5JVNLgCj9VOlFFHdYoVIQxrTmemFGmnrB2SwH3O1+QT0lOb9hlRnBh6uELw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r5UfAbjH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3127606A31F
	for <linux-doc@vger.kernel.org>; Sun,  6 Dec 2026 13:40:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3127606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r5UfAbjH
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so2391526a12.0
        for <linux-doc@vger.kernel.org>; Sun, 06 Dec 2026 05:40:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796564432; cv=none;
        d=google.com; s=arc-20260327;
        b=MxpN1n0UDuhDe4Ye0a9EaP65cb+6heaHRVCZw0gsdNCfCb64yNAaknoAjZKrHeIXDO
         124xGsu8gqjFmLHRI2tow7ngysWA7zat5DYONCbX2cHM19THcZy2JUOYKNorgvGX0bDW
         4I3SqpADwNd4SKGuld+MeDc131j6r0k/l7lWAYuaLjticjjE40MNrk6eUl6IAVbecOD4
         7tqUlTHfTh17s76w1MGU928Qz9/PFWGmIDMZXgbGvYeNb61gz5qQbJeZNDkfUeQXL3jC
         fJm36vTSA9+RAuQhALCJQZHWht4yxLR2iYjlgXOI4ggQNdaLMIzCg54JXi3h5Mvemi4a
         xRYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jqIiFYN06of2UV6bOc9XHu7fW8HostUmcsHyEcghIYs=;
        fh=TdPROdj3zTi+/9012pUolm8Pas12epAgQ5vShVV8lHM=;
        b=lEplAiQfJVNyJ585Kh1KUfwOTlBv5/yvpoejFOlX9IIbCO1O6pWKd0w7iVRkSdf99z
         N0GaXAutj2dejPTZ/JHjMC1j0OP01AoLcqX/ke7+qAnGdDx4FOxeRUzQq8ny+wvP6FRM
         G0dgMTcnfPvUft3ZWAra8vrApe9XsHqpgIR4BZijWOEeoJOJjeGgwnj7fm+NDZpIwVpw
         Vh7BmmojcaxY3P5FEpeUOIdRIsc973TjAF7XI1/co4N3sTbiFQcWuoDzjaiELU/lmx6m
         wmVCgLvH0JWb3cbLVid/mGv8g9OWLZr+qXrJaej4C8ApVvVjHyq5s1Hu5a408fldrenF
         1WtQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796564432; x=1797169232; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jqIiFYN06of2UV6bOc9XHu7fW8HostUmcsHyEcghIYs=;
        b=r5UfAbjHMYGsJK5a6+PpaAraZIkwBZ88kaBw0bnk78DLH5qNjFWKsLyX2l/HVtjrC3
         w9MmZXp2x/g3eZIHKbz2jtZlcCj7On/Ypx9X+V+d+zJK7QXVfVpOtgwib0CCQTm/aVBS
         axEGsNqlyZlNdsxEfjTH4xBwMRl0ehkriy8mJFWCknSurRWFWxSSSACWU87xpMR7LEGw
         dHAgEdPq+KYXVDrkkFX6NQpcK/PVJV03uTAjnmvgSPNpT3ACuRCkQxJ6U8rt13FgzuZu
         JHEq1NIN3jROdkXNxj6UVgMZn8iTsJjSJ342hP621YH9elXiwu8sPBUjCsqfSaB8BiVt
         pOhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796564432; x=1797169232;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jqIiFYN06of2UV6bOc9XHu7fW8HostUmcsHyEcghIYs=;
        b=T/HuutsPRnOVJfQcgtywY7iZXvP/UDauS6Vx50OaQB3Ck6fyZZV4+uTIbhZlGM2ayc
         oax8Rew5TryAQr0vTi9aHnuv8rgZM1IFj9PstfvfbkT64I4ze3BrE6C2a7cC38PBB9ot
         b6tWz1iOsPW2FFvcngoG3iT+kJL/hmtcbvibPXOjfJl5gDzs5nDn80taS2G9V79Xr8Tw
         BCk6MumKmBMvKGzCOp3PHZXYTdc2qS1vZxebuPIW7fowk0Q/ANWKe+RXFxvLTWNGM8iP
         l3ds87y/b7AXQQxuLAsgLGOEmZc3mqgyDn+wTGPfGYCEY9uPlA6M0jzv3p0Z38aottdI
         sDJQ==
X-Forwarded-Encrypted: i=1; AL+hErFVWiFOKCV2nBxG7/i8dD403TX8zG9k2Agf9qoq23cS1C4nJYQci2fvBWRX4k60K6qynSQssQp7ZHU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHihxUQY1aEEd8GyXD0eTShXOLlngFhZaohLiU7mBGiqY0fh4ye
	FzlUusrYCSZiE3sMxt/wZmVj0S0IHwoOtu+Lt1ldXWLt/vDSYtRFGY39eMnj6iloueWQjy75bBV
	bZFcVcbmeG9+6j2KY0IqP9J+ekmXdo+k=
X-Gm-Gg: AZFdTZfhLO4zwcCTKUWZXew9U91+Q6T1KYhfABY9OpAwfEeKzWLSIznaYXX1TUrp88/
	zR7szWYS2XCnLStUN+2ZKZetQyZzm0cyQKPyWOl7rvIATcYbL7WskY2jAuhi/EqxnC/qUQfAp3Q
	JpDeIa6yJg4PucAdjDQUs+2fmYtmFM0Zk4m59hQaulpZqqe+GGWcTdGxMgd9a8Uy0CMQiHnTQ6m
	v7yk5Jts81HNExsDaWxfie+wnEtOnduG3KcQTcqNb2dMcn/pYVNHCGgaQnutH9F+AfZWwXkZeFp
	rAn5g0Y4nNOP9ytN6EWZ+pxRNlzg24x2SCmiAIsPzJCQe604LYxrAIvvgDyT2+1EJUj5KP04byE
	3skhHxPo+fjEpUctceFdo+7ak0FAqzPXcF/qr06ZnVU+VvIoBhMGhsXWqGp/nJq0+QSeu4A==
X-Received: by 2002:a05:6402:1f8f:b0:6b5:7fe8:5275 with SMTP id
 4fb4d7f45d1cf-6bcc1d221d4mr4606244a12.38.1796564431653; Sun, 06 Dec 2026
 05:40:31 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-7-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-7-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 14:40:20 +0100
X-Gm-Features: Aa3M54ogDOtkmMr4lnfbcFNx_i-9ntLRQXyuw17fR8o56BNrH6LO6peENQbHy-Y
Message-ID: <CAOQ4uxg00KrZjvDTOiA16treyPU2cqGVERD10+fOj8TJzcgFQA@mail.gmail.com>
Subject: Re: [PATCH v5 06/12] fs: add UAPI implementation of xflags masks to
 fileattr API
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
> Add fa_xflags_rw_mask and fa_xflags_ro_mask to struct file_attr, both
> __u64 to match fa_xflags' size, and bump FILE_ATTR_SIZE_LATEST to
> FILE_ATTR_SIZE_VER1.
>
> Add FSX_FILEATTR_MASK macro to define VER1+ xflags, even though we have
> none yet, since it makes the code clearer.
>
> Add AT_FILEATTR_MASKS at_flags option that userspace needs to pass
> (with usize >=3D FILE_ATTR_SIZE_VER1) in order to be able to use masks,
> otherwise normal FS_IOC_FSSETXATTR semantics are used.
>
> Without AT_FILEATTR_MASKS:
> - on GET: set fa_xflags_rw_mask and fa_xflags_ro_mask to 0 and strip new
>   xflags added in or after VER1, so older programs doing RMW don't pass
>   them back on SET;
> - on SET: reject the operation with -EINVAL if fa_xflags_rw_mask or
>   fa_xflags_ro_mask is non-zero; if they're zero, convert the input as
>   necessary for masks filesystems or do normal RMW for non-masks
>   filesystems.
>
> With AT_FILEATTR_MASKS:
> - on GET: if the filesystem supports masks, they will be filled,
>   otherwise they will be zero, either way return the full struct;
> - on SET: convert the input as necessary for non-masks filesystems or
>   pass the input directly to the filesystem if it supports masks; if the
>   rw_mask is 0, reject it with -EINVAL; also reject with -EINVAL if a
>   value xflag is in fa_xflags_rw_mask and it's cleared in fa_xflags, but
>   the value field is non-zero.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c             | 104 ++++++++++++++++++++++++++++++-------
>  include/linux/fileattr.h   |   9 +++-
>  include/uapi/linux/fcntl.h |   6 +++
>  include/uapi/linux/fs.h    |  31 ++++++++++-
>  4 files changed, 127 insertions(+), 23 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 2cc06b5117f8..8b9785447e72 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -116,10 +116,10 @@ int vfs_fileattr_get(struct dentry *dentry, struct =
file_kattr *fa)
>                 return error;
>
>         if (fa->has_masks) {
> -               fa->fsx_xflags_rw_mask &=3D FSX_FSXATTR_MASK;
> -               fa->fsx_xflags_ro_mask &=3D FSX_FSXATTR_MASK;
> +               fa->fsx_xflags_rw_mask &=3D FSX_FILEATTR_MASK;
> +               fa->fsx_xflags_ro_mask &=3D FSX_FILEATTR_MASK;
>         }
> -       fa->fsx_xflags &=3D FSX_FSXATTR_MASK;
> +       fa->fsx_xflags &=3D FSX_FILEATTR_MASK;
>
>         return 0;
>  }
> @@ -128,10 +128,13 @@ EXPORT_SYMBOL(vfs_fileattr_get);
>  static void fileattr_to_file_attr(const struct file_kattr *fa,
>                                   struct file_attr *fattr)
>  {
> -       __u32 mask =3D FSX_FSXATTR_MASK;
> -
>         memset(fattr, 0, sizeof(struct file_attr));
> -       fattr->fa_xflags =3D fa->fsx_xflags & mask;
> +       /* Pass the masks to userspace if underlying fs uses them. */
> +       if (fa->has_masks) {
> +               fattr->fa_xflags_rw_mask =3D fa->fsx_xflags_rw_mask;
> +               fattr->fa_xflags_ro_mask =3D fa->fsx_xflags_ro_mask;
> +       }
> +       fattr->fa_xflags =3D fa->fsx_xflags;
>         fattr->fa_extsize =3D fa->fsx_extsize;
>         fattr->fa_nextents =3D fa->fsx_nextents;
>         fattr->fa_projid =3D fa->fsx_projid;
> @@ -167,15 +170,50 @@ EXPORT_SYMBOL(copy_fsxattr_to_user);
>  static int file_attr_to_fileattr(const struct file_attr *fattr,
>                                  struct file_kattr *fa)
>  {
> -       __u64 mask =3D FSX_FSXATTR_MASK;
> +       bool use_masks =3D fa->use_masks && fa->has_masks;
> +       u64 mask =3D use_masks ? FSX_FILEATTR_MASK : FSX_FSXATTR_MASK;
> +       u64 rw_user_mask =3D fattr->fa_xflags_rw_mask;
>
>         if (fattr->fa_xflags & ~mask)
>                 return -EINVAL;
>
> -       fileattr_fill_xflags(fa, fattr->fa_xflags & ~FSX_RDONLY_MASK);
> -       fa->fsx_extsize =3D fattr->fa_extsize;
> -       fa->fsx_projid =3D fattr->fa_projid;
> -       fa->fsx_cowextsize =3D fattr->fa_cowextsize;
> +       if (!use_masks) {
> +               fileattr_fill_xflags(fa, fattr->fa_xflags & ~FSX_RDONLY_M=
ASK);
> +               fa->fsx_extsize =3D fattr->fa_extsize;
> +               fa->fsx_projid =3D fattr->fa_projid;
> +               fa->fsx_cowextsize =3D fattr->fa_cowextsize;
> +               return 0;
> +       }
> +
> +       if (rw_user_mask & ~FSX_FILEATTR_MASK)
> +               return -EINVAL;
> +
> +       /*
> +        * Pass xflags clamped to the rw_mask, so the rest of the code ca=
n
> +        * assume that if a flag is not in fsx_xflags, it isn't being cha=
nged.
> +        */
> +       fileattr_fill_xflags(fa, fattr->fa_xflags & rw_user_mask);
> +       fa->fsx_xflags_rw_mask =3D rw_user_mask;
> +
> +       /*
> +        * For value attributes, clearing the xflag bit in fa_xflags whil=
e
> +        * selecting it in rw_mask requires the field value to be 0, to p=
revent
> +        * accidental resets.
> +        */
> +       if (fa->fsx_xflags & FSX_EXTSIZE_MASK)
> +               fa->fsx_extsize =3D fattr->fa_extsize;
> +       else if ((rw_user_mask & FSX_EXTSIZE_MASK) &&
> +                fattr->fa_extsize)

nit: this line break seems unneeded and break the flow
FS_XFLAG_COWEXTSIZE doesn't do it

> +               return -EINVAL;
> +       else
> +               fa->fsx_extsize =3D 0;
> +
> +       if (fa->fsx_xflags & FS_XFLAG_COWEXTSIZE)
> +               fa->fsx_cowextsize =3D fattr->fa_cowextsize;
> +       else if ((rw_user_mask & FS_XFLAG_COWEXTSIZE) && fattr->fa_cowext=
size)
> +               return -EINVAL;
> +       else
> +               fa->fsx_cowextsize =3D 0;
>
>         return 0;
>  }
> @@ -377,7 +415,7 @@ static int fileattr_set_prepare(struct inode *inode,
>                               struct file_kattr *fa)
>  {
>         u32 rw_user_mask =3D fa->has_masks ?
> -                          fa->fsx_xflags_rw_mask : FSX_FSXATTR_MASK;
> +                          fa->fsx_xflags_rw_mask : FSX_FILEATTR_MASK;
>         u32 changed =3D 0;
>         int err;
>
> @@ -593,7 +631,8 @@ SYSCALL_DEFINE5(file_getattr, int, dfd, const char __=
user *, filename,
>         BUILD_BUG_ON(sizeof(struct file_attr) < FILE_ATTR_SIZE_VER0);
>         BUILD_BUG_ON(sizeof(struct file_attr) !=3D FILE_ATTR_SIZE_LATEST)=
;
>
> -       if ((at_flags & ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH)) !=3D 0)
> +       if ((at_flags &
> +            ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH | AT_FILEATTR_MASKS)) =
!=3D 0)
>                 return -EINVAL;
>
>         if (!(at_flags & AT_SYMLINK_NOFOLLOW))
> @@ -602,7 +641,10 @@ SYSCALL_DEFINE5(file_getattr, int, dfd, const char _=
_user *, filename,
>         if (usize > PAGE_SIZE)
>                 return -E2BIG;
>
> -       if (usize < FILE_ATTR_SIZE_VER0)
> +       if (usize !=3D FILE_ATTR_SIZE_VER0 && usize < FILE_ATTR_SIZE_VER1=
)
> +               return -EINVAL;
> +
> +       if ((at_flags & AT_FILEATTR_MASKS) && usize < FILE_ATTR_SIZE_VER1=
)
>                 return -EINVAL;
>
>         CLASS(filename_maybe_null, name)(filename, at_flags);
> @@ -627,6 +669,17 @@ SYSCALL_DEFINE5(file_getattr, int, dfd, const char _=
_user *, filename,
>                 return error;
>
>         fileattr_to_file_attr(&fa, &fattr);
> +       /*
> +        * Caller doesn't know about masks, so it also doesn't know about
> +        * xflags added in or after VER1.
> +        * Zero out the masks and strip VER1+ xflags.
> +        */
> +       if (!(at_flags & AT_FILEATTR_MASKS)) {
> +               fattr.fa_xflags &=3D FSX_FSXATTR_MASK;
> +               fattr.fa_xflags_rw_mask =3D 0;
> +               fattr.fa_xflags_ro_mask =3D 0;
> +       }
> +
>         error =3D copy_struct_to_user(ufattr, usize, &fattr,
>                                     sizeof(struct file_attr), NULL);
>
> @@ -646,7 +699,8 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char __=
user *, filename,
>         BUILD_BUG_ON(sizeof(struct file_attr) < FILE_ATTR_SIZE_VER0);
>         BUILD_BUG_ON(sizeof(struct file_attr) !=3D FILE_ATTR_SIZE_LATEST)=
;
>
> -       if ((at_flags & ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH)) !=3D 0)
> +       if ((at_flags &
> +            ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH | AT_FILEATTR_MASKS)) =
!=3D 0)
>                 return -EINVAL;
>
>         if (!(at_flags & AT_SYMLINK_NOFOLLOW))
> @@ -655,7 +709,10 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char _=
_user *, filename,
>         if (usize > PAGE_SIZE)
>                 return -E2BIG;
>
> -       if (usize < FILE_ATTR_SIZE_VER0)
> +       if (usize !=3D FILE_ATTR_SIZE_VER0 && usize < FILE_ATTR_SIZE_VER1=
)
> +               return -EINVAL;
> +
> +       if ((at_flags & AT_FILEATTR_MASKS) && usize < FILE_ATTR_SIZE_VER1=
)
>                 return -EINVAL;
>
>         error =3D copy_struct_from_user(&fattr, sizeof(struct file_attr),=
 ufattr,
> @@ -663,9 +720,9 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char __=
user *, filename,
>         if (error)
>                 return error;
>
> -       error =3D file_attr_to_fileattr(&fattr, &fa);
> -       if (error)
> -               return error;
> +       if (!(at_flags & AT_FILEATTR_MASKS) &&
> +           (fattr.fa_xflags_rw_mask || fattr.fa_xflags_ro_mask))
> +               return -EINVAL;
>
>         CLASS(filename_maybe_null, name)(filename, at_flags);
>         if (!name && dfd >=3D 0) {
> @@ -682,6 +739,15 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char _=
_user *, filename,
>                         return error;
>         }
>
> +       if (at_flags & AT_FILEATTR_MASKS) {
> +               fa.has_masks =3D true;
> +               fa.use_masks =3D true;
> +       }
> +
> +       error =3D file_attr_to_fileattr(&fattr, &fa);
> +       if (error)
> +               return error;
> +

What is the reason to move this call after the path lookup?
It changes the user visible error for invalid input, e.g. invalid
fa_xflags on a non-existing path now returns ENOENT instead of EINVAL.

I see no reason to do it and it is inconsistent with the get syscall.

With those monir comments fixed you may add

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.
