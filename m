Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317406;
	b=NWlm2kFwJHuDJWvLMZb7/i+hnZj3fwrXpgqDLmNnKOzqolQq910ZkdcMk3ZIwejTn0bh
	 i16zIcl9TRC+1juj7kqN5dOLOaaDlMsS3rw8RPDE3Vy704Au6wmpZjfRmiTxCC9H2wAcZ
	 6ITJAIFaSctA0dP46Jtxxe/1/mS16OKOKglWvHcRywFiWUBvYqJL5F1IgozAOZ4mmZPVF
	 58CoX0lxNwDJwQiJVT2bRzY0D+f+UTOAtXy2zqHjAW2hzRAwenbPazBhBBsCEh2oSQ+xs
	 TJRiujS4aDil1t1IBFJpxsoZgYtuzsMNtAJjFL+wb+zqFEkVa9OVFsSoL9Ca6F49fTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nxf0fvUfwai/TjulfTBEWaZzItsLWg8tLAGS+g4dEAo=;
	b=xaWoKD0xl1e6Wgubag4fhdmlb+05u/JW+BLstam74yHPpZ3KEbUJMK/ZVwIpqHlF26ZI
	 q2zr+PLRoiYXxoM+3Ith/vD7v7QF5wuYs6QwcXbyFUMC7ZChNj/At5WpTu6ZTEFwHKe4Y
	 U/P4jp9wrybXan2eVKgWnMZ/FWra5Toz9slVfbMhW6EDeQqsbv8ZPPi2CaAQIgzEMOEF6
	 YedSoy7By/eiLvwtKDRztx4skxvkMrp/VJBbg/UWtlZytU1F+KdYdeWccmBi5eTqoPQli
	 CQieHlM6TKTQ7ata05zzvC36FTp8aJY+xBnQiwHpO3fwF9HtcTJcOVbFxjyS46sJBhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOPiOB1p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E15606A6B8
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 17:03:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18E15606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOPiOB1p
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso19224557a12.1
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 09:03:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796317404; cv=none;
        d=google.com; s=arc-20260327;
        b=Vy8/qmnI21pgswu4igAV1kxdbsSD2YkbZ5Zd3/Dl23eP+SPOZE6jOL/DR3EwhUKy98
         9NSUh5y9P39BmJq5PJxkFEmrDTC/CJdTpxJ+ZHUgkIp/cq8PGyG60VHC4bAM/aggq3f5
         CBLLg8nhYaTwkr5eGsNkP7WBu+5p0UKDr//vggG9U+cyXCY0jceQ7wTyKdTCm9KmcWzS
         s95rJajUACSLZP5Ic9+vt0s3RrujkuRPkjnd2CuVU8FMk9b8eRqfn/3Eshi7jR/uHmjE
         m+W7MrT7nSaFK2fbqbyRswDAXcb3ffYxvuid7rBCHrL4fJ52ZL4cktDl5BKafud2Y4zg
         b6MQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nxf0fvUfwai/TjulfTBEWaZzItsLWg8tLAGS+g4dEAo=;
        fh=rjsoIkEjCygqSx6tRRX88s+08e+c8/OJf4b3V3NeBxo=;
        b=rr17SlGqvjvTvvMm9tBr3hEu4UMayjpyxgSyE0ssTKIVoKYGziBNsnxzyS3bSTkB6X
         aEMTazAl4yvaMTKMZZmH5aKjAQs7Aj8rSoN3RfacS8TgHa7YzRFpiTi8EIKNOI4Xayv1
         u+OPcHmLiTnsXcB7TffKIEPbYH/YH9IDru6UR0/oEmunOldvV3yRVnZrNPeSL1gpvQZS
         pCnwSgoqmgp7a7gDqwD3iJIBu4cgXIYiWU7GxvI3g5rjGg9P83HBfN+mPLC5ANZCDjHl
         o05P0IGASEsdedtcDS+yR3iczjDVohVaI4iKoeaOUmX+orFZoaBYEqfKTu7Ygah9q5dB
         XlnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796317404; x=1796922204; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nxf0fvUfwai/TjulfTBEWaZzItsLWg8tLAGS+g4dEAo=;
        b=xOPiOB1psx4z4WTbEt8msalo0o4oHviQHdHixNFbIQtfODDRHoOIlOkbGz5BPCujzR
         YpWvs0mTMWy1Oi2pRQcqDC+nCTJUrKZGpnH8yqJGTTt8D10aMLDXzWEcVwyy84MU4ovT
         ZnaRWR4IP3LUuGwhsNRyrcTLz677C9b3JYq7BJFYQkfxFhHrofcdQl+DzGXvlBowE1+f
         2jyDTvRryGUXxD/EPQ6k8Yjk4p0V7S/sJ8H8QxqasbbhQ1w/CP6WHx7izARm5Rz5Tzau
         UzOtatxfZilIWzd74joR/iVLXX+ND9AAe4PUjOV+t6hWkz2NhcR95mNLkw2a5cEIc3DY
         ubBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317404; x=1796922204;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nxf0fvUfwai/TjulfTBEWaZzItsLWg8tLAGS+g4dEAo=;
        b=tJ1INb5/pwvspJg1ESBz79vOophvouhOUqZ3Ws3eet6SBIJVQUW4ShBYny2frNnYOS
         jHQgxLZ1Ni7Xl8Kpk5jn5YJLhy9RFurIycbRlTBr6gzl91GcwRKIildhpH+mLcRp8D36
         1ZParfSwYeog2d7TSGMjS0yGa1oTIhqq//0L6fJZPICmhUaxEfxGZo8qpaq7VDcPLCIP
         /8VlBggewIlhLGm1LN79xxOsYhTC/znw7MDlJbpGarF+yczpz5TCw+liLU+yEHlIXngD
         BDl4qNltxzVtsIH8ptlPQlhHbkR+uDIfJFWR86hWz/c+k1Bzyox4k9P1du3CMn06gnSa
         yyRA==
