Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797596148;
	b=0Fs7WiTGep8pvWe9j5/ucvPI4MkW7IfHLaJ52JwjI7nSaJk2IJ9f9Lyb6nTisCtxsyZO
	 88uplrug+hrrnYjGXUp0LnbfcroNoPuC4o33SVreRhK3Xgq9ZHmgl6CiO4Sut8KxqMnj9
	 RU4VkaHFgU6nrZlUSaDu1ackdX3pSNtJ0qHDbjfXETiE8BVcrqaG710wOgIE2uHqeIg9O
	 /xjU3VfvGSt4poq33hCNkozv1hRXFPsDEoFtsuYiIMFezehhxfbk/Og8vJsnag0FOl7Wj
	 Sf6GaeMSIjWzRknKD+MtJwe7BGaLL0Y/wHbZHoxA5lNtkssUSIfLb/8QXWWQipUMq0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uRBU+l7VCKeukn4DdmscZNJ5e3NSAjpwlJ2ROitt54Q=;
	b=A16XS7c2tNaF1ZuDEfA3vW+Xkbqf+Yl1jiWIhAeP8gYZ3WT966VTlDRkEm33AhXD2dDG
	 H/wxFbVtBHLeeIo24fOmeXGJN5n7zC7+J4dbtxyq3EeTwY8uFInjHaqMDbebv9ZttqVLd
	 obRgnSwTSxo6TiMEpRBtJkdpwb8gqMJ/9/l7UCNEWyA6c3EuxTmU7ELVwhfnAwgYsjsmc
	 B91tIQRolIq+USDtHweyqTSbz7XW7mFvo7tkAODDDBlMeWo8v9VclC0qsFQ34Ue7ODEDH
	 G5C9hhnNrntSsXynpJa5z1WufhjvKzIeMDltJhnQFI1IcwxwmbVpvJdCSkiBgnkQ41A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pddO9SgK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.51
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F3CC606A32F
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 12:15:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F3CC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pddO9SgK
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-7db135ccd09so973413137.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 04:15:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797596147; cv=none;
        d=google.com; s=arc-20260327;
        b=GIhDuWRJZeWCXK1rvAzv03KVPfJuQ36ZKSu8ICXUhJbC0ugXncpjqvBPH1qzhYFLm2
         hsCRXurzVT1sNRxNxHTnKlY1FdaJTNssqGRaqmCfo3Fc7nLTeRYq7Ol9ZhQV/p/XFkct
         46klLsSYBBpo+IYdnHFaKaL4UxtJWnvlDtAlcLqs28+TGA+BA9tVri/4DlkxDRxTcmTg
         qyPuSm0EYF0TBPoGTyXvV+hQbni0UEUMg+C0dDOSss/EFBaQauHXFcp5z+YTF7pbIsdX
         1czGtc/CwBVGMB1egbsi1kb9vqRgxVpoNmYjtHRujNYuDo21gRwFPbBv/ySZZk7BmXGL
         SmNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uRBU+l7VCKeukn4DdmscZNJ5e3NSAjpwlJ2ROitt54Q=;
        fh=B62Kl455ZnM3BrTMJqfAraNB7FgBmRBa1NH4iRujvy0=;
        b=ePunjjIre0t0TR703uIyyG/VhKI4XrLU8Eot7dxAvk3FvbJqB4j7dJGZaMqApHkg07
         nsFsC5oknO7ryVkzkgbP/qJ+0JZ+Z74M6GyEgiHY0y2N0hUA6iQmEZirVt9IrnZ3rbOD
         bqKtH5kmxjMZ6qyBCsc8+83tRt55N6LwGCoBYQYU0DPD3YQCoBxxy0wB+VUoMVHCiEwC
         19AEw5ZpbZ1w5AzkCv33LIoUVFXajmhqH7DhHjiD6VYZIbNSTrRcWB6ABu9jgPH7N3Fw
         Qm2WHNqnJUF8wlRH26ADjZV23tQ7eOJUA3Iv/RhRq99MJVdBTm5OpgGnK3zs0YNQ47eh
         bD5A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797596147; x=1798200947; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uRBU+l7VCKeukn4DdmscZNJ5e3NSAjpwlJ2ROitt54Q=;
        b=pddO9SgKSErX12NDoMtopGQAPLLY3NOCYaDzLtd4kz0OI2CbGwjWIYoFgKOFZBAYJB
         xlvk241CmNfDPBZKwd52ns+uZEDTcuoLyvNR7FCihT25L7K4fO7qBXsp06j+eSFtVilC
         vWY72M+1T7Urb5DGioNSlSFmnW8OT+kn62xXMRV+WbxGXkaMQApuebOUba4lmL7m7+Jv
         gfIsj035ejoDD1AAeb+uJ951pVcnPNqPMvAH3UCfVfjg8W1Hxw09hEaODFzyIYZl3k7Y
         uUM5KubFwCYhJ1GEMk8+I+oLd9M5Z/RzKTuB5nZCS1ejAyG61yEErzWCpDKTwkNVeuer
         K1hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596147; x=1798200947;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uRBU+l7VCKeukn4DdmscZNJ5e3NSAjpwlJ2ROitt54Q=;
        b=FYS7qfWj3R29W+ocZY1Z7uKwKtRe1zRBZ0YbcFFm+3XG18gF08nvhcXTEnENC0+yk9
         H3PFkTm66N5Y1I1p6ez6VvJvi9nAT8vpmWc2BZ4B5ACDRgKriQnAAOOAR1KHCRUpRAo5
         0MDyUY3L0LjOlxcsg3UqOPejUviPQocN8JP2UlZONp0DRGMR0z59w3L9FfmIB7cxmYUZ
         Qw6oCupz6GJoBdimdOtf4xfvq3P+4tKbw7EzFLOcHOd5ELbj2GSxJ/mpdIiaRyd3FfBr
         GCCCor9AZ20hB/HvgAiDSW++ofY2cYsQRpvMnd67nicnOKYRhhpqQA5V1BwrfhsxkPIa
         Oflw==
