Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621516;
	b=gUXC8RZthj/KexTq2KDJGEH2FadLlFiWoW6cG3X6fety9JXY54/ul/v7eRjvNHOUJBiX
	 rjms1UDduDqr8r4XV7xUrq84gmmPSsM9aBQwWUPbWhQizyMVEy3E9SJWLw/X6Lyd83bz1
	 +tM32qcr930M4gDHY8kuFH/yRhyYI8poUdBSKdg0nIn75pdd96Wt686V0N+Sf/K24g6ZV
	 5HQ31DGH89HQ3oPGKzELvueMSt8pXaxmMfIY73tk//nnpm63y3kksiafYaIrdHcpIpE7u
	 K9Xq6jnBgFHARqsx0MQpoGUiIDpg+Q1klB/LjRLq2hpT8EMpQMpWtF3tEpcGd42vCGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=nvLZVy4BE8Oqqb1jMp77cOeHduPbDSmpu/Gw6OlpXIc=;
	b=qWqpWDHTFSj4FOBLMl6ABfixutkBZxzPLZJk7/hZpt0PjP7fXvwM0TU7nBkvJP+/TwXy
	 /TuzCeaGR44djS1ntpNtKGytqvKPap3XF8QoxVsIbyJisiwiqqjOReiLd1bUM8uu7ay8J
	 YfRaeGKgvQcXpdfRS7n2KP5aF4hB8apqEBn+X9VEhJZ67h52cd6DGUX5B8+UOh4+vKbml
	 8uHSM9EHbzcjG/Na5iqUoHm3AWDmaR3dbVPrttHUvP0mFOIq30ImjzXpnANl/YEAhUSMT
	 bmqeOc9qY11amsgeJTYMTQRpXWJMH18Zv3O4aATHBuWrJO7x2xgGM+g4ub7wf3Bcv1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="KvB/CaRP";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE26606A32F
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EE26606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KvB/CaRP
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5604077255bso25646111cf.0
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:18:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621515; cv=none;
        d=google.com; s=arc-20260327;
        b=pVazmHBktuGMKHW0fAZFMqf9yGg1sPbAHUd3IG8iE7tvvkBKkmcasxQl6E3k4VSPI/
         Wc7Xy8xbKBOb5zvnuEnUxB2JlHHQ/7qtg13hV1Hgk3zIoX0S5T4AIFUzkNP8tixgiktm
         tw7ftxHBQubEq5GQvAzb89Q8l4KlPcSPP6MBlpMjf4ByCpujZBimeMQah3kHJZdWo1Gk
         tCPXiFHWN0ZeDFfBoyYazdnBE1FivDTZXV06wUCRUNJkSKhBPGO7z8pR53jZWFXBnt4+
         A8zm3VlqWzw+A8B1BU04tPGSaoeg3xk2Z8GHwyYriXnqeZGfdu78T7VC/I+EdVEac798
         k4GQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=nvLZVy4BE8Oqqb1jMp77cOeHduPbDSmpu/Gw6OlpXIc=;
        fh=w0x5hUAeY3tZmmITb0KbAlW9cW+TxbT7qEpwYgN5S34=;
        b=IFMuv2aizokRZIVqMIIFt7upHpcqAoz/BLsTkC4fq5FMVE/i81YNrWxM19u7TQlRcl
         cKKA+/dA8LkL4O42p6gCZr3mG3vXemcKByvvJT8sF3uYOuJx0Bc6zd47tbgFkRCcoUXC
         8D1x5K5I/Pvxxbhvc/lNXA3yiPOTEs35KGU0JM6hzKB5eP0Oxuu+YmyXUve4wvHZuULE
         HE8V2w8MYHVhdh1iyxwX1ZXy6k+IVW4SiVf0/apeOlxovX3QZYTTGwWz3ltYZjyaX+XY
         V8Eq5K3wtvKRX0AyaWfzWnYXxsKGxkNMGv4y8DezYISad8MzM/LczT40VHM/n0r+gPfe
         LiZw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621515; x=1798226315; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nvLZVy4BE8Oqqb1jMp77cOeHduPbDSmpu/Gw6OlpXIc=;
        b=KvB/CaRPhsAX/vV2mVhptgeasNjaNh+ip5+/WKM3YcwUr4sE3tSQpcYYHZNdgsRaUr
         X6BiskYqLmGrA8dvR/810B+T7/QDfVDRuu84H4AARPfCSXUKwXmhdMmp/zu55pfzCaPq
         rw7jhelajly7ixN8nniijTx4dLhLpqa6OWab6Ae+l4rfDdH02GpG5oup5xSfmq6HDUsT
         OW1mXb8h0ogD3Go0Xuz+nKeXpT4pEMsMQWzkD6M8H/1omTK06hrb0LoLEKlqVu9jlve5
         +I2JSuGXUdMn/5ML1sqmPdJaQgT9HS9yFo7Tb3uecOskuXTTEcJBMYrnpyOLR+8VshIt
         FDEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621515; x=1798226315;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nvLZVy4BE8Oqqb1jMp77cOeHduPbDSmpu/Gw6OlpXIc=;
        b=YA8sA98p23RwrA/oN0GALPdZSFmfDQHIdB8csLBOFPy9doqCQOwqDPynGSzAi5PCqu
         3cqzipEJYPHe3pgI0WMxQbDLOyHT2YVo/DYKB0IHkIXgI0l6TWgdUVjfaBJ05/pXLvy3
         +6oymVMNjPxSlF8sadM0hdoWtMkZNcy+RReBvGIV9yhRbtAHmONm/SnpeZBz15PZlBmm
         cByr10UnJRuFFynEq1CnKcZg4o6fpkQyqZ9sYUVc7YiMmG7Ij+n+vWA467p5hzYZMQfS
         PVP35MO4y7/K6tYq/Fi8myp5ng3JP4vQc8+c3J7bXqFTM3ds2uTh9eIq8iylByXxVzb2
         Qf4g==
