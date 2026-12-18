Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621489;
	b=D2QaFkCfvJ2bvE0e/zLqjSAgdkoUHecM10mXdz3ktRRb+jm0xs2IpbuFT5Qbv0q6Buls
	 PAmYwqi5HhVV3VimPYI99U5caOpmETR4e1EIk12PoDuFYYYhLpQi8w4uf9ycL7ZSASrkm
	 /nGBdKXPBsAbIGlThqYOOFFIJqqEuZGviftjT52mQ/ROUL/CiX/WkvNmy0tIusdcQKdHY
	 QNInKnel88KcZ6LhhT63ir+xOtpTbTnk8GuaGRH1vhYF5k/bpZpf/r0Lccahl6P8mb4i5
	 Tc1UB8ksDUc89VR2RhyIG2S1jubvksHSLz3Wl2Ldjh8UxefTYMSUAy89vET/k1lyX4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1bFO4DlJWvQszgS9dBPnXdagYG/ma4bNwLO2ZYgOgqg=;
	b=HWDR0LBqd+LxMP1zlR13ZB8FwJ1HIAcA/EcRQXHtUWdOnXk4AmnFVFbnTY/Rhdp/oB5l
	 ZMZHsfVfNyzN3/TCNSmnwi+OZ1ORO2crfCk8vUONTbFLcr2FvzflRGwKdDemmcr5yKCUb
	 eZnaVxVAivLw0q4+snHUQIOmwaw17GIB9sJtiRva2o9LPILE5OUTlk4XpAdjs5FdRjb+o
	 4gskgFM5nIHuoyN2QFzclSWxV4gGo/DGVSXA/w1l5siTA/6VV+v4tcvFF5yCz6aC8Wi1q
	 d0Ipsa0HidFCwcG45zNk2xCzwjbeqQcCKi5+9GoktOGUreMFGIxuhLdBGYSwuCmAwSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="cTYry/OH";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76747606A33B
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76747606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cTYry/OH
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55e6cf94434so23317361cf.3
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:18:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621488; cv=none;
        d=google.com; s=arc-20260327;
        b=inYZRsEMxVmrjMBxC+BxY15tukcyT1gvf+eKIIjsvZnKaY9ot+ORDd82eT5ievNiZg
         xq4elPXharzNXi1Uv8I0/wuvU3mgTKFC/4dWWONN0EHfJ4eXtUZYLwPjLfFN+YiIrQBX
         esUhg/x+HZfN+Yj2pkVSZz3kO2FtYhs5oW6IHvby9tCdYBUuAMjuKvSMCBQEIpnJRvNf
         Y1n1nTEhblmu2EsVd04bmdmU47PMA7rVPQGwq5hyq4Z8YvriDV34U2lhoVO8Gohc0P91
         SGEzXeg9nTF0jnDap3B14qr8qFP1FItdGKg/iilDmJpkLuLBN8AwBb7qYvV3pjntWY1s
         tPXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=1bFO4DlJWvQszgS9dBPnXdagYG/ma4bNwLO2ZYgOgqg=;
        fh=ZxQDOEORMivQdDktcm9evXKH71dyoaWBP1YD89TzNCc=;
        b=skmjNsySGrmT7j+oAmq8M6JrF66sJ5u+koSBZZUYcQzMzAb/gogEA2ML6mdDWQzQ6w
         xG+Wg05YvnRRAVCCraPgNu27rSfoPdB5JK6gKZgp9xefU70N5K37kajOQ4T+zKnbftyC
         83vt20kcJaUcowRv1V/znXoqXQ5kUiaDKH77PKGqCuSQK5x8IsiSmUcX6dbtM/6M76Qt
         BQtgNP3pafqIgj1ZSGhusnCmdpggQRl9nAVHqx1vGrnfnwbqvgAYvfvdUkB2Oqgh9+Py
         je4Jjxviui5i8rHLayTg2djgncqyCzpic5XphARFmNS2UEQ7orf/jwNU7bHzOqa6s+qN
         /rcQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621488; x=1798226288; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1bFO4DlJWvQszgS9dBPnXdagYG/ma4bNwLO2ZYgOgqg=;
        b=cTYry/OHVs9EjkMFje0nf6OySFdELPhB6VOSzRYpER8OaairDDpHnHCQo9EAVapjUZ
         FVEdtLnC153qt/WiAZwMIhMugHY/Xxlt1GZnViLXXlrYvOV+kiLLFhlMq1PxY1JSPwOe
         vNeKVXetXhkbm+dcPVUSe1ENmKQCODjxy9QaNvnpCXCJj25misuMu+50NBkXAdG0ULcm
         0++TqelH2pUYsdtFf2O7BEVBUa5KlcrPwthKvc/Wi7tTIlWeClAHlI8DhYKrRiNGSMO+
         gRCdggl2cIv+QyReJIbts9R2UCykCpTfate6ACxTjRG4Xvi7jggd/qG7fTlPqSdTkE8u
         buLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621488; x=1798226288;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1bFO4DlJWvQszgS9dBPnXdagYG/ma4bNwLO2ZYgOgqg=;
        b=xulF3cGoa3GMt+BUFzH+62WhvMiXc17S0jJhwHpl9BKdV8jLNB9T1ICDuyvTrFl7gc
         e+xsS52ZGNBburCYoQ7CXWASQxGH73fZR2ZWBayKHzbCAMZHyVupGvHgPFN0lDsdJM0b
         sUCNAHciva3bERHEszSgO0gvvsBdEqM3TPho15UwmvdUe5NTquJGF8YKW6t0xMpQtIR5
         Au4l0YlnI9u/oJdOEfx1U88bmHtcciER9t99n8RPgoMeGls8cCKw9laxJWARYJDKFWcJ
         Ipv+MoJPQiSHdLzdtRk5luYjD6Csan4DMZwFolz7zSMHXbYQzzQg45mdbxQBiN7XGGgf
         wd/g==
