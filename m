Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798133824;
	b=HqNSwYbxx2eXs8ibKa6vpKVj3pwtWMmTFFuSz1NMMqtKtuBTvsaXnvm8R5ob364hhSDy
	 j+0kXzXhP7kEFX4wBzbmamuDoLhoksQNpJr33rIIRoclHi3bHvD3mlR8ssvDCpua8fkmz
	 ALxC+Fhre7y6ypZodG1bUSwe2e8oAB4cBS607mvqvedi4xrB8yVPadDUpRGGKxncyLvoh
	 5aMyWCdwhP7WgHq6bmcBWK+cMg9zdNr9X5I35P0ly0n7ghdPKyHkDzbpjs+/5YEtOGtmG
	 IKlo/KuMKBtrkrrGvabgwsZbFEQd4I2aimjwbR+QoZy+waQ+53+nUyMNSLr8hZ1Jz7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=YueAM0wY4+VmvtdXedInkZaVavd/RB3m+NmJeMRAroo=;
	b=0VAiE9prIZdVhrZGvJPBad690rHa6c8CWI2noBM6k7A10GMrWSHYqfaaCwihiM/1anlY
	 4garxmd5n+wo8CniDp6NHnUEZCewf7/89nCfaFQVD4CzqFzE50G3ByEvXDwq9cQc3pfk8
	 jmNjIiF+phvc1kyS5fAzz58G9VcjsdYT40nkql4y+wH+Mp4VWBd6Aj3OgZCns4jX3JxN8
	 kqur1qSFN8JsnRJmLPKFXwpdSBlioDVkaJ5OqTFB2I2dHgcofuyKwJf7uiD5yuKPlTAFf
	 t80OQGT2K0d7GixYYB8V8/NHBnzRDpuUH6Xp4ZyPD7Kr3X+/sYWLaMMEANx+GVBDUxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AqCl/ToS";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B2F3606A320
	for <linux-doc@vger.kernel.org>; Thu, 24 Dec 2026 17:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B2F3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqCl/ToS
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-681e81eb8d5so2555189d50.3
        for <linux-doc@vger.kernel.org>; Thu, 24 Dec 2026 09:37:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798133823; cv=none;
        d=google.com; s=arc-20260327;
        b=aSg/BQ1PKoQBFRBFrjmUoV5FRz6qsVroimhpKPVovRDkF0N1xBqzvhp3PKrjSnGwhl
         0v9313e3aVQz7jxzyrNDLWh7QvEtgLBqIZIkPZ37O/3JdVKs0jL03Uik9A+Rqohu8yGi
         8Slfzqx9YsMeZlspWf1J5A9c7Dxc3gg9+s9wL+ZN3CFuPBjSoDfuYzY5ocymYzkI/NMA
         cN+tt0sondwHtB4cragRlJFj0emHuDwXhZ8bv1dw8zjbfr9/eyF7JmlBaY3fnx0nvU04
         6i0Y0vlH7G0uL7Ym0CeoYoVAtHZkB0iTE9x3y5Ol+DsNmzXpnT1auvChD4nE/AAZixg2
         GE7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=YueAM0wY4+VmvtdXedInkZaVavd/RB3m+NmJeMRAroo=;
        fh=ulY7tfjO4ib+IaxLoM4Z5GYgBtA+T6rAmFu9IR9XWWk=;
        b=Uh1HatiGQWwuOww6j+sYBvpTrSt9GovhKN9aM7Afb4Qjx8QmIkvX+PoelQzFxiOhfA
         QucOUAay3ELYYPQ13XjfhnIK8l20XBe+jlJyCEcs26LYyl7NGzXZnTADfjcQOihMtZpY
         aQDghoie7clHz8KqD+bp7hjan05fAGbN/udq7P2sIXb2ADoCTvLed/0Z+8Vx1y2RolRp
         tR5dlVMtcudcKkNuBW/TfpwbT8fZ7R9QfQxPu4i2WsSk2bL5Yqltc1U19N6khCg94dEH
         7BjNjdY7b3wzr4+ttaArjgM7e89md53XyvMNLRbKCIC5Q2YeSD/ebiLiwlXFAPD6HHt+
         JUTg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798133823; x=1798738623; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YueAM0wY4+VmvtdXedInkZaVavd/RB3m+NmJeMRAroo=;
        b=AqCl/ToS7RTBzYmUs3OWZaBUC8QSLBsZUMxbpx1MhTzvkzRWMb/RqMHNRSK98r+TUD
         3sVcStiUhSFw6Mxkd5Gf77PgGYD292YGZvw4ibbB53wEco5ZEW633pRj6LSWeYmSR9Y6
         Sh+bTNbYNFZC6TEscVNIXvriiG1o68cQ1NvMQyUxebIuj5NLisBh/D2IaK5b+//7grmh
         nVw4gzms5B/tEB4vd+e/DLDuNJN2KR4HkO1Z7WrAU52YkQlZKQ/PSZT7J+LwOoGV1zbB
         JznMSDUJnMWutmsCUuKWiRY2tS3CHTIVXcGA43EGNWK4OFmyWwpGyXbmnONWh0toZDol
         BdGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798133823; x=1798738623;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YueAM0wY4+VmvtdXedInkZaVavd/RB3m+NmJeMRAroo=;
        b=dOOskSnOXP7G36skNXsS4l1QJ1Sq46gtG6LQ9Ch2oyMgg4nkCaA7lgGeRq/ic1kqoj
         eD13h2/MTVcLBCOri1TONv/GAXE4fqgSaNIaADyO3s89R9GY//DZmavZqOewhWVdCzCZ
         Pd4Yl6KgLQ38OTKF5oxo/JjjjOsYrq2M/O5DLEbeIrvaQiAgbfPLwKVgYE9Uv8DE9CC9
         NvH2pvX34io/C/XMfhQndWqovaCnMyLMFFGHHDhn4ahct5n+PSPJVifJZqVGixC4fI82
         WZn1qSqnJWOQ7rWJqUhzrybFj2pqOQ75FPLjsVl5gMXLZftef9D0qqfT60tJpckNAMu4
         sGKg==
