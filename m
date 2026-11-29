Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795960642;
	b=MMpB1mjq+B8hWqtYpJy7THAI/pePDc/g35+MgVDHfcRG75UXFoB45Jq6Ja8gD0b7UkiV
	 VgOSOqMZK8XlbXld8+cnmutQSWKSq582LtsZE9Gz+rqYPgo0PP2R+pYga1NbrRTKSFcyS
	 2Nx/POpBQVKPBziAqiyZ7G2WWvK50jPHfC50yawByB+W6pGjcptgXBnggPSrEBYNcxrmK
	 qMw90cjCDGvdAsM+sGnzMkL4Vg0n2MeOF2Dqa/oJTHJ7Hk64NVivWOxt2G3Goilw579Qe
	 mRZu7kMNksZVluRrRxrFh9Gh63DwCB6elAzImbSv7cdBr+xPCsbWSxBIU7G1JufaI6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HJsl7e0YnWCTeV5rS8milg4a40CL+IpzAZCckGsC1+M=;
	b=o4cxKejp6rK+QNQ4iurYJYgVTLmBJKvacu2CXKwBevl/M+VPA4fCEAF7n1ASrmfL0GP3
	 mlGwGRB5G6nWfYuoL37hx7pkEdhIPRkfZYfADhnMkb13LK2niIVCcdlDsk+7H5wrGKpEe
	 IRQJiXzdx4/u24ovZQDCTwSh1pVIv4gdsVXwhiNAsLD8Q8YQKWCqRh5p67Qu/oU8O0cQQ
	 B/XHduICTbMNOSrVxA9T8MuogDt5BW7Vgrc1Xq9Df6FBWhwcGvALdZIK4HS+fCdLtTciJ
	 lIokQzzXV3K/Zd8u5+NKd+firtmH+Bx2dME3d6h3tmj+0Z6TfoadIlR+pwwaFhuWkkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ULRfkc/y";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B71F606A323
	for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 13:57:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B71F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ULRfkc/y
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so14379213a12.2
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 05:57:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795960641; cv=none;
        d=google.com; s=arc-20260327;
        b=IxzIAFVa/E6Rc9ybYcbyQ1bk4qCz2rdsvfA2j+YJcZ6iNtumQ6Bz8YC7AvzEv/1c8r
         0oR7GIOsAKHpbAybXYIIjXeyLHuLTDyPTXf3KgkCoKZgbVGYCW9fcRTsstINyO2dfdh6
         Qg6trgPTzWcbZwi/UfZLNV1e1jqy0R26o35fwwmUX4ww1i60exgTgrGJUgrPLOAisugR
         5mrKzIRoThBStSyt5Y1xPClEl6H7sMbS8sUpT4LhIwMVCyXeB/49ySTpF4jj7Du44G+w
         3FqDxH8ojryUFI5flICsVWSQ166sKmvmLvYxyhqsyZwr+YoUoIRgVX431KEV5Qx4q6V9
         MHYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HJsl7e0YnWCTeV5rS8milg4a40CL+IpzAZCckGsC1+M=;
        fh=V6+XCjoLEC6G2pbJ0bwHrY2+nIn94Gyflc27U1sIa40=;
        b=Qheqipv7qAEDW4uT6/3duMu0wA6deojG23EoUHIlDFdPS0USydrUsGIx08l6pmW1nI
         FFiRGm7OVzvcL6UPk7wEpYFGbM9oEgfOEbDx969zxQiOlsqTUn9k1TOsFlcW8tmPxqgy
         K1g5dg7UgCPXnVKkGtEaCSoMDsd7wUg1GObeB14NmdIcFwH3kHkpJKTq9kYh7ixmLPOG
         b2JT9cQNZCIXPL/LBLMcJUCvjoEF2oXrB5QlpXF4vzAcXDU/HHTsGvBd3Y+D2UfvOhVb
         hxRCEUB1FX1Xk2+58mMq3v4NLGuSYftYdKGYgznR5chztEhK0jjRnXORZmuCJZELG2Dw
         qB8A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795960641; x=1796565441; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HJsl7e0YnWCTeV5rS8milg4a40CL+IpzAZCckGsC1+M=;
        b=ULRfkc/yprt4cPizXPbn1+ZF5m7dAmXQunO1IIdgDwsPt/S1SYTjKCiD9OMAmWs/6A
         nUNtRA9hOikNr+LIzTjxV+pJ+xaV0ys4pUQ0etPaB6lSW97JOdgDedaH/qRhi5Qg+Ps8
         KLLEpaJlCZukRUdLq9jjYLwHAxt7xIpnGD+2SCi8HDQZadOGBf8mQFkz0pdOtT+i1nR3
         j0P0RPcDcxjPrKhbvxjj0QnzvfGHnSYNjkydWiwyysdkNhAe12qj+nGo+qrQLO2XGCae
         +sHM+q/ORGibk8SoVX8YNtiBMyKRr3JfQ+i6nIfatF9JKQnI3lnQMDS7oQNmnsZfHQ2j
         2dtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960641; x=1796565441;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HJsl7e0YnWCTeV5rS8milg4a40CL+IpzAZCckGsC1+M=;
        b=jHxFeDkimFqNPXq4PK8aVKp8uJY+LOM1gE+yc5DoOIJ2FaGyChvcXES6PL0pudTC+e
         zFXHj8KsbGxYslXWrzWeMHnasO8CVNUUCdc5mIud6x/WNcWUqX8LNmBwYTNi2pyqjzMB
         JFAEUutnsLujz08pX++tg2coKjt224yHJauqklQP826ek/cEXqQNzmdMu/SZ+N5+66A5
         bwScKKaoGljMftnFEzjCMIBzhcxxHptyA/yMIuLAMwPGGVPnQrZTx+ykIa8rQ3cddOE9
         n8La1xKXJDrQaeE/C+P1n1pczjka+9vqiVGLWkEnCyxglT/hNawU+SYL4506mcpPKBK2
         yoRw==
