Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370443;
	b=zfIOEe/gcDeGc/z0PtLA+m9dxGMQSjbmw8p3HRdT14MHhceaJe94RdSHW5bYqwMfjv9S
	 BgryY19tnutSTwZxRzN54IEWhnl2p8LVas541+d4uzLRiisTNxLdckEUSChCH/5y7XRLU
	 J15LUtUNpPNWcjlWu0bXqruNdnCyxqjGmkE4bOQKoEfaiZCASD/seRYHNjS/5wJxXx2sO
	 SZ2qtWbnDIit1cwgWMFNDpB1xEfGQlrpr2MIoSkRKzerjhCsOKbjoF3w0iXkCEzN3Aace
	 dIx9wIXOeE/WSfd3kR/J+erMCJwco1pslRK5as5TE/S+dtci/bT/VXhuOYYW2MNQmyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=RJPaJZNCsbwJjJdVz2mYRFp2oZcfw1763rmqjBDmHVg=;
	b=DAdrjfpctSnrsDqhHpp4bVpvh0J8pTqv75aeYT8makHj03q1CI5bYjOueZgkzK8YwcEY
	 sY0L3quSmkZViAOTBqedqwfOv/7FFVsxmKzD9U0Za7byzT+3YmbwQiyQJ+302l3rjODju
	 sEd09FiHZvgr02cjydzeKfUijNMwZq/YZgOyuiLMQ6S3aSnpwfnDRC82CVtxg94Y99cg2
	 lxHcq+xMWSJvvNPaU/OAI9GC17z3W3s70vdBi8joXS5ObK5/qADbiB0e1ugaQUDyv8NCv
	 zmaq8sqbF0SN260r80yThaMc6u91EOKp0SyPctFd6s3Sqm38rrwEAePqopruQwSmd8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=W7OVCkfH;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A3DD606A31D
	for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 21:34:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A3DD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=W7OVCkfH
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94cb337e59fso114836485a.1
        for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 13:34:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797370442; x=1797975242; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RJPaJZNCsbwJjJdVz2mYRFp2oZcfw1763rmqjBDmHVg=;
        b=W7OVCkfHZ3vnijzLRdq8i3C03qCngyPIXHsQpIRR/TRiySyC/JWM9t0IVnbtqOY3QQ
         rT7ZKz3Y/hCXRJg3ojxoBCEgk7jrmzlQsqB6bba0YCruRxe81IE2xSsMjJIy0i4jfu59
         5+pnHAnYznhuKBcCvAqYrjYy4YMhQ71uPvwbQzDnaHQLQlR5eN+bbb0sAfbaIt3EB6cY
         AOs9V91HuWBPmQ98ZCWYC1m4gBD3PnQnj7+7X1B11zb5TihNZjni2NKgTxndBbGsf2ub
         qfvICz1Gs6NPJJOyHdQGOANV7qbcBevyK2T6iRPRFIJFOQ9fEZvsO2ImJU8ou5uKXhIm
         WUOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370442; x=1797975242;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RJPaJZNCsbwJjJdVz2mYRFp2oZcfw1763rmqjBDmHVg=;
        b=H3UhAZWjUUd2vvcu7NmSVP85PcgUH+qPij7MZRGAnI9SbX6iGh+O9C4iwiuoOur4Z7
         E1yrZiB6wOSi42iMkEaayDZShMnDYpnaI1em58kNrQoLGo8DKYNG44INOCvYc3mOp2DT
         kNOBqmvJ4/YmopwSm8c9JL4VA9H/ONcFu6iYpTcMZN1Jf5NnzGD369D6wq5uT9ZDoR96
         uIRifRtzUjPtpjkPYeIB+q/fm4NkYi0C27itkaYaCCSbXVglRMNC+fS4qf/4lh6BbfYh
         gOkeNS3pISdT25cHCzcvnfgpptip8Xs53MGG9JmpcLaErjOGFOOPydQ7swLfc+mCw1jg
         0tZA==
X-Forwarded-Encrypted: i=1; AL+hErFALk6cXU/sC2w/hYMoqkCiJW4KttmOVcRWy90jo4WLuo+M3eVp34x8W9KXTzY+9PccRTLZwGg5Ds4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7zPMP/SqTJnW+NJZQvzYqJSLPeZytiJRObYp/+TdQ09RNzTGl
	FLmUqtSc9Q+x5A9Vxw0l/s/QLxBUjQtd/vKpRhFN0Rb8OiAlZ1KScToKcuWWMQhS2QY=
