Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500405;
	b=VgTBhLq4FOAWWK/DtprozIepTmA7qQRnQ0N6e68it1RS0DEZcmqS6AD5QaGKzQDE4e3+
	 DZKoNm09CWt6svLH+C76YdMwfQNhJFlbOu/UERrDxKSntWPDbgIPgI3BGG0tWW9ZhP2c7
	 cgzYI6sDPExwtIvYIh8QSOmSNg1+Bgb+n9mIIFAoowQjLU8pZR32jiUzBjdRFwI1zEYJ5
	 rdKTH7B7lNUslDSvFoBaVbf4c8bySppT5EFWWtyllC3MTqc8SVU7GamKJS8km4FAY4pGX
	 Z0TL8WlojQdeT2/2Uxawv9Ef8YA+kwJjJZvMs9S/rgZLukpu3Hi+y1gAWYhrvMTkJzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500405;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=MM6nCWDlQ/RxQBerOmL86C9r7VoazDB9vJavw/HMECE=;
	b=MIeB0Efr4gHEm29pvdHq9vdYYU4+/LurpaNOCciSL2/i3h60P7/ey4Gt+C2p1fyQx8YL
	 BXVrmA5nEEqRuOGTPR9W3clhLik3QkN4TgmuajZPWx41afIigqiIs+NSj1YCHNaA8F7na
	 WTJUm9TWZZxIeS7KRp1lJhKxfrbLVGByZog3crW55fon5hRhkSHcGAbaI35IMdcng2+wT
	 tPnelcO9a9xsLnxhXkSrP0VVNNrcqi55HIjX98StfU0CJEVwUrGU7HcUqlPiyqo8+r9Dc
	 qJtg/xTYxVnbGyC0iEzMoublQtYUmfv+g2OI20olNdFAngIyROIqvC5o5zCXehmpm6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vfS7WHlG;
	arc=none smtp.remote-ip=91.218.175.104
Received: from out-104.mta0.migadu.com (out-104.mta0.migadu.com [91.218.175.104])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E84606A330
	for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 23:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9E84606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vfS7WHlG
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MM6nCWDlQ/RxQBerOmL86C9r7VoazDB9vJavw/HMECE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798500402; v=1; x=1799105202;
 b=vfS7WHlGzfijtIhi07XXCtD5v3Av+W68Nd520Ulz0Hy6l23gT/CllDMvUdCkXcGywP8nBHO4
 5pvwixXw+6RtZjX8TGDCeBpQP7ae4k+mHSGcE0k+tHH0leur/74Xnib7hNjNHKiC76UWxiDZUVs
 tyCyfhglqwFj7ymF1l5YeFl8=
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 27b6b0225b14b2b7;
	Mon, 28 Dec 2026 23:26:41 +0000
X-Mizu-Trace-ID: 27b6b0225b14b2b7
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=4709329e6471d1e32ab7214907908fabd4c002ada3a45d6ed22ae994d014;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Mon, 28 Dec 2026 20:26:34 -0300
Message-Id: <DNWR6IZO1IKQ.1RUCOE5IPFRF0@linux.dev>
Cc: <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
 <linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3] docs: pt_BR: Translate admin-guide/cpu-load.rst
From: "Daniel Pereira" <daniel.pereira@linux.dev>
To: "Lucas Adryell Ramalho" <lucasadramalho@gmail.com>,
 <efraimvander64@gmail.com>, <corbet@lwn.net>
X-Mailer: aerc 0.22.0
References: <20261225175743.50073-1-efraimvander64@gmail.com>
 <20261228231906.10891-1-lucasadramalho@gmail.com>
In-Reply-To: <20261228231906.10891-1-lucasadramalho@gmail.com>

--4709329e6471d1e32ab7214907908fabd4c002ada3a45d6ed22ae994d014
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon Dec 28, 2026 at 8:19 PM -03, Lucas Adryell Ramalho wrote:

Hi Lucas
>
> I tested the patch on docs-next by building(using make htmldocs) the HTML
> documentation and running checkpatch. The translated page
> was generated successfully, and checkpatch reported no errors.

Thanks for testing, this will help me a lot with the review.

> I did not review the translation itself.
>
One request for next time: please always reply to patches in plain text
and keep the history, quoting each part and answering right below it, as
I am doing in this message.

Thanks,
Daniel



--4709329e6471d1e32ab7214907908fabd4c002ada3a45d6ed22ae994d014
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE0pV0SgpuaEtg7BiSbAWK7sy8enwFAmsy8CoACgkQbAWK7sy8
enxYFg/+J3PUHkRVCW79yL1V8PhmVK/U+1YBPQid78mdPvZrqwC2ufHFX2qZsO+T
zY4q69v1FuDYgGMAyBhsfLIc3nW9d8jzID6HJRh5QR6c7+ChRlQqYwNyp0kvlUrN
OdYLYkL6lYfcO7sWGm9G5PzmGAMgrsmmv0HHlltVcEyb/msfXkALanZgte2aFCkg
XD6ULHC8R4Ax3VTj65uZFPk3K0TtglmD+koXG7fkjzDUAqPZE8tPi1NsMwe5iHRu
u0xKYgoCS4i11HgesxrrSGo6qmthuw3NSbbv+bz3J13yPI8npBZABQuVnJjs6LKG
XDfqU2IKikm/gE8hfXji6O3kneI6hUuBo5mGeMwDdiQ+ONuUZRT7p36P4dELY3SF
qHv6EGD/zevXJ5z24TOXxTAiQX03vWXKEPUywvuWBT8egh+6qui4IoPDD4FIu9M4
pey3oSjlcQ6xgUColwS74+0JvME6deoSfEjKw2mt2clXWGQYuMNCKY++FUQqyAy2
0e57f01/9ZuysFky0jPCs5vxbwT/o+URhzFFXEUMfJPeXctW2CXTDPSJSVW+qSj3
ZKUX5b7XeUwqouyKyR7LyZhNoMTF3FE/akOvTSzXDrPeer4iUZjBfSG96A56bwIa
J3lJuECPNzm7EJoYuq8pa3cYKT2SYhaCGBpMXOBUvgDVL5Sp25w=
=Nodj
-----END PGP SIGNATURE-----

--4709329e6471d1e32ab7214907908fabd4c002ada3a45d6ed22ae994d014--
