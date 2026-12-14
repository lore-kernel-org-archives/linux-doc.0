Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280719;
	b=pS0DwJYvVGP97WCHgo+gL1LWYIArwRzds01+TGsi3PACKeQ7BKxaAcCjoEfc0P+4HQt3
	 pgXa3wcmKz2ghc1sl5pUyRyaVbA5Rk6nST4jUzMR/heybFYRzzrXQYn8DsyVLrXXuElb/
	 Vij4e8VTrbUXzrgFU8NyyKaJ/tq7NuuM7G5c1wCkz9MaWPElvpHsVwr07f6g/pm2Ocu4N
	 W1A250t7Td0crSXttA2uC8cIbUP7F+aFi3iBC83fT61WlsfVqWqyPytu6fP4cLEMCutZj
	 lc8IY2rCIuagGji58lQ9MqSf5W7sjFWD3SSkVT3cPGBzmrMeXN0SOsvAPCh11YTIXSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=UW/njZVu46DIxKTwbHlvj2nfQ6I/QD2NkZMkikLuUVs=;
	b=BEIm44ntX5V/1coa0ovqWZIVz+zwK/zqm/bOUiCdjnrpURcn0WF4NueVXzDuiIWGmteQ
	 Zo3qwFyg/723Jpg4lDqKbc3qpdg0wLZwZG619AgM5J3cU0DwGjdAXJ+S7RjxXo4CxDxjq
	 SHf3QU5YMrhFuCZB/gaiYYgdU4nozsIZj4yQzNDGctHZux15woO5eqChVviyaUNlRs83U
	 R2Uy1k61UoQlpL+s1+bZkNaMYNzDm3qCO0YnnCqlbFh0qbfJ0RpTdty8+gt5SO642UUV/
	 D+Hov+NbVBY2Ectg8oYSZOJN7RjZxMVCBx9UuXhnKz/1W9CfkqcYsuAWCOuJ2eOCGoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eP9hFpcD;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 194E6606A321
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 20:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 194E6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eP9hFpcD
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so440045e9.2
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 12:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797280717; x=1797885517; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UW/njZVu46DIxKTwbHlvj2nfQ6I/QD2NkZMkikLuUVs=;
        b=eP9hFpcD31NcAlJSTorEVIvOOZslNLt3Koc08Vtuycld8yjp7ih1taKzjWa8oMNLH6
         Aydpgd0YSEDAT9PUnmXYkbXHbhmJkA72bTpG6ULN5jwrm+YMEpknS0w5Wm9dIg0/a9b7
         xVaVHG/ZvzcZj8iQyZaD7ANzePbkesW+jV8wEDAzmyVbvXPKekhN8d9cikkJiWmVC8Kz
         gPRzGN0f1iFy0oogGVLs38Z+Xdip69p1h4BkEStMYlrtke3/wAnad2YbVf43VK6MdY1q
         lOMOPBywoW4LtG1mIceY2bS10Z6UEwidf9/5Xay1FrqFAiipnyBRxBRJex8NRAhi/bCX
         Ma5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280717; x=1797885517;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UW/njZVu46DIxKTwbHlvj2nfQ6I/QD2NkZMkikLuUVs=;
        b=a8t9UMuOwNNHf0Lv2XF11nps8qpHKolZ+IxJ8rnZitUZ4BuUOn8zFnASu3zVuT6lrF
         eIvkcx1GZb8WbLzfU+g9HZy/7s6tpbWM/M50fja2lYDiOPth+2w1tM1Wj+SBwHf2SLCN
         99KWCFV/sP/74Yqh8fbkF9XIj7bzY+wFcUiLfL5mYSy3KDD96DFsRNTwTE7UUE0sCXAM
         ardqpUHsmx2OBVefEJkOYpFLD+46IBuv6Tiz29Z1rI9B8LHMtz9ZIKSthZkS579qa5vN
         VQ1jehIgHcWmhDmvVi8j5798akJagopeAuZi6w2clixtet5BMNz6lcHxQIlVNavV0WNY
         Tfgg==
X-Forwarded-Encrypted: i=1; AL+hErHcCI5jAr3ZTuoBIJnceTJ7WT8qLX8Nuk+otxUS7stNV6MoRIBl08xsRiobPlHbh/Z1W4y1Ex9/9xo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+7+kOX1VfIOzT0Cd5dQC4ZPvAwWijfGanZLA49z/9YM3NOpe9b
	5jmXvN+LzlWsEW0TiRSkHBWETH4Vv2PPWqfUtPTT2y/Has1BSDuusQegVq9P3cADUCw=
