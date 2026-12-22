Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956730;
	b=A/cYIGVe9nLtObYjFoQ3MjwsgPU/0ZtYczZ3OgYOvCgu50862mFlN9/C4igMHL7kDyFo
	 /Jjm1XwuszVfsznEri4IUFnDvPE4sa0i+hmZ7lfHPQjHkmrb2NI7oecAiYLqPqXYeQWiF
	 sHGpv7HiZb25aa2/InNseLJROvYjgTic0HQUSi9GYtsO3b9W7AEwLI6WziKB/H4HiiGIz
	 3lKx+7TaCoaNii5k7iwq1n5hDto54mCKGyEiPskQ6Ch6PvecBSsbCnf2ipuBxmEU+mAD0
	 9y/Hy6Hct4yXfIPcpehRXpmrC3H36pj4uSMmpshvxoDEcspQGJ9ZlvlFtg4VrAOWBww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=fkVnx9n1aaJZPA4G5SQKi2KMT4xbrKmDLssyD1cP7Ak=;
	b=QJI/j0qHAnRW+Sf9f8Pnc1HoXqPuTYrmMQZs8TSH5pcqYd/YuZAaWHjyuBDgPPTLJ3qF
	 W4lIkScqXO8Bf6d13WgO2bwiFVSghnzo/m8B3D206m+TCYiMWIPo/+FfXXJX9fFrA8s4x
	 8+5B1+eArdJwCiM7sH4/6WIjjqPvNuiNGMfLUL9P3+rwEU8vhmGbwuKdTgOdeo2YIb7LB
	 gAXvAnVi//JzCgrtTicNGLQ2ec5/pHddAErHv/ntvnbjghouuImVfW5pFM3VNWXCJgh0b
	 mVKeZOD7+wIQCpbDaQfa62wvXDBX5XQLJ8aElVbPcogq6S5Z8Mg8FZ8c8ZH9QrgUyAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQEaUu83;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F11D4606A333
	for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 16:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F11D4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQEaUu83
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1ded16011so576054a12.1
        for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 08:25:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797956729; x=1798561529; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fkVnx9n1aaJZPA4G5SQKi2KMT4xbrKmDLssyD1cP7Ak=;
        b=JQEaUu83uFIBaI8w8xfLVAWf/JxmeviGuXsEh5BjyPtRffhvg6xB16trPuY2FUUIHP
         oMfp3k2UWjTNMvzKoX79KX+nywx+bpRA/LM4/R7yfpDff5/4Zc0A6bQh/RFbZEgVJjuK
         88rqLaNQvn0u+2iu/J3Fckzj/dfYJhe6p8wEZn5svdpMer8XbHJJmIEbADdM6U/D7ZFQ
         TwgBpuIJt484HVBdJHfO3McK//M/YTlL6NopToXtd5MYqap5M5zfY8e7YJKg7E+Ef+kT
         tdAOfauR9Y8P8lX56xqPuNgoCuERiXKRKYxwUQZT8yytrIHjI6p0LOxM925wiOrPSYEv
         wY1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956729; x=1798561529;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fkVnx9n1aaJZPA4G5SQKi2KMT4xbrKmDLssyD1cP7Ak=;
        b=Tz/Buau0F1AacBulkuD2+qbzcqld2kiPaQIdpk8sVOGyUyrCI0tw2TEEF5Gh53ui1l
         PTAyzzHzNT+9FmFmAABpkyTZf58X4xyed8qYUUHBUevZvrHmVXyM4FPReOAOw4cN1DXO
         czjeaNH7Vsa88AdMQg3MewuJl5hgv+K526I0CJj5VbS05T+Gc01kiHHXU+i2JNU9U+cv
         Mj/i7quB+BfCjQj+tRUXbeeiDT4fMuWH8Fauaeq8gl8KzllihVGwDBknp9UZhRYv7u3j
         HdTGQlFDDHXnv0jigWUhEjeDmBI4K4v1e1vHqYsG601fYK8BVTatD57dULbpDgSiRO15
         qtyw==
X-Forwarded-Encrypted: i=1; AL+hErF/O3L9An66uwARzgV5cdtZpq7AexxDcrtWWLa2QL7Oyp8yTjklPhy2seARnYwYTpUvLPawpPizpZI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiKRWPcgv7jfI2Cxd35QYtl4RhqE44JgqSW/fRRuizmXRfHd9I
	J6SckLlv+UBJ/OYxizXL5AUy3Ks/0xEyGvhJ5F31PJs62wbrViQkORZd
