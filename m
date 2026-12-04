Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382050;
	b=Re6vG1yjC18kDsJNx7iHGMSzS12HDE7/N+fBTT3K1vyvjAGifhtzHLWyJmT5fD82xEnh
	 fPPC9R61pFdShQTlQWdTtBMBHR5WKLmiBGC4W/FYpNwXTV4v77n9OxektaCb4tu8vlzCp
	 kXbPs8f/PkvrXLDWdIO5itjRuHdLsJNIhI7GuMytYHtaOw2mro1A04oIpwLWFFOAJnFHw
	 81yFsAyNxHTizBRTIDLu/ioymqXvqLJjhyoj+9MfUQ7ONstMtntD7zSC0kNiDDlHe1zF5
	 CaGR7sVGl+mRpY/yuNVtVh1tNztK8pyV9+UydJUcG+LiUCaEqbDmcVnXatkGBdR+ggQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4n5bwzbGBtEDRWqfxb1w2bfC3Hg3URG+L3o0VJaPJAI=;
	b=Xdtmq3o9dA6LO+JDLs1cERZ38UtTZk/CBSA1Hulzl/AYoHAdvhMHST63eArWKc4hasOP
	 SS/orgPi8KrSPrgM8Es7BHGtiWKfT6KnnkNyBiOo8Ps9kGTLbE76kaD9z29XuQ61q12oL
	 cGep4lsab+ZmKm8xnq7fQAoGUnnh0MFPYIPe12kX1lGhtk7vohqGZF/7xIUxryS8SWszh
	 VztjnAG10E17UBFFR+Yq+mC1InUz/kBswK8qaCjI8YS6lRA5XA6bH8ByX6YNuCsAOPkJv
	 +Lk+5Nk5RjKRveoDC7F65MTZ76pGsBYQRdkZH8qWhm1W7Y8ORERirkPPstuWq04ofPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xxlkhv15;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 795D3606A322
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 11:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 795D3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xxlkhv15
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so5239765e9.2
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 03:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796382049; x=1796986849; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4n5bwzbGBtEDRWqfxb1w2bfC3Hg3URG+L3o0VJaPJAI=;
        b=Xxlkhv15E3GH1fa6ybL7dkK01x3NZw2FQOt7g57h6T8+jyH1Q4O6b4BKupCZ8Z2l79
         uauTv0RMzC4t32A5FOkn/IAWt+tEQFfxz3ecXe32TXcmhLH+TGjxfKDuNRGYKgsF1+dW
         ia/nyzRb9RYNbIEjsRnBEdDNGD9pvN9WrmBUUXk3Nwr5i4or+tYiO5LTLHy+E6mwmvcE
         VLaskKBS/46ja1cGc7q3cavk3D1WwgrshNrh5/yXrsNCds7RB7aa4+UmeAyRApiBOtDj
         0LJe0qoxr+RGXO/x9i/ZoeuwDTIypBQZhCBX2qhzrfrcxMtyeRCVZ90S/cxDh5iIHCy5
         GhXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796382049; x=1796986849;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4n5bwzbGBtEDRWqfxb1w2bfC3Hg3URG+L3o0VJaPJAI=;
        b=SiWIc3hGINblnuwBUBf7Lmt39yOLNzy7q+FhrC03Jf8brZGV3Mr4c4PjwxGcWHnL7E
         gy6dvD4Oj5f4tj1mNGVRWztxObu4m15ZKy4lF3g0IBkaeXPtsZDlAFr1WOyo/KKZpjPf
         dOJFAuxk8BBtgnHMmR81TjKDT4JUQfhCvYNKKQ+CX5q5wQXjR0sxsT1T++aI9zIpyhi3
         n6jZcgeYhfTF0C/ibMzg71X9R/B8elGXlGW7n3JZriF5qkyxEnURkgXMboyT7N2rTgOt
         EHgF9YRoOkMxuBmqXDvHJlfaHf20v6i4Xgi0+8lwcseT6KllkkbDBuigHVN4Q8EQQJOP
         KjKw==
