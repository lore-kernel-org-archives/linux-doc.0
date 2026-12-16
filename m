Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414693;
	b=lvfyI12sk+TZyb95FsMJwh0HBuDOBLi2FK+cT20aDUiTz4LEat5XaNqPvJC2bfvSP6WV
	 /zPjlD/Za/MwLZ6Hc3QHR5tUazqICY67EOjzHEvlXpntM47CrvTo82j0i0htpK4A7h4Y3
	 KJ/eWWa/1/m+v9seBWKqQmAEBW1nIU7yIA+JRFerXdI+kYDTJviC0gY/ZNhYrW/wg+AxJ
	 Zhor3tKzy3uQJWe2i3ReS0KouQz010wkdIbng8By/weWdg63wdjwA5Lyc8sH6px/fNckF
	 t+YQbjEV7L9JzK2Xu7FJRoDj4Ewkj3iCz6kksaDBSUGedaKe3lz13o15Ksc6MybdoUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=1Cb9dncsdUp7tHDHdQlef2MQHBllRIMQdNwROipR9LA=;
	b=JSW/W98tFhgXxfQd7uPsqVuJHdAWsYIC5vNuvsvomYhyhJss8J8RioflCOpAHhpNeV2c
	 37xfgtgUzZBvtZCb26Q91AzKguNcN060vsKDkEW1iBT+WsTzog7MIrCqTl3vBX9OhImw0
	 iWfojhDeYfuITmQNukjurGLsr3oU/kW+Akr4MbU93kyNPZRngl/IZIriYVQBOgnr0/+e3
	 RSH8IeaMY3fYtV1/wS7BdShvv+jwgRH0xCK31NEOApHPYrK88dSw/S6hFIaDTfyLXj92i
	 C93ns7n//3ESoA/mLVdj+wGIL7QYyBiSpX93nMMGWDzsnAYtvG/muVLx0vg1qUH4oug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="G//S85Jo";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB744606A31F
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 09:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB744606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G//S85Jo
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso1299136f8f.2
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 01:51:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414691; x=1798019491; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1Cb9dncsdUp7tHDHdQlef2MQHBllRIMQdNwROipR9LA=;
        b=G//S85JohtJhkP37w4q3QDc8vgLamF4qaV9xIcHszXUgePy39ZcS+iwDLxPAbjvAaN
         qimGidj4FRYqgfjUwbNDp5kidohhRipLCgMu+8BOL/yJbKKwvYTNgDIqohOtKXbHDLgh
         dBOuduSD8QP27IAiZMj96QMyQAB4R6li6QMVkHF5/Jz3w9jTAweKsC2eHzPj0z9fG3u6
         q/UFARNkxjM1EjknxvwwH+4SU9LtgEvyrp6xp2YoqGJZT+kXQiC59AFxz5L8WdunbOvR
         pjYwkT6pZa8O400j81ba598FDFS1z+uITJmBZfdBnI8/ccit9xIidBR7VZJtH7aQmV4O
         SQpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414691; x=1798019491;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Cb9dncsdUp7tHDHdQlef2MQHBllRIMQdNwROipR9LA=;
        b=fH9yyCLm4xFqD4FEeI9PyMsjqwpjIBOlyr/uVzeovO4P5W91fz+PpOU/BNFoqsAD5g
         6TENYuGees1UqXZWzrYpfZigw1r9mAe7+nnnmjXlCXllk3WZNTNOJ7nyNHaIH6FsraZT
         ICs458Vf97QbWkIzuOirfVUPQ8LvMaXxhXmQGiWXwURpr4n6isneFDwSLJWzMdV7fm6I
         +mWN6lKLsx2LqXQnaKIZNj1nHMK5cE2BpuQKCnPLg4EGfqqg0Ho9tyR1tQAJkNoCPGyW
         ncvytWURf5KzTel2N4O7/IWQw5BsJUgQ42FuoXjA4bQz/+A6Eu5Llkhz6+1MnelhTCN/
         W6Ng==
X-Forwarded-Encrypted: i=1; AL+hErHSdCN4HY62BR3xqgvbrQm+gb/S3PHoWXZHtf0mpRSD0r2KyJ0uoUXJ+HFAkxXsmgPrQ5jKBsZWtt4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9OV3z8XmmEmNeYaFcjAQI+kk+eYb6MoaM+OOgBc5ByKErXEjj
	CFY4LmhC4NjKkvFMcKPHwJ27mCUEf7bLhESBNx2JyLRBxOwOeFH1uYLn
