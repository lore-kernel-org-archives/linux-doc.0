Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287219;
	b=IGiD3f1VGO/9DgfaqjjqxcfKLG+iqyLIQd0hgEZWgqD/0IHOrPBZd3rsZA0VQXfFAFQn
	 EzfTG4t4cdl+rfJTLjpS+Ne3v4CuNZeFeRMb0/U8gNP0TOa5XMrMRFfXqYQjyZ3LXlmxo
	 KqaWtp+/dFYLgexcxGkFLyG2F93MSXPSCD5BdFHh6f2EI85XYmsYK5vaRFQvlGmrE6+38
	 WmjY91CYUGR0Mgfv5D9OD+BmD9ZcDuS1be1hz6HMCTCj4hD18TWWZzGi+HcZqpgDi6s1w
	 HzmdYtOtOHeXAhxbcoEmJpCZrXckl0dTIeJWyYl/TV0rdM0zJfkYHGiJBIbl3tI5bmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287219;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=M4rvTwHaWif51SXBkeNFHieCjJEo+Mk/HDSJqtkzHHQ=;
	b=PYi93L3qugra8Co5JUeyCO6Fo0VMjL+oqi0TAUIM0lT/KnPO0QeHg14Mo+xHxaAt5nzx
	 UZcIL2Uy2lE5N/wrsdZsfwSdM5HKvkPhOQ/TU5HOMJ2Rvj4/ot71gkMVvmPLDqsL6+2gK
	 TReK5GG3H8lWxBZKc//w5uE1nnUChpctxbFV3wHkFiwQnn/IMtkbaORqe+mgfVWrYclzH
	 Kqw7LARNtoiPKfiAKf0Tf1dgXhpTKw8xz5Qnl1L/cl3QqxmXClS5TegFqEy1MemA5qV9g
	 p+jtR327k/j7AvYtfIyXBm/qnbhGtfpd7KWreymf4pFDldvNBHDAN/fVCkl/J01eUJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rkn71+HC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCCC8606A322
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 08:40:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rkn71+HC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 145D01F00896;
	Thu,  3 Dec 2026 08:40:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796287219;
	bh=M4rvTwHaWif51SXBkeNFHieCjJEo+Mk/HDSJqtkzHHQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Rkn71+HCOsKZKIDHAQQ4zL0p5UpsOkD2dNadMs6qynFnpOg0KXiKQPDOKRADIC0oj
	 XG72MZ+V8ohh5QQEn8uhE8rLvGX/KBULjDCpYTOWSGjbKeuSYr9LBgMnmgReu/Oogv
	 eHPN1/nORXGD104wUgnmzqlrKpMuUlnzqUkF2gX1lMl9Dtb0Qvy1BLY0u9IgqrUoGv
	 ipd/f3HtiXjACsBYEnNj9qrx/2njZ0jjt/yo87Kkxdzh8CxTe7xRd7pOHVGunVuRSF
	 uaY9PEy/w3ylQgM1Mn+kd8BrGRgjpLkEBhmq5SgtPas3TClprUWEmRHjPjUVp8N6ro
	 bwlF7XZ3RSJsA==
From: Barry Song <baohua@kernel.org>
To: qi.zheng@linux.dev
Cc: akpm@linux-foundation.org,
	axelrasmussen@google.com,
	baohua@kernel.org,
	baolin.wang@linux.alibaba.com,
	baoquan.he@linux.dev,
	corbet@lwn.net,
	david@kernel.org,
	hanchuanhua802@gmail.com,
	hanchuanhua@xiaomi.com,
	kasong@tencent.com,
	liam@infradead.org,
	linux-doc@vger.kernel.org,
	linux-mm@kvack.org,
	mhocko@suse.com,
	rdunlap@infradead.org,
	rppt@kernel.org,
	shakeel.butt@linux.dev,
	skhan@linuxfoundation.org,
	vbabka@kernel.org,
	weixugc@google.com,
	yuanchu@google.com
