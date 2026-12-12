Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797114043;
	b=UCggTn+5bebshpYuggqrBdpqOHUzPPZ71R9j83ZEkV0kx/5581Ih4+p7mLY5pTaxVh5Z
	 V1t/s7Ou0tF8adUbYzeBxyBcJFBGvVH9qHbWoN9uFtLvOXBpsNvXK2ZcTo0AP0bqqdOSY
	 RYMsrj0Bxta3gYzr8uULKAFuwwKjSJ3as9beFXjVSXa2tihF90vUvp8BIxnKE1tW6HGOo
	 0yKElOxA8Ocz+LdG7bcZfNFO5LufAF1GkyA6YAlGHK0vfiHcgqTxKvT0/XfpY3YSGnFS7
	 M7EIAkyXNo5X4qibfSr2FFSI+oOA1z3VwuVZeu1PDz7XoCTA75N/ijhgESmv+8Q9BQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797114043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hUg3QaBc4UBEdurYjTX4MP1hGgpzf9jP0y8NLr6+cTM=;
	b=mcXKRxi8NSqaIU8l167VLPhg9Kixn+mcxrczgOzG6zgHMrPtPwKsnw8zpdiqK5Xqsa0D
	 hp38CXBJQviV+yyn8S5sB6xcc2YHP+oxmO22R/+s8VvpkSqgj8n7eRmRYrXfS4ZDt6bc0
	 aXPcIcp+uTs0h2CE/IK0+h8vx3AGwcEKAJTL1+XJp6O/h/nsSQ8X5fyH7180gPLeZ5hzw
	 4sLpzEkiT3MTW4yfb4QzTsB2Y9A26teUQml+sjSPPsWB3SZPTNBhad1QumhKOLqRcx2c1
	 4FwRnqPKCXqvVozlvdx8kHxQctQNrqG8pyxTSzsH/McaCoOOHyDoOo4Fy2+hPHylo7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uiy0UmPr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F178606A31A
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 22:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F178606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uiy0UmPr
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-921d59aa5d2so13493246d6.0
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 14:20:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797114042; cv=none;
        d=google.com; s=arc-20260327;
        b=YQJhqdP8iTOH5YiFR5sTmTauxnBlmYD6+A2bnxSVYOgsGmJktxH3Yxsi9JOM8lTtWM
         Xv+PMhCVVGLTQmXqBg0G9R4060QP4y7NU1HIZ5XbzD7s4FpWV0OWsiGPK2AYYTCmTUm1
         7xd9sWcmRNvXxJm9ErX3oVslM3lRoyrbEen5ZdHFadIVArBNbnoJSIXIX1Xd2yk/d66p
         WhenbGkAXhRHPtbRhCQuef/YMomWn4BkZ+VqME00wjCfuH7GP/D3ewALWFjQQXG5xz2K
         q2F4S2L0a0xYXLnTqMcBm3MoPoFv3dSuWsbcXEdHs/rDZr+LQZpOCvKbKd3I4WEJvvVi
         k4Uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hUg3QaBc4UBEdurYjTX4MP1hGgpzf9jP0y8NLr6+cTM=;
        fh=yBwNHXqZ918/LkFRPcey5EOOYh4vFXIli3UCfU06myM=;
        b=StNf7DSSDJpLD/bkxGGuzKmNfGY2cQItSRi8ZfaLbxBAthIqZBh7dmDSfW96OFgVWo
         aVh9q+rHdeN8RMpwl6IIc86WxBniCJVKxUgS6CVVCXYLm7JS3IKWfjuvK/faHd2ZMEQo
         BBEob+g9qjB0KouNjOIPdck8IhPAampZiFnJ9Q/Q7Kxbu1hKYlAtHU5XuqnyTiv10wBY
         +dXDmtin2VYZnPbsqnQ+jI0osK/v8sDSUgWmngUBsCerjO81S/37SBIxUCv6YMlsNkko
         SdbOJdLMRYq9fouYfn+VHr+MqP+swa+dEEi8DvQh1HcdEgEeebzlFK59bb62/VVjyQmt
         aJ9A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797114042; x=1797718842; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hUg3QaBc4UBEdurYjTX4MP1hGgpzf9jP0y8NLr6+cTM=;
        b=uiy0UmPr/lnXtg1eUM3a9zahEqX3eKAUw0X/eThJ4qU4K2YRroaNXK8cJVTsXfDwJd
         m1lsXcsU/5kCc4td2yibpAj+aEjNlh/u4eBVdHeuJJBKy9S03FKKPH8yrfnVJy/aR63f
         PWCK68SBo8Lss4G4CaNWURc/J7MsXFsSZO/dUyAzzxc64NoKwjjGf24DpkkyZXQ9q+f3
         VtJ/Apte5aYj/t1PLDnAEMLSIUL6LMHKQsjoTWT7HEvqEHAeKN8qpIfNS1BIREaMdsjF
         GNY6McPgkWSeEV2ITHpKXXhpEabGrFncoLW25POrcPpTkkbTV5Vlv5sVLYbXKb7JOnGz
         ny8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797114042; x=1797718842;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hUg3QaBc4UBEdurYjTX4MP1hGgpzf9jP0y8NLr6+cTM=;
        b=uBbgfemnDGOptj4f9BvI7Ueij32NhdmJCPu59hqiop3Pb7PkIFHA7PzEt+JrpnT0Pb
         ZKPQy2PTXMjPfKSLJJ6+SoaAdSY4LNJR1yhNSk+pRdeT/gHJ15Ayczv7tZrQOn6AluGU
         DPcTC2/gkpcCDRVSAJNHTeazmEeCVazUrQRnWIwW2HRiYSr9MYc1hrRqDPT+cazuj0fL
         G+klJYQ2G7KW/UgXdpbB1jUqQZA2WOswbKmtCssAGJkIFOV2zkACG2EF8AbF/XvdBzXu
         aawmQtrKmzeT1rlOG+UEo/ulNoUxyRql2yAExq7RBPpn97sZ9k25ddJ61vvq4NN5R5l5
         WWsQ==
