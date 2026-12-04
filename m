Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352101;
	b=Af49EikNelItbTWJJxed56qMFTW0iFwy2iCNW/jQoGgLeEWReIIu/5MviZQvQQdzB+hr
	 88AlOyxU2Re9c1oy23Fi6sNsORfIA4Tfr4TFkIA5TmIIcbTw6eFGUqYaEEQbw5RQrKh2x
	 wGEh8AGqTtiGq+sORh2izBGkPiy+1EMN8zQ7RpaYEZWuyVh0rbJ2TGiXpUeM9w5q39Lrb
	 ap/LAH43s9BzTF4Mqqlv5Jjf5Oz4/xpBA+wfyyH15XzODNbuC2UtXU8qVTMC8B6Bk537E
	 dSNtHK/B9+uipx7tPB+ValH/T9WbH/KVJ4E9YJaoqm3ZyrD6Lvgd2wNB7hkbon4Y9rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=3Abc2QjGo8ywXHzmIKeN4NPj5irIWTykpyD5uyDp3wA=;
	b=M6ay3xFCZbxt9pkvqHDD3uZoMZUUOXOZ9Caxoj+kolZ91EKSg0TQYwGAST3q9cqTn9dD
	 GaoH4rc1p84cXmdeNBDsxtI+ZHvmbvygag7gdaUDVKoqdUHk58wbjLLHuSw1IKbfrwTfX
	 UDg5aOBC+HO/gg+RCsLwA0T0Ywvzh/uxLasmyE84EOwdDk6J/M9NcaX2vV/kjALG+3gP1
	 eMwQHWK7p7ExA2Afcof6/9FdZOKnrmAcgZzUiyIs5WMZm5Ipn2gSkzfG9vu1mhMhecSSe
	 gVM9wLn6KClmu9jfF6DRLKTMNViYXb5bT6Bat6PK49KgkQgwDjtKYGruPBCPbdsgiyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mrkO+HrE;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B541606A32C
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 02:41:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B541606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mrkO+HrE
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso382627a12.0
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 18:41:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796352100; x=1796956900; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3Abc2QjGo8ywXHzmIKeN4NPj5irIWTykpyD5uyDp3wA=;
        b=mrkO+HrEr8u55ww8LvvzNwFxvHxmWXc39IzN1Amw3KB4wOd7EIjS79KeUYUzSalzRM
         vqyLAzjILTLOko/Sgy9zE5KtqEC9P1NZBS8iGBcixrqv7rXkWZ7RkaDxFn0m0EDXjW/Z
         Xdf5N2VKZZLNh6wJbQReFqvdOMz0r4XOPDcPPvhbMbrlogeMEwU+hJAx3k9CfDecE9QR
         QjNuZ5ThJlIxNO3NSEGaRM3NlKKdeGBVFd6WCdjelJQH53yC0HngGicRkbvEI3wsaime
         LS8EEe+jrNG3hLOtFrXXLoTd6qBDG07hF5qZcFG9BtvkCedHu1ZuMWwMxTMHGEMzPiwX
         UoTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796352100; x=1796956900;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Abc2QjGo8ywXHzmIKeN4NPj5irIWTykpyD5uyDp3wA=;
        b=z8pxptJcUag4H1ESdFp6AlqDYajGgGk50fUXcD+Oh4XmwuTMBGJet2ueGEkL2d7GDC
         uYIs6FVe5SiZqQ4LxabHAA4T9jocVrZXMIKgzCiDqk5dtaEBTj1gd2AGJo90O3ueCk+j
         mksK/OuKOG7weT0fw2f5Y4q5TE2K97IrEVtJISrAI8vE+c08f/741T6DJExjILJGJhz4
         GXMWdParPqkuPlnGOg/aAxPTwsq4QKg5EyjAnr+EpgirwAqixFeaDH4oHiY1esJ6CzJT
         l4Qb7VPB5Tz5XM2V3+nCHIQYsTPW/xXujlYlj8ZzVhroU1clYFR5aWdGJ757SfCrpGGG
         5UUg==
X-Forwarded-Encrypted: i=1; AL+hErH5c4F0pjzBMvC5pxRgQ5DbjX9pjuwGBmBWkXgrWtavo3GZ0VXOaLEQIcOLPl8pn0t0nSZ3XVV4BHU=@vger.kernel.org
X-Gm-Message-State: APuU4Z80HiuF5qjo5uGD+RV21bgYaIAG+D1DiPinGRLAR/B3xRwoDH7Q
	DUrV0WrLmZBn4EdIteWZGutB2DoaZnwC1VKSsXXvqps2NEV60b4L9C0UfszSRvGV
