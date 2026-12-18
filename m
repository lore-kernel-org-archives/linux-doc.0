Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621488;
	b=BGVfgIPR/9kJbjyR6NX5PFgV/9SmlSr16PfCuSklzANHC/oKz40honk7BrWrH9M4MvFW
	 vlRgqVRQiHlz+w/p1MMztW9X8oKLL+3YMfAEbb6QERwt/IgNOCBt+ssInUepjUGZu5x+9
	 eaGRC/1s9HX8PhxbdsRuEsoZAn1lyXxO39eJLFG7APDnTh6IwxXHS3cR9UGunWIPW+/jk
	 ab7VBLVEV+5SjACzyoCO0rbVHu1XjRG5+rXRRfqua59GSfcuYZKVmhU6NCOeGBbZacXSK
	 kPMKVHLtBQD03KsjzcqbXncJNQXE23Ve82Bmf81+ZLCDk7/q14SJDM1cBz+pnMVIdbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=INsiPM0ht2NrQFiwSa4IHxLjVdyupi2nT+DemJh8AnE=;
	b=mYyXQr8FHJ/3Ozm7wI95mtRZt9hyCGdQs1ASyjSk9A89z4e9MdI5fkXhzgQ0ZcNX9+Hw
	 qam0oquzRjK3Y91uyynZ+7jrGx3p1cSPoYVWsXU7l68l5U3hANS9DlloqRZgPxlkuvYos
	 Knps+cjzUT1tkyyjfvXGCQ6OOd7Uou2xAqNySoSkLt76813NC34pEGM8UuSP69d+FCCCr
	 PjeWR0EzH7nvbV1qBkMJO31+YfWklmtV9mHXFVJl8pIMixzlGT3PD5/hzKjwZ9pskMm/G
	 myYEIjTYkuaq1GpRWZRo/ghMF+eUf1G4lTyJRWi30kXiBQZKfJrFrfyvFkVuQK2txDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q36vNDab;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13A15606A32E
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:18:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13A15606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q36vNDab
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5430f70c827so23608371cf.2
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:18:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621487; cv=none;
        d=google.com; s=arc-20260327;
        b=ot0E9Cp/4mTKihUbEqGz8Fus/u48hTDPx7RjuDCiHpmJIKKv9JqTz2uw7LizU0uld3
         UA4fswBi0KYCg0CYf1OQH7DX5L4sG9ZHKpiurFn3psbWQTDMEi6eMHE1Y1cLkHZ8vJfP
         FN2qm3mxUyUyGQ/R2BBgSDr5mbnMa/CDdasjfMp986LPdZ+mnNLUozlJJpQRoGRYcmQl
         T5obJpxz7AFUjXfrrgmfgLD4rP0rjkwCwEVwELORJYHhRPLSaGMEwqQLajtPEkSFneK9
         SAicgRsr9MAFuIxRhBddgPcyl4FDBLTs5dntpwvCcpPyyHH1nKM/Y/C/ETDMeWBqq3lI
         lETQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=INsiPM0ht2NrQFiwSa4IHxLjVdyupi2nT+DemJh8AnE=;
        fh=aG4E6yt0qcdgw+GUM4JN0/9ZyK1yZJJZcofpXVqEzNY=;
        b=V7UeTPcDsRKrfjZZkU1sh37ahUTD6V+uv61QvlT7Il1jLQXGn8BKSDxp7d5sCs8RxO
         4Jm/WsmVd6WIvPDHupjFFFd9+9Wy1+4wrZGWcZcKx//wuMUzxgYiQUrtJmtdU6EPbdx7
         YqIuSqu9IMP2AH3qns94aRoCGNnH4wDQ0IZcJIHHVNKjkruHsDkzqAVVJ7y9YT5xrVbj
         L08WOHCdNq2XEz0pAStB2h+sePOphBMbeZuPR8lizJ2PkWe2tA7XbxlzuhNFIXIu4RhW
         P6qqtJJcgg2CBGfyr12zaSvJa/0josxQtmnzTbrRjVzPpPDLAc6u5n9mxbdIOMxHy1we
         5Xkg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621487; x=1798226287; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=INsiPM0ht2NrQFiwSa4IHxLjVdyupi2nT+DemJh8AnE=;
        b=Q36vNDabCRw2sbW6Ci9H/ikDfAIf5hY0MHaHe8IfHN+3OK5OXkFosuOznjW6ilNocu
         fqV2iFByBPrEtLDoTJBNnsHsjrt4NHo+D/PF+C4ieMIxfyABfdlmnc1aHs8FNDKSHr7y
         l0flQQPaEiB6RZWFZt564BeRM+AwHj1zb0rJRfa4br/zTMcgwnH8DA5L6nX9lszm6wl6
         x5CqHmOwDhVnWdnylvvMl5g5fa0mEi5aYFi2vNH5wvq5A1Qs14sCkdTcGKHdld0Ch73P
         iXzxJUDbrzVc9Cg4ES5YwXoSYm5DpjX+WU6jfeul1SgkTzL7tEsyPE3TUc/Fh3dZMow9
         YVGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621487; x=1798226287;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=INsiPM0ht2NrQFiwSa4IHxLjVdyupi2nT+DemJh8AnE=;
        b=fl4eJkMZS5FiqC2ZuRH7QJ9TnUKigvEgJIrHq0jNqEqg2bSSLMcdJBYtEFLjyXnhtp
         2lmbEwRr0Bn1A4ccczqIWoKCJ34cQJji6rNXaa/VPKrljf/W/IGKwMN8Idjxf0rsiAeE
         fuQ4TwNs5EyOh9Bnvqy/W6qvEBT77MfW5AuLdp0R8N2wgHkld2SWPUK7BUBGqDzfD06l
         sN9K7z0FHJ52v8m0bmbtKnAdbjWDuUJs9QPD8xArMZuNH7MWu3oB0ZG/TE2X0UnIOm2s
         7oa5UNQkB++WQg0L2iGQJcpOHTNcIpysqsYp0Bpt5sacCPNYhdA4QGvFhdbDMp8t807Y
         SIVw==
