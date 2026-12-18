Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621383;
	b=waycNv/yDQo5rf5l+hMte93khqeXnF68j46QDncjhKE9tLUEfX7HMAvRrTG3n8DVULGd
	 FLvz+s3TRuKdruyvwunm8qtzT9dK7QdobmErVEIVQQIWgCneKPHOMargv/ltS9R3In3LQ
	 sqg3YZUsDme6AQdo6I7bSdB9dSLBLy0blAijxR+58tEjlY3KA3MKmxR52Ee9zGMY1nxBv
	 jUS99Zr+YWbaHVfxhBiGP++u1yS6Ux3drr8R2OtrlRaE5rw0qm0IiCyBRzyR3T8thAwYT
	 RRFnb8aMUX6xEye85oLLBy9OMBNtH/zoqNBFwOIZ7+ZEV8sGu8jb0yrnsRbEGXpxlDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=4GbzM/Iks33PQELeaeiM1t0s2Tdyagd+dGeoGALjMCc=;
	b=xremShIlSz2RhSNzcQRCyDAdj/RJ9Tb7EnMr5Ys/S8cZvXYv4Qn+NurcW8WRjqtf+WSV
	 RgHZxFkyjUfrxmkh12jBafnt2ABzmM3eAvI64adtyQq4GQhqm6uKfoT4qKKILn4Ukuqqt
	 dOImJz1bzKK9IRB3lgZ13JHcjdDT9H10pSftkD7VmHQZZKqxf+jvT8Zto3wojGq6KVLxv
	 b6/cLeu1kMlvBghnpPk+0KE9+dkoa/LIKBkHg1YdmK7KaQRvJ/GMZt/ORkKtWSyz30dwg
	 CnNjb6y9Zw6kSPIfniswoDj1v9tX3//GbBbvMF2BRsireJSovxtehrXYUPsHGBoGWLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bU47rnHg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7188B606A32E
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7188B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bU47rnHg
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-53664b4860bso22890661cf.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:16:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621381; cv=none;
        d=google.com; s=arc-20260327;
        b=l5dzMQUdrboSwTMQtsgnH5MaeNtKRs4B4yF1sZwGoNYXoxSUGcMoeOdvxte7DcDBDL
         3uYkyXpbuvG4nKzBZwMrXkSzHhYTp5r9iuFQKGMnYhOBrxo49qrCZuDCwdYkrLl6ifWB
         AutzaWl/sC5Q1gBynGxW/OeQepqj4oMVqUd5W0puKPinChRDzFN3XU4qxOGinX/FAsSs
         flPERRrpOPIxCo3g0sZc3rdyRijlN+C8wzt8+PJk8/tJiYFPzpVYr6KqFQR9lGU0HYaE
         C9rDm030pL13ctQlCrXnBADa0P2yEXN0ofqNGZ0mMNQR24K1CgYJyPyxtfXLhgSJVOlJ
         0gPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=4GbzM/Iks33PQELeaeiM1t0s2Tdyagd+dGeoGALjMCc=;
        fh=v+/JnjgT+hA6POagflVjiq4WkgY3Q6zh9j3XorkWL/4=;
        b=jkMF/gwnV5lkrMPFNJw+oraqF47W/2/LlE/9zEde2dcRuuf8nsOpn5rzxO2VMr2VWS
         pIYiQbv9WUROWRZhzEMn7JbbXVITLCKdSk2V6e5gv0wdcDwy5u1XYTqT+prXv5eYr+v5
         ZIg8XV3qa9yttGPaYP00TVdjbhbQxdpt3ECNXhxuAdzn2hQWlpmE6LRqyxtOsA8HdlPJ
         6FSyFwBz2a9YhamzuuhEHuBnGiXwHmUUe9SSFx5arf5ZBeo0XoNZrey926Dz+73rLR+B
         7cpz5X8184YoFKVNlp1V6Y505Nc0VPJ347xw/S4AxzoAnUhgMi6mwiHSs9E92N3/9/sS
         Q8fw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621381; x=1798226181; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4GbzM/Iks33PQELeaeiM1t0s2Tdyagd+dGeoGALjMCc=;
        b=bU47rnHgmhH8nytRe97DYAGtVs+HefthMPI43S2wpPZpQuJ7vPS2Ik8tZqoDr7/R3+
         OoAqIsqA+HoqIGaeGipmBGYSB7tgecEic1Kb/cnAkrd2g7kjp4FtIck6QX8Dnjm7SXs5
         SDq48V+g2BVB+vnqCKzZMqANEzoPmJv1e1mhtXYq++mS1NPs8Cbsl+VP3i3DpAW6mXDs
         hGWtUUliZebb7mqylrteah6vOLvJ6QD3IeiJQ9iLNPsWj39oX0DyoLvxeFkZOfx4JnjC
         wTx0P4F98Mh8DkK4BP+mhSNoYvXV3h+XJAn7iYvsOlXUVmlzDxzj5qewImQHk9DGhXeZ
         Mz8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621381; x=1798226181;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4GbzM/Iks33PQELeaeiM1t0s2Tdyagd+dGeoGALjMCc=;
        b=BJXnuixXdelTCdju094T/1hSBgsfjn23cHuhuK8KU6/GVWnhQi+3dsKx6Xxv+NMDIG
         dfZAawy4uLYZ0ZG89mYuHYHCxvLfzP2xfznRvagnYxVct2VlBFsoYLAErXcRpQUWreAq
         qCHCOiTsZtDnKyBPL8zFPvjTl3rGkWgkBXQR7XDnIu52d5MPWIocCTCkQZ9KdVssaS/0
         eZxJ+DH4kPZxMIvNR1gW7+lcb9tqnvRtE1yTT7B/CeRyi8DK9Ys8ItC2P0cvVkOtA8kI
         +MbiSrA6f7zBMSY8UyBmjqjQ754S6Yy8jGjf/vWem3YPiyKnKLwrsV1KCK4TTqC2e71x
         PQJA==