Subject: Re: [PATCH v2] mm/mglru: fix the outdated can_swap field of the aging command
Date: Thu,  3 Dec 2026 16:40:13 +0800
Message-Id: <20261203084013.13396-1-baohua@kernel.org>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <f3525ca5-1037-43a1-8291-70675826d635@linux.dev>
References: <f3525ca5-1037-43a1-8291-70675826d635@linux.dev>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, Dec 3, 2026 at 2:43 PM Qi Zheng <qi.zheng@linux.dev> wrote:
>
> Hi Chuanhua,
>
> On 12/3/26 12:00 PM, Chuanhua Han wrote:
> > From: Chuanhua Han <hanchuanhua@xiaomi.com>
> >
> > The fourth field of the aging command in /sys/kernel/debug/lru_gen is
> > documented as can_swap, but lru_gen_seq_write() parses it as a
> > swappiness value, the same as for the eviction command.
> > Commit b40599930f00 ("mm: add max swappiness arg to lru_gen for
> > anonymous memory only") added "max" to this field, but documented it
> > only for eviction.
> >
> > For aging, the value decides which VMAs the page table walk scans: 0
> > skips anon and shmem VMAs, "max" skips file VMAs other than shmem, and
> > any value in [1, 200] scans both. Document the field as swappiness.
> >
> > Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
> > ---
> > v1 -> v2:
> >   - Reword the subject to make it clear this is a doc fix (Barry)
> >   - Say "VMAs" instead of "pages" and mention shmem VMAs (Barry)
> >   - Fix the From/Signed-off-by mismatch (Barry)
> >   - Drop the test notes (Barry)
> > v1: https://lore.kernel.org/linux-mm/20261202121419.4026587-1-hanchuanhua@xiaomi.com/
> >
> >   Documentation/admin-guide/mm/multigen_lru.rst | 9 ++++++---
> >   1 file changed, 6 insertions(+), 3 deletions(-)
> >
> > diff --git a/Documentation/admin-guide/mm/multigen_lru.rst b/Documentation/admin-guide/mm/multigen_lru.rst
> > index 9cb54b4ff5d9..7c2c6af61fe0 100644
> > --- a/Documentation/admin-guide/mm/multigen_lru.rst
> > +++ b/Documentation/admin-guide/mm/multigen_lru.rst
> > @@ -122,10 +122,13 @@ the former is the largest and that of the latter is the smallest.
> >   Users can write the following command to ``lru_gen`` to create a new
> >   generation ``max_gen_nr+1``:
> >  
> > -    ``+ memcg_id node_id max_gen_nr [can_swap [force_scan]]``
> > +    ``+ memcg_id node_id max_gen_nr [swappiness [force_scan]]``
> >  
> > -``can_swap`` defaults to the swap setting and, if it is set to ``1``,
> > -it forces the scan of anon pages when swap is off, and vice versa.
> > +``swappiness`` overrides the default value in ``/proc/sys/vm/swappiness``
>
> Or could this also be `memcg->swappiness` under cgroup v1?

Good catch. Currently, the documentation only mentions
/proc/sys/vm/swappiness for both the eviction and aging paths.
However, we actually override either vm_swappiness or
memcg->swappiness in cgroup v1.

static int run_cmd(char cmd, u64 memcg_id, int nid, unsigned long seq,
                   struct scan_control *sc, int swappiness, unsigned long opt)
{
        ...  
        if (swappiness < MIN_SWAPPINESS)
                swappiness = get_swappiness(lruvec, sc);
        else if (swappiness > SWAPPINESS_ANON_ONLY)
                goto done;
        ..  
        return err;
}

I guess we can put some words for both "Proactive reclaim" and "aging" path
with the below incremental changes?

From 36deb839afb2c1a3421a54889c1e43bdea438016 Mon Sep 17 00:00:00 2001
From: Barry Song <baohua@kernel.org>
Date: Thu, 3 Dec 2026 16:33:50 +0800
Subject: [PATCH] 
 Fix-mm-mglru-fix-the-outdated-can_swap-field-of-the-aging-command.patch

Also mention that the swappiness override can override the memcg's
swappiness in cgroup v1.

Suggested-by: Qi Zheng <qi.zheng@linux.dev>
Signed-off-by: Barry Song <baohua@kernel.org>
---
 Documentation/admin-guide/mm/multigen_lru.rst | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/Documentation/admin-guide/mm/multigen_lru.rst b/Documentation/admin-guide/mm/multigen_lru.rst
index e59621fb052f..cfb208430411 100644
--- a/Documentation/admin-guide/mm/multigen_lru.rst
+++ b/Documentation/admin-guide/mm/multigen_lru.rst
@@ -125,10 +125,11 @@ generation ``max_gen_nr+1``:
     ``+ memcg_id node_id max_gen_nr [swappiness [force_scan]]``
 
 ``swappiness`` overrides the default value in ``/proc/sys/vm/swappiness``
-and the valid range is [0-200, max]. If it is set to ``0``, the page
-table walk skips anon and shmem VMAs; if it is set to ``max``, it skips
-file VMAs other than shmem; otherwise, it scans both. For any nonzero
-value, anon and shmem VMAs are scanned even when swap is off.
+or ``memory.swappiness`` in cgroup v1. The valid range is [0-200, max].
+If it is set to ``0``, the page table walk skips anon and shmem VMAs;
+if it is set to ``max``, it skips file VMAs other than shmem; otherwise,
+it scans both. For any nonzero value, anon and shmem VMAs are scanned
+even when swap is off.
 ``force_scan`` defaults to ``1`` and, if it is set to ``0``, it
 employs heuristics to reduce the overhead, which is likely to reduce
 the coverage as well.
@@ -153,10 +154,11 @@ generations less than or equal to ``min_gen_nr``.
 
 ``min_gen_nr`` should be less than ``max_gen_nr-1``, since
 ``max_gen_nr`` and ``max_gen_nr-1`` are not fully aged and therefore
-cannot be evicted. ``swappiness``
-overrides the default value in ``/proc/sys/vm/swappiness`` and the valid
-range is [0-200, max], with max being exclusively used for the reclamation
-of anonymous memory. ``nr_to_reclaim`` limits the number of pages to evict.
+cannot be evicted. ``swappiness`` overrides the default value in
+``/proc/sys/vm/swappiness`` or ``memory.swappiness`` in cgroup v1.
+The valid range is [0-200, max], with ``max`` being used exclusively
+for the reclamation of anonymous memory. ``nr_to_reclaim`` limits
+the number of pages to evict.
 
 A typical use case is that a job scheduler runs this command before it
 tries to land a new job on a server. If it fails to materialize enough
-- 
2.39.3 (Apple Git-146)

>
> > +and the valid range is [0-200, max]. If it is set to ``0``, the page
> > +table walk skips anon and shmem VMAs; if it is set to ``max``, it skips
> > +file VMAs other than shmem; otherwise, it scans both. For any nonzero
> > +value, anon and shmem VMAs are scanned even when swap is off.
>
> It reads a bit odd at first glance.
>
> Maybe add a note on why we still need to scan here — e.g. to update the
> stats? Demotion could also be a case?

The context is already clear that we're talking about aging:
"Users can write the following command to ``lru_gen`` to create a new
generation ``max_gen_nr+1``."
So it should already be clear that the scan is for aging, right?

Thanks,
Barry
