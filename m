Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381188;
	b=E4+J0ZpHZvVuRQweFe4N1JBgtuVMwY8TNgLhJJMkX0C0MBWOUBDgB9PlWz56SiMrj874
	 Uh77UhiYBW3kfAZfr5VqyRBnNB3PxIBIL+Bxq80ONL8AcFopqHvmlOCyYVzNpJhdrYhJr
	 67j3BeHLRiFtt5KTRh3566BtF7pnoO6frxXqAG8KMKCRw1zDMzPEmw6/yAm4DoLOPFBzc
	 H179kr6MAyJMGGhnmhDhJ5gK38EpKZM+xF09LqyEgOYMgyUesYmPU98MNshF9EdmTCOmK
	 VXeBvPtlfyTnwTgQ7YfKbaVIiUldtQMHs2aIgtxJ8FjIazdlllLvDsWYBmQ1dLVJGCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=aP6RHGx/CPiCxWLIgvTPyhQadUZD9Abh/sHODw3QLco=;
	b=jHb/QOYka10dOvY4vAidj4p8uoDsddrP+5dSqkmtzW8GOpY24X9EkScIwYRP+LkJ1TYw
	 9CK5llyFFflZ6kU0fkqnKjcKm4LyqeyBqCaXDo9Ir9f2QRQ4cMJcZjDpvcbUhOGepkz0M
	 qHEHZcosq3IFx8708rcp2AJ0FGWx+D9oG5BAsWAAHFUsJVq8RyNGVaevL6H6mM8C+8xNQ
	 mebraGKmCSYcOCY6is7pkPoDpOJltxwMZgig8B2IZPz/rPMcqrvW5UYiu0HqD4xdc3YQH
	 OBvTVlUAteGm8quqNih+yK0W63Zbe3oWRL85055jVn+gzUoN9w3c+hIhan/1pjjUEeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ppuL7LQR;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C65B3606A330
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 10:46:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C65B3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ppuL7LQR
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so14178755e9.1
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 02:46:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381186; x=1796985986; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aP6RHGx/CPiCxWLIgvTPyhQadUZD9Abh/sHODw3QLco=;
        b=ppuL7LQRLQU4mFwpLUo5iPvW7I547bftAg5HYCVXfW8bBEDmj1z5eEramv5xOLhpqk
         9iltC1mo7VhHnMwpSO51JQXKAz8aIKmCTyXjIu419Rw6c09Ute8Lz07NfLUzu5JNSYRl
         y1W8RbcIl2SO1VCH22TNYDOf7GwyQsKLdDPw5Bj/74fO6kOBnuguRZ6qJ1KEGXOK1U/T
         mKU1Im7XDuIlGtL1PPbUgTrnC+8mEIARt4PJ5f6PGFgDoA0nctPy+gYJAnTM3ZLMDYgU
         9docEn2MiUivLMWA0lQ/hpBtMeU10HSci7AP60b00il/5MfVOB1lKpavRagqnnauKlZ/
         OwNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381186; x=1796985986;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aP6RHGx/CPiCxWLIgvTPyhQadUZD9Abh/sHODw3QLco=;
        b=m/5Me/8w9/7PGiPPMb1EEqhwFD/h1f8pSNkKGmqOzINXk7M4altvviPB2jHdf3g1WX
         F3ejio2OTk7XZOFN0q1nuTXUPSryDp60bB2sdUxM1qMOjARNeot7f2qY6NaAP0gwdWlu
         pcuk6yAO6PWgZjXUQE256E0juiOhZGk4YGOHePDJjONiIDuSiMV252CZcStpv2cg5gdU
         drXKwUOIWYO1yfnj1GmzNfXgh7GjbWABJGMd6o9xup/V1zKEDmLEZV/m+b2Z+bK8HilC
         D/iQoe+dwDVH5RMtOue/SpoS0TkZMcT7T/GY/o1bPFW+YlhrvYyxm5W/9tSnmESKQQi6
         PfPQ==
