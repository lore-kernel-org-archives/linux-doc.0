Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639047;
	b=tGG4+7Tcd/pJIaLqpiGn4JvpKePxBK96UcO1sfSpLoAIi2msA9QWrNFOBYMAWZk8HKUf
	 Y/6aeFgQkMfpPS994bb8dS0uhktdDM2uAa2ICz+J5rDyA5+1PUpcJe7xeqim1dzgZymH2
	 c9xSvIQDRv9sd9dj5n8W7sobm36Pbexts8+39Y/zunmOnMUPGXJpqJ+QTxUDnePCi9lQE
	 kFcHZknfDjTjp9Iw6Ei5pbMISMDmuGCkolMQtwtNnv+HBrOsEodq1rr1daTiaIjlMrZwU
	 NT3cUGPJLUSr11jNUNVKstjDVTVjeNp4J8gfWgpBldNB7hcMZDlARHuwcEshDDYeojw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Lo57cjm4M6YmQuK4skSDQZxmTCTUdaisvrAIa7XUe7M=;
	b=cAYAZLFn/c7OhHGzZmBkUyGC232N3WXtUjpEAKDBRIZOa/b9VnyYs9l5Gg20jEQ5Y800
	 BmUDE3A5TPJ2LfHmkETnWHNZ+SiY9lwuZYql5u4rEU747IxyBDlNPGclHBhLlJgjYac+E
	 +QFp2CtsJ+hbGjMdV2kjc36loxAGN4ExnIz/eBE6i/SDCoDd0SlyYTsWm4A73m0qrJ10t
	 frFGQXwHXCE/g/B488zkiGlMOnkuSMCq8HDsSghY8zmHZB77SKHQPB+EziKiDR3e+Bm+A
	 iM34NYCJiqMb70xMz+W+b7n5QrlLs40kjl/XN1anY0mm+pmP0Cw5PGsvz8up2XGOrbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RRN8AqxL;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED42C606A321
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 10:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED42C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RRN8AqxL
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-491846221ffso2772163f8f.3
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 02:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639045; x=1797243845; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lo57cjm4M6YmQuK4skSDQZxmTCTUdaisvrAIa7XUe7M=;
        b=RRN8AqxL4Dw4jxkcMD3XKugfVPUqyQxQzFp/7i14jcH2gTUevoaUqyJTKB8vnEpTUJ
         jR7FJUm8zVGx+dncBye/7DNWvxARGOxuke32F/B1UBbo180EWChvnZyIT1ESCQ0vhU3d
         Hm+CZdq1+Uh6DQkYOMXgNgQLPI5d54GdF/LzO9B9Ayjek1G+n1j42TduKWNG88Je35A7
         wdJu3F0b0Z1CQUjkcMcTBfxXQMdN5dWx8Aw5TMJE0QI/fGogZ6wx8gT5WA1/ur/jItZ/
         4Z74A1drHKNRHvUXT0UNm7oUKrsKO/LwNo5qFmhdw4EnTegsoxDuqNBivu8XrjbvZpGu
         /mhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639045; x=1797243845;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lo57cjm4M6YmQuK4skSDQZxmTCTUdaisvrAIa7XUe7M=;
        b=GcbntDcwIEkp2TIc5a65CMpmxaJljXyZNAlPOWk6ThKSKyCSB7pnw/DFOLNO9SntVf
         nltOlq6doZJ32QMFxOoq+IkXVH8alR5KUOZrgnrcXxtR3JOLoZCHyELonqKF9I+kxj/y
         /NguXJbwyu8GZQojVbwQCMwA9jic8Rwf2bLBRRyFguVnrBcrg7qvo62hN2WOXHk9ZmvK
         xB1anZC1Jy5rDYIyJreYKwfnvFo4erUEtVADHuc5OMepYFlcvyFdQ7pF6aBWqPE9+fbz
         Q+x1S7lFuvBPHEptzrLA+Fz/gC5rGV+9cGYGYE/Qx3d66yp64Pl+Pwiy54y4sSlqeanD
         qLCQ==
X-Forwarded-Encrypted: i=1; AL+hErG4gfGhbOLfw57j4XcTiM2eLUlXE93QDIZdDBTdRkviGKen4oc7QaiA2Omb6RLvdbseS0SC4DuHYIw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFZSdrjCkXpk8OwzoaeF9wXxtfZv/OA/RtXZeeChXZAR7FWH3w
	qM0CPwtCph6oTo6B2oVLgvyPJ6eyCN6Xe51GB3aNUe2C4AisLbehCNFS
