Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251706;
	b=Dw1kIA0SyPx8c0c4ZBJBugHHQBKHKw55LvnOhu2qP43Pl42594c+08OHpQ75oq4oQ3bN
	 cgql3RlWG50AL2OZHVdN5kfCjrR3MeGEulRluD1ST0uDHdy3POtcScnCoGdQsUt5jmMCi
	 d2rK5Gtof9Y28faeypuJquVbRHNqUeMYR0LC9AFX3K9J1vZQlJeO7iVoWbAap6EKYmrQ2
	 yrjf8ktOv3QrUGgLL5xdPls07gh48W+hME4GTubrXF7KrwvsyqC3V5NoVJFyXi5YLBwI7
	 9bHkw1Rq4EqksCAB37uzJGj4j7hCILmGknoz80O2M5zr24B3IMlJuKTFETmNxljzsNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=Hw7NIXJntmfNYEhEgnkZNMhLFR1fvL1BQx5chlpDjuM=;
	b=X590V6gGBsgu7hRwPZk8ldzGwumMh/hipNNe5f1MyzXLoCmD/FGshXbPSdrvQaZygbKf
	 O1L12ljVSiQwR8rJuPX58L/teEfnCCekJOOD258EIGLdVrJldNLhHjp6us8al3jvTSs6Z
	 8+mcS3EYI/FDTJTnBwtLBNeObwa+LLVaHOOZz4hMbzkNQXVsic4FdrJHEO9sQJbyvjybK
	 d9kQvBC3tvEkUxgFLv+9sMuuM7BLfRF4d0ka/0RmwUyx8FMSE3LnR5vP6RnOZga2sDezB
	 56bdFbcdCHTAI8Pf0qU8pMCwjCB7R9eG6rD4V2y+7DYBqBkQ+B6+SI7dfCWZ+jdVemw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=I7PNzECo;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCAB9606A334
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 22:48:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCAB9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=I7PNzECo
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4f4095a7aso123396217b3.0
        for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 14:48:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796251705; x=1796856505; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Hw7NIXJntmfNYEhEgnkZNMhLFR1fvL1BQx5chlpDjuM=;
        b=I7PNzECoBLZmiOcJJhWc6RAwSU19ix6Enp1fTY38mbwNXMVcsrEAGhtuG+eYSwq5XM
         kn6T+JzEVcqPJkrNs47nK5nSfXWPfpEyFNIMsLeBeLY3UpMi2p1pS8I2RfcOHH+PgISh
         SnFZ9qrqm4s+FU+AW94Yc8C4GMFJAahJaFDas=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251705; x=1796856505;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hw7NIXJntmfNYEhEgnkZNMhLFR1fvL1BQx5chlpDjuM=;
        b=Bv6IXoYuwdylVn/SH56KXPSqood5BgWg6iSP28cp4ezeBn3qRFCx7mWWsBBVcaOgfm
         txuH3VfPEy82Hz2c0kBEZ5iN+Gm6aV3nkQZ4WxLIcLa/FstIyG5NhLmVeju1r86rtakL
         6pPy3jBAq44fS43yDvuL75n7zrWFwnl7oZu3JQ0T8DxsGUX8L8Y5XXpQuUv7xcC09RP2
         IJyXZG5BA9/J26ezDMWeDxxGe/+Ci1p+m6bo1G28cz2/wzVqg0kxGcGfsgfvPkCXrpid
         kKKxPs9ej6HkrufpZFIg4b5NkuFHMYHULHSflhHO6tKGcYR29fmv9/TCXeuv5AwkYkls
         hslA==
X-Forwarded-Encrypted: i=1; AL+hErH9sM8p31VRd1CtNh/8hR3NQxZpYA2TatUEO8PWd1INNZrxAPwLDEBPb5iPCRezsxsvcqT4FOZgq3c=@vger.kernel.org
X-Gm-Message-State: APuU4Z/sKQdIeDjMLU93JZcKmPrMKUuetfEYt8EZni4v4Ouh/AcL3sKg
	er41iNnltAHsoRdJNEP+hcjrHIehJOJX5xUataGAR5iAQc/mUDdisnw5SabsZVcU5YI=
