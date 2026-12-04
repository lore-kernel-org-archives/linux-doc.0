Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380681;
	b=ThbL09TPGHfy4lyg85qeh1EnVFNDVYt7OVAM5n7KxwdSi3XTuAEWYfQ8gY6bVZ7RuNtF
	 Bvz4u/6esmXSc3wFkbMefNV5K0W5UQBKMF/cCtlez6GWUGu46kMzifPyxSdekXSpRMtTL
	 qWzxLVqtI+EGlqMamQ1IZO9kZETVq1XdrdVcBJ7bUItvBmh5BcvecP1RVHsPT7/2tkKZK
	 0qNwk6m6yNLbM5qCrF0COhC6NjrKRtyd0FFK6SUZA6dlBsQEXaoCheOC0fVIv89Hcicny
	 iMO2VhlTwVLqafzz7Vu9HC/k7f1qTbZLsmCx6IuFMknvodfmeGVdVsFL1tnu2gDpm+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TYpzny5O/2Wg+6RlItAdRD4jM2Y8tH3y8Y7nT+v519Q=;
	b=XcCSckgBaGJLxUB3FV5Hik3w2I6pCHDKMeEN88DQwwz3H1xQ/0fIHVvh2o1o4oiq6yR6
	 aGZCwKpusBwhos+jdWuAgejGi3RfquRBj5kqlkkP/dHm8+uKU+yugRbyTOUYIVDy2CE8N
	 6BUvRa4nW2ws2EwHkhdNvIRqJLfR5y9SvEF8wTBv8sCQtDVFvdi9zgbEBy7S2qpDtZAqf
	 GYyFrUtbXmcTy+a2caaCduTDV1IAHVf81bRk+lBlHmxtfCx4I9dI/qpAzkahWf+l9lHUK
	 cHBei04JqomvOIdmEkRmGPno4En5yKFlG7HcDZgEsTBJ1Yr+X1UwuogrrrzBxrkI3Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iXBvuosI;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81DF1606A330
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 10:38:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81DF1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iXBvuosI
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso15883525e9.0
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 02:38:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380680; x=1796985480; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TYpzny5O/2Wg+6RlItAdRD4jM2Y8tH3y8Y7nT+v519Q=;
        b=iXBvuosId6oSDwBWhrnnul58N3IFVe8RrwFE7DZHJB90jAwgJfe0WeBjLgt1vqNVWd
         vJofvJa3exxgXU8ISm1CzJuuSxhXOvVCtqpeOEYER5ak2FMAUUlJkb/IeBsU5fdtwE7y
         m97I6rtylWhfmdbK8ATj4NAW6/5CTSp1pfnwykrVBwscFekWMhQPcHtabyVQizLmQPRw
         zHMDgxMXf1GLowdUCp95oGo0TputKdFr99O7+Kz+UzjLuFnZfPYGF2tVfRyTWwFjanXt
         nH/qeqyn58fxZFFBYBt+Tn4oLkWXJtyqO7q5PpBL25DCvj6swXbZVHnNK4imS9dAuisE
         vSjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380680; x=1796985480;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TYpzny5O/2Wg+6RlItAdRD4jM2Y8tH3y8Y7nT+v519Q=;
        b=uRcOV3QjB/DBDXyvsW8/Z3H5EvKb30CJWbksIGIM2VJRUnp7Ij3Cel7gnN2JJoanp+
         OKjyFU31tlO/rvz3U0YXSm8LRExm96qUnnQDCfMcMh9yKeSIRGFz6jVxoH8B+kOnzaCA
         doh2Q9KcyQu8CCfeJuP+nCwuIgXGI2hyRaSApqlmK5T+aJOT2trJATUhD3E/rSsUfO7F
         lwlG7k40YzwLTGeLw1GgJckBTlWgJVO36rgslo/i6kBm8/4dDL4x4F2SZo23D01y3dii
         SpOrzbCglnGKGoC6rPftijCO4R+N4Ysxp3E1hrlPjZwb5nSBJKDAoHtY2Oe/aZDpJ04f
         YlDA==
