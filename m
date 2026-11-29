Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795920461;
	b=oOM2CBdhCogdb/gOhVTyjy86JZ+hnUisJssk8vGS3M1uCZSLzqq0uB/8fFBWPJWQ41gp
	 ZeRYCt4fRfZ8vrs9GEdv8ezCwOFqLpw/8Myfd33aLI8GY9dv2Tal3zCcYeQmAkzjwCqAO
	 F8iU6Vkz9dZf4RJ7yKnobZdRgjFq+J/1e/wJxwcThtLtHJFCwOWKpzpOHDnBYdYJRJd11
	 ZhX54dTW7UW30FlYAx5nCRr3+sgyWbAK/qqGdTH6oj509qFb1OOO0lDw9H+5XU2JjdCwg
	 9Ekzre+102pwD97QqXlgv72FPGqQavudKPLXRqEpdLGUTyJ4LW87DwIxT8A2LnXRkuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795920461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Subject:From:To:Cc:X-Mailer:
	 References:In-Reply-To;
	bh=Msa9y+Lnurq8s3XHO9Afqc1ZAea1R/WIFQ63LMjBK/g=;
	b=eSYlJGQBfYUiIxK20mfq8U8mYkW+3NM+UWi3rTAGM/rW/uG9LjlDXnL1ZUidojv5Ufmf
	 3fdShaxt5R+iEaN98O6YClXQbtvix2Ad1lueKD74A9C3/FALw5793X4423GBAF18A/WD8
	 KjOBly6GM00L1pNEdu5sRIqKWNTIa8qJ+syfeuvOw8JOE+yoRKY78aV0xRxmGkZoV3cH+
	 /yot8+WrbT3ZmSKfMiy2U5e1giUgQWtm2uI1TP+uuaz449C8HC8DT2NkccaI4MQJkeprg
	 8vq8IndRR81Y1sdWg/IUFiaBvyt/JDlEy66/0MktdN/SGZ52YGcS+wQhk9lIY8brHMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="td3/sl7A";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 097CA606A323
	for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 02:47:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 097CA606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=td3/sl7A
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso8268408f8f.2
        for <linux-doc@vger.kernel.org>; Sat, 28 Nov 2026 18:47:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795920459; x=1796525259; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Msa9y+Lnurq8s3XHO9Afqc1ZAea1R/WIFQ63LMjBK/g=;
        b=td3/sl7A+WXuvoEEo3h2Z9rc6FUdbuWy0Ivlw2vEzRaO7nupoRNHidLn23X0Jx/IyX
         dAyrka2FGwvYNYJQLyzdeL9/vUr6f98tPF8fsCcwR7iuJoFfJHldLROzB94/CDglD1Wa
         MSx6XCK2UHna/xJVwHUG/YbJY9qKXJXiIX+qBzc+gPkrSBxvt/cjPpijFYK1sFXB7KqP
         5GKNjtsIi2XpeqXNWZyukNIscIVYzxQHgDZ8k/Gag/BFS4bk9HX3glHC0fu+MC9JZ171
         jm9crWQfiRn+ults2Jo8ZWSUhdaQ/91LFzm9iEIEZnhmaPz9eRUmzoX3OgiIxDQao6Tj
         Bocw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795920459; x=1796525259;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Msa9y+Lnurq8s3XHO9Afqc1ZAea1R/WIFQ63LMjBK/g=;
        b=bBDPIMVdtXLlkzA5ggf6/rnoJNHj4VZAjaocj77434JAKsOz4WwBkg1xfNHccrKNzk
         M01khVBbAHWKs+Zr+5bsUj5Fm8if3CY6QZJ5mcA/hKCrP/29OkZTe4X29zS1EH0A+Oju
         go7ao5TAzmgEjdXbKTgn2yrU0I2BYkd6MXih4Nn3n2iqJt5pvctfrcTaNMSpptoBWhqf
         iEecAb002CkoYWxzSaWBuKBYeh9VRMrgIPM0e1Gx+qjWWz4KVg6LgNI+BedTwFdKAlQ2
         RvW7U+f4SLdzUf9HqQAK/336skOCst7epjlSOH2GKRfyJuTSvcq9f71l4sd+ayj+BduD
         XB/A==
X-Forwarded-Encrypted: i=1; AL+hErEt5L1RWD5NxTcaFq0oLTmys8VDfMZKp3MUIQq3pfuGmGY6N2fHAvDA9qLl55qPsGx5zRek545ribE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ytvhZCLxteKnhogkU0OddJngnQPwxXoZSc1ILXZ9U6DFmD5d4
	lZgF33K2dmNFe53Dw9aodWmM9ZKsq8O8dqbqrlX8fmVJwDsjg6rQlIZ3