X-Forwarded-Encrypted: i=1; AL+hErHI6L1hGE0YpCvfgPT+PY/nq3hkLou/h2sflrv0DwjAg5AxQZH2zRN27U4BFdwYd+f2j7a4RuSwMy0=@vger.kernel.org
X-Gm-Message-State: APuU4Z82U95/iKRuir5yl1mwCW+smZqlY5Wup5QIY+QI/xja00xwCoBu
	2MPmJ/8qOW8nMy4ZgmJ94xJ4R3kJhxnxDqpcivcIJaMM/w6FH3meIV+C0vbRVZd/feF3RlqfRmS
	aqzRz2aQS+CFBerMQ+S/Yxmp5ZY9gnmA=
X-Gm-Gg: AZFdTZdqhJlo3IDKBvRMj2Sy+cg2wAuIQadWPqFRiYaxb3Z2E5fJSO6Q8lb/c0agPP+
	0g4OT3ykmYGusnfKdXoPkb7YsavlW6KOs4LOjBYCGr/6xs+mz1KMvhKg2cBA/rp0lo4qM4vIpaK
	/o3LkFDPc2893bga1lZOvvETPiTWggU7+eYbDnfEPUsck62hsbGlaxKW7pS3CfDUVnUWCKMpg82
	ZG862gTUXWfu0fOKg6xyLZ7RayZmQnpBgdMzE/Q6J+X9Yj5yaZchDtH7Bx8qquKJONITmspPcbw
	XzcMYE8TWKVvdbJa0S8Mlu6RHC6CYw9KlgAmYdHC/M47QrUgIXyz97kIjypCBptDSYnU8pwSwOp
	JhwvnnS8RuT2lJQ1+TeQ2CJtKA4T2wlPchVzbZDBNaVOcv6NKyT1hrB4bOwZhlBKhfZ6/SXaDRS
	JTXWJWSyTgL/QcrBw=
X-Received: by 2002:aa7:c717:0:b0:6bc:ab23:98e4 with SMTP id
 4fb4d7f45d1cf-6bcab2495cbmr1095842a12.6.1796317404067; Thu, 03 Dec 2026
 09:03:24 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-6-koray.fra@gmail.com>
In-Reply-To: <20261202215427.798262-6-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 18:03:12 +0100
X-Gm-Features: Aa3M54rdGuS3kpzACdYkSpWKoWPQxmMAoNvvx7TK2XjRnSyfEPFT4D3ZO52PHXc
Message-ID: <CAOQ4uxhY+UzFub5Nh24jHpaZzC-7f5W-Y__r3vJCmqOquc1xsA@mail.gmail.com>
Subject: Re: [PATCH v4 5/7] ntfs: switch from flags to xflags in ntfs_fileattr_get/set()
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

