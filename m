Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430273;
	b=08yrHQdjLXx/fYH4eLYTMoHdKSw9o5C7mFki+StRRsRk2RD6TSgO7R2lC2i2Ex8WJ9+2
	 aLLeYa14braF0VX/WNc8idjtPC0xLsqFD0lbu6RTQLd4DAJ7kprfISvtWhj4xw/7mIxTK
	 gVbnB3C78H+8k6fJHMPXuUFAZeFqnegE0PAudlUPtM8WtbG3Hn5YzWY/2OjrT00H4Bg+r
	 iTksTrYOsUnW+UOBAE0uqeb0/3hcNLGaJoQ3Xp0xOIvNIwjSr2TqUn1ScK64EEEQTUrFM
	 S2hol+W6Nq70pNZ3+G9y/A7MnHyGHyVpdicoG0LFGFeZZ14dUThB31LIJdPmMIRmw2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=eztMn3XdZkrG8WnBFXRg43TlIDI17Bf8wyhHcr+7Si4=;
	b=Ah1UQP+RKGF2me0YVV0JarRtFCgwMMPifDnP20RYbDi9e3jGSTB+3Pkwz92AP8GXLimd
	 vJeE+CaZH9PYvX6Z7vqg9OoJ5NOyI1seOKpNBF5+H/ibTOaWThPN9vKK2rgT08HTHajT4
	 y3C24uNJ0BYfniKSGZomUoVSU/a3cnwH+KrzIWdz5B3TG57lfRH3kTo7eEDXl1IT0QBLH
	 79ZmbCgMWXOY4gVT/XHkcVU/x7y8Oxo32GecN9x7FL5FghGpZQu9wSI3sJgPK3e9YWv+R
	 TbkpAC/urIerCva+8sup4uHSc24r3oj9NBwgIJuc6/CJgBuiR9yNCkzMIaWKVzc1ByA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="yhrb/6xH";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B5D4606A322
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 14:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B5D4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yhrb/6xH
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so1322570f8f.3
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 06:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797430271; x=1798035071; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eztMn3XdZkrG8WnBFXRg43TlIDI17Bf8wyhHcr+7Si4=;
        b=yhrb/6xH2xdSayyMziRg2/CnrrcbOgVOhxYe8y7hqShk+cHguTZs1NLii4R1QzPufk
         oAdc6z6HFqiw0VgPHcFRjd2PNNtbcVp9KpZEr92bFlwNBtbB3G/VOjt3LTbCE84S3CDg
         zIH1lqADiGBiiMOPJsEe80Pj7eXn2axF+Vy9+wKgwKvOL4nkg7HGJpmOPTS9uLM1Dwrf
         H3fPQaOrivDW0JfUb6Fapm0yxhrtWF2zwwSCyDfvhsdknJ2SU2kAidorcGxPy0jMBr2h
         MTHbH87Jf44wpLtBvyoRDTIRuQbFgY7u5JRzKwsA2IisFGn8z/J4okrTe13+XI3Ye3wm
         2t5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430271; x=1798035071;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eztMn3XdZkrG8WnBFXRg43TlIDI17Bf8wyhHcr+7Si4=;
        b=KbZVUr5pBpqHy4gA+wNVuVo2w2sVr3wqhKeAyWcA0ohGlcsgSQSgGp1S9izEwcp8BF
         2brBJlg7oZH+34Hvm00syKU+NPula+8kLOqFgl4Z8L1PP9/BOCpEOWq70DUb6LmN3tVo
         x5+uBVy1W+hQUmI8rZxOAGDFw4PmeyuKZedWWMqXI7pUQvJzCd78iL9fADH5BaI+KJLr
         FHRkXWhAp+tSAVSodRH5lRU/ex8mTwP/Rp8V3lol43Mp+kQzdJ+uf07tHw+5wA2nUQA3
         DSo78vVyiSCmxQG7mczTvW/zWnw0HyftQ/8TPD0tWWqQrQhEE230Ux8Qj4r73ihDSL7d
         dhEw==
X-Forwarded-Encrypted: i=1; AL+hErGIxvIBiU/vzmHBBU+Q5/x8VgOeWKilCPYchN/NdjqiGDWPplHxi6MP839Of82gAdrpt+aZRq7xkto=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1isFFnFr5rep8OaVCDFOdgZWUCvoECZ2GGukKr2rG1QNz/l1B
	Kg+foc9sZusCtYXxyD/445TIil0vZPGhpl+I4f7fMAAkkaseJV4Zvm9Y