X-Gm-Gg: AZFdTZdEbKy6uC2xYX1h24X5DDK+ObqE494041Of2ZrkI20aF3lnlILV+FgtdrhZmMz
	0plc1izQWOXYa0SO9C5LIxnMqji0iPZxlDfdm6ys7IkSzMym2TmGNZA62g1u1AdcQO7bShplAJ1
	3rW+xTO/Ast65Ps3RD5Allmrbmrb/S9/P2YfzsRaQ4JcWnVJ82fmfgm+JFb/tX8NxHjVCFC32Y3
	ytiP0AJN+JCZxguNF3Mld9UXzrMjxTCX6FY0XyiblWbIUT7VgieCYSdF3cMup1H+SYwMCXb+XEy
	ic5wObIuKACRyYEHT+N9gfloPoXuiQ/cYZl0VJpRcPq4nvVxajooW2vbzsW6Stqa9GqikYWLQiu
	RrDwRr69hcgj8Glk5bkgAimh9eIVpW1S5p6ONBzeoFdPv4M3Au00getdMSQy2rX1F+EqVJC2zQk
	TcsVc2FPOII/zmDgyhr3K4Z0xR+km8F0cQVDbwLpa48/z0Rj1O9gjwisUE2rUjDLJAM91Obk5LC
	Tbg92RA+14kbkFLrTxubYTV9epjVpR3t0H7bOIjNS7VCvBPLGjkAZ3HCoyg9p6eMYTl7mtxsUe/
	p+Blc9C9/dDOPmdz+Uke4JA0usXRe5rQzT7IY/IrF0mIw3SjCjIYvWjK6Rmfwyg5PkHRaSmBBAy
	3zO0=
X-Received: by 2002:a05:6000:188b:b0:4af:e519:cce8 with SMTP id ffacd0b85a97d-4afe519cf4fmr48254184f8f.34.1795920459360;
        Sat, 28 Nov 2026 18:47:39 -0800 (PST)
Received: from localhost (93-38-122-106.ip70.fastwebnet.it. [93.38.122.106])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf680fsm64385658f8f.14.2026.11.28.18.47.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 28 Nov 2026 18:47:38 -0800 (PST)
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
 boundary=2648e8354ef50a834f504b04ca2401bdf82b4ab542bb085c44555fe89b44;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 29 Nov 2026 03:47:30 +0100
Message-Id: <DN7CO169EDVY.1EYSF07L5VNGK@gmail.com>
Subject: Re: [PATCH v3 0/5] Add f*_xflags_{rw,ro}_mask flags to the fileattr
 API
From: "koraynilay" <koray.fra@gmail.com>
To: "koraynilay" <koray.fra@gmail.com>, "Namjae Jeon"
 <linkinjeon@kernel.org>, "Hyunchul Lee" <hyc.lee@gmail.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Eric Biggers" <ebiggers@kernel.org>, "Theodore Y
 . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim" <jaegeuk@kernel.org>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Christian Brauner" <brauner@kernel.org>
Cc: "Shuah Khan" <skhan@linuxfoundation.org>, "Randy Dunlap"
 <rdunlap@infradead.org>, "Chuck Lever" <cel@kernel.org>, "Jeff Layton"
 <jlayton@kernel.org>, "Jan Kara" <jack@suse.cz>, "Alexander Aring"
 <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, "Andrey
 Albershteyn" <aalbersh@kernel.org>, "Amir Goldstein" <amir73il@gmail.com>,
 "Miklos Szeredi" <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, "Lauri Gates" <lauri.gates@gmail.com>, "Christoph
 Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129024233.2361718-1-koray.fra@gmail.com>
In-Reply-To: <20261129024233.2361718-1-koray.fra@gmail.com>

--2648e8354ef50a834f504b04ca2401bdf82b4ab542bb085c44555fe89b44
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

...
> [4]: https://koraynilay.neocities.org/linuxdocs/fileattr

And of course I had to forget something.

https://koraynilay.neocities.org/vfs-masks/fileattr
				 ^^^^^^^^^ correct link for [4].

> [5]: https://koraynilay.neocities.org/vfs-masks/overlayfs-fileattr-bugs
...

--2648e8354ef50a834f504b04ca2401bdf82b4ab542bb085c44555fe89b44
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCawuSQgAKCRDmj22qf5IG
XGkRAPsEQIKTw9jQMSOJEVyq+lWPDBymiyIaGRxCy4XCrSCNhAEA6qucYhcj65pp
AV+gigiVTqiLvrc72bQitX3xl08o9AQ=
=/3QR
-----END PGP SIGNATURE-----

--2648e8354ef50a834f504b04ca2401bdf82b4ab542bb085c44555fe89b44--