X-Gm-Gg: AZFdTZdDeHgpu73mlSadyz++pPJ+GyB+3crKvevY+65rThSPrjJEGq9wT5e5dqZHEsa
	FKb4db9/49gjGJgWn/rSb6ofHhHpzYFI6mjki42T5LTrCUNHb1nMUqS7inIfAfRjUDYknnU5bEE
	DsvlNW9cOShtgP5fEfrDofgfUJfGfmcbmaKvWITzKxAv+PXsMqLThjoVO90WEniIXkmJJxT1mf5
	fKYa242VYF7Zbyhhw4pPXmI7Tmsefpz35FRpTr8L6RicEYb6e0aEYKKk6LErXcedam8dRPjwNzF
	lW1JhU0Ifpl8sYufiRHTPratpdjdR+y1DT5A0L0zzChrMY8O5DH/dZRoyZyI1hLs4dj3AMZ8Lg7
	owf6j7/JTrEQ4M3oKyJyk/H4T82mZEAyIkUaKKkQWVJwLKMUU7wJcRsrulGMv3YWR5SxTUzhKLW
	WDnCyf84DbIzQ3MQc/7h3GABkMTQh49bK1bcce0nsCpsvuWsN5icn9fBI+FDxnn5DyshdfnKsNe
	fD3uUSc33//XK7hIZ3Y5pnnrLGbvUbWwtBxmHJoshH4qW3DWE2IblRBhk4SLinltyR672O7IiNp
	L9FU0k4V10ot0mQtIhxCAn8pI8q7X9lFz7YujW+5Ec9yJ8Ruwj+M6Kk=
X-Received: by 2002:a5d:5d82:0:b0:493:f3f2:2241 with SMTP id ffacd0b85a97d-4d1e92857c1mr20227562f8f.23.1796639045341;
        Mon, 07 Dec 2026 02:24:05 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e021sm22712243f8f.50.2026.12.07.02.24.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:24:04 -0800 (PST)
Message-ID: <98e3b90e-5e4b-4a25-b106-26611ad39447@gmail.com>
Date: Mon, 7 Dec 2026 11:24:02 +0100
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/6] mm/slab: Support selecting SLAB_BUCKETS at boot
To: Chris Down <chris@chrisdown.name>, Vlastimil Babka <vbabka@kernel.org>,
 Harry Yoo <harry@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
 David Rientjes <rientjes@google.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Kees Cook <kees@kernel.org>,
 Marco Elver <elver@google.com>, GONG Ruiqi <gongruiqi@huaweicloud.com>,
 Jonathan Corbet <corbet@lwn.net>, linux-mm@kvack.org,
 linux-hardening@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, kernel-team@meta.com, sashiko-bot@kernel.org
References: <cover.1796415960.git.chris@chrisdown.name>
 <eb48b4b725265420361362019100cabdd1d327fb.1796415960.git.chris@chrisdown.name>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <eb48b4b725265420361362019100cabdd1d327fb.1796415960.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 4:09 AM, Chris Down wrote:
> SLAB_BUCKETS gives allocations with user-controlled size and contents,
> like memdup_user() and msg_msg, their own set of kmalloc caches, at the
> cost of the memory for those caches. It can only be chosen at build
> time, so hosts which want it and hosts which would rather not pay for it
> need separate kernels.
> 
> Add a slab_hardening= early parameter which takes a comma separated list
> of options, so that the buckets can be turned on and off at boot with
> slab_hardening=buckets and slab_hardening=nobuckets.
> 
> kmem_buckets_alloc() and friends now have their own entry points, so
> building the buckets code no longer adds a parameter to the
> kmalloc_node() family. So, let's always build it and have
> CONFIG_SLAB_BUCKETS only set the default. Kernels built with
> CONFIG_SLAB_BUCKETS=n still have the buckets off, but can now turn them
> on at boot for the hosts which want them.
> 
> When the buckets are off, kmem_buckets_create() returns NULL, which
> kmalloc_slab() already takes to mean the regular kmalloc caches, so
> nothing on the allocation path has to check the setting. It no longer
> returns ZERO_SIZE_PTR, which was only for kernels built without the
> buckets code. Neither of its callers checks the return value.
> 
> slab_hardening= is intended to dictate every slab hardening feature
> which can be selected at boot rather than only this one, so it also
> takes "on" and "off" to switch all of them at once.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
