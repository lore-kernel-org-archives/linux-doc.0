Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797620055;
	b=xX7D7rnDQM9gk5FNEZ+fy3VT8aTGjXvm59K5+KsvJdOakr4uvr+dQ/NfTLY7AVVUXRlv
	 PVSMiBEY6D2Dfl35lSSVYSkKEZ/j6tmmNkiul7aRrGkCQCIb2npJGr8o4n/c8q9adPXMk
	 V291xd+piCu0nqbF/lLmfWipCfKksQK+1SlomadQtCnHoj9H6Cn3T0RcREXLf/EwTTJHL
	 gYBOWDapPvdxp4qFrrva0VCd0+T5FAz0paaE0jnZGjTscUZUOrG9n56sTD5ri93tZt4Dm
	 GY1lOL7iaKZ4wiAMD04f394Ps1tNSbNGjNIyPu2h9XtWIxBtUwpDXYcPAaQSpWf67Rw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WRIb5R2Un9cjn565wsMcc2Hq0EQL5kK9JpZMlfuLv8A=;
	b=vEAOW9FQcdFbgbKot/xIVUugCRA8jIPfA0Kcues2KrE5iXydbM0Ym4OmshUORdq2ykMo
	 vqeKxCOReU8H1KkPRTRrCLAIQU+l/ZhN0sAXOevC5jXx2W0Wnt9cgP2n1Jkw5lzcjwcet
	 x5NpaYKebt4LwHal3wpOhqOOX5BepJY+Ki2bqXdpld9DShtMhOo0ECe/aLiMqozwQQbtU
	 v0jgDjY+B1FmhJ/dkUZwZLmKR/z33m3ywO2lJCKk6RdBLFeXs6KACbHTvdh2Wntg0DOwa
	 MH/SEPqIJjDk1QLXGIAYv8rF0Bn/IL03gXc4oGpfG2cYfmIZNNfOblW9i9ddZSEHjdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PrJKRSZn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D025D606A32D
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 18:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D025D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PrJKRSZn
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-990703f817fso1148271241.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 10:54:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797620054; cv=none;
        d=google.com; s=arc-20260327;
        b=hjHw6MUjIuccusXH2fglrJ7CtoWZzLIA5XVcYW3/pyWL4IdD73NYe5Xmam0VmKvI4Q
         7C4hZNGuL8oiZ0sNHB3l5C12nm4Ul7WQvhC2AK+9jnSF5oUSXonpcC7A8/pAduQZpzsx
         Ls1cJpk5691h8PIPPJCdC5zfMi0CsmXpJmfLi2viz12ojIX+bI8CbDMd6IWh1PJIl5UX
         8KWnkR15zznENa+EH9WB7SQGD2SjOTtCcxkiWJ50Zc9ehfft+tBjDG7brt+JCUGUMYV7
         hnxK/kdSESWN4ExVx3xQrCao/gaadaE7bFCRjbSp2uaoRZsg6XT1p1zjsk0rgpmrZ1QO
         mE1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WRIb5R2Un9cjn565wsMcc2Hq0EQL5kK9JpZMlfuLv8A=;
        fh=y0QBvp4Lvh/iGQgpwAsMom6Y7ffrKb6G3apNvAxuqRY=;
        b=FF1Zl+HWEoJ9Se/Gd0mDxmPk244BpA/UTVsuGX5NXYpE09i/aHPh6utTEQjpHce9V5
         I1/8zwYmEmYt1RADnNZR44Jhrf1eScEA4qWTEZwnralhPRydOm/zHrAlZopigldGGB7n
         gYimvzqi/p0RVmvcFXYux0qDOCBo3/xfm8eirKr9IhspG/fpZNFTf+7b1w7MznnFgiBm
         et3jjs/jsFTT0bZfJq0yEJgaV/u5LBxiW1Xd4bk4zS4I1//Vq94y9XeWlz2TZkS7KqGg
         iKDqc35+DAunlKCDEGHAY2kAJ701r71GghKwal8RP/3Rf8y2pwsfRCysFLG+BgBshQHO
         1KXQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797620054; x=1798224854; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WRIb5R2Un9cjn565wsMcc2Hq0EQL5kK9JpZMlfuLv8A=;
        b=PrJKRSZnj8FzQAsdImfk/NNyI1vDgryofJ9FHHo/8rtBZue1vTW+H7tEn7LDaPn2mT
         3p6rHc3SCVt0Jpr0v/EBLEPZMAjBCndDSh2/dY5kQWE8NYbhL7Ylsd7VMaRjkUrhTMnq
         hjlx6tUGlHY/J5rBwbu72pYXWXISzRkpQHW/R+gpfdJAzdQ9NCSKg5wlTEgCQaIXo5Gd
         4ElkVHWud0mdIa6wo1l6EmJF/fVD4TZS89/sle0DxqB5IKIFkcTQCsyMbDcimh0loJc1
         e3jtG8tG/ycsy1bD0Jdz5WVIAnEWORLMFzFCKmP3Syv3WerR9hwy4PXAohQLs4jnQ5dB
         e++w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620054; x=1798224854;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WRIb5R2Un9cjn565wsMcc2Hq0EQL5kK9JpZMlfuLv8A=;
        b=tBBcO9DokYEBFiNcVR7gN3Z5X4T7pB2joq8DBydrinB0BFTN1dFg1fG94UcLg8zjkv
         Cy2tkbi+lAlgtnYwI9g9e/bJ1Mbf8cOBX5bHkg142UM4nDga1gwjZ1jZ5B6PGHMSpeO1
         GbLTH2pekpz1jBRpHwGxa9Y6ohqCOfOu1Oo0snNhL8Dvht+8m3SKrLlrsht9MzT0sCBm
         1SBW5DoVOygwEQ4QatWdR5CycsCJpq5hE+Oe8ISszNvIZPFtiPPDuKrZdz5WpIKa2EAr
         KlbizzlodWKw5OQ6M0gon2UVaVkmiy9MUWQx5wxkVLyr3L/B7J5z1sWdP/jC+wXky3hF
         e5RA==
