Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796336996;
	b=yeG9O0eQhkqSIDKFn5druLb1cN9Luo5RrhUQaUemznRd4Fb4d6cDnsttVQHFR6emaQ8R
	 F3LGszWt6qJnHttm4CJOQUKIwx5PchsbVMfpaYe9tCdFQGhE93fTjNLGaCD4Gtv5Qbgjb
	 +5zLlQC2D02oC4lEdUDTcx4ZOrST9v2LoVGW9RLY3dx1tDp2ZPkwuTbUjrha4FGM28/NV
	 2HI6zluNk1bKibTFzvDyVD7uiAEE77PSHXkNQRX64VTYZdDHjddr/BUWNycLXYHua/zdX
	 WPY0gfhJ80vVebFY6ri7tBQPcr0XiDhfTXh0BVbICCa38LesKcxOC8fPseUE8QZBQ8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SBSJAUI1e/4yqLAr7BKO87IybMSIAutkjMsHcAt3Dic=;
	b=ekVlFgOn5v4+HLDD0EZaK1arOrPqtDYYq6S9lC6EGzLGgP+qgU95XblmH5j5ogGvdgWN
	 MXtYFiwmdGeh4qmu7RMBM+jY6FrEiNhDhG4IMng5EOOTtkuUODt7p1zBBUfCSjXhM6xJ7
	 rjjlAde621Mjvm6mfcmkHzetdz2FQu1NWVDXeXrrU5xI4eqJrd3whs6iaDN3nEemGHO1e
	 yanHfPSIf6DCnKM9Bf7g7x6V9uylzfdGAU5zjdNiYg43x3HBNAwL/wzxVrVT6Eo4RlNlG
	 sVHfTF9l6ib47PxLv9uCA9SIY/kmtMeD4RuK7DxiRugDb2+IQt1JgUqY2uR7M1Po41Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uuqW24Vq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC1F606A32D
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 22:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBC1F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uuqW24Vq
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso373940a12.3
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 14:29:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796336994; cv=none;
        d=google.com; s=arc-20260327;
        b=dZpsm4fv21KaRWMEZaVsBzspDs3J2rc3VyxWHeqvI7Caf5kkBxifG7Kuhrlbv2cEBt
         Al7Kb4gID1Yvu/jkPYFMUcCZT5eruhI21pK+8YFVqkpnvkgjW64miYuzaffNGv+0AHKP
         TqcdkLqjv5xaH8WwP7Op3YuzboEgfuYOrKYNqI6+0XDuGEklgH1wC3aO5Toeyug+tgpq
         aI7oFFdk10mFBV7HEfIMjixOQsNkCFvFZZbgl4eP7C70bdV+UQFnFoH020k4b62i+iCG
         H1sZWBX60+abyy/aGdTAVlHlI8+slS/MsDK7dqNKLnwOq7zXa10NfPD4BFk0TUiUHkiG
         0zgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SBSJAUI1e/4yqLAr7BKO87IybMSIAutkjMsHcAt3Dic=;
        fh=BQTqqtSfR3wG4xz076oLleb9wlHzokaf82hwGn8MeBU=;
        b=VvQxvCHqKEMkNrUpuuXvSZHC3hSXJ/PlYCOlF6Uy/mQ2uaCz7L62QtEO/JfLJ3wvZ5
         fLhrdYTEdEamR0bNZabeAhvpg3DXsaJ2U57Xr/or5/+hMUHaHSVBqXpYTBf9cOBOVXCo
         fZGbgkkDJZLgBYbzdYI+5L+OWPW92mdL4M02cNY2BF95LdvtWFdDg/6UAOuKkWprWfVx
         zpARzhZ0md29dbkK4z51BATKdiq1iSvVtMt25yvy8PxpeD0g1hnDSKE8FKHs8GsNlmsM
         os/8Wu2hdfRrgK6kEW16Y2mMZHx9lTq/7e7+iHlZuovUidMrCCTLMtxeeFIxzCQVBaH7
         i1/Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796336994; x=1796941794; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SBSJAUI1e/4yqLAr7BKO87IybMSIAutkjMsHcAt3Dic=;
        b=uuqW24Vq7Q/oJM3HAPuyMiSbyKmXaaM0VkIC5nOI/6khjXbMxxUOrgKdx3MAKgcLrU
         wOlREhi7CIOeecoXDuDZ98DGnf7Gpq7rfX3v6dUWXFj9lOL9a1NONWCEO6Ca2V9BUA+h
         r0NREZ4tOHRXuui0EjzushpfZROnedOBIBaIDXp89Pi1rDynSZNyMw0iJiuGAYz40sH0
         VEDrrIjtRNiznSMmCBjDk02RD2vWSqk/TRrtFdx1nwV6e2UTsgvUf7mECatwSHq2kMay
         VZEKhLzgYnX4aOmSm0ocWjW0fYOXO4chtOSGj493CqiY1cwyZgrgpFqYg3pevS0g558Z
         PR7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796336994; x=1796941794;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SBSJAUI1e/4yqLAr7BKO87IybMSIAutkjMsHcAt3Dic=;
        b=MID/4k6hOqpzTLjkFzp56aTMQ/c36/wJbJpJBfWkxdKxt3Q4AxJDejzSuabEI2awxF
         O+ueEWYJUO0YpzweaLTUYlfZgIMNckQMkAOGq8GoA7WDL/K9TO0boPVTjLO80+H2UzOp
         JrAMRqv0meQnEFBdjYZLYAxbJXvFgdjhI0EcOxobf8NOfCx6sMFlhUh40NO/Dl1Pi47O
         LiIJM5v+oz551dHU7HLE4W9ciSYvk8YHeh2PntLWiP/g2acOmdlp26gihvcrP6Ohm4mv
         WVFVSek3FLEzSotwyJVwWcFd+DPP4Z8HzlXQrr9bfrcNsvACOSXOzhtLjJO/rcS+jl+0
         uBPw==
