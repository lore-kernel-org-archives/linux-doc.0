Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621445;
	b=NCKKP8a1rd7c4DE2Tt/HkeE5q9t17ucNReH2yJ7p5zfpS1z778Fo2vmz3SjoUv/XZsq2
	 xqgqpuOdKdLN1Hg7gLYKo33Qx34LRc5BmyccIab1txA1zdmiB5u6n6WC6b2GadmhUVm+W
	 t0Wzg7LsDoBMwvf98Chv2no/7fcnqH6eIc02AHIlwySw0d8+dm4usMbAXi8YZwEn2inKV
	 B8q8zChHVJNOPuBQqZY2AmCHq9LL0gmoS3w3IbdTL50JhTJyC9xohcl/N2H6ElIJdGkip
	 e9bVyWTQ5U1l8iAoR6st9R0tz+S/YK4XRoi/ZdH6R41JkEnaXQhXY0FX2LekEQqXnpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=JZ5J9vyN7/KFW40Yf1Hd1oKNB2ooXhaWaymYI++8WP4=;
	b=2pj15PIIhFwltu4zoI+BLkDoyWs7Iis9kEPx8zcwsI/WODak5dDBvzbU4FrYIFR5Pw4K
	 pSSCUohczfg4PZweMK42h+M1AOgaEU4Lz4quARk75OFWakpYuiQ1MbqpqikbzqyTS11px
	 0jYkW+yw9zfEd33hlLRrCjCYVQL+HNe5wzs5e1Yzsmllykjd6dJ7ZKHIZcm5Lz8/JEUlR
	 7MgKpYVNfaGA/3Qv+819qATRiBHpRZROTICJZKEVMaZ2SSHoUojIV+qHoxf45KwSY8HQb
	 EhHCsKaGTiLBWE8IYjHVKEAP0TULHRU11NC1bWu9RTqT5TJYZuO0FTrr13Ywb4BQpVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E8efe5ox;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 472D1606A334
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 472D1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E8efe5ox
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55e717f7c9fso24795101cf.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:17:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621444; cv=none;
        d=google.com; s=arc-20260327;
        b=eoHnghku7goESM00U2CCxkwueYyNsw1Zf31IonO4rAV69BDoWs5YrrEUd5vd8Du21Z
         UiYusGudml4NnJJ9wba7w73bvUg/8MRl4UdWBNEkslipTgwaVHla0ITAxbsPRiUoBqrP
         Dac50/O4zOSwiIbBSTT8/gnAMNBXqnuwt8c/6tC9uHxWe1HtQNUEk3sGuhkiDKOVjqBH
         jULY7evVCDfhVsnm0lqB0iY1nN2B5qbK8OvKmB4ImVaa25jDSlJNGDlb8qzJcT8Psd+I
         hXnOTndZ0HDDLhIrZDx8ieKgtK7qGI+C+YCauiJHMytRrZuAcyWT0aMKJE1Zp2Ul1qxF
         ORqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=JZ5J9vyN7/KFW40Yf1Hd1oKNB2ooXhaWaymYI++8WP4=;
        fh=ehjq9d7SEDRgbFE8TyLktM+nSGuoP/YlpjB8dzeT/DE=;
        b=UuH54Su7s2WBwZOWpdJAvA9U2sHUVwTAv5+tU66c2sbW3sT2uRKss1FBXK3spouSSD
         mYoByZqaYtR+CLb5x0J5IuyN3NcXEmnNM9pWucmfjVpd+BOvquHhCOaY8RIQs/a5sFC/
         dyxKotOtuiYS5MOGSDwb/WGL8hiPpYRQZps8IXmhT4TaFvi1NSQ+h4hd/Dj+KJJvbBQI
         jQ3TKBrAp0oUQ54dwpo38FBSpn1ynmU5Vb8oWzNzsGxPfhJkiLFcy+Ulb96WykVEF3S3
         wFyJs1cxgT2rhCqKZDgY8YFIdO3QS5ZpHC3sKAVL6WZCRjRl7iGdcnrN0SdI0sjf6U+J
         b1Rg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621444; x=1798226244; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JZ5J9vyN7/KFW40Yf1Hd1oKNB2ooXhaWaymYI++8WP4=;
        b=E8efe5ox/qTAEvuCM5koHBjVAdJagJ08TFaOLjKNys1I/aUH3bx+/OEK23UcEY25vE
         giCYiFcvH1tQYNXCUr9R2rD3sBJPrClFahXFJhcnB/RbYOKqN4sv4CpLF/EB2AfMUXp/
         3x3sDT9/v4gJNXyGS6C0WVxiWefLUPFTfqfnSe9zx1n1/agJVLiLEDndja27bTtNMbfa
         40AFLaSPm9rl0xd7Wk7TpmSvcnaQd8wwg/JIAAgyVu9I3KZlqTbHpiuR4Y8lphrAI1Ed
         ItfGuMzPyxrTLASn9JELEwLB3n3U2mGMCm1LF08H+kBCkuQCgOy/sYPoSUM3W74Ufvfv
         H6Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621444; x=1798226244;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JZ5J9vyN7/KFW40Yf1Hd1oKNB2ooXhaWaymYI++8WP4=;
        b=YZDWkW1M9mI2TQlBAOrmhL4T2YA5JK8s9VRNK3omxX+m7As+4ehc/y5LaaVFkuZ5ry
         PkVeaEU7PpCDmRqwUZ8oHhXCEBYXVV2ypQg90QF4F6UyDnnfkcwK94psbJ+/qAXLI6Ei
         bW/cQ7IFXeybmuTRi6R7cDnFnG3ml+a+qm49Ti3PoKL+VbOHTUZuW74YYPyJ96pdWxAQ
         J+lq/S6TDHjdXcMvsfr3YL0vdRhYnXjnZ/81kqM4Ek5FYjOHfBtCFjEa9O+hH0mOKIob
         BIF71lTEmspVZoQNJerqJnkBQcBIG2mdcUVSx1DfNemKq5uUjHRnUDBdqe5GQiH57gt/
         wEeA==
