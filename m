Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864185;
	b=onvXXymvt1m84fmYDZZUsBrxas+y6VhuNIf04zowrqseDsosggpAiNQMH/4deY7jO8Yr
	 mZgrKwb1ZLMeZKfPiAArP9joOd3ePclGYHQ4pMerilfnDhCY0j+8qMajhNm4bFDF8D843
	 GzFAN5k4gkwcrzaBl4JnprJjva7mUiEBd7lfkafg6q3KgjLwQh+g+UVzgf3YVSWnT2oCG
	 DtaKduF/zPyERIqHFapRA2WUy9iHvFWyGB6pBikWHob+zwPsHctI3rLdwQoTnJcMf3/Bk
	 zzRzttodo1LaxYHHnExkALdohHHZK/1cC99hWRGm0rTLavy9sOT6UV2lG0Wymoo/cAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=UmYTfnWLwZIr852D2IWqH7uy/Qk7JNR09LQnYHRT4q8=;
	b=cPB5aLCEm0jIUPjaBS5H7NENrFFE9D8Crfv1GZ/N+CkaQZgnOe6HASgvv+qDQsitb+A2
	 dEH+BrhKXebwyO4QeFcODC5PiqGnZqK+kMKXNuWA/NEALsINSqljku3lX4uo6ZcGc/JgV
	 dO4E5w44N1rhnV5GzROOKJdM9mWUUeZeBLCqUEs0LQDUY8upCC9XEQ3CHoxRTybqu15hs
	 wwM7NDcnXe1yNEfpzFy1k2AQaq4p/tYloicQGSU4CeKK8nYn7kbKGfVFyNLqHLCkaTSUC
	 CLtFrUK54UrcfUOI6R30hdLXjd1FQuVEgO4ItxeoQW7KxlmqjAsBOYRd+b3N7d6mVbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=o7B97SvI;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E452C606A330
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 00:56:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E452C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=o7B97SvI
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b10d24345dso13139187b3.3
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 16:56:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796864184; x=1797468984; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UmYTfnWLwZIr852D2IWqH7uy/Qk7JNR09LQnYHRT4q8=;
        b=o7B97SvIq2Og7cJgK1MjW7bhz7HFYnVjKyCevxg0cpBwe3WEAZ5Y1hw217j0TgE8vq
         1YLv1NUIwDtbTP962yN6+SGKSkEftIwtUEj/HbAPsM/K65oaepznANDKkotiQDYQ7LPE
         IIfILhXBql+CUElDaL9+5OOWBuoozgMl/NgMU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864184; x=1797468984;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UmYTfnWLwZIr852D2IWqH7uy/Qk7JNR09LQnYHRT4q8=;
        b=GrF+xbTIm4gtOwNaLteco0zooD0hR4qgUDZY0dMOJUSVAA51mRfsEqCv5vBfouWPu6
         imBGA6MWU1mCeGs7IGVWQB3465TDQptexdmvQEuHxkItZsNhFbmLQRDSiIn0UqRSKVuS
         ZZPIdjd08XbPUGMhrXTflHOo5DiskvqX/SDthB4/VFbqoeCwCAiIjxr7/35QIe89G4ei
         d/kcVuPt7qVaU9zYxnu+6MnAdn/Z8liK9c/ko0bPc0xHIQKwS9/eAaSrwqzaD9YgloKR
         WSxlZ5osA6jKWYPOkWmotu3RvWWm6oMDMEVHZjH1ZTH+BJMiNNv11SYsgGkCx0gHFi2I
         PLmA==
X-Forwarded-Encrypted: i=1; AL+hErHH27O9Ok/j7yZ8rEIUgxxKfeUFZTfwHdUDQIP2eDkv4uwCCJAFH7thtIWpRVTHjvlIxk7dGsSh4Fg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Vx/S6Qicum+MyShj4vz7ADEoICDVk6IwoeMWFF0HTFwlgWqmL
	6GrpV6WBputvGHwv+utqrlCMRaNBsnVq86o4J36HVLR0TjB73Kyf0QvH5urjMuznP74=
X-Gm-Gg: AZFdTZd/AH0ef/F67eKgB3/CzySkQmZmky9M1qn/5TN0KYLxABonofqAxM6prl71Qf8
	WxR8pwXGvBNxFxDrpCFlPHQCytRmgsg5v14IFnwsVqoaYlkJjFFEwJ6omkcOrwzUXQHvB2ayeaq
	51VMUMvBKDRuACPCWqmaW3muumIiCubYgi6+Ihwnfvl3n4PQjw3QcR0NQvuarOonos+f0LhO2NW
	kX+BbGBEopzXLx1OS3fqGHpSgU7qIKMQV1kIlcIoCQmVVrzGso5aU8CXs+aEbgfEPsslOCI4zS9
	7FxsrBPkl96fi9pSYHyQhygVo8APDUMa5SZNo6bkDNiBzCQ5ZCamC9ETcs/Q0kR88rgaARLqDws
	Y2IFMylJ4dSh9NYeMg2495GjLmHZmPrjrv37OAVcOjo/FpT8cueUBpgvC93uu0xFiHAMU65w7tl
	4FG4OvXYvNe4qPet3ZrsTXlSJUFTpQqsKniVzD9YbxpkgmTQU8VQ0BMkC+IMi+ViSo7QdtlZomx
	6btqRoALboFQeRQXmF38+q4Kob/KWxDsmy/tiNuopOvcdTWrtHj8zqXCuK6bMLyIkao//+fLKmG
	eGxJ7s8GwgkVnHMqHP4z/BKNslB12UhiTHXmME9OXs5ooKCPQW1JZ7wfiEbIySkrsU/JXZMJetC
	QuJpys4qepa3kt8x9PXT0RFjYUIGcypwanEG1mXroKBWBltZ5CQf/pKS6bA5FMnAsvRZI0sBFph
	ozgj5Kqd2z8Lg1s6hS2nryrKv1tFeZUBun3bpB2jhyIGuFE9Bobpk9EDDH/4h67W+mlD86x7j4Z
	H/wZB1UkZnBrSoKosSh
X-Received: by 2002:a05:690c:ec7:b0:8b4:cc2c:9094 with SMTP id 00721157ae682-8b735a4623bmr26230217b3.19.1796864183867;
        Wed, 09 Dec 2026 16:56:23 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736674a9dsm17290467b3.17.2026.12.09.16.56.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:56:22 -0800 (PST)
Date: Wed, 09 Dec 2026 19:56:19 -0500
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
Subject: Re: [PATCH v3 3/3] Documentation: kdump: Mention that the crashkernel
 offset must be aligned
In-Reply-To: <axi45_JXhFJUebL6@fedora>
References: <cover.1796764253.git.chris@chrisdown.name>
 <2eca4e934dd7aabb5f39e80e8f7b2b2f55e76572.1796764253.git.chris@chrisdown.name>
 <axi45_JXhFJUebL6@fedora>
Message-ID: <axn4s516u5zYA5CI@chrisdown.name>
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

Baoquan He writes:
>Then it sounds like s390 isn't doing a right thing. crashkernel=x@y is
>supposed to be an expert command, means you know very clearly the memory
>layout and occupation of the current system, and you want to reserve the
>memory region exactly as you see. Rounding up will obviously break the
>semantics. Anyway, it's up to s390 dev.

Yeah, I'd also rather it failed than landed somewhere the admin explicitly
didn't ask for. For what it's worth powerpc does the same thing with
PAGE_SIZE in get_crash_base(), although at least it prints a warning there.

Originally for this series I just wanted the docs to match what happens
today, so I left both alone, but I agree this isn't really ideal.

Let me send a v4 that also gets those not to do that first, then, and then
we can update the docs.

Thanks!

Chris
