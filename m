Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797620240;
	b=WY1toZY68OablKq/BuK8XBw7onmY2XLMcNNk3CF0EOWmtBiSmwkVjCN4oqNrAT+1+/jj
	 Aau+kg/T9ESyWH9PLqp5X1I02i2sk5tq+jaGL0zmbmQ1fWgq5xOkwcjt/HOqOiMCj+YKl
	 qnTznZKgHIZrbhBKSux1FCe5l6UKOBfvwAtjX83r4nDV8BpXQtHZcFbJLTzgCigGXpmv0
	 VEzgU/0+Lkb18ftELm1sTm/x7jJ2QAE/2irumE7nLO3Mt7BiVqTXEii+S+2TGnxfXikRa
	 lEu66FqzobeH3nxuWbRCkyJ6spBp6Sh5jTo8P/mmEgYLUft8vs8ecblDxidw+6GiPFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xc8hmqyyTSAwdfVY+nrqgaHUYin0IIwL5gdZjTRgO7Y=;
	b=bGAbf2Q8ZSWQh3mMJ2ExvAuco8XShqt1x/wQMyic+U5soa1Pe/+i7glzaT11XK5O92Vc
	 aVtTuoYCmeNWdhnbSaTmrB7nskfvdANRJkF2TbUGMxILmtius1xP4cUEivzzvnFFSkBH0
	 sQYmT2fF4BSTY/o0fxZAjXnhnV4+3Y2FJCUiW7VKpO5YIM/tmGTgR8MfJQWFZpvG8TF4X
	 5L607Ykz1t18w0co6G7bkUdFnTSxWHS2n5wD+yn1davzP9tMh+t/VO77EEUnX1Iuy8/dv
	 Hqn4fjDkLbf8/KFccvjxEnQtZno/g9uaXeZboCZPzHerI6clJsZW6i2IndE7dNX7jFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eourzh+j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.47
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com [209.85.217.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED7C606A33C
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 18:57:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ED7C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eourzh+j
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-745497ac8fcso685011137.0
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 10:57:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797620228; cv=none;
        d=google.com; s=arc-20260327;
        b=KqLY2BOU9jv79uje3oWrQIBGgMArc9Z35gXu0UsxW3vp2adZZYR6gg7YDYoXPxVz2R
         RILj28xKJIxbVmed81JTBU2yjx3TNiMVKpXIg6PZ+NG/aAcKiUB/gkXUDi0z+MWqCiK1
         w6tt3H7SDd5DnGGcx1LXRgzxJebu5rRJX7HoSAYxX9fZoUeKjOKMY5nOaIkI13Eo7FQ2
         SM08IDNNQojJ9dbqa0CVYsZAAz4irbtEDMtH5OjGTriVejKkYsAZDr6j6pAK3hi57EMK
         frgzP+I+GVFf3f+gXYqOW5MEVa4EUV20mAa1N3Vut9dJAXhoOEXhDiXLr6mSmlOHvxwu
         gdzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xc8hmqyyTSAwdfVY+nrqgaHUYin0IIwL5gdZjTRgO7Y=;
        fh=0R2GX/rXQIeMgAASXbmwfLUINgfXt5Tv7v5v+3CmYQA=;
        b=nHMsPBmBLgfPwkrZ2wriFKpq90lpWJ15iRr+Y3sG9rewjCQPyGJT7C3dru34df9epI
         a+J3C2VzwdSpfwudwX6W9IHQgpZxJigk8Xknggw7HEf/XXW6cR8Dm51OO7r5o/io6UMs
         6TISfCDpjDz46kxDY8/wnhRBm+aTbs6y7cDkDcDt5eHCTGNnjK4Hop4DU3VaVk42dTGU
         ah1SpSO7ZL9wQ2henfEKy7jKWli0HjZZ3pA6kRc1zITTlXZV0bcminciBM9FjTuzhWvN
         MlmZ6S3nTYRa9GQQdgldamXWxdN/n8T/ZbYFL1tAzI8t9TnoIRHcLybxUJZWDya1rPTS
         d2dQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797620228; x=1798225028; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xc8hmqyyTSAwdfVY+nrqgaHUYin0IIwL5gdZjTRgO7Y=;
        b=Eourzh+jE/oBuJvfnZFmR9oB8ML8HKJ+VaPOm5NzPpH59tJQvxtwXIEbhkNXH/I9b5
         mvfznEWiQpY2BZFhF8IOfRteXookpDGv4M0kPMTKmXGeyiUF3BTZAgHhLdHzjsxJr5Go
         Qao47HMtqmW398cd1lfi7Fw9k05ox9Voh7SoB2idGe7M+4bYDvNecHKoSKQ1rQ49NBJ3
         Y9vzHXqDtgSvWjFsX7xJbEvGi1rP7rs3ZpJV1I4yUqMvJ7gFIB8qaMRTYGON3ru7ESEz
         svY6FrvyoOJRGFBT9+BU3ypeGvpFXIDhTIDkSKTuEhISVUZPNI+1gCxX4GDWzyQxuk8X
         wloA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620228; x=1798225028;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xc8hmqyyTSAwdfVY+nrqgaHUYin0IIwL5gdZjTRgO7Y=;
        b=O10NxFsd9oFeiKIpmfMR0LJibr7m8I82pjK8UMsr2bB5aQq+FZzEZAToQzIXnOMLMF
         WItC7ZcYlQrKBnIXsGqBOHFqTU8AwO3VCG+W/rAgj2FCCpoUbDuXpgS1n7sumpt8rpe8
         phs0pzKJouNGZFZQWj4SovvQrnXPrCKULYMNURsyMHfEHmNRqQzlEF0U6jvjWSNIA9Gp
         odaO2SVBfal4rtXCZMhE/SBdi+eOcxCDPNNithEUaCsa2fZTL7vVNWt/d7iFIZmr+zhO
         82aH55bUCciJtF5Ht/So49h21VHT+AuveT7JVrW3+lwOjYQ2+I/lJcG6E3QchTxjtWzu
         yQLQ==
X-Forwarded-Encrypted: i=1; AL+hErGc4N8hyI8NkpZRRuZaN2qKCnttqRBvLuftTbwDVIgsi2sxI/LSxqpx6DXwZZZtMQh6q5k29i/Dm9k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDOJsNcecT4v/ZaKHaV0ZRH62UhgGpPYUIXhtouZ12Hv52HfFq
	W5E1BFiDQ5T2g6ZhHpLKEQgzUjRBIHuqTbzK2AeY63MaA9Oxic1FXoJECJqN+ND9imMxb9fyPBs
	09tEGDsQSy0m7yVRzqJ4vXMTJdIQEgTo=
X-Gm-Gg: AZFdTZf3H7ror3Dk7b8LX903qRMZfmJS0U1/Oja7aDjfVJjXVkYNQdOltp1cPOSQ09R
	nag0HIy95x+PYDkXHv8Q9jZotId6JjTiG2IeA2sxvoQ7Qw35S/7lD4nBLa7iqXEQxqL/9VOp9Vn
	fIrjEpFxMtxouTnbMnr3yVwDWyFiIcnGap755zE9Ug6jIF/gd/mjr7+lcBSey9yvStYmoLOVOF/
	Xf3oFittgSI7dCnBQ6QBN4UF3nLxs2fo4RDTLum6ZT1WQmGTBvmHcIDVeJTpTvxn/OC4dKW1iNs
	2W8MNPsngADg6X4qa2Oc1nTM6LHgCFXuNhRXbQvVqNpiRKPBKk/M2qqgB8y52x/pM8BVplTONKq
	vdIUvxczwcTehrzkvm1J7Ot+f13RMC5ck560eUnXXaVgb8yPLF6xX/RVmBEmfy/bk2tpqHXmTT7
	3YfzsVIeZzRUyOk7g=
X-Received: by 2002:a05:6102:dd0:b0:7db:1c67:bd41 with SMTP id
 ada2fe7eead31-7dd6c1ea29dmr2970200137.25.1797620228365; Fri, 18 Dec 2026
 10:57:08 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAO=70tRTYb+MT-0Z_67isNB_pcH4kxuFTanaytiAKO=mnej9Zg@mail.gmail.com>
 <87y09mmz0r.fsf@trenco.lwn.net> <CAO=70tSh5+0iECwcrNyxwUJsNCMMVoUDERdpBt5DNsXLbsb+FA@mail.gmail.com>
In-Reply-To: <CAO=70tSh5+0iECwcrNyxwUJsNCMMVoUDERdpBt5DNsXLbsb+FA@mail.gmail.com>
From: Daniel <florindanielflorin2020@gmail.com>
Date: Fri, 18 Dec 2026 20:56:56 +0200
X-Gm-Features: Aa3M54pVr1w_p3FCFuhti20JT55roguPbXmC-oqDmQsRTf8He-2Z4Rs7v7ER6Xs
Message-ID: <CAO=70tROBJxdLCfBdOBWvLabqr3fVRgBxFVqZgQ4U76+9W5z=g@mail.gmail.com>
Subject: Re: [PATCH] docs: proc: Explain how overcommit_kbytes affects CommitLimit
To: Jonathan Corbet <corbet@lwn.net>
Cc: skhan@linuxfoundation.org, rdunlap@infradead.org, 
	linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

should be good

=C3=8En vin., 18 dec. 2026 la 20:56, Daniel
<florindanielflorin2020@gmail.com> a scris:
>
> From: Daniel <whatmanhere@gmail.com>
>
> The /proc/meminfo guide gives administrators only the ratio formula
> for CommitLimit. Setting vm.overcommit_kbytes clears vm.overcommit_ratio,
> so that formula yields just the size of swap.
>
> Document how vm_commit_limit() adds the fixed allowance to total swap
> and compare both settings on the same system.
>
> I reviewed this change. I found the issue, drafted the
> patch and commit message, and checked the example.
> Fixes: 49f0ce5f9232 ("mm: add overcommit_kbytes sysctl variable")
> Signed-off-by: Daniel whatmanhere@gmail.com
> ---
> The arithmetic was checked against mm/util.c and fs/proc/meminfo.c
> for 4, 16 and 64 KiB pages. No documentation build, runtime test or
> checkpatch.pl run was performed.
>
>  Documentation/filesystems/proc.rst | 26 +++++++++++++++-----------
>  1 file changed, 15 insertions(+), 11 deletions(-)
>
> --- a/Documentation/filesystems/proc.rst
> +++ b/Documentation/filesystems/proc.rst
> @@ -1219,23 +1219,27 @@ WritebackTmp
>                Always zero. Previously memory used by FUSE for temporary
>                writeback buffers.
>  CommitLimit
> -              Based on the overcommit ratio ('vm.overcommit_ratio'),
> -              this is the total amount of  memory currently available to
> -              be allocated on the system. This limit is only adhered to
> -              if strict overcommit accounting is enabled (mode 2 in
> -              'vm.overcommit_memory').
> +              The system-wide limit on committed address space. The kern=
el
> +              enforces this limit only in strict overcommit mode
> +              (``vm.overcommit_memory`` set to 2).
>
> -              The CommitLimit is calculated with the following formula::
> +              When ``vm.overcommit_kbytes`` is zero, the kernel uses
> +              ``vm.overcommit_ratio`` to calculate the limit in pages::
>
>                  CommitLimit =3D ([total RAM pages] - [total huge TLB pag=
es]) *
>                                 overcommit_ratio / 100 + [total swap page=
s]
>
> -              For example, on a system with 1G of physical RAM and 7G
> -              of swap with a `vm.overcommit_ratio` of 30 it would
> -              yield a CommitLimit of 7.3G.
> +              A nonzero ``vm.overcommit_kbytes`` replaces the percentage=
 of
> +              RAM with a fixed amount in KiB. The kernel rounds this amo=
unt
> +              down to whole pages before adding the total swap space.
> +
> +              For example, take a system with 8 GiB of RAM (including 2 =
GiB
> +              allocated to HugeTLB) and 1 GiB of swap. With
> +              ``vm.overcommit_ratio`` set to 50, the limit is 4 GiB.
> +              Setting ``vm.overcommit_kbytes`` to 2097152 (2 GiB) change=
s
> +              the limit to 3 GiB.
>
> -              For more details, see the memory overcommit documentation
> -              in mm/overcommit-accounting.
> +              See Documentation/mm/overcommit-accounting.rst.
>  Committed_AS
>                The amount of memory presently allocated on the system.
>                The committed memory is a sum of all of the memory which
>
> base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
>
> =C3=8En vin., 18 dec. 2026 la 16:41, Jonathan Corbet <corbet@lwn.net> a s=
cris:
> >
> > Daniel <florindanielflorin2020@gmail.com> writes:
> >
> > > The /proc/meminfo guide gives administrators only the ratio formula
> > > for CommitLimit. Setting vm.overcommit_kbytes clears vm.overcommit_ra=
tio,
> > > so that formula yields just the size of swap.
> > >
> > > Document how vm_commit_limit() adds the fixed allowance to total swap
> > > and compare both settings on the same system.
> > >
> > > I reviewed this change. I found the issue, drafted the
> > > patch and commit message, and checked the example.
> > > Fixes: 49f0ce5f9232 ("mm: add overcommit_kbytes sysctl variable")
> >
> > You did not provide a Signed-off-by line, though.
> >
> > jon
