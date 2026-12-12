Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797089982;
	b=BpJfCfbxK6EbDTvTTDl1x2zwecxi7Yhk4ejiQw4erWTxVLbJoUAflHKBgBoeCMu5MIfe
	 Tu8szN1/Po4S8d7UHPNd9F5S3PKYMc+56JaIzN8Ib/cBXC956u/zSZZrj+Y8VeKPrfNRL
	 rSM3CIrpNGHCViuWk63CBqc9FozsRuJ03T3jZ/+SVV8cPM25Qssacc13J2C4wf5c/BY6V
	 h8tvc3OMr7oL6AToySYZFUDXg9GH6y9jS7DGPahEkeY2zV2vS2l2+l/ueqW0UfCPavGHn
	 v4iSZmzi4mD+vV/HvOQ/dxESkQpe+TeLpmVA6QTypOdkYr0UCTAlk2Y87E0Bm0b5/Lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YeDAUPnKMpZsoOIkj9HAhIKQRBh0NuGvGCyFgnf8y5k=;
	b=eWZCYBGQbKZAnqljvPCoZKAA2a//UsIgtQdXoxXNRFOv74HyZm8TDi+XIKvqEIHmCqee
	 1e2GJiIcJcFmy4viWWPqv7OF7zJbfGR6CpnjnE1/pSAXw8uuEXoA2fcAbOYeasZDY1K/Y
	 +FPTlEOPd7HujewF+6OIGry9ir05C5QWn3U20rIQDrBA3u67piIao2ZqcyVm+jd+6jRFW
	 YgtAnxJCecySprhf1Wd/tOGGeB/uZKVhi0BwAkGmmDFPvGzluhWf3A7IJ2+iW0pjzFdhI
	 4fpdIuDIIxlHMCWViV3i0W1bz2cOiFfnv2FjwtadX3LoDieBjBwhqSDVUwHPLr1PFeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osxtUmCa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F13F606A32D
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 15:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F13F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osxtUmCa
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so2033180a12.2
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 07:39:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797089980; cv=none;
        d=google.com; s=arc-20260327;
        b=EBdIR1m375QtSNC3DLXAfFjvKO6v6FFnBipDcP7o/w9GAbFQvpyWQRElYAFEWrCEi/
         REIxF0GPLe5IDQzJhxUV1EPyqZz2Xl9bk5wEqfRmfsXHTjeHnmV+DsbvBIdW39OgkVcB
         agr06oNn9zVmLGe7qf8wEMweSiUInmo9mvBbqhAJc6rKkR3m5xzT9vmu2luEx2NCG4WC
         gOjTwJviM4vFMbEv2KcolVIC/RNvU059xDFOnZdSdy42MqSmPCEbMA0KculYYWbeNtfF
         kbnnTjdhnAsnYA79HKws2tblZ+3YUUKeU3jv0fOBdyVxGwBIehIrO/t7S3HxzjTLR/kj
         QLSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YeDAUPnKMpZsoOIkj9HAhIKQRBh0NuGvGCyFgnf8y5k=;
        fh=w5ZpSE0kPR2r/e5W/tlFChUURt0aJu2gq6l4ZPdyh3E=;
        b=lSh0QKC+CbyP5sj6wSpUdBpbc0XsWT5VGgQJL8e+a8onJoeWv5rJnYEpR8wmUjGMNu
         k3DPP/ufEnwfP6D7THoGo5q2Ua8yYQRgnrpWcdcV7NGVh75v9110QCVuv0JUXqt58E7g
         3qnYsQqMq+bcZ4JmB6fsMh5/GT4uzAv9kUlu34VBMakdWTyzl2nktzeVGfl/NaZpfdTn
         NdyhHJBiFTHB8NhA3QtweK6f169oRsu9bF3RtoZIxgWAZ02uEpQt4l5wDqJnfeKpbbP+
         X5z8NHEteGDgpShgJ6wBkMIRIm+P37PHYt+uzBE/ZUYTAQF7Rb0ubiVjPSifpR2mAp1e
         vSFA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797089980; x=1797694780; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YeDAUPnKMpZsoOIkj9HAhIKQRBh0NuGvGCyFgnf8y5k=;
        b=osxtUmCacBF7j5C1iX395DDrsb1tAMDlfBf1o6Q9AYTzTURfVo34j7CJHtvReAZvTI
         jDuTAEqbMt7cvD00R/Jx2gewGrHi6ZRJj2aU/wkuZApjasfBJWzLR4mC5kXfeNYNCX9P
         4pxkduzOqn4vIeV4UaRuxti3pXibp0c6serTaxGtrRc4hdOszaPgXYgxLLCQIKRclAiW
         aJvrByI/y3sX8LPhje4/mikOM1cl5DNmq7IxI+RCOfEDs96VApSjrs9a+IAbaAMU0QGU
         g9Nh7w/fPrxZsXOC0p/+R+nULYq2yhgmWvqRZCG6T6zL4fB+MgxGUG4MZrFCBH5rSv2u
         4fFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089980; x=1797694780;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YeDAUPnKMpZsoOIkj9HAhIKQRBh0NuGvGCyFgnf8y5k=;
        b=r0bSnrSEUUM15cEYaxOgQ8Y1jjpP4Du4XCgyjWRc73lbDhfA5KGWOJvKnYdBTWprS4
         +nnjO8iIMcjj4WINao/t5yqDaTqntsFGctWB/IrP3r24BpPy47ScwEjW6PQ2UuLzlA5f
         7PbmAkMyksSRigMhRWbpAXwDxriAkatBu1c107yezxs8PYifx1EcRpiIeU+iKQIaarF6
         RkDAzNtM80pXc6E5Up/HP5hiy+jgYC5sz4h+kJu/o+A70hM2oBdJir/BEUcvQwXoeZAo
         eY4WhTXc43D5H1o7+YuIBVY7Uu33tHHDi4z2toJUHBTWko2vrebqax2/4uAc1325R3Ny
         hJww==
