Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621530;
	b=WQP7vmkwKSzWNtF3fXn5hhStF0gKoT5dZjL4HgdISobhVrMNIHLdvA/+oViHmEHK7noW
	 Ptn05P8rVDzcjbVdEG15mAJI1630BZX4stLDLsKFYUqOQuXbjvUHAQmDj8GSRqQ8y802w
	 7haBiZLqgtqVZfzWGhBf1sW1hvHNrAUoFaf7NsBiBBSIMBgLWpScW/DXOXxTRavy2bxyp
	 yfNOUelM41lIHwa/hzy1z49uPYo3K3i4Jen2g681TMyISMVmInW8x9t7cNw+22t+eCsLz
	 jVK1GrrtbATEDHRuc8f90HjBUPbjoaLJ7bBZm5Fg+XpcgeZpzolitv2IwyrS/TO3w/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=kqAbs1XgQqd4nAmvSFcbgJPkCgvAjXq6UIhU+p1Yf7U=;
	b=UyjS9rFLi56IIVH3iMUZvHtyqenkmPemJ2VSK1AHFfKCllP3h3YLhbDRl0LTu0J6SCCc
	 GGjOBszZhycXYvukbxzEvtJ3hpzzMNCej48MWOpHzu1dhw97zMMvyW+Hrox9cmGQhVZIl
	 0WAaSE7sMD/agzbN3cqUpcnu7hQWFS4MDmOTu39c2X9hQ1IU46yzhG4S3DhQwCwZTqhrm
	 tN5OjKlQE5fyJ/4kGamLcFUyHZl5TM+03nIWeE2tXDU3/TfqmcIdPJ+CN9plO9rTZn5Ge
	 FZnf6KvJUDcgrSspNEIgE5fF8cfKcQmx2F85KQVwgQGuvzzSCDpOnxRSpn0AZmw5G4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GZBgtFx8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38CDD606A32F
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:18:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38CDD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GZBgtFx8
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-5364d86f7f0so28022571cf.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:18:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621529; cv=none;
        d=google.com; s=arc-20260327;
        b=id6nv+kVAQMNF5bk8jhAahOtR8yTBP3ifSF4/RMMoNypzvzuL7OU9JNfETl9v9Jd9Z
         hwVh+UjEml7DccGU+DQUQeUV27siSSGR3Qq4L2/o4YxtJERxuoCBJiXyVbvw8TAG/OfB
         JLgwDWfHh9PuEsxTx6n0k2qs98B0pNG3AmS/K5ZvgmcWvB6NjSNEy7Ys/HxguxOndNmU
         Mlt2X1i8p1LR8ZMDj5CDxPFeBTHRdlnwz3WqMhqCWeKlNMRJguhf+uHS0jZ/OgUKgMoe
         lQEoeR3ltwW9CeZFzU5dKo2llcg62pIXRAI/uHxMU6hEK0r9uSMR1pIvtrwiv9LjrLsV
         Bw4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=kqAbs1XgQqd4nAmvSFcbgJPkCgvAjXq6UIhU+p1Yf7U=;
        fh=z+vEmF1pP/m9P9+NsfmnLKYfgAaNM3a7sEKOwjPnCEo=;
        b=ZlbjFgvXzeerstQYqusGnNY0UBviRofBkXgQztUWModi+WGh7Ki699CY9doGgneBXK
         PfFVEHmgBEfRDvCMTZ5VIQJ/8JqwD6yWK0iiOI5hIvQz0gPgp87+RXjNSsdRhOkUgbFh
         V93mLp8ut4JMereDcvMprFqRIfnpe1/hw4LVlAKBuAl/pOMVSHYjB3jhekaO35ymyjpY
         WAMDdk487T2i+uih3EJl8dykDQEZ6h0ZchnUU1EQYrp6pQoNUvKQMFxpRG3FZlOTC9N2
         WKQQ/0QxsRraZ1rqcaB4PEUU77W1NzlX1CRDQuvsa7+YfSIfncvCQb+jynjbmXD2ypjA
         fJ/g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621529; x=1798226329; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kqAbs1XgQqd4nAmvSFcbgJPkCgvAjXq6UIhU+p1Yf7U=;
        b=GZBgtFx8CkdyfFXug/LL8vTwri6CMqGhxyMQQWcFfmewH0uwEedj7l2ukpVY0XgyR4
         pf+Z+0+JcNYgwZ53y1/1XDAayjMCzGXbPhQXwin+liVtxSEnwu2LU2s27IgzyuHpdF5P
         OwQrVt7E5SxwNVDTHziQkoe1xvnxDDfAtyoIpxytiLB5tlwsGFO+Xj7KKREbKqo3VBBn
         +DTMpyiRdDJXyVV26hih8czhP5z0GuRdkQBv0TwEACHQmN/qeqRb3g7Pm4EzR3qQ2wC1
         FRl6B4/ZhxD5RwYcvcNKoNF3ZVFqX2WH1k6gjvh8hCt6mb7CPgtKSR7Ho39VlM7GH+AJ
         iOPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621529; x=1798226329;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kqAbs1XgQqd4nAmvSFcbgJPkCgvAjXq6UIhU+p1Yf7U=;
        b=pIU7/KQT+MXUQHfy/xeWmBh20wN+hrFumNba9m+/Iqhop1cq6TWJQK+jdtMyQeVGb1
         2oud/t0XHnR2RLn6fXKvu1SQXTeEDKYU6ggLX25HEcTEdIoDldh0MN2eYx1XHAfJlQzC
         ezNu3QBr8qcLD84eRHvLoC6bXpYFxdPcwCaol58l/GWNoJdrSHEzE2Q8bz9lLAb0ornj
         UIqLzsB2TEKXsVZT8UVKyGPhVexfScHpK+xO33Xh8TBUJ3EWOjwFHNricGRoaf0jL5JR
         l/3mYV0waMKioTff8XCSHXbx4jnLxpi2IQT2USYfAzEx9N4M+eI4ZxeCID0xstUBMdiG
         UaTw==
