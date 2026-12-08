Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765900;
	b=DV5UCczJh+RmWYFyr/MykCbIvjbcxEoxTl3L7iVEnIN7sx0/61R/KxRXzpi1+KHD1NCC
	 YuCSJsDj6fgV2M8bDdWTWhqU72/TAEWMXSPP0XGS5XYG9Bo3eaybr2qUliDSnsooPSopg
	 autV4HItytPW59X/NkZnXCZIymqzJVD7lZKBBpOnts1h8vixAZ0ra3Igjr8Say5PrJAHs
	 DPwRMdfjhBrWm7RWSFVECtOYSY+T1FV8wZ5QK3Hw0JCaPtmCxro7UPOvfJIaLW+vkTTk7
	 pbFrxxg/0UpmeDSWnnrORXACxRxbyCTeb3JJ+CGqUqAuHJ2/NgjA7cCIDbOOrdPhtMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=cn+AaOdC1CPI91eOaD0bm3v+hzl2PiLeP7K1mOE7Me0=;
	b=Eq6R+eyyE5Ku6CK27IMjKqDk2ya4DDVj36sz+z1VIy43LZXF8jC/DBTlxqSHTT5+glOI
	 4fJ1/49ZkSJyXuNhHSlo1J0pHMbYJOJajXz3We7h+b5XdPvnplcWCg5qMiQT0zLRRIxc2
	 2N/RUtgudfK2nIzoS6WP2xHjtnoIGu6OpunEVbN79IbyWnfiHGRUV5QCFqYvDGG7HAaIe
	 lhPmV4SaL4YYT9q8TbdVoEXnmxhCrESv6AGCCTBFbWbFqOzEWYSBqjzPojAIbhuuRvFGY
	 vq8ndr3Of2Hu8CP+ZGeoUBAb3K+W2NHmKFs1qMZbg19PA3Jjex7eh3MA+FTLHjRk54w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=OTeNS6da;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20F7C60A261C
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 21:38:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20F7C60A261C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=OTeNS6da
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b10d24345dso667417b3.3
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 13:38:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796765899; x=1797370699; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cn+AaOdC1CPI91eOaD0bm3v+hzl2PiLeP7K1mOE7Me0=;
        b=OTeNS6da9mPFkEz7/+qDpaAY6z+tUjTqDRV4+u7j7TJ4gQRKBZBUcaF1QBQgaJxtpv
         ZASi9zhIjbqk5myRaI4qwHtHEUoD1U3abef9McAvw6tKYs9uyVS+9LwVcDWWqGvNED5m
         kzyXm9dQeUu93/3xV7KjA9iab1h4xhRhYuueY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765899; x=1797370699;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cn+AaOdC1CPI91eOaD0bm3v+hzl2PiLeP7K1mOE7Me0=;
        b=AA7GvgRBiJsu3124eK2EN0bA8NeZkSs3A/Nx3ynSaszysFPDTkUWJZ8P6a2f5n0Xi6
         1UtOYiCH0cjsFFQSzYiLAMda7xrhk9LxYgZ81Xv0mqKhkjJ/ohsFDZScCjaS7gTtIqAl
         BazmA2CoZ4UregAl9/grT6zOJnnK9TcXbDYeI4qYEsTWfOnwSO1/qpRVU3mE+yCJXdHt
         YNRBVxGkEvszVWZWGtuizHvcUy4V0x1mNJ6Bqrc26IaYSqMaP1xsa0S1k6aB/YmwlcnQ
         ONtX9AqdkLNcGe1E5qEDEdfhhNvt2PS1poQHg3g3LaKj3Snu3O41Zkb8bHaQZXEx+Mcd
         wPQg==
X-Forwarded-Encrypted: i=1; AL+hErHzjFPVp1pigZXInYjW4J3fmM3jaYUTjyslX8HMEoBaDl1NbzeZmhjTQJ8ZYv9xKIbROnHSlioMFnc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDs0RuSj+DJdsX5PWbChO49zJ9oOXm6i1a2jenupmq5otzrmtL
	BdqbNxSKlHRxnuv3Ps2QUIltfAxRXaF3s1Asg//DQU+cy2AkX536pgBgwThz/r0Ke3A=
