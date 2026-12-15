Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327989;
	b=X42Az1zUgj0ZHbeum/bZuZkS9q6SxeGzRaPfHmUz9BZ1qrcrzRNlffiyiYqpyvcPgvBo
	 ainSSBjVYVm47h1k2Ewy2HM9J4510pFzFQX9rm/yyT3/w0YioKP2s1fE9B8/KGEUe/Vw/
	 Gr3XcMp1utPmYdS/tVur0FskKsbEZdGgeoDG+WbvQalTYqB8SVPntti3Px6F3gFhCk2rB
	 LPrQBub9eFEAdo5TDm7ImOqEDy9ibKVJjmn1bv2j4ANi0MwomOuHfTJX9VHpjHzC0ONu+
	 6/8+G8N7+H05dAYsy03XRFyicllSKsDCVl6biH6nWOj+SIxv4fIGxLVuHU/iI/x2ScA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Mk8hq5C3KBbAcTCyRv2cS0t2d/fgDvRLdm2nubiIbAE=;
	b=qhtL9MxfZ6Oimgfo9J0cS+oG/Zq5I6K6KQmk/StCxyYlPXKj/Qq2nCfDs4XS3yInHjF4
	 jCp2u0EJFSxxp9eQkWJ6FgtQjsabMNDu34J5W0t6QaeWRE+kgv/kVqSYu+h6IK9FRTz+p
	 t3oZClaTIwKhj8k01Z/cwKMFSFaWdnK6PFC6DVxDywZelN9H/n6zXnfsPpsAvvJ4WhDop
	 5NI/bwPrbChGpKoYYrkJPXVBBUksx8pzUn8lnqDNtIbQJJEu85IuxS+2SFCTnh/Waj26u
	 AkAxMPUoHhkeiC60mOHBzyO4TUpVf2frbah5nFMP0B94qf2XUqN0DA1qZqfUhE746ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phROsmS3;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6E37606A326
	for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 09:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6E37606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phROsmS3
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-491971ac844so399181f8f.2
        for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 01:46:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797327987; x=1797932787; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mk8hq5C3KBbAcTCyRv2cS0t2d/fgDvRLdm2nubiIbAE=;
        b=phROsmS3sjK2tnPtDioFlmr24KyqNb/FrWq686XeJNkx3TFkHbCfQkYXwTVNM/SXci
         SSs5Wjdb5v2CS+wu6Ow6gSqbieG3qaAVA+iYFw0nh6ig+NAYkHZK1No1CKzCm0eYsTYu
         jNSc0ODPWjOECZ6TW0jfnMLGfShQbntvCYXGfIaIRElon+OkLGfqnGLVMPvEIJ9GEuK9
         Pcj8DIONzoVAJGRczdduqB4hxtzxVZdR9/0TvfPyctKWC8PSjBimaORRrkW9lzjBuagq
         5hbwDkw0Cs+T5ZQzu0SBIfxNoM3ISuJXrn6iXfR1TSc3YAk9d+Yb+wffu/Dq8mtH0oyz
         1/5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797327987; x=1797932787;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Mk8hq5C3KBbAcTCyRv2cS0t2d/fgDvRLdm2nubiIbAE=;
        b=KtCnOzhx1GTzgna+94DE/OoetoGK46+NopNCiBLyfGHGxFj2nPMhddZOselyQ0W1aX
         KbLYBUTXSYZVStWEiYKPE3zVuLcoNXe2g9EdCEdJpsG5iIOZkKoE+5NSUIDlmW8kq7Ms
         a13hExDA+nFd73ebibQ07xAFeo3zwoDOjm//WpYn2r7rhND909vJ6LRsOPeYVEpsCrZ6
         5GhuikpY1oOWFB8WX8JBPeTmaoFkZCKGRI4JpIwkFSrWxzr/CgeWPTr9nVR8xYoY5IfY
         VIRi9BSdO9VScgGDh+WCHzy8ZlRW6nygOsybGvCLE3npQbjARybQM3TZ/ErQUpPzubEy
         MZfA==
X-Forwarded-Encrypted: i=1; AL+hErENILwsX6fXDzj+1aM4ymbOyzo7nik2DA49Ad277CK3liUsX12Rj4LRgCw2anHOQ/3gVr9Ufw6im1E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfEoJ3lXaXEnNY01IFFb2aQSh3J7QS4bRznZyN90A6LTtuOr4c
	fGiJCFBDrFs167JRza1i8uSTxSAXtXC1JcAEU0dgTLJNoFSqmAra5YHV
