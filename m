Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381414;
	b=Gh0FEKvElhyv6TUdcEOhbMfUIZ9HULJklSIOaoOP4rUKL5j7/GlOYFfFk7IJhqsMP0Wn
	 coeQOqlqJOxu5ghapQ18EPYIbSiJGdykSfQdXaTTLoePfKYKD9UQ6bQiIZxqKmUS1RWX6
	 Pl/DMB6fbh6+Saw3ESbErNM4JcISEGaQkgdECmjjaGloyC4nElKEsUAtRM2VJ7JXFudef
	 KZHmEhPxbYUOL5yx1/MuDr6okZ8t3UFKKWRpKCk0DDnNHpHLi+1sknfvgeBuLZYAZ/oAa
	 mcF5hconfwOH8+5WRcZ7TqHf//oMqEJsUX8QZhu+H5cJ9yPcYQ8o3sULaAEuX897rmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pknAtBri9I4eJ1n7ZYbJNbNyFHupqD4EAQU9bV952vk=;
	b=b5j5RN9jpH2asdx0kCK8t/XxJ22Ms+drG8OUnPvohiKZeRaR1PNG5jnevPp7tZ0i9X7J
	 2nFJonyvsw4TItuRgraNTuaLQPMXSTrm0x7TLJpOUG7Qur2nU4lrvUyPAPpZwiBCafShn
	 FyWBHbxFwCQqFwXqTiGGS5zwyFsmRk5XeAFTHM/JqIng3bYUb9EUcXkAW8Rs/fcUvkO5j
	 aLGJnporoz31DYdmR+HYgKFfqgcXHAntqRgxXYxVbXIoucGRNRoN4lWOru3OHYyXCPIHd
	 ZHlQ4qCGC8v2LiAcACHSbaengcJoNpp4cazE5ZayV2GkO0GbFSDFYAkmRk4UfRJ3DRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZeyjwPg1;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 840BE606A322
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 10:50:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 840BE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZeyjwPg1
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48e3b22e971so397274f8f.0
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 02:50:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381413; x=1796986213; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pknAtBri9I4eJ1n7ZYbJNbNyFHupqD4EAQU9bV952vk=;
        b=ZeyjwPg1mOfkj1z+Q5y/dm6apqD79TZGdRuSJl2EvDV+XRxTWl/kW/TU/CG6UtYHSz
         rlUnxU3dbTDd0TNGN8aJftGbiHGhhB4ySBywAbi/qG67+7AZLXQMmPEBZXya7N5SJed3
         zC1eaEWq4uZxCFX7QcCbmHxGtR0oUTSPij00oYinL4/52PFXjuw+1+pv57djKb6Q+HCt
         466G0SRvZIu/Rtp6nLYCot3z0fWfdZ3BRsAyqfYsKbVd6KSzDDeeY+RpQJ/XICeKfG6V
         gNyGJaMw3Z1utYUCC+2Mm+8S9JY3TDdGUYcx8Qlp/kFB8PGd3CYgPNn4xsGUB6QR2yfG
         oGRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381413; x=1796986213;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pknAtBri9I4eJ1n7ZYbJNbNyFHupqD4EAQU9bV952vk=;
        b=MnmcPSXtNbDY23vZMg1Y+M8om5EjwDo6Typ0OUAjAkq171pX6i6VReL3H+icwncNNA
         HAzIMiwkS2M8afVI5tp7BPj6wb6FiUCAZIdOLHwk7Wo3q5RDlGtZ0Mz29XfyC16r3R8Z
         n4Z+toiDi3N621j0KLk6PxvWLg2hrJ//39czwjzbSV+uVVAh4WF2LYMcqrxgEkmPNOGP
         xdCh14AayzXnDdalsv0LEeAWYJXHTkkb05nVpqAA+2Z4ziuCrtiXbSZ6CiubfT3AdVEn
         i0daAV3lGL+fH1ZaSc0ALBrw5yoc6njgbwATwO1YmkvHdQAF2lG0Eak2/DmjlPvpV7NZ
         odwA==