X-Forwarded-Encrypted: i=1; AL+hErEftpHE5c1D2uYLDmWS0sUvPA1VbFOYtCOy5FQsw455TA/SGBv977Xbnnk6a2ITGUWNFSxRZY9uAFs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkvzvrIViwpyCPA1T5MuXdwteuQo4b2fPGinT4kS1OYoYB8Med
	/FL7SGy0l3TO60q2SsMjoOkzGbnUgp2LI18oGSH/jYtDoJTWInOutdi54CuBWXOOZV9N3918gni
	S7d59qDqLz5Blp8/xaN56BglAFD43mp+LaY/pP6Z6JA==
X-Gm-Gg: AZFdTZdw9scuWdxcyO6Xh8ut1Yc77cyDZxqenGPgq+7ZHwUFA09Qjcu5pGqoMiAIzHF
	CDLpWyPMxP55HW4hwyNco3hCMd6Qaof8O/n3loEb2sWi7mwU3OHNFxFWRisW3/qlSsh4Gzj2n7w
	HT4pGRcrBJgA+LWa6ODiLm9O9GTYNFamArGiJZxraKwQ+QLtpQDeSmPZ1VGGpS1pLX8mDz5Clpx
	UHHhGAwH4tu1aNNrJ05REsvzDp9/rY2RP+9vZ3hUZaOfU2K3IHN4yBW/5aM/JLCyXp++e0lsm+Y
	fy3s+tY+GGuMLaST5cE3I10uCPjOkxGIvLs3gyQI1wpcOdkjUIHGn7huGeOLe+KcxcPmNUCy1Sc
	e3g/joDPHmwyfXZhtPaKG+o1FPJY9MPUVmQ/LIxdc3EOAN0Cn493P+ULdU/77W1fbNLVmpSLR/Y
	9Vdvyw9hlcI4uqfkdt0sGAMTis2iy7ZjWYbA8KmQ==
X-Received: by 2002:a05:6122:894:b0:5f0:4b06:4c5e with SMTP id
 71dfb90a1353d-5f1bf8fd13cmr3530991e0c.0.1797620053689; Fri, 18 Dec 2026
 10:54:13 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAO=70tRTYb+MT-0Z_67isNB_pcH4kxuFTanaytiAKO=mnej9Zg@mail.gmail.com>
 <87y09mmz0r.fsf@trenco.lwn.net>
In-Reply-To: <87y09mmz0r.fsf@trenco.lwn.net>
From: Daniel <florindanielflorin2020@gmail.com>
Date: Fri, 18 Dec 2026 20:54:01 +0200
X-Gm-Features: Aa3M54pLp_Vx9GYrBg486JTMEIWCU_0diHrQ8DDsEPyK6hWsF-2QOFJq-v_TjTc
Message-ID: <CAO=70tRTmTPBH7sfQVswsSZfePypZj=4Mq1jKcm5HwP3fOR2yg@mail.gmail.com>
Subject: Re: [PATCH] docs: proc: Explain how overcommit_kbytes affects CommitLimit
To: Jonathan Corbet <corbet@lwn.net>
Cc: skhan@linuxfoundation.org, rdunlap@infradead.org, 
	linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks, Jon. I missed the sign-off. I'll resend the patch as v2.

=C3=8En vin., 18 dec. 2026 la 16:41, Jonathan Corbet <corbet@lwn.net> a scr=
is:
>
> Daniel <florindanielflorin2020@gmail.com> writes:
>
> > The /proc/meminfo guide gives administrators only the ratio formula
> > for CommitLimit. Setting vm.overcommit_kbytes clears vm.overcommit_rati=
o,
> > so that formula yields just the size of swap.
> >
> > Document how vm_commit_limit() adds the fixed allowance to total swap
> > and compare both settings on the same system.
> >
> > I reviewed this change. I found the issue, drafted the
> > patch and commit message, and checked the example.
> > Fixes: 49f0ce5f9232 ("mm: add overcommit_kbytes sysctl variable")
>
> You did not provide a Signed-off-by line, though.
>
> jon
