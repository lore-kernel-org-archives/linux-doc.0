Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621385;
	b=kvmE38hNGvc5tZD7sr7LrcYllkgS5jtkhIxCb5u8wSO+m2bH5M9dwfAI6s+09PoQLTQs
	 BikalHFyOQ5k/wiuIJbXEUBwuuTzE0+GHsj/QDGwBPJiHNY/lM+3nqCH6zsIWGyXBFVcP
	 x57AxMNdFrMnRvsbmPLcl8P1VIcht2TsTV2hw+J0yhJ0LgNQoicZZhcrJzreOyZ6V7Eb6
	 NnFbgHkcm5GUkkgd3udXQyD2qeqqNIVqg1dKJseuwy3BiVijFevo7YXmnTHuoLw+7eFjb
	 IKhcM8u6yjTo1AtqfHoLfbveYDTzNxb/QK8sldMb+alXa3Qep9tIxshtfo7MrJHS+aQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1gsASkdQs6AD7Jpa2mmscL3lXXRTMY6P66KaBEX7424=;
	b=WPCwX4HAyqJVkCnC8unjCaH6JVViqFzmKMVU50CUexhn8/9wL2NIjvmhESHoh4Hfxc+Z
	 sCjsY68z9KAtuGzM1oVZxvzOmlc+gdAnURjo0eY22hHOtK3RM4GUn/XAqzlRtYKBfYMW8
	 5cNSHXtIPF7E7+DGEG7AeY08DxpMB+dh1+53gP5rmCEgZmest+fE0wAVVjt3Qf3eOVAh5
	 WdBDQnckS3ByFPp9HGN0fbiWlT+R9LeqR1COYkuFr8tyAHBx5vUStI7kNghlQhisaWRc7
	 7u2WUh8d1rJQm+uHj/kY5NgBqvQrYe03TLYlynsF5dR/v/eIa6iznz4O+L3ehyooPVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KK1lbsh6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43EAD606A680
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43EAD606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KK1lbsh6
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55eba406428so25706721cf.0
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:16:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621384; cv=none;
        d=google.com; s=arc-20260327;
        b=LF1cwvRx4ZcaIh2misyaPdIueE/DXB8XA1HVWCIe2+Evx0ZcY+HViAKKLPeCoY6AF2
         gVNjJ5rSTrnT1gVdi2dWmhkJegNSFMQO1y2YxZ/4kRorgW7yA+8JgSv1setBs+zD27QJ
         aQxb1I6Xli8Adc2/GcHGzvp87d8gZL+mZQipfdTsInNO3neoC0Vge37RFJTtM9SqzOU2
         4vR5Cpl/C5pNHhkp9m9MRrn8qAbCal4gYWF3hTSunGNxXHSHJ4gpmmddWMLbDjZYMp4L
         u/GJwaqS5gIK76ns7yVZMWtFAz99Yaeg6eRhaIHh2iiiUXia/lmLNgmq1Edn2JFos9HA
         uGHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=1gsASkdQs6AD7Jpa2mmscL3lXXRTMY6P66KaBEX7424=;
        fh=dXdFxvrsuiLhy7DBO0wEq6/joPtlgaIk/PGwHl6k768=;
        b=qvSTN84xwMvJehUilCIFmNueRq6AvlfqmxcNrLENNXbsoF1JeBHUyvHaQDhJvO4b2k
         ZXXpVQz8BeNnx7GCieT9Ti4H4/eOP2qzYcsFKh0ev+gKjQgpNYbmcPJTVVAR0l+V69Bq
         ihYkWPGCndHBM5KgkrndM2UvzlRancvuNBJ9ZLCIwWLondyfxnMNLP5yaa4wvv/ftFad
         R5K0zu9GPCQaRNqfR+DVIMnO7WLdkN2cA9RmNJ4cAIGXe51u/r7jbQE+vZUJx+QrWimC
         RiQWI9exBXfvFbjWjxqPitVjOZoI7d0s7J6S4AJH+kcJpodJzUJPhCI9dernQPaoxbFJ
         7raA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621384; x=1798226184; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1gsASkdQs6AD7Jpa2mmscL3lXXRTMY6P66KaBEX7424=;
        b=KK1lbsh6ntzwJU8gd71H5kkavqBhpPkhDxYPH+7LDbzoK++jPsNkKIQ3brdj8RXTMG
         UgVrUcGfuyElcxKsIUhjuL3pwL8VBmBnq9hqQg9uzyGk+2gBYZs4TqSHmaY2/of9sjUL
         XBv9fGmAcoT99hUjAFpt7TVNjBZ9aJL43Ft9SlpcxWVtKt9B/xSTTc4KVpDBjzLslKi3
         1TB6kS8TyWXBGBlEwtiU+A324BHMA6jIX9d0GlKN3Ll2IT29A378dIq5kngu9hBJ4qjt
         gyvlPAHleA48yikZmJ8aL8BTRF8S0yE/8Qg+Snuf0yaskHUPhbcs6hzWvs8hYKEdL7nO
         s7Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621384; x=1798226184;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1gsASkdQs6AD7Jpa2mmscL3lXXRTMY6P66KaBEX7424=;
        b=XbIrEAABkstFHO739ZPj2ilW0ssO0joFw8lMi8x2h3fJreG9+uLGMa/5Ts1iPWJRkb
         Y+WwCHfBgNKVC6mAnhN66+U23ZPGH23W1D9PlC+F/1v2SUwRHnJTq5S/CgA3ahlZGoKk
         d1FpmTsSfpDyEFF16AExcf4z/VRFMTVkx4DRRbd5mJSkU5XHNU8YrxB7oBR85lxDZleb
         iDpN72EDSqW18Qpds4+9SE3P/QyQt2gxzHrZXM/CSWIqNqc0yR+n1j3D2SB4VEGXrL11
         2RdDMOzzy2nh0VSPy53lkXNjwNI0ZuK8IB93Lh5kNVwXu0Y5mdB1feeD05bsQCR9Kvku
         rLNg==
