Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383012;
	b=Y8rbpGEMPcUkY9YrdEqi4RtNlHmVcNwhv3/ygXLouf1neEloBkvLz1yI5V4LJMUewWrj
	 i1kzmF5krZU+QuwjZVm6Fqw8ikq2A3SIN80ViSr9nM23MrSVAH2vghXSa1st7JTmWACuf
	 1aL8VNQkfq2DLtgp4B+9h+uZ+Q5M9Lt4ohoZhDQJtp9RI2mtcM7BL9x07Kc6qgjIVC3+h
	 20pOBNobhBlIhFin72D5fPZiwMQefXLRN1ZLw7MWV7k9NCT63p3E8rJCJdXLMgfo37G0o
	 6dApSwIYP3IylAnHHg6VY0aKa0iWHFTdgtDR/TfiLYVoHHkRcUdvW1tPsU1i+SIknMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HaqNu9B7jyO0DKg3SDp9iLIHTs9Foo10g1HDED8dZCo=;
	b=h4HeSQTfRjwlKy9kheLndYASZaQqB/TCw3Iqz8tLYKg/s4sKjheHGIEEAzlCakaCMT+5
	 dcdoUkt0v0K/FuwpPSJvTjC0wJAwiLulvnCvcy3yfnaSkYPFwiBghWxl+udP06dWZpDxR
	 0SScVyfhuiN4yj08mG8sucpeb90hpLWnP/HFWNOeOYTol1UQhdXxE1BaUjHoeTWquy7Zf
	 ZLgaH8p2ukfEqJKthFI0pkoy73UayzLNBQ4FBAgLjfPSSK4COByt8823hzWTNGwpcoTmJ
	 OXTmB7J+kUy4loiv4E8tlNneRtwKP5JIJHmZ5Vme3caG4wtj7MUvdmLctwu/GGGFPwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jjfZ515n;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEAD3606A322
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 11:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEAD3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jjfZ515n
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso409777f8f.2
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 03:16:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383010; x=1796987810; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HaqNu9B7jyO0DKg3SDp9iLIHTs9Foo10g1HDED8dZCo=;
        b=jjfZ515nVajuVX2WCuHcqLkA6XFoxDBGOTpdmL2NgmzOm8EmDkSNP5ta5P+vz5BDqZ
         aszhuQ2cQ59q2LFfNB3ghqMouvt2mPZfNlPAOrbw6oyZ8ziFhnDnpo27xRMF4IA7xSmb
         4Qa3FCwVQWMd6qXhtDgVbhO6okHzVDGBGTw1VpW9wybPW03rsHsmJPgVtdMGzaoLttUt
         qUfHOzaD031K/HOqoGe7euouJQc41XF6QK4VGC1zykApzCbfh9RNCUAqytAjwyLouBGr
         sUKatVoL3B9AI75pa63zGpuRNQ/mP313BbNhP80WXz8dJr+UABk7vY5QDB+0DBb8A1lb
         UKvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383010; x=1796987810;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HaqNu9B7jyO0DKg3SDp9iLIHTs9Foo10g1HDED8dZCo=;
        b=aZ+y/JKOJxNA/zpIzv6XcxZ++RiepLldoqIfErj8xRjdRDwVs689PG8+ruKRHYrYWS
         6nbM6ZLrAQFLfYiJrYTHTHLZNMUFLQgTVy/Cajh1gUYnSw+E090aQwXH/hdUHwUiwwOF
         GJ7dxCLp/b3+K1elPeCPJY0TZER7/5bsaGDkOFpfpUZ9y8BpP/SJMnbocUh3QaDS6cud
         Pri9w0DepOluqXO1GMV3UBlB/YkdC/BAfoWLRpvVxLTZWtLhkkNXfNu4uzVdih/SdrgU
         DBSFCphnRO1wDdEwx3IhW+dR8OxbtOds02/gYa8W9/VYQujr1YHfr48OL9bDmO7fARQ0
         yk3g==