X-Gm-Gg: AZFdTZdvav2VdCecH10yy6uahukJyJQpDd7jOkdczwD+JA7wW6OTm4OzyJ3y01ijVKE
	cDDxyJL45ehGFWuFDzyYQGkXm6qNGmjzawe9qFC159O2CRGryMi0pIsJCXJcyGPKSF/r99ESwqA
	Iqsh5GcTgaNJ6l0hs3HLPwxP12g3eC6l04y9CH40X/mUF3eB63gv2cn+NRmI3ruyPXkIBfUSjrz
	nVrUjOWx0As2iQ7dZCjvSZFnn28zTMqPKoKRFxHDd1YEWu8o0XjT9uNiNV3elOi+9DyobuEGpBW
	dohNH8mylKUMSy9o2IxQfYhB0g53pfOn4ihQ+Fn+d0Bq20z95/g2FmaM5Pux9Hv97HL1BoK7Jy9
	2Zkh70Lrx4Knm2tNlN9FAPbm+s1UJokiVJxu/KvzsQQvdxuMq5j3RDM2unQ9sASIJRlVnToVmD9
	JEYxZ76r2bOdmb3VPhOHcJ7p9A5cYx5qSj80y61irBYOVVsd2oOHBboUKFK6O2W9TYZnZzPNDyU
	BcvviY/RSgsZC/i0Xvec8ALnrqvh8NUe3wzPMWr7KAfRKZEunO9XXJe/QQS/UdcJcjle9h7N9FJ
	NNiVV2jz1Ze0h5VGN6g7FC5Oz11Iq4g3zDjkS6T86G9aNQQlraA7slQ1Y4kHbEDL2hnfsaeRhwV
	Mj/uIbNQd0WxIISbM3cTYZ0XkuSLjTfao5ObEIIc8zaVDP37+8+Z/dIrUpkgWnK0A0W/U53yfBG
	UFQ7QscXfXQQPC84Vumh8crzlfEfz1SsRzmEGX8nEl8gKR4peEC6ME1ZHUgpUxY5sqAfQVoAj1Z
	BXyHS0ilpXj/xMtqDM=
X-Received: by 2002:a05:690c:6d84:b0:8b3:500a:99e4 with SMTP id 00721157ae682-8b735a43981mr3527747b3.16.1796765899193;
        Tue, 08 Dec 2026 13:38:19 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736675752sm1573417b3.16.2026.12.08.13.38.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:38:17 -0800 (PST)
Date: Tue, 08 Dec 2026 16:38:15 -0500
From: Chris Down <chris@chrisdown.name>
To: Baoquan He <baoquan.he@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, linux-doc@vger.kernel.org,
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
 kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] x86/crash: Reserve crashkernel=size@offset at
 1M-aligned offsets again
In-Reply-To: <axddnIkRAqLNROH-@fedora>
References: <cover.1796675686.git.chris@chrisdown.name>
 <6bb98c3aebf7c7fe676f688283f05a595ee3ebea.1796675686.git.chris@chrisdown.name>
 <axddnIkRAqLNROH-@fedora>
Message-ID: <axh4x0v09kkbZT4C@chrisdown.name>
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

Hi Baoquan,

Baoquan He writes:
>Wondering if above paragraph should be put into cover letter or
>somewhere else.

Sure, I'll move it to the cover letter in v3.

>The patch is good though, it adds back a corner case of the fixed base
>behaviour. I am also thinking if only patch 2 is good enough to unify
>the behaviour on all ARCH-es, but not specialize one on x86_64. Anyway,
>I don't oppose patch 1, and will see if there's convincing reason added
>to make it necessary.

The main reason is that it's a regression for x86 users. Up to v6.6,
x86's reserve_crashkernel() asked memblock for 1M alignment when given an
offset, and only used CRASH_ALIGN when it searched for a region itself.
So a command line like crashkernel=256M@1000M that worked for years stops
reserving anything once the machine moves past v6.6. With only patch 2
they would at least be told why, but they'd still have to go and change
their config.

arm64, riscv and loongarch already used their CRASH_ALIGN for an explicit
offset before they moved to the generic code, so x86 is the only one
where the conversion changed which offsets are accepted. In that sense
patch 1 keeps each architecture where it was, rather than giving x86
something special. As far as I can see the 16M for an explicit offset
wasn't discussed when x86 was converted, but please do tell me if there's
context I'm missing here.

I'll put this in the commit message for v3.

Thanks!

Chris