X-Gm-Gg: AZFdTZcxoDCCG9A4bfVdUyACoC8R06TGS08KPtpyzfDsgdU+m0svKIpUxrLsrgmcYu5
	PpYab0MrpN80TjE8sXrXklvA4C9GJQHM4t2Ert6/jCjKKDMQAC+MnBQIu6hSdm9gYgqp3xwsSrL
	RfrcQhKTJMVbhlHqYHt6rVlngFspxHmP8gMXtgkLmq7N1ACh6UzRW0nQ1YKnvsv5SZXwjXzZdIZ
	UZwE4gB7hHhMF165pONZjvnQLjzcLPEPH/BiR5WQpU1vdCsOww4Yy3C3OLwd2WTXW2VcvMN8HoT
	eEFD1MwpZZWCUqHp1FADsgB2F3K9bWjX0iNGfj4AgqocOTJpP24wnk1GUzSOMVhllXyWNDDJTnW
	g9GaVu+DOScMecRny8yOz3NR545uwv6UDhXc5ompIagsz6InFo6D+ZGk2c5u3T5JRr3kFOoc0xJ
	x/N9ndCEGnegeRku61TzAvfhjVQNjG3y5kgwbXoDQDTOMLIpovmLiBWrfBVquEw+pTGrXsY4XJa
	BpHC9CL/OLrSTq85aSR4LwniPTMa/729or/mdPxutDtQQVmLMSgM6w1x6uf6WH4XvEdbv2MAPW+
	86S3VnWFZgcR0e8Q830q0R2533yluhNuInKLdnDkuA/0eRGGLnT5OcJaED10SgcIrcCwoWmWwlB
	lGR7qu60MQI1S1Rc=
X-Received: by 2002:a17:90b:5584:b0:3b5:29e:11b3 with SMTP id 98e67ed59e1d1-3bbbb7b6fe1mr2513493a91.61.1797956729147;
        Tue, 22 Dec 2026 08:25:29 -0800 (PST)
Received: from KASONG-MC4 ([101.32.222.185])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9893a2793sm14141460a91.1.2026.12.22.08.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:25:28 -0800 (PST)
Date: Wed, 23 Dec 2026 00:25:16 +0800
From: Kairui Song <ryncsn@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>, 
	Chuanhua Han <hanchuanhua802@gmail.com>, Barry Song <baohua@kernel.org>, 
	Baoquan He <baoquan.he@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Chuanhua Han <hanchuanhua@xiaomi.com>, Suren Baghdasaryan <surenb@google.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Michal Hocko <mhocko@kernel.org>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Matthew Wilcox <willy@infradead.org>, 
	Yu Zhao <yuzhao@google.com>, Kalesh Singh <kaleshsingh@google.com>, 
	Hugh Dickins <hughd@google.com>, Ridong Chen <ridong.chen@linux.dev>, 
	Zicheng Wang <wangzicheng@honor.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 0/4] mm/mglru: walk page tables under per-VMA locks
Message-ID: <ayPzHjoPXMe8kEgT@KASONG-MC4>
References: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
 <9afaa6b5-851f-4df9-960c-7499ec84f885@kernel.org>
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
In-Reply-To: <9afaa6b5-851f-4df9-960c-7499ec84f885@kernel.org>

On Thu, Dec 17, 2026 at 03:21:20PM +0800, David Hildenbrand (Arm) wrote:
> > Series layout> =============
> > 
> >  1.   Preparation, no functional change: should_skip_vma() takes the
> >       VMA and the walk, so that the new walk can call it directly.
> > 
> >  2.   Walk each mm under per-VMA locks instead of mmap_lock.
> > 
> >  3.   Keep the PTE lock across a handoff at the PTE level, instead of
> >       dropping and retaking it for each VMA in the table.
> > 
> 
> There is a lot of hand-crafted VMA lookup+walking code in there that makes me a
> bit uneasy.
> 
> Does it really make sense that vmscan.c implements all that itself?
> 
> I mean walk_trylock_next_vma, walk_mm_per_vma and get_next_vma_rcu.
> 
> From a quick glimpse this is open-coding too much in vmscan.c
> 
> VMA (lock) maintainers, please have a look if/how it should be done cleanly.
> 
> 
> Last but not least, it was raised in the past that we don't want to make MGLRU
> ever more special. What's the plan here?

What I have in mind is, for the page table walking part, it can be
merged into the generic walker, and optimize the generic walker instead,
so others can benefit too, while de-bloating the code. I had a try locally
and it worked fine, with even better performance for some cases, while
removing the burden of re-implementing page table walking in vmscan.c
competely.

Once mentioned this somewhere but not every one reads every lore
discussion...

https://lore.kernel.org/all/CAMgjq7DzLFcznTqVaRneoN+qa9StPTvcBwHMdLM52ZbfZ-ffEQ@mail.gmail.com/

But I think it better be done after the recent cross memcg promotion
from Barry and PUD filter from Baoquan, there will be a lot of conflicts
with them, and the implementation may have to change a bit after that
two series.

Also add Barry, Baoquan here, how do you think?
