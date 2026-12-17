Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508999;
	b=mSERyCLl7VK01FJVgOTqBDdTl0OK0/UEXvPpFOWWZPL+KE0DD7vuuqlUAFj86CwLtmW+
	 J+Uz20MIGbJz6BYDA6zdxWQ4gPJWhi4Gh/5BP2SPQ2Xo53lFCWili/czfWajfYPT7idHD
	 5tr6zj/Kae+acYpInUu8ZrnGDhamgXCTy3yTvsHxprQtq28wK7xRl+MOF1ipqPk1gp1x/
	 K48qBe4J3FB2E4MhaSvvQSc2mL0+sTyfconqpppbDVigf3jNWF6gDOF6GLtgj1L6CXgTF
	 /b1nZNK6Dbj+e5EqkgGMjoEmKHQKMwaowIeBSCgnEYm2s8VZr0IqB/C5OsU5U7/Sxcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LeuteeSf9AgPmNUOQxYxIU1fRrMe7bp8CdHUtbBfv4w=;
	b=4DMYteqNAs51DFU7OhSXgkpvYhDc07J0zIf01l4T9rr4KDFM4t78TIV9S2erUowOl2g0
	 Ii6J2QTzlxlaRYq8WagQGwwR3W9KQ22oRStmdHZUSa5MJgTX9LjV9/Mlpi4a4bd2jokdY
	 DFkFGAthywGIyjQl13ZsECvjjdPpZXR7TZtQ8R7qehYmHWRbHi0PS+kKIYgvEcn3YFEwv
	 aLAWtZFUfQlr5TS87EtUk6nATj/EC6+m6A3QH68j5r3u6Z4gsc048dadlh3krIa46uX+o
	 bkjTvhh0OBRlSYyo/5LcJWrzFUtzyC+I85u3mlR6j4ya8Q2CVJZw1Okv8hPnqn2Uv5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OPVBOVNu;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3714606A31D
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 12:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3714606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OPVBOVNu
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e42d1a7eccso66414b3a.3
        for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 04:03:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797508998; x=1798113798; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LeuteeSf9AgPmNUOQxYxIU1fRrMe7bp8CdHUtbBfv4w=;
        b=OPVBOVNuAtKebCqiBLhzK/DNO59Fwh5a6aA9nUzqeXpfyZvIjKspu2+T0D367Oez96
         VaH700RdsSvd0VWsFxTGArZ47BQakr/fnHdWnv5ihzCx+CcbEtCVI2SPaDA1cwuBkyWL
         oAJX2JX8au6bMIb9h0qolubH3IDXVL13oDOgnYD1823tuqSK+TzwW5AJWmxJtyZpt9t6
         3R4hsIBwJ+M0+HCurVlsm3SD26G9wY1OGzfigA9mm0T7KZvKbCIrRxegF56nNjXOJGln
         GonIUKR1DTqbCnQXOqz0Lk2G1KYnEre4WPrf3seDUcK2rzZng2I/l96H0EWPD3faEWwi
         YsPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508998; x=1798113798;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LeuteeSf9AgPmNUOQxYxIU1fRrMe7bp8CdHUtbBfv4w=;
        b=h1C7dQsiHe5zJEncraqPdO5ItwPqtwU4Q9VqbNJjkZLj2BiF8igEY2aHrKr9W/5eQp
         a0EFXRWlR8ZXHzCxKqJod7oDGb+j3zuhMESBl3kcd6Nk7ILfo5ysgDwCu6GvyAwUzvGm
         kyAYHI7+yKVtpRMyxCBItHFET9UVFLtcnLUMdQrUMhtrOVG3AslzlD3AsHAWJuIx0czj
         OzV7q3ZyydKSOE8BSUxr+TRk45vdtQwoNxLlKbli8+CQTfqW7DFjxKHK7ALfpfGbNuqE
         7TdvcSkbMLgLJ/I6CzQr8DqP6j1zrtXcAHigELruww57unl4OV6WVLFgEv76/G71E1/N
         eiZA==
