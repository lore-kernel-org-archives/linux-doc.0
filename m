Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796564869;
	b=uIaWpbM5NEYgyihLIyimlqbjSfUZprITDrGCMDq324t55JrBfkbNsddZhyN4nkoG+it8
	 rb6hID6hvUkfaEs74HqapKds4FFlbTQCk+1NyvDEaT1t1LgUrNGwQa8CX1N+defNWU8RG
	 mAO4rZZ2bL9xrO7oPRpGZxApHZb4FEUhrPqbcfQKu94EPusEKelFrI+8Q1oqEWrn7zrxH
	 HsPdWdpSTEvdv7eZqpp/CqoPcC8tz9nCC0lQRMl+Axude1wfS2tfCRvrPkeAlENv+4XJa
	 aOBm7NVUCS85SOwSR4p1Ksg3D6zfjYbTZhvSYArQjzHFJX+/9Bb1CCKz8QEMFSBWgWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796564869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=24/KA4bdXVHfKCXyEjcOC1PnVfGGfXLKfVQ/UDox9o8=;
	b=FH7kMTwcbleZkBE+Nay4EO0QLsAsmf7Elp5S6MQxNS3mjDxzfXoeqoKfy+W2eJ10Yc3m
	 WRfrbVp2MSh6FbfJ7saZebo/kAHZi541TvMgaCIiBbBQM1/4thJCWyzDrifuumgwYxHDQ
	 zCRbARk07bpQOdYZtGWqdrrx0T864EKsEagOBgaw1hd4n8GVx4M2XuVzg1YfoaXQjnl7j
	 NGo0K/j1kohCX2u6+YceGZltsl0zSw/mCFXjiS0hn8ZVlN6pJ+UX0bnFxalCc/25Rr0sR
	 0+xCx/IHycRbYKi2k60PyYqyUOi4aW0fuCS608OJSdfB67wA4E9LiA6eCRmy/xC+NVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PpYNrklW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB4C606A326
	for <linux-doc@vger.kernel.org>; Sun,  6 Dec 2026 13:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EB4C606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PpYNrklW
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso5625675a12.0
        for <linux-doc@vger.kernel.org>; Sun, 06 Dec 2026 05:47:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796564867; cv=none;
        d=google.com; s=arc-20260327;
        b=G8oAeAWqIlBgs42LH6eeWVTDCu/ViFydYxL4O4knFq0W7Gw3BT+GQ1z1V36vTcrWNd
         bD2G2w0he4RTcb/fgxYLdL6QgAyJ9DSEVG04/XWgj9rgU5Q4dLeX+UFSBFOfVim0WkAa
         37f82rK6lAytLe6SfBUBH2TXOWuSh+pgs6RGZOrgBjy8SvsH71akIB8zoBc8lMkpHRm9
         Ugk7TvzZaQw/jX5YI09U4MdGuiVqtZJgalwy/kYtcmBgkjqa+UBhWjKU6azdbnJInh4+
         B1Bl+ufTADv6HG8DYU/a+z9ee5bDwEhWciHgGMoQjS0PLz134uKxPepHMEIvbolYQ+7M
         uQ0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=24/KA4bdXVHfKCXyEjcOC1PnVfGGfXLKfVQ/UDox9o8=;
        fh=9gw9rJpf8aQ+ZcBZ6vXU7rKCgKurB8khON/OHT9G+s4=;
        b=ldtaeGIM2Db4f1+IJjNgIvpID0admqpQE0g79qwC2HOvBh8sYnXlkVl+N4wfSmhe3o
         Ubgh1NgjpvSiETpgSRMkeQU7eNC0+ldFd7OabU8U/AikAe3My2e02e1XzbElZ5PydvG5
         QILZFWhhqC1cABdgGTWxtgGZB0ZCK0mZXwkmR3ctzjlwjRQ0bAqRyVotTXZBK4FX/LwZ
         U6fS4+W4m9y5kdbl5ri5Nlx7mc8ZYIVHM8Ynlk08+RoEtuksoDfAzwTB/48YKrvgBDIB
         7oRrBuW/ETX5PFYAmADwaHsgi3VPCLh/eYKog9bpGpf1/eaTOAfm0AKzFUpfDCokbeaX
         Kzww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796564867; x=1797169667; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=24/KA4bdXVHfKCXyEjcOC1PnVfGGfXLKfVQ/UDox9o8=;
        b=PpYNrklWQypj36084/clcjh/XmqR75Lz7F8gAsoawQQWrN1hs56r09ebd5q82U7G/+
         vN8mGCrdnEu4r/36e8o3YkJkQHTd5cpNkQw4Tvz8TF7Cbp6KDO+uswCwlHtD5qaomHPD
         Dz+9ajbl1t7yujMTdOskxFZtNsPVR8I/qlefMrU8EvYc5MsAy9UC2CuR0aw8yXxUqgA3
         77kCuaNB6wiWZ/Fxx3cYflppC08B3hiM+FV1jbaSYNJa9V1G9clfuuubIRwFE++XJY72
         4RBmMYE5r39JMReniGD6up8naiqRewvGivV51S5uRaoWaG6+l3wKeLEW9fl9MNPtwSQy
         tBcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796564867; x=1797169667;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=24/KA4bdXVHfKCXyEjcOC1PnVfGGfXLKfVQ/UDox9o8=;
        b=unff9JtviVO7Mh7WF7Y+KlGWaf3dq86CUAz4Cfl/eM+hGDZbHWbksFQmDex/qegO5x
         L1IKLEew25LgG0J8Wy9jIT24td9BUNEarOFn0T97PRNZUkW7lkQ14oJ55EHNvk4md+lJ
         7qQzY3h2na9kGriOn5HCduz2IBtvPdUtOgCB99l9hmgMKyUhOIUVw/o8eC8wV7PybhKu
         husFVq12i1wYSVuSykWVAO5okjvxGgd+8ubXvHNTOePXEOw20x/JZS0klvm+i71kDg3R
         NhpgvXgDaetKmcdighqNrtxQLqAPYbdbcjVYP3SYRC0Qv4JmZiKW+IDhS+RoBdowBYhb
         UmIA==