X-Forwarded-Encrypted: i=1; AL+hErEflVwxhpG+si3SZdr4DHECfX2LHfvQ1iEUQH7ZsJGFlRRyB0y0eeVi/oxpNoQ7GMFiOqA3l2mbcQI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGllrFxjGQhxmSjUbOFndq3zxElvReIIFkjRgE7Gwk7Ncn663as
	d625mF6Cc77nYsyUkeCOKTD62x/bJ6xoeWsSAYL2wyKYkx0l0idtZX2+3VBVkyRGDHnDLbfplnZ
	9riYWoNGkamnIJ20A+51oMpBjVkq1TUDk97krvh+H
X-Gm-Gg: AZFdTZdlUTN/kwOxv9H/DcgFGwMY6N5c92P71VX5/hfuNdaaQu4kPwSWnJbjq0DD3Sp
	AJ3hVh4b5dqzpi/bkjfctDHnlOApdP7yqeeygn3DYkLb5vH5461b5Zs/Y9fWB0GagEOo5/Wrx8+
	+SzfeRJzt2i2H6X36v30wKjRC9Gb5zaxKvmCWBaMyF8qlhUQsXwsnDSGETm9YSi143iSphR0ycA
	xD8M2NswxTp2qDiWSkcRV/cToNA5PwagcMo3XS1U4WHwCG7hsS9KXM+yn9juxqFkldbbDBRnreq
	IJgKSMQpr1oMqCnVuHDBm4wyCQWEhCSHWFfFBvV02o9+uOWhLVxB5NIl9V9PwlOASbmps/MzUG2
	m6gQm6LP3XS0wBD8sHtZ371Gteazam7csDPcRYyV9tz4ipthlTVT18lIISOhrFrobyQqUloV0eF
	NnNwuY7n+eEQ==
X-Received: by 2002:a05:622a:8d06:b0:560:4613:df1c with SMTP id
 d75a77b69052e-56050b13c37mr95072681cf.68.1797621380922; Fri, 18 Dec 2026
 11:16:20 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:19 -0800
In-Reply-To: <20261218-vkms-all-config-v8-11-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-11-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:16:19 -0800
X-Gm-Features: Aa3M54pQ4pujNBrGYoaN3U817V4E2dCNhtKMngOUE5lu0TXSxnUsv1VsyI_UJog
Message-ID: <CAC0gqY7HiS43Fny5jotajXZdCopeXTY378aNfGKTJfZx5OM6ww@mail.gmail.com>
Subject: Re: [PATCH v8 11/42] drm/vkms: Use const pointer in vkms_config_get_num_crtcs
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

On Fri, Dec 18, 2026 at 19:28:00 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> -static inline size_t vkms_config_get_num_crtcs(struct vkms_config *config)
> +static inline size_t vkms_config_get_num_crtcs(const struct vkms_config *config)

Assuming list_count_nodes() already takes a const head in the target
branch, this looks good to me.

Reviewed-by: Mark Yacoub <markyacoub@google.com>

Thanks,
Mark
