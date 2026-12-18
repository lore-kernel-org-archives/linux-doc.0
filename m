Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621393;
	b=bEb0m95TpESR0F9Qmtte2XoxeRQlFIYyYdYP/Mo0V159uIkhUPHci6p7GF1S9FpgJBRq
	 Ob9d0huAAM+WymaVvC6kWDea7GFVbJVWtSGykCxCZ8ypDgKE6cXLoA4Kz7F1az7YP57Li
	 dWiD6v86fIhTm+FWfh0fFL5r50hT37bdQiSO4c2AUMaOeYjJoe61sUhNX5SE7+PLAhM94
	 JLy33WRlEqEhk3aGJ690BnW3WIYvG9neSuc4NwKjNkSqWmw2Ah++6x2oF1b/jr596f97R
	 MYNBMTs09SnuP+f7YznCZHSOaGxqh29pnrGP7DhzxrAfOfzyX02kSoEHTR3HNTbnYpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=CrhFqS0M5bOresk/pc/oRSc0e1UToS178uzGdHvr2OY=;
	b=1M/cMrP/Etzg85BRduBbd1ZLvAT8fsOEVrWyT0sAQDRgCS2BjPZiWCJYw0GPElCQ7Gu+
	 4AUuc7ZArBKFdLppNwIxWdlmX2DJg0v4UuXEcx4o35aZrCGGl1n6fCyT8LSnirNWXDFsQ
	 LCzfiiQ8/BGc3jtNeZsq/MnOdnWGMTuzuMW4E2JwPoE4JhslSWYiCltGz/UscVwjMyiFP
	 VJlvQ5CtlcBvxCKEUyJJGDGH1HzzVzLezTN8TDvE8VGNsAmMOyEwnXbxxzOq/i00B/o+j
	 kiZpMwqX1IBUOyhX0MnxjgYRBc24bx6i0buL8AAU2//j6UolZGjbBXSxRM92bfAm3Hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="JXQ2pO/h";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B83A606A682
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B83A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JXQ2pO/h
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55e717f7c9fso24783911cf.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:16:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621392; cv=none;
        d=google.com; s=arc-20260327;
        b=gb2560qcb79u2OYTPkRL+Qql3Uwq2hoe73M5Q2Y8wp9dhLheJxBA+byW86b+PFUg5A
         K8oJua4DJoXHgLgAlA5yl76BjDmQb0S/UuMce3VEjVe7ildc2UvJw6br4+eGTn/4qFYr
         N75wGbkzVh9hJ4GP89UhFXFT/kyRThh3GA4x035iACr0wvz22NVPU8ZwSa5fv9cyH6yy
         nljaHb0dXx/Zcardvjv98knncxT7kPAJmtISBvZy4G7q8/O6X81Evqcm7Zfnzbjx7MQQ
         tVT2otJg2mUEqq8LswuBmoOj04LkF56mVLEMksOwJ93eZpv5ohCRa+0fJV4woiWIM2YL
         F+Jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=CrhFqS0M5bOresk/pc/oRSc0e1UToS178uzGdHvr2OY=;
        fh=6f8aQO7aHiKnwSG5qlHCjKyYhI/Tsfe4vdtxF+iVJtE=;
        b=DCv/D3+456cZqbSg3XHo063MyqSs8ef/UC+RCZOULlg769Q04hbgBjYqky9GhZQ/5U
         SzGPw3/BSps6iy/P9rVXICwwkaQ4Jzh04eS+2ZLqvbR/Tz+4o5urheHuSUFGF7Lzpdxf
         ujnVNhrj+Rxy2Bm3fRy7rWjfiY+cs56SkOZR7m/a6//cUpfSWKg/wIRBvr18U88b1ZQ/
         qVbT6HL/CvazdEiEhXaK5x62msISm6AS3RYF4ao9H0B23Z8heMzcGtRepwV66ZGCXnx5
         te0uEBWEQzfSmwZWs/GjKqQfBm0KB5E4gq5dO150IlAlHfQ5QXHFwqGVlZKItndMJwmp
         12Hw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621392; x=1798226192; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CrhFqS0M5bOresk/pc/oRSc0e1UToS178uzGdHvr2OY=;
        b=JXQ2pO/hRTrLWuET8jtQwRLdNYPfhMtegjixmcADdVMyIT4mcy2lko7XlgpWqf1tWR
         ipVC72Jgn1gCzcY/zu24qzJpm0xsRGHeV16iYII/CWp4DHzXHnB7RIO/dx96Zaxh/fNe
         e6zZrEjj0QVP7YpPkGQN9cZJkXgSyDTRylzlHhWkIEQnqrPwhx2fkvQBKhH+H8wpcBhx
         UQvyWY0ahtrXWxPznGf/Zb506WW2gj6ziEUVbgOCCiUFGsplcfZR/6c+0GTCb4t//Dbw
         Gw3GixmHFiSUMraN5iv58f/YPfPCZ9Wt7tgbv9/2QWd0Or779vf4i3Ro040iLsiZ//t8
         hxVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621392; x=1798226192;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CrhFqS0M5bOresk/pc/oRSc0e1UToS178uzGdHvr2OY=;
        b=ECWujjFIb7aGHn4ZeYc7XkXYe6yGTRbPz+piLKIyPcNdQ8XqnMnT7MQJlYzPMHq3WR
         zu9Wz2YWcvpM8ZkG2oXGl/u9U291h1+MOuV5O5PzmE26zhswrWOta3K4fIGfvGmc6JTk
         whMF86CH3OvYNT6+J7uQhlwY3lW1qI3bCpIruL+ONLnaIb2m8G3qBcAU45FhaCE9Hiif
         KstJnJrEOkGlzewjerrshvO/5Squ+Ewa+MfcJltg/oTbs3njRGzgqAol+3enUYS8GzVT
         40t88hCXdwEraIuKxK7goOF2+9FWqXKZRIRoOPN5qw52GVc+qGk8j6Q1V4HuefIQptBI
         0SwQ==
