Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808247;
	b=m0kfaOidY5YHtwYUEsYWJCjJN+LpKgzJAmxg17S4Q7utTN2zaYfggJkRPKKBTySDGZ6N
	 DJ4O+l7CLzb7XJ2QS8Dm5mR+ZIR7fqDUxeqUdUpJnQu+WoDaMIpyArN3jc9ttGQu4E5TZ
	 bBanFRj3uQxGLNvy+XXxYaGnszIUm/P26ubNDUzW7++A7HEfwG9Ln2b3wjdIQapxMn27V
	 ZmNxEKNf2SSNbK8cdlea6cIYTy1CkOlj/u2hjVV/TBbOUWSEQpaWn+0xuA89LgYdv6nBI
	 4+MpGSOpFsSe+e22dm3gaRoyB5eUeAwLmFDgZY+Qi2sRYYtFdUREsFD9nAgqfUmb6xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=475GpAh8Vf/GzPh8q/tpkd5RgH8GSo0mDbOW9O+6uwk=;
	b=SE09DFNtk6NEyZW4YJFoZJcWxldwNadgHfJB9V1UjBGx4Dcz+tigz2fnHF0tQdkwQKVl
	 bEWjwXa7165LrqjgC9SDjfZycEXUSVMHnITPaWlZR7zV5CbDng+rozPDwTdn2U0rfSAWm
	 L4Q9ZSPdk1wnjoBuYl3vnwtjayonXJLgmL54nykeyBEb5C4uLYYqPzfuf3QjGbvakEX2E
	 DPFabJ25Uf+3LeIBDeOW63Sltjy6qmrgjp0r+0Z53I9oUYlFD74196LMH1ol4RsdZsFSa
	 ZslbypC1wl41MS6/lizu51YInBV4MveV8HFPuTEnZJ47qwP9qJY1YebOJaNjlex8PVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hkseM6Ed;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8940606A334
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 09:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8940606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hkseM6Ed
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so6486525e9.1
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 01:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796808245; x=1797413045; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=475GpAh8Vf/GzPh8q/tpkd5RgH8GSo0mDbOW9O+6uwk=;
        b=hkseM6Ed96IGScKgGEwspqww3CeBJGH5BZjfmBRb5mGJsUF3SPer1wFAVLQkZdYAqh
         0Y91uiDMn1eGK0S05rEC5MgJuU+M3lLWChKNysuSYsFSD5piirzao6SD7nt+a6ex7gVS
         Liy3rIGgN5wsX9U/DwoTooYK63s9s2ROq6EpvX2HFF5tNa3k4wpEmk0kQMW285B1hQpR
         QGkBvUWVdvs4cHqsn02ck+mgvJ30A1G5qd5hQ4TN/bJz0pjpmt5C1WV7zYYHsvBtznah
         JoOA1j3WS4z9bKheuAOU0YVxyoomAUv9BrKDH1yKr/2wJk6KdgqbebwaePL75tYVVTQI
         E+rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808245; x=1797413045;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=475GpAh8Vf/GzPh8q/tpkd5RgH8GSo0mDbOW9O+6uwk=;
        b=HvDLULoy+85SVKBa3Ci61hhfNAdPL91aKD0p40dvVrHmdEogMtMuJsAGSqC2cu3DQV
         qLGoFEwI9evvW7hlR32HJ6WV4bCnxu5rm1BWsi2EuhBOt+cXjxXEyCeTSizMVfOSmUVC
         c1QQvefWAhTQGVOKMrOB+YKjUIKt17W1qkpsLyU0oX+hN5etyziDIDND6l4D2lBP5nMF
         rM/7Y497dcf+m5LUCK8lAP5TDjQ1ZHqWfHNjaL2Wy9VVpaiIbBZn2DQp/nQdV7qF9yk7
         ACl8Fts0QlZovCrODpYnimjbZmNNY4BTRZHLCl4yWG0rKfiGDIqX+j2pysUnRGH1Pz6p
         mhsw==
X-Forwarded-Encrypted: i=1; AL+hErEPdJDHbzeQrEmyFVzbth7Iij7W4gkMaoBX2NFo7o2ZXOJuYd+TFv/0gqc288uH9Pgrak7cO1ALILk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hg0nQb/eMN8YD8z1IG8oM65s4i29fwT8Tzq4MLAYvfagas/26
	/Si9IftlzPy75wVh3pfwmg6L8bcl0rmhC0aLhu7SzShVi3Th5OVHJpSe