X-Gm-Gg: AZFdTZfphUdbqeF9HHNMaeZI4Yioxp3FmoHn78HN7OwcS6QaHmWaD7qzOHj7QHE1izo
	ELIJcqL5b8CqsGhLNwZ9c5/w9PWzLPX3YZF8ATQ7I8drxbknLN0haneaT34iOUtIu70RzdImzPU
	RSQOvaleOtmIHF4FUcNBGqGXtzcTyNAuIp1qIkuVPnxdIj/8ZuXAIu8ncSCyhXBnDK/hVzOHtUZ
	0zCnrhPi+OemLiZb8qziuiyBaD4vehRmDA7gCa47w88mQ6JkILGRSRTcpIe+406s64hdf62Zlh4
	IPfv6PeFwvTuI9YS9Khrs9padEX4N3qYH4wmVPr+l0ZOjXcp+Mjci8PXaxM/HkqzcpCP4KrQN/m
	vVzDuewFmWyzov5VtE/SZd3EgKXmawxzzvoH1IA2hHlQYKBMEoZ40RYc2xP/0V4c6geNaQoyzZo
	AiBXaM1dtFue498ZJwPvukiTl0T74pN488JFH1LXDI5Ds+fQQAemwDvR7akcdwepnUEI4coG5Yb
	Gvi4l8qTfpT8cX/Db6pAycEc59fYxqtebjlnuJNpfonuOqW+YjM2rbxJDUTgfWgPAYpJVFh4L1J
	Ab4tAqY0zd3awlPX4tPUmQuA6Nd4BQZLON4N7NGxb+HPEEuQNFMg13YsOuD+s/ql2+qNAJQBLdE
	1bDPbGKi+gQrmzpqLJd7ns/IJeAzu3inaeXdkBUS/1wI7vDbVL4rDq8E=
X-Received: by 2002:a5d:59c4:0:b0:4c4:64b0:9378 with SMTP id ffacd0b85a97d-4ea807b3f21mr2943492f8f.56.1797414691286;
        Wed, 16 Dec 2026 01:51:31 -0800 (PST)
Received: from RDEALENC-L01.ad.analog.com (24.206.116.103.netskope-rdns.com. [24.206.116.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6f9bsm4357519f8f.54.2026.12.16.01.51.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:51:30 -0800 (PST)
Date: Wed, 16 Dec 2026 09:51:25 +0000
From: Rodrigo Alencar <455.rodrigo.alencar@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
	Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>
Cc: George Mois <george.mois@analog.com>, linux-iio@vger.kernel.org, 
	linux@analog.com, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, Michael Hennerich <Michael.Hennerich@analog.com>, 
	David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH 02/11] iio: frequency: admv1355: add driver
Message-ID: <kgsr2qog5si72rlh3mbrv2jogfdtoabnoqabxoop42idqwxr4x@fceyrqr25xe2>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-2-4d025b50725c@analog.com>
 <20261214183126.d5b222dc3a747a44@analog.com>
 <rzpqwv2p2iazrhi5eawpa4blljrus4tqemdew32mz3y2zjpa5o@kmejqjqsufr4>
 <20261215113012.50ff92155b256a65@analog.com>
 <20261216004707.59454aeb@jic23-hlaptop>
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
In-Reply-To: <20261216004707.59454aeb@jic23-hlaptop>

On 16/12/26 00:47, Jonathan Cameron wrote:
> 
> > > > > +static const struct iio_chan_spec_ext_info admv1355_lo_iq_ext_info[] = {
> > > > > +	{
> > > > > +		.name = "calibphase",  
> > > > 
> > > > We already have calibbias and caliboffset so maybe this can be supported
> > > > though the "usual" mechanics? I can see Jonathan wanting at least a
> > > > second user of it though...  
> > >
> > > admv1013 also has a calibphase attr, but in a differential channel.
> > > Then, maybe I could have it documented under:
> > >
> > > 	Documentation/ABI/testing/sysfs-bus-iio-frequency  
> > 
> > Also meant that maybe it's time to move it to a normal channel attr
> > mask. Up to Jonathan though.
> 
> This one is 'natural' enough that I think that is a good idea.
> However I think we just ran out of space.
> So we'd need to add a new set of info_mask_* and the available
> counter parts.
> 
> I don't have a particularly clean solution for that.
> 
> Can either go u64 for each of them and have to bounce
> them through bitmap_from_u64() to use the iterators or
> add more unsigned longs.  I guess the first 32 lasted us
> quite a while so another 32 bits should take us through
> a few years.  After that we'll have to just add additional
> elements and have some.  So my preference is use u64 and
> have slightly more complex core code and set with BIT_ULL()
> for the upper bits.
> 
> Means each iio_chan_spec on 32 bit goes up by 32bytes, but
> no impact on 64 bit systems.
> 
> Whilst I have been assuming we'd need to do that sooner or later
> it feels a bit mean to make it Rodrigo's problem.

I would not bother. However, read_raw() and write_raw() callbacks use:

	long mask

as parameter. That would be a massive refactoring, unless new callbacks
are introduced and the old ones deprecated. Maybe that would require a
separate patch series. And I suppose it would need to be done carefully,
for instance, instead of using val and val2, I would have an "union iio_val"
to cover multiple formats in a single type, rather than having this integer
breakdown.

With all the above, that might be too much for now.

> 
> Of course, maybe I can't count and we aren't there yet.
> 
> Jonathan
> 

-- 
Kind regards,

Rodrigo Alencar
