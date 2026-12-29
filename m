Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798564697;
	b=SKOQQy+MxdQXhgOIWDq8fAeRSz/QSsDIVjmFMe5XEzQKX062QU0XtMZRonyNKSzG/ive
	 FLZIO9G6hX6uXhaya5L2PP0O64dlD+AvgIj4jt+RcLrKD3aY5ea3jBu7cZ4i1tcWABl+M
	 OUKfqZx73ueYm3DYuakB5omeTHdkIN/9mP+HxLC4VIgAIHKC3kbguNRVWQWN2DlYCShrr
	 xFLeTNeLVh6Cu7KTODKrsAw9ku/NbzHfxShitkiwgpr15cjsoh7fK17k4KD4+30wURB3O
	 8mlT0egXEz0mhtu1Uk9OaW6bGO2Tpn7EW+cs1GmgiiV8w7xy4ImZjlvSCTZSsT/C+QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564697;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=YZBGhhXI8Br+7d0pTdZNv1m7gA2nvYsgcDGcpIe9WpA=;
	b=JFoEFARhIeih7uBYsnbAyAzYWMM52ZaQCSEZptfl6fGrIaHezfesqwVAYNi/3v1nBkkL
	 plVgyemEWCCiJcgC9Fgj0baY1OYtdzf+qi8z4pVokyez77E3+VOOaG55QFFu8ijLSDlf8
	 jRYSlrN1j0MPtuNAeR/685RG2JWzpXB2DsIF1B8dkwjdLcMA+jHz4J014H3wvW90jD8Y0
	 rdEeVEFVYZ2hKlzRpOHuVhlFNTXA3WstNOoIkDioke6VRboOKoAggn4P4QJ/oBg4rpTjJ
	 YEaAZnNk7AwzvEf8RMr/rqARhGo4Y8lgHzPIBcsZv8NbCMYk8fLkMp/SevB8YjZ7rhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CPHbdywC;
	arc=none smtp.remote-ip=91.218.175.73
Received: from out-73.mta0.migadu.com (out-73.mta0.migadu.com [91.218.175.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C555606A335
	for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 17:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C555606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CPHbdywC
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=lf0CNL1JIfohbHx6ZopV4gsFeZ//SaeeR+6QcOx8Bpw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798564694; v=1; x=1799169494;
 b=CPHbdywCyoejZo5iOKVh58yIJAWBcCN+7ZVgxWJeazVhCbacuGngAayFai/oN3P7eRVth+Ev
 zwM9Wds+eB1Z1PaWPGJIAlxI/Cuowhw5Az28cCO4TXqQVUAikihBAPNKcsknxZFUZvaaxXXukSJ
 rPUKOB91rSDD5V8ZzxJWyAWc=
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 03fd9f13c638a331;
	Tue, 29 Dec 2026 17:18:10 +0000
X-Mizu-Trace-ID: 03fd9f13c638a331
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
 boundary=ead28718e7daf4fde679b12363de2a270f69987579f3a4d8dace286ca19f;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Tue, 29 Dec 2026 14:18:00 -0300
Message-Id: <DNXDYVR1LFNS.1MJKMH81NW1HP@linux.dev>
Cc: "Shuah Khan" <skhan@linuxfoundation.org>, "Randy Dunlap"
 <rdunlap@infradead.org>, <linux-doc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "Lucas Adryell" <lucasadramalho@gmail.com>
Subject: Re: [PATCH v4] docs: pt_BR: Translate admin-guide/cpu-load.rst
From: "Daniel Pereira" <daniel.pereira@linux.dev>
To: "Efraim E. Vander" <efraimvander64@gmail.com>, "Jonathan Corbet"
 <corbet@lwn.net>
X-Mailer: aerc 0.22.0
References: <20261229153738.64017-1-efraimvander64@gmail.com>
In-Reply-To: <20261229153738.64017-1-efraimvander64@gmail.com>

--ead28718e7daf4fde679b12363de2a270f69987579f3a4d8dace286ca19f
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Tue Dec 29, 2026 at 12:37 PM -03, Efraim E. Vander wrote:
> Add the Brazilian Portuguese translation of the CPU load
> documentation.
>
> Update the admin-guide index to include the translated
> document and remove it from the translation TODO list.
>
> Tested-by: Lucas Adryell <lucasadramalho@gmail.com>
> Signed-off-by: Efraim E. Vander <efraimvander64@gmail.com>
> ---
> Changes in v4:
> - Fix the alignment of the right vertical bar in the
>   CPU load diagram.
> - Retain the Tested-by tag from Lucas Adryell.

Looks good now, thanks.

Reviewed-by: Daniel Pereira <daniel.pereira@linux.dev>

--ead28718e7daf4fde679b12363de2a270f69987579f3a4d8dace286ca19f
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE0pV0SgpuaEtg7BiSbAWK7sy8enwFAmsz60gACgkQbAWK7sy8
enwHkA/+MijLqGf+h1r1Y7XyKQ8eiv50FY19W0F71POwTTZ3XttqZ5gzZi9ISZgL
TZrDWTOGV8MHJ9tjwPJGjIK83qmTdMtdm4D8VAoXNBdNy7UsDK1gW/3ZSxWmf0x2
jJyGZARwN6zOSt/9wLoJWgPeb4sbTsFaEa3/m73NQh57206MwIPCjLkywEteXtpZ
7YNzUoXPGc0tOpYWoq/fmhJdx7EvJZs6SgAOO7ds9jLPUSqPjVYepLQ/2j0YLHnl
R8skr9o3AU8PVR8XSsOev+rYk33P9vcXPFIsdOgaUUQBxrNVx8TwHzkNV/T+LYeC
fuVbeLINhmPWN2f6mBbjxXoEWeT5/so+u50iWoqajM09sV/dqkKQvG4+cyp7eW5g
2voEkHFVEaAj8Rf+OCtUorGrdXbVomncoGqB6Wrq6APy8mrELj6Xn6XDD/7Ef/w2
H3JrZOyG9K+EBkPkbWWmw2atHZnz5O0qhPPgkli9oIbFOeaRdNMEgAVxG0pcuJJ1
t7Uh6DUPLOXdXFRUHMhCs4ru+M26bqrUdaRkE1I3YK9WIMdBUV4+0t8lY5WsgUja
qWqXDYgIOUSbnWssmMuo3EspPlXLpnniQjNb0rTVjFliPPKUl/dShNV2CwgNubSD
GGvIOhtWhK/zOxBbDqVby7iF7hoicN6XBABSbPCTW/aa7B/MeGc=
=nIGb
-----END PGP SIGNATURE-----

--ead28718e7daf4fde679b12363de2a270f69987579f3a4d8dace286ca19f--