X-Forwarded-Encrypted: i=1; AL+hErE5vMBIru6YDjZDYbIZ6A+twJ0jrYsDo+FWkDLK58m7VLWBPH3bzJT4ywzr9R+Mf0gS9yFMBFLZmfg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+M714Uc8U8qUmYzrF+XPe+7HuMvVnV8etWEhXRTgaU9jO2tCDz
	GrTgj5jZcW+DKUdFQaTmNOykmQGhKhb2LTx3yp4ED0HyPIj6boQMODAwGHGA1r/3wxl/Hldb62a
	78XG0tq/k9/7h+lBAwNs0PUAPQasdTsE=
X-Gm-Gg: AZFdTZfy78rz2BGdOrICOuBqBTzp1L9oeLCQkJScuJ1gfwk/39eNusdJPrGA7KZh4Sr
	Q7Eg99Jp0DEjPkKcTIdQVFNGTZqyZPl8r4JPqvP+S/NQj4oEE2NSGZm19xX0jNg2m7NVzCaM+uM
	CtkD03r3WpxBEc6SwdzKx1I6qJsvLPr8g5zN3oDcKgFsqRxcQM82w1aJAGzXg2knOutwwoirnDv
	PIlKrgZ1L0fKYDnOpNTJqllMRzPgnY6McAjbQWiceCZyHwGgaSmTJvX2HoQal8jONfdtArl2ehb
	5hA+KZ7zSbiqR/Bk/EH/z74i/ngFLYgd+ZjrAxVtj+hM9cLd7eI4J8UhjJ2YADjo2ANPkH0RmZw
	ysMtC5GdbW/R4FzKadltSrIlDH7ECbp12pWkNOZGbX6wPgNOK4j60dwRjF1ZkcrCALPREmQ==
X-Received: by 2002:a05:6402:1cc3:b0:6b8:7816:8735 with SMTP id
 4fb4d7f45d1cf-6ba37cc09f1mr20377394a12.3.1795960640584; Sun, 29 Nov 2026
 05:57:20 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-3-koray.fra@gmail.com> <20261129131024.92875-1-lauri.gates@gmail.com>
In-Reply-To: <20261129131024.92875-1-lauri.gates@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 14:57:09 +0100
X-Gm-Features: Aa3M54oCMbgFN2NfTgTyoNApo8YYPTVG3vsoCrBfZWsG7k91DlDQfzcMcW86CyM
Message-ID: <CAOQ4uxjP+RoLg15gnijBUE666fvK3WJW+-=GgVOjZSSMSwuyRw@mail.gmail.com>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
To: Lauri Gates <lauri.gates@gmail.com>
Cc: koraynilay <koray.fra@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, linux-btrfs@vger.kernel.org, 
	linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, ntfs@lists.linux.dev, 
	linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 2:10=E2=80=AFPM Lauri Gates <lauri.gates@gmail.com>=
 wrote:
