Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797466736;
	b=XxffwXbxjatI91z532uT9dTEliGTaR1c22y61X0MHOLcm/TJWNgg52F/S5m9pJrmKEGk
	 0DBsr0bPGlE9yAXU8ewsyd5dg3QrxiTuwIwjjKj8HHDcL+i36f4dUgv4ugTATtWqR6kDY
	 uf/tmqP4eeO0M4ees/75WBaSbwqiayrZUrde5GPfC3T2ethASB7UQ7p3QRcJvYKdWXryQ
	 5qCSthiCL4sMbG8/jS54qjkFoMWgr4MNd/XidPrClhESaN8eGWeqUMQmRsiYzIn4rhilx
	 WEBxUtEjI4nFEIOBn4QLznDVuJ2rozG9ElHbe7wQzj5bv50zBoidPegOdIzvqErBHIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=a/AOi7K5b/RdDE8WkFgS3TafHMCOGcgH7iTg+wOazrQ=;
	b=gWpg1QvSsGixvtGDSFj5WZ+bUEQxgnzepIvtdO429pKtF2b77lK4E1Fsf4bg0BKgEWCg
	 cjo+nQVAWmRto+hUCoqrxQIsjog3/NuXpeuJoQfHHqeC06HDy6M7iAcBVfGkhsVOHRFMf
	 bafIcX/H6c7qctrJdgEc6Z9Sa99HVpk+gzhjSuESmvnWjH7cajLu2ih86NSvrub+sb3UA
	 bJy4f0wwW4QkjIpu6Rda5r2YaumVqiUPMhj+gFEu3K94VlYyCEWkJ+GmlxuaWhDREipaY
	 F3FIXZwsN886dFJUJeJAj2Iu2h0Uu0S8TeAeVwrbqkImnpTCFa5c98JD4EkLflYrVzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D+HpMHY+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4BE1606A320
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 00:18:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4BE1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D+HpMHY+
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-921365696d9so659376d6.1
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 16:18:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797466735; cv=none;
        d=google.com; s=arc-20260327;
        b=jZNbnOYqa7WG3GQZ/jWxvHL8W4Ks+0U/Xcmqoy+xldgl3hFLGQJhL4Y016MCKwIMMQ
         Rvtii7bpbcO51UjdFixFFZ2GlrmXucV0+ELNqHrvI41ndPtzS/OSc9JhDFTqdGLLO+ag
         zZ/Bh7+Mr0LYKqDQ5CsEINL2zDTnxnmhdPSnTsHikLalkmBLTBn46lTQd+oiM+d5S5Zr
         jBgyk1dKMMabuZ10M4bhqUi0//WvhTRUgIoZwaXyY26FH/YPQ4T1GwPdo2t8v/v7Todx
         6h1ypL7y7RsyHg/yor2/wmiKg+MdjqUE1Sz/AVZv3dwf76JAMWtzkMnj+9n6pgcpf81k
         ioNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=a/AOi7K5b/RdDE8WkFgS3TafHMCOGcgH7iTg+wOazrQ=;
        fh=lUYn+xN8u53Diq6UiL8fU1EXcuVJFDerozP3sAmjH0I=;
        b=XZ96QsK+9GHTSLhUVWt7WcoonTO9e3ATlaGgKru9Mq+Pw8sC5Ov5B+xzp6cUy7OC0w
         v5NktSnXGb43/MAO8Is9wh8Csic++ehI8IOEo8rO2r2ODGg4PVYzTZE94FWSKPQZpJJb
         wrQgS1VyC3GJw6DYilXX+foPiIsrAJDTkbCQ4Zvl6p11estCtojBrMIuQapEDssDFdI0
         JCfQnMNxwGaMR4pcmZdss+DClLSIVN8mB9eYzKaX/BIZILwRxvYQ4EB8YY5kvAAtWsFV
         31gSBbEExTfKJRVNBZmxABhSbvyZW4y+nqHhzWdf/lIWboDo5A7yqHCj401YjNo1mNI9
         XVXQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466735; x=1798071535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a/AOi7K5b/RdDE8WkFgS3TafHMCOGcgH7iTg+wOazrQ=;
        b=D+HpMHY+AyaDXxY7sTRF4eo+PwzSkIxmzwnZOWttU/qXGZ2A/eD7gxdvGZjFMF7gLX
         UtERf2asHpI4mP2YjsgIW+uv38kMqXMIV8B2rSxkATXxhQF3rjQlcZxxMsAh5qPKeS5W
         mnt309nmBfVwNsV9/N9Wa+y4Ql4XTmyX6Ie5emvT0lthKOgaQxW6zKbdAakmQ1BvjxWO
         qBS1oTY5wn4c/NVwDI1OsVumXz/HipNLcLBQiKyuJ30DIhFnJ56Jkmmguzsa6/1iGu7D
         psSdFvvdmBMbip5O20HZG3Kh2dTF4waG+3o2F7CXJW+OyvtRFfU0M9wDEhg73uPLdACB
         0Klg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466735; x=1798071535;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a/AOi7K5b/RdDE8WkFgS3TafHMCOGcgH7iTg+wOazrQ=;
        b=TC/etptv7A/pCN++uWvgWgLAwKplP2wcKdUVJQtwExq5p2yB4CX7k/7g1lu8IegoZX
         Ov+keHPHv5mqoX4NzxKvYZsgwR5re3WrzfJWNltMivXLstdOKr/2pMSqAetQxSgjsJTB
         SN5FzQOCsmt1ulajcvnjJ+Xpf/6RnK+tKxjTBzOlzV9+fylyOEM2+PCVG0zFgCnUHRXY
         qkZ40Uc+WOFFX4EIBDWGzt+mW9igahPdzfHZMZ6yFkP2ysHZDik+btQIv6Iy+EVgHu5x
         GpD9y0h9StW/uR1REZI4ksRKKvZ3/8fvBSexy2wFsnvbmK40ikjCKH6Zug0lZv00f7OI
         rRPA==
