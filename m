Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373763;
	b=lvoEr0eChSanPDsGabkYcOKogVcdC6//U2oy27mhKS5EINXrHCNPX41svIJ5s09cQaiv
	 XqaIcsxFaDP1WbuuWOxST0X6cYNJvkPoCTrLvnNPO3A2koKMSa6YIjgVNMSROFf+bln9r
	 pekLlkRKQaCK/49blj0eNmk3VgHLMqoR6uHmElqkbv2aXOvjIxLEHJz27uVsbMdNDBvqB
	 AqECEZq2pMrU9vT8r8o/eA5IJgeZ4kk0kFOwAdoQe8k5JIj3uhlxfFMVglmOQbU3tpDjs
	 zKil19fh3sS9BDXgSZF5fdx5OE3l2NIhAa/51nHNfjisaFzITwmg0rjeC6EThT21RaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=FWMTE0n2+12tUB/lUTp8+x+Rs2JpRN5zOdbYrh3FLI4=;
	b=zpwAyWZQ2vncrC+fagxeJaUsdL2Oyl0Lh3lU0XPJps40R8igl7xVjQV8zez6HaJCWw/F
	 KHg9IzeK8kZTEel4Jp4WO+nhORdRBG+qfdsugXYU8oh5fa7RnYsh0swEFx4aWVWDklmLN
	 9250nzhazIEcGqQy6O6rTrhHnMc7tXdq9Ma9MKIlZQm3lQix/OnulHO0ptaMyxUU0SMo/
	 7LolQm0hCOhNZ78AH0ley+p9udGfTljDC+NsY/zc9kz3a+1RLDJNESe5IlB9gkbMkGymd
	 BBYlPCbKM2Ts1gzaRHQb5xGtgFNJGKvcRyvoEsUP1bzPD3yBeA2byHcpvAl1/g95qGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WDY2iCyA;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FAF3606A697
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 08:42:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FAF3606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WDY2iCyA
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so5580395e9.2
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 00:42:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796373761; x=1796978561; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FWMTE0n2+12tUB/lUTp8+x+Rs2JpRN5zOdbYrh3FLI4=;
        b=WDY2iCyAx8M7kfPWYy2WNW0mDjVysbM/1bieFkG/FiJFYcDitDPLKw0etDgI1Fifo1
         IBLnqdyFXvaAKKBhDVIjfLBoX/PEqP8jZBMsDKqZSvsNU9PAopiqwk2kH0135PEUv5oJ
         g32fq35UWEHQ+i6fYvMFZZELvMAqa7+m3o+XzSYd6PBwd4QoB6vCK1huUEWkT4N8zqlx
         qEjc3wBq1fqOpL21llUAjXgb3BQTWXIHV98y6L06+dgTCD19/Rhu2+Gli71yYrLeeNR2
         bIu3kXWpsYpiBEUjgj1bma3Sv9MpoGGm8rRu48oE7NDOTyGxlnpbJCte9F6NKFirausM
         Id7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373761; x=1796978561;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FWMTE0n2+12tUB/lUTp8+x+Rs2JpRN5zOdbYrh3FLI4=;
        b=Boix5GanDjuO1to+zpgM7PFb5ndLjgm9AxeIIlspqvrYI+i+UYIDyjhXfRUfWPmqtb
         +VvjYPGtJVX8W+ql/Y8uswPEUO+AumB6hSF9SiD064rCPivneiboXkwnFO91uY/YbSJT
         fQ4S6CnvFbBi9TFzE2stcv4NRzTA/bceBEbY903urg+f+7yRYW7BS+61+d3LpqRZjvT4
         9WaYaOVgwzYywBBjYg9oT+LNutTs9lxFSL0nBVdvhTRdPGyVYrRwvJs0iqYjCDfGt3Yi
         MnQ4N2Ne1eplXmd3IABrPrevqc42X4o/BrsMdZpPeAKTZTIxJ06TD2rHz50B4lOyVpzU
         +Sfw==
X-Forwarded-Encrypted: i=1; AL+hErEHwi540wwAfDkH63yQbPaW3eYm/mjhjV6rMrUb52X1Oq9LDP5o56g4u6aSkRtFPyVzVDAtxIvQnVY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zZU5SQFdCT8ew0zrG9qeOzfNZ66AsjrDGcB/4brdJADvBk9TA
	77DAA4WJIwaErE6xlCeq4pCxE5CqPBv/gWvm0O58sI6ZOApiLJaCxnsXuBXyftD/8Go=