X-Forwarded-Encrypted: i=1; AL+hErEApwt4SBkRiMu0hKMUm+bKxQqgq7dqTFWGhPHSdLZzlFszc7hs2l1KXeqXyyVdrYx0qWVJfPyRh94=@vger.kernel.org
X-Gm-Message-State: APuU4Z8GC/2QF+ka07Qz4w6gBCXz616uRjkL9VnmGjHk7Gvy3PhYy6sS
	lrwFPHmxLcOHYXu2lChD1rH6xfP9UknshyT6li0SK/OsshzChE4NuGar
X-Gm-Gg: AZFdTZeiOrQD84z43emE7E717YY+i7mqGnGxkE59R28VZ6x8J/sarKteLZBL9knAKBP
	FA5/BQOpBgLh4zb6MxTmWXHndWYT4cerPxMCc/pTeFVkfiJfXESLOWrywiXp+BB3Zg+8DS3bsu2
	MhXOcTKLyLDoB5P4FB37IZ7V4rD+fbQexNs00WnZrJByXyEZzgDKXpzwur6n0btp8nQKiZynJ24
	ztzp0i3TWitdAv0rmRXqBq7U8eXOknQu0hu+K0dlTyOHmn4ilVheXMMT2W23W+bOh5qJXqHyq/1
	5fKSW/acdsls/7fHLBMDXKFJB+mn10EhgBTrexyrV7lFAxYDf9z7suhsJ7q4LPsJQFi2fNU3vv4
	LYgYLnmDrIaWejtd1pJ9wBwq2SHtt3HKs4ZnPWMQ0K525OnkKG1tIIJjxHwwpqlyzi0Jy5UR+aj
	XzSycsv+tlsVRFwW/J0I2rg/FhEQmmaQ1AkWR9HH2AEpzrOrQZ9JWMkhDPaGyqY3gmHqfxU2uve
	a1YxXULQs9uFmvSn03kQFDj+wZa3COlA2Jj6Pih/9+eSuoOUcHm1ztgJMlxqY2rYmIIOgfB/y6M
	o0BBtu3Q7tG0I2k/SHz3x94F5g5mRnfA22XdM/7rPVc/1FybG94GQI5sF9z/m+rZHg3HE2ek3pW
	R
X-Received: by 2002:a05:600c:a49:b0:4b2:3c81:d1 with SMTP id 5b1f17b1804b1-4bbeb8cf03fmr28070435e9.5.1796382040253;
        Fri, 04 Dec 2026 03:00:40 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6b5fdesm24860445e9.2.2026.12.04.03.00.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:00:39 -0800 (PST)
Message-ID: <ae97edea-48a1-4511-8744-3f50b3a8b397@gmail.com>
Date: Fri, 4 Dec 2026 12:00:36 +0100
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
Subject: Re: [PATCH v2 15/35] hugetlbfs: don't zero poisoned pages in a hole
 punch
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
 <20261203-hugetlb_fixes_2-v2-15-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-15-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> Since commit 8625147cafaa ("hugetlbfs: don't delete error page from
> pagecache"), a poisoned hugetlb folio stays in the page cache, and we
> must not access its poisoned pages.
> 
> However, hugetlbfs_zero_partial_page() zeroes the partial folio of an
> unaligned hole punch without checking for poison, which can cause
> issues like machine-checks.
> 
> Let's fix it by simply not zeroing poisoned folios. We don't really care
> about their content: the folio can no longer be mapped, and read() only
> returns data up to the first poisoned page.
> 
> Only zeroing the pages that are not poisoned would need more thought, as
> we cannot reliably identify the poisoned pages; that is future work.
> 
> Note that a folio that gets poisoned concurrently, after we checked it,
> can still be zeroed, and sync'ing with memory failure handling is also
> left as future work.
> 
> This has low urgency, as it requires a hole punch on a poisoned folio.
> 
> Fixes: 8625147cafaa ("hugetlbfs: don't delete error page from pagecache")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Reviewed-by: Jiaqi Yan <jiaqiyan@google.com>
> Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
