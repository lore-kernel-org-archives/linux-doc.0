Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966741;
	b=1uMQ1tzSF2BWQ9fM+1F3+94WmTpu2z8BwztNqj6WGgaybJXfY7X0YjUM+VmOoR3fwZjZ
	 xfOoy4BnmajpolA39OmcWkXHgzPN0DcN7qqVFSVrhJiNLYi15+rk8eR/tlNgzyjdAAjVD
	 pyUpp5NNJKnGYXHp+ZpxmiepUkksIot/f5JpTlXtVzQsywLzpAfsQ1EZfkCaCHfe0Nh3l
	 6RB0YNnbsJGSVv9U3ghVnj6Vda7rdA8x4OiaHrZYNpNygB2GsmWLpzHOvvj+EXLA8TdoK
	 p7qBxq1PWYughTfSILpz3byvfvv9LY4xdyKyNBOvOSdYFcablq+KEmHFL40ce1APpRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type;
	bh=mjF/mId2INKlxbM2EGK7KF1QxUFoe7DX76JN+ZAKgYU=;
	b=cmaDhTFNQsC+L0HrS18kr++gzGzAdD0KAPiTkrv71GNeVnxYITFUdlLG2UJtE7YBxA0r
	 asbiGR637qCgEmYXKjMpwtFxFciT9FYMyWgqqFuTKIzWMeRKbizPnmLgXT7mMCgxbW0DL
	 7uBsEyx8qy7PdZnqab8POz1hS2BJCeZyw7ZekCUa4mdn3LenMAcGG8xWXvd8dFyZrO5GD
	 x24ULxcW71Gkhjtpe9t+ke0Ya+pS6LoVsYVj3mEKghEjPzgNcHx4zwawh/y/nnHPDlZ7a
	 aGUKT3d3dakfWGZl/FuQ9SG7Bn7yZPISXD5q1O1itp81tqkWOrWmkNkfCyGu9DUGK4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WMJkovLP;
	arc=none smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A4BF606A69D
	for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 19:12:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A4BF606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WMJkovLP
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-9a37de9ad2aso521813241.3
        for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 11:12:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797966740; x=1798571540; darn=vger.kernel.org;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mjF/mId2INKlxbM2EGK7KF1QxUFoe7DX76JN+ZAKgYU=;
        b=WMJkovLPFQEmLCD9ypUnHWDemijgUnw30MeQrgw6HcY8MyWWB3rPvEB8bkYcWFgh1W
         yPKieCuCBQ6TGOyWRfcfZZrJXcNGfY/2NCmjqxU1z0fVOZksKqp3PD6m3PyoSJ7LRZbZ
         QZ7SeJUNVmLqE1aqe9knbK24A1nNaWQB4bwI9sv3K8b1rTKmU8ymFTJcnKIa0UmMNVyF
         D3djEYPNGNW8KQ7/euJ1K1sqqwv7Qh0GoocSN/rCTcM4wb2IqtZEU9Itsc/wEc6NxFAW
         GV3EL7iNTunpTF7T2qH8sl5u8z37lXzJCj0t3P+IHB+tlOtl16kLCrkYUFQo2tMisTxr
         ViEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966740; x=1798571540;
        h=content-type:in-reply-to:from:content-language:references:cc:to
         :subject:user-agent:mime-version:date:message-id:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mjF/mId2INKlxbM2EGK7KF1QxUFoe7DX76JN+ZAKgYU=;
        b=W8iEhcfhmac2s3CxUNOQtdHr004CUdXShhrSFSd4W9OodWflA3cznyDjIgnKWRgW5b
         aG92LTOZVDrDrlMrahA8yb8xSXWL0DOoLawliw3LXF8WgEonJ5gGnXVHpecCV/lrWla2
         FZz+xHTb4iJpph6TtuNXOiSeu5PIJ4j2B7dJlxJdpYancDhQ48EhvhqUX9cBAESV2gVd
         taBtnBH9vxXui9eLwQQVt2j0Ac2jdomkRO8YPesn8vH6HEWYs+AKIpG7nV6KzSNAxiM6
         9p9iHSTyBOyfUoEyVxdD8zVm98K1Vp3rPsEbQ9/izIvHeYCrXYclHpSEXORnfcR1x/o9
         fwSg==
X-Forwarded-Encrypted: i=1; AL+hErFUXXn1i6GF8eZ7Ik1RXX6iafwcRkSz6e92RuZiYjHZ9IJwRvPrdX6N9OpMiZuTGyvLXkX6hmblWcU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcMAhlzDYgiCTseVimvfSkB/U1vz7ipgRx2JRMEp+UNY2J6FUv
	J06yoegy2OvQKE/cNAitqU7Pkr/ptDjIFezOh/Gnf9aOG/eo0+RFHEgM
