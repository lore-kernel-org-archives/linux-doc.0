Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796559570;
	b=mOpBsg+OibQCBJuTwpNM1M9k5kpqNX/FFztl19pRYs2bfds2jR+ZEm/LmyTdLm0H88yF
	 C3/LuKMbTs9DMl0ZZQ+bas7kuzA2fmUwVZQNBkZQye3J2igVj9HhExKduMizYZmd3772J
	 /+CqIlFTqnUbRXlN16NNPQk/JilMiZubWTjZ+kf5cv/BQ4ZXy7z23kVwUeumcTU3L8/a6
	 qdFeO6SXCRHrGtRTQh8L0FykVWDJIL5EbrW8Q90MLQyFsqhXbQpGmV7KeRWpKMTHKh5T/
	 Co7CObwfYBnDSgkAEuXj9h/GHSsCrfZA3rPtsGppn4zI5zSjk0wX4RdcjCQukQSo6fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dCkwRh/8twJjUwO1T0DyomBW2E9uIV7MmPWhVv2CJwc=;
	b=TZuFb8tcbxcqoWD9iMPWMJevh5kiVoBKYJceWI9xLervuKoOuKRwhrFcL9rgtky4/BXR
	 dLYLOYUYQFO+C+mvORwGUDCxjvJXEv0umulq3B7hd9xZ9YbBrzuF9R35TcYrs9L6xxpg6
	 80pp29mnYPzMaCLNMIvDTQfTjXxqC0O17YT/EO7L0IKAq77dJUBIjf7bX4jgU0oXWixPj
	 0q9O3HeAbOQGgUvTSoE+WfZXoFe4MKTtNIgAT6kdzm0FyMCnBPSrSnrR8XylClGYddiA6
	 Dmhle3CxJNPy5qlmoX34tkv4DKP3G7VT/1YbhCMNlbnPkJ6W+nCkBzVtOvGjag53OEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UVvsu+V7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 360B7606A330
	for <linux-doc@vger.kernel.org>; Sun,  6 Dec 2026 12:19:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 360B7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UVvsu+V7
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso3440173a12.0
        for <linux-doc@vger.kernel.org>; Sun, 06 Dec 2026 04:19:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796559568; cv=none;
        d=google.com; s=arc-20260327;
        b=Y8zEskoQhjZiiZ7+lNLQE6UK7BQyjolsGMzKwgKKkm7Xf/cPmX+YpAL/aFOeHKVGIz
         q0y4qdlt4/rJShp4dzo2ELCN73DGwOVTSuQusOX2yaO7o+11ItHQPYZFvsrad4N8Jvf2
         CFwiPoL2IR/9OmlH5pGaTocTDruRJ1FCCtQdAx6AvBd6LVzrGNXarE6x3c56Elcpc/ge
         Np+6HISTFeLYEk704jsB86tacEo2tVypx1CmE2Kv1LXPdQcTXlNgzVK0OntrKVDGP5Yu
         BJqLqobFWOaA18YcJ3Qg/nDII5LZfS2o7gaLadbahO1I2ddEgbF6yIVIe0aLrMSXC5H4
         eAsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dCkwRh/8twJjUwO1T0DyomBW2E9uIV7MmPWhVv2CJwc=;
        fh=uea6m56UgNzpn12VVaJVTR2GOdKIOVbi79XDtjqpF20=;
        b=Xx0v45R6USo/KYZ8ugjupfpNBZephCkhnWdswBPmbsamViAGBSvPrBY5EGLgYJROE2
         B/cke+cpnDDkCy6xu4vSBpCMKKQ7IGHcHffAPKS/VO20vWy5vAYBRUv1nLzzhK7f59tt
         sjDbjVAS+ZO8jfACfURlTNtfCi49p6un1CyM3XNEAdedwNXE25VLOHYzqhhjGI/og/F8
         Y+EQP5GdZpStblSqo3DGJa/6a/jV/6mHFx0WEgj8rGl6OPLYJ3Q7y5M1KnOk/M8pD2Gw
         +C5IQ0LXrP3suKGS9aGyCFUHD3kDYWEZ+b3Ld6F5I74Ji1K3Sqsd10KYqqbSwePc6p/f
         kibw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796559568; x=1797164368; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dCkwRh/8twJjUwO1T0DyomBW2E9uIV7MmPWhVv2CJwc=;
        b=UVvsu+V7TENASsy+gY1aA0T4imbu/LUgWcsFneQzXGfg6zzA2S7YEpZ3zAFXmAe+33
         COQ4wooeonXO9fyEq8L72LW9rAgl1BUXenfFaiNPxyKt0+l76fS7wha/PXh/bB868Sc/
         z+y576R4VgIev2zlmcwX/LRm630G2Mvd2qRdPtAHV3Zwrv/3nAzwM4EzoEk97Fd4ARaa
         hxR195XNERSLIpD3UZpkWYlLBgTaPAtgqA+TVCM6PskIfMwxyS3TkWn7h0GikLjKeJ+U
         HFZzCrCTs4iR3zCu1GFVj51mfu0+IRBHRNeivDZrbqVYQNA2Nn0s6TCYKJVyrnRm9Coy
         w8Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796559568; x=1797164368;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dCkwRh/8twJjUwO1T0DyomBW2E9uIV7MmPWhVv2CJwc=;
        b=1GqLHhqyOFZhuKw/XAH4XXGnzWJV1idTHX1Dx43bdGFh8Hznfw0+qGZpN/MfH6hUgM
         IEhGqAsBXdMjcSJxc7VVfTr6BGU37NgVAdmT8lA3Pd+mT3JzeG803Y/XcZswPZRXfLhQ
         ThLHhzLgZcaaYLA15sGVTxMpsT8zH4oOfJ7HK6fT3LvQ15RZulhOIbOEpOd/MAaeKuG+
         XuvRQ+FzIiq+86ZjVAZApLF7Nn49oQC40vKbWuadbC1GkvDFR9XtlLGoJwP27EfQntBR
         6O48b33Ce/bk+WC0Sf4kCOdYOBMKUXnogCxFU7kiazWQqmvHHseCwsiQLp4Gx2GdYwNT
         W7iQ==
