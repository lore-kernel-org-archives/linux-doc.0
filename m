Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380349;
	b=4GMyHEuk7W1W3byzL/HhoRLzglbXV6RMTkiHJvam9+Y/loRFV8noSfPVkMNU/etf3jnj
	 xC+iNU6g1FGrNwfnaN4ZJ24whfBjeCiqGGlvWzPxNS/GuAdVAV7uWmwT/cMfmL3Zu5KQA
	 X/m8GK9NhfnHCAUL1ecAgo97XZj08YQ43ejD7m53enyw+xe94OE0LCceMJKMmTlYgSamb
	 Lz8j/RJTxYHpDbIEHyOxmNWA6q9f+waqoa8qpbTvMU/iDCcj7xJTE6zPaSPNMLEfjNSFc
	 MjJy4Eqw+w1I0+KuTsEPIPlLAfOidXKlv6jDaMzUItjP/SQ1RJgWWq4JBohjMI23OMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=k7Olk++pLkFjRSmN4bPO5XkSLiMXMGbSCTdr0THTXbk=;
	b=BMmm01dPstRGT/8T9p8DlOPNY1GBo8AegBt5+EMGNp7/CEu6kc/l8givF+eSqhdYe8KB
	 t08NSGCdOREE+oB3nvPTlJQVbIbMk5S0TdDIwL17Pu5qjJicTo4tJaIURcUUPDGqKeQLD
	 eqeFRiYRVd+AdJQDo5cwu4s/FCcs6pqZY33cL8Kxgfk+cBP8L2RtXdFhI3CWgvUR8FVkF
	 Kz6NPNSK8PJmzd1vNpF8jXgaqKegqqxyU9/1h6EWcFDH94Nt+g+ySgbN89SXyChUvIBcP
	 MHPC87wNpyT2mxow5Nx0cgl3Yro9pjuocGnk6RRUtIwYTRt8AqX7qoeyVc6V/li4BQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pK6mWhkZ;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A09606A33A
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 10:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2A09606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pK6mWhkZ
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so6997405e9.1
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 02:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380347; x=1796985147; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k7Olk++pLkFjRSmN4bPO5XkSLiMXMGbSCTdr0THTXbk=;
        b=pK6mWhkZvGtI+mo2bYzkMKZVzSEwcVHaRsF54QRq1qHTHEZgFqg4Jv/PxHFsW2cP+Y
         6aOuSySv9GPb5BWlFMe7hKZuU616k/oo2uaHg/Cs6UGpeBcvij1mm5oEkiAaRea+w9DH
         DpKUMHPqwOdOPkNil0Xxy0EvyoO7kDFXUWUUnzGE/vabJiD+0iP7kQMPRMA3lRX2om0+
         eVxaNnsnbLSXOsjb4/b1Cc+w2t0GOlXMD4lgFMKApjghv7pSj1n/QAPxFYtylYme2ID+
         tDB0d2NQF5Fc9OfxKQ6n8eCIpoE5wyCsDcSoRR7ylhfHsF/f3lHS0h56D94CGctdlO+L
         2jHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380347; x=1796985147;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k7Olk++pLkFjRSmN4bPO5XkSLiMXMGbSCTdr0THTXbk=;
        b=LruHSC8XAgqDJUiBzlqYdITkwr1VAJqHUeg9tLs35SxBwZhSpVp0HSrPJ6E88NaZI+
         H3G2cfOJCwY/HYzh/q7FC6LcbvRaJGR+rSuQ2vpI0gKgkwXxsyHsrVcTqhglt7t2pqjw
         9BkNfmKTjlx81zMy3vOBf/x7brUOGoUNeJ+IAJt+kL1WNEtMw0fRMYDcLidKFb7mm/sN
         p9M5JVXGe2+2Cdae7xaqj9Fn8HID0JjWuVcCbPvDX2E6kybQ7HwVZpCfayHThqk/igXY
         H8Z59tcx1+/yqKWDSi6WOymSEG5bESHQOT+1wG8Iwb8EXn0vxOd1wgNJuWzpvxOLW7ZS
         HiUQ==