X-Gm-Gg: AZFdTZdWq1sCRKuRp+RzoyszBmLRszgV1E74f9Nuq5BWQUlQprFZqjoqHgDFLFLOFWr
	l4kiYf6pnBckkphaXTS1PxDBPZJUJvS55ME3ygCaUEt2yX9FPb1Az4dZXpghbOrZ07JrJ9wHv50
	bNphGlUtAfWzfbU5Hm0gMR52FrBiwSJJVSML/mU7sY2akJpyyqlGTBiZxhYnTSZIhZiSGCe56j4
	JQLrRn0gwsi00b5LKTo7V3ga2XDsNWyb7NQns2SK4CEebxpDinKXljtyQOBn8FQBRADdYNlnczf
	F0U/3OgaLH/xNlLnTMC5I832boO0XplvR+b8/YIxMy7WJ2fblm6pLqOUN8fu+v5V3KKiGgd7qtD
	PteIUY6ZVFVNlUFNAZDIZ07NeYUnO0O/1QZ1mKjM90A+vXO43TphNackXYlN8FrkQ/Xqj8mt+ru
	wZwxbsifDYMF/NsbL2xNLbcrW9Q1GDOGuzcT3SEeftQu4q44jGHUSDRAQxKYwby5ctjcXPrg2bu
	8ntuIKBqQpxNjyxB0MqLIbTRQRP+Ta3pdTQz41py24WjKnLZqT7fGCwZwTHZ8jUKLlCBhU0MBKn
	yYaFrkWvXSM+6yr1IiyLAHTAk9sNCURJ48/jOnG4WLy5AAZ272l7V/6jy+U7GSegMVTl1BCoOiW
	76VuNg67LlL/joQ==
X-Received: by 2002:a05:6102:8501:20b0:7dd:9943:5974 with SMTP id ada2fe7eead31-7ddc0010fb8mr1031554137.18.1797966740167;
        Tue, 22 Dec 2026 11:12:20 -0800 (PST)
Received: from [192.168.1.181] ([170.205.167.19])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd9037a9e2sm3866071137.1.2026.12.22.11.12.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 11:12:19 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
Message-ID: <e06ba784-0987-4f62-aa53-76fb0368ae96@gmail.com>
Date: Tue, 22 Dec 2026 19:12:17 +0000
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 0/3] kconfig: check fragments before expanding
 defaults
To: grubian2@gmail.com, Nathan Chancellor <nathan@kernel.org>,
 Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 linux-doc@vger.kernel.org, linux-mips@vger.kernel.org,
 "Ahmed S. Darwish" <darwi@linutronix.de>
References: <20261222-kconfig-fragments-rfc-v5-v1-0-80e5089793c3@gmail.com>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <20261222-kconfig-fragments-rfc-v5-v1-0-80e5089793c3@gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------3aXkNW8CVUpi379TrarF4hbG"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------3aXkNW8CVUpi379TrarF4hbG
Content-Type: multipart/mixed; boundary="------------ZkyaUQuRpa0ggg5VYUMh90E6";
 protected-headers="v1"; hp="clear"
Message-ID: <e06ba784-0987-4f62-aa53-76fb0368ae96@gmail.com>
Date: Tue, 22 Dec 2026 19:12:17 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 0/3] kconfig: check fragments before expanding
 defaults
To: grubian2@gmail.com, Nathan Chancellor <nathan@kernel.org>,
 Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 linux-doc@vger.kernel.org, linux-mips@vger.kernel.org,
 "Ahmed S. Darwish" <darwi@linutronix.de>
References: <20261222-kconfig-fragments-rfc-v5-v1-0-80e5089793c3@gmail.com>
Content-Language: en-US
From: Julian Braha <julianbraha@gmail.com>
In-Reply-To: <20261222-kconfig-fragments-rfc-v5-v1-0-80e5089793c3@gmail.com>

--------------ZkyaUQuRpa0ggg5VYUMh90E6
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi Aliaksandr,

Thanks for reporting this!

On 12/22/26 10:50, Aliaksandr Samatyia via B4 Relay wrote:
> Hi,
>=20
> Nixpkgs builds kernels from an architecture defconfig and a shared set
> of distribution settings. Expanding the defconfig before applying those=

> settings can freeze a default. For example, if B defaults to A and both=

> are off in the expanded .config, enabling A later leaves B explicitly
> disabled. A fragment applied to the original seed lets B follow A.

Just noting that there's a caveat: B needs to be visible in the frontend
(have an active prompt).

Anyway, I've looked into how nix builds kernels, and in my opinion, the
fix belongs in the nixpkg:

Instead of converting the shared settings from nix format into a custom
format for the perl script to use, convert them into another defconfig
fragment, as the architecture settings already are. Then they can be
merged. (This is closer to what other distros do, like Debian [1])

So as an example, take these shared settings from common-config.nix:

    {
      NLS =3D yes;
      NLS_DEFAULT =3D freeform "utf8";
      NLS_UTF8 =3D module;
    }

and turn it into a Kconfig defconfig fragment (probably script this):

    CONFIG_NLS=3Dy
    CONFIG_NLS_DEFAULT=3D"utf8"
    CONFIG_NLS_UTF8=3Dm

Then, in the nixpkg, use '-m' with scripts/kconfig/merge_config.sh to
merge the architecture defconfig with these shared distribution settings
without evaluating defaults. *Then* you can use that perl script to
answer the prompts.

[1]
https://salsa.debian.org/kernel-team/linux/-/blob/debian/latest/debian/bi=
n/kconfig.py

- Julian Braha

--------------ZkyaUQuRpa0ggg5VYUMh90E6--

--------------3aXkNW8CVUpi379TrarF4hbG
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQT6qjll++tIFxF8TUPElYPCBXNxIAUCayrLkgUDAAAAAAAKCRDElYPCBXNxIIqY
AQCYSmgxe/JtYNqDw9bJWgtqrV7FR3ZHuxbFBDoLUQmbsAD/ab40+Wbt1XW+sUR9+glKvB4PE/MO
0kY+xJTpIbth/gU=
=xyBx
-----END PGP SIGNATURE-----

--------------3aXkNW8CVUpi379TrarF4hbG--