X-Gm-Gg: AZFdTZfnYt3gdcwLctuLuE6wDIkL8wa5VxYKOxBm/NjrLmr7V+oB1A95RTt08xUx/BA
	PaLVaTiux4t++XWdIjs7xJTYJgdkDe6GLRPZ5mU/p4qeFR3TkGGfktlyjq14kWnH0Lx09VgFmLm
	OFPxF0S6YUQp54nWZJzNgcYDd4RONywwu0wcsZA0d/wJEPPkLqdj4acReg7eKC4k6KSDh/aiXZE
	TvY9fDFn5pNS+slY4ZNHjtiiccJgFaLaISqG1AObmkp8JAwQ9+FMwcBqnO7Hz2LoaN/jGap6/hg
	bHly3SwzNr1FG6SO1N7zSlLUFYKeBKxgfWERD94nn08RH3zgr51zfYIiYSVNeabL6qI0gzXd1Na
	18TAYA8r6+9uDxRIltWsQWciGnERHIDFH1w0EBKmq0J8mZoYO0vE7ITAr2fTvpIltgUSBViwLHp
	LXAnp0gcXb0g9IUYxTvKAPtRSsmJkpni9aZgDcqnQXRxps6ZFcMWFDf98OD61RphViE+knYrCsb
	Mgcr4Navsmo7m8FMpJfSnyfp8j2gNeWRYPrxwlYKKLA8VAYDTGzRacjYESRoZVClX/CMIzPOvSE
	fES4yY7VKkytjgomoTGXA68EJF6IsjcxoAwYW4pql4kAyZAy9YwtW3D2e/xXtJHy8O05Fv7dtxM
	en2zXP0vVS7sTGCZVEhgOcoykXHf76A9ZWUq3U2e95PDiIC1Qr2h4B/Vp4ps9w6D5r/0Vh6Se6J
	w2b8k2T8ooh21NAywa3o7YBsnp4/9lLSezlk0DcQlIPnlHPpkqlbLPlam4Au2Qb5/oVRbhdZluE
	rCrktxc623fHZrVWHmlf18=
X-Received: by 2002:a05:690c:6806:b0:8b0:e479:6872 with SMTP id 00721157ae682-8b52043a564mr203332587b3.17.1796251704944;
        Wed, 02 Dec 2026 14:48:24 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5203325adsm165550707b3.37.2026.12.02.14.48.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:48:23 -0800 (PST)
Date: Wed, 02 Dec 2026 14:48:21 -0800
From: Chris Down <chris@chrisdown.name>
To: Marco Elver <elver@google.com>
Cc: Alexander Potapenko <glider@google.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Andrew Morton <akpm@linux-foundation.org>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
	kasan-dev@googlegroups.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, kernel-team@meta.com,
	the arch/x86 maintainers <x86@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>
Subject: Re: [PATCH v2] kfence: don't allow static keys mode on x86
In-Reply-To: <CANpmjNO5Du0ixPsQVzC7Kbmcha=+si3_4SCk9AdfSh4_ovhTPQ@mail.gmail.com>
References: <aaa3dca721f847b40f0bd61f2f2fea9348bd77e3.1795889281.git.chris@chrisdown.name>
	<CANpmjNO5Du0ixPsQVzC7Kbmcha=+si3_4SCk9AdfSh4_ovhTPQ@mail.gmail.com>
Message-ID: <axCgNQE5y6jFX8JT@chrisdown.name>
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
>Having pondered this a bit longer, I'm quite split on what to do. One
>option is to leave as-is, but does knowing it's constrained by EXPERT
>cover the case you were worried about?

Hmm, let me think a bit more about this. I agree with you and Peter that
losing x86 build and test coverage of those paths is a real cost for the
architectures that keep the option.

Thanks for reviewing all the versions. Let me get back on this once I
understand a bit more about under what conditions this was set, and why
some tiers are using this. But for now feel free to consider this not
needed to worry about :-)

Thanks!

Chris
