Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621396;
	b=zhj+KkMdV9zvRKWrJ6FKGZMcYPc49ILBNiDLvuToJUgUZEaiEXH5b0mmUnyAHFn0eB8C
	 psR+8fylrndUdQ5fn1+3RPmh3q7JJ8ItQ2O+ksv6yohfL0w9k7zilgljP+5XSVJYXtoVn
	 oi/Ni1pZRCKH1kiSuuY100r+GhURBdze9DLAQpA3noQNFgzy1AiG2aKzBX+82nxDXebdG
	 AL81bxbeaH7taZJ6Df5Iz+GOyeixZGaHOEuho2P2qt5t6e6buF2y6MUnecz6L/jGbftDR
	 EahzE2A5ivoWTuWW36HGMOGv0Muo+2ErS3tgkjtramkINfSkEbTNsM38h6NBuKzKxvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=89Znl9/8CMvMiy0f54j+iG3VE0S38eUkKIAsFSjVOgQ=;
	b=sj4m9sByXJNa5RmpnBG/21zPyuNvPs9mDsis475m4ZMAxjhbajf93Wl5tCrQTU5PUOF4
	 41Q5ozkplQXAfpPpetAhawUrOYy4mC2HXEdgdNqJSEZ4brc8QSQdkdP7MVIZytuGjE1Kp
	 hGufZPS304iFEv33m8f+5Th3tCW5NE30kUjVaYB2V9H2HNAacz1dLLakoIkVWlS00mS3R
	 IgGv46R/pELaPiQ99o2UzIusl0MW3sz77Y+743dg2+yVrcwu1pYfuo1tUen7cVHLCm8vT
	 FlEkcBiZOn1lF34sD2FfVoUlGf4XqSw2zz9Lg25oFm1zFO33d8YO6Md/9jfer3BIRhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UhTX4ciT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D6AA606A681
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D6AA606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UhTX4ciT
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94cae523e11so230388685a.0
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:16:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621395; cv=none;
        d=google.com; s=arc-20260327;
        b=sJ6SyEyX8uCGZV7UdS7K0/EbO+NS2/i+4O888nHkc0Qq7rCQ6FS1i6XCUKbs6AI9r7
         GZCPa8ucm766F7enQx5UC/xi0gUWeBZsebkmcffoNLEgexv72MvHSCDErVqQDcNLZW0y
         btAWkANhmHV0+QtC0j+6aytD0HK/+AKbyPszp6VgJ0oUggwVDNqt8f9H9deJ8mNEG0Dy
         m9LMv+RUc9qtZwjstkIYxIMbPdPUhNHBiWh+nvgKeudkb/bHekyFw8bLcdikpBc4/VFK
         R11BIMEwK3pmSLGLd/S2OT7lkSwGsTx5VNWKt7qyP7adtsBwAd2gkhRP/vAgUlJthg8F
         NV2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=89Znl9/8CMvMiy0f54j+iG3VE0S38eUkKIAsFSjVOgQ=;
        fh=J1Sz/liKy2hHLOherdSCeeJWHAadw/XDHekokIQZKSU=;
        b=c81Ab32mb8ShR4j7Hp1tbYYjhlDu7sJ5zVXyzrvAQaRwprldYBaPhtcZadZWJ/fpbk
         Ny5dpBsi0lpfEPhd+1280cJ7aE49022rz0duZkmRVewC0QvGKOcX6GtkOes09CRF9h7S
         12Ebwx2qgcznnhlIMmzMf3iuiXirB5bWnJdvSd9jxC3MowzhC26Abekl1QwSRJvgDniG
         bX0oeZzkEtmbHyDzRTkW9sODUUm2X1H9/UXcZJomq1+0ziCj8I3et9rQKxfcFZE4mq2e
         RCVd6/hCe9peE8sHCsG6KINWLywnCOVIKePuSZ43PI/ugf57vxn7eJKUcJcRYH3v+PbI
         x1sg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621395; x=1798226195; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=89Znl9/8CMvMiy0f54j+iG3VE0S38eUkKIAsFSjVOgQ=;
        b=UhTX4ciT4rRc6g8+ShBBB8achfMOqIBOnpWH6+0n+vYlfnKooLOhN2a/kHxJK0l7Nl
         M5wotJCQ/Ok/aBi0/zxEXaRjVUjIKA9LHCjpt1uILTWX9B50PRcU3H+txBEwAHEoeMtA
         1PM/lRY0j8eMAB84MRaB5BTgn/wByJ8+H4AS+8/uzLt0c3jz/bYBI50WXcXO3QazEbA/
         k/CRoxHzjKLlQ/+drsvcDE0lcC0VdR8uJkOboBGS5ULgZ2ieW/9s/GICaMjGotkO/Ofy
         jmTYA3hjAHhxXHdrO3Xn1slqm2rk9A/b3I7NaeZGqwSVSktlwii+Y2+Wod/IAtyfY8pn
         Pt2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621395; x=1798226195;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=89Znl9/8CMvMiy0f54j+iG3VE0S38eUkKIAsFSjVOgQ=;
        b=pcSOShVCe4Swn/7LylfufubkF4iuN0mPvpLLMrwXp+BRSxx+cKg83OTUZLnza9l2GO
         3EEAHAOMChzxFZzZMHit1ZaUy/M0UPV8MlMvWLMJ613R3oZGIidWCGR50utm5tlwjR1v
         oWQK8Em3JhUoLD4qQWcmIWUT4QJAsTJzO+RpWXD99QsAcpE+dd7OZ96Kr/59+HC7vcQo
         utcB0M1C3S/QGEg4qSj1d3r1pmitzUCVeGQYm5IY8PyuNwMV6vnhGDxeCevmIdWfTFcT
         2vtdsoPlhnmQfl3XhTWcwXfr/X/QrVRnDf5E2Ij3/nTfppfaWujXWU5CeZGjMZ2Bsnye
         qygA==
