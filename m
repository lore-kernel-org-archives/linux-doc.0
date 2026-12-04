Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382499;
	b=nAd4s7eH47lJPtGmWZazQkTejkTtrxeKkhHDFgu/cJOROSvsvxJe+ULvjAeH8wpJP4Do
	 QJK3KoAIQQ3O/s6IYB8PXprjTMBSZ9BQlnY8rD7nr2LWb7DCs0lW/p5IyrpK0zkhD9Zu6
	 D7Ty5Abz+qq1F8fd2M73i0czju2i+8mVwE8atL5/x50B2tnPwtcklrdh2UCr0nQ5j+zjK
	 QOA/miB4ejtzHn5eqeb4tSSKylBH7zINDm65qVV/yCoXLtYBLuj9+2jCtekkNDnF9jdb0
	 L0CjNXZgJgRF+ghYbMZp7gimCbfsWZvlc0CYJlpbqhtE5I7yVMErLB2koGCu1i32rRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tPmHjf+wwd1yN5NFmUUemYASY478EB3ekSD311DnsFQ=;
	b=d4pqIzxyLdbHyy0Oz2f53+5hvseCc+0KWL1tV7BVcp5nh2FgpyW+AceUTucIzQ326/HS
	 Vf4qEwy0RgPlLTV/HroMgRxJWn3QbAhNtUCQ5xCNpfo4ByMxrJwr5wNFJCjZBmW13XACM
	 zP4SnzLEo//P69GO2aEUOrL7D01YezyPG6BOPw/PFm9hDw3YBb7XOkqnNbFkXvo4W3Vie
	 La3nx7VxYVxmojhtC6YN0DHUK6tHsUUXl5XSkMYhD6AFM5u4MT8gbroVVdW6LVMYPYmOG
	 +QjsdehGc3eyF8J/vZMjvG2tekWnAuk5J070Crwi5oe4yk+ISAdMvStQTKuZPP08lqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVmbbv1r;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD85D606A684
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 11:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD85D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVmbbv1r
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so3672925e9.2
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 03:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796382497; x=1796987297; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tPmHjf+wwd1yN5NFmUUemYASY478EB3ekSD311DnsFQ=;
        b=SVmbbv1rWvyj//KO7aDEU5kW5n4vtm6w8zGWQKafl8XykgqEP+MZP7+YcyBXZpqCzY
         JG/EFsU3DZ9G/utG/ReP9kA/EZ3hjHqz1wrPkThP8dFM3/IWVDHqoGa2US8J+5SIvuaQ
         shhVabnmAJ57HsLEJZ/zXUd47iK5skcytEROZHd1hTIYwP68ooGUQxKhhnaBYOE1NPyr
         oh1qlqahqomvod8At6SHzIqAYivmFRsl73wHgvqXTASUa2fJHiXcw4bMiKkA1p8IkDwK
         MeNQgjvGBk+vcEDfCEt9VPwg1iEVwmrhAmzYd/mPxLkNq8vvnt+AvI8XsRBDzH9qYbed
         xfYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796382497; x=1796987297;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tPmHjf+wwd1yN5NFmUUemYASY478EB3ekSD311DnsFQ=;
        b=hkN0n/3i6dABoazUXP4c0+EnbsJLCOy89uvWAM03SKTL746EfrEzJ/EbtdH063Uc2d
         Bh8zRs/KVQ9LXEGHleqpMRE0MkTLjUtAfcL2Jyn/kHK3RvWOz/z/8OL38hTvp/WEe5jf
         fLo/rSNuxwocsM/7CzAaIlDsCwEvkvD5qRmZVoaVbY7FWWaWlVlP6v+emhAuCES8TGDx
         puflYSL3Wc1INZS+2biNIdIc5V0J2rfyMLr2Yb7iA+CeOAzBKQNXDyT/QjMHabRYJg73
         F4sOi4eZm4BP1U9ggobbSzOkozKKHKvjOEuHswiCHcKxaSospqj5GjkYOmiCab9vO1VQ
         IKVg==
X-Forwarded-Encrypted: i=1; AL+hErFF6rlom/Ymyq3I+M+y81C0ERH17J6WJ/j+HthSr7hT616kxp2EkUK7CbgSKxZ5gAOegxZ3pgwHGfk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9J7MbjWpkdDs/fYp0lBU681Dn/9yOquN+/GfC0J48G/I8akWT4
	ER/JNNSETrHb4Y50QgSxOtT9UPiTi/6seMat8qdM6XYvoY/VNcLP5jlh
X-Gm-Gg: AZFdTZcJgIw3ttPovuw3cvvbp25xB9ieySbRxuDuWitB9zFwbzKtqjlB7lsO/IGugVy
	Oe4bODUj4pkpESPS2czcBAGzg8Nz1D3EzAicWCxuWBwrBNqs2Fc2objjUDawbkg84zwn9i+Ky6q
	Odc+qAmpXcNUzFk2tRJ+Izwej7k2A67ITrlG2QzWgD8Yw1/K9lDf5MVhUXSQBFykIu0Er2in1hN
	VM2VT7IFBBn2Nrkk+K0SUvjJ88vExx3boaxWERbfu5hZamumEbUqtqsYFg/hsgCArEaFB7QDwpQ
	J9bwf8PtqDykmVdbBv2fscl779IE1bXr1zsTjOz7uVn7LsPtpBnEjz+iJtL9N2Xs9iLauPGBx+r
	Law7VtHte+5YDgNexQGUcag90AsfcpvSWjQyffijQs8Fb9f1loSBJE4rotcCuGnnz4CaK7QYJye
	Ua/ce9ADOvQCwrTeAn1n1UVZn+5I3n05uIH4SlAPscMu/8hcgRJFP7z/LRXHIIRFn0X8HYaGxiP
	I+R4mIKbZMstWICpEHHlYkpuWRWdrGfDpsSQzhKh0BrRL1G6doILo1681K5STG7dH4xr8Q/NmvH
	sD/5T1Wzj9CTuLgA1omNrqd2YPEhpIrEAGro1beK71svEt5PI3EXEVk=
X-Received: by 2002:a05:600c:1153:b0:4bb:6f41:399f with SMTP id 5b1f17b1804b1-4bbeb8df244mr18800325e9.24.1796382496954;
        Fri, 04 Dec 2026 03:08:16 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a2f98sm158817905e9.9.2026.12.04.03.08.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:08:16 -0800 (PST)
Message-ID: <5d1510c4-0e42-4bf5-bd46-8a3ec8bfecbd@gmail.com>
Date: Fri, 4 Dec 2026 12:08:13 +0100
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
Subject: Re: [PATCH v2 17/35] hugetlbfs: don't overflow the pseudo VMA address
 in fallocate()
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
 Sashiko <sashiko-bot@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-17-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-17-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> hugetlbfs_fallocate() allocates folios through a pseudo VMA that starts
> at address 0 and file offset 0. It passes the file offset of the folio
> as the address. The reservation code then derives the reserve map index
> of the folio from that address. Confusing.
> 
> However, on 32-bit, that address overflows for file offsets at or above
> 4 GiB, while we still add the folio to the page cache at the real index.
> 
> Consequently, fallocate() of a single hugetlb folio at offset 4 GiB
> consumes or restores the reservation at index 0, messing up the reservation
> accounting on truncation and eviction.
> 
> Let's fix it by setting the file offset of the folio in the pseudo VMA
> instead, and passing address 0.
> 
> This has low urgency, as it only affects 32-bit kernels with hugetlb.
> No need to CC stable.
> 
> Fixes: 70c3547e36f5 ("hugetlbfs: add hugetlbfs_fallocate()")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
