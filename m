Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798487043;
	b=PYaLY1mub/OeK9NZF5G6LoJi7TlgY1TBIbkT8Sxl7mK8SZzTRL5dylN7sSC5dGFj7vtL
	 RPibIHbM2vBj2k5ho2O/mlZ7NpWBQ+3jFWSLihCALhW6i1ySASLV0pzTizikpZEL+3M6h
	 Ec6WNH/iHHwMh29bQP/38tUMlEquaM/O8k+U/KImI3C3RfijGeEeH/uiDKWXARdCTkPtK
	 DwXTkcWfpy+dYgah1r1pWKrWSd6luwGwCtuIWdoQ5KxQCOHmnkWeEuWYGmC47Kp53nM4l
	 dtAC6k5ik2bSuNALY3BH8WSRdayuAuV6CU83qbPmdG+aCeqLq7/E1nwMJEe8Lxaiyew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798487043;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=JSRjdpYA+BYDCcQ4Cb9wlbfcTvvMO34QCeiU0dCNww0=;
	b=ZvGvChBLSkS1XO9KcS+SM9QEr+lgt/q1WyCDLysBi4GjjQCf7FjDl/kvfZpMCiQqyA83
	 B8s2gQxLWujGyJihUEPJgCAF6LtBgIvH6WFeMgBBT47M3QFXkdBn9fp0tI+9nB+Es/Ybb
	 9WP68S266D6TqVpA8fbOHeThrs9h4+eoilfJ0Ai4XfSymAW8K0LSA4pL18tsAPRRP4VhO
	 BDvHQFKaEo3niHThc+kUTikwlIkVZu5WVBht1IYx2A5gQO3nobzLM0sNoMrK7A3xPorgV
	 58JPe/VPJ5Kh9pgYIFfgajlSB4i5+pJw4c1ulJ0oz5DAd+qAkupqqIlDMuuGXB5W+gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b="LGbreg/i";
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72CB6606A31F
	for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 19:44:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72CB6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=LGbreg/i
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net 098F84065F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1798487036; bh=JSRjdpYA+BYDCcQ4Cb9wlbfcTvvMO34QCeiU0dCNww0=;
	h=From:To:Cc:Subject:Date:From;
	b=LGbreg/iOMAt8fbDt3o0RjezlDn8by0XzhpPnrrVWGpVv6nbJHuUPKgWrpTW3w7o/
	 EyIhUHUMrmnf/kD5CLayrK+iUgTB6ePKzSESPWBDZVdNQ2BCnGkhRP8xH3MsueaUOR
	 mEkX0MN96ogiEgc1u8hOZyq8COOEvj0uGjyMOhn8nMxWGHNtkCenxvI43mylr0l1Pn
	 nxQ3T/1A/NPuZIL1M4RtG0Pe1MMZ8Yf6yScnj4PDZqC7wQS6uUBqPlAoWhERLZ2GJ9
	 zUU9D5e+elyL/c/nUbyZfgrtYpQ2mWPJPLIQNIju2ZwpaRh6+vAfz0qHjZ0C1BwybW
	 2+Qme658WsZKA==
Received: from localhost (unknown [IPv6:2601:280:4600:9f::1fe])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id 098F84065F;
	Mon, 28 Dec 2026 19:43:55 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: ksummit@lists.linux.dev
Cc: linux-doc@vger.kernel.org
Subject: Acceptance criteria for documentation translations
Date: Mon, 28 Dec 2026 12:43:55 -0700
Message-ID: <87jykt5gxw.fsf@trenco.lwn.net>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

The kernel documentation includes translations into Italian, Japanese,
Korean, Portuguese, Spanish, and two variants of Chinese; that list has
been relatively static for some time.

In the last few weeks, there have been proposals to add translations to
Arabic, Hindi, Turkish, and Vietnamese.

I have been supportive of translation efforts in general.  They help to
bring developers into our community, both through the translation
efforts themselves and by making the documentation more accessible to
the vast majority of earthlings for whom English is not a native
language.

Whether these new translations should be accepted, though, is not
entirely obvious to me.  A translation effort that brings together a
community that works to create high-quality documents using consistent
terminology in the target language brings value to the kernel.  Somebody
who just uses an LLM to crank out a bunch of text in a different
language brings little that cannot be had by anybody with a web browser
now.  That kind of translation just seems like a way to fill
Documentation/ with low-quality text that quickly goes obsolete.

Of course, telling the difference for a fledgling translation project is
anything but easy.

So I'm looking for thoughts on how new documentation translation efforts
should be judged so that these new projects can be treated consistently
and fairly.  Which hoops - if any - should a translation effort have to
jump through before being added to the mainline?

Thanks,

jon
