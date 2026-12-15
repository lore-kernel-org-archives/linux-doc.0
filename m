Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328648;
	b=aRbiqEtg6+FZf8oOMOZmtyFcAV3ty5L2FT5vIRz1gsNCFjLa9wtDU1moFQJXu9RkOHOu
	 bbFCdZR4DsrWt71c6tKEDlRRKI8Y88XZ1cbPqb06Ty5dGhOiarD6Rz+CKZFLcAODqHWXl
	 nJgQQuaA6QejbSP/5ax0FpqUMl9BpKq/8K2Bvy5+s9VR7q0CQzHpx8/RJpw+vyK55J2C3
	 txOgZ0jFdStkpbmZ+1FMlZ0Jfg/pJx6tl6rJr6jt/u2BDJDj46CfaILaQRQiPd6HZ45/Y
	 c2Mi772oI7PvfyRd4VYM2LOmj9HobtlTNWYR/8JfEvyzC4MwxwocJGWeynZEnvL1tZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PKCe/dlbKVLH6hPFVkt0x6SXk4Cb91QPCGlUswRvwsU=;
	b=vJ3ISPGVDpuuzJ4gW38pXBvLwYe+sEtaU89ss118qwJnNmPMuj7lkNLnXevkkANgwHWl
	 sl8dYN5UMNMk8MLiCFJnaxrno5bjadw8k5gKt7lrTvlA9SBvAgB6KGVlTro4fcKjwJbkz
	 riOvnfxbNyGRkqV9R0WQPzg0B0rogS2WXy0AqEnLpd6HKjawCyDiMbjyREXS4R2Dm/Fo5
	 yQCrIOhzL5NldtTZ5mcfMH7MGCJHX/YgN6sfhdyUVmOX7KmYTwkK0DCUola4IYz7yZUoN
	 cnPBbGD98Mm5RKFXeCvaB7rEm+oV4YNM+VvCesUXqGjvXhrqyG16Ce9KzCaUaXqWtOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c764v3Uf;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68D56606A33A
	for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 09:57:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68D56606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c764v3Uf
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so5881745e9.1
        for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 01:57:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797328647; x=1797933447; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PKCe/dlbKVLH6hPFVkt0x6SXk4Cb91QPCGlUswRvwsU=;
        b=c764v3Uf2F1Jtq9FIcqtruqfNEciCCzqcRfxZkqFqVuwwKeKnh1W81smPWPEe+bCtX
         UadqZjS67quM42PegvoZEHC5WZybMVMyhBQJaFoC/FGO8MW7z2BK0A1fiLn9otGlHq6n
         ckxC/fZVgzKcfeH7H3EuG18H3++++DXJ2obI1Jeo1IGS0c/3vOCkUSSne3aeJ62LzM7u
         LzaUSKsVLdl0r87OQy6VgdYyUoksZRYs3Lsb25+XEsGJdFdP/Mr3V3qxO7cY37O8Nxxb
         rrQ41Iu7hfBOiGXAw9UKwXugLTsL/UUoByxcwot/TiT3PK0FX5qILBo34zZ/w8575j2B
         bd4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797328647; x=1797933447;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PKCe/dlbKVLH6hPFVkt0x6SXk4Cb91QPCGlUswRvwsU=;
        b=BCoAYoxvEtOGweOSq8IJRlh1uhmPaphjnadWVAbJ5BWSO0mzI5jAzlKMljXqOlx0Hu
         YU4eNTmFNCDw4anTNQrG8uY4JS62YzN0RrLy47dfb0t+rwOx16+wMeMyV/6f/jLPi/M0
         xGAuwwX3IHSAoSgltGezoGniEHhESTs+s50IrYDfr4a+DOl3juRYAOAvMfpBhch/qSLn
         0B8PjJ7ZGt3Gf3VyPnRVu02lpV6w8HBPXrof+zokJRkFW1doTfnPMswPcSe0gMPmKTjc
         jKot/0jDupOf763+VqVBX3BacCQw7u2NC3qNOhlUTjF1aTeT3+nM6wuUYegvsb2EPkx4
         01+g==
