Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797469465;
	b=5UyNb2A3L6kjpk18SOmLpVXKYQ9hGdTdyU5He0WmfRteQWXu53fLqxpUCvh+vT7197V8
	 7Az5eCOAQDcSIL0Xv1+dz4N+m0IwFncr5TOlngVJq5FHhT8gRRYb6evsIY1cgS2E6ncUM
	 I/jMJYNVzwP0kMUoESnVlWn9d/ITvCnwyU19G7rSspynz07rXUvvgUIbe4LjlVNvvMKO7
	 OSZhO2O4k0/QUHSNYnV+i9i52SyKRPmDDH/dx59s0YoigltXODK2RO7CeCJ7Abk2iaE2m
	 Lpw1YGA+qIsvqB1k03PfJsbLExQykKvxQDPr3zXCMK6o5ALLhOVOF7UM2em76QBlQxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797469465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+xo3I4sNjmDHNiRPGLejG/W/QcmVUK8rdcU5Zvkrm8s=;
	b=gm0uD0r/bgrGSoldbI3W31flJw4sbt6YxYlBCOM+vTbGkqToZVoAjN3/LlDmzR2P6Z5p
	 ScWJnLou+ox/CFUHbf3DnNWdxeq+q+qi5SH6Z1PkdmndEz5Np+GH40Wtbs/sVed5zolJJ
	 tgj8ZIVN6VVQksrajSH0MYOUx4bGWcgjZHu1yUaoKS3+4AfxIq0Q62/+eMsMUyBrMvRUa
	 yw/GsGN8n9oJMcazvEdOTnIdJteCdiXRpYobusXU/iOHPhaQVoSYW8PB0o8KiVENopZDJ
	 qUpx74csjEue8BkaD9agmdeipSK5M1+sK0kq7N2SKy+1PaAwmq/zrvbcvw61aoVSFIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t6wwU2Nk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A078606A31D
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 01:04:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A078606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t6wwU2Nk
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b035644debso2231221fa.3
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 17:04:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797469463; cv=none;
        d=google.com; s=arc-20260327;
        b=ej0kfR4baJWahME5aQYDGrE3h+INhEnqIbB2wDQBRIICx134bxPzQybl7rgR18o5ZJ
         WA+W/j3D3+HOOlbTdVV/vX7zQySSLDV6DZrp+HMZciQOEEQP7Kp1CetoHZHO4IlNkYoh
         ES0hek9nk1k20OYZInjrLuk3ZXWT6Feb9/MvzPaV+s8ltfdtNzi7NHTzS4wbHcDFO8vE
         OKpP5kLKYVEVEG29Teq1hQWZXYMLq0yyixqfX5bsnX+yZtCSRI/HOGgENG5NK++mdR7Z
         tCC4GuCAWLP2IY2GkjkfDp05EY9RsThfFLQILZCAUCq5TE0ldNAdqas6CWw+AtXxsBC3
         unKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+xo3I4sNjmDHNiRPGLejG/W/QcmVUK8rdcU5Zvkrm8s=;
        fh=AKNlb5k5nAdAWb+6H192TLAO6ZI4NcfH+y0OgWnWh6Y=;
        b=INNXW9aTeUXKQXZvcOankx6YnRvPZMLRSN9pZW8e+BEKX+YZi3LSry1cc1j21gY6ne
         xil17w3hIkWD0PU2Sw8TxVoQ9VvIml+/JUD6hcmmbKu7d0FjTp85W4B1QvLtABmuTgN4
         7XxafHjWrPZsMzIR/wt0sZWjUaJAlC2mD1cT8VpJsh6EDUX98ACphyLeNH2msMRd6z1V
         HwWjd6cQk3CSHpqKYTGw+bE7NBLzT41l7++LE+L+6H8Uh410bR8sg+90cMICmjkHr3dF
         M19UFhsXro4lCa+oo6UzGDEOYKq590WYEPy4CGJmtZNg8cnJri7Q0eXyLsO8bjYKLZux
         5MJA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797469463; x=1798074263; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+xo3I4sNjmDHNiRPGLejG/W/QcmVUK8rdcU5Zvkrm8s=;
        b=t6wwU2NkYs1juluxrCs0KB8PNMBJXUGqNQJ1QImEeOJxBMnyRCzCtEhEF3O789STU7
         7xUnGGw2G4iVxO5iR9bSTLw4p3BPzeIv7x7cw0a+2f2XFXaxzuo/sJ6Yjejzgexzj4Su
         SCYwY7RhYcO4xCo2l56+2oOHlvbI3acZVV/y3Y74kSYMEgtCunq9BSkVwWmZMR5Pc5Bm
         PP9Mc70FLZscOGT7/zg/NFLKlJMaNgROaLSjiQWkxLqk6r1n/4rr3KvPlht3O0ZZo2XU
         MjHyN4BRzOez1dTW9m7u7qHcIXD2rdXfQuFIb3aCTpGQ8JYXFgX/zJz4WpawT/6rQbhn
         EOdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797469463; x=1798074263;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+xo3I4sNjmDHNiRPGLejG/W/QcmVUK8rdcU5Zvkrm8s=;
        b=XNKyAEdgNkZpgUK3jI+FvnDfmnOUF6kaNSAwdabZkYXphjYrjpifL5verWo+jKmtCC
         61yMuCNTA81CKIbk20+RJLxHM53K3Y2uzr6i5kUBOGEPlqLvZ7EfKEcqMzRaQ9ynBCDu
         7HPjkF1RzH3xfwMtehirTo3asPPWZyoK/YjPq9jCcY6U2tp7FcccA0MH97I0uDOiD3y4
         TcWXYQ9L0HvJWeLfa+UKWfnCymrcyxOGPtAT5ONAux4TYHRr1T6U0/tuwoq0M2OM3k0a
         CnUOoHGO9VhntWi8qYWBVlowB9DQoHZH9FdQidkUkXqza+BaoevQmiw0wIeRFqaAZ5oB
         lzFA==