X-Gm-Gg: AZFdTZfaczq6Uc4DrN0c+FCAlsYBdwX2kuIcFhdR8pLO3IIXnoJ/WZsSXNRWgV1gLPD
	X/eCxZmOg/QZS+uETP8pY6UknI8qtfIExzaT7Vr/8bY0LZtIRYWcCm7Z/9W4aF/81SqwbDPiTh3
	VMu7DGrLL+ZWXWs4jFeUtQorWigaok8NCOAtVR1h6wFgbdWhS4i73zgONxiDfzOroep6yfaHUUQ
	URXiOXHNrRD7CNL6ww+jkNxyw5HH8UtSVb6AAq2Mug12QGThY3DaeRmIc+6dmS9tTsyycPqWgsT
	/rJh9wyiCcqu4iojOPnWuCES94DIY3dBb0LA29pQ0hx7ffRLf01JVC6pWn1FKKELO+dsdyPOzY+
	+JEc+a1bRKGJrYaV7K77SmXnRxeE2S22noEuxe0mjpb51vnfCOYLp7CdWTOHzKBcYIAdPnHZ92d
	e4hlX+8MBmHH0QBLOsBLTOg/8WyIbTI8IUsjN8wjIrmK7roKRWdncqXzpkjaX2OOg1a9n3bC2fA
	s+DgNtemyLrXKlwDmIuRikC44Vy/1oigrjyGyw2fBI08WF2GZZjRdIE+rdbSGeE6zwF/7Qc0VlD
	85MaCPYKAKPpnabXlk2CUVEofsdO/2uPxqWeTliYVrMhtXZ8G2q3DBxz248RvCrAt1p4MZj2haV
	F
X-Received: by 2002:a05:600c:198a:b0:4bc:78e:3a81 with SMTP id 5b1f17b1804b1-4bc0ed0dd74mr34720085e9.3.1796808245012;
        Wed, 09 Dec 2026 01:24:05 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0edc66a1sm32988415e9.2.2026.12.09.01.24.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:24:04 -0800 (PST)
Message-ID: <6c69d72c-9dd5-48a9-8b68-09f37c95eaaa@gmail.com>
Date: Wed, 9 Dec 2026 10:24:01 +0100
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
Subject: Re: [PATCH v3 27/33] mm/hugetlb: don't unshare PMDs without PMD table
 sharing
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
 <20261208-hugetlb_fixes_2-v3-27-c58829b0625c@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-27-c58829b0625c@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 3:50 PM, David Hildenbrand (Arm) wrote:
> When we split a hugetlb VMA, __split_vma() calls hugetlb_split()
> between vma_prepare() and vma_complete(), and hugetlb_split() unshares
> PMD tables in the PUD_SIZE interval surrounding the split address. When
> we register a hugetlb VMA with userfaultfd, hugetlb_unshare_all_pmds()
> unshares PMD tables in all PUD_SIZE intervals that the VMA fully covers.
> 
> However, on ARM and PA-RISC, vma_prepare() takes flush_dcache_mmap_lock(),
> which is xa_lock_irq(), and hugetlb_unshare_pmds() calls
> mmu_notifier_invalidate_range_start(), which might sleep. On s390, user
> space can make ALIGN(vma->vm_start, PUD_SIZE) in hugetlb_unshare_all_pmds()
> overflow to 0.
> 
> None of these architectures supports PMD table sharing, so there is
> nothing to unshare in the first place.
> 
> Consequently, splitting a large shared hugetlb VMA on ARM or PA-RISC
> might sleep in atomic context, and registering a hugetlb VMA in the
> topmost PUD_SIZE interval with userfaultfd on s390x stalls for a long
> time with locks held. It doesn't make any sense to try unsharing.
> 
> Let's fix it by returning early from hugetlb_unshare_pmds() if PMD table
> sharing is not supported.
> 
> This has medium urgency, as unprivileged user space can stall the system
> for a long time on s390x.
> 
> Fixes: 081056dc00a2 ("mm/hugetlb: unshare page tables during VMA split, not before")
> Fixes: 809cbe72ace8 ("mm/hugetlb: disable PMD sharing for UFFD missing mode")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