X-Forwarded-Encrypted: i=1; AL+hErGIT6CcqNlQXgVsCJtP4tY/7TkqnVWX/MaePCOsoH2pUCq1VWKGE4aXFs4JLyjtLiQpfc0D7FLM5e8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8eHVD1IVV+v1zppc0/MQDuJyo2wB3w2b7PfsDBlvGmy1V3NEGa
	v8oEl/1sb96kXMuea443rxyKkPAO8utMY/qdmDyDscK29INkBP20ptvw
X-Gm-Gg: AZFdTZfA4cfRJVHdKuDvPTGJ9qbH3f16araHicbKgMuF+8LpA7FoXesVjMQOJeVs1yL
	DF7IulHqDAgxwk/Rs5nXUc15AdBJtH7MKVhpo6/X0SoP2q1Gi/Dt2Lo8AVJ4D5cqpLcZeccYiNC
	7UWv1k9s9Ndhv2EGNHzEmQCiJa1XHoMt2o28gu++UJImRvSLjAMw25iPkXjUH4HiHtf2OvuSUtG
	rSkFWzcR8edj0PJNXl3R/pjIT9qAHzxO0syRnks1cEAV6BMW2kcTBqUe7L2VCFIFbf7JNsmufWi
	YhHva2HCOuNSWoXONyKGl2MkLxk+qmMIOrJyIxvlnK37BbDfX4A6Y5hdV/XF+25pKCZHYA/8zaE
	I+9RIBjWMNyCVXmfDeCXUDKDMqexAzTIf5hxnJBnOmLEXBDWA4kDVIIXjRjDgcWgnYr7ZFq0mf9
	O2QV/8dES8sw9shrjTjCmWLYxElPO+tKofUQg/9Icya6p65H5HGnrYeDJVDxVqgV6f9MTVGZpfk
	Hm8qrxvr6WAb+X0SdX0TA/6G/wxgARAPpLrNM0DhBzdhs14rY7Gg6MtyqQIrTZQIH0sY9yqpi50
	VtDHMHeJPKYUyzZ19lCChLsZh4nxW6M1BXtv0hfeDMAwuPeYadzz6zl1bXSwPQ/NKiZizzsPS3r
	TbIfAww+0ndTrGJ4OroZuZjuYzEvOXbmBDxCSmBKTHukt+IwhzKU=
X-Received: by 2002:a05:600c:858b:b0:4bc:38f2:7015 with SMTP id 5b1f17b1804b1-4bc38f2711fmr116968555e9.4.1797328646758;
        Tue, 15 Dec 2026 01:57:26 -0800 (PST)