X-Forwarded-Encrypted: i=1; AL+hErFf9cahaXM9w5iUMi7TdSLZLEEjM53itkTtwsTL2cgk5jd5s5NaeEkDffRKO82Sgref9DSDXmQPsG0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1LbmkPyYeJwIN6jFQY0pbx/PHrViIh74wVyKaAKADuxhT3WJn
	jhttSPjaVwt3hAK/BcKHsOvR7LDKNt02905Be9KWcoyxSELj/mzoU9rURzTJ+5QNrS62SIKS2MI
	aOjclhy6ih1/Y1x5T4sc79eM8nc9un58H4YNQeH4+
X-Gm-Gg: AZFdTZenHSemjOZzwA4V5CnlhziGJ7kDENw5bUJopaVmFuWWCNnQKu5GW3tDXJKAmHz
	hawO/HYvYM0tkyRfAp56+9USta/vsqdlCWGOUbREPaxAVJUa4Fl2zYnEoGlfAFIPSE5CfQAmmbl
	aGdxHSGTodurUmtv2FOLVRF7x+SRwHKN+1p+4E+bsQX4spdjYd1cxtX4Z92qiBhTdjP5oBNbz5s
	k8OY9JZ0ChOAasLbT/Jab3xQhJLd/wsREqJqdcYH51h7BB0QCT/K5WycHlqm32P7/ewuq7ikngz
	+SPv5BWDt2tkCL4VndBFP7Ohs+ju9s46T1njB3sgmrY+/df+GmPl88A8whWaThbPDq8GcXB5cp1
	ynzQiT2IU6crShJhjAw/RF56c/dYKAI7jRNPqXsz9nxISYXtmGYH9ToSYOndriJ1p3ZqrlLt7/8
	3CLd+sOPTYQQ==
X-Received: by 2002:a05:622b:287:10b0:55d:2d38:b08 with SMTP id
 d75a77b69052e-56050aba0e4mr81639701cf.29.1797621383481; Fri, 18 Dec 2026
 11:16:23 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:23 -0800
In-Reply-To: <20261218-vkms-all-config-v8-12-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-12-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:16:23 -0800
X-Gm-Features: Aa3M54p-kjk-chmryVYA79NGc9pJdwginbQ9AW9cYwYF6BApiQEud1BrbZjbdVY
Message-ID: <CAC0gqY6ptKahXtLr3E=-+qSWXBxUSfcUnjPWviDR1J2ZRL_JyQ@mail.gmail.com>
Subject: Re: [PATCH v8 12/42] drm/vkms: Reference-count vkms_config and vkms_config_connector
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

On Fri, Dec 18, 2026 at 19:28:01 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> Fixes: e822da2d6a205b79429509e111415a0a04864c05 ("drm/vkms: Add dev_lock to protect creation/deletion of vkms devices")

As in patch 02, please drop this intra-series Fixes tag placed after
Signed-off-by.

> +	/* refcnt starts at 1: this reference is owned by config->connectors */
> +	kref_init(&connector_cfg->refcnt);
>
> +	vkms_config_get(config);
>  	list_add_tail_rcu(&connector_cfg->link, &config->connectors);

This vkms_config_get(config) contradicts the commit message ("A connector
does not take a reference on its configuration at creation time... would
create a cycle"). Because config->connectors owns each connector and each
connector pins config, vkms_config_release() never runs, leaking every
vkms_config and all of its objects (including the default device and every
ConfigFS device).

In addition, vkms_config_destroy_connector() takes a second
vkms_config_get(connector_cfg->config), while
vkms_config_connector_release() only drops one reference. Simply removing
the get here would then underflow config->refcnt when
vkms_config_release() runs with connectors still attached, so
vkms_config_connector_release() would need to put config only when
`connector_cfg->unlinked` is true.

> +	vkms_device->config = no_free_ptr(cfg);
> +	scoped_guard(mutex, &config->lock)
> +		config->dev = vkms_device;

If anything after this point in __vkms_create() jumps to `out_devres`,
no_free_ptr(cfg) already disarmed the __free guard, so that device
reference on config leaks.

Two smaller things:
- `if (!connector_cfg->unlinked)` in vkms_config_connector_release() uses
  `list_del_init()` on an RCU list instead of `list_del_rcu()`.
- `DEFINE_FREE(...);` has a trailing semicolon that fails checkpatch.

Note that switching to the snapshot-at-enable model from the cover letter
removes the need for vkms_config and vkms_config_connector refcounting
altogether.

Thanks,
Mark