X-Forwarded-Encrypted: i=1; AL+hErEUisHulDkalFIzzLmXi833APFELVyDAaU7dw+4bDwNGzuujWuvfbal8FiU1cHIbMpqCOfCBPzjAxU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXnqfgGwFtOOTKM90SE+l2c4iBerItMpB2EcQTafegaWhw3rkD
	2c6zNoOYVdx3DKEJswkyN9A+R9vAGQFFnxoWEN6B40/a/ByGQjBi36RiKELR306vgSZyQO1UGPn
	7ouwc+7n8DfMs3BFmnN6snnLHbBqLF5Q=
X-Gm-Gg: AZFdTZfyXZr9HrJcRhrvfH8e986nJaTK+C+mtTq8kXBeRJ1uC3iUexrCLSTmuN3MklQ
	5hyI+xzpz7b387OJ+4dc69PiA/pNfpkJ2MDaoEn/CqZrpYfwfGGE8Ne2T18tXkFJbJI3Usn8Usg
	PlTGegZm6iisnrd/N7ys1Wyc7dXcmgWa3MNSZSzVpOXnA6vGbWCaCSzuiH1p9Mmi2SYob0nvHng
	mEIyXSbqWum3R6Dv+cBSo8ILIe1rDWimTO6jOWxhbwls6p2Xy5K1G94NP4rl8ZYHHdRehWrTvup
	IwUSKG5OFig9qHsmGBfdR7g6ob74zSh0u3/yBikWdas2lP/q65k27p6ACPKvqJaiRABUjQn8fA3
	o+tFLu1g+DssjEwN72PGCqg+ZvllzNcyGtelLHb1YHIWgxClXmWB8o0deUP1y8EVId9pA7dHW5p
	SlmnPfaOj4WUVjUz2+RHF2WiyOv4qbnMAOohJMv7uI8QAVdpjUJNABTftIIq8UFEcEVRIwiWjNQ
	fGMX+wbUND+foteQfp6ClzAXqurG6Z7gspRl4pWhVrudBdE3BOiQg==
X-Received: by 2002:a05:6214:cc7:b0:923:b553:86f2 with SMTP id
 6a1803df08f44-923fc09b71cmr39878606d6.31.1797114042451; Sat, 12 Dec 2026
 14:20:42 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206060420.26543-1-alyssongleyson.dev@gmail.com>
In-Reply-To: <20261206060420.26543-1-alyssongleyson.dev@gmail.com>
From: Daniel Pereira <danielmaraboo@gmail.com>
Date: Sat, 12 Dec 2026 19:20:31 -0300
X-Gm-Features: Aa3M54r1vJY6b6oVIgTrbvHPxCJvKIHQcno_PAbwbzmM0VWeZRsGfO_nhIeGoZY
Message-ID: <CAMAsx6ePF-KKCodEic+FybBfTovixfKn1X5h2tj4DPeuLzQ8yw@mail.gmail.com>
Subject: Re: [PATCH v2] docs: pt_BR: process: debugging: Translate the kgdb.rst
To: alyssongleyson.dev@gmail.com
Cc: corbet@lwn.net, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 06, 2026 at 03:04:20AM -0300, =C3=81lysson Gleyson da Silva wro=
te:
> Translate Documentation/translations/pt_BR/process/debugging/kgdb.rst
> into Brazilian Portuguese and add it to the debugging index.

This is still the path of the translation itself. The original is
Documentation/process/debugging/kgdb.rst.

> +Uso::
> +
> + kgdboc=3D[kms][[,]kbd][[,]serial_device][,baud]

The literal blocks are still not copied unchanged. This one and about
20 others still have tab + 6 spaces or 8 spaces instead of the single
tab in the original (the sysfs echo lines, "$3#33", "kgdb", etc.).
Please copy them from the English file as they are.

> + a menos que voc=C3=AA tenha um proxy que divida a sa=C3=ADda do console=
 entre um
> + programa de terminal. Um proxy de console possui uma porta TCP separada

With "e o depurador" gone, "entre" has only one side. Maybe "um proxy
que envie a sa=C3=ADda do console para um programa de terminal".

Thanks,
Daniel