X-Forwarded-Encrypted: i=1; AL+hErF+6Cr6VKwy6UiaD/z2AyhJpnta7Rusc7hJkKBRb4A8PGe/vmVokZMGBXpRszKm/vXY9eFQ3+XbE78=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFB3r9/rBfeYwfeaxHB5udodtxQ1ecswOIuLANztREYFEd49rX
	R8QCWl/AcNCIfm+OYyWi9Hdx+mUpTj0ptWAiV0eolfFQL9yaomGjLDlZ
X-Gm-Gg: AZFdTZe8nbjakl1p6AZ8QpG5FtovIimLnHW+QvnH9JpP4KdUuOwO+CA6LT2Zd1FCiba
	kaZcWWSWzf2mgab8GvfNKpFAf3qmkCMj308jwKE4n2VhjpMGch7O0Gt435VRgcjLaZHP4iUhKJw
	Jf1iBJ18Qc4SconMHhjnY91r3wibsPD54WawEmm1AN6Pf0VBUbGA5YT26T7LKTCAEsALlQ8+DhA
	stu38vcsujeuXF7iaLa8tlCGZbNIPemODQBKtGuGRVY43g/1903dw4uBMIsjv6RfSGN24HhoGOG
	5f5Cbsr0gmNpHYYfKKrjm6ZypK/kvv7qPjzrWp8yw/bksCB60z+bxJYLdckcJ4uEUzCvFDW7P0A
	6nw9uoX3cv5p9i16bC2m6iBkx1dUhNLhRkGW+MFtcREtzuN+XNL1Zf2KCIyE5EhhzcybN+Zl0m/
	DhqD1csCTf0jtoZRUsg4TtsfIDwfo9nw+LHGczhoRPEDY7yo/0I/vGYGkpQ2D6hI43O/X6gaApJ
	cineEfSJIN9ogzaSeLub+0c4u0iufBYb4b6wjmDbCKH4x5C0SDEcec1bHjq0wETqoAxT3ZMfaQm
	uKVr2OV3ie0JDU4B8EFqHFcMNtHsPAtnew1aCp8/0UPA6INZW7SGocYGIEEPeaDiRPHKaTYn+CO
	nrFOkh6ydtYqZ2H8XKLTiLKqH6jRs4g==
X-Received: by 2002:a17:90b:1843:b0:3b0:9e2c:9b55 with SMTP id 98e67ed59e1d1-3b96fbfe5f7mr2309356a91.2.1797508997834;
        Thu, 17 Dec 2026 04:03:17 -0800 (PST)
Received: from mi-ThinkCentre-M760t.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm15400537a91.0.2026.12.17.04.03.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:03:15 -0800 (PST)
From: Chuanhua Han <hanchuanhua802@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Chuanhua Han <hanchuanhua@xiaomi.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Michal Hocko <mhocko@kernel.org>,
	Pedro Falcato <pfalcato@suse.de>,
	Jann Horn <jannh@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Matthew Wilcox <willy@infradead.org>,
	Yu Zhao <yuzhao@google.com>,
	Kalesh Singh <kaleshsingh@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Zicheng Wang <wangzicheng@honor.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 2/4] mm/mglru: walk page tables under per-VMA locks
Date: Thu, 17 Dec 2026 20:02:19 +0800
Message-Id: <20261217120221.4124777-3-hanchuanhua802@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
References: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Chuanhua Han <hanchuanhua@xiaomi.com>