X-Gm-Gg: AZFdTZf366cFVpo1lMdUpzDidYOuKptCenkTNqlcUeJtEpgnmc7VddSO30lFCSLyYn6
	sBj9p2LygUA436UNRF8+dhHAFaEoZeZJ+MLv9CskjQO4KJnQbgpcfbLqIeNTIB56fWwGcts9SnQ
	QVQ6Q2ynABwgXsgsmEPumHMY3DjPApPJGwmlyhLyr8GZTj/wUCmEv/+5plczndM/iE0u2+uFju9
	cRmzZlcM+FE5hPyh/dsJP05mnHT/gAbJkr3lhGPInKQKMPYHySzDOpfSfKq4G/z3UMegNV87/zC
	UCbgZYyuwBsjbn5zTWrot+HmLIs920NVQaMBglyallcUhRoHkV6TctzogxZatwC1wpPeVQv0iBy
	a1DMu1QLTlcSzurW6z0AJzooCY/eieCcScXEbjSXwDxUOQj51ETL/bx08hTSiAlOoafutzqTx5K
	fmsbUy6+bTr9oIEQL2keG2LfguxQYOCiJJySLpH/HTHfyQNiA03DCxX5eMMgSgsuePTa00jsHlQ
	ZClcAsv0uDmWuu+1VDZ3eiKgClpVi6VdqLS4DC1I9CFqP4i7rL9Mf3re4tUu1idVIS2YzVo9tel
	Ej902CkKYQX1glulsGmwMvY+cIixaZ/Wh8Yf57lWmKKrfqBNFwdMbrw=
X-Received: by 2002:a05:600c:620a:b0:4bb:7757:fe6d with SMTP id 5b1f17b1804b1-4bc36878633mr129091945e9.11.1797280717468;
        Mon, 14 Dec 2026 12:38:37 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc393c6576sm100244185e9.0.2026.12.14.12.38.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:38:35 -0800 (PST)
Date: Mon, 14 Dec 2026 21:38:32 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Luis Felipe =?utf-8?Q?Dom=C3=ADnguez?= Vega <ldominguezvega@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>, 
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, Guenter Roeck <linux@roeck-us.net>, 
	platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/2] hwmon: Add Bitland EC fan driver for Lenovo
 ThinkBook 16p Gen 2
Message-ID: <ayBTBmvj9kaD476z@monoceros>
References: <20261213145730.1770845-1-ldominguezvega@gmail.com>
 <cover.1797215076.git.ldominguezvega@gmail.com>
 <148ea82940cfbdbedb064eb32b60956c75c26bcb.1797215076.git.ldominguezvega@gmail.com>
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
	protocol="application/pgp-signature"; boundary="2mgnnbza62ay37vn"
Content-Disposition: inline
In-Reply-To: <148ea82940cfbdbedb064eb32b60956c75c26bcb.1797215076.git.ldominguezvega@gmail.com>


--2mgnnbza62ay37vn
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v4 2/2] hwmon: Add Bitland EC fan driver for Lenovo
 ThinkBook 16p Gen 2
MIME-Version: 1.0

Hello,

On Sun, Dec 13, 2026 at 11:25:21PM -0300, Luis Felipe Dom=EDnguez Vega wrot=
e:
> +#include <linux/array_size.h>
> +#include <linux/auxiliary_bus.h>
> +#include <linux/cleanup.h>
> +#include <linux/device.h>
> +#include <linux/err.h>
> +#include <linux/errno.h>
> +#include <linux/hwmon.h>
> +#include <linux/minmax.h>
> +#include <linux/mod_devicetable.h>

auxiliary_device_id is already provided by <linux/auxiliary_bus.h> and
<linux/mod_devicetable.h> adds several *_device_id more that result in
unneeded build dependencies. So please drop <linux/mod_devicetable.h>.

Best regards
Uwe

--2mgnnbza62ay37vn
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsgU8UACgkQj4D7WH0S
/k73VQgAlhoOpoOxIqythogyGI+KhmXRypkBHXvZQZcOb/sm0nKhiCZeNP3nkDou
KhZrDp3mEs+95hlMgYLC2w8KQLlr+RvYzInZDBvCkzJD2FUUujLTQlJcJFlhlOVV
QBBjr6asvojz3qhXTdbaN6PgLm6K2yU4Z2UchMUtCSskBWPsYztMo6Piabrn1Ffb
0zN8dZTPbJTZCcjlbgriOM2LTsK/8/x8cHXF63QLALTcradTo3UBfRAJY0Y9eg63
rbkUwOLPf/AL9td5H7YwLu0dXNqTAIa/RKfapzJ8qkCz0NR3xdDcGNP0MmCuvG81
cMuPzrYDeLOEo48yvL2HotzAIckjWA==
=ZCBN
-----END PGP SIGNATURE-----

--2mgnnbza62ay37vn--
