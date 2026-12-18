Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797621184;
	b=NNeKKfcKzaMm1nbKaaC69R8JwLhR7Qv8q9GhQ1EPnH8T3k1+IXwtwYS7nXeOTsfeXp5Y
	 +uPG6uBikpODrgCwkm1Mm7qvPvMNEhizLwGQbVoJFL8Lk29K10qGWKBWwr+O+c5DbSrx6
	 6Nz/5xlRnF9zU/eBOwAS/3wnTSbRs4nqcsfcyEUovQd0zrd4i9MdJ3dY+Tj35TP5GIc9M
	 nxbmL3p/tsPmimy3wxndF6Y51CvKLlsPth+BjiLtuIj2IG+HvYealLRqO+85VprrbDfog
	 cZ0RTle9+CgBn9qaZL9t4xFwcJo4rRzAMP1aCiwl8HOju44Ixw9tNaFH0pZLEoHXvCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uNsTmAVA/a83J+jQs/tjIxfGGtA6Q6iR9e49YN2YLU8=;
	b=jY1tWjSvWElOGh0uXC4til4uYEryWmy9GT/cpJSpU9bjktoCKV8AqMVuuqowccVIYCJb
	 oJhbOyUyGg2KRV/1fBdkXWCgFlcCz7ELaX5hgpyKj4uGTXFuBRT0LTU6wkJL0yWOKHUhI
	 Ca6nA/M9/82F+j9ZkrG238lY1x/ZBNqpCcs506fbSpwVLYq6BZEGfkhRD9Q1L5yTAezuZ
	 HPLdAA9YmOypFE6TNXPwOdH9JKHCEXD/ae3BElQznwchfNImm9UGL+lR4M3YcL3vQL71J
	 s6BGyh5YMkRVsJEGb6aaYzlKgVSlAn2mU9UX1zTfdyIkxWP7EW5i3E47Lv6zMKaCZaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qOFdH1Zb;
	arc=fail smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B27C7606A32F
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:13:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B27C7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qOFdH1Zb
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b7f42a6c29so10722137b3.0
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:13:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621183; cv=none;
        d=google.com; s=arc-20260327;
        b=c+ul3HqAY5Aa7dIw9hdQRo5U6rfSrIcaABhNmdJuE1j2W7nULfqQBZdAv/xndVLxb6
         GDBYY6Sv9fRvtlfNGEEzja8cBfPMWhgft9pwbW2Ow0n0IG/PZQm1YTPwrBIay/Kz5ReR
         YZqtAcRPTfnPoEslGbt50mu6MG0Zv9+iZdE3+05plZKxLjHdvYj5frfRxvIBF3VwjvFK
         sHnKC6Uuxf79L04rQduQWB9tObqr9ETkTWn+QHyIdx9RVekzbycqAAmbQEAQkuaDVr59
         wXJ90JDLWvJCSP85n4cEHArqk0vVZd7zjdNNg6Ck+a+TGEvGOmbIt4wLarr0eoT9xEe2
         jCjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uNsTmAVA/a83J+jQs/tjIxfGGtA6Q6iR9e49YN2YLU8=;
        fh=KeqFWJ4+gVBn/TRDug9l1qUkzN8ivYVVA63fx6uJLGY=;
        b=jnEoXO8OqtDQs0yGqmq6hhAsghITWnaZpJe/ZlbgSdQrGyNFouh12CBoKvdNWGDedp
         qfxKqvuXDK8qhqnqQJpO8Ys4YrRlLcdogP8tlmJe5oKt0ildhhowntcW7vcGNGXHFlAo
         ebxb+HXyWnTkqxXUg2deDXxPEu/ogikmK+l6vxnjpl3CyY9dcSLhVBEXue1N3LSlu1c9
         ap6ZvqRLxbkVq5AH2h44ac/rpUGYUITm8NXA1GGEzSYEd3DnX49ub8ERQQJB415qu80z
         2x8kEQoZC1112RvQyGwl0Fsj0osfwP2XIN/sM9ou8HntW8rtPCFMk2IL5/q0n/G14Kks
         pWmA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797621183; x=1798225983; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uNsTmAVA/a83J+jQs/tjIxfGGtA6Q6iR9e49YN2YLU8=;
        b=qOFdH1ZbbdNv3A80O/NTNQknwN8uwUQo9Ow/J3jEM3Y3OEsK4TgX1N3OeneK2e1FZW
         Ijon/HoDf7LWANqkHlVhuZavb4peJqZw0Ukgymadl4QSrXtWcxVS4hUhse47Cy+tPKT1
         VRQVaOPYVu/65orcLq/rnZUqBqEIVULZdXk9IEJKTWM29Fa93leIZcJsBSjlTflg+z4U
         Q6b4nq7sanW8Gq6YGs//4s4J2kIrsxwn9thV+vwH77cyo4Y3vAXg/vIHgl5xEFK612+8
         iMMA1Hb958kDu0luDmeDiCho0QFzA8fPSTJLY2cS+W6o5fqcKMhE3tJNSc6NiWqY0AWp
         4erw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621183; x=1798225983;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uNsTmAVA/a83J+jQs/tjIxfGGtA6Q6iR9e49YN2YLU8=;
        b=RwbQvblCLIPyQ3U6+tfx3G6j3UPL+iLPdXNekubv9SL/OzVfR3/iyOMcDMO1dPT6xe
         6hFH3mNevGY5DtJTRqkBaNyfrBWyQrWwT7C1HSfjR+Q+gvjHuG144zIdLdsds7ZlSEvI
         oHsnJYqv4TuJL+D5tb+x/K3crh0LedcVuZ6gAKxhS0cWPM3C5dow8FG3AgZpTlMZAvyP
         3R24PsXXMJJ8ZGIJmzRZc0W4iHBoZNYrW/UmD7Sg5PI2ADuzSaGqOYV1LjtFbI9Qsqga
         v31ij1e8jCQ5dDUdo+mCmqFuw77gBqUlYJhDapNpmAmnz77xo5+FrYkCK2gkhyHg/WWb
         6Vvg==
