Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621438;
	b=4O4RiUrbqYJxMMFnNvm5JSciN9hnnFyhnc384VJ95yv9Y1AWI5L73UKnpvS90Ld0tFSM
	 q90F6XoF2PX8m6j6vn9K4XUk0xaJ8Rmzcr/PGZwFhcv8OuChSloSXvtIDlSEJFoGcuPIJ
	 uSY4eyQxQ1ZOstYEJ4ofztOOrAQSrnKl4kyK6C8tn9Ss1VZRn/WJ/5yXshkFmv6ku0Uo9
	 riFHOq3I/7178lo3hiH6TJqvVoVyfGDTnbdSgtitvMWA/sa3vltxQzxJQfDZalTnt9iQI
	 ea+vrEcC6VDXvFtczAV1y/DYzS0FlsS99v/cnty9nfyG14k/C2iMhidDJpUc24TdMJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zUJpIyjuI3Kz5LN4BzZrfxYixdqVz61+SjRNPD3FAl4=;
	b=lF4FqLecv7gUXYN7ejVogsAAT0VzruiSrcqPOIymaMSLWkYPtDQB9VkI+Id+3UrgYwVO
	 mEwQbbZT0S/aRfp/x/qr89smN819UYnkMQ4MfO2rRTikzmmGscsTrR41H87KIJXiapwql
	 86ka+V0xbNFLtpGxQJGDioMUwd3MC+EIYcZZFOUsheiJbXi1mAVH8p6/ZWVRQdX7retOU
	 y7GJ8sEDPMLxrqv8k9U9pwRJFYHye2cBHRTYDpvhuZcPcSzvQg04ME7L+6/xyDJSTGsNg
	 vG6bXXQXgPXeRbzY9bsFNpB75fdA/ZLqyUHc01WFts+dAQDOCwby3fr2SR3xPPgyrDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="ZD8QYM/J";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C17F2606A338
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C17F2606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZD8QYM/J
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55ade1de0b4so21178171cf.3
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:17:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621437; cv=none;
        d=google.com; s=arc-20260327;
        b=MsiBxzgA4WcXA4Cgre0jzW+ntwuc0C1IvgKTd7UfV7pmbenMmqZugm/0BVGrg8ujpb
         QQf0pvtzZzVVVntMET+HWL5tJnEVEyXf9D2jdVfgx1L5MglR8ELxh0KhwmypU+4lo7f0
         O5x1H7Q8FICSkf+CQvEoLKylwkGYp4ctwAYMOR8IjvGBIydXKVlP5LsoBmBAhTIzqR0G
         1wjxM7lsoExPPkFA7+EAcuuMCaMImLFewZU6n8Cxqo5mEDINQgexUDCc2SUug3iQ5McB
         BEH4VuP+Gua0ohl2LN3dznWfbz1aFzBM0hkfxbsohRtanGS2vDCrDkyNn55vykzSXqWt
         8jqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=zUJpIyjuI3Kz5LN4BzZrfxYixdqVz61+SjRNPD3FAl4=;
        fh=K/7ilKmexIivJyt1BZ8EYQnI/b7dRdzKssRJ3+Qp/F0=;
        b=iDrnXlcjBpxQlp8jVw+Xd0ANZa6JvTEIOLivwly4MPNEKUj+XKKG5X1pwt/Ye/WTld
         wsUqKDrZI1F6F//sNydHep7u0ZM43qJkIlvJvpueXcMn7FKKYxJkZsVY8/iRdAicbDZm
         cXHdWRZ715HVR2X/BqYr6W+yDQYDfiomx56fzxhtiDZpSBOC7lH/mInLiuUrGIJkw56n
         ALL9MkLN8fzx4F4jko8/UgHefLlnk89yXDdeMR7qoAATvuZqlO6ev337vi7FqO/yDh36
         MGwzbmE9af40rO377hyAOSJFZkJgTROtYad2jpj5eSmXXWlJs8QVMqWWMtCYRoNtsMNf
         JSfQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621437; x=1798226237; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zUJpIyjuI3Kz5LN4BzZrfxYixdqVz61+SjRNPD3FAl4=;
        b=ZD8QYM/J29Ea/Gn+WmAYMa7yTYGy3n26EAbhK6Ed+/kp2qiYliAOlV/k6e51HaCx5w
         KeQ4e4mp7ZxfuPqQaDr0uze62xYynIfK3EmfMVzaZfLVW6NmB7vURgFykmruzelHShwv
         St6uoBh8B3EldRHAxuN0fxHJhsmjyQgYKKt3m9WGzEaNW6qEwxZ5jH8knNpJI5vtJ7j3
         6lxMWtdIynMZmH+79gOGl4QFAGO/XgkfdXO/NHgtLfVVyBcKmaA8tEA6cdDtYqTf+ctg
         nrPiAJLJIRQfHqfOOCgWYY+5tbhAPnITl91TOquPzNkjEvrkL6wnRoULWhJboGbt0tCo
         NBtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621437; x=1798226237;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zUJpIyjuI3Kz5LN4BzZrfxYixdqVz61+SjRNPD3FAl4=;
        b=HbZCC2BjRFeuVz+mG5VurspyjjMM2DyUDCGsk+9bWXNTmy+oMTDKO7ZvEQROr75hes
         QgUnK6TMPLvpFsfTzlH8DAbFf5xEPP0lGLlMTcS3GQHLtvubhuVPrnl4SSTIRVtO3+kw
         z6a/Io2EJZkC56n3X+AANdCMrxAbEZTuIj2oXL86yRC30tBL6E+pcdtYzONuP5shtrOl
         hjgm8N0zHVpfFMyIgD6oOBKlZyP70jvmvQAmpVcx6Bn/04cT3uqN5CKWNQM7kAuOkIDK
         KzJOG915nW8+INeDUQEQ6O57iVk7+pZ9CPh5ez6o21ZUDxxymLWY+VhMw7Lc2JIWIPAe
         7/cA==
