Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621526;
	b=S++gtY0sY4/Wx5I1RZZvequQEPVgLWU18SoV/OeDM1rPZkD73A+99kL1dV3AMVMVh6hR
	 Gf+Bp0p926smnMFMeYG/2v+45wrWjU/bYwzoJWWbc19xYWfztIn+QXtFycIIPmHL9CkdW
	 z94lYuQPUdl153AapfJmjrqpHzPRGCd7Lz5cj4Y+pIWT2rQcbQSGAAsdlgI4ihLWaTVb1
	 0mQUvBGFW8F8xvwzTg8nr1CJrhTRbUbX1JXMrnqS6m/tLjZKanyxiDGejVM2tQlVDwYf5
	 9NghVszWiL2za59W3embawrEw8BtGeiL/tUVseK0hcwQMhlI/5XREsMt3zUJ61Bv5Gg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=4HkHZ7BMRrJoGVu41iIeWOD5g79ujNDbb5eW/622O4c=;
	b=wTVWiYGjzipYokSVsKnT/2j9kplyIAxAlRnCfphszD4gH/bsgEoQkmpED9JopEJybFXo
	 peausqXlVkQvsKEJTToPpKSDR89hF9yFiS/u1r8zVIxydtsHMhE9OyclG/l8vyILgcFcU
	 P5PdNqhYPlunZYSrl7ic7NgISce3mVwHzTIpFIOXOjVZHGmZVUpby3KuMUWPBQ/7iHcTI
	 wbcNFS/ekJLcnV5zrjkLonzUO6Ox5o1Jl73oLQC0jOaGgGbCr/4Ay0fcMaiaIYIifMUX6
	 IF2HCTm7Fp9MucNVljGboQxsUWowTUvVf7Li65bR8OegnH55jQUH64ZESrrkyyCJlgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nWGCXOsb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC43606A695
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:18:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDC43606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nWGCXOsb
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55eaf398dd6so18216671cf.2
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:18:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621525; cv=none;
        d=google.com; s=arc-20260327;
        b=sHNUJd+C9W25QWCB3EHhqycd8q9FaO+2Gdnrc2o2LtzQqndBehx2DhDknwS5kItLpZ
         xGKPqoEoFtoTyzqAJ2tu54NxFLJdi3zTcaT0y+ghqAwy51fVzuLVE6dlegU3XoCSCbv8
         HAjr8c5axUYuYt8w8163jBBfPyhd/T6xCdvDpjDsXZQwXhklNlx37tp3+PXNcYVGhRvD
         lGGsAsPt1Gy6ULNW9f2tjcS5Gt22emEPNLI8EKGh9lfTz2y6uHJNfZZjJ1TF+LzDBhsr
         WLOZoF/jdnSxIw05xiZevdwgBDigqV2z7k3UCLzpTPwi6VyH/J2Fjh13C0UuVA2GmmVe
         5cvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=4HkHZ7BMRrJoGVu41iIeWOD5g79ujNDbb5eW/622O4c=;
        fh=sMgAYoJmBfbz3g0VEaW92iVyLSpdFchqotPYfYxeor4=;
        b=KqT6LiWGU4b5bxunrvqtZAtIx6hO1dRfmxyUeDYlIgNZ2aLF0A0Ji8dBi2n5RXQTMU
         In+5LARFmBP+va0CpV/WUFwjeJUv2/Db3hKVHm8VhkxVhlstYIwwP2bVRXPVU5gp1SAJ
         6Xc4OPOEBFHIAUStK98S7PRBtk+90pSnMu2k6GHtlHpUEsf/+u4GqIIWHTRdns9p9bRo
         umXwY3Xf+hEueSrQ2+O3SB0yEm1Y14tSfou1/hK9ZsUmxANmm8rlaT3IcGtPE+62akf6
         fzdYIf9xrddtsshR6ls5PRhKVn/hdCF+Qg/a0pmW3wwXtfl01Prs4Ov7q3ckrqa5v8v9
         mdTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621525; x=1798226325; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4HkHZ7BMRrJoGVu41iIeWOD5g79ujNDbb5eW/622O4c=;
        b=nWGCXOsbW0ZMwIDkCsYPLSUEB3iH63oiyF+2b2FmQB3V6FOOo2oyrEi85zhrXazYX6
         vVOULOcOmSu7AnGhSVKGhv3GD8xlT3rPSrII7pOnnxNCx2h8BNrL2MbzrrAYnWQFjDbM
         70CW0+ISIVqzKcliTD4/09vzx+CHkcI9XLFTSlcapW5+f1HPdc7i/OXR8esGMUmpWR6w
         moi8nBeJcQQ00ipRGEqqCm8yV2xfQOxP93IDsnxn/Ce4jxI9xcozoIQe8BMVZClmbWe7
         Wp7mLwXaLCWrT8HZP3zFXuwnmVyc/hIBF2jazsCGnVKPZwFGA11i7j3DVh0Op0mKIwM6
         AyiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621525; x=1798226325;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4HkHZ7BMRrJoGVu41iIeWOD5g79ujNDbb5eW/622O4c=;
        b=fNqrKqZmaOyU+iIkmLAYEAHW+b0VejnvdaMwHQryXb7sZaJwaWlZuSFjcgaAKhZxxW
         +Thuvj19nbmV4fzdesBOKwvefCj8tRlh+CJtGRSkPXkhChkpbw6IJ+FsLkvxz32sjjQC
         AA2BPjOhuij3HDdbzUvWQ+A9UD4m5qGK/IST3msQNTEQFgOa7z+vJkLYSMCDkw2U/osn
         Mx/MQ3UikXAXsbAt0+QiTfYC50LS+Hzbl4Wqd+PG0AL3+CQNkVJViNEn1/7GV5UrvaVK
         Vp9G2c/DCaiROoyJyoJbkvqFFKdLjE27iQDm5fKDkiOZlSGSI+EraTsr3qqNob29nZEA
         DrOA==