X-Forwarded-Encrypted: i=1; AL+hErHJVQ974LBbhU49NvF2Dzj3Ie9HBzCHYAcJ747rkcN4bg0wSGgGYVCp/LaATJFbdGGDY59y5me5fyU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8N14GFAZ96ryAOneH0Ng5Ke89BmCsEJPgsfA2dkJJrLghC27k
	NBTh0j2gYzEGjvfa49CY6Qbkc82ptAwGPt4GqNuY1NqqI8MZtNluvrZeojdf7rCKr8v3hr/en7N
	qlpQyAWTlMnyQ88sIby6UISlVf1JLnGFHXVctiBoC
X-Gm-Gg: AZFdTZcThpchfpVoAPtiNSVtdT3FbEVNJ6n6ZijgRBa70ESeUVCNsAQFB5X72c3zu6V
	ryy358ujlPqJhmv+wTrMcAu3s3b3aIncIU7lnN+zgW4oxQrK6AcFk8iAfcPjzqyWqY42lyj2Lla
	tAUVfo8dTpn6/B8YE7qcfpvxTCt3nCFs3u/ds/TfB/9dIavw4NPXzuIZaJqPtxYfbpQ+QC5ylDU
	iFarOp0cj9vcBQ1a07dHwW0LpKITWgLqwQBLZn3jd6eglJ8ktX63Y6uYqHj6KwiF7olSUVeERjb
	fYfTELNhwTKjRfa9XBt83/NagEOClM2Jeh71J1j9WAuNZfqz7rebJhjLxbAFp4PJHQJMGoxRilM
	8VNywLZ58D20V8N2h6n7Gv2HhCvh9nuYLy8b32JymkbFKBHP8ndYDtadb5AX0a89EqEsr+7ONVc
	KFL2fHH864bg==
X-Received: by 2002:a05:622a:1ba6:b0:560:3641:fbd7 with SMTP id
 d75a77b69052e-56050abba69mr103719921cf.30.1797621487465; Fri, 18 Dec 2026
 11:18:07 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:06 -0800
In-Reply-To: <20261218-vkms-all-config-v8-28-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-28-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:06 -0800
X-Gm-Features: Aa3M54pplDKqDpHFZ_W6GZ4_TaxggFV2fwB1xPhgYbJeNLt_sIKGn4dOpupn4BA
Message-ID: <CAC0gqY6oVsvJHng65T5jZe14JbALWcYAjf5xUFSnu6zzpP1Ucw@mail.gmail.com>
Subject: Re: [PATCH v8 28/42] drm/vkms: Introduce back pointer to connector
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

On Fri, Dec 18, 2026 at 19:28:17 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	cfg = vkms_connector->cfg;
> +	if (cfg) {
> +		cfg = vkms_config_connector_get(cfg);
> +		scoped_guard(mutex, &cfg->config->lock)
> +			status = vkms_config_connector_get_status(cfg);
> +		vkms_config_connector_put(cfg);
>  	}

Minor point: vkms_connector already holds its own reference on `cfg` for
the connector's lifetime (dropped in vkms_connector_static_cfg_release()),
so taking an extra get/put inside detect() is redundant.

More broadly, with the snapshot-at-enable model from the cover letter,
vkms_connector can store its own `status` copy protected by
mode_config.mutex (which drm_mode_getconnector() already holds across
detect()), eliminating the need for `vkms_connector->cfg` and config->lock
here.

Thanks,
Mark
