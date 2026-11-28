Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795890172;
	b=gJhTP6qmjmgHDImBxPhc1vxlT97Wfn1y/24r2KPYfYiFAOuLb0AdE7ec1s7yw/SvjClH
	 jpNJjbgI0aolbRIxiohugQgzYQmt8ubrYaia5qri2tng/6Vjyc5uTlfti4GDU0Hn4miwC
	 R08otJouCsksKjn4viEefdEQfoQZlpJudOX5L+lo9E8I/1WenFh8Vt3VDh66GgoAo+0CV
	 ZuMiiEST60J8Kzy+3d6ijBEWe5TOTTd/AHvxzUNIu5K9GA+J3xz+VEoinF+UstuGPn+fb
	 Ekh67xdMo4e75mS0yIh/c0nAFjC+ztX2u0zYi+XCqQ58EWXxZq2e0K1oNaRsyD1lDnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795890172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=GewxSseQFxX2ua2oMn+xv7RIH0WTAoO3BcD1a5gffko=;
	b=VXblsiWfTYYd8a1MIvV6g5cC1ZdqVTglm4SNHTp5UqSgxgJKepVk/rrQ/znNl5I9fWQL
	 oeBjDBNb53IfCW5AooUIT4uYJFlm2I0TfcVt9UnLdXvnmHCJOnN8VLYlbiY1YehkT/boV
	 Oni2Z2xoL21gL5liNWFJITNJEr+3kpmZNZAuLyohSWHUkF6bKlo+Gpurcs5YhXbcWiCob
	 FO7dydSFVWnYogAzJdOQ41A85Pm4/+9056kHJOGLx/hiND8aK4Ic39BfSGKB05vJ2UrQM
	 RDDgKA9pgx9cgWDFM7kVFJAYSu1KlWYMqUkGfCg9Ry9AdSVCkYInnXmeXIrwieMRxpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=p6JJu+kj;
	arc=none smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF23606A330
	for <linux-doc@vger.kernel.org>; Sat, 28 Nov 2026 18:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDF23606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=p6JJu+kj
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-675617e81f9so10395708d50.3
        for <linux-doc@vger.kernel.org>; Sat, 28 Nov 2026 10:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795890171; x=1796494971; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GewxSseQFxX2ua2oMn+xv7RIH0WTAoO3BcD1a5gffko=;
        b=p6JJu+kjasLp7oK173u5ZC9ejwvcE9EM9ciUiHzj8r1GRBOwEND7xOXdmkiXc38sgA
         9vCXyLbyNSdWfH8xGbAWhqStfu436IRCw2tDasGnObWtTy5WUYtPBJ9ebSQtqNyG4Kzn
         0wmQzZhMdmxEBAowAWj3LBnUBi52aIFvI22ts=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890171; x=1796494971;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GewxSseQFxX2ua2oMn+xv7RIH0WTAoO3BcD1a5gffko=;
        b=RH0Twqmg+yJNqVLfvHqzwk2HRi1DGcS/WYzFYxKqf+yI4GKoCfwl1lZJB1wR0PwDwn
         tahX+gBW4GKoxLNsEcMwyKNa1c3mzdKjNktuMQlICY/rladV1Y6tjG3mS75efMk5zKv2
         8CNDCY1yJ8enXjKF8dqcm8CLnN4eKO+4aHOV4vilF8z890B1PgoI2p0awdisnwQPDLxo
         67XHITf72hgLXm8d4DoXesxqV/rd5pTQEGv6jIGZOzeygTZNYZPKskDFnD+6KcC9xbCJ
         2r0qzA6/oNIQWNY8VY3eReLcoBgLngrUI8W4abH9TRBuysdepDbVFwRdlfBO2JxvkHqG
         W/kA==
X-Forwarded-Encrypted: i=1; AL+hErHdsMiTDu0XDc83Cvf8eE/YbwaD/aVnXPzYkn21OFxrZA3SJPAxCwPw/sR3fnoMBV5tgqLMoqXy38o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/bw7XEudcd+Qpzyoxmhkm9J2A+H8LxzLrRBwkBjJKziM9nNjvT
	oJ3xJkgLmyAd30wZ7YnsYlrZj/GESoFH5Du7WgMMksBRuXQ5dITEex4+vSnJ0s2g4ds=