Since commit bd74fdaea146 ("mm: multi-gen LRU: support page table
walks"), the aging path of MGLRU walks the page tables of each mm on
the mm list with mmap_lock held for read. walk_mm() takes the lock
with mmap_read_trylock() and keeps it until the walk finishes, or
until a PUD boundary where it needs to reschedule or the batch is
full. This causes two problems:

 - A writer such as mmap(), munmap() or mprotect() that arrives during
   a walk waits until the walk drops the lock, and page faults that
   fall back to mmap_lock queue behind that writer.

 - When the trylock fails because a writer holds or waits for the lock,
   the whole mm is skipped for this walk, even if only one VMA is being
   modified.

On Android, this makes the foreground app drop frames: its main or
render thread waits for an aging walk of the same mm in kswapd, either
for the write lock in mmap(), or for the read lock behind such a
writer. On a Pixel 6 running a daily-use script, these threads waited
9-30 ms for the walk in frames that missed their deadline. In a
microbenchmark on x86_64, mprotect() on one VMA waits 15.3 ms on
average for an aging walk that also covers two 512 MB VMAs. With this
change, the walk takes no mmap_lock, and mprotect() takes 0.13 ms on
average.

Walk the page tables under per-VMA read locks instead:

 - walk_mm_per_vma() read-locks the next VMA with trylock_next_vma(),
   checks it with should_skip_vma(), and walks it with
   walk_page_range_vma(). trylock_next_vma() only tries the lock, and
   the walk never falls back to mmap_lock: a VMA that cannot be locked
   is skipped, and the rest of the mm is still walked. If the VMA tree
   changes under the lookup, trylock_next_vma() returns -EAGAIN, and the
   walk looks the range up again.

 - Within a page table, the walk hands the VMA lock off to the next
   walkable VMA in the same table, instead of walking down from the
   PGD for each small VMA, as get_next_vma() did under mmap_lock.

 - No lock is held between two rounds, which is where batches are
   flushed and cond_resched() is called. walk_pmd_range_locked() ages
   the PMD entries recorded in a bitmap using the VMA they were found
   in. A handoff in the last PTE table of the range may release that
   VMA, so the bitmap is flushed before walking that table.

 - The walk pins mm_users with mmget_not_zero() only while it looks up
   the first VMA of a round. Commit d14514c66cb9 ("mm/vmscan: prevent
   MGLRU reclaim from pinning address space") had replaced the pin with
   mmgrab(), which does not keep the maple tree nodes that exit_mmap()
   frees without RCU. exit_mmap() write-locks every VMA before it frees
   the tree, so a locked VMA keeps the tree, and the walk then drops the
   pin with mmput_async(). A walker preempted within a round therefore
   does not hold off exit_mmap() of a killed process.

walk_pmd_range() and walk_pud_range() compute the table pointer once,
and keep using it after get_next_vma() moves on to the next VMA in
the same table. free_pgtables() frees a table only when no remaining
VMA maps any part of it, so the table stays valid as long as the walk
holds the lock of a VMA inside it. If the walk released the current
VMA before locking the next one, munmap() could free the table in
between:

  CPU 0 (aging)                     CPU 1
  walk_pmd_range()
    holds A, pmd points into T
    get_next_vma()
      unlock A
                                    munmap() of all VMAs in T
                                      free_pgtables() frees T
                                    mmap(MAP_FIXED) of C
                                      maps C in a new table T'
      lock C
    goto restart
    pmdp_get_lockless(pmd + i)
      use-after-free of T

So the handoff follows two rules:

 - walk_trylock_next_vma() locks the next VMA before it releases the
   current one, so no VMA in the table is unlocked in between.

 - get_next_vma() looks for the next VMA only up to the end of the
   current table, so the VMA locked still maps part of the table.

With both, munmap() waits for the walk, and then keeps the table:

  CPU 0 (aging)                     CPU 1
  walk_pmd_range()
    holds A, pmd points into T
                                    munmap(A)
                                      vma_start_write(A) waits
    get_next_vma()
      lock B, which is in T
      unlock A
                                      free_pgtables(): T is kept,
                                      B still maps part of it
    goto restart
    pmdp_get_lockless(pmd + i)

If B is unmapped as well, the writer waits for B until the walk is
done with T.

The same applies to the PUD table in walk_pud_range(), where the
handoff is bounded by the P4D entry. A VMA within the current table
also lies within every table above it, so those stay valid too. The
walk does not hold rcu_read_lock() while it uses these pointers, so
freeing page tables after an RCU grace period would not cover it.

PTE tables are different: retract_page_tables(), since
commit 1d65b771bc08 ("mm/khugepaged: retract_page_tables() without mmap
or vma lock"), and MADV_DONTNEED with CONFIG_PT_RECLAIM, since
commit 6375e95f381e ("mm: pgtable: reclaim empty PTE page in
madvise(MADV_DONTNEED)"), can free them without any VMA write lock,
after an RCU grace period. So at the PTE level the walk drops the PTE
lock, hands the VMA lock off, and maps the table again. As for any PTE
table walk, pte_offset_map_rw_nolock() maps it under RCU, and
walk_pte_range() rechecks the PMD entry with pmd_same() once it holds
the PTE lock.

This trades one mmap_lock acquisition per round for one VMA lock per
VMA walked, so a writer waits at most for the walk of the VMA it
modifies, not of the whole mm. The extra locking shows only where the
walk does little but move from one VMA to the next, a worst case built
for this. On x86_64, with 512 one-page VMAs, one per PTE table, it
costs about 60 ns per VMA boundary at the PMD level, and 65 ns at the
PUD level. A VMA must also be locked before should_skip_vma() can
check it, which costs about 17 ns per VMA skipped by its flags, such
as a PROT_NONE guard region. With the next patch, aging one 512 MB
VMA, 512 x 2 MB VMAs or 5000 app-like VMAs takes as long as before,
within run-to-run variation. At the PTE level, this patch also drops
and retakes the PTE lock at each handoff, which the next patch avoids.

Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
---
 include/linux/mmzone.h |   3 +
 mm/vmscan.c            | 251 +++++++++++++++++++++++++++++++++--------
 2 files changed, 210 insertions(+), 44 deletions(-)

diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
index d65c75f46562..3f79906ae48c 100644
--- a/include/linux/mmzone.h
+++ b/include/linux/mmzone.h
@@ -559,6 +559,7 @@ enum lruvec_flags {
 
 struct lruvec;
 struct page_vma_mapped_walk;
+struct vm_area_struct;
 
 #ifdef CONFIG_LRU_GEN
 
@@ -669,6 +670,8 @@ struct lru_gen_mm_walk {
 	int batched;
 	int swappiness;
 	bool force_scan;
+	/* the VMA read-locked by the walk, which may change mid-walk */
+	struct vm_area_struct *locked_vma;
 };
 
 /*
diff --git a/mm/vmscan.c b/mm/vmscan.c
index fbd087f664e6..11781fb1eb6d 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -3717,41 +3717,137 @@ static bool should_skip_vma(struct vm_area_struct *vma,
 	return !mapping->a_ops->read_folio;
 }
 
-static int test_walk_skip_vma(unsigned long start, unsigned long end,
-			      struct mm_walk *args)
-{
-	return should_skip_vma(args->vma, args->private);
+/*
+ * Lock the first walkable VMA in [@addr, @limit) (0: no limit), or return NULL.
+ *
+ * Each VMA locked takes over walk->locked_vma, locked before the previous one
+ * is released. With @limit set, it lies in the page table bounded by @limit,
+ * so the table stays pinned. On return walk->locked_vma may be a skipped VMA.
+ *
+ * VMAs which cannot be locked are skipped. The lookup is repeated if the
+ * address space changed under it.
+ *
+ * exit_mmap() frees the nodes of the VMA tree without RCU, but only after it
+ * write-locks every VMA. So a locked VMA keeps the tree, and with no VMA locked
+ * yet, mm_users is pinned until one is.
+ *
+ * Context: no page table lock held, outside any RCU read side critical section.
+ */
+static struct vm_area_struct *walk_trylock_next_vma(struct mm_struct *mm,
+						    struct lru_gen_mm_walk *walk,
+						    unsigned long addr,
+						    unsigned long limit)
+{
+	unsigned long end = limit ? limit : ULONG_MAX;
+	bool pinned = !walk->locked_vma;
+	struct vm_area_struct *vma = NULL;
+	struct vma_rcu_iter rvmi;
+	struct vma_iterator vmi;
+
+	/* all users are gone */
+	if (pinned && !mmget_not_zero(mm))
+		return NULL;
+
+	rcu_read_lock();
+	vma_rcu_iter_init(&rvmi, mm, &vmi, addr);
+	while (addr < end) {
+		vma = trylock_next_vma(&rvmi, addr);
+		if (IS_ERR(vma)) {
+			if (PTR_ERR(vma) == -EAGAIN) {
+				/*
+				 * The tree changed under the lookup: look again.
+				 * This repeats only while VMAs in the range keep
+				 * changing. RCU only covers the lookup, so let it
+				 * go between tries, and start again from the root,
+				 * as the maple state may point to freed nodes.
+				 */
+				rcu_read_unlock();
+				rcu_read_lock();
+				vma_rcu_iter_init(&rvmi, mm, &vmi, addr);
+			} else {
+				/* skip a VMA which cannot be locked */
+				addr = vma_rcu_iter_last_end(&rvmi);
+			}
+			vma = NULL;
+			continue;
+		}
+
+		if (!vma)
+			break;
+
+		if (vma->vm_start >= end) {
+			vma_end_read(vma);
+			vma = NULL;
+			break;
+		}
+
+		if (walk->locked_vma)
+			vma_end_read(walk->locked_vma);
+		walk->locked_vma = vma;
+
+		/* might be the last user: don't run exit_mmap() in reclaim */
+		if (pinned) {
+			mmput_async(mm);
+			pinned = false;
+		}
+
+		if (!should_skip_vma(vma, walk))
+			break;
+
+		addr = vma->vm_end;
+		vma = NULL;
+	}
+	rcu_read_unlock();
+
+	if (pinned)
+		mmput_async(mm);
+
+	return vma;
 }
 
 /*
- * Some userspace memory allocators map many single-page VMAs. Instead of
- * returning back to the PGD table for each of such VMAs, finish an entire PMD
- * table to reduce zigzags and improve cache performance.
+ * Hand the VMA lock off to the next walkable VMA in the page table containing
+ * *vm_start, bounded by @mask, without walking down from the PGD again.
+ *
+ * Upper level tables stay valid: they are freed only once no VMA maps them, and
+ * the VMA held lies within them. retract_page_tables() may free PTE tables
+ * without any VMA lock, so walk_pte_range() revalidates the PMD entry.
+ *
+ * Return true with walk->locked_vma and args->vma set to the next VMA and
+ * *vm_start, *vm_end set to its range here. Otherwise return false, with them
+ * set to the VMA still held.
  */
-static bool get_next_vma(unsigned long mask, unsigned long size, struct mm_walk *args,
-			 unsigned long *vm_start, unsigned long *vm_end)
+static bool get_next_vma(unsigned long mask, unsigned long size,
+			 struct mm_walk *args, unsigned long *vm_start,
+			 unsigned long *vm_end)
 {
+	struct lru_gen_mm_walk *walk = args->private;
+	struct vm_area_struct *next = walk->locked_vma;
 	unsigned long start = round_up(*vm_end, size);
-	unsigned long end = (start | ~mask) + 1;
-	VMA_ITERATOR(vmi, args->mm, start);
+	unsigned long end = (*vm_start | ~mask) + 1;
 
 	VM_WARN_ON_ONCE(mask & size);
-	VM_WARN_ON_ONCE((start & mask) != (*vm_start & mask));
+	VM_WARN_ON_ONCE(!next || next != args->vma);
 
-	for_each_vma(vmi, args->vma) {
-		if (end && end <= args->vma->vm_start)
-			return false;
-
-		if (should_skip_vma(args->vma, args->private))
-			continue;
+	/* this page table is already fully covered */
+	if (end && start >= end)
+		return false;
 
-		*vm_start = max(start, args->vma->vm_start);
-		*vm_end = min(end - 1, args->vma->vm_end - 1) + 1;
+	VM_WARN_ON_ONCE((start & mask) != (*vm_start & mask));
 
-		return true;
+	/* keep walking a VMA left locked below, unless it was skipped */
+	if (next->vm_end <= start || should_skip_vma(next, walk)) {
+		next = walk_trylock_next_vma(args->mm, walk,
+					     max(start, next->vm_end), end);
+		args->vma = walk->locked_vma;
+		if (!next)
+			return false;
 	}
 
-	return false;
+	*vm_start = max(start, next->vm_start);
+	*vm_end = min(end - 1, next->vm_end - 1) + 1;
+
+	return true;
 }
 
 static unsigned long get_pte_pfn(pte_t pte, struct vm_area_struct *vma, unsigned long addr,
@@ -3872,6 +3968,7 @@ static bool walk_pte_range(pmd_t *pmd, unsigned long start, unsigned long end,
 	unsigned int nr;
 	pmd_t pmdval;
 
+remap:
 	pte = pte_offset_map_rw_nolock(args->mm, pmd, start & PMD_MASK, &pmdval, &ptl);
 	if (!pte)
 		return false;
@@ -3887,7 +3984,6 @@ static bool walk_pte_range(pmd_t *pmd, unsigned long start, unsigned long end,
 	}
 
 	lazy_mmu_mode_enable();
-restart:
 	for (i = pte_index(start), addr = start; addr != end; i += nr, addr += nr * PAGE_SIZE) {
 		unsigned long pfn;
 		struct folio *folio;
@@ -3935,12 +4031,17 @@ static bool walk_pte_range(pmd_t *pmd, unsigned long start, unsigned long end,
 	walk_update_folio(walk, args->vma, walk->lruvec, last, dirty);
 	last = NULL;
 
-	if (i < PTRS_PER_PTE && get_next_vma(PMD_MASK, PAGE_SIZE, args, &start, &end))
-		goto restart;
-
 	lazy_mmu_mode_disable();
 	pte_unmap_unlock(pte, ptl);
 
+	/*
+	 * Hand the VMA lock off to the next VMA in this PTE table. The table
+	 * may be retracted while the PTE lock is not held: map it again.
+	 */
+	if (i < PTRS_PER_PTE &&
+	    get_next_vma(PMD_MASK, PAGE_SIZE, args, &start, &end))
+		goto remap;
+
 	return suitable_to_scan(total, young);
 }
 
@@ -4052,7 +4153,7 @@ static void walk_pmd_range(pud_t *pud, unsigned long start, unsigned long end,
 	 */
 	pmd = pmd_offset(pud, start & PUD_MASK);
 restart:
-	/* walk_pte_range() may call get_next_vma() */
+	/* walk_pte_range() may hand args->vma off to a later VMA */
 	vma = args->vma;
 	for (i = pmd_index(start), addr = start; addr != end; i++, addr = next) {
 		pmd_t val = pmdp_get_lockless(pmd + i);
@@ -4088,6 +4189,13 @@ static void walk_pmd_range(pud_t *pud, unsigned long start, unsigned long end,
 
 		walk->mm_stats[MM_NONLEAF_FOUND]++;
 
+		/*
+		 * walk_pte_range() may release @vma on its last entry: flush
+		 * the PMD batch, which uses @vma, first.
+		 */
+		if (next == end)
+			walk_pmd_range_locked(pud, -1, vma, args, bitmap, &first);
+
 		if (!walk_pte_range(pmd + i, addr, next, args))
 			continue;
 
@@ -4097,6 +4205,10 @@ static void walk_pmd_range(pud_t *pud, unsigned long start, unsigned long end,
 		update_bloom_filter(mm_state, walk->seq + 1, pmd + i);
 	}
 
+	/*
+	 * Flush the rest. If the last walk_pte_range() handed @vma off, the
+	 * batch was flushed before it, so @vma is not used.
+	 */
 	walk_pmd_range_locked(pud, -1, vma, args, bitmap, &first);
 
 	if (i < PTRS_PER_PMD && get_next_vma(PUD_MASK, PMD_SIZE, args, &start, &end))
@@ -4145,39 +4257,90 @@ static int walk_pud_range(p4d_t *p4d, unsigned long start, unsigned long end,
 	return -EAGAIN;
 }
 
-static void walk_mm(struct mm_struct *mm, struct lru_gen_mm_walk *walk)
+static const struct mm_walk_ops vma_walk_ops = {
+	.p4d_entry = walk_pud_range,
+	.walk_lock = PGWALK_VMA_RDLOCK_VERIFY,
+};
+
+static void walk_unlock_vma(struct lru_gen_mm_walk *walk)
+{
+	if (walk->locked_vma) {
+		vma_end_read(walk->locked_vma);
+		walk->locked_vma = NULL;
+	}
+}
+
+/*
+ * Walk @mm under per-VMA locks. Each round starts from one locked VMA and may
+ * hand the lock off to later VMAs sharing a page table with it. VMAs that
+ * cannot be locked are skipped. No lock is held between rounds, which is where
+ * cond_resched() and batch flushes happen.
+ *
+ * mm_users is pinned only until the first VMA of a round is locked, see
+ * walk_trylock_next_vma(), so a walker preempted in a round does not hold off
+ * exit_mmap(), which frees the pages before it write-locks the VMAs.
+ */
+static void walk_mm_per_vma(struct mm_struct *mm, struct lru_gen_mm_walk *walk)
 {
-	static const struct mm_walk_ops mm_walk_ops = {
-		.test_walk = test_walk_skip_vma,
-		.p4d_entry = walk_pud_range,
-		.walk_lock = PGWALK_RDLOCK,
-	};
-	int err;
 	struct lruvec *lruvec = walk->lruvec;
+	unsigned long addr = walk->next_addr;
+	struct vm_area_struct *vma;
 
-	walk->next_addr = FIRST_USER_ADDRESS;
+	VM_WARN_ON_ONCE(walk->locked_vma);
 
-	do {
-		DEFINE_MAX_SEQ(lruvec);
+	while (addr < ULONG_MAX) {
+		unsigned long start;
+		int err;
 
-		err = -EBUSY;
+		DEFINE_MAX_SEQ(lruvec);
 
 		/* another thread might have called inc_max_seq() */
 		if (walk->seq != max_seq)
 			break;
 
-		/* the caller might be holding the lock for write */
-		if (mmap_read_trylock(mm)) {
-			err = walk_page_range(mm, walk->next_addr, ULONG_MAX, &mm_walk_ops, walk);
-
-			mmap_read_unlock(mm);
+		vma = walk_trylock_next_vma(mm, walk, addr, 0);
+		if (!vma) {
+			/* the lock may have been handed off to a skipped VMA */
+			walk_unlock_vma(walk);
+			break;
 		}
 
+		start = max(addr, vma->vm_start);
+		walk->next_addr = start;
+
+		err = walk_page_range_vma(vma, start, vma->vm_end,
+					  &vma_walk_ops, walk);
+
+		/*
+		 * Resume where a round cut short stopped, else past the last VMA
+		 * walked, to which the lock may have been handed off.
+		 */
+		if (err == -EAGAIN && walk->next_addr > start)
+			addr = walk->next_addr;
+		else
+			addr = walk->locked_vma->vm_end;
+
+		/* a writer waiting for this lock holds mmap_lock for write */
+		walk_unlock_vma(walk);
+
+		/* flush after each page table walk */
 		if (walk->batched)
 			reset_batch_size(walk);
 
 		cond_resched();
-	} while (err == -EAGAIN);
+	}
+}
+
+static void walk_mm(struct mm_struct *mm, struct lru_gen_mm_walk *walk)
+{
+	DEFINE_MAX_SEQ(walk->lruvec);
+
+	if (walk->seq != max_seq)
+		return;
+
+	walk->next_addr = FIRST_USER_ADDRESS;
+
+	walk_mm_per_vma(mm, walk);
 }
 
 static struct lru_gen_mm_walk *set_mm_walk(struct pglist_data *pgdat, bool force_alloc)
-- 
2.34.1

