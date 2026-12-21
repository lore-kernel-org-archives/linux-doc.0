Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797876745;
	b=P6AEccypDq7yU2URybDK2/uPK7gK53p8wVRAS/GBxx8vvdqU2d4kuYqqGICgyaHdFGET
	 ctctNWOW0+1KTh4aLOJfR+7J8r/o7QrxzVdpch/COChA2kJIXpA76WF9+wVZ3/iGYnIl6
	 0JaDjka1tj7EWfZrGmPDONAC4CO2G5XKSgK/6PanaJiOMoW3LdOygFDHxEY2G5u7yBO3i
	 9M6umlUhezRz3p1FPHGbrPMEE3yS2nV3lX3MV1k7N55pLFYH7Xw/X3RuJVrMedQo8Zlry
	 F3njPsWcJToBzlNn4tLku7Bx7A2mjdf7JGoI9O2D3L+1KZBl6bD+Rb84xVc69cEOXiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sWM1SaR1OTwZjiFbPzCwtw68zBcn3U839eDG+uW/lB0=;
	b=vyBtA58FCeuDKhvrRmUiiG8kLrjHZkFMFlftU25uvkS87gwm9E20VBmMdHH/pb1SWkwX
	 z49Lm2+LYcXdT+pjkiKQWFlgdwat5ojUJCKSf7e5Nlqn/AoeqiJ2hotCWKmS9Vwjyqf6f
	 yIHa5Hb41+hmS0sY6q4N4RpvVu5O/KG0hBUrinTu2FAdcU5c8DPoITNmb22DW2CmdH6jd
	 QViRVPHNaN/tOgfNAeFjhO+BCgP4kF0Xzegc15Rw95uvLQwr8qO/9EJ5FJA1KdOAaA2Dq
	 2zWupDIjKBR0zvXGAf5GnZ5Vskdp2K0Lso9bh2YIy9u/v/rKk1Pf0m4iY5S+jpdNBqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wMfiV34b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E70B4606EB06
	for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 18:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E70B4606EB06
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wMfiV34b
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-680b0717916so87726d50.1
        for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 10:12:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797876744; cv=none;
        d=google.com; s=arc-20260327;
        b=LwS3BKfT2tncboMRsuiPfia9M0+RdnCGTeorHQWLjFfAQ2OKF6NHx9nAdl+x7p/cV+
         WnkneIYUlpgQVeX+7L085QPC2aWEcrHpBKNfob4jKjrh7uASoVu4yjbmNY1BCLjoKtbg
         X5lD74cMtPxFM0FTeZKGYUNNcM1xSXsb/4RmxogpQ2WkQqwtsDeRhmJjNiN2Z/x26IRp
         bvY9mNDqXW8wsiCOT1xKICNvahr5DtJFGXnyYx7DTDZ5pb6MwtUGs9I6watmSbenF4tH
         A6IlGTHXCATdsAd5uDJMTLK72lCjf5JPw08/1flFkA1v8jqCYQTfcZf3hjtwN2Z/zmAE
         V0lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sWM1SaR1OTwZjiFbPzCwtw68zBcn3U839eDG+uW/lB0=;
        fh=vzhSnF8WlJJdv9p8O+f2KM3VuMsU/RoVqABl9U0iH2Q=;
        b=Pchh6nYtS3TzyWTU7qkyEu2mAGSb5BZnx6+OuJ+BcCZ/GHRXr1GyK13QBnukrj0dKM
         dMgxYXBVhiyhZXGA3w0gFkWbqf5V1NzgBYlPbxC16eu5uSqytb1OK/Iu7bVxb+8dnZSd
         07/YMiuo+zSPL7ieUV78854kVSfiaJBm7SWwbJzBIv1AxEfw2Pq8Q/kqKy+gnzgrIvZ3
         YEgS8JRzpSKyArhHF5V3He1Fxh1/1pxCx8j/5xYgXfa7xr2i0ajBrKcdZ/FynfVB4xg4
         BNYp5ebWCkrYnv+UeDp186Tuv8o9UHOSt9zljhyuE/RWoIzUCHKEd+4VEccUsadzUVAu
         dHRA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797876744; x=1798481544; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sWM1SaR1OTwZjiFbPzCwtw68zBcn3U839eDG+uW/lB0=;
        b=wMfiV34blaU46OYnd6z9ZA7TUbXziyV92rBkcKTcprduZdSAVSNX/1Y1OcjpIQqOVh
         J1M7U+te9cWoBdXALqVyl047gyicfQ5Q7o7iaqa9mmk+X9Yw+gP625Sth3wk/ZeG7LdV
         Bk7IBKaWeNvAqQZurvXeE+L3sG68qYFx5rlSjMKaXnG5T2VTZyjvU6bbyHOOt8+gFmC1
         QuttjTKnCKidvuFNx1pAx/pYAQ/KPBeF+M55wQVXofp97FaroZNxvP6MlhgVK/o/3R45
         OickVtv//QGZiyZLY6DwvrorWt8QyYXkFndl5xA0au5uF87G3lVOAFo0cF5lVVRwCCQZ
         WyPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876744; x=1798481544;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sWM1SaR1OTwZjiFbPzCwtw68zBcn3U839eDG+uW/lB0=;
        b=IcbYvMHeW9pRZxGzt3pQp8+P+XFJzLQVWLn0Kw92hXKGv2f0aItCZ68rMJoTbuDxFy
         fQ39Rin7m4cOiIVjFOWNPQ7uENwr2QcFD4pb9ta5fXfBrkFDYzwjxeIIsZ7hX0ASnagN
         gK7qjDqG3mjvK1ytz1AHEdACadm90xNxNY35avDSx3tG1jMJApoiqntCt1OfF9+mw5Ag
         41sGcpqdXnqSBfO499Sj4NyYPa64RZSI4dkDbNCl19QtO2oZ2p/axYM0JKvTC3cl2Yuq
         TmGWzPJ/KKXtcOXNRNBUxOOHah7Fn9J14RqSGx6XhFs874ReGm5rlSXfJJ4RmCzfYAd0
         +70A==
