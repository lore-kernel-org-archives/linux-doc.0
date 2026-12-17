Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797548044;
	b=3+BJ6JTHfS0av2DBb+w2Du2IAIiwF3G0/E98OuDrdG04HrVrB6M/ajkIVyjXWKRFdkWC
	 SuIXdAO4PXQpA0f0ALD/SvnOkIuFeJsbnWXRH7d50nnQq0gPmtD/TDTorv50eaiTa0CUM
	 5GW/j1F41IlCtco6epzOSzi0Xz4U9ECV8pimDANB55z9/2CYq2sQArr6ynC39r4lxoLfr
	 OgYhgBrequ6GMgqKZPQAatKgguaxSSwxzUaw4CVpX+msIqJjYLcSnJ8NDxCRdT+bAHYKA
	 JJZ4iIGZ793jC+J5uHwBpeK12ljLN+WzpkNIuLFLhEKZHmZG7h1WzFaa/nIAc37E3yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+VNUoEuQxCmYCAwyZxmU5zWLk/dWD5+AF/H6VTW5xao=;
	b=0iulxNZaCnsFlzTXGXbD0Rk3q1N/ek5D0AW0PntkMp5Gj33d6GZGIimWIF0MpCWgaPwi
	 xxmE32k7jkUT7clsbhg7ez4xJ3DR73+W0Luxn+Kbc8E07EIXgdZ7eO/UJ+pX2mcTfPe2F
	 DJqGOA13LtjnqXGxeqjD2+ipUTnFh4XwVVGWHMmxSrXjavqHmXXd6dQHrkLhIy1tRkRO/
	 ntYtZ6em8v8Yn2IqtAy+JLNdJOoiq1hyj3ZZAksW4kTuEEO1cLdQEMch+SRE92uMU9UnR
	 QREBknu6kT05u/IyjWH6UP90mQzeg2xuQMffU8jy01qrywTFn8ndcS/1rA20HI+4+OQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=MogvpL07;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7FA5606A331
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 22:54:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7FA5606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=MogvpL07
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso1484161a12.1
        for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 14:54:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548042; cv=none;
        d=google.com; s=arc-20260327;
        b=obznJPh6P2rawPEDI5I1WJQJovkYw5VFRS1jqGdy3a88BmnofkZrpNYV+B119YZ5fM
         zNRzPKyoBcMFX9YxuT/iiDer6Z0egl5LDoqzQn34yTTJVXNITyjuaoXQU8psRG4w6e1+
         3PeZJpTYWHI3FUyb1bChsXqVBOAJDhY1SX0mKJKIHool4XAxW9hV3PFcaLywVEOia3n9
         OqJjygvgrd7zw+do2YY8usNr2ZNiWhqaDDDBoN/YW/dJup5tCcffHu4s8J6kJKoLzvYD
         apBA6FmfcC3dHnP5M6ClDjrA7gVojl/+jTSCMbtYrgPRxLWs/EaKbXEZ/qt+hlMrwnAB
         nQRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=+VNUoEuQxCmYCAwyZxmU5zWLk/dWD5+AF/H6VTW5xao=;
        fh=NBQTBCl0VOUHX/Tr6rzLVbz+fpC8/TAWsMeh4Oiy+iU=;
        b=KC3atGsu1kIoS7YGA8UNeXQQT+ccfzKUatnH3ePSnuMFKjJrrbhZAW11D1SlrFSRy6
         TXA1P48mGY1LCa0WLlY0+dHaeZnpR/n0pZpfVPx5IVLfbbjRMdtzC7G+DZSjE9i24zQ2
         6FpXtUg5e9MTdBGZeiq9aHdEsxMBIbS3f54KpQuoiBkDB1BQkGM6ylpdOJFVqwXVwQuS
         HvQfDg0anW04/ijfK9ghUlXyuFjjPylyVtWq7PVpwzxzuY/RgNV3EFPZ6ZCqHsziOA4I
         ui5Ts06YbbMblZiw5r4jV0RYJX/oJzS4JpDtOHt2W136zZK5xXfXetqVXppD+7tlr6mZ
         9eIA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797548042; x=1798152842; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+VNUoEuQxCmYCAwyZxmU5zWLk/dWD5+AF/H6VTW5xao=;
        b=MogvpL07pnwXrKZFsH/KPgrHADCFei7Z6oskC8/TQbdcHBb1XZ1Vn72MHycqr/BgT7
         1GworE+8d/bujoZgzGjAHI0/uwn1WX6CO39yihFZP4JQy1k3S14TKK3VHiLYNZSb6+z5
         PW0HfM1uKF1KY4uq+qjBc5i5wPVGUQPHzGDzE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548042; x=1798152842;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+VNUoEuQxCmYCAwyZxmU5zWLk/dWD5+AF/H6VTW5xao=;
        b=kg3Ouyld50FnSY6fWtH3nmulv8o/NWzSvcCti5kcnx2o+z6YdSkO+mw2rV6ZOA5IRO
         wuxG70kqMWpjdwX9Z4k6YQR/AaC6pupDwQe9+YpH0i/3vo3dwwICzIG/IYIx+FbkZMSq
         /o2peNeBXVGBbHEm8izKZ27YnfIGxsIAQAir+9AVIQEazN044lLz1AMGsCcEZ6HOYbwi
         8gwS/GBACqWd9FmQkt5InpDQwOJXTAGjAZBSbN5CSJ6xsqUPHsAwJSlI90w04X4TFUGN
         WJentrRcUqjJfni3DSsyllaq6SNBUgraTGZZsXKCz+ym4mY+o5T2G+TCwl2E1cOoAyfF
         MzHA==
X-Forwarded-Encrypted: i=1; AL+hErE4q4OqDSXqFJrKeQi3s34YPBvjCPFbKdD9SCP+j8k2hbaYPzVDnLLYbTCU1V5m16ummc2gOreJYnY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXzdiyZ9pmfUxgFGouTjOFXoTki7g0vwY3PJsaIqEqDkm5W/ZF
	iFKRrbk4eGULy93Q+sGq00Fp9kIRDp+vveORwrT/2lvM3K1XXXAdVu+kbelNJ+ZnVLHlP/fAufd
	1cUtb9UAXSc8XxbtoDFXgIf29D2D/FqmYYMHUwOAv
X-Gm-Gg: AZFdTZeN/JYdVkBZFTEVeJrESGLsrbnsFzN9Kmk1WgD9XWrF1ma+Hq1nhHEzHltGKC9
	sCBE9x5Ydh6kKCt3jfDnNpzoZxF58ruGWoILrEDtK5jKWI3HNJDsUAEaVoppZfWVYC2/GLh3JLl
	yryyXp3AYXExAYbjloNt+bv7cEK7XQ1Hfoo24OHUPOl8q3SizhT0UEWAr1e0OsKPtPgW39PNvT4
	/ITVUDS9T8DihYqJgEpSvHWmZm/Jl8mTVFxCSDp16nO/ri4qUqtGGkcVWwnrY4X7CSEzbnRd3Jm
	DXYFY5q8FNEvEY0nEoaoL/NfnzZCK658Fgt2b1jq5CSHaOr5cxtF1DTdfAJ22/jK120vVfTALub
	9F160Wy5o1Q1yT1fmQR8hIpW64QTu/KmKmv9OclWGwhBBVQuZSe/aOVCJxbfH7Ugje3PIOtj0cL
	jOWvHqyW4JcFC5i1h/
X-Received: by 2002:a05:6402:5d3:b0:6c8:6d97:e61a with SMTP id
 4fb4d7f45d1cf-6cb35865dc3mr1940942a12.8.1797548042178; Thu, 17 Dec 2026
 14:54:02 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 17:54:00 -0500
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 10:38:23 -0600
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261113130858.RFC.v2.3.I4a691041bb6d31e5ab2fde8cd4139ca72ee72c5b@changeid>
References: <20261113210918.356261-1-dianders@chromium.org> <20261113130858.RFC.v2.3.I4a691041bb6d31e5ab2fde8cd4139ca72ee72c5b@changeid>
From: Simon Glass <sjg@chromium.org>
Date: Thu, 17 Dec 2026 17:54:00 -0500
X-Gm-Features: Aa3M54rsxst6spubQHi0zkA_Ha-CfT9SmtXXzZI__pBEVzQEfAswRG5sNYCPRpc
Message-ID: <CAFLszTjL_RkAgyWjn0MuCkpERKsz4r_UCwh82aQ4x2WOpMbLmQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 3/5] kbuild: fit: Add opt-in FIT_FACTOR_DTBS
 support using fdtfactor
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
	Alice Ryhl <aliceryhl@google.com>, Jonathan Corbet <corbet@lwn.net>, 
	Josh Poimboeuf <jpoimboe@kernel.org>, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
	Manuel Ebner <manuelebnerli@mailbox.org>, Marco Elver <elver@google.com>, 
	Mark Rutland <mark.rutland@arm.com>, Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, 
	"Peter Zijlstra (Intel)" <peterz@infradead.org>, Randy Dunlap <rdunlap@infradead.org>, Rong Xu <xur@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org, 
	workflows@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:
> kbuild: fit: Add opt-in FIT_FACTOR_DTBS support using fdtfactor
>
> When packaging many board DTBs from the same SoC family into a FIT
> image, full per-board `.dtb` blobs duplicate the vast majority of the
> SoC and board-family device tree across every FDT node in `/images`.
> Because each FDT blob in a FIT image is compressed independently,
> standard per-node compression cannot deduplicate those repeated common
> nodes across boards. Factoring the common nodes into a shared base DTB
> and small per-board `.dtbo` overlays yields substantial space savings
> (for example, reducing the 47 LZ4-compressed `sc7180-trogdor` DTBs from
> 1.71 MB to 213 KB, an 87.5% reduction). In addition, some bootloaders
> (such as the Pixel 10 bootloader) specifically require a shared base DTB
> plus per-board `.dtbo` overlays rather than monolithic per-board DTBs.
>
> Add opt-in support for factoring the DTBs inside a compiled FIT image
> into shared base DTBs and per-board overlays using `fdtfactor` (from the
> upstream `dtc` project [1]) when `FIT_FACTOR_DTBS=1` is passed to make:
>
> - When `FIT_FACTOR_DTBS` is set, pass `-@ -L` to `dtc` for the DTBs
>   included in the FIT image so they retain `/__symbols__` and
>   `/__local_fixups__` metadata needed for factoring.
> - Run `$(FDTFACTOR) $(FDTFACTOR_ARGS) -F $@` (with `FDTFACTOR_ARGS`
>   defaulting to `--strip-local-fixups`) at the end of `cmd_fit` when
>   `FIT_FACTOR_DTBS` is set. `fdtfactor` transparently handles both
>   uncompressed and compressed (e.g. `gzip`, `lz4`, `xz`) FDT image nodes
>   inside the FIT.
>
> Because `fdtfactor` is a Python tool that depends on `pylibfdt` (similar
> to `scripts/make_fit.py` itself) and Kbuild does not build `pylibfdt`
> from `scripts/dtc/`, `fdtfactor` (along with a matching `pylibfdt`) is
> an optional external host dependency documented in
> `Documentation/process/changes.rst` and
> `Documentation/kbuild/kbuild.rst`.
>
> [1] https://lore.kernel.org/r/20261101220224.1436242-1-dianders@chromium.org
>
> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>
>  Documentation/kbuild/kbuild.rst   | 14 ++++++++++++++
>  Documentation/process/changes.rst | 10 ++++++++++
>  arch/arm64/Makefile               |  2 +-
>  scripts/Makefile.dtbs             |  8 ++++++++
>  scripts/Makefile.lib              |  7 ++++++-
>  5 files changed, 39 insertions(+), 2 deletions(-)

Reviewed-by: Simon Glass <sjg@chromium.org>
