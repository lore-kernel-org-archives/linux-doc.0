Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796438182;
	b=WEtwanvnSABJtV8t2Qd6dxDyU/zvHGowSMfZ8Fl3qHjDCvt+o/WbYg1gqQGmYqJ80fyJ
	 0vN0Gr6eaL6Ak6sXyv1RsX0DeVWWA4C+yVrEiZfQdla+L15rW2XHBWWllumk9BMF3n0mr
	 i8WRo6ZBjBIMD1QLqPN0RYkh7Md2jrzICsxBS7RhboJ3eMMnNi5U7dG0vc09OcdUyXMk6
	 KG5t6ws2Mw4stxLDIEyIIH+3FPwX0ggDqMxcZ+6atkBGWwHk7kWWiOZmvX23rwJu9Lcs9
	 n8rOG3CuO2jxDnpJA8L3wmtMlu+Wd8XRaNctsG95hJlLRA5R5qtDm1qL/aAmrg+Q/PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796438182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=E5Isl5STCEmlAagXGtmeMO4qDy6XDcalm3vr6sZDxeY=;
	b=rEmYXJcLK/DWaycarec0LUCvWVTNYmooGgsA8ao0AMQfDY+2YHjF+FMuFUVPbFkmQkMq
	 BXIsQA3QJQ0Te20xCyDPikLMrfFOrEFSyA3RLGud6EwQv98blFnCkCNDU7Yp4R9BrzAsv
	 Dj37xHeiZcX8TrsVVkh4yKvrUHm25eyWymvClaO4E+wKb7fMZdQOejFd99VP45o6jO1kG
	 lNJ5lGEVUB0WpDyjcUZ1wojPKnRYKIs1Ki7dCt2j0KIonLYVsEGZheYIZHaCn0sZL8Hh9
	 p7KvR4f0swDe17r6Mu+611uf+LTxmCzat8iRB/hL4/YGybhnyydiBLbiQDmf5bWtL8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m+6Qw8Lg;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B05FE606A32C
	for <linux-doc@vger.kernel.org>; Sat,  5 Dec 2026 02:36:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B05FE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m+6Qw8Lg
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8a9f9473029so961777b3a.2
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 18:36:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796438181; x=1797042981; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E5Isl5STCEmlAagXGtmeMO4qDy6XDcalm3vr6sZDxeY=;
        b=m+6Qw8LgElJ6tOTECo7RiFRe8A1+MmEU6iy//0tXoZHwCi2hWuRc+/oj1MRsw6Q6Wu
         xDOvtqMRvjhr8GZ1UyZSZDfa+qCPsc7pMqwpJ0eURGoU+PnZmeuzI0AxNYTNeIYao0sn
         Y8hEII8ZnuGgKAmvIVDEEQk1OyUwUGgQO2t3wETGU+uy8bd17vuRZOx0bVW/KjzLTm5z
         hOtpDryy7Y4cTj1chd3lhq8DBod8u2P1APKMU+I2BzJmOl0Ihni434FySC7DCLZSUJSM
         UiSgJx9drRrD/clRHmpthyVIxvxctE//UuBlDcPUHXOWLVMC4mGBz5C3fxo6OttUTSMc
         jlXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796438181; x=1797042981;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E5Isl5STCEmlAagXGtmeMO4qDy6XDcalm3vr6sZDxeY=;
        b=P6DETyOuVoohvVTxAdPF+NVyFFTPf2PvWZqPGbh2GEQDG0AfudjH/5YWxV8NkuD7zw
         axLFjatbLcNuCTC0ax445R9+HrB9wPAnm3721U0iXkkhHkU9oInIDr+yihMTiOxZcevs
         H8IvQ4+FxnpZoTZnJVApMx3TXd77TVQ+dpjBhTuE5Il3ViwZE5CZUBZrNdCLElMgr19g
         bhx2qQx+ToxRNwVXgr4/ZPxCZOlT82nruY5h2k7yAmln1Fcs1zArEC8ZZBFNIwJbSdYH
         J7iZYib3+2tfk+Tt0PYz7UTBRSotpkBD7QwaAlv8inblsHbQcgPN6Qkqc2ohb4+eZDFQ
         QhiA==
