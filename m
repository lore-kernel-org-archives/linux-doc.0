Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383756;
	b=ZGi9WD1HM+io28xCFTUj7pArJ4+CaFiXKbgsd1PwbORu58iXXO1UHoHMPdrvUr8LSme5
	 Ar3kUPS+mk+ltSqmQ+of2/o7ahfZqyhvds/XVbyBsladss6IHLoFSTa4itRkLg/uW6P71
	 /JqqrN+UO/HoaO42XPjVh5AMRnyVbd7+62fhO48CpXbhn7Gd9XZjveVwuZbQ9g09fWn8v
	 PcFnDHwwdfynS7svlKybeGFxa1wd13ohc6zlKeGKFIUmKNdjYLNFCkElgnxgwbaSpHemc
	 K1q5KH1FeQw6ULqyImg4VBdjNAWp/RWAi8RuKkoUapfyRbobUQeOCHWXQCm2Y6YTihg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=wRpTC07X3Qf/Q/SMmvK9ZGdUtPhrjYNVYcT/uOQ7voc=;
	b=EUuQuIgk0ox23usLSC7w/jludCDUHK+XYYMeL8W+b3Ca9FcXUfKjOT1oTBi9aoXXtID1
	 u+wogfJLWxMSKke0b6XSewiPofwfTciZ5Y6NRc7sE7a0aRLbih6NhJwApsOMJxVTzbEEz
	 OiGRD2K3jGX1vkL6FfptmycqWIrpyt/7Y5sq9eOLeCAV9XHO6mVUbFo1t8ftKp74ruLYE
	 9cCCUJM8nNiqPisQnBuB6fkXD0x6YS3sUme4OmbXHkKITEc3YYmLYS6d5QXXCPwjRvUOe
	 WUrIPcxgT467X6U6o0uQl/dQeReGpMeFMxTwTx8jdE9P9PCMIiEGRzux4XVDV/L4KWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J8+MiDdo;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D693606A32D
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 11:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D693606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J8+MiDdo
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so493734f8f.2
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 03:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383755; x=1796988555; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wRpTC07X3Qf/Q/SMmvK9ZGdUtPhrjYNVYcT/uOQ7voc=;
        b=J8+MiDdox11yUmQkvBbsdZRxn0n2OwX0mpLis0achIPWrvvqkpeZi9kIk0wzrLlVQO
         EeFuQLsog9CHww2ErWGMkCwilQmGV81MsSQihevy0EwZUfxR1Sjbbwht0zaxMBz78MBk
         hmGgPzaagUIt696amU0rL5zu/PekkdPUyM6Pt33UpTJQQ2nJRO6Xprqwlc6X1H+1Ra8w
         UGmorjwltLzKJsVzH/MWc0pWP2vpxXuxQsiHYNnUIuqmdEkiPkgRdejMZFaG1XK+ecoy
         zCjRbUyLnBLad9FsYsnt6qbNs4nyVJWKI5EY6daLiQC6WPvzgIiN62bgRzeGnY4Bx/eS
         HuWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383755; x=1796988555;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wRpTC07X3Qf/Q/SMmvK9ZGdUtPhrjYNVYcT/uOQ7voc=;
        b=JgHATbhOK6mlLCpTCDr/dWj6r9BLV6HFqcnx2jzUfe7Qt6t+FKbg79f20wM79QzRrZ
         F+sTfggeIRY1v+TAAp6+i/0pIoS6KNu6Q7KXmOeTxF5WXGmpLbjnwCqNilCdoGL4W4Iq
         lSXNm3p3GQQLNrnZXQ3tfZnD5OmmiJR5jr82PofN6nWLd/DTW1lS/H3nkYT13Infw0gO
         GALptryxV+yZCQT1YbgOooKc76D+2n/67LvYxRrgYrdq0GR1sXz7Duz2ho+rOyz5Zw0G
         yn0yS4dvrJ4r5z1Z8DIZSj3A+T1Br64+cyvB+9NaIKhePeLnMMQzWJhdOBYjWCRe66qP
         OiMQ==
