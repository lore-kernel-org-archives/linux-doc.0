Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621334;
	b=Bvac0tCPPRS9shkPs2Q6kc5BgJsA/3xWWdjhFrRXM6vbeoYLpFOheSEBQL4papsBIsKS
	 H0fqS2LWNdxt6Tc2/tvviph7dg0O2wMHqtiqe3G3DRMQBj5BBMi/rHa57+UiAuL1ky/mM
	 Kdjlk4V3t9XyBQvQdZDwF8KnKpFC+JkImQS8hibj4rAdUDIs0bdINH31XI6vp9Z2z8UXT
	 vxaewZyuSq1aH5mP3fUpkwhWkSkGTlkYtchE/WNwfGsAUGLzBzV7SYSSTMhiImIggwftR
	 Xm8Pe1lTHiqP6z/vH9eCt3/kMzB9pHF4EI9xD0u5u9c1Qi5EPXibfvvZIbUukXTpwXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=9nApIVpdDFSJkF9OKhlc6d70WUSvcnyJPgGcPFQfdCs=;
	b=PWBx0qgMlkuc6zIEngJQ/MuFJ9BM22N7MQVL949XB+WgF33G0EXcLZQjT0l/p1E5rxPc
	 K1wdmhwCaQfPvpehV/cSA6HYpf0uR+kDdidaQA1Wh8yKkqyx9K+G1LUGVLRwREuX985Zl
	 rkmxmfJWoRBVn7EB8BtJ7xKYP4YXwXHhnOEIOkRFXeVJ/PK1kF2XXUhLuX/Lw320/CgZc
	 bxfr0U8xZXLfff7Ixy6b7ahCgfi6YSrMEupduU9iAQtg/4Ks7eghlIP6dVbrPZuXVsORh
	 +XtlRXuPodBQ2VIQBFvSR1MddXBOvBCzGL0ySCUQ0CtB8W5w2kC2xMbMspQIXHFF60w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Rh1PaUaW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71051606A33C
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:15:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71051606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Rh1PaUaW
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-56030093250so33444341cf.2
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:15:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621333; cv=none;
        d=google.com; s=arc-20260327;
        b=eEVuh4KOgAYtS/F9cN07GdznAcmEst+4AlpT/ebzZsQjBNAyLC0sE/WcRYWBkNHgYr
         FHi/T6jejlp5wZSf2uQqH+SK8rQ/Wat9b6mhOiuBu/FiLFgJ9QQnNAQ9ojRm9AbyEaFI
         Cgjx66yKWXgp8OJfknBYrSirC1kaEZKVKhdxeMVIn5w4c+wEdhMykPDV0Q5PufHOYXau
         WOlKN7DG715INnWCQdEBRRUs7ykaLrxnqqrKJW1u4qoa/AUbN82Xd9uzIN7b5wT1X39t
         hDmxNn6C6wLPa8U8irAYpwG9usRMHUWlWdd5q84mb/qlvVF1MQuxDQ0WkDE5G1Iq62D/
         0OWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=9nApIVpdDFSJkF9OKhlc6d70WUSvcnyJPgGcPFQfdCs=;
        fh=GUPmjRAN6QvBkAiT2k0EGjopMtd+dJ7ik8HFi9ujObs=;
        b=CCGlOa2IpJd2l805sUkbRGCY0DAj5Td4t99TIoraPSXOu9JsNdho/V4+ID11JmxUAG
         ZpGZz54X9exa1TFDhIjQaEzrIw72dlGekoE4HC7rTEbDLhcoVr57Znhbu/Y0CZtzGYew
         N8bCikPfrTwT2zPJbK7N4T/M7QrI6KZnmJReAIQvjS5viYXfpkSTHoCkVCVAZ1eDvGZs
         WuMagGccepAm4aB76LGFzIbY4bqD+yMxbTlaG4VCyLwQUgzzzEFdPeLX27A77Fcf9Uzx
         cT0GV31HrhfstWtQYotXAY+rZoklTwXQdwjkMH9jyghGcwP2UWV7YrS4i77k4M2Ghz38
         HMfw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621333; x=1798226133; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9nApIVpdDFSJkF9OKhlc6d70WUSvcnyJPgGcPFQfdCs=;
        b=Rh1PaUaWEs9Pi47oVAfHvJG9/9J8UIb4xniO0bbx7EJkgf9ZIhwMNw7w8MxVHpEaUz
         mpyTM0EpgiO9wz3Qnk2y+HdxvU4M3jdaYJBvdGxwpGbXJTiN9QXaO1weCuDy1s2Mogoi
         OJ7sRZv64ZpOKuuRAZGtIwkA51/XCkCo8jmIg99xZb/9gfi/TvNYLbZkGiejLTPLSZbu
         TrU3XcR2CFlw+Kt8/NWfR/hDhcPXOPhT1Jo/14xojb7yv9Vej2+X6cVwyDyZZDKbPCu1
         txB9J/qpR3ioQ3rwcCH8MlozUXr6Umr2CkA1HkLKjvRsgeWWzJ7UtmrIRWfWUuasT5GS
         u+3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621333; x=1798226133;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9nApIVpdDFSJkF9OKhlc6d70WUSvcnyJPgGcPFQfdCs=;
        b=bmUx6N9HxvhNV5bD2dD4dVfjZwhYkrQG2RUJEQZfatXZzbqcPPjx82SsGT0o/RgzbW
         +4Wq6qOWjiMfrERWKkBFFijdHkYHqPL6s+Y7dqJPHaJHpzgIrjMNsIb8dtOGlWd1WcDg
         wFi5rixPtkSfFdWZUyYIj/KgylPyIT+9DcSumS3gxdrGUiTUo2oMuve1YpXNQKkMNSvx
         hb3TWlJ23scV3jx5bNAgEEy81Q/zsM7ebLYt2NjQxSB5ydCX3sWbSKxWO3+IGxGQMwUC
         hs8p8GxI/3zHug+hw7ssUdcOwEdDbHeBskCmH0/kaPN1iNp8f0RnWkamF1dEzp305Vs/
         /pKA==