X-Forwarded-Encrypted: i=1; AL+hErHVuUh5mpS2Y4gYvMM6sX93Jn+D//gl+KHnmDAlrvpwDuO1IH+e+QLfFQQ3iADpW6irKIEL4+HY/U8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHV1OTHtpSqczg6SnzWSOA3T+GP5SEqy6ShD2gRwLW9APZOI0gX
	XZZdIKsdtj0IuleuLHbKu7Q7QfwdQBEvO5CXb0n3c/ytXRYRgNpVG9GWAlP48VCGb2/gbAvhnlw
	na56hGHtDhWYD1v1vLa066m2ud7pGA/Q=
X-Gm-Gg: AZFdTZfZj/e/YmwqDGCNhssaszV/J1xDYqbCOPr0v8bWxW+WSXPBfQPSCX4IzjzZFUI
	12m7QKY+X5gvbsG0//cF2TWtjmtzYJIzyLKIVVcEgNd8Izy2kY9CoTRiwgalthLlw6nSs5lKgxd
	vac4jaulQi5LEgeC0pTaAPLY8vwzpBKGu3IDICYEzJgc2QHXX2Z9ksUEOyq1KjNy8mGsR3TC+Xx
	ukar96kz6CCqB60TQUn8bk3A8mtGNR+GNgyuZ3xR6TkgVzxeK0R+PPEYs7fYCd7WPE00y+K4p+M
	8yHYjh6FnlT7iuS1KJFRa5euy5z9MDd40dbRtVMkrZdx7PJ3Y27OFs8G8NbtdeX4tLmWx6QjDWC
	OhtxLGVq4QYu/B/ZdTSNMWZzGHhYkhqmEimhL6jA/FBR0QRFAcUugJaBJGF4=
X-Received: by 2002:a05:651c:1581:b0:3b0:2572:6516 with SMTP id
 38308e7fff4ca-3bba511d614mr252631fa.6.1797469463002; Wed, 16 Dec 2026
 17:04:23 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203084635.5694-1-syhuang3@nuvoton.com> <20261203084635.5694-3-syhuang3@nuvoton.com>
 <4e2da860-7e01-4ddf-ad55-10ba666cfc60@roeck-us.net>
In-Reply-To: <4e2da860-7e01-4ddf-ad55-10ba666cfc60@roeck-us.net>
From: Sheng-Yuan Huang <hsyemail2@gmail.com>
Date: Thu, 17 Dec 2026 09:04:09 +0800
X-Gm-Features: Aa3M54o4ABa2nCDRGAvxzk2UBV_VTFKhlC0rZVLf-8bgLBhzSHXW7zwB_A6Siyc
Message-ID: <CACW=pY5xxR_NiRVDTO27QaFD4Q8GOii_6cm3GadcgzbbRcwk8A@mail.gmail.com>
Subject: Re: [PATCH v1 2/2] hwmon: (tmp401) Add support for Nuvoton NCT7719W
To: Guenter Roeck <linux@roeck-us.net>
Cc: Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Sheng-Yuan Huang <syhuang3@nuvoton.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Guenter Roeck <linux@roeck-us.net> =E6=96=BC 2026=E5=B9=B412=E6=9C=8816=E6=
=97=A5=E9=80=B1=E4=B8=89 =E4=B8=8B=E5=8D=881:56=E5=AF=AB=E9=81=93=EF=BC=9A
>
> Hi,
>
> On Thu, Dec 03, 2026 at 04:46:35PM +0800, hsyemail2@gmail.com wrote:
> > From: Sheng-Yuan Huang <syhuang3@nuvoton.com>
> >
> > The NCT7719W has one local and two remote temperature channels.
> > It uses signed temperature values and requires separate SMBus byte
> > accesses for the high and low bytes of remote temperatures and limits.
> >
> > Signed-off-by: Sheng-Yuan Huang <syhuang3@nuvoton.com>
>
> I finally got into this. It ended up being too difficult for me to
> determine how to proceeed, so I ended up asking AI for advice. In short,
> it recommends adding support for the chip to the emc1403 driver.
> You will find the rationale below (best viewed with a markdown file
> viewer). As added bonus it went ahead and implemented the changes.
> You'll also find it below. Please feel free to use it as starting point
> (or not, your call).

Thank you very much for the feedback. I'll look into folding this into emc1=
403
instead of tmp401.
Also, I'm busy with other work at the moment, so it may take a while before
I can send out the next version. I'll review emc1403 and work on the port a=
s
soon as I have some time. Thanks for your patience.

>
> Thanks,
> Guenter
>
