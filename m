Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246083;
	b=aeFH6I8P0XQtZlev3cm8f4WP5wqB0/6hjlENISN6QekACSTUpOSUPnC2o0mRvyX2X0hx
	 LJ5N7glxgUOjjzBvmgtFtoJul9cg2H36AUow4kOK1sMiGtbpxRzmVNY1gmtckQHzIeWuE
	 OtDsEbKSK50X0+3grrVwPLMaF4xymwMcyip56dlmHLcQF+Ej3xGwEwGnWEBC7KOvQ9wJt
	 Cqlk7i9LHMgGGKavG371gzuMdoy8ztHBHWAV7EQZm5PiaTXePb93hfP5DtmYkLrUDUe4g
	 +/QuY7+SMz+qWQ8NAwnqUGiQHxFABu6mbl6i8jurUn/dlV204mn+3+g4lbXHOlHbPuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246083;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=LbjqvYj0w9lx3cCk2MDSd2v9nPwbC1K3DVefjd/Qif0=;
	b=5tom1Gpyi9w019fS/azk38zbHy9KjqZdMLtuXj/t+2zpdKzmLwq5zLCN9NvKBxJjcGtu
	 svWfO+uRb0fWOWwsYPpxng/KkW1F4Wg94afJwj4TWIrV2E+gq/kNGQccsSTiIoDQHmLqd
	 8sDnW7A6PmFqwHXXF/jCSFtfSPsIQb4sTJSFrtl6Hfy88bS/8BaSuvJyEr2myrIYET9Ft
	 x6SLy7vKwTEFip0K+2SZdLedsYzv9clYBiav1zlsdS6q+gczLHdcluY1pyu6StFvPhsia
	 aEUMxQX3WrbqOmPh0quJ662X28goOp2ovStgIFL2WxOQkennK0leZWT623lL/PZz08A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YRXXol1d;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PBOt9aZn;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A37E606A32F
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 11:01:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A37E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YRXXol1d;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PBOt9aZn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797246082;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=LbjqvYj0w9lx3cCk2MDSd2v9nPwbC1K3DVefjd/Qif0=;
	b=YRXXol1dOocnZxmbKjBB3cdEFKGPB82x/HGQgn7ApiXDtm1FRnhnOvv5EHIdT+guLhYBD9
	1/2nkEh8XLKqLnOPa7VFrNFS9CdDb4pwbdlF8yWGNP/H5HDhGemT5XOceKN70/z7mt8MYo
	iJANYCNVtLjoNsmYnD3UrbBhFSCvwfQ=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-274-XWL6eo3zOi2NlBZfkHsVRA-1; Mon, 14 Dec 2026 11:01:19 +0000
X-MC-Unique: XWL6eo3zOi2NlBZfkHsVRA-1
X-Mimecast-MFC-AGG-ID: XWL6eo3zOi2NlBZfkHsVRA_1797246078
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bc1a133e70so19319915e9.1
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 03:01:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797246078; x=1797850878; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LbjqvYj0w9lx3cCk2MDSd2v9nPwbC1K3DVefjd/Qif0=;
        b=PBOt9aZnKj/08UzZNJgXchXLyd1LHXKyiaIizZU7dlW5Xj7fcCwfdqdq/fTEYOGX8z
         +d+geV39Dz2jlvC+drKxgntnXidU+ok5FlCowpIflcPgEoAwF7XEC6UxqIB26/5tIYk1
         WBrqW4BTbTy8W/yeY9UDyXL4VFg4GuJrFqKtTXAQBP6BmewE91jM/tNS5sdwrB+N4qaC
         0NJw23ibuxiA7Dhmm2b0qfT1c639vbMtw5zOf7nR/WsOkrwOUXj6gtgMMG95gcNWd8Fn
         MJBBRoSsI3N8qyfY4JcGMfk2l0MZpZ3MtFUlfJqwj8VkGkEg6jiEyYffEhe7axZaFfdH
         A3MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246078; x=1797850878;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LbjqvYj0w9lx3cCk2MDSd2v9nPwbC1K3DVefjd/Qif0=;
        b=qwcf1MLOF0kuX+WRLVWPJhL0OYVC/+nzm2RAgQxbLln1IjUHrdegiqCVB2AXSXS21q
         xnDvYKY/1C5QX/Q8UZRoCyhFNn88cb9jbboXeG2iJCtmZ3ph4PWQIG5aiLdQ/64wnE4t
         bI8hcKtI+SN8KXRzXxYvWTbqdsAXemQW81wu8ET7zd9DwuuLixjAmuFi8ZTK0QH5e+SI
         7pGgDIXt6Q34x51IW7y5z20SSPn9LjmcRsEF4VxC4AJL4W4g4V9JMEGckPz3wnaTq5Ty
         XYMYs9HJpuknYsqZ/1+wWgJaQj4odSn+biMO9i3j/mPGlyHKD3aFeg+TL3WW+tpC7yYn
         FEyg==