X-Forwarded-Encrypted: i=1; AL+hErHotRtQZsUwjaBD4ZICiE6LsskLawPl0bJCgw8a4cXL2ggihHKAy9vxTGcwnTommaEJ/Z7Ac6OTyRc=@vger.kernel.org
X-Gm-Message-State: AB4q+uERXy9w8kkHxjkAunE2QEqA+ZUeDBk7opi3yj8O2n2H4fP5E9w7
	SMSoIMtw76nkKNcfERYVELImeezzwlFZElyshPb/muLwL+VFBvjdMTOPj7Yc0YSJeOKh0vaYdHK
	pXOyUekjK+pmtZB2oKnYvoYmFvkTUZm4=
X-Gm-Gg: AZFdTZcPdhACdEV9OSkDP+mBxtLnWGZsk5yBX3GO9ynsRB4NVgXqQgwBZIx25X/i2+X
	Haeh9/HPYkB92ZgtevBj3uW4DeAP5P27mwSa9zYT2FVEgWxocz2GG/I79/b2w7/v078B7RpSHXk
	kZbxFxvukCmF5ZvmfSDvYeYGi6c1itd3KfKD4H56moBAyctZwV0v6vflNTxXvTUCWnophtMPUWA
	1/CiE/hKuHZ1JDIIoLJidvq7sBnUVrSvUYli2qlAt/+X6Jt3Ks+sX8QOJ56AveKaOfSJLCjRJh9
	nNPCrA6E5Byrp7RClQ/7f5dqwSG2AZw26cNQ7WUOFNHvxNQ8zx0VTJHWwiBBOhthnAX6y3CueQX
	q0YVOk+Kr/+6RT3L4+8HhSskLtL4Srl5L9MNsDsZP3vEfzQP8w2mo896aUl/90UHK6p6j759PUH
	KeOwYNyFNrMvFVsJLCFFljWNwsGGKFSoJVAwyVYowmaqHAUTNl1Q==
X-Received: by 2002:a05:690e:4104:b0:67d:b8a9:2574 with SMTP id
 956f58d0204a3-6820eb1e9d3mr3276503d50.20.1798133822702; Thu, 24 Dec 2026
 09:37:02 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-feat-lenovo-wmi-other-fullspeed-v2-1-63d0446ed3f1@gmail.com>
 <20261224000739.19686-1-punnaysharma805@gmail.com> <20261224003042.1493155-1-karpenkovladyslav227@gmail.com>
In-Reply-To: <20261224003042.1493155-1-karpenkovladyslav227@gmail.com>
From: Punnay Sharma <punnaysharma805@gmail.com>
Date: Thu, 24 Dec 2026 23:06:51 +0530
X-Gm-Features: Aa3M54pwIv0ecOypEBa8n6kX1ZOz-XpdJSDFmSdsw30q3Uh70WW12W-E3l-LoAM
Message-ID: <CANw-i3k2Zor7YM81JYo-XiczKx6unjhM47BU5FiugmCtQJhCrA@mail.gmail.com>
Subject: Re: [PATCH v2] platform/x86: lenovo-wmi-other: Expose fan full speed
 via pwm1_enable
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

On Thu, 2026-12-24 at 01:30 +0100, Vladyslav Karpenko wrote:
> May I add your Tested-by to v3, noting that Fan Test Data was ignored
> for the test?

Please leave it out for now. I will add the tag myself after I have
tested v3.

> I will wait a day or two for feedback on the warning and CMFT, test the
> warning on the 82XW, and send v3.

I recommend not rushing v3 as contributors/maintainers are not active due to
the holidays, so I'd wait until January when everybody is active again.

> Yes, I will send you the LZCN45WW DSDT and SSDT tables off-list,
> without the MSDM table.

I got them, thank you ;)

Thanks,
Punnay
