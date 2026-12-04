Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366130;
	b=vyrF+9P/XFeVB6QiXMPJu5PIakteXSKJ1PrHvHkooi+sCA35ZWK/3knujhzTwjX+sChC
	 mOmoqKXzPcHW+DvPAxnxyxlBTlRitRvYL+OT39Z9tPH58doZTrEy3Q//NWdlNMR65T9H+
	 rqeaxC21Tu31/Dt0EjYYvmRnS2BC9Rv5kob3uT3ThuaiPEqYMx3W26XLyYpnxHMbK+9za
	 waddV2s/Fn5KqXe9X2GmLUKgcO/YNiuw6W3ObWGk82q+He2zXTnPAqIQU54PyOz1j57hg
	 OF2RfMTxp93+g422m7lI2nZG9mRbjvesIvaj3cPch6Rup/Y/9NPfpnSXUU/BCxuZFeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366130;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=u5LwBNBom2LlTg2T4If99yRwaa1OpmScfNaOmjlnx6M=;
	b=gnUlzKhplPgkmQRl1Lo49lc5LeVntRxy8mPE+vmiAl4UihPsIVYmQ3hLCVFBz8Y+6MYu
	 q8ecQRW46tY0ffD1avb5z3jNxilWKAGyJflNcUu4EngbrkEZwpFG0fW5OWVG2CGlghYtp
	 STxMTnHfdSdjoZwWC8NRVo96CvgCgB/L65bCJegiQhdayNyJ8HlyD4q/BFjCVMrG8JV64
	 Kw5cHxgxcewqrKwtdEHm1Ppc1RiO983ZAbnvbHhNhMzjoGxiWFFJ+6SjXMxxY6sbMMXE4
	 OcYrbOyT8A28BiMmzB+077xUG8cJugagFl+BDvyZRm7FvhXqS+U7JgjLVeG6lqIxdAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WGzLM5p5;
	arc=none smtp.remote-ip=91.218.175.180
Received: from mta0.migadu.com (out-180.mta0.migadu.com [91.218.175.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3794F606A32C
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 06:35:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3794F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WGzLM5p5
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=o9lC2/RYvOZRb5CQMEzSX9yt7plfru2rPMm8oRq2Qow=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796366128; v=1; x=1796970928;
 b=WGzLM5p5UgdIyPYEum+7Fdn9rM9igjHBufMPhkxx7Op2ZaHQEyMGqyp8hm6xI7mobhh5oy9b
 vU6H16Mjvj3Na6GsMbrh3zZPO+3eMZaKb4PyBySFdu4ooaF9BFMMZFpPQ/wGzvR0IXqncPyafp4
 DwHwPl4d9NM2KuqAja0FSvJQ=
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9e1476ba29b9ed54;
	Fri, 04 Dec 2026 06:35:19 +0000
X-Mizu-Trace-ID: 9e1476ba29b9ed54
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 35/35] mm/hugetlb: resolve protnone faults without a
 uffd bit
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-35-9bbeabb555d2@kernel.org>
Date: Fri, 4 Dec 2026 14:34:48 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>,
 Mina Almasry <almasrymina@google.com>,
 Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>,
 Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>,
 Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>,
 Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>,
 James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>,
 Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>,
 Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>,
 Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>,
 Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>,
 Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>,
 Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 linux-mm@kvack.org,
 linux-doc@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>,
 linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org,
 Johannes Weiner <hannes@cmpxchg.org>,
 Chris Mason <mason@kernel.org>,
 Jiaqi Yan <jiaqiyan@google.com>
Content-Transfer-Encoding: 7bit
Message-Id: <B1D2902F-5A5F-4B1A-BA56-51032ECBD2CF@linux.dev>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-35-9bbeabb555d2@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 3, 2026, at 19:37, David Hildenbrand (Arm) <david@kernel.org> wrote:
> 
> From: Chris Mason <mason@kernel.org>
> 
> hugetlb_fault() only restores the protection of protnone entries that
> have the uffd bit set, assuming that accessible VMAs cannot have other
> protnone entries. If such an entry existed nevertheless, any access to
> it would result in an endless fault loop.
> 
> We are not aware of a way to trigger this: paths that drop the uffd bit
> (fork(), mremap(), unregistering) restore the protection, and
> remove_migration_pte() only drops the uffd bit for writable migration
> entries, which cannot be created from protnone entries.
> 
> Let's be defensive and make any protnone entry in an accessible VMA
> accessible again, unless it is an RWP fault that has to be reported to
> user space, like do_numa_page() does for small folios.
> 
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: adjust comments and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

THanks.