X-Forwarded-Encrypted: i=1; AL+hErFItTHsBGbvwtNgqb0OWjxsHlaSCIzGNQ2/lvrNgd5xgKIbgn6Nj3seQCdY1WPwD47QffwhnWV411c=@vger.kernel.org
X-Gm-Message-State: APuU4Z8r5FUnjXXdxoNDW3fJ9izB9YtlNrZuo1GaqWDGoukA0WGj6Yn3
	SPnC9JzBeUqPMGNtjMDf6DyTlLBW+c88L+nQV+Ghp9CuC1W9Wbv117So
X-Gm-Gg: AZFdTZfS3KRA8BdlxEhc5YZVlyfTX3VqMcJ/a8h4BOj2ub0vIfozjmY2fz4AjdpiY/I
	ykncJDrm4a9cZHAC4E7AQeNb9rTvmSjVnzwarU0CYgpeyaZ3LhBGUbIdGrY2gh9uFZFBoCSWV1s
	6ND1tVEDD/J9USIn4h3Xj/8l7lcCTJ6GLgS6EuIjKcY2+gltMjBIvemAQmyYYAopoVhDYlgqGla
	cpeHahCVN83bRsaitx43ZziWdm7MJxCxuSS5OGWGfO8/prNXe6AC/S4v9nEN1jw2iatTqYy36jV
	0ad2Ep+RkL0vo+6e3etm3xnqfV8XxGTKnfUMW2ujZU6/2BpjO7pd6dt98qygEGQXDHTjhja+Qpp
	3JecWkypanHvdYduJ70EmVxrUv8dDQQS1V/Zqv5H3Hgg+GZ9npU24efHJ/QGZM2j1UkazIJz/0O
	GckGmvKiS7tEZ52vA4qc1YkpbO0QWJ9Kmbdh6tuiLFcMg02lZoFmK7sj50HP0Wp0kj3QEHxorVZ
	P0FpPofP3BUVc3WZVFg6csp+//CDLo2jQED+Q3ted26IXtrQ3QjkhMA4i7a/16JtKH9N42Ggmzi
	/OpVYheUqM6SLK0iU5uSndC/3UJ+Vuhw13SFhy0S1F4Qj89+V0mVnhwwW6o/HIAog9kDV/s8wPu
	KWg==
X-Received: by 2002:a05:600c:3f10:b0:4a2:526b:d40f with SMTP id 5b1f17b1804b1-4bbeb60246fmr32423415e9.0.1796380679893;
        Fri, 04 Dec 2026 02:37:59 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435d9e6sm4267071f8f.48.2026.12.04.02.37.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 02:37:59 -0800 (PST)
Message-ID: <18d128f6-de1a-49da-8545-f8c8ee6d5818@gmail.com>
Date: Fri, 4 Dec 2026 11:37:56 +0100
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
Subject: Re: [PATCH v2 07/35] mm/hugetlb: always mark new page cache folios
 migratable
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>, Mina Almasry
 <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Axel Rasmussen
 <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>,
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>,
 stable@vger.kernel.org
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-7-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-7-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> hugetlb_no_page() and hugetlb_mfill_atomic_pte() only set
> hugetlb_migratable for a new folio once they installed the PTE.
> 
> If they back out after adding the new folio to the page cache, for
> example because the PTE changed or is no longer empty, the folio will
> stay in the page cache without the migratable flag set.
> 
> Later faults will find it as an existing folio and never reset the flag.
> Such a folio can never be isolated for migration, which breaks memory
> offlining, alloc_contig_range(), longterm pinning and memory failure
> handling.
> 
> Worse, if the folio is not longterm pinnable, because it resides in
> ZONE_MOVABLE or CMA, memfd_pin_folios() and the longterm GUP path retry
> forever on -EAGAIN. memfd_pin_folios() cannot even be killed, which will
> be fixed independently.
> 
> Let's fix it by setting hugetlb folios migratable whenever (1) a new
> anon folio gets mapped; or (2) a new folio was added to the page cache,
> like hugetlbfs_fallocate() already does.
> 
> This has low urgency.
> 
> Fixes: cb6acd01e2e4 ("hugetlbfs: fix races and page leaks during migration")
> Cc: stable@vger.kernel.org
> Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
