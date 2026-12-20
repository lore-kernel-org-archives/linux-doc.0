Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797776610;
	b=ZxBh0myR8GofTnLCe3v5L9Gk3mgZcbm8LdnI+ff8ctQcZkt2v8MaAX7ov7d0+tZHP9fT
	 Nhc4g5tmYD51MhFeRY4tTDT85r661iep1qKUx/J/4Ke/MRu6fMTxhYF7oA5UYRv25D7zw
	 8WnThTg7cwfDSC7aH4/HMjvstazmoz4y9me/RLs128EDCjldfZAt5d6Djhi3xw+FLC/GF
	 4c4NG481M+nmwQYitncq5ZG7gT4YMjHseFsgXsF8SPQ4RuzqPKw4EvzwkkYHWVdgqBRZy
	 5ip0+vEFtia6BUUuJ5eLP9Odx4TjLhy//FVy5TJ/dOLDHrlgUzoxA9fSCfLMMsTPKeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797776610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=b47dfIYalzIywrmCfIu9dy07Ub8WPubZREUCoUT1A4I=;
	b=0DOwpewotHVdd37CzzM6LPzAoOd9vl25ET7y5kfOGvf44pmZZNrs2rxPedG8PBnBJHtJ
	 xWMha+U3OrA51ZpK/ip+x1NabYLQatXiCPGYFQIi2zO0cBC2b6+rLoVamGRJkDdA3bq3m
	 P1JoDCxyMa+46eHxKud606AABiSe5JHYig9BWaBVX/M5gdWDXHz3jSKngkUuYMAU4KvRr
	 c+EQh7RyEUa4TvR3dpTAiNgHEpwMrJ/sUnenBoJrBELanSgDCNZuTZkjvGfRwDyg11gIY
	 kfYdFulmq1D/TB19qiTBmLtyWjDhCBHwTmuXIrc9/kmomAkjIYbEFGvp3B+Z+sKCaXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tS2A9qRo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50951606A325
	for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 14:23:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50951606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tS2A9qRo
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-9215934a14cso41415016d6.0
        for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 06:23:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797776609; cv=none;
        d=google.com; s=arc-20260327;
        b=FRXTcaBhRcpGXdcWlDE8AoL1F3u5mpF9wYDK+e5qZB5JeZxV2T/iq5BG/NGzVx0SMA
         6Rk3MApCUEIQLmiJ2nCGrSA174g1wNpuHXpCT/jvhlvP1Bql0cVnvoCXPt+i0nKja+j9
         /DaCCc5g8fgxCb/Yzhab2P13GuplSYy06BygQoQ2S1gAlU4+GTisUX8hWlqDpfSsoOT6
         fQ9zGyoTHH00IuQhZMuy3DtvnA+63vheFOPY27c9Jil4ZfTJIEEt3M8rSafg+iuA3+yE
         uIJCxxPfdEVv6rcOkE/hhYKRFYEkN18mHI1f25FsuNUsuqdKD2TJdF8qh0LM2B2zfvmk
         7Ffw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=b47dfIYalzIywrmCfIu9dy07Ub8WPubZREUCoUT1A4I=;
        fh=dFdaTU8bUNWZu8/A7cYK4dwHi+eI5JRv7+WMb/YtFDg=;
        b=bfEpcP6z+UBfV7WwVTZfm+auJ5/ZKefmHlbDJR1w78fbgqWCxntowGsdBjtaiiBY5r
         x361DAmXl85ggchcgw2VgbSm3qI2QG2tYx9/yW2wvUhuR0eKo5RImNDIFH+ZnIg/XTq3
         MlbO7roB+Rmje67gRF2q4OGhC56mXQ3T1y8UWSsPwZQFxbPzPwmONaBoe1yKoXFnsJdE
         x4/sCVpzkVEBqvZPfdWTs8jdVi/oTtXbWpk5hlBceCxJm0PrYxbY23AT4+ObPec7pVxn
         gVTCSyrEwJ3BQtLwaf37m2v+56gcUcc4WG6w9rMOehMgZHcaCSG9rADREavkClu3nNmc
         Blew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797776609; x=1798381409; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b47dfIYalzIywrmCfIu9dy07Ub8WPubZREUCoUT1A4I=;
        b=tS2A9qRo2SBu0YHbarlvC2tQdOS9ECNOanJiHr1rUdQte1e7meUnfaYF+ATV7PhvlT
         5cRq5SC7ffHVGywYTUDfDUdF3EVXJfNMvS0EypgM7ghIEP9By00gY5PDBWz05tHQLT4c
         +WwCeS8UYu7ZX9NGs137Ok18oHZy+T5H3FGjqBtHpXDxHyM9caInFN8kS9JQdMoQkeNM
         yrwpvZcZHCYPuamkX1fgX0qZhVkaTIpARNJ+Js91ac5n/2CTH5fILX/98fKBMLuMNvbj
         pjAxvqn5pfRUJANJ+8GQvBGAT5rVAlw3ZiM8V4tmIBN6iGfxzjHUX4qMr8KDWAkCR0LL
         JO/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797776609; x=1798381409;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b47dfIYalzIywrmCfIu9dy07Ub8WPubZREUCoUT1A4I=;
        b=x1pCqQoU9x8UbhViP8phWs7aTDtxEU6Mbh71tnMHCXry9U6t+GAX61UIb9zsLSQG4c
         PzDfhEQcG+E7F6Be0JQG27za98Pfi6nmXlwOjILuaRcHV2N66O/fkN5RPJKj9H16rMpq
         ptRYlv2vdWgzIRHMWaDuRIApzd/EtGqJIEyk1CdvnsuzvYX3p1/13mjMBikClN0cv/tL
         M/4je38WbVESHbii0z8NTehU8IUePiIHuRXT5mxdlB87kfa5GTl7VEaptsjM2N2WDbk6
         xdMF2iRWewOm9ir6lQH9Pdl2ZkmDPr5ublzGNg+Fs2mKOvRxRXxBKS+Kae9PGSl2xgdE
         Bprg==
