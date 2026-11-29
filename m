Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795952244;
	b=oye0kkxZcEA40x2/LCU9adNQUh4L24/ywj4Y9IaRaPj1qMbn8WlFnq/5AWqgfzsbwj+2
	 zhj71/Gcto5/OS5k05BEkSmupM/AoUd0OtOSKgpI1NTUgfEO0mJGe7xI4CXDwKYgmBlRY
	 UcQaZZE4A2JFbCvA4lXIEM080nl+D0C/ixNZK0+hqu00WDG9hUx+QOxhvhUb40GcrqqKx
	 baptV+CMXyQmh3Vf5AdWOBhGB78SLpGagDQqfdFBdC8yz6NPTAjIpyLHPp4Am5rmRmMi6
	 EeG1kAw39yo8JKwV9Llmc4EQCXXsGRWLwe26Ku7nwXIBzY75/Y1oBd2u3CdaVp/Azdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=J5PanPbSwml9MMF6NRwaTislW9tsu1FPyr2dCdydr/o=;
	b=FZTsIvG2TaTe1yu/Ng+umfL+rkr7yw8Yt4ZAfhzBeAstiJPf4gd6KHIGqwJXzzVx1cKg
	 kU4osXCu6kg6HBmvE09FgR44SO1gzctx7r4/4pyko0lCtptucdZamsOLK9Nn2QBrgjoKr
	 UixEswrA5ulmcGeTD6wIkeD9E2ne11zZciJAQBWgm3S+iUwf8jCvVOm3SgpgUARTyqcK5
	 I77MWFTjy0cRqEhCUgvNHIug0W4qphHEjcgVLaWYdAR3LqdAvjQ9BaV1UiE2vtIuWXTOQ
	 TtKdLVDKxzMxoJrGKnTPUrmz/e5jbswpsIlR8nFBJXYAX5xx1PPoEvXU4Y0Q1H9iy7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cYb556zJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09FB0606A6B2
	for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 11:37:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09FB0606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cYb556zJ
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38699cf08dfso12591905eec.1
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 03:37:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795952233; cv=none;
        d=google.com; s=arc-20260327;
        b=snBwSD/hdqTQ//QgO/qnCqmULPz7OTez/Hl91PujorI6QwtKWtB0oghHeHL7YGQ//b
         Kl90NHSGfzydrXhogNMsJ/zYRPl4gLe2KHysfiQ3wahfWtT7hoimyi2LnIlxNOaeeNrx
         AHtqDnpnNPPH4CzdrQXL3ipDPxcrvhS3MpNpbF104IE3L7pr2kGLFzEblmMyUMfPv0UE
         ZS1E8nWKJ0RojqlhbzWyNFvLi7DdfC+piMf9Q8xbIYQpELAVvjvGao8Yd+mJQIgYZtoD
         3ia5D0mn7pemvbZTcjJsocCArmxdzqtISGW0RNiWviMBQzVb7k+LoyWVYU9rIs/k5Uzf
         JPqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=J5PanPbSwml9MMF6NRwaTislW9tsu1FPyr2dCdydr/o=;
        fh=KYO+gYfFa87ikug2vnvq3c/qt14RDK3jRRNtBTVpq2g=;
        b=TwyuYWHkjvaeWdTmFSfDrtqV7jgtSwekke5wn/uPkTMGmVqLyShOqP4dnCrNtOIlGc
         8Tnhk10TSSclUfqx1sj2/IFsUJwN5oVeD2SAQIlEkO3inocidkAnBhaV14z6hsH65/Ww
         2BVGRL36VzeZn8GONCFW3/FbmpGcnJJ1wJtPzD72oAEKiWSHPtgP9tRXaRh6T542fmbT
         DTyqf9AoGE/9fwRijCEKMLl5xog8MFRLsl0dVv5wdxRVE7kYGDkaQnxOZfh+h/piHfb+
         QeDRXT3X2sKs0OdYZVDrDwUWMw5vX4Nv3SD1cA6uYzIYIJ5uXSGdIQ5wUPoyfwFVxrgp
         MvTQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795952233; x=1796557033; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J5PanPbSwml9MMF6NRwaTislW9tsu1FPyr2dCdydr/o=;
        b=cYb556zJjETIrylqgmXKD3LMmW41fKpde4VhTr6oENpqMF99J8ybeZ6/SWN1ZOnEkx
         9Uhik48/mA8yRViQRj62kQZj9VJJQNyBDt49sMmjLMK+VbdOmfiUA+R6TnRyYw+iGd65
         dfbVHEq33JIQ6r1PZdkRxUQh5RtCM+sZplW3qR51bMXgx/YXkQtoHZ5mMra2j8zvuTiH
         6HxCioMk0JZkdBovdLcMZXJCaHnyRoyEnojYpSTzYLg3oaVabT+a08WEuXn9its5rman
         x+E55HKkktQK2gDqBsqee4HBr/YDsSbcqiC0+yXGN4hvT1RIJH1DZu7pTNsUi/HzlIHE
         EMPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952233; x=1796557033;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=J5PanPbSwml9MMF6NRwaTislW9tsu1FPyr2dCdydr/o=;
        b=lOHozMCHShIs9ACpy2Y0hzMvJCFAvkrsfFgnabsrt91yHLdvwRAlbF245ZikfWqZgZ
         02qcLGY98SuZhsV+ucgjmUlIqamK1+zQoDaI91CLTS+djzTEOtJdtME0colCE4UkBv6L
         TP7PeJz3WNPvxUmBh0KPWelOSafk/CDqe5pitwW2JOY+BHYnVeuu3Mo4YrPcSCtMScrt
         v56imrs03L9K6cTq37i/mKT7oAyjd81+1MKq52hXvKX2ZNIXNCutcJp+9iKpYu2JaKZ/
         wlmh441wyQuplInzJ/AVQuRHatijhQRu7SokB+maCEXTOrMMpYuYy27ri0i6lI9H/r/K
         DMkA==