X-Forwarded-Encrypted: i=1; AL+hErHEf3gACWmcpWrL0PPl0I9IpXKiReFsz6WL3/zm1bZYUdkUVjmhL4GzzG2HiXGdSM7wa18JlvAD6dA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7MPRKmJUCFxNiD+8vtlQi8E8CTWcaokatfPpvM2/3kmxhOmrg
	tuYrEuDlLjkFARJa/8dW5lNXrTsY4NWoDrBI3Xr14Azzex/RSEg5jupR0AzOr0zntgnbTUoOrS6
	xMPVlUm2oH/VA9yjStyzD9BDTk1IyiwWfZmZc04q9
X-Gm-Gg: AZFdTZdtjpL3HTYp8SeefY83uQiHTqtX80i8rzuZOvnoACjtdymc0d6loAmUtJPK5Pr
	XvLrUcw/ebrAXTZoTEozzoVa9CeZ0fA5M7ioBPkdUVqh2U9SCYZuq6n7uCLnVn3ZPc6CoZiWxZg
	r0y87x1gJ9BkJUuCXP6XfejYC/dCVBxSN1/SEodeJWkyrWijgiC+4IpbvMTxZFXzXvMsu/cWwJE
	vhCyYnz1SFxPKJrHCI8FHAKFOGCR3sAum3L1pdQvD/LrIsAdDxZRrf8xffvoUdHnMo54IpsLbmv
	osTOhwITbqIC6azBAbHfmJSoKqWDlCbNe69QsHU8eM8rlPRrBkgSSLQIxIUUyh1hlF7+0T7M9de
	2Kipbh+OyBXLvrFtF6RmDtTRKierVNJwnYMdJZ6Xc82wwfu0zDyHdmlLO9vuJiGFuovTrwBdTcv
	ijsT6p6YHnYQ==
X-Received: by 2002:ac8:5dd1:0:b0:560:288f:bacd with SMTP id
 d75a77b69052e-56050b125eamr117821971cf.61.1797621513951; Fri, 18 Dec 2026
 11:18:33 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:32 -0800
In-Reply-To: <20261218-vkms-all-config-v8-35-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-35-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:32 -0800
X-Gm-Features: Aa3M54p1LbgZfx5qT2--85gKgYcz5jhMwYT44pBBSFUvgUqNZBYDyNzHQyphY34
Message-ID: <CAC0gqY6hXx+4LfvH91_ZPQ0SWOGDbFs+p7ctxA=E7jv_PxZMpw@mail.gmail.com>
Subject: Re: [PATCH v8 35/42] drm/vkms: Introduce config for connector EDID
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

On Fri, Dec 18, 2026 at 19:28:24 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	if (connector_cfg->edid)
> +		call_rcu(&rcu_dereference_protected(connector_cfg->edid, true)->rcu, vkms_config_edid_rcu_cb);

A few things to flag here:
1. Queueing `call_rcu(..., vkms_config_edid_rcu_cb)` from ConfigFS
   depends on `rcu_barrier()` in `vkms_exit()`, which is currently skipped
   when `create_default_dev=0` (see patch 03).
2. `if (connector_cfg->edid)` accesses an `__rcu` pointer directly, which
   will trigger a sparse warning; use `rcu_access_pointer()` or assign
   `rcu_dereference_protected()` once before the `if`.
3. `vkms_conn_get_modes()` takes an extra `vkms_config_connector_get(cfg)`/
   `put(cfg)` even though `vkms_connector` already holds a reference for
   its entire lifetime.
4. The commit message still describes the previous raw-RCU design
   ("readers must hold rcu_read_lock() while using the returned pointer"),
   whereas the v8 code pins the blob with a `kref`.

Nit: in `vkms_config_show()`, `(int)edid->edid_len` with `%d` can be `%u`
with `edid->edid_len`. Also, under the snapshot-at-enable model,
`vkms_connector` could just own a `const struct drm_edid *` under
`mode_config.mutex` with no RCU or `kref`.

Thanks,
Mark