X-Forwarded-Encrypted: i=1; AL+hErEjGbxO/yRpuLXBOabkxFOvBzCPkdmESdos+RDHKE9bg/Rc3D1dAkLHRFdmqqAJ51bSRa+2e+dgTkU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5UwGOcZibXJYkftAteBfXvhpnWW0csaqfmusvd9Mm1KenOXWl
	/n3RtKxotNkvDLgaWOc17usbL4ScdIAhPo27GnR5D/qGfD1pTJOSj55a/lTNlnpWr3ZayoQholo
	QQQHPLO6148ANJkpLwZMt7HLrU1wd+hpJLLLsbjlR
X-Gm-Gg: AZFdTZcY7S+FFQB1kdZdO3QVijQvsSX3ALPSFqFsqs40YB6oGIrru0LhtPNxFhfCGNJ
	rbG0QwsB+rSgr0hL9YaGrFBAdhLwCywsg6KKj4b0oZ+2Lz4D62geKSbPNXh+hc3qbyK0c7RAFyk
	ET+oup2UKjFwDUyZEtrpyzTqd3Fyg+Ti9YLzHBYH+LH5zGy2VEDKmwkzx0z0biwjFmatsCESfTW
	2ZIks+Uo5NzuEZtFonPJV0PFOhuRbzL9SameGAFgWOEQpQiJionusIZRLYMN3xLUBtjuaqpxAMT
	euH9tNk0BZ3cniSYqBY6gcGMctefAUo+aec4qwZaZPpQ8csvhh+oPepERGvXQIAw47y9w4IlQP6
	3WEkN1o/5x4dHNezrZPvNHmsdVDx4fs/Vym5M+C+d2MU/3Ewc0MLAZsXk2OjNHeUx1p/HW3LQzy
	SYa9FvKyLtWA==
X-Received: by 2002:a05:622a:a946:10b0:560:3d60:c7e3 with SMTP id
 d75a77b69052e-56050af2d2dmr96884821cf.57.1797621524316; Fri, 18 Dec 2026
 11:18:44 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:43 -0800
In-Reply-To: <20261218-vkms-all-config-v8-38-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-38-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:43 -0800
X-Gm-Features: Aa3M54rYTPEIy-myGSCU3gWD7pIfo8QG0ZIPvvsaLFpoS0cWFbhgD4nIy1XDPHI
Message-ID: <CAC0gqY6_HAMvT+ezcb+WdibqZXwBi9o5UVD6uOD8AJftL3gDTA@mail.gmail.com>
Subject: Re: [PATCH v8 38/42] drm/connector: Add a way to detach encoders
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

On Fri, Dec 18, 2026 at 19:28:27 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	/*
> +	 * The caller must hold dev->mode_config.mutex (or run before the
> +	 * device is registered, when no modeset can be in flight):
> +	 * connector->encoder is written by the atomic path under the same
> +	 * lock (drm_atomic_helper_update_legacy_modeset_state()), so these
> +	 * plain accesses are serialized against it.
> +	 */
> +	if (connector->encoder == encoder)
> +		connector->encoder = NULL;

I think we should drop this patch and keep `possible_encoders` immutable
while a connector is enabled (returning -EBUSY in ConfigFS instead).

The locking assumption here does not hold in atomic drivers: per its own
kerneldoc (`drivers/gpu/drm/drm_atomic_helper.c`),
`drm_atomic_helper_update_legacy_modeset_state()` is not serialized by
`dev->mode_config.mutex` (nonblocking commits run `commit_work` without
modeset locks). Clearing `connector->encoder = NULL` can race
`connector->encoder->crtc = NULL` and leave `encoder->crtc` and
`connector->state->best_encoder` stale.

More importantly, `drm_mode_getconnector()` (`drm_connector.c`) reads
`connector->possible_encoders` twice outside `mode_config.mutex`: first
`hweight32()` to check `out_resp->count_encoders >= encoders_count`, and
then looping `drm_connector_for_each_possible_encoder()` to `put_user()`
into userspace. Mutating `possible_encoders` at runtime lets a concurrent
attach overflow the userspace `encoders_ptr` buffer.

Requiring userspace to disable a dynamic connector, update
`possible_encoders`, and re-enable it avoids both races cleanly and lets
us drop this helper.

Thanks,
Mark
