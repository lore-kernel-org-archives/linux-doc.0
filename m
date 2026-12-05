Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796508925;
	b=jYDtrUpRUp3Vp9QQrE28syK2GRog6WYARwmiW40sED7n9I2NUR/56/DvgG0SySXJOCgs
	 RO0bmX83ntH3c+mAcZsI91/xcTJK8q/IEeUgImSucBy9v9RVBEklnN+TeKt8fBPFxIKjp
	 2/8Fx3P2ah/vRWXMgbRbLIfol83ZF/ZkBkrM9t5gC8k5MeaQUhqXXjC7AJeMW/Ivwf6Gl
	 idf8au27L3AJd8nWTsa/202ec4+WOmtDKPH0uSzR14WSTXCHZz+TUcYMAxoV8nIRl0U/C
	 mnm2pEu9AsxnQBpME1wXI4g+mPy/LLyOk90Bsb7XBKT9+AY4zl+qk3icQ9vpM6wx/TA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=58+RPrbz0WbidIPhVoqY0ImXNnyW+CLoEx6TxifBC8M=;
	b=Z5uVrl/JoUrPywrR7neOPtyq32pkFOjmEtRNbt47FMg3pL9D8cdRNg8pnXo5yKGZlhCI
	 aRtR5BbCDH5NYKn+4b9AAOSh6y10BKs1DJ03v5TwUW3XHyuc13WVEhun8eT822pfkS42I
	 ADIbtlyOAdsIASzetlbYDnf0GY+/OqgIVP+bfIOH0Rel+BstxlRZbtpV38TjdukvDbGLS
	 7kZiXkIsYh5Uq5VksD6aLBQn22dmIiA6N352C3MyO6dvlRj0oCKwaTGdic3GebG9awwYm
	 eyJbjXT3TUVTzsJ7hPVmoLIizlsbQKVW0cgdcV1E2xSWaZ1/Qp0zar+u03hbWrZCw6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nXivDgd3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC891606A330
	for <linux-doc@vger.kernel.org>; Sat,  5 Dec 2026 22:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC891606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nXivDgd3
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so2482348a12.2
        for <linux-doc@vger.kernel.org>; Sat, 05 Dec 2026 14:15:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796508923; cv=none;
        d=google.com; s=arc-20260327;
        b=MBeAaCDtskYiM7G8TJNTs9Uqp+yZEU4cZPy0dXYmmLL3bbv8bQmEWiEcMgVF+hp1F8
         dxQfRePBOTKC4kyT0sB9NsKecmfMYwqkGFBTz1nOXequ5yFDat4uC0N2gzX2ufpO3gze
         CvWT3arUlepe3uQhdm7LR5Lr6yp9HqxSqArNDQxB/xkmVp7ykkZIpstHvqEzVxoTZPFp
         N+RgwNxdj3k3iMc7c6tqzZBsgOWa9/PWBA6yu3emevC5NFp17W0wbxP8CTEQAYHan/GG
         Lo85nogbIYIwbFlf4nFl82DbAI9NIwCw83ouSjb1t/08h0NUZ+vzc4l2OiJ/ZZ5R/xQ4
         U77Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=58+RPrbz0WbidIPhVoqY0ImXNnyW+CLoEx6TxifBC8M=;
        fh=s+ExsurnmdCBJBJM0gauKZUizbFQfknu9lfSM5LhMIw=;
        b=BK3ynHBlRutQphllNouPhprmoxVKYPvWJ3utr5ob1cnL8W0X18OfT+C6XLzFGt3SJR
         hh8vjMt9jQihNNor8g75DqLZ73NIUSyr4SqGYBqOdrPO4WKz27WjG6XPL4IYHaSinPiF
         gbniY66CskrSIYfrcjrxcPwoF3WFIBKGY0iuDeZPfuRd+00nKppSTNQ3lqB2tQfyW/hH
         NDWG+YoSIoqMP88oHzxe6XOg1/26kRM/tMcdkKyzUBMCzBRNBHiq2rBRrMChKzhsxI3m
         oAoXL0R9EuChjYdyAnABShitid2FEhy9MA+jFgQyAGdDe8Ss8aj1Npj+pT+ifXSqLFc2
         tgYg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796508923; x=1797113723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=58+RPrbz0WbidIPhVoqY0ImXNnyW+CLoEx6TxifBC8M=;
        b=nXivDgd3Vm7cyhMY0g/kwqEhYT4D0zdsM8UgK+9l/pBrhV0YVWOVJJBiFDhPAh+2MI
         L/KCoihm/WEjYkWT4w0IjCriLZMgytTUImIO1xDngE89BFa+RU8Ei5oWqQ/3K+y7eAbo
         6Gvi3N1/SjViJ7l/hmLo41OzJzpQfmj3/kelQqnHMSf1lVbtZYq+zXGXLBWIMfTtMBvY
         Qutx+nUI95Y4aVkrUwGUef90rOKoi+1PRYEtJoVygdtJI7Z8ZABrYQggQHkYjPCo+42o
         8qxNVS6j97a+4j1oYTTdwGODot2e2pjtyeAqxnwTwigqY4VI4PBQ7m1hLeGA7dPhzGic
         KdGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796508923; x=1797113723;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=58+RPrbz0WbidIPhVoqY0ImXNnyW+CLoEx6TxifBC8M=;
        b=PcNC+ztRD2kpwn5TeV/1aPMvGhU4zUgc5i1pIEyWZ0fsLoCMWOs96Vnl77iLdDYZCp
         AdAn8gS/2RC9IjQHyDmJhH7TIiSG2QkYvct96zDANUaZQgCbm3E20xpMo07EHlgd3Gn6
         DHLxjmVpG2ZX019XtFgzLh1woNv58XctH4XblC5MkDCYLSKeYJNejqx4jx5B51JZyib+
         75nTbOTkQ7w2cZAHeQktEi1OYMSkdPf3snSvMSHsdgo0OFTSHz/r3AKKtGl73fjLibOs
         Ft4WTMGNkjBIadIEgcqWu9GoP8w7rqqAmC9TkFuZGlSIDwtbw4SvtPt3c9xwEowFPq7d
         Rw0Q==