X-Gm-Gg: AZFdTZefIrQis6wo2L+O9WTqGjsvOZ3vztvzXf46SzeBMuJdxESStG8Hoh3YEYeSW9U
	3uy0Y8jlGw4BvyJN4YNnStskjuK6KYNjaxnVzRFZrSKmO5vl5ZI919/WVm4t84BYPenXPXRsmlH
	GgoIsj8cMLWSJkvXHlPtQzePCKlBApuANa/V61N/jAVzSXtbhv8oJupL3iPY0zsHg+w8FPFHAC/
	VNTGCmlEX/p9ZG4MGePMGEnWt6cJGa74b18WqU5WgCNpPzypkf2fw+cL5f3W+tiyQaRxqpmdHh2
	gGjavjZZK+l5O3EwUZGulKB3StbRa/FVTxqICesSmC+IMgQjqeIBLEGz/tbEf24/T+Suwh1H0w0
	x7+tSGFGPIBynHQxQ9/VzRIrSKkwk9Y+uIqW3JrB+xq8EsFtAszyOnbk9B8pXs8RUAjq43tu7xz
	YapSlXYNYEpGC+YJWM0VR2lLEhItu2Yh1Za2RMthJ+e3Czji8TCJdXQz3DTxBJUUTdBntpmYhBf
	JgFMYb+/sw2Vic4D/kBbM+1PXtVsLe4lusgLSVSugUIHcHJ9zkCdWXOo3QUDh/vXWZMu4KcPdnA
	v4wYErxe9/2BRik8v+RX1YKYBQ==
X-Received: by 2002:a17:90a:dfcc:b0:3b3:ec88:72a6 with SMTP id 98e67ed59e1d1-3b5e05533b5mr470529a91.3.1796352099684;
        Thu, 03 Dec 2026 18:41:39 -0800 (PST)
Received: from archie.me ([210.87.74.117])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12eb003esm513677b3a.37.2026.12.03.18.41.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:41:38 -0800 (PST)
Received: by archie.me (Postfix, from userid 1000)
	id 037A442527D6; Fri, 04 Dec 2026 09:41:34 +0700 (WIB)
Date: Fri, 4 Dec 2026 09:41:34 +0700
From: Bagas Sanjaya <bagasdotme@gmail.com>
To: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
	mchehab@kernel.org, aleksander.lobakin@intel.com,
	aleksandr.loktionov@intel.com, tudor.ambarus@linaro.org,
	bvanassche@acm.org, takano32@gmail.com
Subject: Re: [PATCH v4] docs: kdoc: fix struct_group_tagged() parsing
 regression
Message-ID: <axIoWDmi87DtZbq4@archie.me>
References: <20261203211616.10272-1-emmaonana18@gmail.com>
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
	protocol="application/pgp-signature"; boundary="PXx+mgj6iIx53kvi"
Content-Disposition: inline
In-Reply-To: <20261203211616.10272-1-emmaonana18@gmail.com>

--PXx+mgj6iIx53kvi
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 03, 2026 at 10:16:16PM +0100, Omokefe Emmanuel Onanaroghene wro=
te:
> kernel-doc reports struct_group_tagged() members as excess because
> the macro transformation rewrites it to an anonymous struct and drops the=
ir
> member names.
>=20
> Keep the tag and member name when transforming struct_group_tagged(). The
> nested members are then recorded as names such as fast.order; accept the
> existing unqualified @order documentation tag during validation.

Works for me, thanks!

Tested-by: Bagas Sanjaya <bagasdotme@gmail.com>

--=20
An old man doll... just what I always wanted! - Clara

--PXx+mgj6iIx53kvi
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSSYQ6Cy7oyFNCHrUH2uYlJVVFOowUCaxIoWAAKCRD2uYlJVVFO
o85kAQCzrgWzR1Aclr/6gIbIOs0oorZ416VLiwIbjFtsvDyj9gEA3p5L3+j7JI0H
LpTecRx7t+yZbPa4iIaC33oSbDontwI=
=v2e8
-----END PGP SIGNATURE-----

--PXx+mgj6iIx53kvi--