X-Forwarded-Encrypted: i=1; AL+hErFnIUZ4v9qROYTxCFt+iVeTD57XneBPV4QJzt8A8LiLFMO5W1W0gzE0sbUk1mE2uzJ0hcSB59rlrYc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/0b4aHw6/CC3vsxEE1u5zjQENMJHl/66rMb4AIK4oguEUFlRP3
	Ajo2WuGYT35Dem1kju/Zp6A09bbBD9vTKJ1JYQztIy9PC3hg4mbu3Oh0
X-Gm-Gg: AZFdTZcPtm4lFAugr9kf/ZGL4MfxBATsMrFKNC4QL/AMG0940F15GXWl3K5MfDCeFti
	Ivn66JLJNOC1GNomNvo4L2BUqLt+AdSoVmjSQYKvNExeeKvWhHXpTY8AlbjmGfttVEOdQJ5yhzf
	PMlvSxieXGY5lKDkx9XA2gxJDVdvDIIQ4RqZktp/MNfWm/cp3yTddWFPpnq1ZTzPnt868eZnae8
	iUbvfXGILhCKY6+uOAZuh161kszl8lYnsNLw0HyV5oxCLKz8VdmuPR9YPS1oZhDeKMRZ0BDRG7M
	paQFjsPg2Ce6NPz8n8Fp5/lGLPmZKt48h7oX2kBPXqhNNO2sWiiPXX5MaTlBEqHsTOx0WYeMjJv
	qMujciKuPMOgd22/IEkd6nJgE3byZKuf+Ur2kQC/dllZsMf32DyyEuYtACO2M1lfbg01iG2haGQ
	Yvcqyh5M3mgVCOSe/dllGYlZa+6uk7WV1UFp1JFdRhnujtePyyFRJjkALwy8uSv5t8uBgGOSP2G
	/IBzKhw4Awtlequjf0vhO/z38Clw3jBSztGHCR8vEXVBfI01wmcbUQ+WKtYfs0Eh7n1VrsffFOF
	VCEe8ZIbNQcRCPppNEOesJLamDoRKdkqbGtRD05V2HN6q+2XF6h2OevyvigS2m8MSgjgBiG7K4O
	o
X-Received: by 2002:a05:600d:82e5:b0:4bb:5c92:ce12 with SMTP id 5b1f17b1804b1-4bbeb8afe06mr28985035e9.17.1796380347133;
        Fri, 04 Dec 2026 02:32:27 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d2f5494205sm1029408f8f.6.2026.12.04.02.32.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 02:32:26 -0800 (PST)
Message-ID: <c8ca8c96-c9b2-4f2b-860a-3252fb46f064@gmail.com>
Date: Fri, 4 Dec 2026 11:32:23 +0100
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
Subject: Re: [PATCH v2 06/35] mm/hugetlb: keep HPAGE_RESV_UNMAPPED when
 forking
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
 <20261203-hugetlb_fixes_2-v2-6-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-6-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> If a COW fault of the owner of a MAP_PRIVATE hugetlb reservation fails to
> allocate a folio, the owner keeps the folio, and unmap_ref_private()
> unmaps it from all other private VMAs that map it.
> 
> We mark these VMAs with HPAGE_RESV_UNMAPPED, such that future faults in
> them fail instead of looking like the data was lost.
> 
> However, when a process whose VMA has HPAGE_RESV_UNMAPPED set forks,
> hugetlb_dup_vma_private() clears vm_private_data of the child's VMA,
> including HPAGE_RESV_UNMAPPED.
> 
> Consequently, faults in the grandchild of the original process can map a
> page cache folio or a new zeroed folio without any signal, silently
> losing the data.
> 
> Reproduced by forking a child after writing to a folio in a private
> mapping, exhausting the pool such that the COW fault of the owner fails,
> and letting the child fork a grandchild after freeing up the pool again:
> the child gets SIGBUS when accessing the folio, but the grandchild reads
> zeroes.
> 
> Let's fix it by keeping HPAGE_RESV_UNMAPPED when clearing the private
> data of the child's VMA.
> 
> This has low urgency, as it requires a failed COW fault due to an
> exhausted pool, followed by a fork(). No need to CC stable.
> 
> Fixes: 04f2cbe35699 ("hugetlb: guarantee that COW faults for a process that called mmap(MAP_PRIVATE) on hugetlbfs will succeed")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
