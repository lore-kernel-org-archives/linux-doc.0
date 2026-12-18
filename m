Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797598184;
	b=0U3zh5kRSVp56bq/Q5Et0gUv8nTbjOKzlt4D0vvjH2P4++D5nrUga5VyDbP+Ht1/L3Wt
	 MzirOD68OJw0ZTs3FqWUAWIdXRU16XQmR74+XCtMG5UdYR8KpW0jFMZtAAgSTOohTXK0t
	 7x0S2Xbz4P7d8wvvRz6BKQok418rsEEnFmQKHxweJ74cT6/D3Asn5b45ijZ+m1OCzNNOz
	 N7s0hYIQiSoUipE4NlrdNHcasPRuPgsgGTXqhZ+7PtTKTaxzbT3tU1zwxhH7LRSWtyiSm
	 FAWhGf09s2VevmTtB0FGCUoX6CzEQN50lJ7/kbprMucmT2HJnpCgnXW56NBzssuL7Fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=wv5RSY6TdjgVaw1lwomnDtldTLd/kfymRjFeEpabn+Y=;
	b=F9V20mRWDO7ffQQnpwledRux0/BevETmeo10cvBINVJwbBgiQ69hdAgpAKCBHywyINmC
	 HFkyOUTLkQGbXoevwhdRujAm/d3kuCjJ1XTuewJBVedme7mQRzUqgNFYtxJLc3lmuY1J0
	 fo4Z4nPqoFaoyoEMf0iaOIILhI2Mpx9wPKcuAwxZjE/QEO6KdekcRCWu2f5WNT32FT2Ov
	 aGznx0Tvc3V7Ywb8nBIKZi+aBHeUpH2eLSFlpCmWlyR/S7M/kTh40It55vJcAtoVnwJXW
	 Gp1V3pud/GnhpaYCSoXc3npTuaYYUVc/EtajsCmVAv1Umv7Sn7cQu2YkjFK4MRJouIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pp034pkV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D969606A6B4
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 12:49:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D969606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pp034pkV
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67ea52372f7so570583d50.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 04:49:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797598183; cv=none;
        d=google.com; s=arc-20260327;
        b=h/zSpnUUfktyztUD6/t4qch/yDtepYcJiSNV0lHIulqQcusnCGwGJTONu9i73HYJjM
         DmTJQaoXwYzpoqbPjfWgIjhvAJIfB9cxRn8AiCP2kooknFX0DdYFExFcqKcKHwYYKhS+
         Oll6nwZsiHhrYayU0u/YjrcezKmH9lJE936OKKocGjbjv23IWiS7MnQKSm33+ID88OB+
         OoevbrRaYss/yigB3vocx7TdhIaDYTrnS6gj5QmrcKgZ0ZahkvfBdLYCPG0HTZTOo/40
         PTXtusjAipEwQmXwsOXlXvVZ9ichhbdZZxZLS+KdhHEy22EXa7gV6p1ouwjCSrVFQkxy
         PI9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=wv5RSY6TdjgVaw1lwomnDtldTLd/kfymRjFeEpabn+Y=;
        fh=0cFxY73bDCQvjH+VD+NMiJgLEu8j1jUq3HwepBb6+f0=;
        b=UBoAsoglY/DPKjXli69pKWnlYPRFymoRS5iNRqxV13UmPzKl11DWf03d1gPjbQ7Fk/
         LJkRa/LTus2akciDJnU1YY4fuhlTwGDSlM4R66lr8zAKF55cmGCCU/AKhtV5zusiX+wn
         LOgapJhs/NHlmVYb/Mpte67X1nmdR2eNLMWvHqDhhW5zO5WLNONRTxuIglaZ1Wxe6XOx
         cDbNoCkBAcYCrus+N47isDxMqFbjIrS62NU8ectbRElFWsx13iCgzSdd+nWUOEfHGK5I
         4WIsmBE30wjaLbGTKl+uZH6GR9aQSv0TvzeWQpwgwtaA0/gmAPb5wFmqvHOC0H/u83Gi
         jjnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797598183; x=1798202983; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wv5RSY6TdjgVaw1lwomnDtldTLd/kfymRjFeEpabn+Y=;
        b=pp034pkVK8Dyen1qWmdleDR3sTHyUcW8YUK1XlKJvz3pnm3V3SxsYE9zu8OLdQ5bgF
         PEESHq4+uQp/qzaQOJwu7JHlcfq4GOWJqDv+8F//Pr4CpOjLSevraBkBEk1vicR5U7PJ
         5ALdnMEa6OLvIMrKXj55zVQBfX1UJ4tYn+UESH2lWGoMN504OOE0JK4WFnx6QT0dEPMW
         cpIA+4rYPFHWdzC809PHCNPx0IezjHEStmMex50ZeyjmXSEf9GTO+0qmB+90nsmosrVE
         AClAMbb3GCSeO8Oo54l3DjuOS9fFaPTEZaZ2Fcu57k3L/ZVgpCqXccXmovJbNwVMgRsE
         5t+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598183; x=1798202983;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wv5RSY6TdjgVaw1lwomnDtldTLd/kfymRjFeEpabn+Y=;
        b=UXcbiSi8gJcMc/L1nZfUmw9HLKGngJIJ+SpGmgMad5sIXww+CqUh1WJEo4r9t9e6nK
         FzS25dSWXTyEK6OLQot/4wkHRnAAqSV0FhcsxJX1NKKiWPZdAx5cp/hRvzPQZVuabYXV
         dsfoaRxGtckFY2pT2HFg3tgVLdGNXE+V2jUKS37rwcshy9i+M2cWlsJcz81o7g8wu2dT
         zcK2WmKL65DNy7yxJ15TCnWzTmSyiJZ0NuM/4qMVQWkSqXqx2BWO/r1DuOGW+Mo6SHm9
         VhlNYA/cjQRMwNQMFdAuxdYnw/udY9vA8QFE9170NEGG5LHBI/Ut8ZVbkSemMA1M6Ukd
         rRQg==
