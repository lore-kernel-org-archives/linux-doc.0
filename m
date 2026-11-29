Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795987854;
	b=YvPacmKNZt+3hw6rmBimO4xLntBcbDaG4nl9PnwRrj7ijDMcYWoI4Xou/RFV/ABuElQt
	 5dZ3Bah5PSySuzlzJo8YKFIqklSO56yypGbN2Q7G1RwNrzw/mOBcWZhJGS132a3Xj6q8k
	 6JImqDN1iSx0WwfIBiaxEyTweqFBcrX4TEtmN3gvait8x3JokCxU6p3FmdDd0nzDkH/Qu
	 g1CoGql0AaDSHI1YMzKl2hoovz5eL7YKCgS3/hWY+B4bRaA1C5CfgVJqtj9qdZnP/ZFhr
	 kc+Mqsmsqbzhx81dhgKeoReBGQRyKmHz55l1fNgvTHNj49B4afObwRC7iohbpajT3TA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hvoSkRojHmMszE+cOa6f9Lb8W6I395J646Nv9o6Akew=;
	b=pRIbqSfHBB05XPcdShtTxVPlJCWnRBQ1ZoL08O2ByE3vyIsXJSd/4XQ4cYs9UmxopIJj
	 Gzs1C7ERA1WYuqA/7Ino43hZpnWWolntFyM/iplCg5kkgdaIeVA4VrRr6T37jaIyZ8mQS
	 8W1L7BzrDUsOskZzj3A/eAykQP+7AFmyh8D54/ZFc8ByeaOYGMQ1+FuuGiJ73rSHEj+pQ
	 Z8MC+PEojhNkYKWjD2OTm7zoto9aSUuxjgTp6IfVvLWlDmSHBwyl1ZX97joeiKTEb1Cz7
	 /LVF0pl4OCDn0u5tfTizVuhLCMm7TT7rc+SFerhEAkzSuYMJkFCQ54imBpRBlSWdk/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RJf/lVVI";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B6C606A31C
	for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 21:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72B6C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJf/lVVI
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so15279139a12.1
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 13:30:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795987853; cv=none;
        d=google.com; s=arc-20260327;
        b=HwRrfcuTw+NWZmhJ01hmCvvwDr/mSyVNLIKiIOv90lQ6DsgwSMln4s0j67zPQEt3XQ
         aTqrb5fQQG30DE20m7zy3PPiNYIHNfnRiqw5NDRBGLnesRPL4mUmGTf+cNJAB1V2NKGm
         vvSRHTpDk1hr5kVrPQF2871qpCRbNjHKIjHlVpYI+lXSh03/QpRBAn/r7AGk/k0Cpidh
         Yax8rL3/qlIRXWvLsniGwn+WHEXanodu+XzcWDnhCxyb+Hsu7X7fv+FSJY3aqemKL0q3
         2sj484tbhEtMWbx0w5rwHwmD4TGmniHdCizRXFV+3m2fuAYkVxxNwd3NlbT/CtvYkNu0
         a7BA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hvoSkRojHmMszE+cOa6f9Lb8W6I395J646Nv9o6Akew=;
        fh=KOv3+UDV3777xdWBaLtM+OZIh+GGh6AQtZlRp0U0cDU=;
        b=BvJpUavENSDuoybqE7/0bgcvV0xEU7qQ1txHxDsUbAqadgxBEQ/68g3g3SYbaskkED
         2/vSoIjKv0HIC+wRBgO2ivUBBHLX1RcqEN1FfAi68bg5wGI7JlljJPXGa2qM2Q+Tnw3p
         5Hhp+TBWamOQBttL64AcMNKe28UZqQjWyuuK0r6aJBrGMuUrhQYnzYr+2lu7l5tXiGBj
         26n/uRa1IE5G/CwWzwL/Vmg19IJi65u0uAO+qgKn0e5S2fP9bG9aVeov1ciQPmUPuRPe
         85K6VVofwllV761gUpX3dGqM3qr+Zn5juf9nfa8O1amSP9AkqX98iZybVEh3+L7mjMj8
         VAKg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795987853; x=1796592653; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hvoSkRojHmMszE+cOa6f9Lb8W6I395J646Nv9o6Akew=;
        b=RJf/lVVIaZt1ITw+HOG6xP/4jE7uADa3lXjsIgVCVwpsZI0E38uEeou4Yp2i2cg8BW
         vhd7+1we861aLz+lFM34CCyMW2o7quFGlYJ0aenGl6YVm1va6rLYiqVuk+Mp3nJhAKpV
         MDOdt+f1sDr+duSaAeB+ZRqPqSFfTvIY7P1DOpvdgSK0huJyjO1x+yp4fqnol6XUISAG
         wMobSSfiBmyNh/DpGk6E9xzgl04rg9z/lrZMoc388v+NpQubG2yJiJaiTtnuA2Wf2iLN
         SMbN10MmvM89u4ws6MbkX9yC0R81m8y0pFnM2CbpUC6n3+q6t0x4elZgNxwYbIddlK5s
         q+QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987853; x=1796592653;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hvoSkRojHmMszE+cOa6f9Lb8W6I395J646Nv9o6Akew=;
        b=0Q/rie1lv6tJRWWQXDJG/qOQ/2s8WGmkir2PSihAmsqFLlXPNRyJq5Vs1OmzvsEazE
         BNWeqGfrcMkXet7ynh7jaoyE9CqD6dSdDb+x1EBPKBffycPKenVJNWNpZwzHVE+jJRdE
         zpqwML7utJ+Dx/CRGmgfZA5xVzeeX7efomvCdL1mSi8FbFsPR/DuhZGZTcqfSB4mrZ98
         J+KiQVv0xVazz6WJOfC8Ft2Qn/h5l3t4Pgm0ujVeI8PgbAiF6iZNCJKo4AtH6IfXYz0P
         yQxnFF9GileKAXnBpDxKASCb6SYEZN/uCMfopjHBzgxuo21axt1J0IBtWP3bg3+tQlkp
         Y29g==