X-Forwarded-Encrypted: i=1; AL+hErGHcaGagZNg9ZeevJPv0Re9SosZft3k/xPwQVzddsbaFX7lf/hmVEokQl9a83udjdbsnVHmeLFUz18=@vger.kernel.org
X-Gm-Message-State: APuU4Z/NBLFRNHH2RAe3bxvqgShn35Y88NCOkOh9gpqvB1aWXKQsbTLB
	x0S8KhQQkR4VgU4m6+fh9nmE3Y6z11XSJZpCt8fbq2qxedUjmbeHuDSG7Bhqf9PGE5KFnuPD9Fe
	v9oa73MIZabAaNXcxDhzLLh71H9AarB+N9GDLJMhv
X-Gm-Gg: AZFdTZdXv/DztbDSx6YC51qJ3zfom8VxvvT6NtmudWpgjLQgbUrf2MrtjywZX4uj/0N
	IteTFgODx3UfQLidUVi0xFMG89IOk2S3HfCZmFynbwVCIXW83SuGKg/Gw5QyDwTcB7D5jPIW4/7
	HVlFNmdvyJnWvhHYEx0m7h0JGX5eCtJhUdJISnPParD120lVF7iONCd+1CCryXpiU68jw7XsV9K
	yTF62vshQ1iZKnYRm1tdwTgBDUDWHMslzfJ0nrgC0Dzk6GCAbqQsmn+CkyIs+N8MP+hXjdQlbLK
	Y5KagO9NiIRtQ7QkikJE6L+Lg3c70Oa1qbZMwO1fa2P8/jnHmHIQ/3toEyWEjwtE6XrXNFg05Yw
	oi9Tlk6s2uxTmSX6mqKO9jYin1peHLlqbifQJBsa/UC4ghrPhayxUJnoBAEBEIR/GgFnWO+AlmR
	IXIkPm4GndN0mp
X-Received: by 2002:a05:7022:1585:b0:147:8a40:cdf3 with SMTP id
 a92af1059eb24-1b5568f00a6mr28283405c88.24.1795952232343; Sun, 29 Nov 2026
 03:37:12 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <aaa3dca721f847b40f0bd61f2f2fea9348bd77e3.1795889281.git.chris@chrisdown.name>
In-Reply-To: <aaa3dca721f847b40f0bd61f2f2fea9348bd77e3.1795889281.git.chris@chrisdown.name>
From: Marco Elver <elver@google.com>
Date: Sun, 29 Nov 2026 12:36:35 +0100
X-Gm-Features: Aa3M54p6rfvlAuAiUWARiIsKY4BIW4DatFiNMB1dQvd68AQici1fyEHewWHbKes
Message-ID: <CANpmjNO5Du0ixPsQVzC7Kbmcha=+si3_4SCk9AdfSh4_ovhTPQ@mail.gmail.com>
Subject: Re: [PATCH v2] kfence: don't allow static keys mode on x86
To: Chris Down <chris@chrisdown.name>
Cc: Alexander Potapenko <glider@google.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	kasan-dev@googlegroups.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, kernel-team@meta.com, 
	"the arch/x86 maintainers" <x86@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Sat, 28 Nov 2026 at 19:22, Chris Down <chris@chrisdown.name> wrote:
>
> KFENCE can gate allocations by toggling a static key for each sample, or
> by leaving the key enabled and checking an allocation gate. Static keys
> mode saves a load and compare per allocation, but sends IPIs to all CPUs
> each time it toggles the key, which is twice per sample interval.
>
> On x86 the saving is too small to be worth that. In an 8 CPU x86 VM, a
> kmem_cache_alloc()/kmem_cache_free() pair takes 8.0ns in static keys
> mode, which is the same as with KFENCE off. With the dynamic branch it
> takes 8.4ns. A kmalloc()/kfree() pair takes 13.3ns in all three.
>
> So static keys mode saves about half a nanosecond per allocation at
> best. At a million allocations a second on a CPU, that accounts for
> 0.05% of it. Toggling the key, on the other hand, takes milliseconds on
> machines with hundreds of CPUs and can hurt tail latencies, which is why
> commit 4f612ed3f748 ("kfence: default to dynamic branch instead of
> static keys mode") made the dynamic branch the default.
>
> Given this, let's stop offering CONFIG_KFENCE_STATIC_KEYS on x86. x86
> configs that have it set will get the dynamic branch from now on. Other
> architectures keep the option for now, because we don't have numbers for
> them yet.
>
> Signed-off-by: Chris Down <chris@chrisdown.name>

Can you remind me what concrete problem you encountered that prompted all this?

> ---
> v1 at https://lore.kernel.org/r/auA7FdubFEDVPB7v@chrisdown.name
>
> v2: Drop the boot parameter and stop offering CONFIG_KFENCE_STATIC_KEYS
>     on x86 instead (Marco)
>
>  Documentation/dev-tools/kfence.rst | 3 ++-
>  lib/Kconfig.kfence                 | 1 +
>  2 files changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/Documentation/dev-tools/kfence.rst b/Documentation/dev-tools/kfence.rst
> index b03d1201ddae..88acca8a00e6 100644
> --- a/Documentation/dev-tools/kfence.rst
> +++ b/Documentation/dev-tools/kfence.rst
> @@ -264,7 +264,8 @@ through the main allocator's fast-path by relying on static branches via the
>  static keys infrastructure. The static branch is toggled to redirect the
>  allocation to KFENCE. Depending on sample interval, target workloads, and
>  system architecture, this may perform better than the simple dynamic branch.
> -Careful benchmarking is recommended.
> +Careful benchmarking is recommended. This option is not available on x86, where
> +it saves too little to be worth the IPIs that toggling the static branch sends.
>
>  KFENCE objects each reside on a dedicated page, at either the left or right
>  page boundaries selected at random. The pages to the left and right of the
> diff --git a/lib/Kconfig.kfence b/lib/Kconfig.kfence
> index 6fbbebec683a..0b11010934b6 100644
> --- a/lib/Kconfig.kfence
> +++ b/lib/Kconfig.kfence
> @@ -60,6 +60,7 @@ config KFENCE_DEFERRABLE
>  config KFENCE_STATIC_KEYS
>         bool "Use static keys to set up allocations" if EXPERT
>         depends on JUMP_LABEL
> +       depends on !X86 # Saves too little to be worth the IPI broadcasts

One thing of note: this option is already "if EXPERT", which implies
DEBUG_KERNEL, so who are we trying to save from making a stupid
choice? If an "expert" sysadmin decides this is what they want, why
stop them?
For production kernels, the general notion of selecting EXPERT or
DEBUG_KERNEL has always been a little odd, so that begs the question:
why not leave it just EXPERT-selectable?
What are we gaining by restricting X86 if it's already constrained with !EXPERT?

As I mentioned in the other thread, I favor ensuring this is not
selectable on X86, but maybe it's already sufficiently constrained?

The main problem is that x86 systems that are used for testing are now
artificially constrained from covering these codepaths, to the
detriment of other architectures where this option is still valid.

Having pondered this a bit longer, I'm quite split on what to do. One
option is to leave as-is, but does knowing it's constrained by EXPERT
cover the case you were worried about?