X-Forwarded-Encrypted: i=1; AL+hErE4vsnFAnUmDJMRE53HPYkImwnUtmZ1yXaR+KG3e/nZktIl+qLEh2Je0gG9SeshqlRTSGCTbh32NiA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvoET2FUnB/XOa8IE5LAeyGCHmC916gXfqMsEr1iajWTglqXgE
	vbkjI0OgazK2Gjs/yVmykvpIGrTBwllJt2MYWNt8eqCGLstWPbPA7BMw7ttlivZUJ8Zb1HnpYW0
	hhmBdYmrGbJNw52wzpPOVCwLhoAq6ZPo=
X-Gm-Gg: AZFdTZck4iLjSAr6OpHynTPFd/OIL4iAcSq12HOc80wTNQ1k3/LbhM9OgZwXSI5Ryn3
	tksGIHrEWycAQwDwPU5CXlj8xxzegTo6UoPZzdVNIDhXtdttIhOUz8Gjiuvu0G2zPG5PxjX3u7o
	+P0Ka+mdhPgcejwYOeOzfctO3WT7MxzRkuIUbHsraHs9JMD77oamsXwrxfoKHzf5zzRf8AMiQYL
	dW2Mn5L0Yh/YLb+prolOIPaVMzrG5zzcPiZmdcMaCW3mkPCtAz3xbs4ZrfQtf3fxB9PDAzSd1OR
	KztE0/IOe+6yveGN9JyzQKIQ1uUYlSd6eT58T6hGAkPIatuJhCNct7r6IkoAjz1g3wrYBRTDJwt
	kbvVOQieaT3FDbPe6u6PznnPWYmkTJ0bwmRh/0HjvTbsjZyyQSJTanR7TNj4+BQ0/YixzubeKpf
	orww6v4LR/TgwiThuDoPUZ9zPMHZ929P0ew94UEfiuq4vEGTYK
X-Received: by 2002:a05:690e:1aa8:b0:679:2d53:618f with SMTP id
 956f58d0204a3-680bd5e67ffmr1603219d50.36.1797598182917; Fri, 18 Dec 2026
 04:49:42 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-feat-lenovo-wmi-other-fullspeed-v1-1-2eaf4edbcd16@gmail.com>
 <179752762327.969794.12324754289861664185.b4-review@b4> <20261217173152.992378-1-karpenkovladyslav227@gmail.com>
In-Reply-To: <20261217173152.992378-1-karpenkovladyslav227@gmail.com>
From: Punnay Sharma <punnaysharma805@gmail.com>
Date: Fri, 18 Dec 2026 18:19:31 +0530
X-Gm-Features: Aa3M54rUhRrSgaKEoXhPJ_pU87j-sGROE5DxZXZPBlPArDokMx042uuce8GEuns
Message-ID: <CANw-i3mLu6eA-aRGSh7skx8m0Z_-SKxhtw9a=B-6skOrC4Ni5A@mail.gmail.com>
Subject: Re: [PATCH] platform/x86: lenovo-wmi-other: Expose fan full speed via pwm1_enable
To: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
Cc: Rong Zhang <i@rong.moe>, Mark Pearson <mpearson-lenovo@squebb.ca>, 
	"Derek J. Clark" <derekjohn.clark@gmail.com>, Armin Wolf <W_Armin@gmx.de>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Antheas Kapenekakis <lkml@antheas.dev>, Aditya Dash <mradityadash@gmail.com>, 
	Guenter Roeck <linux@roeck-us.net>, platform-driver-x86@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Vladyslav,

On Thu, Dec 17, 2026 at 05:31:52PM +0000, Vladyslav Karpenko wrote:
> Punnay, my LOQ 16IRH8 exposes both Fan Method and Fan Table Data WMI
> devices (without Fan Test Data), so I can test your series on it as
> well. Once Rong's v2 is out, I can rebase the reworked Full Speed patch
> and send it for you to carry in your series, or post it on top of yours,
> whichever you prefer.

I prefer you send it to me and I'll carry it in my series.

Rong's v2 is out now, so you can go ahead. I'd also recommend using
b4 and setting Rong's v2 as the dependency, so the base commit and
the prerequisite are recorded:

  change-id: afe665eb-lwmi-fan-pwm-b8b14099b062:v2
  base-commit: e3a6a03b2eae1417a60aaf995e16191c47390ac5

I'd be more than happy if you test and review the series as well.

Considering the current cycle timing I'm thinking of posting it after
v7.5-rc1, so there's no rush.

Thanks,
Punnay