X-Forwarded-Encrypted: i=1; AL+hErGevunu8PDN9RDkxdgCxZTvQom1i8afo4a8g5MYkezUryX0SW1NsWDkR06E3j9jup5er5TCuUSYZjg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHr+SehurvBsPZnFlM6aAVGKmiqpsqBvmbs2cLawt7au8f1RSUM
	YMbRrNmzMRxDOwAFkLPSE+AGf3QsYUTqPZxw7+3MjKV7qNQELAEVkjrqFum8Cmno+coMhISBeC/
	tXbUsa1ToYDtDA/N0bU74ffcRXh1345E=
X-Gm-Gg: AZFdTZc7hn8xTpq4UI3fvBRKnfpHuSY4bQixJ968uHKoF0wXm67OJPlfn56JcmuamBM
	SlOtfOV0rCHL0h5RY+aJc8/Sk5ZBM5G1M5+i8j87n0E3YxHSXS0/Rp6p5+Ox225BLnnAfWKUNOc
	ZIHS3fVrRsBV67FLCMchWad+KVqsbYE/A4sH8hQOzt5AT/1eLdYlL1W5aZk2J/t9Mza7jKSvio1
	H19XTlEF+KPXsQ/qOWsdgQyYB0VeGKtHR84hWgOBPAxSlMyHwRqHqFWdhcWKo0dEibigxQLClZh
	+hmQfe6i7su50p74nJgegbcfo9+Ej86nw+XAIPkqClkr7MtccvU7e2eyT7Fbtk+VGIP5TxdgL6O
	7prrd0lXauxsWgRiuGh9lgV37GN6h+2/1qrztjCDvOC86aHV9TRDOcCp2V3OV/JmC3U7dHA==
X-Received: by 2002:a05:6402:1941:b0:6bb:1f5f:fe2b with SMTP id
 4fb4d7f45d1cf-6bc997f11e0mr6431346a12.2.1796564866562; Sun, 06 Dec 2026
 05:47:46 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-6-koray.fra@gmail.com>
 <CAOQ4uxhU_7_pRX91biiXQerdctQ9SPRgKdf4cr7_tXfDPYtKoA@mail.gmail.com>
