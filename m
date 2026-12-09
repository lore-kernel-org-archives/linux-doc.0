Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808348;
	b=vX52fT4Kz3INBnSEarPXiKBIPKpVD4vvPuTfzrpuSVfks/AQUDluaaNGCQAE8BGZSrII
	 +75ffmiFfsGCj2R74Mvqu2r8W0UKLz5AnI/Qm/+55htbdnF+XvUIBxpeW22iKNq5/p5DG
	 ZJOJA6HJBZxkni0kbZlOHpagc1GYy5gAQF/P3RM7k7PkjawtTnWootvjEL+rNTj7lDaTw
	 GAs258hm+CoKB7ZBwdjl7euQlsQ51lbZHPVEeAhoYyPwFLRDhelMv7/iUexrUbLOTxShs
	 yO0b/nltxzswT9ru+8Xo4D/zlkF7a8xpVd5djy1k0fEx2gYJVsyRh8rsYWulgoLYs6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808348;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=T3jA0htmcoQ4ZB/Guv78m2blILphSrTgFhPriemnBPM=;
	b=iUwtA7jl/B5cvgicd+mNfQXOC6eznx+LzWnQxi7X3z3v1ZA56DkBSzVMBPHE9HOSBVOx
	 vjAZJ/eqS/9BluCV+VNgj9kFnCEAiw8iq8KpaBOqhvgTwGwfQWUXrXwkMa4q0np8ekI4Y
	 hy6MSesmvPKCzQV12AI9GjPSOt3LF3/iD/qXR0vSYKFba/PumlQPLaGKen/+tMn2nPbCL
	 2Q+q13xmcy3vdjkjq0kkuHezi1wm4QULzNZps0DtQ2NxtG0ILjbjMKGLOovRoyC797+Ao
	 8/gCQa4ZMIYI9jat7BbH0xl/e9VNPz8y8q5jeNd83qK3+50R07t4+tam25cs+c1OLUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qnP0fjzW;
	arc=none smtp.remote-ip=91.218.175.211
Received: from mta0.migadu.com (out-211.mta0.migadu.com [91.218.175.211])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13BB6606A31D
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 09:25:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13BB6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qnP0fjzW
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=T3jA0htmcoQ4ZB/Guv78m2blILphSrTgFhPriemnBPM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796808345; v=1; x=1797413145;
 b=qnP0fjzWw5Fjg9oHVkOPN3bm/PMW+JiEosZ8lz3YPKFy7GwnqZjFRRMBLLJKkBrBWo9NZnWY
 0nG7L7AJt3A6LZ/MrvamLqBlpcx2+5VSUnZ/WF+BODv9ocCzVZSv2FL4FyGZIS5kzMDSI8UD0++
 PCk9/b1ci0bCtL5U8MBmXxi8=
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9a26bf6d2d43963d;
	Wed, 09 Dec 2026 09:25:21 +0000
X-Mizu-Trace-ID: 9a26bf6d2d43963d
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
Subject: Re: [PATCH v3 27/33] mm/hugetlb: don't unshare PMDs without PMD table
 sharing
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-27-c58829b0625c@kernel.org>
Date: Wed, 9 Dec 2026 17:24:57 +0800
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
 Jiaqi Yan <jiaqiyan@google.com>,
 Sashiko <sashiko-bot@kernel.org>,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <B1413AE6-4B7E-4670-A565-B7366352D9B3@linux.dev>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
 <20261208-hugetlb_fixes_2-v3-27-c58829b0625c@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 8, 2026, at 22:50, David Hildenbrand (Arm) <david@kernel.org> =
wrote:
>=20
> When we split a hugetlb VMA, __split_vma() calls hugetlb_split()
> between vma_prepare() and vma_complete(), and hugetlb_split() unshares
> PMD tables in the PUD_SIZE interval surrounding the split address. =
When
> we register a hugetlb VMA with userfaultfd, hugetlb_unshare_all_pmds()
> unshares PMD tables in all PUD_SIZE intervals that the VMA fully =
covers.
>=20
> However, on ARM and PA-RISC, vma_prepare() takes =
flush_dcache_mmap_lock(),
> which is xa_lock_irq(), and hugetlb_unshare_pmds() calls
> mmu_notifier_invalidate_range_start(), which might sleep. On s390, =
user
> space can make ALIGN(vma->vm_start, PUD_SIZE) in =
hugetlb_unshare_all_pmds()
> overflow to 0.
>=20
> None of these architectures supports PMD table sharing, so there is
> nothing to unshare in the first place.
>=20
> Consequently, splitting a large shared hugetlb VMA on ARM or PA-RISC
> might sleep in atomic context, and registering a hugetlb VMA in the
> topmost PUD_SIZE interval with userfaultfd on s390x stalls for a long
> time with locks held. It doesn't make any sense to try unsharing.
>=20
> Let's fix it by returning early from hugetlb_unshare_pmds() if PMD =
table
> sharing is not supported.
>=20
> This has medium urgency, as unprivileged user space can stall the =
system
> for a long time on s390x.
>=20
> Fixes: 081056dc00a2 ("mm/hugetlb: unshare page tables during VMA =
split, not before")
> Fixes: 809cbe72ace8 ("mm/hugetlb: disable PMD sharing for UFFD missing =
mode")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