X-Gm-Gg: AZFdTZdsBOvWlSz98ipSf6u/+OcDDWh1tiAyVUZ/TwXsoAveEykdBZIUTg3oUsZ8aY9
	5vPebmFmQc6FbAaQUS3c3U+G1i8tnjB3TH381zz/PMLVre4IaJ+KrcU1mSRzSy43quHp7uvgP1g
	+V1J/NzfjYpW2oIDnDH3nN0CysEVm80iOcjRdz1lG5TYsXgVJxxqpx2kdQ+oRBLx0/MmzhhUNlV
	2VUBCbrRMCFyJ9p1Yq4N3GKadD65406gRzbKXV0hBi4y9YC8WetZs+HuMaVPB4MBp0W2/ymg5+l
	WL8Lc4J06UVRsiqXOWC3owSt60xjgJX1IJHuzRxl3V8Jcs/pKw/T/78sXl7+yalwCJcs4Dz7n18
	FAXRFBF/g8ieV3Ia7uv9aaeMQp0NIlXcPwJtcNJ6yvp0Qvte3lkcbKV0ttgc9G344ykj5dtN46J
	HHnBtaIySiNnXbTNZneLlB3b3Eu64C0pf/ATJ1u8Iwij9KVC34Z6OdpnChltZfyFhgn3tlDQBoi
	sLmbYEKVk5mX8rerDs+dcCuTdI97pCY8N+6dJ8Eie0SkSGpqtpSy/xEPUdLRY47VE8y5EQHlSON
	7BkzYbDQcD+UJZ87cIGvr92g5E3Hwm28Ii9D2KPRh/lBPUoWemnfnDFjSvDOXj4zUDf25jkrlux
	CxqTC2A==
X-Received: by 2002:a05:620a:4609:b0:949:698f:8beb with SMTP id af79cd13be357-94d42f17114mr99354485a.5.1797370442122;
        Tue, 15 Dec 2026 13:34:02 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e5553d2sm39299185a.19.2026.12.15.13.34.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 13:34:01 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/4] mm/mlock: don't mlock ZONE_DEVICE folios
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Hugh Dickins <hughd@google.com>, 
 =?utf-8?q?J=C3=A9r=C3=B4me_Glisse?= <jglisse@redhat.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 linux-mm@kvack.org, linux-doc@vger.kernel.org
In-Reply-To: <20261215-some-more-ai-fixes-v1-2-e6449ef993cc@kernel.org>
References: <20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org>
 <20261215-some-more-ai-fixes-v1-2-e6449ef993cc@kernel.org>
Date: Tue, 15 Dec 2026 16:34:00 -0500
Message-Id: <179737044096.1830275.8311621630636361233.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-15 15:47 +0000, Lorenzo Stoakes (ARM) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> mlock_pte_range() skips device-private entries and ZONE_DEVICE folios
> for both mlock() and munlock(), but mlock_vma_folio() only checks
> VMA_LOCKED_BIT.
> 
> So when a folio in an mlocked VMA is migrated to device memory,
> remove_migration_pte() mlocks the device folio via rmap and nothing ever
> munlocks it, leaving NR_MLOCK too high.
> 
> Fix this by skipping ZONE_DEVICE folios in mlock_vma_folio() too.
> 
> Fixes: a5430dda8a3a ("mm/migrate: support un-addressable ZONE_DEVICE page in migration")
> Fixes: 3218f8712d6b ("mm: handling Non-LRU pages returned by vm_normal_pages")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ ljs: drop documentation change, trim commit message ]
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  mm/internal.h | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/internal.h b/mm/internal.h
> index 7f360bb2b6ab..823b35ab638c 100644
> --- a/mm/internal.h
> +++ b/mm/internal.h
> @@ -1008,7 +1008,8 @@ void mlock_folio(struct folio *folio);
>  static inline void mlock_vma_folio(struct folio *folio,
>  				struct vm_area_struct *vma)
>  {
> -	if (vma_test(vma, VMA_LOCKED_BIT))
> +	/* As with mlock_pte_range(), ZONE_DEVICE folios are never mlocked. */
> +	if (vma_test(vma, VMA_LOCKED_BIT) && !folio_is_zone_device(folio))
>  		mlock_folio(folio);
>  }
>  

clanker test said we need a matching check in munlock_vma_folio because
of this nonsnese:

When an order-0 MEMORY_DEVICE_PRIVATE or COHERENT folio is unmapped from
a VLOCKED VMA:
  zap_nonpresent_ptes()
    folio_remove_rmap_pte()
      munlock_vma_folio()
        munlock_folio()
          folio_get() -- +1
          queues it into current CPUs per-CPU mlock_fbatch

Subsequent folio_put() in zap_nonpresent_ptes drops refcount to 1 rather
than 0, and free_zone_device_folio() never runs. pgmap stays pinned.

seems like we just need matching check in munlock_vma_folio?

it generate a reproducer for this so it's legit.

-- 
Gregory Price (Meta) <gourry@gourry.net>