In-Reply-To: <CAOQ4uxhU_7_pRX91biiXQerdctQ9SPRgKdf4cr7_tXfDPYtKoA@mail.gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 14:47:35 +0100
X-Gm-Features: Aa3M54qIyOXuN_ihrXq2npz8uL2KQIXn2tgZntPm1pYW_VbjxR7bwsBjl1cdAYE
Message-ID: <CAOQ4uxhpLofwstxrA=beHnjVtMDfcpG=txHKSTUO+6jfBk0zCQ@mail.gmail.com>
Subject: Re: [PATCH v5 05/12] fs: add initial implementation of xflags masks
 to fileattr API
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

On Sun, Dec 6, 2026 at 2:22=E2=80=AFPM Amir Goldstein <amir73il@gmail.com> =
wrote:
>
> On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
> >
>
> fs: add initial implementation of xflags masks to fileattr API
>
> "initial implementation" is too vague, this patch implements
> the vfs parts of the fileattr mask api so just say so
>
> > Add read-write and read-only masks to the fileattr API to let
>
> to the vfs fileattr API, to avoid ambiguity
>
> > filesystems advertise their support for specific xflags, like
> > statx.stx_attributes_mask, and to let userspace specify only which
> > xflags it wants to change without needing a RMW cycle.
> >
> > The masks have the following semantics:
> > - read-write mask:
> >   * for filesystems: advertise which xflags they support changing
> >   * for userspace:   specify which xflags it wants to modify
> > - read-only mask:
> >   * for filesystems: advertise which xflags they support only reading
> >   * for userspace:   ignored
> >
> > And they should be filled according to the following:
> > - GET:
> >   each filesystem that wants to implement this new API fills the masks
> >   according to its supported read-write and read-only xflags,
> >   then:
> >   * for boolean xflags: it fills fsx_xflags with the current on-disk va=
lue;
> >   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and the
> >     xflag value in the struct field;
> > - SET:
> >   userspace fills the rw_mask with the bits of the xflags it wants to
> >   change, then:
> >   * for boolean xflags: it provides the xflag value as a bit in fsx_xfl=
ags;
> >   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and then
> >     provides the value in the struct field; if the xflag bit is set to =
0
> >     instead and the value is 0, this informs the kernel to unset/clear
> >     that value (if the value field is non-zero it should get rejected
> >     with -EINVAL).
> >
> > To achieve this, add fsx_xflags_{rw,ro}_mask fields and {has,use}_masks
> > selectors to struct file_kattr, so we can know when a user of this API
> > (userspace or filesystem) supports them.
> >
> > To eventually make both non-masks and masks programs interact correctly
> > with both non-masks and masks filesystems, add:
> > - fileattr_set_{from,to}_masks(): convert between non-masks
> >   read-modify-write API and masks API;
> > - fileattr_set_convert(): handles calling the above helpers as needed,
> >   then calls fileattr_set_preserve() if neither userspace nor filesyste=
m
> >   has masks.
> >
> > Note that this is only the initial internal VFS implementation: it
>
> Drop "initial"
>
> > doesn't include any changes to UAPI yet, nor does it include
> > FS_XFLAG_PROJID, so with only this patch it's not possible to set the
> > project ID using masks.
>
> odd remark - user cannot set anything with masks yet.
>
> >
> > Signed-off-by: koraynilay <koray.fra@gmail.com>
> > ---
> >  fs/file_attr.c           | 197 +++++++++++++++++++++++++++++++++++++--
> >  include/linux/fileattr.h |   6 ++
> >  2 files changed, 197 insertions(+), 6 deletions(-)
> >
> > diff --git a/fs/file_attr.c b/fs/file_attr.c
> > index c1a0272f1a83..2cc06b5117f8 100644
> > --- a/fs/file_attr.c
> > +++ b/fs/file_attr.c
> > @@ -74,6 +74,14 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 =
flags)
> >  }
> >  EXPORT_SYMBOL(fileattr_fill_flags);
> >
> > +static u32 flags_to_xflags(u32 flags)
> > +{
> > +       struct file_kattr tmp =3D {};
> > +
> > +       fileattr_fill_flags(&tmp, flags);
> > +       return tmp.fsx_xflags;
> > +}
> > +
> >  static u32 xflags_to_flags(u32 xflags)
> >  {
> >         struct file_kattr tmp =3D {};
> > @@ -103,7 +111,17 @@ int vfs_fileattr_get(struct dentry *dentry, struct=
 file_kattr *fa)
> >         if (error)
> >                 return error;
> >
> > -       return inode->i_op->fileattr_get(dentry, fa);
> > +       error =3D inode->i_op->fileattr_get(dentry, fa);
> > +       if (error)
> > +               return error;
> > +
> > +       if (fa->has_masks) {
> > +               fa->fsx_xflags_rw_mask &=3D FSX_FSXATTR_MASK;
> > +               fa->fsx_xflags_ro_mask &=3D FSX_FSXATTR_MASK;
> > +       }
> > +       fa->fsx_xflags &=3D FSX_FSXATTR_MASK;
> > +
> > +       return 0;
> >  }
> >  EXPORT_SYMBOL(vfs_fileattr_get);
> >
> > @@ -189,16 +207,165 @@ static void fileattr_set_preserve(struct file_ka=
ttr *fa,
> >         if (fa->flags_valid) {
> >                 /* FS_IOC_SETFLAGS */
> >                 fa->fsx_xflags |=3D old_ma->fsx_xflags & ~FSX_COMMON;
> > +               fa->fsx_xflags &=3D FSX_FSXATTR_MASK;
> >                 fa->fsx_extsize =3D old_ma->fsx_extsize;
> >                 fa->fsx_nextents =3D old_ma->fsx_nextents;
> >                 fa->fsx_projid =3D old_ma->fsx_projid;
> >                 fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
> >         } else {
> > -               /* FS_IOC_FSSETXATTR or file_setattr */
> > +               /* FS_IOC_FSSETXATTR or file_setattr without masks */
> >                 fa->flags |=3D old_ma->flags & ~FS_COMMON_FL;
> >         }
> >  }
> >
> > +/*
> > + * Convert FSSETXATTR input format without masks, coming from userspac=
e, to
> > + * input format with masks, for filesystems that already support masks=
.
> > + */
> > +static int fileattr_set_to_masks(struct file_kattr *fa,
> > +                                const struct file_kattr *old_ma)
> > +{
> > +       u32 changed =3D 0;
> > +       u32 new_rw_mask =3D 0;
> > +       u32 new_xflags =3D 0;
> > +
> > +       if (fa->flags_valid) {
> > +               /*
> > +                * Assume that if the filesystem supports masks it supp=
orts its
> > +                * writable FS_*_FL flags via FS_XFLAG_* and fsx_xflags=
_rw_mask.
> > +                */
> > +               changed =3D fa->flags ^ old_ma->flags;
> > +               if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_ma=
sk))
> > +                       return -EOPNOTSUPP;
> > +
> > +               changed =3D flags_to_xflags(changed);
> > +       } else { /* if (fa->fsx_valid) */
> > +               changed =3D fa->fsx_xflags ^ old_ma->fsx_xflags;
> > +               changed &=3D FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK;
> > +       }
> > +
> > +       new_xflags =3D fa->fsx_xflags;
> > +
> > +       new_rw_mask =3D changed;
> > +
> > +       if (fa->fsx_valid) {
> > +               if (fa->fsx_extsize !=3D old_ma->fsx_extsize)
> > +                       new_rw_mask |=3D new_xflags & FSX_EXTSIZE_MASK;
> > +
> > +               if (fa->fsx_projid !=3D old_ma->fsx_projid)
> > +                       return -EOPNOTSUPP;
> > +
> > +               if ((new_xflags & FS_XFLAG_COWEXTSIZE) &&
> > +                   fa->fsx_cowextsize !=3D old_ma->fsx_cowextsize)
> > +                       new_rw_mask |=3D FS_XFLAG_COWEXTSIZE;
> > +       }
> > +
> > +       /* Make sure we're only setting the wanted bits. */
> > +       new_xflags &=3D new_rw_mask;
> > +
> > +       /* Mask aware filesystems shouldn't use fa->flags, but just to =
be sure. */
> > +       fa->flags =3D xflags_to_flags(new_xflags);
> > +
> > +       fa->fsx_xflags =3D new_xflags;
> > +       fa->fsx_xflags_rw_mask =3D new_rw_mask;
> > +       fa->has_masks =3D true;
> > +       fa->use_masks =3D true;
> > +
> > +       fa->fsx_valid =3D true;
> > +       fa->flags_valid =3D false;
> > +
> > +       return 0;
> > +}
> > +
> > +/*
> > + * Convert input format with masks, coming from userspace, to FSSETXAT=
TR input
> > + * format without masks, for filesystems that don't support masks yet.
> > + */
> > +static int fileattr_set_from_masks(struct file_kattr *fa,
> > +                                  const struct file_kattr *old_ma)
> > +{
> > +       u32 rw_user_mask =3D fa->fsx_xflags_rw_mask;
> > +       u32 new_xflags =3D fa->fsx_xflags;
> > +       u32 new_flags =3D 0;
> > +
> > +       if (rw_user_mask & ~(FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK))
> > +               return -EOPNOTSUPP;
>
> FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK is open coded 3 times in this patch.
> Please define FSX_FSXATTR_SET_MASK here and add FS_XFLAG_PROJID to it
> in the PROJID patch.
>
> > +
> > +       /* Do RMW. */
> > +       new_xflags |=3D old_ma->fsx_xflags & ~rw_user_mask;
> > +
> > +       /* RMW filesystems only expect writable fsxattr xflags. */
> > +       new_xflags &=3D FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK;
> > +
> > +       new_flags =3D xflags_to_flags(new_xflags);
> > +       new_flags |=3D old_ma->flags & ~FS_COMMON_FL;
> > +
> > +       /* User didn't turn on any flag for extsize. */
> > +       if (!(fa->fsx_xflags & FSX_EXTSIZE_MASK)) {
> > +               if ((rw_user_mask & FSX_EXTSIZE_MASK) &&
> > +                   !(new_xflags & FSX_EXTSIZE_MASK)) {
> > +                       /*
> > +                        * If the user wants to clear one of them and n=
either
> > +                        * is set after the RMW above, clear fsx_extsiz=
e.
> > +                        */
> > +                       fa->fsx_extsize =3D 0;
> > +               } else {
> > +                       /*
> > +                        * If the user doesn't want to clear either of =
them OR
> > +                        * the other flag is still set after RMW, prese=
rve the
> > +                        * old value.
> > +                        */
> > +                       fa->fsx_extsize =3D old_ma->fsx_extsize;
> > +               }
> > +       }
> > +
> > +       fa->fsx_projid =3D old_ma->fsx_projid;
> > +
> > +       if (!(rw_user_mask & FS_XFLAG_COWEXTSIZE))
> > +               fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
> > +       else if (!(new_xflags & FS_XFLAG_COWEXTSIZE))
> > +               fa->fsx_cowextsize =3D 0;
> > +
> > +       fa->flags =3D new_flags;
> > +       fa->fsx_xflags =3D new_xflags;
> > +       fa->fsx_xflags_rw_mask =3D 0;
> > +       fa->has_masks =3D false;
> > +       fa->use_masks =3D false;
> > +
> > +       fa->fsx_valid =3D true;
> > +       fa->flags_valid =3D false;
> > +
> > +       return 0;
> > +}
> > +
> > +/*
> > + * Handle converting between FSSETXATTR and masks formats based on use=
rspace and
> > + * filesystem support.
> > + * Preserve unchanged bits from old_ma.
> > + */
> > +static int fileattr_set_convert(struct file_kattr *fa,
> > +                               const struct file_kattr *old_ma)
> > +{
> > +       bool fs_has_masks =3D old_ma->has_masks;
> > +
> > +       if (fa->has_masks) {
> > +               if (!fs_has_masks)
> > +                       return fileattr_set_from_masks(fa, old_ma);
> > +
> > +               /* Both have masks, pass the request through. */
> > +               return 0;
> > +       }
> > +
> > +       if (fs_has_masks)
> > +               return fileattr_set_to_masks(fa, old_ma);
> > +
>
> Suggest symmetric and nicer on the eyes:
>
>        /* Pass a masked request as is to a filesystem that supports masks=
 */
>        if (fa->has_masks && fs_has_masks)
>                return 0;
>
>        if (fa->has_masks)
>               return fileattr_set_from_masks(fa, old_ma);
>
>        if (fs_has_masks)
>               return fileattr_set_to_masks(fa, old_ma);
>
> > +       fa->fsx_xflags_rw_mask =3D 0;
> > +
> > +       /* Initialize missing bits from old_ma. */
> > +       fileattr_set_preserve(fa, old_ma);
> > +       return 0;
> > +}
> > +
>
> Otherwise the patch looks very nice and clean
> and is the correct logic step for review.

And with those comments fixed, feel free to add

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.
