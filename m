Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614314;
	b=PBuwnXogtPYWpFzOiJHASXzm8lyxxiwvi2DjY7U8OGHfMDvSZTxbaD9ci0HyOgMW4YR5
	 YOe/F+9mzqhnjsFugDRDt4s225heD4UCr0tJ7bs1GaBbrFYf//jAeMpu3hP7blTibZ50+
	 S0Tw2VHNtDoTGwC2iyWielc+/RZIlV0GYGih7hirfyApykOhFHlum0S1OkALIplzNwaGp
	 18QFbao/GzQ7I9ynmRtxhynhT2ZXTPwSyOu1JcQ1hITfau8ijD75En7JlJvoBLE3t3P/I
	 jdvwvUwAlLwdLBYQ9I2nw8axDbAZQJSczdrpoTMve/lgE9jTsXJDEbNYtfDxdfGAqfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RNY5wYQ2r1+1wMvqDSm2UzhKMIYC0dsQppZqwXjUbMc=;
	b=cHk49bgOrYAc7AWt5RKCEAKKTczsunamenN3EhNuWMzlLsv9AW02FI9492fY6MN5r0iv
	 wwvOLhekHKKAFHOetnkfH+YpkLiE4oLmZjfkpFsWqpMP3FxvkH98bwFdLN01Ifu+eT2ce
	 U2qGF40xpNJcUdz2hPk/+iKAwQGBDLEbq1tEOq4JcTF5bF9DdRn8oW6nGegsPHdrNYBVM
	 DLeLSu5yQx66t1tEn5uXjb0TRwZCwTl2e17cLV8FuqWCO/s3Ru9qk+pMRujJF0Sg/1e/+
	 NbaHR9xRKtHoufBaWDCokORLvdHBi1l+MLIXh7LKZGHSlvNBQNmhOI1izKdo+n/JzLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="b/w8mnUa";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4281F606A693
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 17:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4281F606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=b/w8mnUa
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso20753385e9.3
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 09:18:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797614312; x=1798219112; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RNY5wYQ2r1+1wMvqDSm2UzhKMIYC0dsQppZqwXjUbMc=;
        b=b/w8mnUaj9bbOhdg+xEsvd3W8mDV3pEwOUaewiqcHOUiQ3AhFv2YHxqzl3mVpbC0qj
         1xRRN7D8Tdv44ydgeaYq6wU5ft/raGrKEPTh53FsbCWauqthjE3YiTnkey0oWQqGd8ZL
         BxwBO6THCny7OXEzk5ZhZtD517+4k5uarpeq8zw1yI6X+a8cg58vXRNTtqFpqvIN34IT
         w1S3Rw0heOQB14NR+TzFPmwc88Re9GYm5R9qeBZKThDk83u7oQ3oVoNeua9kxFS8vUjJ
         uhNb2IzNBb1Nr9j0PjEFEDJGANbcLedogdPFvj9NYcRcbQUdbsVcpLleDoLirOwfaLjZ
         R7mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797614312; x=1798219112;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RNY5wYQ2r1+1wMvqDSm2UzhKMIYC0dsQppZqwXjUbMc=;
        b=0qoTqsRyIafZMwg+swnqjdHuxKOuSaLi4SwzQh/c65+1+E/CWcL+obFhykrJohNNtB
         I10Yeb3zYMxChykXsdmeacyzaq4wgPPTJw70JsLJOYFF/s4awrzJ9l8cB4Yj7iP5QI3H
         kZ7rImAwqhHk7Xy3JH+vhp4MTvhqF/W26Grg78XL3ZyREQsLe81GKLuXZ3fcj69YOfma
         SqXHzq43s8N1ymRAUAdYTV/r6pdhTqjndxCvb6v5wYnJsAO4o0J1Akj6ZTlAc1CXNbkF
         pzbadb9S+hkAR8xYYPQlV77pgrPvY6k9+AiQvo2Tz6AsR22Dm9OB3H+Wa6iiyWOl38Rh
         dwVw==
X-Forwarded-Encrypted: i=1; AL+hErFutMJRuU9+H1Sy8d31PBVfktHmEbB5VzdtSVoRRX5jttKAgaQr2wgtX1nzC5aitBB2KFkk25eNY9A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUHqX/epaA5RecVh2TnJ6pBJlJ4jfpy6+UpA8dIjtRZpcaaBCf
	LnFS7oRhvop0HvwLWnP/Ho7LLsNEwytJILYmB8sOM9yItrUipkZ0+8bKejTu28C7zes=
