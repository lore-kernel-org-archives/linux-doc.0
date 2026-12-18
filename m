Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621374;
	b=GBmLN7Za5zqLna5QG/C9UZZ2zBgzCmwcAPxAcOiChC3ZUWf3Iof6NkDYxTaJ+huqlEi0
	 Za27rxfrdTkvUIlxzxWnHW7oEksUyXjl6pIHcSkCW/9KRhYtfgFpvG1zIe9CaX72LbbtE
	 TRbLLyxOOEtSfF4Nnkor7jPOZlEzEXPuWAQ6EsnRf2Gqt1mWaf134+vENu3XzbijK4yWF
	 2kql+EmDnsBToEBahtKK9fWOZuCMVRHglrhbCdWEubL+6D3y2gMeYspPrWROUEmiLcl2j
	 J1yQ8kJLbFiJHc3OI3k1hVz/Uf0Q5kfERO8Ia2PsB3m07LocpDxsuPFBx30tq1y4FzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/hIDvTjfS2a9bnj3wStb1Y/qFDU/R/K28EG3UvDnPVs=;
	b=ktqEAliQN37aZzUHgG9neHIuSrw3lHqFdKEvzRy7/JAYDdMRa/Psra67VJW9reSD9sy/
	 cfZ4AmlhVrWxFACHQmb08yw+nSVQlWHbA+ipbwuXceB/DNGaW/oDcqn6gATvqn3r8+dcu
	 SEtVNVUXk9je16oqEWV+JKT7yekV4Gz+MVXpPlWnfN2+qvqgop3EGnolJwTRJD2aeD6xA
	 oZqP4wfSsl7tNHbDcIgvzJ+lXTN+ulQdKxsY0Jlv3bMi7XIyWNMfPfKElg/a4iCodhUvl
	 p1yn8orJweQPx/jTuFCDYAgi+O4zzRK5EX2eXfWvOdWIo7paYzshrgncXZoq7TIprKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IRqj8OuX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E6DD606A33D
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:16:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E6DD606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IRqj8OuX
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94de109e147so125861985a.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:16:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621373; cv=none;
        d=google.com; s=arc-20260327;
        b=GMZkC0yCl4iVZOaCCsWmaD/xwACri5Z+f8JLmvipyv42iLLTY0t32IWMJN1dGvxGR6
         LcO89IbqB1y+Azbv6zZzVxmiWJCHmdbHqFj5jUkbZJAr+QeKFXaaKlYWWWxohMAsEJPi
         JdaXme5ekiljorVp/QUuEtRYMoe14Z/XoKXpzBKc8KYtg+Tmeknn6xEe0anMAchvBz3m
         gzPOt4cKp3LXHoazz2TGI87RmuZxL00Z9WF/6OGTsZ0fNWZUVXTgRbUou576XqciI+xI
         RjibwHz8MkVw1RDwMDqiZ7+0wPcvqoFtB8be9l3lZXAPVMIQFO6AvbVvKyNqacQoi5i5
         yseg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=/hIDvTjfS2a9bnj3wStb1Y/qFDU/R/K28EG3UvDnPVs=;
        fh=YGho5ugXRvCfq1TB0vUz9WLnEAOAHlC3TaRiLN57jHQ=;
        b=pmiaoZ0+bQ+CFrLREQmqOWpar2eIYpNKFBXp2MnRru52cLMFH2pxkYZT6Cxe4gJEl4
         Cj/to8SavISiQ2YfqcqyPd+dkaetC5DRL+mwIh+KQ0NSu9kz6AHOBEdxWwPimAh9+oWq
         ermbBiFuHV8jXEddgEHGsnBO/udC8BoHYNgeUP15GrF5TZBgumAhqArwmIbJdwBGXRfI
         Ftkit7LSdfybXz4wFHTRMtzzFxlfrYBS8Xjxt8A7GQhS7eFyoPGEnDq+LUApfzvYac0k
         /z7zvm49KiRrYE5zXB9zsn7H79+FlZCD1g5M7PvxEWY883s55XILdxaxmt7SZ+P3BFhB
         jTfw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621373; x=1798226173; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/hIDvTjfS2a9bnj3wStb1Y/qFDU/R/K28EG3UvDnPVs=;
        b=IRqj8OuXt1uNVaq7oiAAERTiwJ9t1BBb59ZuNjfLmyZBHZav7hR67GeNnvu+bp2s93
         qxo4Ijc2xbmsiJwGffHcmOqf9tHmswHcsZ7oxOmuDomJqnf3BurgX8m0s0/m6n4gMSF6
         WvcQevbwloiQm2uRrZG8xke7qxQIWNnXgvedNyXAjNmRIlyL8eyt6jtGOAchVEpwbpEZ
         nQgwcbsfLqH2k6s0B4QfpoxVHlktNhRlmJbYGmt9N1b1KMn9v0+wKk91yyOUBmeJylfG
         tNA+qHgE58Ls6JrgzqmKugFy5jhZCuABEtzlEiE/I00YXm+oKDdbBdPDwmauQizFF9hI
         c5wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621373; x=1798226173;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/hIDvTjfS2a9bnj3wStb1Y/qFDU/R/K28EG3UvDnPVs=;
        b=GV1Hdc3iwbeJv9CGcQ9IfJFTUYJ15UDOZ8KlVbDB7vy5G7qn6qLV4qcRsLhNg5AH14
         xp9p3Edxiq05Vye1C7D3KQOMp5EV2C+X4j0mwLnagjJSOtLkys8+CV8U22HoVxPi2Sb5
         WW9vpeKxNM2TKXxXJgyenzbEtYPQ8p058/RPH5c6piccG/dLeKqzl60DtyqUd6P83Gk6
         P51UAMZIUDVgU1pReKDeMWhHPN7buxyVJEFqQUZg4DRmEH6RaqnpgdHmV4e+O28xL0cX
         c6E90d+68n0BE/Wy49cu2DuuiLmv+YGtSbeVXGT09OTZ+dTgsCn19wosebKTTcDDdsg4
         Hpzw==