X-Forwarded-Encrypted: i=1; AL+hErHzTbXRvKWFOHvLe49/KRQRO5dMXjRRyn9ol/RbkZy/JZApok9Fg7Ij/dpfU3Mbpbf+q2jRX7Gs+Ck=@vger.kernel.org
X-Gm-Message-State: AB4q+uGItBxG8xE3lFi5zsQn7sczGbCzOEuyZyiDjRF3O0J3yRu4JtHW
	a0hUJBKZSTvQBjebySOduWUKqosNonB0vlFOby+BVsr5pI6XKeHIQ2C+cTgBph6OVArxTh/Bbss
	dIzTCsLH9y5gmSQZ9nOeBJ3z2t6hwNPv8e/FhzE5/
X-Gm-Gg: AZFdTZeAYjWZisi77g2yK+FiUTBywaBZWj2ReiEupVXr1DeqGb0l3jTmA71XlMJG7I+
	mYZDdFdonnYQl9rP4dA4Dppn8y39EqxNIUL+EVcseVbpZonomc97MQRAVPjDGqSlzIhlNcEdTUL
	Yea0s8UBdemzVfhCT1/x9SnXARh97SefotWMbv6CYQTzpaFPP6cP4j6Cgd6EVmGG3yX+oNbUWXK
	ERzL5CW/uFJy6vXDN1KWglzMuWus8nF+HFryJTIZ9RT2YersyXqqD22NY3YoswyILP7HcKHEEYO
	ZngU/ah79zSTflU3OoKSqd1zleBArVt3FlSxwCO+Fen0dk09/KPjAhvulat0JTAkYn1YQlvUiK2
	ln3TaaDtGl22RHH/NgXAgm03ka2XA164LH2Yoe1IE8W0aXg7fJvN4YAa1LzTt/QpxW2dIxe3fe2
	wbEzP8vEicoiB/XIPjah2/VA4/KoPi7K4=
X-Received: by 2002:ac8:6904:0:b0:560:24a8:e14a with SMTP id
 d75a77b69052e-56050aa18a1mr94321481cf.27.1797621391686; Fri, 18 Dec 2026
 11:16:31 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:30 -0800
In-Reply-To: <20261218-vkms-all-config-v8-14-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-14-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:16:30 -0800
X-Gm-Features: Aa3M54pbKcRoJ_FY57vpBb4UkwdxiIi-69aoPRzz7-5x-LFpZxy-hlrl3dR_i-A
Message-ID: <CAC0gqY6FA7cg3pgOEOpPjF1O08gMjd37B9Y3+jStMGspuJrVfg@mail.gmail.com>
Subject: Re: [PATCH v8 14/42] drm/vkms: Use enabled/disabled instead of 1/0
 for debug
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
	Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev, 
	=?UTF-8?B?Sm9zw6kgRXhww7NzaXRv?= <jose.exposito@redhat.com>
Content-Type: text/plain; charset="UTF-8"

Hi Louis,

On Fri, Dec 18, 2026 at 19:28:03 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> Subject: [PATCH v8 14/42] drm/vkms: Use enabled/disabled instead of 1/0 for debug

After rebase, vkms_config.c already uses str_enabled_disabled(), so this
patch only adds `#include <linux/string_choices.h>`. Could you retitle it
to reflect adding the missing header include, or squash it?

Thanks,
Mark