X-Forwarded-Encrypted: i=1; AL+hErEtUanerWgWxrLr95nUrcgF+bMp0h+tuY88Y2O9Bojj95Io6Gxa0Xv3pcu/ors6NybT5QFUzeMiQRY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/2kn9sC6EwR172kR3ZX04UashbK6Xwx7WyWZgPmqEmZA1Idep
	iQDaVTW1ZwKfP1+wJRx95a31r1RI0p4iYw6gJrMr+CpxMDv4ZsDKFgwxF7TzaBWvcFY2bkM5kjU
	nL1CTYFFO3C9EWV2PwQDXKLpG3lLKuSUev8wIjfzC
X-Gm-Gg: AZFdTZch+0qgAl7kdfCNBfaaBmbdEQg7wWXfmUbPE4LUPeOedXamt45h5S1F8c0OLxn
	RSiADnroEAJ3m2q2OmKEI/1G1VR5QRVcedytnjoVBhKrEgr0gt/Oabm65J9tSpL/MNJj1nxxv7C
	k2gjlUGaT8wzyUg51T1cTlSS9pKnYme2uUM9Kg5VF3p1ly1hFcL+Wo838gcuSUX+SQnVPMFJTp8
	ZwFzrq0AOS97jy/XHj/HRuyefY9hRbJ7z0t0vGZidxpwo77loRgTgGRSrmkJFhrye9iOq+sgAT1
	/uvCvji2UFvILV0OmYDsI/7hXH3I5lOzChdavrkHiRaECLC4WQdiQuTg1PnNFeds4JXCosMzE+S
	1JNaINBmxBgYv98bwLBFO/roIoSqI3VunyfB7AKE//7NtOeYHk+q/7MxUtnD34hZW9XA2x6tJMP
	aWu2GKVZqSNg==
X-Received: by 2002:a05:622a:1b8e:b0:55d:2e93:ffad with SMTP id
 d75a77b69052e-5605d04e3b4mr55650651cf.37.1797621435882; Fri, 18 Dec 2026
 11:17:15 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:17:15 -0800
In-Reply-To: <20261218-vkms-all-config-v8-22-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-22-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:17:15 -0800
X-Gm-Features: Aa3M54rq4YIS5OYk0Xz1bjl4Ycm-z-XTnTuvlUBL3zY-GHqsKw_M42I43oeL3wo
Message-ID: <CAC0gqY4GTqS9oAJ+Ti_Zi3JqaDJPMMtyQX3Pv4=8Evb_U9j6NQ@mail.gmail.com>
Subject: Re: [PATCH v8 22/42] drm/vkms: Introduce configfs for plane color range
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

On Fri, Dec 18, 2026 at 19:28:11 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	Default color range presented to userspace. Value is a
> +	decimal number with exactly one bit set: 1 -
> +	DRM_COLOR_YCBCR_LIMITED_RANGE, 2 -
> +	DRM_COLOR_YCBCR_FULL_RANGE.

Two doc notes here:
- `configfs-vkms` says `default_color_range` is a decimal number, whereas
  the store calls `kstrtouint(page, 0, &val)` (accepting 0x hex/octal),
  and it does not mention the cross-attribute requirement that
  `supported_color_encodings` and `supported_color_ranges` must both be
  set or both be zero.
- `vkms.rst` repeats the "same values as those exposed by the COLOR_RANGE
  property" wording (property uses enum values 0/1, ConfigFS uses bitmasks
  0x1/0x2), and has a typo `supported_color_encoding` (missing `s`).

> +	return sprintf(page, "%lu\n", BIT(default_color_range));
> ...
> +	val = ffs(val) + DRM_COLOR_YCBCR_LIMITED_RANGE - 1;

`ffs(val) - 1` is already the bit index (`__ffs(val)`), so adding
`DRM_COLOR_YCBCR_LIMITED_RANGE` only works because it equals 0. Using
`__ffs(val)` and `%u` here would also stay consistent with patch 20.

Thanks,
Mark
