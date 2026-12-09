Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781909;
	b=VNLt/t0yuCjGANNoSkXvEAH4V+2k5S0WerYthESIWPsK/pzDZO5kPlHNl1R8t5S1xLpP
	 Jq9bDy0vb+7HeM1Hct8+ihObsmKdzhrDuYJDonbkUBFZPYqj+PIBuFebrWBW+l1uPJBoQ
	 cf67+RRsmjFpF/EDnyMsqa0jyk4sKndR/6lOoyM+OpoZSmzvNS9Zz5td0Px4U3y1p8biC
	 DlfsJ6WBvhsZzUqensSnGEss2t51Nt5qDzzyy4irNCLh1haj8tIiT0oQExxTvYBq70wjo
	 P7e+xzaLBQQ2E0QK9gY+UVBElXIVPnluPMbmeRQK8QxTjEqp4wyfuPc5dHGix6+NQ8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781909;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pq+dJ3dFm8KrhFVAwDzaxsTaeyA8ja/l1OTYKZNRC0s=;
	b=gcvg4yWOxfu0qp0WiXvOAXx0wqQ9V+Pou78m7JiV/3uVhKj0Yu0R0i9DAJum1rilp35w
	 niVevmp8EpAippvCKnnC8zmLq36Q6Q1/CaMyDj2rqz8RSAuaSkjG6hyGAb/w6hwpzC/E+
	 zoWIZAo8zkapISBZr2ej2OpU2Q06UFXm04LfKb6KneoML3OTMRzoSZz+v088bAVzOYXsZ
	 qBqD9K42sLbI4WyCosBhFiVU7XbCEMiMEMdYrFNIxRqjjCindxtpdi1EPVg1ezj7ktl2N
	 JGZPC7aTbkBtYt7ZiGTXCgO7aLDhI1f83TfZHNIn2qDHTfFPie1KxqPFVmh27zludRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LcJON8e4;
	arc=none smtp.remote-ip=95.215.58.91
Received: from mta1.migadu.com (out-91.mta1.migadu.com [95.215.58.91])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D91A0606A320
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 02:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D91A0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LcJON8e4
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=583jNNzPWxrbNoEW29OYPwxvhHxtPFX1FHJ6E0K2Fcg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796781906; v=1; x=1797386706;
 b=LcJON8e4o00MEsz9ys4HyzoAIbi8tAPVIW4RBeiRDuVivnUpH1grP3JzHU6feS7Gj7UOz8rG
 +2AINXtPuWQLNx4K/A/vNEYtmp1vASVg8rcZqBdw7eRrN2ER1HNGT53ly+cl0RgqU51h+SdIaUo
 Dy2GczMji/DL0XUiK1bui6Ck=
X-Envelope-To: linux-doc@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 5db3bee392f70d7c;
	Wed, 09 Dec 2026 02:05:04 +0000
X-Mizu-Trace-ID: 5db3bee392f70d7c
X-Migadu-Flow: FLOW_OUT
Date: Wed, 9 Dec 2026 10:04:59 +0800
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
Subject: Re: [PATCH v3 1/3] x86/crash: Reserve crashkernel=size@offset at
 1M-aligned offsets again
Message-ID: <axi3S2eSPGRh5D4J@fedora>
References: <cover.1796764253.git.chris@chrisdown.name>
 <938034baad21299a511a209feb01dac97e8adb9e.1796764253.git.chris@chrisdown.name>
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
In-Reply-To: <938034baad21299a511a209feb01dac97e8adb9e.1796764253.git.chris@chrisdown.name>

On 12/08/26 at 04:38pm, Chris Down wrote:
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
> Before the conversion, x86's reserve_crashkernel() only used CRASH_ALIGN
> when it searched for a region itself, and asked memblock for 1M
> alignment when the user gave an offset. arm64, riscv and loongarch
> already used their CRASH_ALIGN for both, so x86 is the only architecture
> whose accepted offsets changed.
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

Acked-by: Baoquan He <baoquan.he@linux.dev>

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