X-Gm-Gg: AZFdTZc+bGI5aCqC+JUIYhUCNRK/PWGLgOTR97BAGmJP1heh2mj1fNfV6eu3+EIgGjK
	+P4pxHpkKNwLzTi1DBmPBIeRa6O36U9guA7cysGy18pN4hfbYTxHL4o2WZewSAGb29aHIX+IbaE
	0t+Mrhe4XN73r/PjoC+pC8kWlY1QQz1sY1JhvPGJnCjjjNCPk4z/nXRZyFjziqNXN96st/qBYCd
	wuv0Svv5+vkeY8xszhQ5+VTV8uhJdi4soLHORwW43u9ESnK+mbG0dDbiPzESqO/7dwWPKUC7E7D
	aCmVUZ13TQdZ2CprtuaWifL5BQ9DFZciq9SAm7X8UCX0qcX16FdjZVzJaf/mff35BDwzkXM5H0O
	HOXLogvLU1Y1C/vz1Va/PWGx4ZcYAjLh9+QJLK0Q0GUhvqZq+fLxur9BFR0pKRv3KXKCJjHSJUL
	zZ1EvhYpSxi5uDbm95UZvgwLQ3lowj37iK14Az+9lkqaf6KKSfTolnJM8tGu+uSwBzESFgsvTCd
	T1vaGcrcta9N9zm2plQHsJuA4Qj2xnCjAlwQgPGywskXnMArb0jTZW/a95pcH3HgvH45+/OnrwK
	Oxjsz6953SXD0R6xTLa0csdRIQLFLlBawnVBYAeHiByJeOV4oJe87h/JfmXGviezQXFdzMohc9P
	jZgDGOBOo5bwpvWrGvhpdzA4bPyZ6ydfefDcZ1w==
X-Received: by 2002:a05:600c:354f:b0:4a1:f377:5c68 with SMTP id 5b1f17b1804b1-4bbeb8d0d7fmr21078045e9.34.1796373761495;
        Fri, 04 Dec 2026 00:42:41 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbe008d0c8sm149028095e9.6.2026.12.04.00.42.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:42:40 -0800 (PST)
Date: Fri, 4 Dec 2026 09:42:39 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Michael Kelley <mhklinux@outlook.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Bradley Morgan <bradley.morgan@linux.dev>, 
	Armin Wolf <W_Armin@gmx.de>, Masami Hiramatsu <mhiramat@kernel.org>, 
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>, "driver-core@lists.linux.dev" <driver-core@lists.linux.dev>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"linux-trace-kernel@vger.kernel.org" <linux-trace-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 01/10] driver core: Disable driver overriding by
 default
Message-ID: <axJ84yCSVTs8rdqb@monoceros>
References: <cover.1795171088.git.u.kleine-koenig@baylibre.com>
 <f7b5c6319203d288a166e6f811c6ea07e12d5f4f.1795171088.git.u.kleine-koenig@baylibre.com>
 <MN2PR02MB6863ECE0C9CC59979692D2ECD4782@MN2PR02MB6863.namprd02.prod.outlook.com>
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
	protocol="application/pgp-signature"; boundary="j3pyhah672jtsd7r"
Content-Disposition: inline
In-Reply-To: <MN2PR02MB6863ECE0C9CC59979692D2ECD4782@MN2PR02MB6863.namprd02.prod.outlook.com>


--j3pyhah672jtsd7r
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v2 01/10] driver core: Disable driver overriding by
 default
MIME-Version: 1.0

On Fri, Nov 20, 2026 at 08:07:28PM +0000, Michael Kelley wrote:
> From: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com> Sent: Friday, Nov=
ember 20, 2026 3:11 AM
> >=20
> > Driver overriding is useful only in a very limited set of situations
> > and then only with very few drivers that are designed to support that.
> >=20
> > Disallow matching via driver_override unless the driver explicitly
> > allows it or the safe guard is disabled using the
> > "allow_driver_override=3D1" kernel parameter.
>=20
> The "=3D1" syntax is no longer accurate.

Thanks, will be fixed in v2 that I'm preparing.

Best regards
Uwe

--j3pyhah672jtsd7r
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsSfP0ACgkQj4D7WH0S
/k41MAf7BqAhGgboMRAyMgs+w1NXdURsxNXGRWaVAFpvgUucqnS+l8ijNS7424PB
P/Hoh480z/pMwiTyBupw67XgULruuoVsUxorHzveciR+9g2zrzW6qHbaD2R1Q4mR
6M6OGqlnkCj+9m7rGjNgEe2vp+A/plMkNCdClAJuWjONk/SqkXWdebGle6KefLZ3
oJi/Ep/Qqn1EqiVtCoUTxyBMkM++Vj3NPiPvKupThXpc1VqA3yQVs7xGTXItIbi/
g4iq786rPsPyGEx32YNkykkmoCYsr0Zx8vYMri1ns1z5tKun0oq7uN0/FWY5Is38
2txI9n1jXgLLyXDU/nhMaFJuMr1nzw==
=fVI2
-----END PGP SIGNATURE-----

--j3pyhah672jtsd7r--
