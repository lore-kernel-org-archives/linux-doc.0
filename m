Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797548055;
	b=4gbmLCMc/QdDCnLjmR4X/fiBLRBVGkZWCvq2yuYU482312dJIVHk5X+vb/ljn6eQWPUe
	 rBxlF/BV/yU8b6aMHBcs6zh0+cbVCjdnJdgfOI8Q2KELeh306kcyi7wthCy57uIsDlxxV
	 tp0RqKbL7ZmSEX9fDxWPEdbXKIfDoP8a3apVVqalBg1XPmkshFPHoGRWF1krQcJ2QeZb+
	 vhZMg+jn48tIYD7bTcYnGK/o8r6UcJZzgLOJ+6GkhlE5vY4utpvB+cEH7lKqT5Ns/wGmm
	 JFldQlktSac5qBzYScpsyUX3kF00TpnIc+c/kqMMuOKFOdaWqDLXyc2wg9Pt8Ndo5Kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Vf5ilQtCEfGCKktnFGUc1lwFyJC8IhbDi/cGu1sSCEQ=;
	b=D/IYr2pFXEmYa4uMcg/PQYVGjxBi+l1fQLFxJNMv3qNUvRmDAkl05N5M2/vWdPuDmGhT
	 BiCXVkSoVQwBCWe3dIXracazLJleNGdnqecQGLmi/3ny5GjJXSMm1TsX/sJL6pJM7n1yc
	 KqjlNJbxzVhVDDf0hgETYavITK4Z8JS0QyT0A3IUXDpjGoP3WBTSupJ92FAMfBL6nG29S
	 Wi4zGtuoASOCTjdeDoxkidcJBWqvrx2e3S1yN0zSVHnODcATwC8OnfRwVcv12Gq5chFgz
	 naOvHllL1OzopOr0d0dg/nkdZ8bsBy3ife76DCtIundyoE7qAH/815hD7DsK8RMEuog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=kzALZpww;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E82AE606A336
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 22:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E82AE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=kzALZpww
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6c7f70dd51aso1832968a12.3
        for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 14:54:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548053; cv=none;
        d=google.com; s=arc-20260327;
        b=pCALXU0aLov879JOQZob1VsRC5mW+8L8U/WAPJ7Hi2a3sCbfUx66ZRKOS6cyvaOT/V
         W3vLAVPEjFpyTRouvyJlOVbmt4ocR+YTlBgoc67j5LZaKisxrFB0V7E/q/IyF6W2h3A7
         GnFekpSHSsR1fiuZwMkQPU9kvB7dYVoKyYQN4KMfBjO1+Q7O198bEFMvyGyeylJdqHoJ
         VKDnVIePlmKEi7wLzC1UUiUlztno6HLEy7KTjHVZqrfA4E1Eugi5dQ5dkaJEClxeWZsh
         yPnUD+DiL8atXIAFfdgVIHY+hwc/33K1vpiQCfZGWGQ+CHkKqo5vLn9bqx3ddeBQsOPq
         cq8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=Vf5ilQtCEfGCKktnFGUc1lwFyJC8IhbDi/cGu1sSCEQ=;
        fh=r154Chm8Ce63elYATExMirf/r+6StSVtWRyeta+fDcQ=;
        b=G7pEoSAvfEWpWDuUo01XJi5y4I4U376bJvebS+A8of93dvo61aBODKePz8dSLz+tYG
         2lwD3oFjlOFqdfueSHF7Yhk/Xe8T2uASFOaIRifPxXiactRmomifbwgz8sSNFV0fJLAV
         XDvUzfjYZ0THXU7Mi9xZcN5HVIM6Y1dhWtXPaJ37O9rQaUtZarV3ekQacOX700qFp4lo
         3OxiDUEajwZNPdL4c9HWwSwjtqWyxxpNIbq1ESyXjHF2q92hY9v3jzsMLBrsB3leaaMn
         UzAheLP69rkpLzdTV9kjN0zbx86h/HICYE4KMTRnlS4j1Kn98Kz6RiV3C4rm6QZEOIoq
         Fwnw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797548053; x=1798152853; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Vf5ilQtCEfGCKktnFGUc1lwFyJC8IhbDi/cGu1sSCEQ=;
        b=kzALZpwwX2igAdhmegk95uU/kbEZK4jB+c+aHgu6eBW/EgD5CHFZ82oZQK1yEeSiBw
         /k+WLySBsVXw+EUCWzm1wUWMqehXlGEQKL2OwbgzkQf5UF65EKldg561mWi41ozitFJj
         WW76zoAbUjR44NECFYB03nK2y96bwsn/L/nQ0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548053; x=1798152853;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Vf5ilQtCEfGCKktnFGUc1lwFyJC8IhbDi/cGu1sSCEQ=;
        b=pgCJ4i63A6Wx1Iyo2vfuge5ftkCr++kwGjTL/mnhBq0cjY1KMlmt5tuFkJbfWOMkgT
         Qtc4XgVwy6+MN5VoklJUkx3YMO2EJBsMcqAXv7Qft7ipGf9clsH22tugHAcKcB7KsJyV
         ET5vxgEPSokKeLhyh9b5I7LktaKLOCkP8LZm9GCH24AHidT0/gzGT3qV9z4BnG9WOwx7
         MiVbnV701RhbEFsS+zZMVNN6/yX/+yRCCb2LP1DXJxVyKWkoxq0+H299WyraUqLzfpq8
         oQmTv9i2Vmzy/vzuwIjAkuXYCBMx6nhD8Qdvbka/g0FCTss9pNl88X48ZIvtekQI2oaF
         /l4w==
