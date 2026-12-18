Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621507;
	b=lirhVdYqFxVBn4HS9mcggLbfWnVdaGsdujg/KhLZ4FKmWwyxZqfk+rtAh1gNLTJm32jQ
	 2ZyjGzD2KingM3/0m3JDLhiz2GoucaWOOnAmXH4wsZO5r1t4ivcPh4cnN//qM8G9H64V1
	 X3KVM4kNxE3qVlc/D0k/iLIyfpIw+zmwEV8xsnfKpumwsyaCIExYLhhpKzYCZQfJ16y1Z
	 fh4bS7VLirH9o6n1ufMVjuNrdtWzQMCXbBgLvh86XijBcB74axUJYMBINBuZ0rg6rxjio
	 YmDkGh3pEBOxRIDyHKjugrDv1ITOMYU900iVYZGGFWyu9ixzLQPKBbuA9WhIWYuJopQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=nR8UEsMfdYoFwtx+ZbCcFnFK3YPp036dNl3FaQ7gm/g=;
	b=13JVsmQ4l9flpN9lnvqftjtRhO6jEmxJzXC0sHCMCWlsjJ70b3RF8IqxvGgwvtrrULtB
	 IcYync1qQCxSR1iVYCBWP4WyQNzjMhVT3F3vERxm3TMX2saqWEQHx8DZM+IvMc+wBJqzZ
	 Em95sIKIPo2c8OeP9NLdCURjP2TsEx5VS2VAMKFxCH4SiCXlRqSdZvSs1dWjsY0H4wef9
	 9NAwQ/P3i/WSjVfBXIjN4rWJLDSugSGTB4wOt3aDPfEtQmFKPyqlS+iPyOWKrxTnHpKX2
	 CpI5vUJn50+gp6x9zSi0oGryubzhm/f4p4sGhBRHFMc/SeN33Fofpo1KRht8uAQg6mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dmQ10YOU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44F2A606A332
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44F2A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dmQ10YOU
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5601f4d41eeso11867191cf.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:18:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621506; cv=none;
        d=google.com; s=arc-20260327;
        b=XyUdrptqvnxSy7l+oVkk7BXJ6gNIWO8LxHsVSJPumZXZDxVNsVB7bC8EKpUFu/QCsU
         c6uGkASreJ5mrcVYalJdVXwKYKPbuO4HE1kzVXfbYmKfn/I5jf/wwDVqVl4NCduOGe9s
         H7cFm3v/o0X5+K0wL96sJioddGrG5/mS2BPgBujuADxKnpeqhe+F0vrbF8gf+SX5QCuT
         4quzSBudH+Sf86Jt4iy1NIBHBuHCxg5632nPzrcyadIvg49rcmfcZAIOWJ9MvkZGnXcq
         nAWh751yKfYIDz034UuoVC5eAHWavtFW6EMEcgyezwc5oj9Tm6W8ql9Nrzjl137nOkx8
         kUog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=nR8UEsMfdYoFwtx+ZbCcFnFK3YPp036dNl3FaQ7gm/g=;
        fh=QUIutDcgT9iNWDZ4ktroKc4MhO5yldm4bZT8vWeiR/4=;
        b=cnEszroLSqEmVP3OUp0F7ZnTk/dMfW1cmPamP3+XIQlj/ZtSzLbN+I+WuNsQOnXPB4
         GrVnt4E3aZmPZHsp+70JsbD8lwJgbJOqbxpP5H2dibgavM3XV/SB7nz4xfCULlo2PlHE
         0sV/fv2faNltnqUQzm/FY9+qHkS5r61+6Qqe5Jjg83HOAFKZ5/KI51j5LsdMImr5d03Y
         AFNfaT+OfVbeyhIbEo04ykvPtpdI/5Su+9REcR80qw2oNs5g4s7nwZww8/U5d1ezJCAJ
         M4ezr2yHu59zLuhxlAqrWOHGwqfDKvic2iJIJivLZDLtTGaR/Z8ws2+4jacrJJ9ADDbW
         YNrg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621506; x=1798226306; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nR8UEsMfdYoFwtx+ZbCcFnFK3YPp036dNl3FaQ7gm/g=;
        b=dmQ10YOUiTRemdVE6sCaQuzf+bEXnVXRETpzX8mk5OlY/h+EMZP7cf5tji7RbQtZvj
         PxkAjgjYFWuuI6l8FNcQf0/WRVzYn6p3n3R/5WGoedVOA3eZm/MMXInRK6Rb1rVbliK7
         QnBWeZaFp8K4AK41dVgrgNhl0M8v7lh8JcB+m9aqrzVWqRGSPOFzPRGEvTvoB5zAGmA/
         vLUD6R+fYaLEmhIa7NZT2NvoHsdWjB+8FoixBd56UFPzXJ7uLoQV+CZa4ge6DXEvZCmq
         PrXzhnUaHFOyqZxdCtMYVE0HpQNbR8UXDpLlV5J/+StsNBS0RjGpzGeUD1VUlw3yHv+k
         TDfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621506; x=1798226306;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nR8UEsMfdYoFwtx+ZbCcFnFK3YPp036dNl3FaQ7gm/g=;
        b=iS/DyrJuZPQ2ueZQ6I+oNje/KL9YN6mIUkq1A1HawkJS56sQ+1CJtVh2P27AMMWCvq
         Yin3w2IyOgj03z9pEITnjEC4vY0ajqVopjP3zDKwOUbFcB+yy7JZz9Gkob7/5lQ1FhxM
         UDNq287d3Ch5147MPffEs6ArjAfVEREzfaBdyWLpNAfNbhRjOp5Bf6dUtJ9MZr3bAHWj
         U4OfDcifvck4qyCu0KGEUuAnoLKnXKr1+cQFBafCVldt2Ff8pZfy6CiX0hF4tdca2fVY
         7dzo2hB47TQvKFPCtcAlV4FdTbZ0pS3Q5ySQu0JBkm95C343YzXsjCeYhzenfPMMuDCP
         Z0Ew==