X-Forwarded-Encrypted: i=1; AL+hErFD5N/N1HXzZgVjQmNYOOnwlFx623eR+W0zvy1sAlbrNzs3e256U5U262C9ryhFANqZILFLwAZ/UdY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0eqI+xjLw07YaPdTGkjKOP/gz8uWGrSjb6hymfOBRDTGrXPIt
	plJkqMTEOlr6VMUkjriTDpDh/skFyqtfeZ1CSHueWJcPEpHlFcrgyMhIMt38RPxGPrIlffCGpem
	oApThj8vSgkRJCDJ1Aot/gi8doI08m2VLbqa1PfZk
X-Gm-Gg: AZFdTZfmFhpOgdLCfMJkN65AsfP3V61SaGReVlEe453iZFIndKHdTUfDbg61mbfIepW
	iMGoje6aUMiLwxZuBwAbXxOIqQH7mY/u4kXCH6l+xuzjFzLeQjl/IxUWeR9ooLgVQ71433GQOay
	2fUWaNKAiB7+BMc5rdy7sdbgJqb3ZuAHIIUXEqzio5Uxxr7hdWsa53nsFlHjdSAi0mWVYY91Nyo
	1TM3oZyeWvqliURF/9615fCb5a7/Q9eTcvN3DkvDhkne0c2XC581cSAoSL01oTeEqYD8T/XJqF/
	eCA3nFHWwbASbzlwl9aKCQMiQOjPCLACZ3qU+yMMPwWGpYTVEn3uJxgp9JOlkIQw4lbuCzDbl+v
	uX27Eme0mkPPp9wkmwPUP0vHLwwGSwhqocTIcfG7ObpTpsNzZzYMBYvFSJxrtsBvNvq1nSVED65
	VKqx0YbkoL5Q==
X-Received: by 2002:a05:620a:280d:b0:94a:68ac:6232 with SMTP id
 af79cd13be357-95159ba930emr191487185a.1.1797621372210; Fri, 18 Dec 2026
 11:16:12 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:11 -0800
In-Reply-To: <20261218-vkms-all-config-v8-9-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-9-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:16:11 -0800
X-Gm-Features: Aa3M54qtD-WBMmznXob5VvoJY7eXu0hsvxLr9Oi9fsceVqf6Cm4oT1H09TdFs0Q
Message-ID: <CAC0gqY7NbFqZG7UOCHagFASDE9uFafdGUay8h4D2sYTNK30XLQ@mail.gmail.com>
Subject: Re: [PATCH v8 09/42] drm/atomic-state-helper: Properly load default
 value for rotation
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

On Fri, Dec 18, 2026 at 19:27:58 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
>  	plane_state->plane = plane;
>  	plane_state->rotation = DRM_MODE_ROTATE_0;
> +	if (plane->rotation_property &&
> +	    !drm_object_property_get_default_value(&plane->base,
> +						   plane->rotation_property,
> +						   &val))
> +		plane_state->rotation = val;

This matches how the other properties in
__drm_atomic_helper_plane_state_init() load their defaults.

However, drm_client_modeset_commit_atomic() in
drivers/gpu/drm/drm_client_modeset.c still sets
`plane_state->rotation = DRM_MODE_ROTATE_0;` unconditionally. Because
vkms_drv.c calls drm_client_setup(), a primary plane configured to only
support 90 and 180 degrees will still get forced back to ROTATE_0 during
fbdev/client modeset.

Could we update drm_client_modeset_commit_atomic() to fall back to the
property's default value as well?

Thanks,
Mark