X-Forwarded-Encrypted: i=1; AL+hErECXBuTiIYCiUhrl1gdkinFsROFl9EFOa022DwFnRyfoBa8T+h73lPvUSdCoV7+iMyx0cLgW+VU4es=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zhkvoh6fUWa9m3yDFe3oHWfv0QHWvUVsudpiP4svvBFcUn5xH
	wCS2XqHROUQPr+1nkJBe4j8C6xVqLpD95iLmjwjwWSEFJyBxK8f8YnRO
X-Gm-Gg: AZFdTZft/m8my7TpM+v3Xrg3K3WoRjxturjd49gm6PknN7g8c04Iz4HWcOPTUanBKkP
	goVtn+m7Xao0tEa9LVcx61ZbNYFy5eS9jWkapYnjq0kHADytBbZzqtu6xbLYSgLvd00lp+LS62d
	0ULcBD2VsT86TiRn0vXrSb+MYo5KA8tHCQeW3j0UGYOQFEq+MrOJLZcm6WyZ9LN8qo2E72Dilpz
	fjuKwzh2cYklnCmbVwuiW8CD8Iy5l8ciNuidotUBxZhSoaNPM4zmmXoDoWnCzZdUaKHKrw+bumi
	VWceQa2uwrlvvhe9wBvT3OJU5s46Pp9k7U2bRXdPqaNbm26y8HwMgJN98SEL9qwQ/OW12KJ+u+i
	ZbPtzqHDie2ldX69UdQABvxhrWAe0N6epM2RYuM+nwGveueUGCXXJY5g7Q6atW3Wrn1CT1e028I
	zTe2VqQPCggBUxfvHDcW2+Mop3mvREEEWbzL0Gb8eLPDJPYLidT9icKz8CGmcYwxQWm2SUZsGwV
	cTamC/ByXuvb6pBjJkVJ0XfEjWGxODCzTpajQVDr1JbgNyU6KUSAbrrN2tutmEwPTtgLugo+mjG
	QtpusDu66RbQKJ/ChPXAWRpLipdIUC9nvXNhh6rJGtODToF4xFVZwoyn
X-Received: by 2002:a05:600c:4743:b0:4a2:1960:6fa with SMTP id 5b1f17b1804b1-4bbeb851326mr27208375e9.4.1796381186066;
        Fri, 04 Dec 2026 02:46:26 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6bb90bsm28592495e9.2.2026.12.04.02.46.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 02:46:25 -0800 (PST)
Message-ID: <5685aff7-3c37-4316-a3af-fcfe59b6e2bf@gmail.com>
Date: Fri, 4 Dec 2026 11:46:22 +0100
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
Subject: Re: [PATCH v2 09/35] mm/hugetlb: free surplus folios of other nodes
 on free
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
 <20261203-hugetlb_fixes_2-v2-9-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-9-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> Surplus hugetlb folios are accounted per node, but reservations are