X-Forwarded-Encrypted: i=1; AL+hErFsny9+IiLujn2f9OiEFVhaZcPxvdj5PuMxUbq6A79+RzZzSflTgHbpetm9rfEeDqvrgncuv6lRu5g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcdE1YzCz5ekHQNbk5iy4lSjVD35AK13AbGioxT8akWV6DSlo1
	XMSSfBi8F2v2nKqRKKwVpNMJWVFAltaOUkTkbqqK/CBrYlieKcDxWhf390pjUqdJamJ/tA0fQO7
	JtDN1KUK5+bD1cY9YvCak/emlToilxgk=
X-Gm-Gg: AZFdTZfvJxpBYTh3Lx59z1DG6Dz22Ss48owCVVIdybHtfiOhJQHO6BfylzUzoW2w2S6
	VBf1jbAuUhGKoDlwCV+soNSVNGTsEKpq0R3Tgp7KRL/59bGphtHBzbEIUAh6Sx5J2DXAa2Lazxj
	3rNJVqFRPgRcgz8eB6NSBL3ZyhuzsdscRxgWHSNBQ/jeMSVUe6wqPX7bq4ZKyG1MXfziYRSlUxS
	Nhm0MvALDKJWGb4z/O6nB8BArtCqJooAaHuonVeoSJ1/y7Irv7NaQjU80hemzVG4x9SxZ9tBHyj
	d6VyXY6Itlg2blM4iRjCoq6+pOQjggVtI3oWc+DLRiVztZR+6+PsgvigKAadsSFW3kzGGUOrvAq
	zgotagXXQvg0/2FtGg2VeFpdbbxJunyMSfHcN8H3rmQJ4syyY2cG3mDJfPLKUpy4UTOEgoH7wYK
	OHNkaLx4ooi9Ga+VI=
X-Received: by 2002:a05:690c:fd3:b0:8b7:ede9:5386 with SMTP id
 00721157ae682-8b7ede9547cmr17506737b3.53.1797621182662; Fri, 18 Dec 2026
 11:13:02 -0800 (PST)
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
In-Reply-To: <20261218162238.765007e8@kemnade.info>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Fri, 18 Dec 2026 20:12:50 +0100
X-Gm-Features: Aa3M54rhsUu9-4JIwCOzgccwm_C-lrj57wBuKsOX1h59NssK8-iL-Vq1eZbT0tk
Message-ID: <CALcvxfH0sdgeO5ODYqEDD_V7W60CR5==WAmE0U6yYV28ksLU5w@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] regulator: dt-bindings: Add Maxim MAX17135
To: Andreas Kemnade <andreas@kemnade.info>
Cc: Michiel van Beers via B4 Relay <devnull+michielvanbeers.gmail.com@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	Pablo Mazzini <pmazzini@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 4:22=E2=80=AFPM Andreas Kemnade <andreas@kemnade.in=
fo> wrote:
> it is hardwired internally, what about just adding .desc.supply_name
> to the driver?

max17135_vcom_desc in patch 2 has .supply_name =3D "vposneg". My board
names the rails "epd_vposneg" and "epd_vcom", so the lookup by name
fails and vcom gets the dummy regulator as its supply, without an
error.

I would rather not have the binding force the names, so I suggest
keeping the property, unless you see a better solution of course.

Regards,
Michiel