X-Forwarded-Encrypted: i=1; AL+hErF+/gWVWle6x0yaw6iKPReoFqtpv+V8T2qLzHBcCZ9+GS7rb3Wpm3Nn+qGVR3GV20S3l1+4ZDT6W90=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0Fm9YBF2d5XmSyoXf4iHprdMSPeUD7b6wDaUy5aRTy77dpSuI
	0/jA52Rrex8qNW2ee8O7KJUMnl3P/DMymUxXJ+av/TyKobdszuACd2iAE2r5BsXa/72CKtpBKpi
	msqDgg74U/HvIHtrGwkYfdtw7DNbVC1dEznCT+AM=
X-Gm-Gg: AZFdTZeCNO8V4J4Zs8640i7nDggcbqeFvu/v1fq2CO/2oMYuQtUXZK4GjUe1izD8niP
	qJKSNDPkb46zuioeAy/4QqmuWlPZPLbliXhcHCc0bQRzgOvLlEw1L+aFaZtHHx76/9RBkz/J6js
	vE/5BYujwE0aqlvXvb+JTJgGHKxl8BtWQJeJv3VWi1ps9b0PuIiA3W8ccasDHKXiZPL6nbfNHOt
	rN8E7POzVkkh/pPF4MYXET1z3Bry6Yn/uoz+RXSOQnAOYmbtXOtdq3KZeA2rASjzMMRfkOv41d2
	qZzpRG1mEjhsnDNg6SRId/2ivfdLIP3dPLwNhbEmAkHxGHbb9E52jtV/8FYrPyNukDH9tORMPLL
	pj5SFe5VJe/K67+lG9VicxRKftgeT3SRvLVoJzOO3oVUcf22H8hxsSSBZ1GuEgC2jxrydCpyRrc
	aeTA1d0Yzolj02oqHa6bONoKDRQE3tab81X+k20mtw67lm07cYUh5YdsWLVGQMQyuJvGBXql/Nk
	CufHO9ERyDK2+A/DuN37mo6z/ASXZiPxIs8y6J3/8evnyodNolPPxiA10+O7YDJf+M0oSByxaj4
	NLVQ6HA/RuAgfJgwQ4bi
X-Received: by 2002:a05:6214:5f12:b0:924:693d:4e50 with SMTP id
 6a1803df08f44-9246eb937damr76567476d6.16.1797776609259; Sun, 20 Dec 2026
 06:23:29 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217031405.39730-1-lucasadramalho@gmail.com> <20261217031405.39730-2-lucasadramalho@gmail.com>
In-Reply-To: <20261217031405.39730-2-lucasadramalho@gmail.com>
From: Daniel Pereira <danielmaraboo@gmail.com>
Date: Sun, 20 Dec 2026 11:23:17 -0300
X-Gm-Features: Aa3M54o1G8rrkfy8KMNFeESE1C7qAasZtV4LlqMyf8J1-XG05ctpBL48nHmwFhU
Message-ID: <CAMAsx6cAzRaY1xU+PWq1KC6+xkrZa3NaFEGBe_D-a=fudUU2Gg@mail.gmail.com>
Subject: Re: [PATCH 1/3] docs: translations: pt_BR: wrap long lines at 80 columns
To: lucasadramalho@gmail.com
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Em qui., 17 de dez. de 2026 =C3=A0s 00:14, Lucas Adryell Ramalho
<lucasadramalho@gmail.com> escreveu:
>
Hi Lucas,

> +++ b/Documentation/translations/pt_BR/admin-guide/bootconfig.rst
> - [bootconfig params][cmdline params] -- [bootconfig init params][cmdline=
 init params]
[...]
> + [bootconfig params][cmdline params] -- [bootconfig init params][cmdline=
 init
> + params]

Why wrap this one? It is a single line in the English text, and now it
is split in the middle of "[cmdline init params]".

> +++ b/Documentation/translations/pt_BR/admin-guide/perf-security.rst
> -  uid=3D1003(capsh_test) gid=3D1004(capsh_test) groups=3D1004(capsh_test=
),1000(perf_users) context=3Dunconfined_u:unconfined_r:unconfined_t:s0-s0:c=
0.c1023
> +  uid=3D1003(capsh_test) gid=3D1004(capsh_test)
> +  groups=3D1004(capsh_test),1000(perf_users)
> +  context=3Dunconfined_u:unconfined_r:unconfined_t:s0-s0:c0.c1023

Same here: this is the output of "id", which prints a single line.

> +++ b/Documentation/translations/pt_BR/process/maintainer-tip.rst
> -    x86/intel_rdt/mbm: Corrigir o manipulador de overflow do MBM durante=
 hotplug de CPU
> +    x86/intel_rdt/mbm: Corrigir o manipulador de overflow do MBM durante=
 hotplug
> +    de CPU

This is an example of a commit subject, which must be a single line.

Thanks,
Daniel