X-Forwarded-Encrypted: i=1; AL+hErGcOXUam4biLyxSrq8anS8lamIcV4PyUfUMg2LAR2QYwKWLFKVsQZj3qMS2byou0YMuEy9XB9AtE0g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEnu4fSFe0OeROTo7Yw+NQ+iCx5nUxIpS9YtYRGsxvvIo5Z5Y0
	WICMZpJ71LX3yJtt2FWLW+ng8TgMPSasmMLgCyekhOS44oBPX5K932O7pUrAOoFRV9IKabUMh/T
	0rH3/4NZuh3jLkPQ7gNOxj6at9v8uWTY=
X-Gm-Gg: AZFdTZfcVPc9kHBSjkZsvj/cjYo1CvrjhYzGa3arXqZrZ5Aor3WcWvc+jhgQi/IwnXz
	WXobFpHryJNOXNnnSY9UDd5ipEARGaxKNCnBMc1boBBll8cFt+KtZEZ/w9QyZTdm70vckoQiD+d
	J9yXtoCmNneTSpCF48YhabWsIMZPeXG6OsNyUr6o4hhyGh13NoShqYakS8RZZg8LSP1FXGFz62Q
	G7k/7YNkdNW9Lx7nsO5ynWDGD8H7jBvIEYgsOVwavWee7n1WoVprAE6wwa0wxpMuzIx+MSPzNgv
	HouksuiObiLCQFk1UC34ueTiJkeJi/PM/+7Ae7c0YnMNR0aWj8lt00X4kdWJYkwneVX87f3ZH1L
	uB3/psUii+FLqI/oNOGCxH8JbBPvM7j1b+GHwrSSxTbAMyh+9gFBtIhseOcfFyUwmkxjPgQ==
X-Received: by 2002:a05:6402:2403:b0:6c2:ff6c:9377 with SMTP id
 4fb4d7f45d1cf-6c36c194ffcmr868248a12.17.1797089979914; Sat, 12 Dec 2026
 07:39:39 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209143951.211723-1-koray.fra@gmail.com> <20261209143951.211723-10-koray.fra@gmail.com>