Received: from RDEALENC-L01.ad.analog.com (24.206.116.103.netskope-rdns.com. [24.206.116.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f1a0c06sm2305533f8f.46.2026.12.15.01.57.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:57:26 -0800 (PST)
From: Rodrigo Alencar <455.rodrigo.alencar@gmail.com>
X-Google-Original-From: Rodrigo Alencar <rodrigo.alencar@analog.com>
Date: Tue, 15 Dec 2026 09:57:16 +0000
To: Jonathan Cameron <jic23@kernel.org>, 
	Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org>
Cc: George Mois <george.mois@analog.com>, linux-iio@vger.kernel.org, 
	linux@analog.com, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH 02/11] iio: frequency: admv1355: add driver
Message-ID: <ficwz2iu46rb3l24rdzblb65q2rt67yh6ntlaa5mtu6qecnaes@e4llbdsga7yg>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-2-4d025b50725c@analog.com>
 <20261214042325.3af02a1e@jic23-hlaptop>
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
In-Reply-To: <20261214042325.3af02a1e@jic23-hlaptop>

On 14/12/26 04:23, Jonathan Cameron wrote:
> On Mon, 07 Dec 2026 20:07:14 -0600
> Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org> wrote:
> 
> > From: Rodrigo Alencar <rodrigo.alencar@analog.com>
> > 
> > Add support for the Analog Devices ADMV1355, a 17.7 GHz to 55 GHz
> > wideband microwave upconverter.

...

> > +#define ADMV1355_LO_IQ_CHAN(_idx, _mod) {				\
> > +	.type = IIO_ALTVOLTAGE,						\
> > +	.indexed = 1,							\
> > +	.modified = 1,							\
> > +	.channel = 0,							\
> > +	.channel2 = _mod,						\
> > +	.address = _idx,						\
> > +	.info_mask_separate = BIT(IIO_CHAN_INFO_CALIBBIAS),		\
> > +	.info_mask_separate_available = BIT(IIO_CHAN_INFO_CALIBBIAS),	\
> > +	.ext_info = admv1355_lo_iq_ext_info,				\
> > +	.parent = &admv1355_channels[ADMV1355_CHAN_LO],			\
> > +}
> > +
> > +#define ADMV1355_IF_IQ_CHAN(_idx, _mod) {				\
> > +	.type = IIO_ALTVOLTAGE,						\
> > +	.indexed = 1,							\
> > +	.modified = 1,							\
> > +	.channel = 1,							\
> > +	.channel2 = _mod,						\
> > +	.address = _idx,						\
> > +	.info_mask_separate = BIT(IIO_CHAN_INFO_HARDWAREGAIN),		\
> > +	.info_mask_separate_available = BIT(IIO_CHAN_INFO_HARDWAREGAIN),\
> > +	.parent = &admv1355_channels[ADMV1355_CHAN_IF_COMPLEX],		\
> > +}
> > +
> > +static const struct iio_chan_spec admv1355_channels[] = {
> > +	[ADMV1355_CHAN_RF] = {
> > +		.type = IIO_ALTVOLTAGE,
> > +		.indexed = 1,
> > +		.output = 1,
> > +		.channel = 0,
> > +		.address = ADMV1355_CHAN_RF,
> > +		.info_mask_separate = BIT(IIO_CHAN_INFO_HARDWAREGAIN),
> 
> It's a voltage channel, so why is hardwaregain appropriate rather than
> scale?

there's no raw value for scale to convert, and the attenuators are configured in dB,
which changes the RF signal itself, as in hmc425a, ad8366 and admfm2000. 
 
> > +		.info_mask_separate_available = BIT(IIO_CHAN_INFO_HARDWAREGAIN),
> > +		.ext_info = admv1355_rf_ext_info,
> > +	},
> > +	[ADMV1355_CHAN_LO] = {
> > +		.type = IIO_ALTVOLTAGE,
> > +		.indexed = 1,
> > +		.channel = 0,
> > +		.address = ADMV1355_CHAN_LO,
> > +		.info_mask_separate = BIT(IIO_CHAN_INFO_FREQUENCY),
> > +		.ext_info = admv1355_lo_ext_info,
> 
> So this is the control if we have no clock?

For frequency, yes. It also configures filter_type and sideband. Other LO control
can be found in the child channels.

> > +	},
> > +	[ADMV1355_CHAN_LO_I] = ADMV1355_LO_IQ_CHAN(ADMV1355_CHAN_LO_I, IIO_MOD_I),
> > +	[ADMV1355_CHAN_LO_Q] = ADMV1355_LO_IQ_CHAN(ADMV1355_CHAN_LO_Q, IIO_MOD_Q),
> > +	[ADMV1355_CHAN_IF_COMPLEX] = {
> > +		.type = IIO_ALTVOLTAGE,
> > +		.indexed = 1,
> > +		.channel = 1,
> > +		.address = ADMV1355_CHAN_IF_COMPLEX,
> > +		.ext_info = admv1355_if_complex_ext_info,
> > +	},
> > +	[ADMV1355_CHAN_IF_I] = ADMV1355_IF_IQ_CHAN(ADMV1355_CHAN_IF_I, IIO_MOD_I),
> > +	[ADMV1355_CHAN_IF_Q] = ADMV1355_IF_IQ_CHAN(ADMV1355_CHAN_IF_Q, IIO_MOD_Q),
> > +};

...

-- 
Kind regards,

Rodrigo Alencar
