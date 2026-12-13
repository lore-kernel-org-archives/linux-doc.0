Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174013;
	b=TzhPiQnxvZX9LlUllMxhH1MWAad+ssbZ0JqJorzV/aIJ1BZc5qqhILPYlrjrqTx3VBVB
	 GS+BgmkC4idYtnXLTaXoxludX1t2G2npPvPh9VEAE12evUC9rsLuUOw7uv/FM6C1uzAG6
	 EeDLpMV69UmQdAFfyOii4ko+8VcOckyvtI1NzrQQw+IMDj/hOfVkUwisFolReO2HUBtrv
	 x6A4pETBcYYz3uj/WZ/3mNjrjUVrHzDx5sYHOqtfm5/8Tt3GjwHp685iGBRmX8BBcF4pg
	 4b9OFuDIS/YX6rLQRmZnhNE5rWA4kjKTtbz1HoO8ZK+xUnt9skoITPBnboZWWY7okhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174013;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Qg41BVBhdNaXVapxJgQ9sf2Ml6pSjNl7rS5ndnIAtWw=;
	b=ygrve7vgO+/3nlaTWx9DH3vLuBChChIFouu98bLXo7nlrhwDY7IDklliF8qlt2Cj8P5N
	 tmulgRYcTG54iBeIWjyaUNmh7nk+SxfNryJK8Be2n+K682O+ytl+o2fCFZwhSuPqU405e
	 r6EMl+SurZy1Q0Xf1P1Cr+TNOz/z0dMEJwSey3cBw9hXhbrhvrgqTHnVYDTwj7jPuC0n7
	 nfq8fVDJssMvzDIyPN7M7n0qQnpR3Hiz7tQyg3b+0Yjmem95MPF+xOO5aGAfNLtdbMGw1
	 HwIrwTd4SG6f//DqpLY0FAzUjZruEn19mDnV/sGBAMUjQqPTYPk7epsb6z71agEnyOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="NO/P5o7K";
	arc=none smtp.remote-ip=91.218.175.171
Received: from mta0.migadu.com (out-171.mta0.migadu.com [91.218.175.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97CDE606A31D
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 15:00:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97CDE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NO/P5o7K
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Ovr0oiozxl3l6IRLVitw/+/CzqhubImYL6J71paB1WE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797174008; v=1; x=1797778808;
 b=NO/P5o7KT0E2JEdG98DDXVhxNxLvsiXqtBiVej2w2+rF/9RZ3v27LqiHwPpyYqhz7TOHuwyt
 DOiqDZVwnT43ZGeX3h4OFY1uhvCBXppwnzL0zrPSHAkEWf6tvWKuGNYxKXWMfcFtxcpxe07WzWh
 H4d7tkTmONs0EX3pKq7d4Y9A=
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7c9e3788e316e98e;
	Sun, 13 Dec 2026 15:00:07 +0000
X-Mizu-Trace-ID: 7c9e3788e316e98e
X-Migadu-Flow: FLOW_OUT
Message-ID: <d99ebaef-2ff8-4e7d-b8b5-e0d2c1b9c8a4@linux.dev>
Date: Sun, 13 Dec 2026 23:00:00 +0800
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
Subject: Re: [PATCH v2 3/3] Documentation/mm: generalize vmemmap optimization
 documentation
To: Muchun Song <songmuchun@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org,
 Jonathan Corbet <corbet@lwn.net>, David Hildenbrand <david@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
References: <20261213085404.18807-1-songmuchun@bytedance.com>
 <20261213085404.18807-4-songmuchun@bytedance.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261213085404.18807-4-songmuchun@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/13/26 4:54 PM, Muchun Song wrote:
> Hugepage Vmemmap Optimization (HVO) is no longer specific to HugeTLB. The
> same shared-vmemmap scheme is also used by device DAX for ZONE_DEVICE
> memory, and the implementation now provides two interfaces: section-based
> and folio-based. Documentation/mm/vmemmap_dedup.rst still describes the
> optimization from the HugeTLB point of view and does not cover this common
> framework.
> 
> Replace it with Documentation/mm/vmemmap-optimization.rst. The new
> document covers the shared vmemmap layout, the optimization threshold,
> the restore path, both interfaces and their locking and TLB-flush rules,
> and the architecture and hardware requirements for enabling HVO. The
> interfaces and helpers are also documented with kernel-doc comments
> included through a reference section.
> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> ---
> v2:
> - Rewrite the locking and deferred TLB flush rules for pteify,
>    optimize, and restore separately (suggested by Sashiko)
> - Drop the stale vm/vmemmap_dedup entry from Documentation/.renames.txt
> - Introduce the vmemmap concept in the introduction, add a reference to
>    memory-model.rst, and state that the optimization only applies to the
>    sparse vmemmap
> - Add kernel-doc comments and a reference section for the vmemmap
>    optimization interfaces
> ---
>   Documentation/.renames.txt                |   1 -
>   Documentation/mm/index.rst                |   2 +-
>   Documentation/mm/vmemmap-optimization.rst | 268 ++++++++++++++++++++++
>   Documentation/mm/vmemmap_dedup.rst        | 207 -----------------
>   MAINTAINERS                               |   2 +-
>   include/linux/vmemmap-optimization.h      |  33 ++-
>   mm/hugetlb_vmemmap.c                      |   2 +-
>   mm/vmemmap-optimization.c                 |  22 +-
>   8 files changed, 322 insertions(+), 215 deletions(-)
>   create mode 100644 Documentation/mm/vmemmap-optimization.rst
>   delete mode 100644 Documentation/mm/vmemmap_dedup.rst
> 

LGTM.

Acked-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi


