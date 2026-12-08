Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749959;
	b=PPw+tiVNRX89gcEjUYwpimnyoH2ORFtvSeC8RSkwZXzSl64nP24MKSHaJ1f5W7aCwL8R
	 e01rN7D2ZNYYdZw8npchBYK/XlmoD2AoNVuuILLyNNlHeKKhX0hSbm6481mTh0MBQ1zW/
	 v2PP0AiG2ahk85mqNIAdudQK/8m1QPItmoEanQt8xF1R4y5EnkaTk2Dv0Au//2iB+HVj4
	 GaYC/ewvpjXS5UiMznyI57xemwWRJ6nbx/wWrj8HVAz08Fys+waeYMu3xxdCBp0AjdsJL
	 EZHwkW59M2BsAXc1xDTKhHHKeJkrNtie2O6wrbX4YKAVFzKg/NnUerddeBQEzjrllJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3XAjhM2MSJFFzMTvtR7rrKE67fw/am85UjmdJevqKnc=;
	b=gYA8BT4iMp4engwME/v5HxcNsr/+ZN7G+akJGO6pdb518xGNqJRxf/y08Jg+WLmPqzGm
	 qHjjie1v/l45ZkQ/8lINhTjZf8zrlsyaSzT2IBDhxlc+xLIcPfpKzIi83RO7BqPsF9Yyq
	 LVz3LSlClnyl91QXq77hT8GKDECFCiePtaQ9mP9GdSqD9ybvGVXyYJTkbjERMstld0ZTc
	 gT3Sq2AKV3yBXibOSm7gBhireLM+s59aeCrSsAOXsOeNbLdw6yuHW/5m/WRgF+78O/jdE
	 qv1UB2JQjNa2X7C8l3C+sF+u9AZ/YcuGSzE4amv88TNj3TkijDb272ImIge+FTIcHMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O262hTHO;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA46606A334
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 17:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BA46606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O262hTHO
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b315dd057bso778327b3.1
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 09:12:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749958; x=1797354758; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3XAjhM2MSJFFzMTvtR7rrKE67fw/am85UjmdJevqKnc=;
        b=O262hTHOmECA8DyqUhIUIl7KRlyFd4EzElIn1RdRpGIRitYGs7e0fi+NS+6KqE6/tv
         iJjzIZLpIjOoCxqq+0NgFCCQ9VU5xgsHxAOdIjq90xFb7uMFfCGO72hJEn19RkVl5F8S
         kx3EtNfIVepMdWsHYWoWgyquE8KkZhw0dmfKB9B1ZAQJpkj6aNoPmPAkCTFFeL52Qdnr
         wqYReacV6umiisrgaVgzOwMOImWbByv0NmrK+yyVlMp0J2ew41/W6AmOsrOYAXznLjyf
         GPdhiddnWRETIhkM+/MT3NM9OSScMj4/KpYukJD4OgwhEa288X0OVUoxjln0jSyd5F9U
         nFfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749958; x=1797354758;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3XAjhM2MSJFFzMTvtR7rrKE67fw/am85UjmdJevqKnc=;
        b=rEcTbRcO8O4OXtefWQSSItvugQIaP6nZVXQgFEiJ6/jhZHvmQL2m0vdgDhObnjRGPz
         viArWVUvNjhX9LXczLQqRalVHr3BrJJSp2uYcBbudnIHdBS3SfuCee7nry5MoLiTkVfV
         UukRBJRCxb7ZR9m6NMZlPE0+150VT3Hf1ravc+S76AG/8zDYl/Lfx80apSsoZ+STTsVk
         sWXa1k1H9e5vUq0FOf5D6kYTtw3ttHmQQ8fEisSEYu91XYT3lcJH6AJIbBqbwX5DiLqF
         To0Ud6t23eMDLk8OLiDyP8bzTXnU2C7drl/61VUw1Kt4wsr5g3i47kVfkDQDEIJM4Ik0
         s30A==
X-Forwarded-Encrypted: i=1; AL+hErEI+Goi3m/NdnB2+Nijwe3gv6fzs+4TpIJPJoZeFmQJGzXBxNEsV78iJwm3kjHot5R4vO226eHUmu0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPJhzXcKQRbd0rZYk3f2l71+GtNHiUkl2966PfFA34PNGSzZv3
	iSnvoHAcWf0CRdj/oYfTMktkk4xo25eIi+1BFNfs8IUBcAI6ouSoj0Pp
X-Gm-Gg: AZFdTZf3krSnQJPSkY47D0zg2K7KKF8s5yB9iN0u+cFhdCNY+cDJ6oVpnJ7FgplcuDQ
	LuP9ryfUNAZKw7wbxEEoRdVPKICpjtdKOUSRRCEnibmdPOiEl4jkFmti/SLUb3js2nINq9pR2lq
	Mcei5V4lsZtu0o8+IzMPbKPpv89n9yojlN7c/c/4rSTOxJf0PZVZd+BVKbcjI3kogLJRT2mM22m
	Lm7azR1htgDPlCgmoKyJfDJFIeoyY1wzvdnmeCTQMkNaruVv2anK5Zl8OSGZA4NqqjxOHguMU2M
	CtaxVW46Ap75ZO5VYUwpTVq/mo58edCzZTJ+WiY/gHaOVw467/nEKMInTnFRR6N79YrhHlz2UrS
	6qhmJjUXbjYjtdoFaUxqnyyEoOdUTX6vmtf1Wo8bFQFqB2TJn84HZuZz40mL+GObIhBd2ki3Qam
	53VQlklwlck8Dmq2txSOrcYcYZ1oXGi2/BkP0PbXHqljwjTxWBbynI9Gyzc/G/ExFFJ07AvduLW
	c/uTFe5wtKIX41BUwtkHTsYrUYwgvDWVT8+zP+qijWpFF2c5Swb76mmVNCSh6W4u7VZB/ekNxQW
	SU8CJbfJ6Yip/mF/Iy6bxIYxKrw8R/UzVLg9De0mcTpQsm1zngyQva55MiWbQzGAGeuCdWpJZGm
	lmxwKOrg/NrTy2vALhVSHga2JwwPltPmMdjfBL1qfJwWiA4E=
