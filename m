Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621494;
	b=Sw7WI88xyEOrTpB0XdaVZPVTTt+iTN6KnWWrwAUFFItBhUUAgGpGEw+urPs0wO41PG91
	 Q9hV1luo8cHiB7+baH7jsyuu+zoTdvVI03b4NFC9V/8/pBFqprRGOl8Zm81VgYi4uI9YT
	 3EVw2451w2PCWnBcRtG44CP2iGbXOFk3oY7OixiDa12rowua6iG1x5xQJzaQ68VMbGwtP
	 faE2EG5QBFkvjGdzRDc0WybJ0E3zYEwRkCh7euN4NpWSgwoL8tVN49kmYpyPhKsBCB3jg
	 irCf22N6cLH06DJsXVHmyZQCp6oGgxp+mCv/IWVj9axCGVYapPfSAiIvzDq1TiHUbvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1aUgvapLmf4W973U8J+jWoqvHD+v9i7k5w8Qp5woC64=;
	b=P0k4d1nIPJfb72C99ER6C7q5CJ09jJdQPAwueNhQPiBileq9F4gDgpPLZc9mdJKtXtfN
	 9/j/VCDYAoI4JG6eUStQfSsEghp8l8gKgLOg8zNFdXgSjvEBSNh1ZqncQQHLFTshNw0K2
	 dykgJwO8sYOJpqeAIJy6Hn5ptqUP83cuSKcwHiUC1fcZ4F7nxkjzGWGQMSdxRigYm4FHu
	 EKnJjU5gG3paPHxDstk1ylH6WOrwJJSJXHO1n1kwiRKhLqlD3XnmfrLoIeG0/CYqk/kth
	 XFqngumBd9NrFTTXWU7Sgg5BM2GLxgrXvzhKAA2RHNtTdjmfI7KNLSV16Uv1bVtwszw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="eiNdDxY/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B931A606A337
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:18:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B931A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eiNdDxY/
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-56030093250so33483961cf.2
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:18:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621493; cv=none;
        d=google.com; s=arc-20260327;
        b=BmivDYeM6Lbxaf8jf/syflTYlpoHdxt1VGr0UXZQYSAZ5dQr2DUUw+erv5dFg4KJ8a
         8sPc/kiFJM5LAPrD9wEMV5FRw5NkwGdp5lwyZBmDS6Ch502DRK8txadUZ7xi7jwAEbiy
         SM3s47JBtAW52VnJoMoQiY9MZ9SSizOgbviJvUhruSfWL1U35Y3Je0qoIc3zrrmXVnEU
         rkqJDC4csDo4zBwKaa5SP/ScfAVbs5Trz5VgrMtm1wurQ54R6iIjeKQh2OZ5PZYysCTg
         /5XxKW+UL5a6cBVHuJo/QrPs5ZNXJ1ulZF2B6jNRkg+RNt/4IDYbEM/n/1NzCEqKlfws
         DMeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=1aUgvapLmf4W973U8J+jWoqvHD+v9i7k5w8Qp5woC64=;
        fh=OLTm7xLX9S+K/aAHqM68KXEybgRXtxd2G6oOnWbXv40=;
        b=iaMeZfweYIgRXnrBWSvWZr5pa/p2cS1oe0ZPDNaf13QMetF2FxwbXQRcSiHsG0KyT6
         rFD/+uH433B+UzErvXTr53YJ2pR5WQiAKchll9zMRVmyE4CEiRV5Hu8E82E4vT8tw87F
         kmKmkk5+jm4A4SitpAMoazVD7pSQI9qX3vsGoeOetBWC2meBWQO9egGAaxju22XcJ9e7
         hU4quSejcy30I8APDZK9kHRWMCgP0uqGT8Avu8/R57qHefsPKjtdtIam4L/uzNCnknM1
         4COYd4aSaD/hsM3N95mnK27rHWe327/WqhDDacVrK6u1zQiGq3oN3vvzUyPkwZGKzNFz
         mLrA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621493; x=1798226293; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1aUgvapLmf4W973U8J+jWoqvHD+v9i7k5w8Qp5woC64=;
        b=eiNdDxY/JbYPQeOXtV/nkMj5t4nC2o2T04Xz1a02Xl3OsTqz1c1D271vlxu/3EX96z
         Hls1zCZd3VNsKjylc7+TpIN/EWy/ltRxw39ceo1fdJsRuQ1xSpZ7wKc8iYnbHr6E9KV2
         UgqTb53b8AGP56qCv4LNcuxMzA9Pm0qjRi37CvkAMYgzdSSD58fnPG6P5bF8e5ii3M5I
         5jZtzH0e+2Lo6OUA4zbRin51F3nZSzXuSg8F3NzcJ8xwgmB4AieePIE+R0EEhKhQh6sj
         mJbD/9ULs39Hs+YCp52NXN//SVsOVJWTrDGqtdiMhoho0fqBCcgk9sAOqAhaTn9kxYco
         6sUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621493; x=1798226293;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1aUgvapLmf4W973U8J+jWoqvHD+v9i7k5w8Qp5woC64=;
        b=wfZvJktGzRuCPPgESTZRol/BZg9DwUT1kH2wqreUOwcGMlNSA0nkC91q+fux7D2YM8
         nHqmluUPEYKWbM3q3cTmlxtCL4dcdYoXkeMS4Ox+hIOBcWz868AVZ4eEKv14g50SErJy
         mv8m8kG05WsmWkQ4cJAbzep2JCvJAhc5N10Nazc99lgrclaalbmjqh1WDkmUkTxFVLz8
         9lPTPvgM8OL7XdVDyrAPzoJNWuQbTUhov3xgHucx+MVk+Y8hb23Kjf2OvEPRWSo7gL2Q
         AVNbMPIw5DvyV2eoPNB2OS6Zzs8P+mIRU6sA7vXMKATHhF+ishbC5dJN/TynjAcXEdph
         VDOg==