X-Forwarded-Encrypted: i=1; AL+hErEUxA1nIF4ZXCNwog2TVOiC0Dkc1gawZ2EsMb4Dr4e33fvdIx20gJtGxb8hhhKbsNN+L01mQ/zow7U=@vger.kernel.org
X-Gm-Message-State: APuU4Z94bwl5erV5sym/Y0bcHnV5EIjAd9eQB3kZeHZzXqjeBr4JbalX
	CTPYKgXibyjqccUL7mHELlD6U9CYIaCAAuFajYI6qhuP9eKB0cgx2uBf2vwaqup2Ivu/t0+LLDp
	BpiY8txlm8RjnqsF+o0syQHVDWEw8rtU=
X-Gm-Gg: AZFdTZfuG+lX91Ke01gxv9pQ2uqDmhGfnV7Ua+YRJkXDwMqCiqQtBQ3ZDlirSocbEKB
	UsRn9CJ5i9vyvMkC/5P++uK+QDenqdYUE6eAvtxQzceG0VXHpdQyBJkL2mJT7oE5BTBs06koHdW
	KTHz6UOMrR24Mi8qsxmzh183ZalNPU4/YOlve/iQIOtl4UltpkVtbIL3MN/z0378Q+fzsSmwsjK
	urZzTsOGVFc1m4qyEBdcn1kAxzX4+G3fGKP56r7CFf55knKntDLjKzk9rkFsQQTv5gNKtGURKga
	pLhYJ5XJ7kUf1NWVpDcu3gRHS98g2QyLCCW9WBCOU8vNWeWrbH0VKk0HXTxvKOAUZr8GLEyWVef
	I0svY/nY3/t1zBTuKwv1nH0QZEqAi9F4f8ybC0M05OyR/BHVbyPswIjZJnpLKl+LJYomdUZMdWO
	vw/c8vF+ndn2L7DG4=
X-Received: by 2002:a05:6402:1941:b0:6bc:6bba:1e5b with SMTP id
 4fb4d7f45d1cf-6bcc0d6badfmr142019a12.17.1796336994124; Thu, 03 Dec 2026
 14:29:54 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-7-koray.fra@gmail.com>
 <CAOQ4uxj-fy+Js_03YGQdpgb=nje6K583wZC_wRgrEbwShPqEAA@mail.gmail.com> <DNBFX0TWI3EJ.11K0JQ9YMMN1T@gmail.com>
In-Reply-To: <DNBFX0TWI3EJ.11K0JQ9YMMN1T@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 23:29:43 +0100
X-Gm-Features: Aa3M54pbxisTPwmpy2035Buz2I7JAmJXU132WkIiYWZ2ql5VAedUmq8KzvgdZfs
Message-ID: <CAOQ4uxgRSEoRD97_KY2X0aoYRwnzE9r7xbr4b7TaodAnEQVbsQ@mail.gmail.com>
Subject: Re: [PATCH v4 6/7] ntfs: support the fileattr API masks in ntfs_fileattr_get/set()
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