X-Gm-Gg: AZFdTZcfJCBy2YFmb1Xrppmph3gh2kCzEJ3iWU6b3ZQ0qFYHn4H7eiOtrQXmoqVhB1X
	5wgNUBd/SO5lkbFjTHssgyT/JllvAr3+esKejT41TI6htK1+VF3oSZFqVrxFAGeaRDG7di5jPg6
	9su/2M375mZxVSkwlwdxuxOP5oAHPAhGr8UCtjxZKr8uBdLsNJqRkoCB+nbfv4hejiOa3Vuxvya
	NbWwr5T4I8AaoD3qYiFoXb/QAb6GDncKqEx7Lc/UjFVLxeqjnW/9/QOxfTkicMD936VZ3szotv6
	RIHerHz68lmkXE6o8bytfhL3WzThrWwinUfHSTgk9ne4zxBNY6fX8L5hjY6m+UNaWPAMu2PK9fe
	rN5CmK7GPYc2rGMAdNhANZBkggAjw5Kgm+I99DwXW4HRshEOInTp3w8bb8HOODZfAu5PhBBnad2
	s+648WPFsN3gLYXqyyEIQkwwxW70rQWlR3eiGtz3HUBEnSPGOWi16HGX5cyLcoALi97GTlKSD6h
	zENkXPLQEJM9Xq6STnxiLMYZbY1mEWexyFkTf6wchYkAeQv5tomRv1+Rxd2lTR0nwLrKb0fAPHH
	fOxISdxUqHBVV29e/oB5bF/WFI3oLBUw8iPJOBLROWsWEpMZ3f776akjpCfrU1VnflyaSIO8PIY
	hkUrldPyv+ROgVx6MJ5yrGMAaycl5JJgTrpT+YQ==
X-Received: by 2002:a05:600c:1989:b0:4bd:9057:57c1 with SMTP id 5b1f17b1804b1-4bda5ee383bmr50399465e9.1.1797614312556;
        Fri, 18 Dec 2026 09:18:32 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec9c60c76asm10541543f8f.6.2026.12.18.09.18.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:18:31 -0800 (PST)
Date: Fri, 18 Dec 2026 18:18:28 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: michielvanbeers@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Guenter Roeck <linux@roeck-us.net>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	Andreas Kemnade <andreas@kemnade.info>, Pablo Mazzini <pmazzini@gmail.com>
Subject: Re: [PATCH v3 2/3] regulator: Add Maxim MAX17135 driver
Message-ID: <ayVpQGGG2SibpSlD@monoceros>
References: <20261218-max17135-v3-0-812e15abee9d@gmail.com>
 <20261218-max17135-v3-2-812e15abee9d@gmail.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="5evzia5wwgdzzyt6"
Content-Disposition: inline
In-Reply-To: <20261218-max17135-v3-2-812e15abee9d@gmail.com>


--5evzia5wwgdzzyt6
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v3 2/3] regulator: Add Maxim MAX17135 driver
MIME-Version: 1.0

Hello
On Fri, Dec 18, 2026 at 11:22:04AM +0100, Michiel van Beers via B4 Relay wrote:
> +#include <linux/i2c.h>
> [...]
> +#include <linux/mod_devicetable.h>

Please don't include <linux/mod_devicetable.h>. You only need
of_device_id in your driver and <linux/i2c.h> already gives you that.
So there is no need for a replacement.
I wonder what made you add that in v3, v2 was ok in that regard. I
didn't spot a reason in the cover letter and the review thread for v2.

Best regards
Uwe

--5evzia5wwgdzzyt6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmslauAACgkQj4D7WH0S
/k4czQf/X13U6ff8XeCHJu/LYfUnLodRA2reBvWWK9YCTYFUeUUcUqYUsINGW7Au
RB7ilAbOEYu+F64uzVxUBkxs4+ZeOermGZVQOxcIBnrqXmOuQkcGL8iO5Y65gb1L
eWV6NYMvEkBf3M2IlZVOfefo+A3xGJ/TqKLntz8Xm923Xj5g0g55zl5ZqxBW1MnY
VVanhlsKxVoXbATNFLDZsdxY797oemxzIQbkKuhbvEU5h96Iuk5f5NEfCd5pe3iL
JHzri5W+H/5y30z2SlJ2TYAHOf+p8jQS9okF7wRq+H/gCvV+IVW7rv850dcu1RSO
BXrRZ/gXodwwACYe2gBLTBaBGosRJA==
=3JmL
-----END PGP SIGNATURE-----

--5evzia5wwgdzzyt6--