In-Reply-To: <20261209143951.211723-10-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 12 Dec 2026 16:39:28 +0100
X-Gm-Features: Aa3M54qjrbY4kMtXsgksW5Ri0swhuUFuHNuO9fE_0_OODls1EsENC--EpKCVesM
Message-ID: <CAOQ4uxg6H4b9AHLbQ9vRGOxS=E5hR9ciFrp1f7KJRYP4dQ82Ag@mail.gmail.com>
Subject: Re: [PATCH v8 09/12] fs: advertise COMPR/ENCRYPT xflags in file_getattr()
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
> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT and update
> fileattr_fill_*() helpers so file_getattr() and FS_IOC_FSGETXATTR
> advertise them too, in preparation for upgrading ntfs to the masks
> API ([1] and newer versions).
>
> Since FS_COMPR_FL is read-write only with FS_IOC_SETFLAGS for some
> filesystems, put it in FSX_RDONLY_MASK but not in FSX_COMMON,
> following the FS_XFLAG_CASEFOLD example.
>
> Since FS_ENCRYPT_FL is read-only with both FS_IOC_SETFLAGS and
> FS_IOC_FSSETXATTR/file_setattr(), put it in both FSX_RDONLY_MASK and
> FSX_COMMON, following the FS_XFLAG_VERITY example.
>
> Since during FS_IOC_FSSETXATTR and file_setattr() (with or without masks)
> the VFS strips FS_XFLAG_ENCRYPT and FS_ENCRYPT_FL (because they're in
> FSX_RDONLY_MASK and FS_COMMON_FL), ntfs sees this as a change on already
> encrypted files and rejects the operation. Fix this by checking for
> fa->flags_valid. (This doesn't happen with COMPR because it's preserved
> by not being in COMMON).
>
> Also add FS_XFLAG_COMPR in cifs' cifs_fileattr_get() so it is reported.
>
> Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com=
/ [1]
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
> v7 changes:
> - add FS_XFLAG_COMPR to cifs_fileattr_get();
> - correct commit message for fa->flags ntfs fix.
> - (drop RVB because of these changes)
>
> v6 changes:
> - remove ",ntfs" from title.
>
>  fs/file_attr.c           | 8 ++++++++
>  fs/ntfs/file.c           | 3 ++-
>  fs/smb/client/cifsfs.c   | 4 +++-
>  include/linux/fileattr.h | 9 +++++----
>  include/uapi/linux/fs.h  | 2 ++
>  5 files changed, 20 insertions(+), 6 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index a56363299b57..42abed47e1ec 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -39,6 +39,10 @@ void fileattr_fill_xflags(struct file_kattr *fa, u32 x=
flags)
>                 fa->flags |=3D FS_VERITY_FL;
>         if (fa->fsx_xflags & FS_XFLAG_CASEFOLD)
>                 fa->flags |=3D FS_CASEFOLD_FL;
> +       if (fa->fsx_xflags & FS_XFLAG_COMPR)
> +               fa->flags |=3D FS_COMPR_FL;
> +       if (fa->fsx_xflags & FS_XFLAG_ENCRYPT)
> +               fa->flags |=3D FS_ENCRYPT_FL;
>  }
>  EXPORT_SYMBOL(fileattr_fill_xflags);
>
> @@ -71,6 +75,10 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 fl=
ags)
>                 fa->fsx_xflags |=3D FS_XFLAG_VERITY;
>         if (fa->flags & FS_CASEFOLD_FL)
>                 fa->fsx_xflags |=3D FS_XFLAG_CASEFOLD;
> +       if (fa->flags & FS_COMPR_FL)
> +               fa->fsx_xflags |=3D FS_XFLAG_COMPR;
> +       if (fa->flags & FS_ENCRYPT_FL)
> +               fa->fsx_xflags |=3D FS_XFLAG_ENCRYPT;
>  }
>  EXPORT_SYMBOL(fileattr_fill_flags);
>
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 50be49f4c913..7882e256133e 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -227,7 +227,8 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, =
struct dentry *dentry,
>                 readonly |=3D FS_COMPR_FL;
>         if (NInoEncrypted(ni))
>                 readonly |=3D FS_ENCRYPT_FL;
> -       if ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL))
> +       if (fa->flags_valid &&
> +           ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL)))
>                 return -EOPNOTSUPP;
>         allowed |=3D readonly;
>

I included this patch in my prep series [1].
After some simplifications of the api, it becomes very simple and boring
as it should be, without any of these hacks.

Thanks,
Amir.

[1] https://github.com/amir73il/linux/commits/fileattr-fixes