X-Forwarded-Encrypted: i=1; AL+hErEgk0g+GDhy7np97ib/ROdL3SZsWJp59HrpLxy30yKY+WEYp60mWZuKIB6p4e02iyK4OCvvWBBkSkU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+yHY5n3rMWC45tYC6zIgTPvOEpsFqi5kn6q9CYN8p8rHqsLVFJ
	yl5YCmdVUoUN80Sx8VvCVCsZNayhXOuomC0cy4jgOe6JDcPZZs4wtQMJ
X-Gm-Gg: AZFdTZf8I3UBb0h8/s7Ui6njisC2SfuouzeaD9ajn0wLnYyHzlzoMSEb0HlZwUkOz7t
	3YCjHqPqmDUgB60BUzeW3yu7KqHJR5i6UM3QSO1bf0ovrjXYOmb0VfbUJgDuztStG6DA24S8CqR
	GuWkJGYmPe51QNojmq21GTamtNO1mnmO38T7337IRiOM0689XBuJ0pfYy3qnI3MuTsQQ2AOLlde
	CFeVC5Oj0Rn7uu9y5qKbE+3oBSnZhYEkpWwbMRFcluzRF0wYl5m3r02O8kYpVmx5dGHx0P0lxve
	fiiec3APFIAaQhdotratjlNaen1D6Z5pMr5bylU3Hxrf+33y6zAcKo0TspQ0oYfeGKVeObBi7/Z
	iEynn8kO406/+p6Eun4XUBOSMii+pky5PkEARTm1++jSyAOgRCiFDgYUD+w+Hp8TWDMcrQhaPvR
	xOKQL2cAPPuDOuGZ0sDOHU8Csp1ttdkqPelob4aJzdqv9MIuqRsznZSpoA0XOmdncTGz1R7lTKF
	bqvo6e3TGrX5tL+hHg/hVzv6bjvja5xCTORZdBwccfqo+RaqwM9Mvpv+RoqMe/PrgWTTpysz9It
	WHzhuwxhP1WnAGVkFAiGigvYU0hx1RWcRFIG3+FYewqLecMPsFrMLtq3O9QwsRBzJsLu1hMg3nr
	x
X-Received: by 2002:a05:6000:1ac5:b0:4d1:2eca:5b1a with SMTP id ffacd0b85a97d-4d1ea3be8b9mr3236759f8f.38.1796381412973;
        Fri, 04 Dec 2026 02:50:12 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e113sm4767028f8f.52.2026.12.04.02.50.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 02:50:12 -0800 (PST)
Message-ID: <bc31ad1a-fe96-4a43-ae9b-42e2260da7d3@gmail.com>
Date: Fri, 4 Dec 2026 11:50:09 +0100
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
Subject: Re: [PATCH v2 10/35] mm/hugetlb: wait for deferred frees before
 failing an allocation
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
 <20261203-hugetlb_fixes_2-v2-10-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-10-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> With optimized vmemmap, we defer freeing surplus folios to a workqueue,
> which restores the vmemmap and frees the folio, or adds it back to the
> pool if restoring the vmemmap fails.
> 
> However, until the worker has run, the memory is neither in the buddy nor
> in the pool.
> 
> Consequently, a task that unmaps surplus folios and immediately faults
> in new ones can get SIGBUS.
> 
> Reproduced by artificially delaying the worker, filling memory with
> surplus folios, unmapping one and touching a new one: the task gets
> SIGBUS.
> 
> Let's fix it by waiting for deferred frees and retrying once if an
> allocation fails while frees are pending.
> 
> This has low urgency, as it requires overcommitting surplus folios under
> memory pressure. No need to CC stable.
> 
> Fixes: b65d4adbc0f0 ("mm: hugetlb: defer freeing of HugeTLB pages")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

with sashiko's WQ_MEM_RECLAIM point addressed feel free to add:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
