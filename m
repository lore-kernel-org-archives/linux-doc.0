Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693419;
	b=XMsnplbWqjN9D4KAkBcQwQfekvEXyLoULlgxjBmIrKmA+FsW8nyPdjlNH8Reu9Wk3Lbk
	 prnyPsMsi4rcAVTI74+KT85jqtUKw/dnKptsE66sW0ElQiPHYDWJcNXxR077uYGog7okq
	 RhfHl2Wf++GBrsVVKiuBUbGp1vYEoDA25M6TOxz7EhJg4Z389tUhWyXDIxqn31jvswAxo
	 rf3sqynygdBRdwpW6iz/4EkTesxTMQxNGsOpXVqu+fp754f4l1ELj8A8YztP/D1hqHDh+
	 5KGS0t2NQXSOTuJDy8qYCh5UVhzAtIh6tgvTsqffU1bMJ8q5TO47oQAfJwaHFbDsfpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693419;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jVDtkb7a4CVWGds35KhVWDQbJZxoHLBfrDtWEmsp4XE=;
	b=G5J08t/aHXOHAfqdhyLYIOdtGYUo8RYvxDSju7gc6gTWckdgGBy7qXRRDrEYK1A54TOh
	 3mjzVb50KfncbtuL07oLNMgDfOFz6cYi64H5CvlePXg44jODipCKXqyMGWNbPLtd98bXw
	 S8Ze8pXh+UwuM5URS2Wonblb+ZPzpJ5EngPDppiyviJHDoYmf/InxwiA38GoUYOTpNvlw
	 9goDM8vROv7bNFeK32BhqS8q4RchXF2uBO6IsPLDTrDPpFgG9gPo5Egmixpyao5P2XPQ/
	 EYyHozer2a0kaP1sYIud09FTUiS5eyMsinm9biftpMrj6kEgIaw4+xJzTiouWcCMqnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sLr0soQZ;
	arc=none smtp.remote-ip=91.218.175.78
Received: from mta0.migadu.com (out-78.mta0.migadu.com [91.218.175.78])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CF7B606A680
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 01:30:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CF7B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sLr0soQZ
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=vY9m3de56X1Q9b3EuKq2NbiMai/An2BqlFZBYOQbHI0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796693417; v=1; x=1797298217;
 b=sLr0soQZINBylSqguLYXlNWIOa2I/P3Ww6YrHBygq2fgvStY+gkdk/31hJZPRqr0RGB6qys5
 PMD9uOzG2705B+yy8jhwkhyZRnS8/STdDi8AzJzviORbGUP9eTtTO1tnJn2PPwPb0OgwODTOO3D
 YeFr/7FMagboKAt6gQ5tKmwg=
X-Envelope-To: linux-doc@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id c669eb61d81e7339;
	Tue, 08 Dec 2026 01:30:15 +0000
X-Mizu-Trace-ID: c669eb61d81e7339
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 09:30:04 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, linux-doc@vger.kernel.org,
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
	kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] x86/crash: Reserve crashkernel=size@offset at
 1M-aligned offsets again
Message-ID: <axddnIkRAqLNROH-@fedora>
References: <cover.1796675686.git.chris@chrisdown.name>
 <6bb98c3aebf7c7fe676f688283f05a595ee3ebea.1796675686.git.chris@chrisdown.name>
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
In-Reply-To: <6bb98c3aebf7c7fe676f688283f05a595ee3ebea.1796675686.git.chris@chrisdown.name>

On 12/07/26 at 12:35pm, Chris Down wrote:
> Since x86 moved to the generic crashkernel reservation code in v6.7,
> crashkernel=size@offset fails for any offset that isn't a multiple of
> 16M. For example, on a 4G x86-64 guest booted with nokaslr, where we
> easily have over 1G of free memory:
> 
>     crashkernel=256M@1000M
>     crashkernel reservation failed - memory is in use.
> 
>     crashkernel=256M@1024M
>     crashkernel reserved: 0x0000000040000000 - 0x0000000050000000 (256 MB)
> 
> As you can see, the messaging we give to users here is a bit janky too,
> that's fixed in the next patch.
> 
> The bug likely went unnoticed since the usual offsets are multiples of
> 16M, but nevertheless this means that a command line that worked up to
> v6.6 may have silently stopped working.
> 
> For context, I ran into this in practice when testing kexec/KHO code,
> and was rather bemused by the error given (which is also improved in the
> following two patches).