X-Forwarded-Encrypted: i=1; AL+hErGIDZfOGpR+owKmnfl/E/BPL08RjquNegtBDM4hcU7+FgftTl5hLN8qOyyYwfHsF4Wza3YMw6Dq1Kw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpUXaywNKj2UwNMb1F5LGfN7l3GRxB+3Z8C7ttvqFeLwUmlH3P
	n4DRL+W2F7ce4rdR2IN9/6zS+b2YDNHRcbCZxjNBiGj5AQjM0hwWuITYA7RR8afpV7SFix6aW3Z
	hOyD+1fa7DFeSCqLzMiweylVcTKD8ngRUELUhaUb2
X-Gm-Gg: AZFdTZe1jwt89TTr49DzkKvZqJfvNadW+i1dN1s+I6DI0vsHQNYSfM3y8ZUsSnBPQa+
	erowswZ0le8VUVwhHEI8olPQizLM3yqRH52knniDQnW7NrwIhMjU8YNXK3XCd+qCvB+6pX7bOdi
	SLSn3Se1Esq4NOyLWbJLBvIdElS4mNAgtABg7ljvDYyMhly/gIeONm3r4sTbFXbPklyMnrmjrje
	K4AaPGXIIyEvvhTvo3cNgTSLvikkY6jBx6eCoNoho9mdul20yTr9Z8bSx/Mdf66DViM96TaWJvn
	br7zk74uKmvxX1PxpZQ77xGN9N1K0bJsyKgOfwbWmWo/I31tDNQyW1LEv4l2ACVwHgMvPDmeqyY
	gjcdOG3Qqw8Y0M1QlkLQxwurfS99VZTifaKeh8cxLlG3QK5S7POIUDT6033l+1hFVengVHIi6SN
	+vKYLFonVRU+Y=
X-Received: by 2002:a05:622a:34f:b0:55f:4ae0:e06d with SMTP id
 d75a77b69052e-56050a51608mr104998221cf.53.1797621528408; Fri, 18 Dec 2026
 11:18:48 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:47 -0800
In-Reply-To: <20261218-vkms-all-config-v8-39-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-39-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:47 -0800
X-Gm-Features: Aa3M54oZWyxpDeyb4Q61oRxSR7ZVHB2wUEDVVoECuS3wtJWHzAAtUhf6kYA_0s4
Message-ID: <CAC0gqY41SBrzUXRsecdK90skeL2tj6ZnJ4XfEjHasF+tAmY0QQ@mail.gmail.com>
Subject: Re: [PATCH v8 39/42] drm/vkms: Allow to hot-add connectors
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

On Fri, Dec 18, 2026 at 19:28:28 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	scoped_guard(mutex, &connector->base.dev->mode_config.mutex)
> +		ret = drm_connector_dynamic_register(&connector->base);

There are several locking and lifecycle issues here:

1. Holding `mode_config.mutex` around `drm_connector_dynamic_register()`
   creates a 3-lock cycle with `connector->mutex` and sysfs/kernfs:
   `vkms_connector_hot_add()` takes `mode_config.mutex -> connector->mutex
   -> sysfs`, `drm_connector_unregister()` takes `connector->mutex ->
   kernfs_drain`, and DRM sysfs `modes_show()`/`status_store()` take
   `kernfs -> mode_config.mutex`. Since `drm_connector_dynamic_init()` does
   not expose the connector in `connector_list` or the mode-object IDR until
   `drm_connector_dynamic_register()`, dropping the `mode_config.mutex`
   guard around registration is safe and avoids the cycle.
2. `vkms_output_init()` holds `config->lock` while calling
   `vkms_connector_hot_add()`, which takes `mode_config.mutex`. That
   inverts the `mode_config.mutex -> config->lock` order taken in
   `detect()`, `get_modes()`, and `vkms_connector_hot_remove()`. Snapshot
   or collect dynamic connectors under `config->lock`, release it, and then
   call `vkms_connector_hot_add()`.
3. `vkms_connector_hot_remove()` does not call
   `drm_kms_helper_hotplug_event(dev)`. When a compositor holds an active
   atomic state referencing the connector, `drm_connector_put()` will not
   drop the refcount to 0, so `drm_connector_cleanup()` never emits a
   hotplug uevent and userspace never tears down the dead connector
   (compare `drm_dp_delayed_destroy_work()`). Also worth calling
   `drm_kms_helper_hotplug_event()` after `vkms_connector_hot_add()` so
   DRM clients like fbdev get notified.
4. `vkms_connector_dynamic_destroy()` frees `vkms_connector` without
   clearing `vkms_connector->cfg->connector = NULL`. Toggling device
   `enabled` 1 -> 0 -> 1 leaves a stale `cfg->connector` pointer (which
   becomes a UAF in patch 41's `vkms_connector_update_path_properties()`).
5. Per patch 38, please drop `vkms_connector_hot_attach_encoder()` and
   `vkms_connector_hot_detach_encoder()` (note also that the hunk in
   `vkms_configfs.c` here calls `hot_detach_encoder()` while holding
   `config->lock`, breaking bisection until patch 40).

Nit: lines 147-153 of `vkms_connector.c` in this diff accidentally
re-indent the `drm_connector_attach_colorspace_property()` error block.

Thanks,
Mark