X-Gm-Gg: AZFdTZctIUI0tqQBdJKAAM04AKMtCaS73+ujtnJwbYq//7QwjDSaXrSm6rRTnmuRueM
	EQfr9FPT+MmGU1kI+fdYx8/2jr/0bqO5CBTQ73J1Y7Zf7F2Pbn5jjT4w9xX6rLxOdPxST/v5SEL
	FdXHMaY73A+xg4HAL90p8creOode6OnDyN6eAWNI3oikbADXrhTgLqGgdOWn1ADf2vkhITC2DF5
	Ywd7qU/yQHvEdu8uhH3vC08aOzmPz7V3T1ylRM+lIwh2Y3O6aITeJcHZBD0g7lo3k5M6Me88s3p
	JRT4buleR+3N6K4cQGwGI6CKnYGNAY4ciY+fsuJUT3B3iU7TycmkeO/PbrGpF9+w3v0lgWqfp/4
	4SrAywlpcp3goYRNjVz9nGj33mzQVkNPBW9nJCz6oNnPTwo0/IXPPHt8K4XU+OHy1hToyJRN0F2
	MKmlNrLULC0g5F53FQQvFK6CXnJ4JvaaSLqWIpOO0E96d+qjg8iwbPSgfCo+2mzC/ofDUimTP4A
	O9iVUZVIc6KeH2zpzuWJZdJmCMX/Y5fYuimyNmWGdLRkKE99szY6K05IzpmapNonxq7Ne3cET44
	G8iwA3ZFLQblENoOr2G/h5wsPCLQMN9ESO+r5uvSDVXU/5WnUDpnzeRUpvcYYr3bkpiCA9xjuEn
	w3U4Y1C3sCFNs90Dl0cuaZyoUmgiTG74rtgvr4Mu+pJkcqG4IIBkn/XI=
X-Received: by 2002:a05:6000:2c08:b0:4eb:3bdb:4421 with SMTP id ffacd0b85a97d-4eb3bdb4606mr1725250f8f.39.1797430271374;
        Wed, 16 Dec 2026 06:11:11 -0800 (PST)
Received: from RDEALENC-L01.ad.analog.com (24.206.116.131.netskope-rdns.com. [24.206.116.131])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm6117945f8f.40.2026.12.16.06.11.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:11:10 -0800 (PST)
Date: Wed, 16 Dec 2026 14:11:05 +0000
From: Rodrigo Alencar <455.rodrigo.alencar@gmail.com>
To: Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>
Cc: Jonathan Cameron <jic23@kernel.org>, 
	George Mois <george.mois@analog.com>, linux-iio@vger.kernel.org, linux@analog.com, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH 02/11] iio: frequency: admv1355: add driver
Message-ID: <xp4oxvrr4cqw3oclphzvjlhnttk6nrrehx6wbylxkenoxr6mkv@fl4fnsk2hggs>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-2-4d025b50725c@analog.com>
 <20261214183126.d5b222dc3a747a44@analog.com>
 <rzpqwv2p2iazrhi5eawpa4blljrus4tqemdew32mz3y2zjpa5o@kmejqjqsufr4>
 <20261215113012.50ff92155b256a65@analog.com>
 <20261216004707.59454aeb@jic23-hlaptop>
 <kgsr2qog5si72rlh3mbrv2jogfdtoabnoqabxoop42idqwxr4x@fceyrqr25xe2>
 <j2bo5hshije7vm3pom5xnipo3u2u63cswfqk3mqs4dhjdiboxm@jx42aya3puir>
 <20261216134814.48df5f564e1c8178@analog.com>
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
In-Reply-To: <20261216134814.48df5f564e1c8178@analog.com>

