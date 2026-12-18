Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621329;
	b=mQSvqlcYN6irv6uHVgNO0kKI1acqnTxhsENe6Spz5EnZP5mKP88EexTFHfPNPRH+T4Ck
	 OxTXCeyLNGhXZPVYPGb1JyEeVvYPvL8nUyBoKX7eDG/ytIUd7Yw1sIRpFpR8ymsyEzGaD
	 xoXhcjWD2D6tASONz4WALWJGLc86mQYSyyHx+vArm5Yxyy88IWBhMzHpOxBdYPOOkjkmh
	 +/xgkDhgY7desUI2Mz2QJUKYPbQeh6tI0zq5wm3Vj5fC9HmqaD1Cq1DCZH63LC1R+LtkB
	 1AmQK5gekbzkJNy0h6CyJhiT5dAgopl/3TOWO+8mmuX1b/JL4qNTE4WdZojo/gkkGZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=iRpDkm4nwgC0Pa6qRTGSBT/zsmYqA4RgIgl6q7XGCKU=;
	b=vNjVyG7j0TrOsD+AP+6MYlX0edatTBFalV8iFUgniEAKSXGljfSLfs14R5E+X3SHS02g
	 Z8aAlFeYAQH5YOERS5Q2G1u/J95qMXQPibhn32066cZfjKfCG6/sm8A8shs3ztTli7hcq
	 JCuegOtvOd+mVrOtnj14iko3IQRsL8L5/vC4BbjIpFJ0ugyyrwuAQqtIWdQasF9Gn+e4r
	 kTU0ufr66ROEvEun1PFAHqGIpD7oEoVYOobYyxjS+Rttsxi0CD5tgu3xO5W1ETf3qIZck
	 cQ+DKQ0MtDMRkel71AJEf+sanfEhldI94WSK5Mm7DZM9ocGQ8beEyjL5N+m07mHF43A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iP83tHiG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAED3606A32E
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAED3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iP83tHiG
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-5365d725440so19801201cf.0
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:15:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621328; cv=none;
        d=google.com; s=arc-20260327;
        b=L4cL2oYO3ORtPyIkHfrAJZdQXVOo21d81FHbYiEB32Ghl01d4HLFzB1csHog5YHRVI
         T4gG5aMKoBqbPDOrwHY6ucUqwjZUTsC742oG18r7xdnqToGAz9qgpkYOPTKRghmScLuV
         LsZ8P9RHlx4WEQC4ZKvkmuHlvSd4lqD7m9uZQ35fEOu2wU884EK8gpaqBjptuoCzAC9A
         9ygnxisZzhEBHkyaxiAK2ueYw+DMGYXjOZ4/n+YZQ5b9jmi85vPHmmfWrfPA4aR9HFlN
         czAv6lxzMpZvBZHSWops3xXmJErr2Q9IvIH9gKMHTW2e0MVWdvempfMbRrUqn9oqIrJQ
         IzCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=iRpDkm4nwgC0Pa6qRTGSBT/zsmYqA4RgIgl6q7XGCKU=;
        fh=hmCzE+9vTIZrI3hDSQGnWEDy4U3X4rO0DTWFypvoBhA=;
        b=I8HNtz47BufsJolU/auFrGfT3JkSfaWOGWZQgEJH2hb7NKJ0DEZovjT9D6vJRaMI1v
         FGZNT2Y0QbIvzB4jzHPcykaFRNSfGTa6YmwWVS+GD1gq00W2P5t7k5ZABGzmZN9MpidZ
         Km/p1Z+O/98gLx/SBZzLkkdLY9m9eMK/t/65S9ACl08c06QoSYz8Z9oS01ScPeCLoJRj
         aYb8gmV3moX4N8aMx9bdRj8R+e8lFGI47q8mliDL3hEr3jH/6YCgTiB5PRk5EVDIH4pq
         QWpOD+vonPWw80T4BrQ6GRu01+uXq0111JIbtQreo6qKCFWR5U0RzRkPz5FYoU0h9pRc
         Gokg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621328; x=1798226128; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iRpDkm4nwgC0Pa6qRTGSBT/zsmYqA4RgIgl6q7XGCKU=;
        b=iP83tHiG+WmdGy5t92Y6uDSvbAFWgDsx2PGQpZE8fq6L69YCEDMr2AksB/Qeg5ErMx
         /raBUh6O8XHHDbItc05n7HlKeDN8i0tHmuk0qEd9Fizvlq3lUU3FxXYey3zV4ONudipN
         jF6Tnq2cR+1EUxd/jDTM6+Hcgp8NW7ywujJ0pJ5+BYU6Kf83zkNQowPt8TqMcpT2JRoK
         arLeyaYUZRO/nb1FJ4SPczT30DYkP+Re0sd4QIdZZ8lWdmdYb13FTtk6mjfuHWz4Dtjp
         WPie+6Vf8Ug+j0mc/Fdwck/S8eeCZevpzW66KLKdxiWI5Yta+/MbBz1FOeohiw3EtvCc
         u+BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621328; x=1798226128;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iRpDkm4nwgC0Pa6qRTGSBT/zsmYqA4RgIgl6q7XGCKU=;
        b=EUCnWq9SUmzODKaoNCRmzcG1OISH/d/cgQWkE+n9uKEFLAG2Fvq47zAMq2IiAi24M9
         TPZF3Z5ttKirLgIa1PSnTGTDt0Da2TG4QsHSkCBuJv4JW64fARNGuK/zIU1rbewA6RNY
         vXk8Wa8x+rHtf0k2k2n4mplRIHeM2tF28ClKNf5JYYXPw2WSMnOuq4MdYvEEj64E8mlF
         bgGGnCCGy5e2hCZ/zjHnfQv0L9YJBe00wd3BeQgWshVMugQQc8Lctb3Qe3hOcGKX6B0M
         rr8Af6loCFPFVeW/tbQ/e1pU5YZ5Fzeb0h5pYUrCVMSu93haUEwY4GIuchUXmCt4TO/r
         NbCA==