X-Forwarded-Encrypted: i=1; AL+hErHOeo8O6+yei6O1vijhqVg4LKmshSVw9lL+/OvKDqyAlrMEgswOUDfSCIdhbmO+Ax50FzCH0ax0YVo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/eU0dhHEVmErEoeObs7NbLRivhrFkC3U+Q3EneGaqbAvL4ME2i
	v98RMXqhy7EGjiIIBz01vsGN5ItAqp32welwApz9j9Ti8Tp/GcbF4Wut
X-Gm-Gg: AZFdTZcEmjBHZ2851NI8lromAaG51mWYYcB+QHg2WuYWYPwojZf8KnVqnXgZxD3NxaW
	SP5QahRucU/6fj2aHAACrBiqDf8RSI/411zqkb29oDT9cWP75pBGtNr29NTg4SxIzmxUheToxAJ
	xVbui1Q1/hpqk85kbeWoewnSNOG0hjjqE4SKWQYJfFY+ie62MgFbtelWpWnrKHeH8PUlLtJ7lSm
	MDMXqbXKJ5r43pDQRdpkJB2rGJGkgAtuxEY+eS9VfwCWf8eQjpiEtZ6K6dSlyh5mFJ4/aQhme6u
	gcyKtPEwsr3dd1Isovd1XeLptZXJ2aqOgb9W2+qs0W9m7e34JHteCykOXWkX62KjXZEzpOqHoWi
	8KcPpzluyfTcFDGEvJqjY4Jj38PCPQxslvxfui+TQAbMQrudk94EkWSigsagDSU6/1cvrTWsfmh
	86Dpvez1lL3kh2Zx8CSI3arqMxxxtQhbajyjlQW5OcquESSRIn2STepiUqQVpJZpm2M+hnbRbjc
	Flj8J9rrtyIEf7PEeYQwDVE002MTmoB8OLYDExs1jLkj23mlTT37wiODRNeoBvw6cC5PVXI9R4c
	eOLD9W54xIX3Kcz+2pySnQ6xdiUVVKbLjnop6Xh816aQZn7qHInCvpg=
X-Received: by 2002:a05:6000:2011:b0:4a8:cf12:6f34 with SMTP id ffacd0b85a97d-4d1e236036dmr3652946f8f.4.1796383754713;
        Fri, 04 Dec 2026 03:29:14 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace7csm4380050f8f.14.2026.12.04.03.29.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:29:14 -0800 (PST)
Message-ID: <fcfa0220-a91d-41cd-b222-a8ff373b3808@gmail.com>
Date: Fri, 4 Dec 2026 12:29:10 +0100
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
Subject: Re: [PATCH v2 25/35] hugetlbfs: zero all hugetlbfs-specific fields of
 new inodes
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
 <20261203-hugetlb_fixes_2-v2-25-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-25-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> hugetlbfs_get_inode() initializes the seals of new hugetlbfs inodes, and
> the hugetlbfs inode tracepoints record them.
> 
> However, we don't initialize the seals in two cases:
> 
>  (1) For the root inode through hugetlbfs_get_root()
> 
>  (2) For an inode that alloc_inode() destroys right away because
>      inode_init_always() failed.
> 
> Consequently, when such an inode is evicted or destroyed with the
> tracepoints enabled, we record stale seals, and KMSAN reports an
> uninit-value.
> 
> Reproduced by closing a hugetlb memfd with seals, and mounting and
> unmounting hugetlbfs with the hugetlbfs_evict_inode tracepoint enabled:
> the root inode reports the seals of the memfd.
> 
> Let's fix it by zeroing all hugetlbfs-specific inode fields when
> allocating the inode in hugetlbfs_alloc_inode().
> 
> We can now drop the manual initialization of resv_map in
> hugetlbfs_get_root().
> 
> This has low urgency, as it only affects the tracepoints. No need to CC
> stable.
> 
> Fixes: 318580ad7f28 ("hugetlbfs: support tracepoint")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