X-Gm-Gg: AZFdTZfL7sWBOz+yfwK7ZoOATsecz1mllt28Nr6k8CXbsdQtXnvDnSb2qfuMh0UhSpc
	PTSSceskJw28nOwXUgx3S5+ZNplkzcVq4atXb8PJYf1jPt0XD34ogTkpLiREdjgS02FpDF8q4Mw
	5CKxi+573s2nUUZ7RWF9Fv+rKIu2Vjn0OKLf4Phcd98Lvc06o6+/feX3ST+KkTSiYYRvLeaCKLP
	Q1ey8K+mFKi18xwgknUeUqNcs3L+YKgw7NxgqdwC4V6YYXuoGGQJQEimPTD67yBPlvaovtLCbK8
	Bm0KcQOGBbwNPZFZmpLPBlA4Rlrpduf7jNM5XBCpz8RgVAQ0HqsAa3/PspfzFEccNyWS2rhBV7+
	8OnpOStLBsFc5wne54ohqH+hUt3QyqFtbu3pFzb0QZC69kqbB89kgAy0U7lMLj/ViV9b5/5+r91
	Rqj1iJe6qQ13z4wfviGqvODyQwzvOnCTvPX9SRiHNgtCiC1SCgE8wozhpLlc8RxXEAYpVY2ca+M
	/wG4B4ECy2MJjZImQUItSSKDBQlfVQ2t/vISGdub3m+E27zIfou4gZNLFX6w5oIqLraSusZTDc+
	TOKaHzdMsxYkTGvU8mwui4hwsfg+0nESNF4CJcm20ZNGljqj1S2Lkyt1EUFli5waNaIr6bvEsf9
	ijelWi29EpOKvblrlH/+xzidvKiuhgiHK2q/p/B5qmfckuDiWMKPY0nBs2asRt7ir5DFdgK/8NL
	1JAE1MfccbNASjFK62ny9PTeePF/H+oEj2H7sW8mOpr3AP3SwINtaKnOMSidoO2HGXC75MnmI11
	eTLiECMjJCHYTuVhWF44GI=
X-Received: by 2002:a05:690e:d5b:b0:67d:be3c:959b with SMTP id 956f58d0204a3-67df44405b4mr9993593d50.70.1795890170939;
        Sat, 28 Nov 2026 10:22:50 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33a1cddsm13017612d50.18.2026.11.28.10.22.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:22:49 -0800 (PST)
Date: Sat, 28 Nov 2026 10:22:48 -0800
From: Chris Down <chris@chrisdown.name>
To: Marco Elver <elver@google.com>
Cc: Alexander Potapenko <glider@google.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Andrew Morton <akpm@linux-foundation.org>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
	kasan-dev@googlegroups.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH] kfence: Allow selecting static keys mode at boot
In-Reply-To: <CANpmjNNwaeFmVxfPsvdVSc33_DoF_Gcz9DpjGWf6PLD_GZwAyw@mail.gmail.com>
References: <auA7FdubFEDVPB7v@chrisdown.name>
	<CANpmjNMunLgXHRqXgW3LnniCX50CLbLYsE3DpY7h=cuvu2vSkA@mail.gmail.com>
	<20261114150201.d428c3847d573be1@chrisdown.name>
	<CANpmjNNwaeFmVxfPsvdVSc33_DoF_Gcz9DpjGWf6PLD_GZwAyw@mail.gmail.com>
Message-ID: <awsb-F0cUJ5fIP2V@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Marco,

Marco Elver writes:
>While eventual deletion would be my preference, what you say here
>doesn't make sense. "One kernel across the fleet" does not necessitate
>deleting this Kconfig option from the upstream kernel. You control
>your .config, and the Kconfig option is default-off nor is anyone
>forced to enable it.

Sorry, I think I wasn't clear, I wasn't suggesting that we delete it
upstream :-) My point was that we want one kernel across the fleet, and
turning the option off in our own config gets us there.

>An intermediate step would be to e.g. not make
>CONFIG_KFENCE_STATIC_KEYS selectable on certain architectures where we
>are sure it causes more problems (global IPIs on systems with 100s of
>CPUs) than performance improvements. We could do that for x86, and I'd
>Ack that right away.

Sounds good to me. I'll send a v2 which does that for x86 and leaves the
other architectures alone.

Thanks!

Chris