X-Forwarded-Encrypted: i=1; AL+hErFeztwhVdgzm84PZpFcK96/IQCy/H/WfMjkWq+q0NQ95diScSh9tNcOD5oLKpzXV+RSHqlT7YNCPBE=@vger.kernel.org
X-Gm-Message-State: AB4q+uElYdOUbaM4cUgIqo+EUbDuS37A2uJJK1zKZyBDUkwX7mOsKMO3
	FoZOghKm7IfIVtOdWnAlNNcaWiGCZjDgeiiYv3xPAyLtdhwvdHpUPLIfCfdV1hqZYsO+KxALoit
	WsSKNAI2vzW+HCTjFEMhH7zqGzkvZjII0Na26z9sD
X-Gm-Gg: AZFdTZeFN3S53ul2VvFIKDqWMw3fwDG1oRkXVkcTIa5dn69c5mWvP8Wf5audFBBPPU+
	YUvs0V+Z6WJPaYAqGBNftNK6mZlA7eTQP1bsJ73HYfSJ0eQlFN1YpfcJLWZQogNMs8dVsTsKnVP
	O073zic6GaXFqG1bA4JeQjgsv5Vx1ukvllk8392TQ8NpVPgjynrDS5JxDNanRXTw7pv2+9mnESq
	o6P/GcBRVMbRy2CW4bTiH4ExHpYwdO5PbnHc6gI8KYvixLEMvNXZzp/mYFheeInBiKTMeQN42SZ
	KqU0Pmt0AUz85Lw0WVQ3umr9FZqUd6nINNyuvRSKaewq+T66AibSounJLVxiUAd1eJnZr+N8xyu
	SXT0tk3JaawoVmV1bJHVohIqDkrgbmrSSyI7lidJbsl2T4ZstbP70kokvO1JtbQ0k7SXGDt1SWg
	O3HViQxsf12Q==
X-Received: by 2002:ac8:5a0e:0:b0:55e:ac9c:589f with SMTP id
 d75a77b69052e-56050a9fde9mr103212141cf.16.1797621485776; Fri, 18 Dec 2026
 11:18:05 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:03 -0800
In-Reply-To: <20261218-vkms-all-config-v8-27-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-27-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:03 -0800
X-Gm-Features: Aa3M54qBLrSaEihMaQJ5qmEn6AtlRzQ5vsS2zwdzWrAqXHPfO5sUcKdgnQMl8qg
Message-ID: <CAC0gqY4=CRQq47iY2U3w9pwbr=9VxJ+_L5jH8-FGKOgMQ-vVgg@mail.gmail.com>
Subject: Re: [PATCH v8 27/42] drm/vkms: Introduce configfs for plane zpos property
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

On Fri, Dec 18, 2026 at 19:28:16 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +- zpos_initial: Set the initial zpos value. Must be between zpos_min and zpos_max. No
> +  effect if zpos_enabled is not set.
> +- zpos_min: Set the minimum zpos value. No effect if zpos_enabled is not set.
> +- zpos_max: Set the maximum zpos value. No effect if zpos_enabled is not set.

Could we move the vkms_plane.c error checks from this ConfigFS patch back
into patch 26 where the zpos property calls are introduced?

Also, `configfs-vkms` and `vkms.rst` omit two rules enforced by
vkms_config.c:
- All planes on a device must agree on `zpos_enabled` (either all enabled
  or all disabled).
- `zpos_min` and `zpos_max` also have no effect when `zpos_mutable` is 0
  (and `zpos_initial` is not bounded by min/max in that case).

Same note as patch 26 if zpos values above INT_MAX are not rejected or
fixed in drm_blend.c, since `kstrtouint()` allows up to UINT_MAX.

Nits: typo `imutable` in `vkms.rst` and `deticated` in the commit
message.

Thanks,
Mark