X-Forwarded-Encrypted: i=1; AL+hErH85Yq4+5feFL+tk52C1BSpRnTcErDT2V30KNNkaUJZ+Bu+u4KQHCwnJuMhdx2mq8QXG2nniqrrU1Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQmb0PGw73GBDF1TvZqgf8bYkorGg5VwPP3DnnvaH8vvUGw21z
	xWdYEwayzCKtRyQ+CIdR25snEo7t7N1osIPmZ/Va5DZibbILlv2SwErhepdHgY2JONzafHxUexN
	ZkyThSgnHHJQGkOlur3OnsKQQeYv3c6oIotXbYjsP
X-Gm-Gg: AZFdTZfez1zgIBFkxi7QHw5LdoPILIQTdworeFtZX2rB5ZIXFP+vy+PTYpsaIuJ/0WA
	HRI/+1N8YbTSnjeeWYFPD0DPzwNVpvP4uYf2rkFLRu+bI+t48zQMQxqX7hABRqvnz52CSek78J+
	qAmmRSbbZvdqfef8bKa8f4/tbMbRV7LcryXFT7aTpl1ZZb8DUEtakHJjs7hUjHbace95uGGLjLI
	QJA4YZ8uEDW7QihbTRo6qBP7OTTeHOfUlgGG4FJRqfEKKQO0kwFDR/9Q95uW5d7yY80AI1R2l2c
	m4MU08wUQmT7VU4yhQFVtm8SISKDV/f6O+thIuM+d0KWQIQk7LPPVsQEm3z+mrTuMTad63p8o8v
	6mXWmJ+AwJHO+Pn53yN7NSteGvDJ9nlz7dN9OnV+fPJBs5jKq2CpIKY2xU4fdvwJChQWmdZcI1R
	IksNjEhVQRng==
X-Received: by 2002:a05:622a:558b:b0:55d:3669:e04e with SMTP id
 d75a77b69052e-56050a1204amr115333821cf.22.1797621327162; Fri, 18 Dec 2026
 11:15:27 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:15:26 -0800
In-Reply-To: <20261218-vkms-all-config-v8-4-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-4-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:15:26 -0800
X-Gm-Features: Aa3M54qhOmTg8RmFXqFxAJ4MSDYNNBt4kGuAqWJ5WSZ8_Q0pn__t6LKwwvT74AE
Message-ID: <CAC0gqY5_Ah4YU3V9QjsHVQt8Z9Df7bvKpJewPJmQ_Byd_4xNCQ@mail.gmail.com>
Subject: Re: [PATCH v8 04/42] drm/blend: Get a rotation name from its bitfield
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

On Fri, Dec 18, 2026 at 19:27:53 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +#define DRM_ROTATION_FMT "%s%s%s%s%s%s(0x%08x)"
> ...
> +#define DRM_ROTATION_FMT_ARGS(rot) \
> +	((rot) & DRM_MODE_ROTATE_0)   ? "rotate-0 "   : "", \
> +	((rot) & DRM_MODE_ROTATE_90)  ? "rotate-90 "  : "", \
> +	((rot) & DRM_MODE_ROTATE_180) ? "rotate-180 " : "", \
> +	((rot) & DRM_MODE_ROTATE_270) ? "rotate-270 " : "", \
> +	((rot) & DRM_MODE_REFLECT_X)  ? "reflect-x "  : "", \
> +	((rot) & DRM_MODE_REFLECT_Y)  ? "reflect-y "  : "", \
> +	(rot)

Could we cast the final argument to `(unsigned int)(rot)`? Otherwise
callers passing a u64 (like drm_object_property_get_default_value()) or an
unsigned long will trigger a -Wformat warning against `0x%08x`.

Note checkpatch also flags DRM_ROTATION_FMT_ARGS as a complex macro
needing parentheses, though since it expands to printf arguments here that
is a false positive.

Thanks,
Mark
