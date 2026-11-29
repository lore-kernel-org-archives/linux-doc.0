Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795944741;
	b=pXjgEc4e/x8wef7GQwWCVFc/aAs+qQFKhkL7iSd3TuD1ut1+XuBfV4p60CEBskH1WuH4
	 5/KWy9btShzn24VU4NgBNK8GWaFuRmeeHk2OrKjem2Gv/3yxU6/JgNRFVD4OAYQFt862I
	 qtE1H9OOI0V+KbVtdI4QJ+dvhEQC0GHE21U+eSfQ2Y3mk8G5YbmHNOFS7GBRo9qOG3wNL
	 sE7ULhwFXSTxPitFOzUqlMRB7vQuJoqM5Ec/ttxu3o42080jv4UvHGtUyIm03PNidGquO
	 Nz8+I/+O/fp1shrh5DciN8QglyE7kNGX9Ychnua2fqSaeSfm4qcrRVJ2jl7yzmlcf+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JcdJNFembJ5RQykv8+h1lvwK16EEtElbEo7/FtONi0s=;
	b=An3208UDhdfmhlGR035bYOLCAxbnheN4fmpZ66IIRwgVE0WTCRaqBPIfnTQk8rbFmo15
	 UlIt6EKezUuKIQl1WZysIOrj4NJY4GfVaaKhu3R5pyr2iz9rwuMmuTObCHqOePJbRjpcr
	 ZRCrZVWqLXID9zOHv1aomUKHy2eZzcUBA0xrCg7UYnY9/SQkldGR18OtTN50C3i16QOvC
	 /jRK7CLFzBCpXKgZ3A2219heGQ5aiKLmxXY+TLU3a4Jbaw9zsDFqNOFM1c+JBhMFXIck6
	 3ZJUoF8gs2sBo2JXY54L36CSt80CwLN89KCVcg6rBm+fCALdxi4p1NwvesRlZfW2D+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yAfXi16;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AFC5606A32D
	for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 09:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AFC5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yAfXi16
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso12491240a12.1
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 01:32:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795944739; cv=none;
        d=google.com; s=arc-20260327;
        b=GgSegVHohUQnC8oRYF+LwzoutQb/ftlpmRFNoauixoR2hE/R8S8AHpFvuyuYBDP1jJ
         VI90TbpprCvSlElh8VLvEk+Yu3ujtVLNQQOezxNh2BHcpytICNkNJqURqO7mHyzID5tX
         esKZ+HHElv1Da6qPMbEfP0UQgvElHntiiJjuspv2ZwSC8iA+3UQiMu1brZ67CAgQUUX+
         PruCCsxbKC9dMyxjT38IoWYp9WTLDgjNw7fxNVKvzaz7hGgaTSXzslvrhvlWtdwWrpA8
         A9ErATo1u+dzqUtrcHXZUZ+yDAilgtT63PR9U96LmJP8o2ONzp1J2HjG/czSePYlnkxg
         5rRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JcdJNFembJ5RQykv8+h1lvwK16EEtElbEo7/FtONi0s=;
        fh=z4HX9DcwXIixj8jsguIvlH+Nn1rT8FkpOKhvDBkaUNs=;
        b=WNmT9SX9KMm1yWeg0XCy/ZdKq6u8o3w8tdiH6FoCd+tA60KBuDyxov1VBXmnFCn2Pl
         TnHg15FJ1EqLq0o5tK9jeGrhRM8gnTBjsrhc1b2RHtB6Tv25Cc3GsdbAbfuZHYUcy7aq
         xgFQhN5HaDAsI/fCxwK26X8g21Xv1TDtnKPDlxT0qd4tVUH7q+BFnBhwHUHev5BMPy7G
         4gFVgZNhPKNCpHA5ZKYJpwU0iWxRr+FKO87bOTU31vR9d78C0q6OwMW0g/dWntWA7026
         TU4LQOF/YkT6fJJHRT3iNW8K02s9zRF3Hn7YDY1hj5phncYvfI3o13TgdwwweeS3fI8I
         sA5w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795944739; x=1796549539; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JcdJNFembJ5RQykv8+h1lvwK16EEtElbEo7/FtONi0s=;
        b=0yAfXi16T0ip+wm5cU+rlwO3cHNLBwQR66WcFvCCNQbtePnArYC/ryROh/Mtd/a35o
         5cAy8hhQowvwgmETs85FnSGdtOGk6YJjl3DLBUa6yzBpwKUGG/Zp9oWZ3Y7Ln7SZI0Ni
         goIA+HhxrkbRW7sceC3/zirPbq0l21xQPnk8mGxkMC/NRfq7mINBdMVi29Ss9wjO5pHp
         tlXg1PlRyeuzMj6V/apEvsDrGDIhnPovhfnB10mXRcMfDP81bUIbB5qMU99QyU1KgSHQ
         Q64pirAkhhgJlydpWoT+u7wTgU6ceaKqTcCt1LdlwOp71+vPwSSo2IpDc+4cecATsJAa
         PtbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944739; x=1796549539;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JcdJNFembJ5RQykv8+h1lvwK16EEtElbEo7/FtONi0s=;
        b=OCx4a0D01tY+sIgYA8jVQLwOPEYboH3dwdNH6JF0hhFaaFlpi1ekJ6wRpJ2/t+PUd8
         C01tAcXdGf06sl+K2pYQ3cgGnpdzGqO5/e1ZWVfqpXo7jIzvYcEcH/t8bT3cY2O+vA82
         edrk2ELNfyg1peahNFAZPj9j9jzmrYCuq09KN3HgUGrvHI2sbkSWkpFbR0PAUicbSmyx
         6P/rsYlfzYk2Y+v/GDzawv4Y2D+x3J8dGQmzhyzdmoq3wgn3BZBHXAAZ4XkdtG/SBHDj
         bBhaRzlvQCvgmhY2iWRauGQdhgjxCgBOJ4f2kD3uWXH0EEgU94Ige2cwzdazqzUbiFs9
         B4AQ==