X-Forwarded-Encrypted: i=1; AL+hErHec8jGFBJGerQjj+4zMXQb0Y1XGKdk/+LOypl0TROcZ3XGI6hjrN2ngp0kBVGqMOuFQrlTwNfQKeg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGxZ3hu6RdxsyI9QTP36uDt4XvN4GSnRQ1J9OdUfzpgjkR9iMQ
	K3l0OFrLhC2/lpOIj5XXoTjtcxF3gcZv6dml8TCzajGy2bOHgb22gWvXymdihtYFoBgItXW49sT
	f6yWpKpIfg+IdkpQBfNk3zKwl3vZfe/4=
X-Gm-Gg: AZFdTZelgWYAWqGq4HZC4FF4ApJxEy++6scbqLY2F+CvjF+ZpGWyJSLWYiQI4GjfPXP
	B5jKDML/1nHoqMjsM6a6SFjiF1MKFp+EsUDksD1E2sTOE/IHx4heNfHwcTcVZTbgVRkk289cY55
	0vD9YPHl++jkR3XC1nZP3BSpqtFSZGS0hrAxedkSILV8IF1xuTRXPab0OqjW1ovD92DHCWGRg2X
	1/C7Izwg1WksWUKkiyrwxAqcVjv6cP6ysvj9K2beWEbwMsVv3XuM3EFx2js/vCr7ktSw7zVA1dz
	UF4HqyglF0M2SSUa5riOGFdL6Is4YNJXSTZ4L8mjRz5OETfHlvqQIETcnHOsbHtIvwn8x2ebPd/
	aWvbdPhHjTmEFA8B9sGuQf5FI5dSy7eL68aa0kjNDOiU/7hyhHhJ4SifBNzW7sSWJADMkhQ==
X-Received: by 2002:a05:6402:1952:b0:6bc:786e:7cfb with SMTP id
 4fb4d7f45d1cf-6bcc125e79dmr3573997a12.33.1796508923162; Sat, 05 Dec 2026
 14:15:23 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-4-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-4-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 23:15:12 +0100
