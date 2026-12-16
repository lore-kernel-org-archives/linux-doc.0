Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797430636;
	b=JZrS5GBYSXABU/sS9vr3SC6xC5K9NTmP1ILl/AH9rgl6bbThJGK4+a6aEg8B70IMzKkA
	 zlQAtnbi5XUaG3dohGPG6A7Wj4ebuvQe9WRxFnkDiOQUniAqSDzE3IveCdXibzzqZIfAy
	 W9iyr/kaqi+1P3d6fF7A7L94iUXSWdpMbG/Pyu05l+URjU3eRmpl9M2wqoWnd3PWOPqTZ
	 6ygP25vzK9wJFIldWXBBzQJ3VCegdWm8aThw6VbISLMs1vPqNEeVO/3wv/6pcVs0MEQq7
	 bZr+ewbvbGag1pGMZ0inZyyrNyXhFWQiT+qoJCKXvrBHv3HrMFtt9aISOdd/UqxtLdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=gxW1wDXHMtreWNpuXkY0QCPS85O4tcKGDXnTtYArlms=;
	b=30L0gFWK9q9ovZmfFFBpRtQ1JfCHLSejBMFXNaNP4g8XdvYM/t6DmmQMkppAm6a0VCae
	 PBFWBXQeDs3ZBLpRyKW8SphGO+/DtcPZu3tNbUqFpAASK9MmiT0hxI6MKX8WRRvBpB/gh
	 z7Vv7hUXNmEIZNVOW8xIzAlHYVz8FHZrjffYhaKewtxGFpBFh/z5xUBxbiazDLWp1PPsk
	 SFB8rXYt1iow6oWt+WFpOCz90cUr/0wtdsFZnx33dpxH1+fkeDQwVCYybN66v76rVwE8p
	 QUy6xTmvwrnWbEEg4eewTHQthYXk4TCswY6zGPsT0FO6DJp5e5FrHSN7xKoK0r9MjDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LirHGdmJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B225606A320
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 14:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B225606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LirHGdmJ
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso85939a12.1
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 06:17:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797430635; cv=none;
        d=google.com; s=arc-20260327;
        b=BAkB92Ar6VyJnEUh6gD/Q8kImBD+5iWIIow7mSMSIFwz6jdsMj4oj8ugTm68uVsvZL
         vZfX3wo+lzdZy27yq4FYM6pgBzkybXLwE6F8KtyKQdsxC3Qx99VaWPXUWxE3qLtCO2/W
         BiPv7VbAM2pD/uAoOTl3QKHcTdvCT0jHxNDdLK47TaNDSHQG6wzZ2G/q1aoocaQE95Qy
         NCWCkcreHcaLflF/+RFJEc7fI0vtJ+IY97gQR7w9U0jYDgwyq6Fubvo6F2b05mLGTE6B
         rv7DM6Kf+Cp5QS35OxxsESuYiKsB1Z9qU2yZ1aEQqeY7V0geHv0ih0cqXswcEGLgczus
         WuBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=gxW1wDXHMtreWNpuXkY0QCPS85O4tcKGDXnTtYArlms=;
        fh=tviMqoqiCedTtrIPViqtghA3IhGDct2Rl+zSeFFHtOs=;
        b=YOvSGZMGz5DQeLyIfshCIDAsiDfni8cHQLPN/qUNU2lyzcqITCY+0ZozsD8uqpLpKl
         gWHGODpT2jZRT6flzfMiC03R/niuCFI6UVIr45yKBiflMxc1eqcxDmgD0r3CwoRDoffQ
         4iviOKxH1o+noDTt/Z29Qpc4PBvTjju1fF70wgPZ3kUCkSuvtt+IfY4BQp5XPBKMDuXq
         0hLLiA2tEfERkw8tdVYb0d+jghCbXWCS8LXKlFs5Zv4XUek8/6hy5Qa7FOuhrQUE4X06
         ckQiJpX6Th/kpf0Gk9hwPtnFZRZtSBy5EXVJVKd2BGfN1uOhhtobaBOT7xmTsdh7CQEB
         vl7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797430635; x=1798035435; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gxW1wDXHMtreWNpuXkY0QCPS85O4tcKGDXnTtYArlms=;
        b=LirHGdmJtDIX/tvgBPbVrGnMDysG5lqy3+yiSI3YStVrRGl5l70o9flb5Rbq3XKDgo
         CcvCMrYwsKgkovH5lI5ipqSTFTIqJWULNaPMmhP8Xa6KNOwGcEL6s0NCV6ncTuekOmrc
         r7C8DGKWLHUxKPE4THgOJNlikqvV7ST33i/OA66a00RPu7ZFmf2A8jUiQHj9qXb6wa+4
         7FHsEJs0go1+Noe+F8YbKHrOA5OYbc+bX2IDlVfpn+kcKcRefXsagKJLDzG5kXxlQ4GL
         c8wd9kyUIl3ZDqe7LJ2DDueOvb6iQuxXr6/bIkT3/Yi7jngTsJdFvyChUbplXF1XcG1f
         wrig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430635; x=1798035435;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gxW1wDXHMtreWNpuXkY0QCPS85O4tcKGDXnTtYArlms=;
        b=h+XbLKN0Tz0E/DCifXQaHnh0hP69Kq3o1TPeZapDCtICBbrhpRMEqwcT5YhQJ3uhzi
         nz+fio6Ryhnf/Ti0F23e24xUQ1liyYcLVFPq1Oz5M01e7gB9AGajTRXCBl18kH/g4zQ/
         1uYzKnFagaD8rrfi2KOI+bF2gop8ugp6eM4TuLtgDGxY4RWVx01dPKWpaLDV7XVaFU2V
         eurw3i/RNUNy8AJ8G55uOepn9upoqK3mdy+i7DiHzjcaVWKLWhqo69+Y/keByYOX/EM8
         GWZ+Bu3jG8Ze6K2g1PrhTZvl7eBCjrqvVUKKD5c1nrgAfAUUPcJ5mV8A4wHlgb9lh2TY
         EtiQ==