X-Forwarded-Encrypted: i=1; AL+hErHvjXaHtwfXyVICQgpqEE4y4QqXV7yWBx6KDYgPYtCjV3dE/+eUXIfrIl/KdxfikSNfJAfnei3ObGc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/uxUA696FHLtjtG0zNB+lusADpFLQMWzpza9k342wCakaH5KZO
	MDdbJnoyj1t9Kg2zTTVntTq/3zmPL+0aF/WGRE+JqaFm+u/xBkagD96KLrrDUIw0nMZmJFhADCy
	q+qKzwXVRuZlJ8M8m8LELT3/I4f1h8GY=
X-Gm-Gg: AZFdTZfVG9j4OIWyi8oin19vVDao6393eUtdHly/keazqjg6nwtdPav8QSz30Ylli0u
	swOLdWAW4zqfmhk7xaGYJWVdSu0y+kWw7YDGjgxQWyCyt9KtCR29QO4bdLv1mUwIA43I9X2twzS
	j/WAeJ+upCZ5RJpc16emcKJybG6juYgTvBJYGSHX33atVYiXNay49RxjdaxMMBLt3PqTvicYKqS
	ABhjmM5KERdGaDbWk0MoxGkGiArY9E3dynEFsGvl88o3gSRgdi4RpWncgX6UxU9OSwEulusmyhV
	0nWVsCHWk1qoAHVSTCKswE7wH9H7HtFFwwSO3Nam6HFa3ugxwnLrorCcuLpj0w130gMgSOo2UaH
	YexbEs+UHj7orVhh82ll+dvGTR5JGj9OGKAIuPSyPOsKZqPV9k1Qp3rQXQuJZahSqhktAdg==
X-Received: by 2002:a05:6402:274d:b0:6ba:92c3:fef7 with SMTP id
 4fb4d7f45d1cf-6ba92c4088cmr18422681a12.19.1795944739176; Sun, 29 Nov 2026
 01:32:19 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-2-koray.fra@gmail.com>