On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> Switch ntfs_fileattr_get() and ntfs_fileattr_set() to use FS_XFLAG_*
> xflags instead of FS_*_FL flags.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/ntfs/file.c | 44 ++++++++++++++++++++++----------------------
>  1 file changed, 22 insertions(+), 22 deletions(-)
>
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 50be49f4c913..ca088e7d636b 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -159,27 +159,27 @@ int ntfs_fileattr_get(struct dentry *dentry, struct=
 file_kattr *fa)
>  {
>         struct inode *vi =3D d_inode(dentry);
>         struct ntfs_inode *ni =3D NTFS_I(vi);
> -       u32 flags =3D 0;
> +       u32 xflags =3D 0;
>
>         if (NVolShutdown(ni->vol))
>                 return -EIO;
>
>         if (NInoCompressed(ni) || NInoWofCompressed(ni))
> -               flags |=3D FS_COMPR_FL;
> +               xflags |=3D FS_XFLAG_COMPR;
>         if (NInoEncrypted(ni))
> -               flags |=3D FS_ENCRYPT_FL;
> +               xflags |=3D FS_XFLAG_ENCRYPT;
>         if (vi->i_flags & S_IMMUTABLE)
> -               flags |=3D FS_IMMUTABLE_FL;
> +               xflags |=3D FS_XFLAG_IMMUTABLE;
>         if (vi->i_flags & S_APPEND)
> -               flags |=3D FS_APPEND_FL;
> +               xflags |=3D FS_XFLAG_APPEND;
>         if (vi->i_flags & S_NOATIME)
> -               flags |=3D FS_NOATIME_FL;
> +               xflags |=3D FS_XFLAG_NOATIME;
>         if (ni->linuxflags & NTFS_LINUXFLAGS_NODUMP)
> -               flags |=3D FS_NODUMP_FL;
> +               xflags |=3D FS_XFLAG_NODUMP;
>         if (!NVolCaseSensitive(ni->vol))
> -               flags |=3D FS_CASEFOLD_FL;
> +               xflags |=3D FS_XFLAG_CASEFOLD;
>
> -       fileattr_fill_flags(fa, flags);
> +       fileattr_fill_xflags(fa, xflags);
>         return 0;
>  }
>
> @@ -207,8 +207,8 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, =
struct dentry *dentry,
>  {
>         struct inode *vi =3D d_inode(dentry);
>         struct ntfs_inode *ni =3D NTFS_I(vi);
> -       u32 allowed =3D FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL |
> -                     FS_NOATIME_FL;
> +       u32 allowed =3D FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | FS_XFLAG_N=
ODUMP |
> +                     FS_XFLAG_NOATIME;
>         u32 readonly =3D 0;
>         u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
>         unsigned int new_fl =3D 0;
> @@ -219,42 +219,42 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap=
, struct dentry *dentry,
>         if (err)
>                 return err;
>
> -       if (fileattr_has_fsx(fa))
> +       if (fa->fsx_extsize || fa->fsx_cowextsize || fa->fsx_projid)
>                 return -EOPNOTSUPP;

This open coding is ugly see my comment in patch 6 about
fileattr_has_unsupported_fsx_flags().

>
>         /* chattr passes the unchanged read-only flags back to us too. */
>         if (NInoCompressed(ni) || NInoWofCompressed(ni))
> -               readonly |=3D FS_COMPR_FL;
> +               readonly |=3D FS_XFLAG_COMPR;
>         if (NInoEncrypted(ni))
> -               readonly |=3D FS_ENCRYPT_FL;
> -       if ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL))
> +               readonly |=3D FS_XFLAG_ENCRYPT;
> +       if ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENCR=
YPT))
>                 return -EOPNOTSUPP;

There is a mid series regression here, which is fixed by patch 6:

Setting xflags for compressed files fails with EOPNOTSUPP
because vfs clear COMPR and ntfs does not allow clearing COMPR
on compressed files.

There is already a regression in patch 4 for encrypted files.
vfs clears ENCRYPT and ntfs does not allow this.

AKAICS, ntfs is the only filesystem that enforces those restrictions
so it is the only filesystem regressed by patch 4.

The fix is to include in patch 4 the fix to ntfs:

         /* chattr passes the unchanged read-only flags back to us too. */
        if (fa->flags_valid &&
            ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL)))
                return -EOPNOTSUPP;

The if (fa->flags_valid && stays in patch 5 and goes away in patch 6.

Thanks,
Amir.