X-Forwarded-Encrypted: i=1; AL+hErF9eZ7/Jpzh9AH/7TyJkKL4tzdns71OZBO83i5TvvJtlyerihjEExJzmYE7cWKbwlj0R+XpxZ2yVdA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNO3EjX2kW/y2HrNaQSGzc/irhXspXD6RAXR7TWk4z9uFAj7OG
	V/VrgFcl+cHxtd04K645uBhFdd+CIpXu+aYwAhmfb9FWFDIYqh1JAxCl7aQ9gPYLNiz91inbk0H
	kHvSkqWTBPqmxeFtvqjQ1u4K2a7hn8/R3qizF23XM
X-Gm-Gg: AZFdTZfCJM9lTwNcevjdBa1qImGJw5fevDVpn6wI/gGZDSuBFIooeqvaVqtNOdREQtO
	T3rtnm7RLTm0jnHOifBWaWedJgc/R0oR2wu4xhnarN3uD+zXNA98NXrPhApLi62sArqvv3wi6AH
	oCAQI6W5MTMBrTUJNoWijtRcQNOaCnPfG02L3T2ynE2lhCPSGlZ9KsqAc80M6QSqw4XPyDjRHh/
	7mj8U2n9r43dnvgKULMcMxK2zx7hxIR68nfcrXsK2ZAM3x4nD+dPWXevsTouKw5m5ejU0oq1sDy
	TPB1vqL2B840cTAalayNRBhKppcwNdfBqM4ZRYNTDj8+xnKal26RQpUG0EFWXdYx79Cr0VWVzdR
	dThoW/hDY1M6cPnhqbudvrS8fgaWtVl31oTTfZGgrh+qrxgOR4cDFju5iCCsQeKjzZQBo/QsoT/
	Ac3ALaLbpayEo=
X-Received: by 2002:a05:620a:a90c:b0:94c:a02e:77c6 with SMTP id
 af79cd13be357-94f11d04dfemr940338985a.32.1797621394789; Fri, 18 Dec 2026
 11:16:34 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:34 -0800
In-Reply-To: <20261218-vkms-all-config-v8-15-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-15-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:16:34 -0800
X-Gm-Features: Aa3M54pXmj8Ol_Y1A48vp9t2dnIjK7LLZ8MG95QWMriJVIWdvbhiz0A6HfgPKZQ
Message-ID: <CAC0gqY6JPYHtDKR_pRS7rq0WWTZ2SguCqEQMkKqBR_i0DiSFSg@mail.gmail.com>
Subject: Re: [PATCH v8 15/42] drm/vkms: Introduce config for plane name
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

On Fri, Dec 18, 2026 at 19:28:04 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +			seq_printf(m, "\tname=%s\n",
> +				   vkms_config_plane_get_name(plane_cfg) ?
> +				   vkms_config_plane_get_name(plane_cfg) : "(null)");
> ...
> +	kfree(plane_cfg->name);
> +	plane_cfg->name = new_name;

vkms_config_show() walks planes under rcu_read_lock() without config->lock,
while vkms_config_plane_set_name() frees the old name immediately with
kfree(). If a plane name changes while debugfs reads it, the reader hits a
use-after-free, and evaluating vkms_config_plane_get_name() twice can also
see non-NULL then NULL. (Under the snapshot design this goes away
completely; with RCU, name needs rcu_replace_pointer()/kfree_rcu and a
single rcu_dereference() load in vkms_config_show().)

Also, could we add a KUnit test covering vkms_config_plane_set_name() and
vkms_config_plane_get_name() (including NULL and replacing an existing
name)?

Nit: `Lenght` typo in vkms_config.h kerneldoc, and calling
vkms_config_plane_set_name(plane_cfg, NULL, 0) in create_plane() on a
zero-initialized struct is redundant.

Thanks,
Mark