In-Reply-To: <20261129024233.2361718-2-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 10:32:07 +0100
X-Gm-Features: Aa3M54qP_LFyaLbWuE0O3zIQY2ZkbusFexbBIXydIUzSLaQcutdYWVb6KlphxuM
Message-ID: <CAOQ4uxip52JtwALanExgK6Z0H=LTgKq-6fhw7w5c1DuY4NvRfg@mail.gmail.com>
Subject: Re: [PATCH v3 1/5] vfs: use goto out on error in vfs_fileattr_set()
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

On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> Switch from using if (!err) { ... } to the cleaner if (err) goto out;
> in the main body of vfs_fileattr_set().
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

A note about RVB/S-o-b order.
This is not a rule and not universally followed practice, but for me
S-o-b is signing the entire contact of the commit body and commit
message above the S-o-b which includes the RVB collected by you.

If this was a standalone patch and Christian would be picking it up
to vfs tree based on our RVB, the history records will show
S-o-b: koraynilay
RVB: aalbersh
RVB: amir73il
S-o-b: brauner

But if you posted v4 first and Christian would pick the series later
history records would show

RVB: aalbersh
RVB: amir73il
S-o-b: koraynilay
S-o-b: brauner

I think this is a more accurate representation of the change record.

This is definitely not critical at all, but since you are developing your
developer SKILLs, I thought this was worth mentioning.

And also if it was not clear:
- You never need to post another revision of a patch set if all that
  changed in RVBs. This is something that the maintainers pick up when
  applying the patch set
- Please take care to carry RVBs yourself in following revisions, as
  a sign for reviewers that nothing has changed since their last review
- Please do NOT remove RVB for minor changes!
  This rule requires judgement and common sense and the definition of
  "minor changes" may very well depend on the reviewer, so if unsure
  you can ask, or better yet remove RVB and write in notes after ---
  what changed since vX, so the re-review becomes less of a burden

Thanks,
Amir.

> ---
>  fs/file_attr.c | 45 +++++++++++++++++++++++----------------------
>  1 file changed, 23 insertions(+), 22 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 833e03810b24..40d6518f1d8e 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -285,30 +285,31 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap,=
 struct dentry *dentry,
>
>         inode_lock(inode);
>         err =3D vfs_fileattr_get(dentry, &old_ma);
> -       if (!err) {
> -               /* initialize missing bits from old_ma */
> -               if (fa->flags_valid) {
> -                       fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FS_XFLAG=
_COMMON;
> -                       fa->fsx_extsize =3D old_ma.fsx_extsize;
> -                       fa->fsx_nextents =3D old_ma.fsx_nextents;
> -                       fa->fsx_projid =3D old_ma.fsx_projid;
> -                       fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
> -               } else {
> -                       fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
> -               }
> -
> -               err =3D fileattr_set_prepare(inode, &old_ma, fa);
> -               if (err)
> -                       goto out;
> -               err =3D security_inode_file_setattr(dentry, fa);
> -               if (err)
> -                       goto out;
> -               err =3D inode->i_op->fileattr_set(idmap, dentry, fa);
> -               if (err)
> -                       goto out;
> -               fsnotify_xattr(dentry);
> +       if (err)
> +               goto out;
> +
> +       /* initialize missing bits from old_ma */
> +       if (fa->flags_valid) {
> +               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
> +               fa->fsx_extsize =3D old_ma.fsx_extsize;
> +               fa->fsx_nextents =3D old_ma.fsx_nextents;
> +               fa->fsx_projid =3D old_ma.fsx_projid;
> +               fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
> +       } else {
> +               fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
>         }
>
> +       err =3D fileattr_set_prepare(inode, &old_ma, fa);
> +       if (err)
> +               goto out;
> +       err =3D security_inode_file_setattr(dentry, fa);
> +       if (err)
> +               goto out;
> +       err =3D inode->i_op->fileattr_set(idmap, dentry, fa);
> +       if (err)
> +               goto out;
> +       fsnotify_xattr(dentry);
> +
>  out:
>         inode_unlock(inode);
>         return err;
> --
> 2.56.0
>