> global. When free_huge_folio() frees a hugetlb folio whose node doesn't
> have any surplus folios, we currently keep it as a free hugetlb folio.
> 
> However, we might then have surplus folios on other nodes that are no
> longer required for the global reservations.
> 
> This can be reproduced with two NUMA nodes, nr_hugepages=1 on node 0 and
> nr_overcommit_hugepages=1:
> 
>  (1) Allocate the single hugetlb folio on node 0 from the pool.
>  (2) With MPOL_BIND to node 1, mmap(MAP_SHARED) a hugetlb memfd that
>      needs a single folio. This will reserve + allocate a surplus folio
>      on node 1.
>  (3) Free the folio from (1).
>  (4) With MPOL_BIND to node 0, fault in the folio of the memfd, which
>      consumes the reservation and allocates node 0's free folio, and
>      immediately punch a hole, freeing the folio without restoring the
>      reservation. Node 0 has no surplus folios, so the folio is kept.
> 
> The pool ends up with a free surplus folio on node 1 that nobody
> reserved:
> 
>   HugePages_Total:       2
>   HugePages_Free:        2
>   HugePages_Rsvd:        0
>   HugePages_Surp:        1
> 
> Let's fix it by freeing a surplus folio of another node when
> free_huge_folio() keeps a folio whose node has no surplus folios, using
> the same rule as for the folio's own node: the free folios cover all
> reservations without it.
> 
> With this fix, the surplus folio is already freed in (3), as the two
> free folios then exceed the single reservation, and we correctly end up
> with a single free folio on node 0 and no surplus folios.
> 
> Note that the freed surplus folio might have been required by a task
> that was bound to that node. But we don't care about that: reservations
> are inherently not NUMA aware, and anybody who needs guarantees on
> specific nodes has to preallocate, like QEMU does, for example.
> 
> This has low urgency.
> 
> Fixes: 7893d1d505d5 ("hugetlb: Try to grow hugetlb pool for MAP_PRIVATE mappings")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Tested-by: Hongfu Li <lihongfu@kylinos.cn>
> Reviewed-by: Hongfu Li <lihongfu@kylinos.cn>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/hugetlb.c | 31 +++++++++++++++++++++++++------
>  1 file changed, 25 insertions(+), 6 deletions(-)
> 
> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> index 662cb87fe740a..5984377160d37 100644
> --- a/mm/hugetlb.c
> +++ b/mm/hugetlb.c
> @@ -142,6 +142,8 @@ static void hugetlb_unmap_range(struct mmu_gather *tlb,
>  				unsigned long end, struct folio *folio,
>  				zap_flags_t zap_flags);
>  static struct resv_map *vma_resv_map(struct vm_area_struct *vma);
> +static struct folio *remove_pool_hugetlb_folio(struct hstate *h,
> +		nodemask_t *nodes_allowed, bool acct_surplus);
>  
>  static inline bool subpool_is_free(struct hugepage_subpool *spool)
>  {
> @@ -1767,6 +1769,7 @@ void free_huge_folio(struct folio *folio)
>  	struct hstate *h = folio_hstate(folio);
>  	int nid = folio_nid(folio);
>  	struct hugepage_subpool *spool = hugetlb_folio_subpool(folio);
> +	struct folio *surplus_folio = NULL;
>  	bool restore_reserve;
>  	unsigned long flags;
>  
> @@ -1815,19 +1818,35 @@ void free_huge_folio(struct folio *folio)
>  		folio_clear_hugetlb_temporary(folio);
>  		spin_unlock_irqrestore(&hugetlb_lock, flags);
>  		update_and_free_hugetlb_folio(h, folio, true);
> +		return;
>  	} else if (h->surplus_huge_pages_node[nid] &&
>  		   h->free_huge_pages >= h->resv_huge_pages) {
>  		/* Free this surplus folio that is not required globally. */
>  		remove_hugetlb_folio(h, folio, true);
>  		spin_unlock_irqrestore(&hugetlb_lock, flags);
>  		update_and_free_hugetlb_folio(h, folio, true);
> -	} else {
> -		mod_node_page_state(folio_pgdat(folio), NR_HUGETLB,
> -				    -(long)pages_per_huge_page(h));
> -		arch_clear_hugetlb_flags(folio);
> -		enqueue_hugetlb_folio(h, folio);
> -		spin_unlock_irqrestore(&hugetlb_lock, flags);
> +		return;
>  	}
> +
> +	mod_node_page_state(folio_pgdat(folio), NR_HUGETLB,
> +			    -(long)pages_per_huge_page(h));
> +	arch_clear_hugetlb_flags(folio);
> +	enqueue_hugetlb_folio(h, folio);
> +
> +	/*
> +	 * This is not a surplus folio on this node, but we might have surplus
> +	 * folios on other nodes that are no longer required, as reservations
> +	 * are global and surplus folios are per node. So free another folio
> +	 * instead.
> +	 */
> +	if (h->surplus_huge_pages &&
> +	    h->free_huge_pages > h->resv_huge_pages)
> +		surplus_folio = remove_pool_hugetlb_folio(h, &node_states[N_MEMORY],
> +							  /* acct_surplus= */ true);

with Chris's hwpoison check folded in here:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