>
> On Sun, Nov 29, 2026 at 03:42:30AM +0100, koraynilay wrote:
> > +     if (fa->flags_valid) {
> > +             /*
> > +              * Assume that if the filesystem supports masks it suppor=
ts its
> > +              * writable FS_*_FL flags via FS_XFLAG_* and fsx_xflags_r=
w_mask.
> > +              */
> > +             changed =3D fa->flags ^ old_ma->flags;
> > +             if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_mask=
))
> > +                     return -EOPNOTSUPP;
>
> I would like to ask for a change here before v4: let FS_IOC_SETFLAGS
> keep working for flags that the rw mask cannot express, instead of
> failing with EOPNOTSUPP. A sketch and the reason follow; would you take
> something like it?
>
> I ran into this assumption while putting the may-share flag from the
> FIEMAP thread [1] on top of v3, in a series I have not posted yet. The
> flag is read-only, so it is reported through fa_xflags_ro_mask, which
> the VFS fills only when the filesystem sets has_masks. My series
> therefore sets has_masks for ocfs2 as well as xfs. On ocfs2 that broke
> FS_IOC_SETFLAGS for six flags it accepts today. Five have no FS_XFLAG_*
> counterpart: SECRM, UNRM and NOTAIL on files, DIRSYNC and TOPDIR on
> directories. The sixth is COMPR, whose xflag from 3/5 is read-only, so
> it can never be in fsx_xflags_rw_mask. Each set failed with EOPNOTSUPP
> (QEMU, v7.4-rc1 plus v3 1-3 and my series); without my series all six
> work.
>
> ocfs2 is only the first case. Of the filesystems in v3 only ntfs sets
> has_masks, but ext4 (DIRSYNC, TOPDIR, JOURNAL_DATA, EXTENTS) and btrfs
> (DIRSYNC, NOCOW) have the same kind of flags, so neither could set it
> without losing chattr for them. COMPR on btrfs is the case Amir asked to
> footnote in 5/5 as "RW only via SETFLAGS": with masks, chattr +c would
> fail the same way, and the footnote would no longer be true. With the
> fallback below it stays true. FS_IOC_FSSETXATTR is not affected, since
> it has never been able to set these flags.
>
> The sketch, against v3 2/5: when an FS_IOC_SETFLAGS call changes a flag
> that the rw mask cannot express, give the filesystem the full
> read-modify-write request it got before masks. The check quoted above
> can then never fire, so the sketch removes it:
>
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ static int fileattr_set_rmw_to_mask(struct file_kattr *fa,
>         if (fa->flags_valid) {
> -               /*
> -                * Assume that if the filesystem supports masks it suppor=
ts its
> -                * writable FS_*_FL flags via FS_XFLAG_* and fsx_xflags_r=
w_mask.
> -                */
> -               changed =3D fa->flags ^ old_ma->flags;
> -               if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_mask=
))
> -                       return -EOPNOTSUPP;
> -
> -               changed =3D flags_to_xflags(changed);
> +               changed =3D flags_to_xflags(fa->flags ^ old_ma->flags);
>         } else { /* if (fa->fsx_valid) */
> @@ static int fileattr_set_convert(struct file_kattr *fa,
> -       if (old_ma->has_masks)
> +       /*
> +        * A masked request names only flags with an FS_XFLAG_* counterpa=
rt.
> +        * FS_IOC_SETFLAGS changing any other flag (e.g. FS_DIRSYNC_FL) g=
ets
> +        * the full request below, which the filesystem handled before ma=
sks.
> +        */
> +       if (old_ma->has_masks &&
> +           !(fa->flags_valid && ((fa->flags ^ old_ma->flags) &
> +                                 ~xflags_to_flags(old_ma->fsx_xflags_rw_=
mask))))
>                 return fileattr_set_rmw_to_mask(fa, old_ma);
>
> With it, all six ocfs2 flags set and clear again, and nothing else in my
> xfs, ocfs2 and overlayfs checks changes. The cost is in the contract: a
> filesystem that sets has_masks must still accept a full, unmasked
> request from FS_IOC_SETFLAGS. Every ->fileattr_set() does today, because
> has_masks on set is new in this series, but the documentation in 5/5
> would need to say so. The other way I can see is to keep the masked
> request and pass the unmapped FS_*_FL changes beside it, which needs a
> second mask. That seems like more API than the case needs, so I would go
> with the fallback.

I didn't look at the sketch, but I agree with the request, it makes a lot
of sense and for the context of FS_XFLAG_BTIME, it will also allow simpler
conversion for all the filesystems that only want to advertise read-only bt=
ime.

w.r.t describing capabilities, we need at least three different properties
instead of the single has_masks:
- filesystem can report masks in get
- filesystem can accept masks in set
- caller has specified masks (AT_FILEATTR_MASKS)

The single has_masks in v3 is probably the root cause of most of the
reported v3 overlayfs bugs.

With those properties, I think it is simpler than your sketch:
ocfs2 can advertise read-only flags in get without accepting masks
in set, so its legacy requests are passed as is.

The long term goal is for all fs methods to be converted to deal only
with the canonical masked format, so they don't need to carry legacy
code and all conversions will be done in the vfs.  A fs should accept
masks in set only when all its writable flags can be expressed with xflags,
which may require adding new xflags first (e.g. DIRSYNC).

Thanks,
Amir.