Wondering if above paragraph should be put into cover letter or
somewhere else.

The patch is good though, it adds back a corner case of the fixed base
behaviour. I am also thinking if only patch 2 is good enough to unify
the behaviour on all ARCH-es, but not specialize one on x86_64. Anyway,
I don't oppose patch 1, and will see if there's convincing reason added
to make it necessary.

Thanks for the fix.

> 
> To fix this, let's add CRASH_FIXED_BASE_ALIGN. This is the alignment
> reserve_crashkernel_generic() asks for when the user gives an offset,
> and it defaults to CRASH_ALIGN, so other architectures are unaffected.
> x86 sets it to 1M, which restores the pre-v6.7 behaviour.
> 
> Fixes: 9c08a2a139fe ("x86: kdump: use generic interface to simplify crashkernel reservation code")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  arch/x86/include/asm/crash_reserve.h | 2 ++
>  include/linux/crash_reserve.h        | 3 +++
>  kernel/crash_reserve.c               | 4 +++-
>  3 files changed, 8 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/x86/include/asm/crash_reserve.h b/arch/x86/include/asm/crash_reserve.h
> index 047f638a766d..b5dafc771325 100644
> --- a/arch/x86/include/asm/crash_reserve.h
> +++ b/arch/x86/include/asm/crash_reserve.h
> @@ -5,6 +5,8 @@
>  /* 16M alignment for crash kernel regions */
>  #define CRASH_ALIGN             SZ_16M
>  
> +#define CRASH_FIXED_BASE_ALIGN  SZ_1M
> +
>  /*
>   * Keep the crash kernel below this limit.
>   *
> diff --git a/include/linux/crash_reserve.h b/include/linux/crash_reserve.h
> index 30864d90d7f5..5c8cce363147 100644
> --- a/include/linux/crash_reserve.h
> +++ b/include/linux/crash_reserve.h
> @@ -46,6 +46,9 @@ static inline bool arch_add_crash_res_to_iomem(void)
>  #ifndef CRASH_ALIGN
>  #define CRASH_ALIGN			SZ_2M
>  #endif
> +#ifndef CRASH_FIXED_BASE_ALIGN
> +#define CRASH_FIXED_BASE_ALIGN		CRASH_ALIGN
> +#endif
>  #ifndef CRASH_ADDR_LOW_MAX
>  #define CRASH_ADDR_LOW_MAX		SZ_4G
>  #endif
> diff --git a/kernel/crash_reserve.c b/kernel/crash_reserve.c
> index eee37a11380c..d3364242e3a9 100644
> --- a/kernel/crash_reserve.c
> +++ b/kernel/crash_reserve.c
> @@ -393,11 +393,13 @@ void __init reserve_crashkernel_generic(unsigned long long crash_size,
>  					bool high)
>  {
>  	unsigned long long search_end = CRASH_ADDR_LOW_MAX, search_base = 0;
> +	unsigned long long align = CRASH_ALIGN;
>  	bool fixed_base = false;
>  
>  	/* User specifies base address explicitly. */
>  	if (crash_base) {
>  		fixed_base = true;
> +		align = CRASH_FIXED_BASE_ALIGN;
>  		search_base = crash_base;
>  		search_end = crash_base + crash_size;
>  	} else if (high) {
> @@ -406,7 +408,7 @@ void __init reserve_crashkernel_generic(unsigned long long crash_size,
>  	}
>  
>  retry:
> -	crash_base = memblock_phys_alloc_range(crash_size, CRASH_ALIGN,
> +	crash_base = memblock_phys_alloc_range(crash_size, align,
>  					       search_base, search_end);
>  	if (!crash_base) {
>  		/*
> -- 
> 2.56.1
> 
