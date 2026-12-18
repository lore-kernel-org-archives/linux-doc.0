Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621420;
	b=PSkQxjrSIYzt98ZVvNqtMN5eFrxyHupsnx/7nV6aQ97eRZwUDdls/RmmVu2kAp7TOxNB
	 dTxHFuHth0peA2LpcRrL5WbEhcUEXa8mrJeVAkbY1FyHGDkBcpWYTNCL+IMmFQipy70aK
	 IbzqCS4LC9CxN3ae9c9aiPjS+A+NS16aARvxEG8fqH5vulFLVLi33lGM6Oj2de4SHfavF
	 YnSvgKkWKaPpUzYKi/sboDp9fGPZQyos322jfRCAef+o2N5lMX0UI8bqrBaxa4I4bqnnd
	 5lw6Q4mYQ1a+1yLwlp39cqhFOYb28AfTVmKXQE098CW9PNDG/JP2LqE/OSsiG/+XP9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/QwF7hFtpb3DPsPah79REGnA2NW7a6WQ0DSmI+y3lV0=;
	b=0JEc6obpt96i3N0sBLozE6KdO9SBovrcTo2QUwaSmro67A2wE4eyntAEmVC40+g/oc8Z
	 T2ldKXUZecsTpssBg3LO5zcufNaINq7p9c3vVmelRSyGs+T8GMrHqDJ5Amje4I495Tgmq
	 l+9MHCgtOUgC0YhLIyXIEyGdfINQoHtF4okc6qsQn15GSq447xU+isxgaUyZHKuLRdT9p
	 IxKKMs7KewrC0hBrOoleJ8rs8aXxM6LKwRLNjkPrG+P9bT645NDt8GeizMWu1voJC/jM1
	 PH5uLZ2xIYkqVfFxjZTSaAZ3SoArnJ2J3pbcPv96q6RHKG7R+EpepC8zdxfn8QrQ+ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KNc+arZs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDF85606A32E
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:16:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDF85606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KNc+arZs
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5603e0fe3bcso24046731cf.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:16:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621419; cv=none;
        d=google.com; s=arc-20260327;
        b=CnG4z5pykjpfzWA6UpI1Wz83FSbrlLr3S6vY/SX0GacGskhKzq/rwJYVgjqC8+B6b6
         Cq7vzug2BtH60ZY8EjywIroyfzzr8IkvyKZ0s9FhqcSIsn9YsCqrjbUSqKOZW8Vzc3yG
         NgZND03Bk9RM75k4wnQHE+LZFWNKU3cpQH0+tty8DbkZNJiOZUqm8XHsPULz0OH5CuKr
         OJB758OuSZlWPyIqjY/2fAWlEaCumegT/Q3lOb0y7SB8NeahNzpjrNif+6XnQHPrVWOt
         RpEvWfxf+gH6EYqZStYcs0a9TB52ozkHyKh7nJtma7XsasmvgEj8d6GXPLJWwJDCM3xT
         lyHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=/QwF7hFtpb3DPsPah79REGnA2NW7a6WQ0DSmI+y3lV0=;
        fh=YhxOF6v0JcWzfmJ7EM/bClhTEY0nB2iyMuXGewCCZvs=;
        b=hg9x1ljAsvSjCZP6K2qPSA0+FnKk2zOYEViGktAg/koRSet/xqViQgUGZJaLwWiztQ
         3jAEpyIJFQ8P31v/Z7qzax6KveCGjRljhpQz+S/RQFbQZGRr89BO89CXTwfR4nFbDRL/
         mXLYy2gGCKQYHPz/duzVH8zHZDAduQ6ovI2We224veTqdYd7PPvSOtgMpNNa9hAXDyMc
         Ow/bm/fgQobobQdbHGmu4uFz2/pHlHgGcKWHZBTvS69/c1xFPA8b/RNsp71u9UOdFSwo
         VFQ5+PMg1VQmh2Lkuzw052LCPGh7GBtxIYNIPLo8kRS3S/iay0v5hkKza3o9cPwzLdNC
         ua9A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621419; x=1798226219; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/QwF7hFtpb3DPsPah79REGnA2NW7a6WQ0DSmI+y3lV0=;
        b=KNc+arZsxV7y+RarlQC2BxJ4l0oJEY1mOyfITj6L7OMK5CO6A5kI9Pbu6HVxyFWzTH
         EfnP48p4iAENPp5gWSx0Pwouwoe83DPUR16b6597RtgoeSMzzP1FKPlGuLr/XjDt1pIc
         9ES283aB5IbG7WMqVo0iBQfkSjzqO7/BDZ1xkB2Nl0F72Vjyr6MoIe5CCuppmideG/Oi
         wn569Wg7iRHYZyzIwAUDoyqe6OO/iE7xyrdY0hOtJdUwTGTPpaKbsKbuXB8XixH5E2a2
         GNv7plOjO99oIDNdbID/QFlblA0s9YWQfy9vZoS4OY1RnCGLLYTCoiULhWrmylrBpgd4
         sz9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621419; x=1798226219;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/QwF7hFtpb3DPsPah79REGnA2NW7a6WQ0DSmI+y3lV0=;
        b=toZrGBP8Lvah7+QZneyoU5yI0HKLblm99IAECHSThgSSIxR0m8h16PS4Rm2/UzUhAU
         /95glaSjSZXIeK7AsWs7X+mcavZ+Se+ktNMr5W8wysJxrXEUuDyyinBuSXhP9gkou9QY
         rBC4A+seAzE2O0BqDP8oNrfRsefPEBVcH8bWkfEp6Au8v2fnb+p/kE7AVdoBGljG7UY8
         Qz7MuOuRLbxVgpJY/PRrfPKaaFSdzLXZOhHh83KSkdN+00s977zUtOiFb+x8h5Whf9Rv
         A/InShLwAtXwdwc1dbXUFOw9oq2bmsroA3NWk3ZOCyJW8ynJNFlyj8io9rtWQ3qH0KfV
         aCMg==