X-Forwarded-Encrypted: i=1; AL+hErF78lBe08wP9jIAJ8RX0m7djYTSsZW47k+8fk4jqYalvLtc/5F9l2tLd6KSS9wq4c1ffORCk85Cd48=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUMOpW3OeH7SZ+W2px518+WYzOgr7d2nCVmQLrbd+KQjrkFzEn
	KUYzDrsiKtkEIcvrk7hIfDZKFymYWAGFrLZMNEYkO7TdoLxtbqCFgiM0u6kN+I40QfOyNDkKqN9
	ViBFlopRICxJ2MsRUR7SflbMjo0NKbB8=
X-Gm-Gg: AZFdTZcnPdALOWVVr2Gsu9z2sx3eITArys7fo+LCjDvF3sLB4kpG6AwnBq0uep+1h58
	mB+z22txB4j7OZwmP7IkGJIMmu80gnayf9EZrPhKHlWR/vkevy9jbcooRZY3CDAufirJP35rczV
	AWthSR87FFpi3KwiD7PlSeqI+wL0yuq2w+kefbwh59EOzsEMmpY5KZ8st/EIWiw/zCCWXq12zAf
	aW2tYD/PtLeKS+gA1+2FJwZI/SHRkaIdNCEQmDklxKUotLTPvo7Bf616Z0Xr0K48q6gwAf79tVm
	OLAUYSoEV6Fzh6zCkGXrx+Pm7YZqk04BRhIvECoy8cPeazcsfntGoPp9BV3facW+e/qF2oMdHpY
	ajfG2VQ/5DGOVTUO5AMnuwj3yvoeg6MN5mlAeSaDGIZD5cY7S+qd+MvxHYHecDZ3Vy0q5wRI=
X-Received: by 2002:a05:6402:1d52:b0:6bc:9242:fa82 with SMTP id
 4fb4d7f45d1cf-6bcc163db13mr3738075a12.34.1796559568332; Sun, 06 Dec 2026
 04:19:28 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-5-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-5-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 13:19:17 +0100
X-Gm-Features: Aa3M54qt4cDok51z--rXmiZUfWmxMeYRWty-a7l5nSyem--5QseD-PMRatuN0iI
Message-ID: <CAOQ4uxj3aP3pc7hhBe7FeQvcAuhq0HpHqKjudLYfEQT553actA@mail.gmail.com>
Subject: Re: [PATCH v5 04/12] fs: switch fileattr_set_prepare() to xflags and
 refactor projid check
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

On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> In preparation for the addition of masks to the fileattr API, switch
> fileattr_set_prepare() checks from using FS_*_FL flags to FS_XFLAG_*
> xflags and refactor project ID value check to be cleaner.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c | 30 ++++++++++++++++++++----------
>  1 file changed, 20 insertions(+), 10 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 77e2f1bc22ad..c1a0272f1a83 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -74,6 +74,14 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 fl=
ags)
>  }
>  EXPORT_SYMBOL(fileattr_fill_flags);
>
> +static u32 xflags_to_flags(u32 xflags)
> +{
> +       struct file_kattr tmp =3D {};
> +
> +       fileattr_fill_xflags(&tmp, xflags);
> +       return tmp.flags;
> +}
> +
>  /**
>   * vfs_fileattr_get - retrieve miscellaneous file attributes
>   * @dentry:    the object to retrieve from
> @@ -201,17 +209,20 @@ static int fileattr_set_prepare(struct inode *inode=
,
>                               const struct file_kattr *old_ma,
>                               struct file_kattr *fa)
>  {
> +       u32 changed =3D (fa->fsx_xflags ^ old_ma->fsx_xflags) & FSX_FSXAT=
TR_MASK;
>         int err;
>
>         /*
>          * The IMMUTABLE and APPEND_ONLY flags can only be changed by
>          * the relevant capability.
>          */
> -       if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTABLE_FL=
) &&
> +       if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
>             !capable(CAP_LINUX_IMMUTABLE))
>                 return -EPERM;
>
> -       err =3D fscrypt_prepare_setflags(inode, old_ma->flags, fa->flags)=
;
> +       err =3D fscrypt_prepare_setflags(inode,
> +                                      xflags_to_flags(old_ma->fsx_xflags=
),
> +                                      xflags_to_flags(fa->fsx_xflags));

Why is this needed?
fa->flags and old_ma->flags are kept in sync with fsx_xflags by the
VFS in all paths,
including the masks conversions,
and fscrypt only cares about a newly set CASEFOLD flag.
I think this hunk can be dropped and xflags_to_flags() can be introduced
in the patch that first needs it.

With that changes you may add

Reviewed-by: Amir Goldstein amir73il@gmail.com

Thanks,
Amir.