X-Forwarded-Encrypted: i=1; AL+hErFx+sHTJkl/Q0NCiVeZFDkRqeEgokBxJda3RfRxEwpv7MdvXpYqfh5TgYz0NQArZR5AQhkjVxDT4PA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tmHv0wEv7t6WUsr7dxrRbRxV5ZeAWMIMUpOpMrelyrfrA0Taw
	jqQrBBhgM+fFdww5TguzCDye722LDzpFNYULIAwboq5NMNxoyPQptHMqs+/YTOzdUgQJZu0uNw+
	qhts7CY0v9532IKwARL8JEU/JzgNtWqQ=
X-Gm-Gg: AZFdTZdwBQUT8fA97C4mXT2HjlHzja/L0szfnLwH8NPiXp/zWz3npxJfobHok+u8Fd7
	rAnsBSxt8liY0mtl3Q/hJXINiC0od756v/AauYxkQcHKcI58l19N6pyW+lrFoULPe15GHcDXmsl
	I5IcVa04y9lgMezht/IbzHQI0n4cUKmNfX4CFtnjyxd9xO9quPirO6Jk21v8f93V+T4mvNYSqfa
	zWBrrIWjmuaf+nlic0Pkh5O2fiqa2LyyLCyf6MDAlI3M0MkRuMXdlX+EyLrD+Jp/2B9vh7Y2EOT
	z588rboqRPcuxU/QWiCUczww4g7JdEpcwJyBLLT8ERRXLtC6UD6zXiqslVeqtfuxf7p55F04C9G
	yaasL9nMgSo+gfF58hXY6OgpG9yoKBj2I4CD3xsr4rUSHSwmRPJWnbWkHUO/R0VhAwAxwng==
X-Received: by 2002:a05:6402:1ec9:b0:6bb:d5a2:721 with SMTP id
 4fb4d7f45d1cf-6bbd5a20917mr1828612a12.5.1795987852496; Sun, 29 Nov 2026
 13:30:52 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-4-koray.fra@gmail.com>
 <CAOQ4uxhizfmELpBDVN2d8J_yABXTrvZEAAVPatixVj99cH_LMQ@mail.gmail.com> <DN7WI1DL7U19.G3OYMUYQGEL0@gmail.com>