On Thu, Dec 3, 2026 at 11:11=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Thu Dec 3, 2026 at 5:55 PM CET, Amir Goldstein wrote:
> > On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com=
> wrote:
> >>
> >> Add support for the new fileattr API with masks in ntfs_fileattr_get()
> >> and ntfs_fileattr_set().
> >>
> >> To check for unsupported xflags, add fileattr_has_invalid_fsx_masks()
> >> helper and use it in place of the previous checks in ntfs_fileattr_set=
().
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  fs/ntfs/file.c           | 72 +++++++++++++++++++++++----------------=
-
> >>  include/linux/fileattr.h | 31 +++++++++++++++++
> >>  2 files changed, 72 insertions(+), 31 deletions(-)
> >>
> >> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> >> index ca088e7d636b..44c025c7280a 100644
> >> --- a/fs/ntfs/file.c
> >> +++ b/fs/ntfs/file.c
> >> @@ -150,6 +150,11 @@ int ntfs_file_release(struct inode *vi, struct fi=
le *filp)
> >>         return 0;
> >>  }
> >>
> >> +#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
> >> +                       FS_XFLAG_CASEFOLD)
> >> +#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
> >> +                       FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)
> >
> > I think you may have misunderstood or missed my comments about introduc=
ing those
> > in the prep patch, or maybe I missed your answer, so I will repeat it h=
ere.
> > Include the above and below in the prep patch...
>
> Ah, yeah, completely forgot about that.
>
> > #define NTFS_XFLAGS (NTFS_RO_XFLAGS | NTFS_RW_XFLAGS)
> >
> >> +
> >>  /*
> >>   * ntfs_fileattr_get - inode_operations::fileattr_get
> >>   * @dentry: dentry to report the flags of
> >> @@ -180,6 +185,9 @@ int ntfs_fileattr_get(struct dentry *dentry, struc=
t file_kattr *fa)
> >>                 xflags |=3D FS_XFLAG_CASEFOLD;
> >>
> >>         fileattr_fill_xflags(fa, xflags);
> >> +       fa->fsx_xflags_ro_mask =3D NTFS_RO_XFLAGS;
> >> +       fa->fsx_xflags_rw_mask =3D NTFS_RW_XFLAGS;
> >> +       fa->has_masks =3D true;
> >>         return 0;
> >>  }
> >>
> >> @@ -207,65 +215,67 @@ int ntfs_fileattr_set(const struct mnt_idmap *id=
map, struct dentry *dentry,
> >>  {
> >>         struct inode *vi =3D d_inode(dentry);
> >>         struct ntfs_inode *ni =3D NTFS_I(vi);
> >> -       u32 allowed =3D FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | FS_XFLA=
G_NODUMP |
> >> -                     FS_XFLAG_NOATIME;
> >> -       u32 readonly =3D 0;
> >> -       u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
> >> -       unsigned int new_fl =3D 0;
> >> -       bool forced_immutable;
> >> +       u32 linuxflags =3D ni->linuxflags;
> >> +       u32 rw_user_mask =3D fa->fsx_xflags_rw_mask;
> >> +       unsigned int new_fl =3D 0, mask_fl =3D 0;
> >> +       unsigned int new_linuxflags =3D 0, mask_linuxflags =3D 0;
> >> +       bool forced_immutable =3D false;
> >>         int err;
> >>
> >>         err =3D ntfs_emergency_state(ni->vol);
> >>         if (err)
> >>                 return err;
> >>
> >> -       if (fa->fsx_extsize || fa->fsx_cowextsize || fa->fsx_projid)
> >> -               return -EOPNOTSUPP;
> >> -
> >> -       /* chattr passes the unchanged read-only flags back to us too.=
 */
> >> -       if (NInoCompressed(ni) || NInoWofCompressed(ni))
> >> -               readonly |=3D FS_XFLAG_COMPR;
> >> -       if (NInoEncrypted(ni))
> >> -               readonly |=3D FS_XFLAG_ENCRYPT;
> >> -       if ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_E=
NCRYPT))
> >> +       if (fileattr_has_invalid_fsx_masks(fa, NTFS_RW_XFLAGS, NTFS_RO=
_XFLAGS))
> >
> > If has INVAL flag return EOPNOPSUPP? do you read how weird that sounds?
>
> Personally I find it fine lmao, but I can see what you mean.
>
> > Why not has_unsupported_?
>
> I did it with has_unsupported_ originally, but
> fileattr_has_unsupported_fsx_masks() is a bit too long and I'd have had

Yes it's a mouthful. If you prefer shorter something like:

  if (!fileattr_check_fsx_{flags,masks}

Is also fine IMO.

Thanks,
Amir.
