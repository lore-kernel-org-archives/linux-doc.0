Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621503;
	b=rd0dUD7hR9gV2kWfl4UX9lnOsS/bk7TQxgFG1XVtVQtgeHHS9F6oyheu5RKrEyqX4qdk
	 7vYE2NZ3DKQB+jQXaZbDeJ9Jou4FVwDQql1BylSaiBeH/8pLuQ6BMA7Y4T1BwsdC8Fk15
	 UvkfCUQqZrPpO7IWqR4waYblTbSbSJvl9W+2NM7dAVp1MionCBJyiTBzhJggFVMZ9SFZJ
	 Ks3KPMlgqppMilQvoBiOGp8Rc6O10b3G/xkPGeQNCjK4O+kSaKylCK89/yNIRZX+Teo/r
	 4w6S1N2Yx2EYV8LNwOsCHO48+IU/ZJfKOgixblGtkv0yGPRTqA9qT88tIw4XM70pYlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=jKRhA2gYE14GTaurypkFG6uTmEGIrY5FAMPHkG8kCXA=;
	b=cIWRNCyG4BM5Wubzckjwp64I5qNjaVtRno2atim9iNacIiQGmKggzU7Zmvk6igMecrP4
	 sa1XqPq0r1c3P3CNbNV6ay07I1xD49yvH4l5PYVB0PHuirK6PKsZJ/qTkhPw48Vds0ra0
	 1CU1bpNxf0XfwbsL1rtpMTtggzOEuMEy9C3hVdaU2ewuI8qZV7dEVDczQy8nBWz8TgFmH
	 iIsCCu/1zeqEcSDoIO1ypllCgOCc/fd4cDnXjVd58kz8mks5madL22D0clpzNk1Rf0pe5
	 haC4LLWCHS09h9lomJtAxzxFL0J2253pLVbVR+fyuEivHJdwCjFUGHUEAdL027jBN8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Cg5fz5Gk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 787D4606A334
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:18:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 787D4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Cg5fz5Gk
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-53664b4860bso22912681cf.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:18:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621502; cv=none;
        d=google.com; s=arc-20260327;
        b=DCinmUiWCuSa6WKKXSWrhIGS4490wQJFcKtoo9tJYj3VJ0j/cM7DGfQNx0ChqZiIIx
         tL9dlM5YizS8de9RpKxmQ4BbMTGNGQ/WqAoM0KJ3X+og3+7EigLMZA2AntJVochGCVXy
         +CKUAdIBveyVor3Kudsm/MjymHFv7YjSkIfpmCPjpEfOXxj2aksl9Je+wYJ00JDhmRSx
         FbPNJY4gGDB6qf1dw9RJgNeQYRQaJQkv748Vo4Y9pEMI4D3PyftQfDSyljAv7m0CKae7
         9PIy1f6scFakoZdA8FaEKNnKpGnpE2RUL8H4hf6n3nbzLZ3bMzfCRjs7nRz0MsL6EBkb
         k1WA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=jKRhA2gYE14GTaurypkFG6uTmEGIrY5FAMPHkG8kCXA=;
        fh=K0pDFwJX+/ij1Qw7pba+B8TLtxdfOU53QA1Xf2ewm+0=;
        b=pLZWfSJpLI7LD3bNncG4uqP+iTDCx6lz2VI+aIRE7GBL3Yg6mgzUiq45BvKycpEQ65
         ZWf2UaxO4F12dKCxzLV+xvVQuQISxwCY9ACpCaGOWipnG1ARjaGW8aJSjiGUqZ33aH86
         s4PIy6H7YDqXwTE/60k6dQ7xYEOB9ql210OgkQlhJHfzBlTnLzWNccMg6zrm0QJnao6K
         UWTTHJPIKpWq48wK/dy4nskKDNyvkkVfBs+IYMTcib8j5q40OTT8i1PpQYvt4zLfZkd5
         1TIOx+uJtix8QT1UrFb2k7d7iccDuWMAkDqj3rjVi+Qtj11Yfl0ybz+6pjZ7s+WcvTwx
         UJAw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621502; x=1798226302; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jKRhA2gYE14GTaurypkFG6uTmEGIrY5FAMPHkG8kCXA=;
        b=Cg5fz5GkUx/ybBGV66eJ5VReIMRuEojPWHu2uiSAT2/7MQhClF/wuSs9Te/TARG1td
         8IiEayonSu7lRmBrXE5jQOzM1+b1/74jV06CZZ5BXwkV+CrsL1RmRFolA00eVCQlq7vv
         bA6iPBdcg0Bn5KnKJqYOpe1/V9GHUJt76/e51Is1LMecLTq/ut9cpmWdAHfyPl5Bp67C
         2MP0wGEaGHxyN41pe/Uo0oH/VBtMDeJLkMR+jetNu9cWpbpeKxJri9x6dGqh6wvfOred
         S1ib7iAQgH6PuSrb13NCdNgqazCjSzGWMmSmeJQwhZssStgTaDSkDd7rysV9ShWgxL9r
         O3gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621502; x=1798226302;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jKRhA2gYE14GTaurypkFG6uTmEGIrY5FAMPHkG8kCXA=;
        b=W1AbjbuM2bL+z1fr96BUF1g82aIIGNdos02RY28i1wR7Ne+1NOTYu8hv4wVgCRpjlX
         mWRLMDcSmA8VgVWRDM2h/kSBUCWmkRr1HNUmrUYHG2lzlKT8nh2hObQZbYpCUvuQ7cN2
         b94ZSbfDAkI2Dkizv+aKdwjSHnwnBJYwS2KEvcVdPi31FkJsNRVvoCAhTluMezqULWon
         pcwiMlBMa3TatuGoWY8O79w4EIABbo4dBzbgrrWE9i/iKckLyCwNVC7uWkeIDjayR6DD
         l2G2YAHA8O+GH3imoRxTsh8BB0reWmI+RzAjhZio21e0Hdj9IEL0Qx9J0Zu+l50ScOPz
         o79g==