X-Forwarded-Encrypted: i=1; AL+hErH3Hup4mWkBGZrY/uZRv6JjMHNdTijBPjOIoT6BG7Pf3KGARzaAusz9QZ46Ibci+UdbEOjVvkREZ0I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFITgpoOI0jo/eYRM6/CwNYAQx8x1TAPgpkQuflrPox4iCmmu0x
	UdqwFNgrz/fUqL2U8sJ7d9CVntylAVSoeyHQRm5QjBcdLYqtPNqEgeANOb9oV5w04mJfljK4DYU
	cZVE9ydzKpODj9b5IsYtodCRUCZvuLYEkxCj3
X-Gm-Gg: AZFdTZfMo0HdRXRaVxo7BbQFNQpVlu6xbNZSCsSEsOVnUwxXSBXmFGffFgP57aGKgoG
	UJLtzwVR9+TyA5zXPgC16E2pm7OyvAqrIZjAJUVAPq3lvu2J7ghj3pfhtc+uRYIdKytR7XKBowx
	sCscT03/7Jj5iehJtuBM++nY8kUdpcPTgA4aI7j9yOIwPBuEq/nV6dYOiX0kL5nsdiAINtvIsrX
	OFGPnU/XW0u+JWgzat0wAtsotzOvDZYwWAlaZu1YD5nA0kuW53ufu4ErQw0TUv+rMK8/bz1wGBM
	gzRf4zfDh0yES+0ertjAM6vs1GlTX+rB8hm9WDlOflXiE8lgwJiZX4iADesg8yltDDzq8DfvbmK
	WB8aV59vP2b+hRtSCiE+Vet4IcTIsW68VCzEP0HZE09/TfyfwfG2dIDRrh1eryCV1CiudPPYPpI
	5Q6Dw=
X-Received: by 2002:a05:6402:21c6:b0:6bd:2fdd:4d32 with SMTP id
 4fb4d7f45d1cf-6ca8fc066demr129452a12.1.1797430634790; Wed, 16 Dec 2026
 06:17:14 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215221920.147435-1-killallthehumans@gmail.com>
 <3b82aae9-2fec-4816-84e7-2d16895d58fc@roeck-us.net> <CAMXKxQA6Qq2YeeXsyGm7Z+V0=vuvcy0NSk1f5U=xACg3xeXcMA@mail.gmail.com>
 <b75f7ec5-3576-4c54-a6fe-2b3b681f2dd1@roeck-us.net>
In-Reply-To: <b75f7ec5-3576-4c54-a6fe-2b3b681f2dd1@roeck-us.net>
From: Darren Horrocks <killallthehumans@gmail.com>
Date: Wed, 16 Dec 2026 14:17:03 +0000
X-Gm-Features: Aa3M54oJgeMWOvUtQhe9in2o6nMnzngOEoTtP5nJEGxFWEmm1C9sjs0YswrRVq4
Message-ID: <CAMXKxQARaqeQdTBH+VOiexPMok2xpY=_OThBtm38WawsysxzWw@mail.gmail.com>
Subject: Re: [PATCH] hwmon: (nct6683) Add fan control for MSI boards with NCT6687D
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Sorry, i wasnt aware that section meant that i needed to use my legal
name. I will resubmit the corrected version shortly

On Wed, 16 Dec 2026 at 14:14, Guenter Roeck <linux@roeck-us.net> wrote:
>
> On 12/16/26 00:17, Darren Horrocks wrote:
> > I am a real person?
> >
>
> Oh, please. "bizzehdee" isn't. If you had signed your patch with
> "Darren Horrocks", there would have been no issue, because then I could
> at least assume that this is a "known identity" as asked for in
> Documentation/process/submitting-patches.rst.
>
> Guenter
>