X-Forwarded-Encrypted: i=1; AL+hErEiVkCG/mDOgGWQ+XoZpfJIHfPGKUAUDhRezhzQKBSZpKhGSUdrhU8pTRKLH/wRYyQ9N3DPQ+5hGS4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xLdp39ry65bvFBR/Esq1D+HDB4THdC//E5P/iXZ1xpiK2IzTu
	8GfNyvZDZA4WLoRAjG81dxL1kRJi8GZx2SiW3uEsnImrPSDuJ1rzItYW1R1+MbYD2SGjHJgqBHo
	ohUdEoutVY/qMeBQK9WcYquVXa22ckNzEVOJljWoU/+tyyvLfSIjpvXcuHWUegw==
X-Gm-Gg: AZFdTZcucaYG2vs+tvEU+DT/hFaY0KjECDHy4j9I2eaGcYF1Q5ECrTq4JWcCl4R0ArO
	jyPnIMy0h+sK0clCnNgSgf7tYHKgUA88OTH53BhFIf6jfZsDQeI7jVhm5hUDexUvocT7YHAfIxi
	iizuBcn6Qnog1Mk2G435TUgi+Qd/AjLnHSG+sqN1+IeJ1RLdsFuaOqN3br0kzDqtOwilWI7RDQS
	pwCFRH6DLtMJrR8Zl2WbhbmGlwjeo0l+IEnnURAYrg8gXyLjCid4aK7lRwIi82BmAkvuaXqJ9w2
	ZpxgPP0qFtiqSz8yEKcTPp7yVSGBGdTZ+xf8FdBwvVJNIIzF2yrpLBxEVvlR+42rkhoYdTuNLsB
	wiUikQA9f3u8sh2GxLaikSMYC0YB1vgf46yghHTyO4D5o8R8RGhcMaEwXm255o8QJHip8Mbvha2
	ccm+B/Tt0+ykwxOYLxylA2IUxuGm1OMosjSllLRQw=
X-Received: by 2002:a05:600c:c4a7:b0:4bd:7fd6:e23d with SMTP id 5b1f17b1804b1-4bd7fd6e387mr64761325e9.4.1797246077786;
        Mon, 14 Dec 2026 03:01:17 -0800 (PST)
X-Received: by 2002:a05:600c:c4a7:b0:4bd:7fd6:e23d with SMTP id 5b1f17b1804b1-4bd7fd6e387mr64760755e9.4.1797246077101;
        Mon, 14 Dec 2026 03:01:17 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc393c6576sm83056045e9.0.2026.12.14.03.01.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:01:15 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Mikhail Rudenko <xyzzy@yandex-team.ru>, Ard Biesheuvel
 <ardb@kernel.org>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, Thomas
 Zimmermann <tzimmermann@suse.de>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Peter
 Jones <pjones@redhat.com>, Helge Deller <deller@gmx.de>, Hans de Goede
 <hansg@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>
Cc: linux-efi@vger.kernel.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
 linux-doc@vger.kernel.org, Mikhail Rudenko <xyzzy@yandex-team.ru>
Subject: Re: [PATCH v3 2/3] video: acquire firmware framebuffer apertures
 before mapping
In-Reply-To: <20261210-efi-earlycon-v3-2-126a3425417c@yandex-team.ru>
References: <20261210-efi-earlycon-v3-0-126a3425417c@yandex-team.ru>
 <20261210-efi-earlycon-v3-2-126a3425417c@yandex-team.ru>
Date: Mon, 14 Dec 2026 12:01:14 +0100
Message-ID: <xlv1wlpcnn2d.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Mikhail Rudenko <xyzzy@yandex-team.ru> writes:

> efifb and simplefb acquire their framebuffer apertures after mapping the
> framebuffer. Move acquisition ahead of mapping, so each driver claims
> the range before accessing it.
>
> Also check the framebuffer size against the memory resource before
> simpledrm acquires the aperture.
>

I think is better if you split the simpledrm change as a separate patch.
Usually Helge merge the fbdev patches and the simpledrm change will go
through drm-misc.

> Signed-off-by: Mikhail Rudenko <xyzzy@yandex-team.ru>
> ---

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