X-Forwarded-Encrypted: i=1; AL+hErGSDmWfsXUTuhwblNK2rzO0CG7f9fbeho+ugM3RX3dynX8P0og27HS9vBQsWwHMqNe3RhEqCuMLN4k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGexaXywACKwoafYNMoPhgRvtWxaZuAjUXwDJbyJ9K5oi6+Bs43
	Axboyc21/troK0ecNqBxY6P9XwgoJ5U3kFWjb3CMVKvSYM7NNyFIfdU4TxfPVaxSnvweauJUFdz
	ffgq0gXyfgGams5oEIn5HDgAF0K45sNjgIQLes1+F
X-Gm-Gg: AZFdTZekT7esN7GxuGNbYWwyRwstPOWdidU+je2lk5C0DoBdaUaUoYaOPgq79bL9gHL
	nmgmv1PNcsfd41l6w5Hr/i+MDbAKygNWlK44vILMHLJvika1AA2e0dLXbPAwespLe4/zIPhh0AA
	Ulg7e2s1z6zKWcxmqzpLaVr8dAn6OWxcIGnYJYKM2yHAaCeyHqhQkas7j0SQJBdJuoO2mn/rYNj
	uuTFCMSbrkEXiC7JB6r8CYfhvTQEkZSFfIPmGOHMwzdGwil/eswpHJ2dBhLZ1nx0/HqRb+84api
	tnAnFYw8gKZx0Rt5Qfo7kRN09zgTV1/ASTfP2O5nvk43ss+ue2ahBuOs3g1iszUSWhMOZt/T8B2
	SIYu/WdrJT/8j9NbAdJydsxQRthNgWX3NoZpVlZakuO6vgRn82JorCzkVnaW07X6edg+p0IbkXQ
	UIc39xx22EbBk=
X-Received: by 2002:ac8:5fc2:0:b0:55d:137a:244 with SMTP id
 d75a77b69052e-56050a1ebb0mr97368771cf.12.1797621491482; Fri, 18 Dec 2026
 11:18:11 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:10 -0800
In-Reply-To: <20261218-vkms-all-config-v8-29-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-29-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:10 -0800
X-Gm-Features: Aa3M54qd3WSHSRI9uxhbiuDKoJ3MJIs8fiHhEa4ptrll32hn51034LfWAI50TjI
Message-ID: <CAC0gqY4_bexTgJE5XxmVqPujaxvtp4FJYF56COPH8KgUfcr1XQ@mail.gmail.com>
Subject: Re: [PATCH v8 29/42] drm/vkms: Introduce connector type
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

On Fri, Dec 18, 2026 at 19:28:18 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +static inline void
> +vkms_config_connector_set_type(struct vkms_config_connector *connector_cfg,
> +			       int type)
> +{
> +	connector_cfg->type = type;
> +}

vkms_config_connector_set_type() accepts any int via the C API (including
out-of-range numbers or DRM_MODE_CONNECTOR_WRITEBACK), and
vkms_config_is_valid() does not check `connector_cfg->type`, which would
cause an out-of-bounds lookup in `drm_connector_enum_list[]` inside
drm_connector_init().

Could we add a shared `vkms_config_connector_type_is_valid()` helper, call
it from `vkms_config_is_valid()`, and reuse it in patch 30?

Thanks,
Mark
