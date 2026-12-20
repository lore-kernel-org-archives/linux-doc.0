Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797784944;
	b=PJryP7tk1C92/G255/4kZa6JfzjeXNFuoLe1X5bgPvPQ3/clgCutXngqlaUzIcb407aq
	 gVO0dyaAjR7cg0NPykHG79p+zIevwhILc9fnJe+2rOwNdHFfBhCochdVOAhtlpeS7tjGk
	 +/ZwiYnnD7VdKT0LLv4toyZ3apNSXBbCIKogsG9oOOMvUDv37rD9v5e+H9UbklYt18Tx7
	 sqlQ2OnUYe3NZsh/fjgx7Fq8NlyNjxYgEBRKOSAbjyfj2hYhcdssztUQFpMBtLaBaLRHK
	 BAuJGnnJ+9eOOyGVlZ9CMHKcBJRPbC1+t7p/bx0xkrvH6/JbiaMyRjFWqSmTwWK+8cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hGszMAo5rpvWYUO3l1ZAMXOO1rdDiyPWjq4gK34rRa0=;
	b=4trql1fzK7xFf4/AfzW+QHw5v4j4CB/tZfg5AOGCy6mnRk2Fni2VujjPyYexug6kz1gO
	 J3JiTPZdYCQg4ZgNErUkSyYxiCdAUcvnmJbNSI8tR4yYLuW986lTV2Orq83sg6f34VHQc
	 6NcAvKG0m9gy+g8ZqYZG1f+WB8pdfUlugylmqH3Wakj3m4W95m2c/LF0xgwucGUxPj65/
	 +PMhemyMPzW2r8zeP06w9m2VUhTA5Rf59B6PBxZv8lwzx1FJqRFiCgRBLgKFt+Hb1tAvV
	 Rzn9aiObNU/oryLPTyBXOwQrNLu7FF9RvatHbZXQrRb9n+WHdtJpau9PfPLR8oT+X9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dYD5bA6e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC3A606A31A
	for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 16:42:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEC3A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dYD5bA6e
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-9247e9ce88cso7098086d6.1
        for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 08:42:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797784943; cv=none;
        d=google.com; s=arc-20260327;
        b=kslsHhDIcQvSU6iPn+qii2YZPlkWgrcfiwKS3C9pEQKLayfCPY/4fGw3jcSV6HLkul
         uL9Rzy7Gy7pGxz9WSNr8Ylgv6X33XTYnUPrsCMBHqvb4VamuOu5gpLFWJSa1l4uePNgN
         BOAS6SYFxJD3qfQitJYbm/cSluL8/gtSId5S9/uhgePpmCuzaRd2TUJROYmhSSsMEv+B
         XGVjGRJoQEPBUSMf8sY+pKX32xTBjpEx0U45GptNeIPsyAtqqU1hmzRmKEYYCVrl4l0X
         amkMRpKQYvW2GsF2Cx3sTx8e67VOD2et4l8rTYXKrwKjhoRPKlW25LwSwhko5PpzOl58
         OIXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hGszMAo5rpvWYUO3l1ZAMXOO1rdDiyPWjq4gK34rRa0=;
        fh=ao3YuiYWn3VP85z36ajjP6TTJt30kM+m/IJMC5oBGrE=;
        b=eBRyiEcLFYRrhHinnxFxjfM0cloQbtGWsfE7xz63bxCu8+Bl2TUYpAOErjuk2gX4i4
         iXeERo1qHl/X8USfttIeGpcuMcK3pRYX8/1N4T3YWpZtpNXC05ECM+BELzhuASuu1HfR
         UPefsMqQxN7v+DW91/pAJZKz6f08SGX+drDXIqaquGKyRzwZos1sAX5vdBn++15gzqOy
         b8BUrMrgBxr8mabRE5n8BD12EizsfXE41b2jUaUC6g0/fajCHo5UaaH8eDwMZEgIlMfV
         b6zLCJPZwN6zFGVmxm8AOVQ311he45XEjjPSHbXWB0PMDFYEuA5SCU1mkrKbfY0R6yeR
         UPAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797784943; x=1798389743; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hGszMAo5rpvWYUO3l1ZAMXOO1rdDiyPWjq4gK34rRa0=;
        b=dYD5bA6eYdcGrzhJfSMBOUl7LWn4sshdor49oXvBNopj01vaynRiVX8kzxt2Ltm08Y
         sUC0p+yrNRJurmAOM1wLH3lkwEzqQAFbX/I3fUVjMJWU+mUsjtJpcA5rdh7195Tmvkko
         FVWaoAypOhvkFgy9AIWF7reJqSyUIN4pF+Qxdl4QKB7oUdmeRcagaHbrBnkmAeCeKz8s
         /6L/zRRmJbL9bb5ekmf2360cNaW92GRJaIbskF5g1uc+rD+RP2jQnpPibZZ58W1t1Qog
         n1n/AEDStsUCd+tE1icb/p9/yeUKwbIskUlvHptSc5xgMIqqXgGeiUUxwo53kIXUfrHi
         +j+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797784943; x=1798389743;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hGszMAo5rpvWYUO3l1ZAMXOO1rdDiyPWjq4gK34rRa0=;
        b=SmO8svOtEeS0u3UWS/EjJmBAS7j1ga3l+39arygFYzDlzpRHbYDck7QA//RH+oEJsC
         4q6wdo4FN6b2mGtpA2F8I+3RJPPUkwKeZbd2aPVH2Ql+4Q48mVDi7M1Z2FqK228vzcwj
         u1wgK8uZTPN9CKxWxfdcDuefHvXVbGoH+tDxRPWSd33RC4sNr+SUWsBAF56osiB/h63s
         TxqjREGYHiefsw821MtDZQrUQJB+T5AF/k2rzBsI2NJCrWBmhxZH9z2q110fK/GWauE9
         k6m6ngCcHaaWt00si70p6zjt8s/SxKNFqlSazSpZFcDt/vVKPLEkbA6pWWBZMeSqS7tH
         BSuA==