On 16/12/26 13:48, Nuno Sá wrote:
> On Wed, 16 Dec 2026 12:59:12 +0000, Rodrigo Alencar wrote:
> > On 16/12/26 09:51, Rodrigo Alencar wrote:
> > > On 16/12/26 00:47, Jonathan Cameron wrote:
> > > > 
> > > > > > > > +static const struct iio_chan_spec_ext_info admv1355_lo_iq_ext_info[] = {
> > > > > > > > +	{
> > > > > > > > +		.name = "calibphase",  
> > > > > > > 
> > > > > > > We already have calibbias and caliboffset so maybe this can be supported
> > > > > > > though the "usual" mechanics? I can see Jonathan wanting at least a
> > > > > > > second user of it though...  
> > > > > >
> > > > > > admv1013 also has a calibphase attr, but in a differential channel.
> > > > > > Then, maybe I could have it documented under:
> > > > > >
> > > > > > 	Documentation/ABI/testing/sysfs-bus-iio-frequency  
> > > > > 
> > > > > Also meant that maybe it's time to move it to a normal channel attr
> > > > > mask. Up to Jonathan though.
> > > > 
> > > > This one is 'natural' enough that I think that is a good idea.
> > > > However I think we just ran out of space.
> > > > So we'd need to add a new set of info_mask_* and the available
> > > > counter parts.
> > > > 
> > > > I don't have a particularly clean solution for that.
> > > > 
> > > > Can either go u64 for each of them and have to bounce
> > > > them through bitmap_from_u64() to use the iterators or
> > > > add more unsigned longs.  I guess the first 32 lasted us
> > > > quite a while so another 32 bits should take us through
> > > > a few years.  After that we'll have to just add additional
> > > > elements and have some.  So my preference is use u64 and
> > > > have slightly more complex core code and set with BIT_ULL()
> > > > for the upper bits.
> > > > 
> > > > Means each iio_chan_spec on 32 bit goes up by 32bytes, but
> > > > no impact on 64 bit systems.
> > > > 
> > > > Whilst I have been assuming we'd need to do that sooner or later
> > > > it feels a bit mean to make it Rodrigo's problem.
> > > 
> > > I would not bother. However, read_raw() and write_raw() callbacks use:
> > > 
> > > 	long mask
> > > 
> > > as parameter. That would be a massive refactoring, unless new callbacks
> > > are introduced and the old ones deprecated. Maybe that would require a
> > > separate patch series. And I suppose it would need to be done carefully,
> > > for instance, instead of using val and val2, I would have an "union iio_val"
> > > to cover multiple formats in a single type, rather than having this integer
> > > breakdown.
> > > 
> > > With all the above, that might be too much for now.
> >
> > You can ignore my overthinking.
> 
> Which led to my own overthinking in the previous reply :). long info is
> not really an issue

That’s true; I led you into an error, just as I myself was led into error
by the parameter name.

> 
> >
> > I could not help but give it a thought. I suppose that the following scales
> > better:
> >
> > /*
> >  * struct that covers both standard and extended attrs
> >  * (we dont need read/write func pointers for each attr)
> >  */
> > struct iio_chan_attr_info {
> > 	const char *name; // NULL for standard IIO_CHAN_INFO_* attr, not NULL for ext_info 
> > 	unsigned int id; // IIO_CHAN_INFO_* could go beyond 64, or ext_info private value
> 
> If I'm not missing nothing the above could be a bit tricky. We would
> need to make sure ext_info private value to not clash with typical INFO
> stuff. Or do you mean having combined_attr_info making the distinction?
> If so, not sure it's much better than the dedicated callbacks for
> ext_info attrs.

In fact, 'name' would indicate if it is an extend attr or not.
That might not look nice indeed.

> > 	unsigned int format; // write format, e.g. IIO_VAL_INT, IIO_VAL_INT_PLUS_MICRO, IIO_VAL_DECIMAL64_PICO, ...
> > 	enum iio_shared_by shared;
> > 	enum iio_available_type; // IIO_AVAIL_* (include IIO_AVAIL_NONE = 0 to skip available attr)
> > };
> >
> > struct iio_chan_spec {
> > 	/* ... */
> > 	union {
> > 	        const struct iio_chan_attr_info *attr_info; // new pointer     
> > 	        const struct iio_chan_spec_ext_info *ext_info;
> > 	}
> > 	/* ... */
> > 	unsigned int combined_attr_info:1; // choose between attr_info or ext_info
> > };
> >
> > union iio_val {
> > 	s64 integer64;
> > 	s64 decimal64;
> > 	struct {
> > 		s32 integer;
> > 		s32 fract;
> > 	};
> > 	struct {
> > 		s32 numerator;
> > 		s32 denominator;
> > 	} fractional;
> > 	struct {
> > 		s32 numerator;
> > 		s32 exponent;
> > 	} fractional_log2;
> > 	char character;
> > };
> 
> I do like the above union. But this is kind of a big refactor that is
> not strictly needed for having >= 32 masks so not sure if it should
> depend on it.

You're right, I only went into it because I told myself new read/write
callbacks were needed. =(

That makes Jonathan's proposal the easiest option forward to support
>= 32 masks.

> - Nuno Sá
> 
> >
> > struct iio_info {
> > 	/* ... */
> > 	int (*read_chan_attr)(struct iio_dev *indio_dev,
> > 			      struct iio_chan_spec const *chan,
> > 			      struct iio_chan_attr_info const *info,
> > 			      union iio_val *val);
> >         int (*read_chan_attr_avail)(struct iio_dev *indio_dev,
> > 				    struct iio_chan_spec const *chan,
> > 				    struct iio_chan_attr_info const *info,
> > 				    const union iio_val **vals,
> > 				    size_t *length);
> > 	int (*write_chan_attr)(struct iio_dev *indio_dev,
> > 			       struct iio_chan_spec const *chan,
> > 			       struct iio_chan_attr_info const *info,
> > 			       union iio_val const *val);
> > 	/* ... */
> > };
> >
> > There are trade-offs involved, but all of that should cover every attribute
> > we may have at the moment, plus, it works as an extension without driver
> > refactoring.

-- 
Kind regards,

Rodrigo Alencar