X-Forwarded-Encrypted: i=1; AL+hErFYuQkiZBP9Ip+ZWRRGirAiD8Mwxq9+eQApfSCiuPilMCG43FKflpMY8DWtbfuEEMxUeoUaGoT2wS4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9hdKJGYLjfi/3ktgpEzXtu49PnoPC+Xnie6ujT6zLEGTsVcHg8
	vOBsbRl4hh+fd4PSgTO+NklGaQHYvW1IxCjMUkQxVfgdwuQ5GXThyBL/
X-Gm-Gg: AZFdTZcWIMA640vAVPUiolhM8L+UJHIiaoKsYDxjGW9aCbKt3R1snyzw1h5lHV7M5sc
	fN+uDZSdh25VpkXMJBO2QExqiJGiWUSrs7/8BKPBCPUKD44kxrdBF4r6liJvCwBElxMF8lrp8Lh
	Z8fSn1xjJ8690kWC9Yvvf9Xa1ZHV6ZbOyQAgc8fp2KQnEJOD7RdiW45ZbvJnoSWKKyTuTVidIJP
	1CGGCq3Ud02PgSGehyygWyaCvtRl9lObBv/tykL+OILGkA3Djp+bDF5QhM97Wp8Jl6v9oxymMcn
	ihAZj0Id6adn30xWOHYzmnS3Q+IPW3ae4310XawIZek1EyIfrUR1rgzRbyOusZJZFLcBkir8zEU
	I+202ITol8wPUzuaaSLRtnkuUFye/2L0B77WRE2d3PofJrsQvqCSWao/+CpxzQqSW1kS52tCsp1
	vU2YqqNl0wYk/hEnF9dpy8qPIrS6XjhKX1wzb5pTqgo8uHSpAonmAso/gXvnwXb/cSvvMfOzB9r
	ZILIW7be5MeU33Scu5IBHLnMiXhWrZzQBQaW8GUnM+bjdgRrtB5tA2xuMeHk05CoMmT8StOJgci
	CtWY+1MzAnLf4sM1ODmrTZNBbEywXoDwA5J4Gz9nOVF3NrmjJUXFtfce
X-Received: by 2002:a05:6000:2907:b0:4aa:8da8:4bbc with SMTP id ffacd0b85a97d-4d1eae45516mr3380890f8f.36.1796383009978;
        Fri, 04 Dec 2026 03:16:49 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8e3fsm5032093f8f.42.2026.12.04.03.16.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:16:49 -0800 (PST)
Message-ID: <85a03a13-83a3-4666-bd1e-193e936044f3@gmail.com>
Date: Fri, 4 Dec 2026 12:16:46 +0100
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
Subject: Re: [PATCH v2 20/35] mm/hugetlb: don't zap non-present entries when
 unmapping a folio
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
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-20-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-20-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> When the owner of a private hugetlb mapping fails to allocate a folio
> for COW, unmap_ref_private() unmaps the old folio from the forked
> children, and marks them with HPAGE_RESV_UNMAPPED, so they get a SIGBUS
> on their next access.
> 
> hugetlb_unmap_range() is supposed to only unmap that folio, but it
> clears non-present page table entries unconditionally.
> 
> A child can silently lose its COWed folio while it is getting migrated,
> or a hwpoison entry or uffd poison marker, without HPAGE_RESV_UNMAPPED
> getting set. Consequently, it would not SIGBUS on the next access.
> 
> Let's fix it by ignoring non-present entries when unmapping a folio. As
> the folio is locked, migration entries of that folio do not apply.
> 
> This has low urgency, as it requires a failing COW allocation in the
> owner racing with migration or memory failure in the child. Let's not CC
> stable.
> 
> Fixes: 8c4894c6bc79 ("hwpoison, hugetlbfs: fix "bad pmd" warning in unmapping hwpoisoned hugepage")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: adjust comment and description ]
> Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