X-Forwarded-Encrypted: i=1; AL+hErFNyJrH58C1WrqiTV/fPjDxo5vqCHQJVBp/wLnOzOUsvgDM/34xKYqn/GThhA1P9/eqIqKc5EJwOng=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZ0ITQjYrB72/CzFT0sRZewXmfDlqg/uye4c0U6b+ezn37xbOw
	n19sGSCiccCySdzfh1Ed18y6+oHmi3NqSgsX3/7Ue0CAaQPrrOwnJz0Z6iK+F9LH0vFQaMHwQ4F
	xQbIViSPVXSpvDr+v29nfMsAPpgYO3s8OSstZLHYp
X-Gm-Gg: AZFdTZfDbQ9TmbFVtm1knZe0WXAm9fMpZMvrA9sorwns2qJdROzGWQvtKBQD0n1CxRS
	JDaOFA79vbVxpENsJeh9Fq503m/VUkq2iepEgd14YU6h5qP5E4dw1iqqn9vNWIwRfIDoIYr+dHI
	s/9e5gbeUly8F6LY592OgFTv763gaYG9+AIpz4TsgcRWOu72CXcEtmpT5gZLuJaI8qF/EmwIFXI
	fsYjTYCohOxiWqqPUsd9WbC8QHg9OqEIDJY+6V/Zv1EVqGORJNDDqRub58xIW4Qr6wYL6Esu6zi
	bSYemv+ZxJdV6zR6OZ2Db/K3dZplKOzT66K4hhudOdCqAbgz6Rf5EQ+ObwT5P4mHJewycKY0AT8
	jM//i3iy/fOClUH+c3KdN84FYGfNksKUL1yekC1wpusDTDGcOIzCms1MQFr2GbLwaJ1mcy6DrS5
	1Ucw97vgi96xM0hfOjQw==
X-Received: by 2002:a05:6402:cd8d:20b0:6bd:304b:8cbe with SMTP id
 4fb4d7f45d1cf-6cb35389f83mr1511266a12.22.1797548053191; Thu, 17 Dec 2026
 14:54:13 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 14:54:12 -0800
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 10:38:21 -0600
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261113130858.RFC.v2.1.Ic9a4337a7740a76d78fb68d3763d36a35a3231a0@changeid>
References: <20261113210918.356261-1-dianders@chromium.org> <20261113130858.RFC.v2.1.Ic9a4337a7740a76d78fb68d3763d36a35a3231a0@changeid>
From: Simon Glass <sjg@chromium.org>
Date: Thu, 17 Dec 2026 14:54:11 -0800
X-Gm-Features: Aa3M54pJZCC0ag0hyH4iy9iVosEW507lPr8ue9MK0YEuFj0Kc-FnAlynzA6OmNU
Message-ID: <CAFLszThFiowUkcT+oxF_jjMVYcEhjBWqqea1YspBaGAQi42Pjw@mail.gmail.com>
Subject: Re: [RFC PATCH v2 1/5] kbuild: fit: Document FIT_COMPRESSION and FIT_DECOMPOSE_DTBS
To: dianders@chromium.org
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Julius Werner <jwerner@chromium.org>, Michal Simek <michal.simek@amd.com>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Will Deacon <will@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org, 
	Saravana Kannan <saravanak@kernel.org>, Brian Norris <briannorris@chromium.org>, 
	David Sterba <dsterba@suse.com>, Jonathan Corbet <corbet@lwn.net>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Manuel Ebner <manuelebnerli@mailbox.org>, 
	Mark Rutland <mark.rutland@arm.com>, Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, 
	Nick Terrell <terrelln@fb.com>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:
> kbuild: fit: Document FIT_COMPRESSION and FIT_DECOMPOSE_DTBS
>
> `FIT_COMPRESSION` and `FIT_DECOMPOSE_DTBS` can be passed on the `make`
> command line when building `image.fit` (see `cmd_fit` in
> `scripts/Makefile.lib`), but neither variable was documented in
> `Documentation/kbuild/kbuild.rst` or mentioned in
> `arch/arm64/Makefile`'s `make help` output.
>
> Document both variables before adding new FIT Kbuild variables.
>
> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>
>  Documentation/kbuild/kbuild.rst | 12 ++++++++++++
>  arch/arm64/Makefile             |  1 +
>  2 files changed, 13 insertions(+)

Reviewed-by: Simon Glass <sjg@chromium.org>