X-Forwarded-Encrypted: i=1; AL+hErHhBzvYn7b5itWXpXL2YCSvrWjvp/u4OM7vvFZZJuQ/KRcpkySr5OQdAtprSJgDXyhl7rsOvZOWnT4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFL3Ml/ibeoqR8ENWNdb99UxR0xRJs2kZbW5cDNld+/fL3GfSw4
	gwTMa1+1+u04PNdVnnPAC9nL6P1JvKhoAsvJh5fIWagwoh93pJLna0qyJRqKgHIH1Aa1t8seV41
	0R8cWWA3Cs9Amt7SLXLvgXZ4rB2GjhXtmKQUo3Tne
X-Gm-Gg: AZFdTZcZg1+bdHYY2ioM3/WV2hKFn7a8GDqDDPWD8YBOUFMLedLbPX3FpOKYAbfi8j1
	Xt5zRN6mD+gm7HIyRciIXuH/j2G9DHOCnrSPQKyR+rZsddOd5x5rA//0YPOo+hmtIFPEBqwbY9s
	hzLkURH5GoJd2pSpMecRQA71OHNT4Z7UU6AUwoKLSJnCtGsXPgWQuZIK0NYAThiIeblnBDTQkpp
	l3Nvbf8/vckLsb8SBlCRUbcY9VqT77j4eZmSRmFa9BuSgDhrkTyz5ZA0v4ZO9lvcPaB6M96T86Z
	h92yHLWXzcaya7Jv3BqcASZAZVz2vpf31nSfHkkX9fMCTXRtPdjSW210TQk9njw8nBUEfD1NLLf
	xZGpJO5iKJz7U6YtrJnvw9tQZyF6lM6jbHy1P8DNvsTAV4om0jBKdJIY9eg6iSlJDDyt6IsY6Db
	eT+Gm07gZHFao=
X-Received: by 2002:a05:622a:1c15:b0:55e:b0c7:532 with SMTP id
 d75a77b69052e-560669b9626mr16914111cf.22.1797621505611; Fri, 18 Dec 2026
 11:18:25 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:25 -0800
In-Reply-To: <20261218-vkms-all-config-v8-33-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-33-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:25 -0800
X-Gm-Features: Aa3M54qFBfqBB07uLkBIoT9N4KkYYBp2P6oylpmPsQtH392QJX_OtoGFuS_lozw
Message-ID: <CAC0gqY7O1QkJv2gzp331O1SA7Jtyk9V8ZHvX8YRfCqRfU51uVQ@mail.gmail.com>
Subject: Re: [PATCH v8 33/42] drm/vkms: Introduce config for connector
 supported colorspace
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

On Fri, Dec 18, 2026 at 19:28:22 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	vkms_device->hdmi_colorspace_property = vkms_create_colorspace_property(&vkms_device->drm,
> +						DRM_MODE_HDMI_COLORSPACES);
> +	vkms_device->dp_colorspace_property = vkms_create_colorspace_property(&vkms_device->drm,
> +					      DRM_MODE_DP_COLORSPACES);

These two properties are created in `__vkms_create()` after
`vkms_modeset_init()` has already run. Inside `vkms_modeset_init()` ->
`vkms_output_init()` -> `vkms_connector_init()`, any HDMI-A, HDMI-B, DP,
or eDP connector reads `vkmsdev->hdmi_colorspace_property` or
`vkmsdev->dp_colorspace_property` (both still NULL) and passes it to
drm_connector_attach_colorspace_property() -> drm_object_attach_property(),
which dereferences `property->dev` and oopses immediately.

KUnit only misses this because the default device uses
DRM_MODE_CONNECTOR_VIRTUAL (`supported_colorspaces == 0`). Android
Cuttlefish configures eDP/DP/HDMI-A connectors, so it hits this on every
device enable. Creating both properties inside `vkms_modeset_init()` right
after `drmm_mode_config_init()` and before `vkms_output_init()` fixes it.

One smaller design note: vkms_config_connector_set_supported_colorspaces()
and valid_connector_colorspaces() allow subset bitmasks via the C API, but
vkms_connector_init() only checks `!= 0` and always attaches the full shared
HDMI or DP property. Either drop the writable C setter if subsets aren't
needed, or create per-subset properties when requested.

Thanks,
Mark