X-Forwarded-Encrypted: i=1; AL+hErEzUbw59G6ghk1PQIM6oVR2pwPjU62JUpELF2RbUG6m6IQnKPLRwEyxYyVTn5irgAGoh7lNpvVtCHA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFT4bmh9Kdhg6OrWpN044py6VZ3Vr8qqUTVYNj8fJOj/1BDqRUw
	OamkFViA9ZcYDep59xyGsXh5fRC5iPcN8tou7D3TANF8dVkKn0QxU0TynybVoWWFnTU4Y4kr4He
	P9t0wodr7GTFiqsceXe/GWXLwAai3h2WlkWInGG5U
X-Gm-Gg: AZFdTZey4pMpPVIG+OhkHHHkFWk9Kj/iF3a+YGhdZRMV0VWmtXz6BnJ7xNxcBg/E3vF
	hGP6E+5cVmfECiDFFjRYzARer2Xhy5s0yJ4U+PxPFce72QhwGwfrJAkIbZVg8HsCaLDsCEq1C++
	1uWXvsGAAS0sx0+miWJx7vF3ed5oQcPr56ONRf2PvuEtHQYwQu4CdhMgJGk0hkG7c8I+4V8iZ84
	6F1N6vLr5FQVltb1qgx1YmPyedgvAWRFK6C5rEku5PS+GxJ9BCqGYascGCTeFLh/V2jFkzJ8+0D
	b1RpkaVx8cGEPDDI3Fle9tzTWFo21YhSgm4tSz+UkjH13RoBSSAtdjGG6JMMylrpOW8Zv3JXw12
	/qQxsXai2rU9JeAQ125QwTE7mHIYpgpQ6JHHbSoECKTJY15BftiP99bUOgXqm6NMtps5Uu6WCIk
	CBvh5cNPofGg==
X-Received: by 2002:a05:622a:1b92:b0:55d:1944:a2ab with SMTP id
 d75a77b69052e-560685af264mr1856461cf.49.1797621443359; Fri, 18 Dec 2026
 11:17:23 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:17:22 -0800
In-Reply-To: <20261218-vkms-all-config-v8-24-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-24-009c1c59b71a@bootlin.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:17:22 -0800
X-Gm-Features: Aa3M54o7EqFezveotw_9yq6lcTUKjGDVq2GQNm35BgmPVUm0obl6c3UIf3aqP3A
Message-ID: <CAC0gqY7CvUKhr0ZF+OsnmWeZvgs5jcWB=4MFXrs7UNdBb9Qj-A@mail.gmail.com>
Subject: Re: [PATCH v8 24/42] drm/vkms: Introduce configfs for plane format
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Melissa Wen <melissa.srw@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, jose.exposito89@gmail.com, 
	Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
	Harry Wentland <harry.wentland@amd.com>, Lucas De Marchi <demarchi@kernel.org>, 
	=?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>, 
	Randy Dunlap <rdunlap@infradead.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Kory Maincent <kory.maincent@bootlin.com>, 
	sebastian.wick@redhat.com, victoria@system76.com, 
	thomas.petazzoni@bootlin.com, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Louis,

On Fri, Dec 18, 2026 at 19:28:13 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	count = strlen(strim((char *)page));

strim() strips leading spaces by returning a shifted pointer without moving
characters to `page[0]`. Discarding the returned pointer here leaves
`page[0]` pointing at leading whitespace, so inputs like `" +AR24\n"`
fail with -EINVAL. Casting away `const` also mutates the ConfigFS buffer in
place; using `skip_spaces(page)` and trimming trailing whitespace from the
length avoids both issues cleanly.

Two smaller points:
- plane_supported_formats_show() calls `strlen(page)` + `strncat()` on
  every loop iteration; tracking a running offset with `scnprintf()`
  avoids the quadratic scan.
- Writing `-XXXX` with an invalid fourcc silently succeeds while `+XXXX`
  returns -EINVAL; either reject unknown formats on `-` too, or document
  that `-` is idempotent.

Note for Android Cuttlefish: our userspace tooling currently writes
`"ARGB8888"` / `"AR24,AB24,XR24,XB24,RG16"` in one write, which we will
update on our side to `"-*"` + individual `"+XXXX"` writes to match this
ABI.

Nit: it would help `configfs-vkms` to mention that 2-character fourccs
such as `R8` are space-padded on read-back (`"R8  "`).

Thanks,
Mark