X-Forwarded-Encrypted: i=1; AL+hErH2as76wKoPhdMlfCJT5E+8gEeGlLU8D0e9kSznOF/1Y0fSVB45sY1HCo0awFdNzUE6MXtwT9PiQGQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z80c/+RiRwkhROrfWcRiwE7Zu6NMDyAdmv90kWtUQVn5WaXWLJk
	+2H8sHR1yy6vyVeKrMq+4hGGMuscyBlHgbkUo/VppIovTl6Hri53/CMW
X-Gm-Gg: AZFdTZfIDePnR+wTnQTK13nXOmVgR2Lkqz+wjquMWfYbB/D9HevpWLp1JuN+wgcSqFt
	Llgu7BkI53C0LdMBj4JBUupmySramRcQPYDM1RQkW91Mf70WoJjUAX9i3V+9sq057JxJcF2U5+b
	KfdeFrHrqLQyhphS9ALX1LwG6tXPIj5HpwV+boxDf4gLV4jxkiJMGt2hrPa4XjfEgoGTfWCFQTJ
	Zsbzw4qbuNZWOawzdkF/wmXG0lznl8RZiMoVYHyEbcyyF9vOXjnLtxEqQcmt+RR08JYb0qbF9Mw
	6wWpxYSePvlJWodQ1hBRFIHTE1hkRUuXNHrOzwL9m/MnVJSuIYy8M4tOtu6uN1pYB59SxQRfALN
	nf2P4cj33/thQ8KLBGbnPtOb/89Yko94qa6ObAqfaniAvtEVBfBmV7DxPGFCXv+6Yydk/YkSlL4
	LSNPv8WfpnH2suslHJHcWLxkRYLR+f9sc+riUydLQry75tOtiq7qwVUAL0sgXr7v1XX2jddFWjy
	P9QVABG/BjTF20gF290PE3WC8D1ihToZLsmyjnC0VsNpWWrx/SDVRm06xyZ1QRxvvUt8x8ZYvE8
	coH39n0tZFLhjj8Orm0FMWXGQLhgEStYKSU8YhRx01+5ivM/
X-Received: by 2002:a05:6a00:1a8a:b0:8b5:f313:9f40 with SMTP id d2e1a72fcca58-8de2e4d5b36mr3485500b3a.49.1796438180676;
        Fri, 04 Dec 2026 18:36:20 -0800 (PST)
Received: from archie.me ([210.87.74.117])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de13788da0sm2661904b3a.51.2026.12.04.18.36.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 18:36:19 -0800 (PST)
Received: by archie.me (Postfix, from userid 1000)
	id 42113424D93B; Sat, 05 Dec 2026 09:36:16 +0700 (WIB)
Date: Sat, 5 Dec 2026 09:36:15 +0700
From: Bagas Sanjaya <bagasdotme@gmail.com>
To: Randy Dunlap <rdunlap@infradead.org>, patches@lists.linux.dev
Cc: Anshuman Gupta <anshuman.gupta@intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Badal Nilawar <badal.nilawar@intel.com>,
	Uma Shankar <uma.shankar@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Thomas =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org
Subject: Re: [PATCH] Docs/ABI: drm/xe/i2c: repair amc_alert_reason list
Message-ID: <axN4moEWIidn_nn9@archie.me>
References: <20261204200709.1834690-1-rdunlap@infradead.org>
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
	protocol="application/pgp-signature"; boundary="ogXjpBFbPgyn6t9T"
Content-Disposition: inline
In-Reply-To: <20261204200709.1834690-1-rdunlap@infradead.org>

--ogXjpBFbPgyn6t9T
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 04, 2026 at 12:07:08PM -0800, Randy Dunlap wrote:
> Make a proper list of the alert reasons so that they are presented
> correctly instead of being merged into one line (for "Firmware
> Download" thru the end of the list).

Works as intended, thanks!

Tested-by: Bagas Sanjaya <bagasdotme@gmail.com>

--=20
An old man doll... just what I always wanted! - Clara

--ogXjpBFbPgyn6t9T
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSSYQ6Cy7oyFNCHrUH2uYlJVVFOowUCaxN4mgAKCRD2uYlJVVFO
o65TAP9iXWEZO7Q18cuLiDCk4Gin2Q6lfz8dKpVdKHb2mpNOBwD/UzGniEdhasEs
87H9b4hU4Id2YU+lUyDhC+rVps9j1wA=
=MeKW
-----END PGP SIGNATURE-----

--ogXjpBFbPgyn6t9T--