X-Forwarded-Encrypted: i=1; AL+hErFk7bPFa+daC39JqU3VzvYBplvBMbldb6Kug1+QZB6yBDb7ul30YKzcYlCoJKosUpGydyLH9FcIr5w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnJRiVLEIsc6JuPPOyBwR6JtOj2sK73CS5pRiGSIfd789yMVjL
	Ff6NBTFCUVCNskKgWHQO3Xu2YVwlKa3PAFmR6yFV3KIn/LS4n8uS/xT/rOGWcJijePcwhODCNxI
	bUPSRPZiMQ8yVc0PD6tdWWDFKLQ4HnkU=
X-Gm-Gg: AZFdTZfoKyUGfFiNjCYfNt+zQ3DaCSo+MVv+jUgdSF2bEn+TwnoqUJnhCuKAPCRtun2
	w/qjMyPnEk9PRagQBNkvN1d8tQThT3Jk6JvKSiNmrY+lnHjqkVXIXjM3tJefv0PqIlQMgMuJwjL
	J4huU4KOsUIIBsetz0vjp9CDPRydijsVDgCg6wAVUlMAWv9CPY4UHJSwc3mAGekGi1x8yYNe6yJ
	iPPB47uPGqwfnKSkww/tbEZeWtyAzH7ljjfgB/8K1Dj5K60P49W0QuHJlR9Dip9ADeW7HFL22Gg
	NMm/pFlLvJwZ++l28ofH/Y41/vvfwkA/6UBoxtBf4TS5xEnx2KGEFno9iz19k/7mSJV2Vi5iIH8
	mZ3TGguEhhdS/tDSOCqoqPg4R+M86AOlqKb8WU0xVIw3EXQonRsOxSWkSayr8/pAGZAjWNmOJJ9
	V73divqat4rb14q74=
X-Received: by 2002:a05:6102:2d09:b0:7dd:7bb0:7e01 with SMTP id
 ada2fe7eead31-7dd7d0fb7b4mr646457137.23.1797596146923; Fri, 18 Dec 2026
 04:15:46 -0800 (PST)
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
In-Reply-To: <CAO=70tRTYb+MT-0Z_67isNB_pcH4kxuFTanaytiAKO=mnej9Zg@mail.gmail.com>
From: Daniel <florindanielflorin2020@gmail.com>
Date: Fri, 18 Dec 2026 14:15:34 +0200
X-Gm-Features: Aa3M54oJg4DqyIoNqRvQ7lSm1sDh1gSw-VumPfkemdByKIYQXqKPufON1S1V-_8
Message-ID: <CAO=70tTbK2ygoshBUHwyKgTWosdvgdmw4jPsNuzO5Nh+wuosnA@mail.gmail.com>
Subject: Re: [PATCH] docs: proc: Explain how overcommit_kbytes affects CommitLimit
To: "corbet@lwn.net" <corbet@lwn.net>
Cc: skhan@linuxfoundation.org, rdunlap@infradead.org, 
	linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

From: virtualtable email: whatmanhere@gmail.com (main for github)
https://github.com/virtualtable

=C3=8En vin., 18 dec. 2026 la 14:09, Daniel
<florindanielflorin2020@gmail.com> a scris:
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