X-Gm-Gg: AZFdTZeN9JNyzzbYgrrqQJYJdbqpy6RSThAepGOkXTrekue1kEQM+hF64ySgTC16ToW
	UAit5pofbMb+RcZyIiCZhGDj7g/xtifioGa5wiLiy7zcfvoo8nFYI8+lLBK72MSuguc1f94GG71
	REDRTG9fiyNHHM1ofXQkrDoPKfo8bmqJNeM/3qbNZO2ITRZeiTo/T2Gyv8N1aRkw4mfnIyNoshZ
	27ORUlAX/hLuSjRQd/SbmdwgHevMTxobRadhYcAP3dpynRRfGBrkXf8h2xmq9fnrnzM3cQwh8QB
	t/FWgMU59Wx8K+IpqNKfKtBRZ8QjTJqv054f94kuXhd0rn7zuDYzncQfqsuzTSXZSgBgBvrG0l1
	liLvt6xoEYgQ2pU2KOrtuNF2PfSLAKfnnybGydcvI2xsgZPiRqxTBFWBdov45d3m7HJfwMt/TP8
	gIk0r9CqS99LjIE2HtoHMVbQtqo1Hv3jI+8rzm1KjYz5VpxB15Hvup9TOtuhklPXcKrthNQl2Wn
	Y7LL5fvc8vcUuaDYTWFfGYAbg39hAEYsENB+LnBZvhPg6mSIOyP4ydT1v/mWN83gpGGE99AxvJf
	sZi85NNDI7AQql2CizNlN10DV/HaVeZd2Q+0a19E/GWipsJRMHwaX8VDmE6PZxdWJukkrBjBsuW
	QbKv+s6xt3Te2SFlH51I1DyDDYmZR1kLbeeVhRLabPQn+R+BtZCs=
X-Received: by 2002:a05:6000:420d:b0:4e2:9ee6:1124 with SMTP id ffacd0b85a97d-4e5572ea5a3mr17570505f8f.2.1797327986656;
        Tue, 15 Dec 2026 01:46:26 -0800 (PST)