X-Received: by 2002:a05:690c:58f:b0:8a8:5c3d:903 with SMTP id 00721157ae682-8b660df8fa6mr60685977b3.62.1796749957930;
        Tue, 08 Dec 2026 09:12:37 -0800 (PST)
Received: from RDEALENC-L01.ad.analog.com (162.10.166.86.netskope-rdns.com. [162.10.166.86])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d85f8esm63093947b3.27.2026.12.08.09.12.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:12:37 -0800 (PST)
From: Rodrigo Alencar <455.rodrigo.alencar@gmail.com>
X-Google-Original-From: Rodrigo Alencar <rodrigo.alencar@analog.com>
Date: Tue, 8 Dec 2026 11:12:28 -0600
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: George Mois <george.mois@analog.com>, linux-iio@vger.kernel.org, 
	linux@analog.com, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Michael Hennerich <Michael.Hennerich@analog.com>, Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH 00/11] iio: frequency: add support for the ADMV1355
 upconverter
Message-ID: <nt3vmbqlwm7hp6ojhxnvpl7nycdn7obdyqbbosfcqweynfdxqb@mt3yckprtt4j>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <axe-4wL5EUjIg81y@ashevche-desk.local>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axe-4wL5EUjIg81y@ashevche-desk.local>

On 08/12/26 10:25, Andy Shevchenko wrote:
> On Mon, Dec 07, 2026 at 08:07:12PM -0600, Rodrigo Alencar via B4 Relay wrote:
> > The ADMV1355 is a 17.7 GHz to 55 GHz wideband microwave upconverter,
> > with baseband I/Q, complex IF and IF hybrid mixer inputs, an LO chain
> > with tunable filters and I/Q phase/offset trims, low and high band RF
> > chains with filters and attenuators, a temperature sensor, and two
> > lookup tables (LUTs) for fast switching of its settings.
> 
> Why a brand new driver?

I assume that you refer to the existing ADMV1013 driver. They don't really share
anything in common (except that they are microwave upconverters).
- SPI interface: the ADMV1013 uses 24-bit frames with a 6-bit address and 16-bit data.
The ADMV1355 uses the standard ADI SPI interface: 16-bit addresses, 8-bit registers.
- Register map: the ADMV1013 has about 10 registers. The ADMV1355 has a different map,
with NVM, LUTs, an ADC and temperature sensor, automatic LO nulling, dual RF chains,
RF filters.

> 
> > The channels follow the signal chain: the RF output (out_altvoltage0),
> > the LO input (in_altvoltage0) with I/Q children for the phase trims and
> > nulling offsets, the temperature sensor (in_temp0), and the complex IF
> > input (in_altvoltage1) with I/Q children for the IF attenuators. The
> > input is selected by the adi,input-mode property, and the IF channels
> > are left out with the baseband input. Existing ABI is used where it
> > fits: hardwaregain for the attenuators, calibphase and calibbias for
> > the LO trims, and filter_type, extended with "narrowband", for the LO
> > filters.
> > 
> > What is left custom, documented in generic terms in
> > sysfs-bus-iio-frequency-admv1355:
> > 
> > - band (low/high), on the RF output and the complex IF input: the
> >   chains overlap in frequency, so the selection cannot be derived from
> >   a frequency attribute.
> > - sideband (lower/upper), on the LO input: it depends on the IF
> >   frequency plan, unknown to the driver.
> > - calibbias_calibration, on the LO input: runs the automatic LO
> >   nulling. The temperature sensor shares its ADC, so the nulling runs
> >   again after a temperature read.
> > - filter_low_pass_raw and filter_high_pass_raw, on the RF output: the
> >   datasheet gives no cutoff frequencies for the RF filters.
> > - filter_preset and hardwaregain_preset, for the LUT entries.
> > 
> > The LUT contents and configuration are loaded through the firmware
> > upload framework, as iio:deviceX:filter_lut and
> > iio:deviceX:hardwaregain_lut. Each LUT entry is a preset: writing
> > filter_preset (0 to 63) or hardwaregain_preset (0 to 66) applies it and
> > enables the LUT, and writing -1 disables it. While a LUT is enabled,
> > the settings it controls read back the applied values, and writing them
> > returns -EBUSY, except for the RF filters, whose bypass overrides the
> > LUT until the next filter preset.
> > 
> > The LO input clock is optional, as the LO source is not always a clock
> > provider. Without it, userspace writes the LO frequency, used to set the
> > LO filters. On 32-bit platforms, the LO rate does not fit an unsigned
> > long clock rate, so the LO frequency has to be written there.
> > 
> > Documentation/iio/admv1355.rst describes all the attributes and the LUT
> > blob format. Feedback on the ABI is welcome, as I am not entirely happy
> > with it!

-- 
Kind regards,

Rodrigo Alencar