X-Forwarded-Encrypted: i=1; AL+hErGQKGCpc4SCJ9DRn9af7ZhLjIdmyWKx0vZKasxfHbhspDL8iPKNAu5vQwMWSGPijS8fpAAN0OVpx/c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEM2NRdsrNaZjms2BjjZVYjI/ms7qEMBPWCGbIebumQA1Y+I+o
	MqvbRF4aVDVfrTAWVauQSq9a7TpK3dR/vH4rNOA/4pCcV7VbxSGeQ/aiyb7oZ2we23yEnHTy6Dk
	r4Ba6qM6LXmLsl0AFTzHd5Zby/tTh/Sn8FZJLs1zQ
X-Gm-Gg: AZFdTZcYPCIHViKGVedqezdOdO9BRDFSLeQdsgsg/Pm/XsxqG2puvw/wDVLZz9F6Wgr
	/807mEOXkvhsQsgw8kbmmpc4OjpLOZaaZrspDSipErv9F2rsZigrnKIEUxAK2KxWqy6q7X3L5KF
	CuU9nskrzpYwQq1TVeXuUHxxNdL/5UjJcavCGfS1ELo5iOMbmcfa+gDCBGUryZAU1mSKAdo/pkI
	Rtc8E7faHpGo51omNcLR5tQrVncs4A+kXa1cQKMGy2S+lLwAEDEeQGo5uguep8CcLASR2X98+sk
	Df14+hl6Hr4zKdfj4ccL2N3HUphLEXvpjgLduOK5ywJXK2nObnYzqoz1Qpb1d7QbubkpCNVeCq1
	Be+LU+Ga1APpVfgbnMYmsukYNWZIs1I+b9hGA7b90hRRwV4JzOmXkEWqRiRv6N1WTkMF38JYDp2
	0woFcXZMmbcg==
X-Received: by 2002:a05:622a:313:b0:55b:90c0:69f4 with SMTP id
 d75a77b69052e-5605d04b90bmr52664641cf.65.1797621417968; Fri, 18 Dec 2026
 11:16:57 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:56 -0800
In-Reply-To: <20261218-vkms-all-config-v8-17-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-17-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:16:56 -0800
X-Gm-Features: Aa3M54rP3SZwdsao0YfnYabRF405i_aLh8SqOGTq8iOe_7fStgkEt7_yI3Dj8zk
Message-ID: <CAC0gqY4w_uVyfXBUW97pPYi8nWw7uw3FxSmBQtA5-b4PPMQe4g@mail.gmail.com>
Subject: Re: [PATCH v8 17/42] drm/vkms: Introduce config for plane rotation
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

On Fri, Dec 18, 2026 at 19:28:06 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	if ((vkms_config_plane_get_supported_rotations(plane_cfg) &
> +	     DRM_MODE_ROTATE_MASK) == 0) {

vkms_config_valid_plane_rotation() does not reject unknown upper bits
(`~(DRM_MODE_ROTATE_MASK | DRM_MODE_REFLECT_MASK)`), so C API callers can
pass validation with invalid bits set and then fail inside
drm_plane_create_rotation_property().

> -	drm_plane_create_rotation_property(&plane->base, DRM_MODE_ROTATE_0,
> -					   DRM_MODE_ROTATE_MASK | DRM_MODE_REFLECT_MASK);
> +	drm_plane_create_rotation_property(&plane->base,
> +					   vkms_config_plane_get_default_rotation(plane_cfg),
> +					   vkms_config_plane_get_supported_rotations(plane_cfg));

Please check and propagate the return value of
drm_plane_create_rotation_property().

> +			seq_printf(m, "\tsupported rotations=" DRM_ROTATION_FMT "\n",
> +				   DRM_ROTATION_FMT_ARGS(vkms_config_plane_get_supported_rotations(plane_cfg)));

DRM_ROTATION_FMT_ARGS() evaluates its argument 7 times; if
vkms_config_show() stays under RCU without config->lock, load each mask
into a local variable once first.

Nit: adding a case with reflection bits set in default_rotation (such as
DRM_MODE_ROTATE_90 | DRM_MODE_REFLECT_X) to
vkms_config_test_valid_plane_rotations() would cover that path too.

Thanks,
Mark