X-Forwarded-Encrypted: i=1; AL+hErGnFTEnxtU+YdpCJGDd1cbSlLoz4OZEsAdzCAKvwwyU+A6cy1S3fxBCtnrKu4lA+X+0K7a7PHrObPY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtUM6oXISL0ZbN1xWnALvxjUowg+f/pikBWFlq+ABHEEnxMWSN
	LOP9187N+96dxofavlCCUSK5eboYvtNFRFqFzlVMM5gbM4xN1AJxJA53/4zHoIXw/3BQmAT+yL6
	RAb+8rrZD5Vs5vPepCF79uK9tjoAJskBjW9G+jai9
X-Gm-Gg: AZFdTZc4KZwX5qU/z2sRXQ/c6KbbCspLvrVbyE6xgnfO9ZqhpLPWz2eGutDFg6N/9Pq
	Sh4YMEvBDTTxpzvmzVJ3YVUaxCkWOTiGKVa1VXkWRxBB6057D2gqi5gYAeDFutAiEJBLwzqzLl2
	KjUjuU06D7YYQLALX8r28cgJdqt+AdPYHOaXfT1cqs9O/qMRU+U+3ZNe6sRQ5Idkkjkgftr+836
	kufMcXKrNY7GKHbesnUZ0UQ+goHVHAF/i0VO93Mcyjucv87UpLbt5s316xni/DP81EFT13Yhexy
	zaS2e4+2w2tJQAUzgsOoB4/BXlwTjbblaJLFbwxh/QveR3FrN/XyjohCpfE5zLBkvoRivzWJKVH
	E2Gm4/XACJ8RIf5iQvxEpHBUyavfjpx7ODtpkNk9E2Dr+VxZGKnwBu/ksmZ58octMNKlN8jhl7L
	pJhPUyivZAQRIU7RnOg+w/y7+gQQLGIOU=
X-Received: by 2002:a05:622b:3c3:b0:55c:d707:5994 with SMTP id
 d75a77b69052e-56050ac9dbbmr94202481cf.32.1797621501821; Fri, 18 Dec 2026
 11:18:21 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:21 -0800
In-Reply-To: <20261218-vkms-all-config-v8-32-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-32-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:21 -0800
X-Gm-Features: Aa3M54qcBf09-pK5BWugPOVrMcEm7Im0kmrdW8VXL9x_4Y2i7B3bfa_a4tRtTZQ
Message-ID: <CAC0gqY57wkTsLpJSBY1s0oEq-5xJnw_3dmbKR=mjZgStTvKjpQ@mail.gmail.com>
Subject: Re: [PATCH v8 32/42] drm/connector: Expose DRM_MODE_*_COLORSPACES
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

On Fri, Dec 18, 2026 at 19:28:21 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> To validate vkms configuration without duplication, expose list of supported colorspace for HDMI and DP.

The code change itself looks clean and matches the sets already in
drm_connector.c.

Nit: the commit message line is over 75 characters (checkpatch warning).
Once wrapped, feel free to add my Reviewed-by.

Thanks,
Mark
