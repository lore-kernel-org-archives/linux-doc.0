Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796996788;
	b=4Pury3GMC/FGvuMQRvgQOdrkZS5IDmpiDFXz3K/K7czXadRKmogk1C/GwnZa9fB8OdCS
	 OvtqfoXtkuh+nYgMqkHWbxTnatFoycahDyLnuJFxm7NlcmgyxM1Ek5JzXNKjGhcmO7qQi
	 1Ou2Ov/qEe8MnnitX7KLeAqTuXcWdvIe6r2w3Gd/wGBfKRiDcijZIv7W+AfDntRpdFtTm
	 cclzPXjCVjp+Sppg/wDT7nBRjYU2BEHhaVmcNIfs7mfS5ANGqLYax2yVY0LsxWsfimAzm
	 EmMhAL5wpYW4LzzCgsz1CRlaP3xW+7OJ9aKRKDV6H8A7DJz0WOXTmr7HltLEFIOGtJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yIBMPyGVGVGAh36kNOaj181NnvBdEYbVsevy5R/kI3I=;
	b=M3T9zl45VDeSmXotG6CCR2YrQB2rqVy+N7A9lIV7jhD7/BuXTny26tvwzk6SAu8JaEkL
	 NqUxq2ad/tLIyDrJLD62wS1BUP9mfVgJpH6Gg5RkL7lFmjF4dZCVDq4x/lJXJjClX2DOF
	 Um8O6Y/ndBCVRCu9RGQpgYurELXDQ7Xh7OCokZEgF4Db1ZPLB08eS+s9H7VK4/sJ0+Odi
	 b/bTugBGJ4WPt2st1ZJU9jwmeXqJP3VsQVPNN3LdRxdvHDAjrktgmmXOhp7sKNOIL78q5
	 mscVXMnns+cgzrOgJFHYU0BHJgmF8Ezl4Dk+jHiqt+WtQauSm8Qufvipejka5kGKjsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LDWuyCWQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1164E606A31D
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 13:46:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1164E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LDWuyCWQ
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-15ea896ddc8so1256590c88.0
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 05:46:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796996787; cv=none;
        d=google.com; s=arc-20260327;
        b=s+0EI3XcJ/7U3QzleBjYCOOHTck2y9mYOxScAkyTOCN2qE5j1LSxbs+VqOYyWKklQ5
         IVhvM5cz6K5/k/7FAA7WuuHNBFBBKAU/Zo4NdutbEtTNPEuLha+0MoWeUbO2T5HGmsuA
         bFlih+BjI00Jsao51OIXKcSrZWuGLy8zf4GRjG5kUfcsLTJLThZ2iKiQ278GM0pk+qYL
         0/MdrlkBnn+WQQCS7J9ckTewNWG8G7UXQGXmwVOFYSwMOKj7/VPDSfoSGw42Jo2ftOBX
         fW6tjLM+kndgNJ4CmMQlI4qdq/+PUU1x0C4cKfz+K/Xfk5OAx7jJ4iH6u4Bhl9AqHK2i
         Vgiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yIBMPyGVGVGAh36kNOaj181NnvBdEYbVsevy5R/kI3I=;
        fh=8UV8kml2SnJ6eelTbf3VYrHKkyQpta1RWbf9jHP/HFo=;
        b=rc9LUnSu1jAZXrvY/s+CnAjBsSH2t9EJYirlFKJJaGNMN+tkwcR5Ay1dDNPtKwNX+6
         /p/KFs/IpVwI/fK2m9Nhrgvpchhd8129rqCaPzNsOgg11FsOoBeppR4u1kXfc3e1akxD
         HH/sPcYW3fz43M5kNEvCGVgLNiTWgzYBz4aJpDEpz2FxjgWf0Rk7E1Kj7azDMUKwMzDU
         wBuQBRJyjqiSmZ/wNwoMb/VotK8FBxfylFuG79Ey17jfvX5CoypCBLZ2QqP6N1URPbET
         OhgfynLU5USe4F/wjfL+6usorQYS1gbJxLkARgBaEB34jeqy95UYuXrPV7GR1+c16PzH
         fdIQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796996787; x=1797601587; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yIBMPyGVGVGAh36kNOaj181NnvBdEYbVsevy5R/kI3I=;
        b=LDWuyCWQcyhYIyU1Jz4x8BF7xLYEE24ceCibIVQaNVmd5cqWmPp+RaVwiUkBqIL6f7
         uR0ub49rUb+TnzOo7Y672UwCpiUPXYvB6kux1OUyrcnL10WqbkqYqXm8+Nq51tvciNaA
         kkSyimFCKY9ALUUBrprPlKA4pYee5diKr6y+OyF9XrhU4MSDLJa6ce0SnQl52TPaA5M9
         aQ18PJE6RpFZoWiBCksR9UyJY1K2/HOgdscZ/Pq2/9xuM7UMmrVh8WCi4gGZMD0hv1P2
         f6Ma1HlcruOfVMZIrOOwCOXwkrlrUEUKdl106KlioGkMlMdVZo/gDnZrgtOmgR97NU+5
         wC/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996787; x=1797601587;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yIBMPyGVGVGAh36kNOaj181NnvBdEYbVsevy5R/kI3I=;
        b=QuaYjCQ6M16f8/SNmo/ic7dPoigowRuknezdBiok3FBhfaGYS3o8Q+xwSCempxe4ZX
         75ZI55IFuXbv2qSG5MCXW0G7vPpyu31i5RwDuZoRWAVhnDjsSpmn8ahRyvv+gYGXGr3Q
         PuI9SsuidO+KVKUYAeA+l7uhJdzShFC1tlwsI8LKncn3Q0bxWmqugYP0Sx69zv9M9C5b
         k1DGu3yASo8tM08Cy9UwnOVM6ReMt03UMu65EXx3i+zXmWBNiaoNJy62NeI2vvCOD5Ba
         x3gmK6PzHBjRy1JnQTYXlHtHhKlPTqrv3fhbbjHs52wD0wDx4PUY8QHqIKRb+gp0xJsc
         nS5g==