X-Forwarded-Encrypted: i=1; AL+hErGHKOm3p5pNfuZYi4C2ciyCUd95ZaI96KZuyKSwB5iXvJ0oKqwxrwmxQtUEHwPEEpmCKD0Gj0cMgE4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPEYwOrOv33ahX5xW85i+q2Tfn8dBd4RMlCvX1hBxB1xTOXhMQ
	fOpTQYFn/Km9R47OyyLueOIXa3ZsRXRE165Sg3oz1tQjnG/3KvW/IahBgabOUWR0VdK/d/JgK8o
	30B2uSAlMStT4VoO+KwwyiloOjbvmhko=
X-Gm-Gg: AZFdTZe5iiJZS2CTXfYeJ8/7AtvJvi77XzveqdBOF+3aLprhFCtFHnhH6CxvlSaEF88
	5B5avYiuNFPwK/PYfaR1k+lUOcVPQZVPRq6HFDn/MSAdQXgZqEqxA6X4pgAiBPCSPWRBPYxHw3I
	wLL2pzK5ucNtK1s9XtySRDhIpZ1lIC2NZJAUTLedZdZryY8QCjwcmzmWZPPUqbkUboX2VkFoJXq
	eDYPX/AcN2mVZI/ncjh1TJRZIHEDLeeLWIMpraNcQ+WZM54w45wePzAwCgpsUxyYyJrp5MblaD+
	f+8XWDktRO0iKmEWepSglypuculefMttMLEXjPKmB70sjYhcQb2IIUuRYRJY5KCWYrQWosEq6GE
	beT+AYzxckPzcafyAWHAmmqFmpF1wVlQE8bfglQVQLq0HcB69DpAUeI7hsOt84sljqcBto3Aqtk
	Ryat1t9oQuw+Hs1gB4Wq8KXC+IovvTiydv080RM1WZo2OD1ZzM9v5xBuI8erS1rJ3hBBHy5+7yU
	ggp/rGQtMRRP6m9c5IDcp1glRR2EwK58B/6++s2YIDfvqj58tqGjCHqeXzWlP/aR9Ka5liVIMw=
X-Received: by 2002:a05:6214:6347:20b0:924:8053:b868 with SMTP id
 6a1803df08f44-9248053b8e5mr38048806d6.53.1797784942656; Sun, 20 Dec 2026
 08:42:22 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218043759.38761-1-alyssongleyson.dev@gmail.com>
In-Reply-To: <20261218043759.38761-1-alyssongleyson.dev@gmail.com>
From: Daniel Pereira <danielmaraboo@gmail.com>
Date: Sun, 20 Dec 2026 13:42:11 -0300
X-Gm-Features: Aa3M54qxKYEHDY2rs9Y5pS30gmlA-r6iA-xeKG8Xr6l2WW_D-ozlp_zzUpfkNfI
Message-ID: <CAMAsx6d3EGVWkfHc4f-Lntze_gHiAgaPchs7a9UNJf14D1O6PQ@mail.gmail.com>
Subject: Re: [PATCH v3] docs: pt_BR: process: debugging: Translate the kgdb.rst
To: =?UTF-8?Q?=C3=81lysson_Gleyson_da_Silva?= <alyssongleyson.dev@gmail.com>
Cc: corbet@lwn.net, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Em sex., 18 de dez. de 2026 =C3=A0s 01:39, =C3=81lysson Gleyson da Silva
<alyssongleyson.dev@gmail.com> escreveu:
>
> Translate Documentation/process/debugging/kgdb.rst
> into Brazilian Portuguese and add it to the debugging index.
>
> Update the translation through commit dd07489fead4
> ("docs: kgdb: Fix path of driver options")
>
> Signed-off-by: =C3=81lysson Gleyson da Silva <alyssongleyson.dev@gmail.co=
m>
> ---

Reviewed-by: Daniel Pereira <daniel.pereira@linux.dev>

Thanks,
Daniel