Received: from RDEALENC-L01.ad.analog.com (24.206.116.103.netskope-rdns.com. [24.206.116.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2462176f8f.15.2026.12.15.01.46.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:46:26 -0800 (PST)
From: Rodrigo Alencar <455.rodrigo.alencar@gmail.com>
X-Google-Original-From: Rodrigo Alencar <rodrigo.alencar@analog.com>
Date: Tue, 15 Dec 2026 09:46:20 +0000
To: Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>
Cc: George Mois <george.mois@analog.com>, linux-iio@vger.kernel.org, 
	linux@analog.com, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, Michael Hennerich <Michael.Hennerich@analog.com>, 
	Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH 02/11] iio: frequency: admv1355: add driver
Message-ID: <rzpqwv2p2iazrhi5eawpa4blljrus4tqemdew32mz3y2zjpa5o@kmejqjqsufr4>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-2-4d025b50725c@analog.com>
 <20261214183126.d5b222dc3a747a44@analog.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261214183126.d5b222dc3a747a44@analog.com>

On 14/12/26 18:31, Nuno Sá wrote:
> On Mon, 07 Dec 2026 20:07:14 -0600, Rodrigo Alencar via B4 Relay wrote:
> > From: Rodrigo Alencar <rodrigo.alencar@analog.com>
> >
> > Add support for the Analog Devices ADMV1355, a 17.7 GHz to 55 GHz
> > wideband microwave upconverter.

...

> > +static const struct iio_enum admv1355_if_band_enum = {
> > +	.items = admv1355_bands,
> > +	.num_items = ARRAY_SIZE(admv1355_bands),
> > +	.get = admv1355_get_if_band,
> > +	.set = admv1355_set_if_band,
> > +};
> 
> I think Jonathan already mentioned this. IIUC, input mode is DT. So
> maybe lets not expose an interface if we can't handle it.

Yes, IF channels are not exposed, setting num_channels in probe makes
sure of that.

...

> > +static const struct iio_chan_spec_ext_info admv1355_rf_ext_info[] = {
> > +	IIO_ENUM("band", IIO_SEPARATE, &admv1355_rf_band_enum),
> > +	IIO_ENUM_AVAILABLE("band", IIO_SEPARATE, &admv1355_rf_band_enum),
> > +	{ }
> > +};
> > +
> > +static const struct iio_chan_spec_ext_info admv1355_if_complex_ext_info[] = {
> > +	IIO_ENUM("band", IIO_SEPARATE, &admv1355_if_band_enum),
> > +	IIO_ENUM_AVAILABLE("band", IIO_SEPARATE, &admv1355_if_band_enum),
> > +	{ }
> > +};
> > +
> > +static const struct iio_chan_spec_ext_info admv1355_lo_ext_info[] = {
> > +	IIO_ENUM("sideband", IIO_SEPARATE, &admv1355_sideband_enum),
> > +	IIO_ENUM_AVAILABLE("sideband", IIO_SEPARATE, &admv1355_sideband_enum),
> > +	{ }
> > +};
> > +
> > +static const struct iio_chan_spec_ext_info admv1355_lo_iq_ext_info[] = {
> > +	{
> > +		.name = "calibphase",
> 
> We already have calibbias and caliboffset so maybe this can be supported
> though the "usual" mechanics? I can see Jonathan wanting at least a
> second user of it though...

admv1013 also has a calibphase attr, but in a differential channel.
Then, maybe I could have it documented under:

	Documentation/ABI/testing/sysfs-bus-iio-frequency
 
> > +		.shared = IIO_SEPARATE,
> > +		.read = admv1355_read_calibphase,
> > +		.write = admv1355_write_calibphase,
> > +	},
> > +	{ }
> > +};
> > +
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
> 
> So with this parent relationship we have:
> 
> in_altvoltage0 and in_altvoltage0_i|q? If so what does the .parent adds
> when compared to just defining the channels to be on the same index
> (being one modified and the others not). Genuine question as I still
> need to get myself up to speed on the parent work you did and what I
> mention (yes, it's an hack) is what I have been doing to express the
> same ABI.

Well, a channel that has a parent can be considered a non-physical sub-channel,
so they influence its parent channel in different ways (e.g. composition,
mode or profile related). in_altvoltage0_i|q are separate channels on their
own, but not exposed externally in the part. Indeed, the modifier with the same index
helps to create a relation between them. Adding a parent makes that explicit.
The existance of parent attr may assist userspace tools to create a
hierarchical/tree representation of the composed channels. The real result is
ABI reuse, where a sub-channel attribute would influence the parent channel
behavior.

> 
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

> > +
> > +static int admv1355_write_lo_rate(struct admv1355_state *st, s64 rate)
> > +{
> > +	int ret;
> > +
> > +	if (rate < 0 || !admv1355_lo_rate_valid(rate))
> > +		return -EINVAL;
> > +
> > +	guard(mutex)(&st->lock);
> > +
> > +	/* With an LO input clock, the frequency follows its rate */
> > +	if (st->lo_clk)
> > +		return -EBUSY;
> 
> Is this also something we know during probe no? So maybe we can just
> tweak the mask and don't expose it at all.

the read operation is still exposed, so the attr would not go away.

> > +
> > +	ret = admv1355_set_lo_filters(st, rate);
> > +	if (ret)
> > +		return ret;
> > +
> > +	st->lo_rate = rate;
> > +
> > +	return 0;
> > +}
> 
> ...
> 
> > +
> > +static int admv1355_probe(struct spi_device *spi)
> > +{
> > +	struct device *dev = &spi->dev;
> > +	struct admv1355_state *st;
> > +	struct iio_dev *indio_dev;
> > +	unsigned long rate;
> > +	struct clk *clk;
> > +	int ret;
> > +
> > +	indio_dev = devm_iio_device_alloc(dev, sizeof(*st));
> > +	if (!indio_dev)
> > +		return -ENOMEM;
> > +
> > +	st = iio_priv(indio_dev);
> > +	st->spi = spi;
> > +	st->half_duplex = spi->mode & SPI_3WIRE ||
> > +			  spi->controller->flags & SPI_CONTROLLER_HALF_DUPLEX;
> > +
> > +	ret = admv1355_get_chip_addr(st);
> > +	if (ret)
> > +		return ret;
> > +
> > +	ret = admv1355_get_input_mode(st);
> > +	if (ret)
> > +		return ret;
> > +
> > +	ret = devm_mutex_init(dev, &st->lock);
> > +	if (ret)
> > +		return ret;
> > +
> > +	st->regmap = devm_regmap_init(dev, NULL, st, &admv1355_regmap_config);
> > +	if (IS_ERR(st->regmap))
> > +		return dev_err_probe(dev, PTR_ERR(st->regmap),
> > +				     "failed to init regmap\n");
> > +
> > +	/* All logic inputs must stay low until the supplies are stable */
> > +	st->reset_gpio = devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_HIGH);
> > +	if (IS_ERR(st->reset_gpio))
> > +		return dev_err_probe(dev, PTR_ERR(st->reset_gpio),
> > +				     "failed to get reset GPIO\n");
> > +
> 
> If nothing changed, reset has been the preferred way for the above.
> 
> > +	st->enable_gpio = devm_gpiod_get_optional(dev, "enable", GPIOD_OUT_LOW);
> > +	if (IS_ERR(st->enable_gpio))
> > +		return dev_err_probe(dev, PTR_ERR(st->enable_gpio),
> > +				     "failed to get enable GPIO\n");
> > +
> > +	ret = devm_regulator_bulk_get_enable(dev,
> > +					     ARRAY_SIZE(admv1355_supply_names),
> > +					     admv1355_supply_names);
> > +	if (ret)
> > +		return dev_err_probe(dev, ret, "failed to enable regulators\n");
> > +
> > +	ret = devm_add_action_or_reset(dev, admv1355_power_off, st);
> > +	if (ret)
> > +		return ret;
> > +
> > +	clk = devm_clk_get_optional_enabled(dev, "lo-input");
> > +	if (IS_ERR(clk))
> > +		return dev_err_probe(dev, PTR_ERR(clk),
> > +				     "failed to get LO input clock\n");
> > +
> > +	if (clk) {
> > +		/* The LO input rates do not fit in an unsigned long */
> > +		if (!IS_ENABLED(CONFIG_64BIT))
> > +			return dev_err_probe(dev, -EOPNOTSUPP,
> > +					     "LO input clock not supported on 32-bit platforms\n");
> 
> The above is really annoying. Not sure if the clock folks have any
> intention of having it fixed (We already proposed options in the past
> with no feedback). Anyways, we could just make it config dependency. I
> understand 64bit is only needed if the above clock is used but the above
> is also not neat.
> 
> Bah, up to you.
> 
> - Nuno Sá

I agree. Not much to say here. The result from the above is that 32-bit systems
can still include this driver, which is desirable for my testings.

> > +
> > +		rate = clk_get_rate(clk);
> > +		if (!admv1355_lo_rate_valid(rate))
> > +			return dev_err_probe(dev, -EINVAL,
> > +					     "LO input rate %lu Hz out of range\n",
> > +					     rate);
> > +
> > +		st->lo_rate = rate;
> > +		st->lo_clk = true;
> > +	}
> > +
> > +	/* Release reset, then wait for the digital logic to settle (t3) */
> > +	gpiod_set_value_cansleep(st->reset_gpio, 0);
> > +	fsleep(1);
> > +
> > +	ret = admv1355_setup(st);
> > +	if (ret)
> > +		return dev_err_probe(dev, ret, "failed to set up device\n");
> > +
> > +	/* The RF circuits are enabled only after the initialization (t16) */
> > +	gpiod_set_value_cansleep(st->enable_gpio, 1);
> > +
> > +	if (clk) {
> > +		st->nb.notifier_call = admv1355_lo_clk_notifier;
> > +		ret = devm_clk_notifier_register(dev, clk, &st->nb);
> > +		if (ret)
> > +			return dev_err_probe(dev, ret,
> > +					     "failed to register clock notifier\n");
> > +	}
> > +
> > +	indio_dev->name = "admv1355";
> > +	indio_dev->info = &admv1355_info;
> > +	indio_dev->channels = admv1355_channels;
> > +	/* The baseband input bypasses the IF signal chain */
> > +	if (st->input_mode == ADMV1355_INPUT_BASEBAND)
> > +		indio_dev->num_channels = ADMV1355_CHAN_IF_COMPLEX;

here, IF channels are ignored for when input mode is baseband.

> > +	else
> > +		indio_dev->num_channels = ARRAY_SIZE(admv1355_channels);
> > +
> > +	return devm_iio_device_register(dev, indio_dev);
> > +}

Thanks for review. I would also appreciate comments on the custom ABI!

-- 
Kind regards,

Rodrigo Alencar