X-Forwarded-Encrypted: i=1; AL+hErGU+VU+ZQl7HlcNQTkLvATVaZxgYvvcZYdh0vW+n1GPpeZ8fI54SVwa6JzGEU1117bLOvEtbZP5mLo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8YJKT+bhsTbM0B9f2QSJc9Y/8N2pA7tXZUsrAe3mLbbdxbNmxK
	wzCbfv3C22LVqKg+z1ybebo0MCGPbSe3HTDP2NHauzt5U3Un9kSECv58E+N+PYeOwaJ0JBzDopF
	shkxxnj8BHPmxwomKBa2xaY3rLhMfjgljVgb15nD+
X-Gm-Gg: AZFdTZeqwiMAItozdmwL5t4eS464RDrB8YiKhkKmh7to4+3CWfQFCDcKCUZ24KNnKE2
	015cfFJMzKZanzTuESm5kk9fGbKe2ZNbZM78eggxZI2mmXTGhPuDyQj/aiViB4B2Q7utYXMHsrd
	sAMakF6M9bM67Dlp3eQxUVMFgIeiO2yQC3nghQFUFWBqSB4PunyAJr78q6rrV6i6CopCxlICVGE
	t0f/RupLquG7FXGOqSkh+lZUW6WhiZBIbgYUMwTCbdNpnCK4emKFSTJEdrqgApsFlLuez4iEhJD
	Ch6OJBPmYupEyMVS5CNWPI2S04M51TQ9/KdcoYdvEdfI6RTaA+KVu+JXwYiJ2u9EgVB4mzrnNnV
	qIIciNe1Aoi3jr/8B0K2F7iqydnwmSAS/+/UEYyo5CFLgcCrdrhEb5YaLLPRrFi0KzGAQf7FbfG
	B3osyvlhxtPiwp
X-Received: by 2002:a05:7022:5f07:b0:1b5:b9a4:803a with SMTP id
 a92af1059eb24-1b614de58b2mr2060042c88.26.1796996785958; Fri, 11 Dec 2026
 05:46:25 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119065812.89959-1-songmuchun@bytedance.com> <20261119065812.89959-6-songmuchun@bytedance.com>