X-Forwarded-Encrypted: i=1; AL+hErHy6xDJQqcRkcnJhkW7udV1FpBjM96dnDnHE/TW0qA2siF5O4EO+7myPKbF+VGn2wVcyumSbt6jt9I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmFLrz+fzlNmwD+y++iWDrtAAS3u5hbDC2janUs3bZjx7fBA+V
	B99Kf4ADNHPcnL4Tr8Kihm6lyxmSpiyGU3hrg3GV2n9JrXdRBzV1gPGnC6GVjvhIFR/0s3y4V02
	rOaWxzNLPy2F7FM7XioF5AohHLaWE0k410PQSe2tz
X-Gm-Gg: AZFdTZc2ptCEbQNgUtdBNS+mU1wzGCgfpyIyuqdVellSFzJ8NY2jAFO1DvyjY+VyoPx
	qbZ4CI9AeauShhjrbycOzAyV3SX3eMmY5nI1BNLrlc2IRgYvMIIQ6xxntC1ifXJYhDGPUbCveO3
	aqpzY5GYF2hbaqTl66XmQDV/J7+8bF8AfdtFWFJMujazmleXDl0p29ExPppJ3ZCwLDFrfPNtRe9
	e3ZSwawc/2t/Y6xFv69rsZiULAsxVtc96AJfCUd9OL2CpLMGgqNn9wjQ/TiC/J5ZMUGoRGS1W0R
	IK3cR79l2APOYCpUKpmSq+qrak62+7+WmaM4vd2FfZTknOMJLFgfWEbxNu6Zfd5ellk4Aw7qpwm
	n66mYYavEJtTFTxZMO0goubor/0r2VCCQuCncDmmQZ9jZK4cXPWByHHrrRy9Y0cyXOqtyIgSER1
	tsVlsTawl45g==
X-Received: by 2002:a05:622a:54f:b0:55d:34f7:3d19 with SMTP id
 d75a77b69052e-56050a518bamr105772871cf.56.1797621331016; Fri, 18 Dec 2026
 11:15:31 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:15:30 -0800
In-Reply-To: <20261218-vkms-all-config-v8-5-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-5-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:15:30 -0800
X-Gm-Features: Aa3M54oVjv3oTeO_qFoiAEG1XlbvlNaXLySV3rtojWSZa9FSW8hjDwFdz45puAE
Message-ID: <CAC0gqY4tNobosg=g7Tm8EGGgz0C9itGyOQwc2_oVDK_TF=ikig@mail.gmail.com>
Subject: Re: [PATCH v8 05/42] drm/tests: Add test cases for DRM rotation name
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

On Fri, Dec 18, 2026 at 19:27:54 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> Verify the DRM_ROTATION_FMT()/DRM_ROTATION_FMT_ARGS() helpers.

Looks good, covers zero, individual flags, combinations, and the full
mask cleanly.

Reviewed-by: Mark Yacoub <markyacoub@google.com>

Thanks,
Mark