In-Reply-To: <DN7WI1DL7U19.G3OYMUYQGEL0@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 22:30:41 +0100
X-Gm-Features: Aa3M54rtRnrAm8FjaX0AtohOiw4mb6SyNC4NvlgBEcoj1E23NDOyvlu-womVzfc
Message-ID: <CAOQ4uxhZSebgF1NBBtPg4UXZeUNOeaN3ORzxyyzbx=BnX-sryA@mail.gmail.com>
Subject: Re: [PATCH v3 3/5] vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL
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

On Sun, Nov 29, 2026 at 7:20=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Sun Nov 29, 2026 at 11:11 AM CET, Amir Goldstein wrote:
> > On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.com=
> wrote:
> >>
> >
> > "vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL"
> >
> > This is not the best description of this change.
> >
> > A better description would be
> >
> > "vfs: advertise COMPR/ENCRYPT xflags in file_getattr()"
> >
> > Which is exactly the behavior change that I asked you to spell out.
> > You spelled it out in the cover letter, but not here.
>
> Hmm ok yeah now I understand what you mean.
> I should make the commit more about "let userspace know we have these
> too" instead of just a "add missing flags".
>
> > The commit message should also mention FS_IOC_FSGETXATTR
> > but for brevity the subject above is enough.
>
> what about this?
>
> "vfs: fileattr: advertise COMPR/ENCRYPT xflags on get"
>
> and the masks patch could become:
>
> "vfs: fileattr: add xflags masks to internal and user API"
>

I see no reason to go there

"fs: advertise COMPR/ENCRYPT xflags in file_getattr()"

is better because it names the actual syscall name.

fs: is more standard practice than vfs: in this code base.

fs: add xflags masks to fileattr API

is just fine as a subject IMO.

> > The commit message should also mention FS_IOC_FSGETXATTR
> (And I'll add this to the description)
>
> >> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
> >> _masks API upgrade for fs/ntfs ([1] and newer versions).
> >>
> >> Following the FS_XFLAG_CASEFOLD example, put FS_XFLAG_COMPR in
> >> FS_XFLAG_RDONLY_MASK but not in FS_XFLAG_COMMON, since it's read-write
> >> for some filesystems and read-only for others, to avoid breaking
> >> existing filesystems.
> >
> > This sentence is very hard to understand, because it is missing some
> > important information.
> > The CASEFOLD flag (and now COMPR) is only read-write via the legacy
> > SETFLAGS ioctl and read-only via the xflag apis.
> > Also in your documentation patch, you list them as RO/RW which does not
> > fully convey this meaning.
> > Don't forget why you started this patch set - BTIME is also going to be=
 RO
> > on some fs and RW on others, but in a very different category than thos=
e two.
> >
> >>
> >> Following the FS_XFLAG_VERITY example, put FS_XFLAG_ENCRYPT in
> >> FS_XFLAG_RDONLY_MASK and in FS_XFLAG_COMMON, since it's read-only for
> >> all filesystems.
> >
> > ... in all the uapi flavors.
>
> Hmm, yes, but I should mention both "uapi flavors" and "filesystems",
> since casefold can be toggled only with SETFLAGS, but not on all
> filesystems, while saying that ENCRYPT is read-only for all uapi
> flavours doesn't mean that no filesystems supports setting it (well, in
> this case that's true, but in general there could be a filesystem that
> decides to expose a FS-specific ioctl to enable/disable
> FS_XFLAG_ENCRYPT and that reports FS_XFLAG_ENCRYPT in fileattr_get).
>
> Anyway, I'll change the message to be more easily readable and mention
> these cases.
>

Just try to keep it minimal but also accurate.

The fact that ENCRYPT is settable via another API is very much
non interesting for this context, so just need to find a phrasing that
is not incorrect but also conveys the rules about when it is ok to
put a flag in the common mask.

Thanks,
Amir.