In-Reply-To: <20261119065812.89959-6-songmuchun@bytedance.com>
From: Alexander Potapenko <glider@google.com>
Date: Fri, 11 Dec 2026 14:45:48 +0100
X-Gm-Features: Aa3M54ps5wK_ZCXcahpJFlbo3pbRkjC_CyNthRpN7C7HVWc2HnQMeIEgm1HCyHE
Message-ID: <CAG_fn=XB=yx4R_Jj5b+MCWjpZUCizRddGKKo9wa2wGj9g58W7Q@mail.gmail.com>
Subject: Re: [PATCH v3 5/7] mm/page_ext: allocate page extensions early for SPARSEMEM
To: Muchun Song <songmuchun@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Marco Elver <elver@google.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Chris Down <chris@chrisdown.name>, 
	David Hildenbrand <david@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Muchun Song <muchun.song@linux.dev>, Joerg Roedel <joerg.roedel@amd.com>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Pranjal Shrivastava <praan@google.com>, 
	Ketan <ketan.kishore@oss.qualcomm.com>, Mostafa Saleh <smostafa@google.com>, 
	Sang-Heon Jeon <ekffu200098@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Sashiko <sashiko-bot@kernel.org>, kasan-dev@googlegroups.com, 
	workflows@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"

> --- a/mm/mm_init.c
> +++ b/mm/mm_init.c
> @@ -2705,10 +2705,6 @@ void __init mm_core_init(void)
>         build_all_zonelists(NULL);
>         page_alloc_init_cpuhp();
>         alloc_tag_sec_init();
> -       /*
> -        * page_ext requires contiguous pages,
> -        * bigger than MAX_PAGE_ORDER unless SPARSEMEM.
> -        */
We probably need a comment here noting that page_ext_alloc() must run
before kmsan_init_shadow() and memblock_free_all()
Otherwise KMSAN will silently lose per-page metadata if someone
reorders this later.

This patch also obsoletes some comments:
https://elixir.bootlin.com/linux/v7.3.4/source/mm/page_ext.c#L55
(boot-time SPARSEMEM page_ext is now allocated early, before
memblock_free_all())
https://elixir.bootlin.com/linux/v7.3.4/source/include/linux/page_ext.h#L14
(@offset is now computed in page_ext_alloc())
https://elixir.bootlin.com/linux/v7.3.4/source/mm/mm_init.c#L2683
(page_ext_init() no longer allocates tables via vmalloc)


>
> -static void *__meminit alloc_page_ext(size_t size, int nid)
> +static __ref void *alloc_page_ext(size_t size, int nid)
>  {
>         void *addr;
>
> +       if (!slab_is_available()) {
> +               addr = memblock_alloc_try_nid(size, PAGE_SIZE, __pa(MAX_DMA_ADDRESS),
> +                                             MEMBLOCK_ALLOC_ACCESSIBLE, nid);

This now runs before kmemleak_init(), so MEMBLOCK_ALLOC_ACCESSIBLE
calls kmemleak_alloc_phys() for every 128 MiB section and takes an
entry from kmemleak's static mem_pool (default 16000 entries).

On a machine with ~2 TiB of RAM, that is enough to exhaust the pool
and disable kmemleak permanently.
I think we should use MEMBLOCK_ALLOC_NOLEAKTRACE here (matching
memmap_alloc() in mm/mm_init.c) and drop kmemleak_free_part_phys() in
free_page_ext().


> +               if (addr)
> +                       memmap_boot_pages_add(DIV_ROUND_UP(size, PAGE_SIZE));
> +               return addr;
> +       }
> +
>         addr = vzalloc_node(size, nid);
>         if (addr)
>                 memmap_pages_add(DIV_ROUND_UP(size, PAGE_SIZE));
> @@ -309,7 +305,7 @@ static int __meminit init_section_page_ext(unsigned long pfn, int nid)
>         if (section->page_ext)
>                 return 0;
>
> -       table_size = page_ext_size * PAGES_PER_SECTION;
> +       table_size = PAGE_ALIGN(page_ext_size * PAGES_PER_SECTION);
>         base = alloc_page_ext(table_size, nid);

We are unconditionally calling kmemleak_not_leak(base) right below.
If we go with MEMBLOCK_ALLOC_NOLEAKTRACE above, we won't need it for
`base` allocated in alloc_page_ext() on the memblock_alloc_try_nid()
path - only on the vzalloc_node() path.