X-Forwarded-Encrypted: i=1; AL+hErHZGips/nlLklZxmu3fiCp3ghiy24Wq2AcfFAGFWAzNPL9y8YuZerAhw+RS2JmkpGZKvMNvyacY4Rs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBRw+Z4hlwoic+oHQw1Q6HmLQzzFKGEjFCSo+nAMfSwWCpitLo
	HLA/ljq0aa60TP5LN7WPpWbOKLesnddYFw953KDP2eyU8qMIworAg1vYVG2FcK5phCOeuEVNEEg
	M7QONBkujIfiBdZqeI2ecaqqn8QbAOx4=
X-Gm-Gg: AZFdTZeuTQitkWniICnupVbkd772Ns0fK1jtKanIb2VFY9DlG/uO/RJd4iW4AOU2oWC
	hmVHi6w1kSLqvNLGCFGzVfuz81Y6UF7yZA3mULV40HFULEKiwH0DBGyVcpzyYVSDKLnBXz/l/kJ
	OKItO93fsFNxt1E2sgixVIdNOXiC4U3XcAO+ZEyBcfGKyMeSQYIQMKTYD8NcZmdqHqsRKxA4+VT
	gyL/cvA0TQwiywhvd7FsZPdXQnNXFZHAQhWi/25g2OerC4s4pnmvatJ2dA15HiB20B/GqfohTNA
	FSAZLJ/U4OT9WJRlai2LB5/KGIJgADKq6sm/LYmYxYguqjn1P0PwsMu/RjUgIxJPX1S+7zl3F7E
	Ny5KPjZ1bSOOgl14kjIIwiSBXVfeVGuxV5bCtRV7OfF6Fr61Q7TRwG19/h3OQ88+HgN4LsmwILM
	pS/lYw1cK48esKSGqWjMAqqmINDtvqGElePfUjh2i0FtLqe9PFDkuQjS2Gc7TN09BCEbUnPgm1N
	QNK/3JrqCrsonrzmCnER0G2aedm5qZ1aEXvNcv1QpBr7REvfQNTcwPvj0KYNn6EBxl+/r+BUSg=
X-Received: by 2002:a05:6214:cc9:b0:924:3f41:e317 with SMTP id
 6a1803df08f44-92453362933mr3565936d6.20.1797466734705; Wed, 16 Dec 2026
 16:18:54 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAMAsx6e=vMib3u7oRk5596wAx3+7YzPCO4sBwnteczFVGapRqw@mail.gmail.com>
 <20261213165927.1501550-1-ic.gabrielribeiro@gmail.com>
In-Reply-To: <20261213165927.1501550-1-ic.gabrielribeiro@gmail.com>
From: Daniel Pereira <danielmaraboo@gmail.com>
Date: Wed, 16 Dec 2026 21:18:43 -0300
X-Gm-Features: Aa3M54rZ76mlBwqfspfXcfyPHwbIoeaW04YxnwqF7RI0Ex20nLixchQxOmvIySc
Message-ID: <CAMAsx6duJ82S1MGT6zUnBs2wKx03jQane0m5ucOS_ySoJapFGA@mail.gmail.com>
Subject: Re: [PATCH v4] docs: translations: pt_BR: translate stable-kernel-rules.rst
To: ic.gabrielribeiro@gmail.com
Cc: corbet@lwn.net, lucasadramalho@gmail.com, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Em dom., 13 de dez. de 2026 =C3=A0s 13:59, Gabriel Ribeiro
<ic.gabrielribeiro@gmail.com> escreveu:
>
> From: Lucas Adryell Ramalho <lucasadramalho@gmail.com>
>
> Translate the stable kernel rules documentation into Brazilian Portuguese
> and add the page to the pt_BR process index.
>
> Signed-off-by: Lucas Adryell Ramalho <lucasadramalho@gmail.com>
> Co-developed-by: Gabriel Ribeiro <ic.gabrielribeiro@gmail.com>
> Signed-off-by: Gabriel Ribeiro <ic.gabrielribeiro@gmail.com>
> ---
> Changes in v4:
> - Rebase onto current docs-next and use the plain filename in the pt_BR
> process index.
> - Keep Lucas Adryell Ramalho as author and add Gabriel Ribeiro as
> co-developer.
> - No translation content changes.

Hi Gabriel,

Thanks for the quick respin. v4 applies cleanly on top of docs-next
(a0ead7121d71), the authorship and trailers look right, and the pt_BR
htmldocs build shows no new warnings.

Reviewed-by: Daniel Pereira <danielmaraboo@gmail.com>

Thanks,
Daniel