X-Gm-Features: Aa3M54polua73kDQsENCUFsmLgu8k9-cM1zwNi3a8stLrEqnvxJKQ1_-UgkUgwI
Message-ID: <CAOQ4uxiuzwfhXMNFFvKL6ad43VU3pD7goY-SvntruazWEB9D3g@mail.gmail.com>
Subject: Re: [PATCH v5 03/12] fs: move fileattr sizes out of uapi and factor
 out set_preserve()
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
> Move FILE_ATTR_SIZE_* constants from the user-facing
> include/uapi/linux/fs.h to the internal include/linux/fileattr.h.
>
> Move old flags preservation from vfs_fileattr_set() to a dedicated
> helper in preparation for the addition of masks to the fileattr API.

This is a combination of two very random unrelated things so no.

Please move the move of flags to the definition of VER1 unless
you have a good reason otherwise.


>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c           | 26 +++++++++++++++++---------
>  include/linux/fileattr.h |  4 ++++
>  include/uapi/linux/fs.h  |  3 ---
>  3 files changed, 21 insertions(+), 12 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index cc1621d3b710..77e2f1bc22ad 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -175,6 +175,22 @@ static int copy_fsxattr_from_user(struct file_kattr =
*fa,
>         return 0;
>  }
>
> +static void fileattr_set_preserve(struct file_kattr *fa,
> +                                 const struct file_kattr *old_ma)
> +{
> +       if (fa->flags_valid) {
> +               /* FS_IOC_SETFLAGS */
> +               fa->fsx_xflags |=3D old_ma->fsx_xflags & ~FSX_COMMON;
> +               fa->fsx_extsize =3D old_ma->fsx_extsize;
> +               fa->fsx_nextents =3D old_ma->fsx_nextents;
> +               fa->fsx_projid =3D old_ma->fsx_projid;
> +               fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
> +       } else {
> +               /* FS_IOC_FSSETXATTR or file_setattr */
> +               fa->flags |=3D old_ma->flags & ~FS_COMMON_FL;
> +       }
> +}
> +


Excellent way to make the code more readable and break into
understandable pieces but this non trivial helpers needs a comment to
explain what it does, similar to the not trivial comment that you added
above FSX_COMMON.

Thanks,
Amir.

>  /*
>   * Generic function to check FS_IOC_FSSETXATTR/FS_IOC_SETFLAGS values an=
d reject
>   * any invalid configurations.
> @@ -289,15 +305,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, =
struct dentry *dentry,
>                 goto out;
>
>         /* initialize missing bits from old_ma */
> -       if (fa->flags_valid) {
> -               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FSX_COMMON;
> -               fa->fsx_extsize =3D old_ma.fsx_extsize;
> -               fa->fsx_nextents =3D old_ma.fsx_nextents;
> -               fa->fsx_projid =3D old_ma.fsx_projid;
> -               fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
> -       } else {
> -               fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
> -       }
> +       fileattr_set_preserve(fa, &old_ma);
>
>         err =3D fileattr_set_prepare(inode, &old_ma, fa);
>         if (err)
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 79371aa93a61..d9e89e171f3e 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -3,6 +3,10 @@
>  #ifndef _LINUX_FILEATTR_H
>  #define _LINUX_FILEATTR_H
>
> +/* Version UAPI's struct file_attr based on size */
> +#define FILE_ATTR_SIZE_VER0 24
> +#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
> +
>  /*
>   * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either=
 UAPI
>   * flavor. They must NOT include flags that are read-write via one API f=
lavor
> diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
> index a13c7b32a1bd..f77e2b929f6d 100644
> --- a/include/uapi/linux/fs.h
> +++ b/include/uapi/linux/fs.h
> @@ -240,9 +240,6 @@ struct file_attr {
>         __u32 fa_cowextsize;    /* CoW extsize field value (get/set) */
>  };
>
> -#define FILE_ATTR_SIZE_VER0 24
> -#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
> -
>  /*
>   * Flags for the fsx_xflags field
>   */
> --
> 2.56.1.dirty
>
