Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438774;
	b=RGoUX8+SyDOUKXjz9I+QN46OWG2MgUWxMC0tvS8bmOdgD/hjInefmO6YSFr0pzxtfRbm
	 3gfI2LBoUTDN/CurZE03QW6YVvDUIGB7aKlte1Cmy9KBAI/epD7wQpjK3VZvSFYK44fE1
	 iYDPQP8rIsLAOTl8RAqX5fao8W3tIDuiWOO8t/pHOhyCgRr6p7JtbI12EowqKwyRJ0827
	 3F71/WcA0nj+v5z+cdksroQuDE59hmxo0lrK7qLUWuZl1asAYJwf4aDNdDA444BHHUCzn
	 cpZnQFcrMYkw08pYxU4UX+N3NgKaRQP9oMhjrQSH+fRjwsUG9/6kfQ4ApOAI3IctakA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438774;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=LS7qzKrcmrJGoKzAR2/xfKf7czAYS8WHKcOHkvCPej4=;
	b=kkexOVoa7oQ6u8KHpnYk1zLKw9P8lB7uTWo1ypZ6tmZAbN34OzQxPE/xz7S1P1kcBk6V
	 gpIF3nM9l4jKX1XVtxx8TySRUFFpQLxrwbFQQiUA01jinapMhy6Xhmzp/zXCqg3yWoGSZ
	 eoKK3n4Dq47nZ1SAYM18s9uP7u7z859Ilx2/sdr3vN48KTf4yy0W9Rzm3/3xWQhqjkJmv
	 AkHl6XvZatq3DIjAG5YpGkuuLIWE3HRj0Uc9TJbw2rLqAMcoZPHIo2VQTo4vDRh5kQY+T
	 +qESF0o6EQFYUNLlR9m5h5G/rzlsTiqwprxoaznj97Mn2jSeYpPeUVWTm9X81y0MJQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=yI28gkH4;
	arc=none smtp.remote-ip=109.224.244.24
Received: from mail-24424.protonmail.ch (mail-24424.protonmail.ch [109.224.244.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FA63606A31D
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 16:32:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FA63606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=yI28gkH4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797438761; x=1797697961;
	bh=LS7qzKrcmrJGoKzAR2/xfKf7czAYS8WHKcOHkvCPej4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=yI28gkH4bM1EHgHOgtxHYEHnNjIXjat+UAYXs7Ex3QWeRLxMS+eIG6Bil2GpX6Zta
	 LP9YInSGwncK5ixS2gtrYBParQzuORc0t0MCNe8JWBNX/qf0GGLOt4xxkjBSq1ySj8
	 5g9+SUCwsloDfJw/svg4Z0m8xaRDmvzoz3oVIlfZEZwGEMMj+OxJvSUM1+S/N2WI0z
	 SjBbhx3FcF0fk4t20dJ1C04KqbBh0/ieB9iDEb03w3BxPPkdzeceC/3BSAZNpqE+Op
	 i2RM3t9bPYPEi3/TlAVzuNGa004zTFcl5KH0brvPlQ2xWONNcGBdDa/p7CFaVrL2OM
	 Fy6courr9NG2w==
Date: Wed, 16 Dec 2026 16:32:36 +0000
To: Guenter Roeck <linux@roeck-us.net>
From: wizard28 <wiz28@protonmail.com>
Cc: Sergio Melas <sergiomelas@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH] hwmon: (yogafan) Drop nonexistent second fan on IdeaPad 3 15ALC6 Ub
Message-ID: <s8kKc2LsTlKFjGWKMBJzqPbo-EBHRrA2GT46HB3PClQZXO8lNR3mWG1Mq1j7jJ-L7_PCy_UzIHPQP5V1pxtJHKMY-pwnJosMbAGHopCWKNM=@protonmail.com>
In-Reply-To: <1cc7241f-959c-445a-9890-d76f0480e277@roeck-us.net>
References: <20261214-yogafan-single-fan-v1-1-d2d40702b7b1@protonmail.com> <1cc7241f-959c-445a-9890-d76f0480e277@roeck-us.net>
Feedback-ID: 34868085:user:proton
X-Pm-Message-ID: a875e6db6a6dad5bb900bcdada1e32544928ce18
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

> I was hoping for a confirmation from Sergio, but today is the last day
> for me to accept patches for 7.4 (and for the upcoming commit window),
> so I am going to apply this patch now.

Thanks for applying this, Guenter.