X-Forwarded-Encrypted: i=1; AL+hErEdKdyKtMAA0SWcUwTJ9uex7YWs3PmSao7XxTPVjNp0STxkwVLrcBFQYe6Fgpfir9WODmZzn7HdJng=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGDVTPBhhUqGhDbEbhv5dY4u+VFvIL4iq77/jLqS1AyDGUiUXS
	viTmjpGuzI0TIUUBG6Q93BNnHJ9bLPcj3DdaQPfQtWZlaPQsi3mW6oobnXJfgXAqe8xCxsNevKL
	AbZFgs0DFdPESNoq8miVCHUv4XN1AvLQ=
X-Gm-Gg: AZFdTZfMf6d6bwqdsgZZQuYzrkashZ0tZz+e93J86pfvmGrZm6XoDEsG1Dirh0/1hl9
	9iH35h1+n0yQnaA7jQ+XvyNRN7z23sLD6WnbK1aTilzmAwk3ZxlwuFVVjGmgRixuTuBPdYVfFZQ
	z8uEUu8SuPS79oiYwWMbpeU8dZmRbij2PZEoGr1A/pneYI8xFloIJlqeqLyTv8mTU/IXQPSk3Wl
	hu037jJ7SeHmKnHrL7gAzOd0DrZM/cGvl4SkJ5gB5+Ffr9u6FNiC7RCAi09Z6EHe5QNZ1pCLsfw
	KLAvPI7O9oKfJsIUSr6Bd3bVrgMqWD4jv+kasIfDlkRunhhOr95DKi6lB3g0Lnn2KaMn51cisUF
	CwmvgwDhL7p2IZAQGsjKqLfdiCKTonnA0Apd6Wbu33JhStkVzgR4h2t0qSLrPg6ZRhIWPNTOypN
	PUSOu++dVQDa8D1Q==
X-Received: by 2002:a05:690e:d53:b0:679:a03c:3cef with SMTP id
 956f58d0204a3-681da7b2f80mr1672883d50.102.1797876743796; Mon, 21 Dec 2026
 10:12:23 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-max17135-v3-0-812e15abee9d@gmail.com>
 <20261218-max17135-v3-1-812e15abee9d@gmail.com> <20261218162238.765007e8@kemnade.info>
 <CALcvxfH0sdgeO5ODYqEDD_V7W60CR5==WAmE0U6yYV28ksLU5w@mail.gmail.com> <20261221-determined-elusive-smilodon-b91bcb@quoll>
In-Reply-To: <20261221-determined-elusive-smilodon-b91bcb@quoll>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Mon, 21 Dec 2026 19:12:13 +0100
X-Gm-Features: Aa3M54pEEtPLoeukANnH6JowdI8UyyOyAXlY3Nbt0lF_U61iSM_m6ZSr2XBHfGk
Message-ID: <CALcvxfHqUdZd7XrFsMx4Qzgrq30zxCd-PQC-St1PYwoeTdYTOA@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] regulator: dt-bindings: Add Maxim MAX17135
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Andreas Kemnade <andreas@kemnade.info>, 
	Michiel van Beers via B4 Relay <devnull+michielvanbeers.gmail.com@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	Pablo Mazzini <pmazzini@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 12:47=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.o=
rg> wrote:
> I still don't get why do you need to express internal supply
> dependencies. I don't see DTS, so tricky to judge overall usage of it.

The hardware does not need it. It was there because the regulator core
finds the supply of vcom by name, and my board renames the rails:

    regulators {
            max17135_vposneg: vposneg {
                    regulator-name =3D "epd_vposneg";
            };

            max17135_vcom: vcom {
                    regulator-name =3D "epd_vcom";
                    vposneg-supply =3D <&max17135_vposneg>;
            };
    };

I will drop the property in v4 and let the driver follow the
regulator-name of vposneg, as axp20x-regulator does for its internal
supplies.

Regards,
Michiel
