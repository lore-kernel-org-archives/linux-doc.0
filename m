Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130806;
	b=A/bz7OwQ51Kwl9xAAB2siHwo9GQneZ71w38Dq30OQWdbVDc/VrVDQq1IJjiFwFz8/Fqh
	 nVy6K/uxt9IZegNtkqcczMwXHJdSWhlXJv1ihKkrrLMPzPu/QXYPkHC63lwXdCAQ02fjl
	 VX756nJ33xZE6r2BjnGf3e+MwEDvZNC90uPm/aDOCYy5EON7poLDm/L1EcB1dRCfA0Qqs
	 ovQopt0LuEF4uVoR7MmN9cMGKFTvxHbmcgE84BGr8wnXcRGaqUHkFr3qhQLA4Ldw1wNl9
	 gwwNzj25G1vyzkU2MyqikqX+jygVZtFQ4O+pR/3ROfbDB+iqe8lBrfB8AZcqRnLcUDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IVKyLrZI6JMQt8oGa13vFgNeGdWjtvavpSlL0LSUrV4=;
	b=WSJbICTMnUz060RwWhSDo7JK88WuaY9A8MFsQQ8h3vtt3wAvOv9y8yyvmxmFODTqGs7y
	 IU83DhGem6SCao9hBdmGZGWX4ZX6I2a91jKngYZvlhBe2hg5+UqhPZK8QUngDguHbWOxr
	 wbR1xynuRQWJCMdXPJPu28zKl1+xDxYgEXsPjUy3fjujq2lLsToCyQCFMtP0dyTc+P7qu
	 QEI8yc+AKC5utzVldnH+sDMZY1f8PJdIl6JiJH/zlL1mogk/+60a59xKDO27ra8Uf6kgv
	 c0b/Emndu03IHn0TXnCnyxwlQm6HuEzlAaIFCFLZRMC0ieTJ45pBSgj13Sfyeir/MBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G8JhWMRn;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23250606A31A
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 13:13:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23250606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G8JhWMRn
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2ed3df47bc7so14012535ad.0
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 05:13:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796130805; x=1796735605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IVKyLrZI6JMQt8oGa13vFgNeGdWjtvavpSlL0LSUrV4=;
        b=G8JhWMRn3NtuSXuNFqRaCtvgsJ2EeQrNAyv0VVqxnaJm78kajNRTVAtchlAWCQeTuX
         55TH2FFtoyKJbtfX6D0xcHnQGJueoYYdFl9GFUeVsY3iPx54KV0o29FdXCyClih5yvXX
         Dbrm5/6fxpaNE3Bx3ZdHTonNEJaeIwGBQOQg4eVdGc0qiUKrAic3Sbuab13/OdN6va8C
         5EcGP9YVgz3fJLrXQRAl/F/NFspF3bzez1KP0/HeqS8CsMR6oDhqXkOHndtaWGQ0yswV
         +aK4zNHyTHhZKqLzrIDWQewXKBlCL0D34xoRq8txieQIqxJ77Xt5s+83Geei1K8y7JLK
         1R/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130805; x=1796735605;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IVKyLrZI6JMQt8oGa13vFgNeGdWjtvavpSlL0LSUrV4=;
        b=cJnavTu9LqOjRQ/m/7z4kSFS1kTt6poR4P5OcDKE845rnNEvUory39GWQJfcAm2Dms
         A2i05Jwc5qk1ljCIBJSyL68POzXYF3Mw4/BomrUBoQ8bFoRar0tmaEmtYEyzS+drmyLd
         Dygil3Uyhf2A+2mWuXFsN+io9mDazBslzngkd38mDKLiAX2a2cDTG8wLNvep3zJt/90v
         O9zuzau73YMJEy+TTAlw1elXQa7KpRl7ZyNOqvZS0Z6Gt3RvxdH0av3zq3+uhwGnBdZt
         199rMVkSZ2or9iYtcuKOqo8JRiMbM8d5pXTeK3DofUZa8cHfmcNIA5LMHIlRJeTJKMZV
         KUaA==
X-Forwarded-Encrypted: i=1; AL+hErE3PxdnhuHsFntlekKALUnlqItGp3f05OcWmRVtm60tCKzUdujQ7wdYGm8bFLWSpXoJuEDjLXQs4UY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Xw5W+AmT0ki40fOTZBRwHKfENg9Hemhg+Ain48rXFH/akCvXt
	08+JP8iwTq9A5Z2EmJiehdMmlqHPMLxG9Xpow9Nt5qbMjXyQitmTd3FY
X-Gm-Gg: AZFdTZdZgif76UU+r+ZIjgo+4ft5yYmPqW5RJTvzrMnd9QIrfK2/ffBdMiTOTQ0rgVy
	o4pH//qUBWgywsB9oyOK1Y1tL8wUdlNRI0YlnX4Mn8ncXDeWnWvaCmsnsvpUu8+GAGfBJluPOio
	xmv+hlb3Z+BdHtAJF/A4l20J73jZto1MfMhpWF9Dw8RXTklUHmfKP7JsEQ65HzgfZx+RL5JB2Qk
	mrgG8IT12JralKIKvG1v9yf0PIqMQEVurJ4Py+6j7SPkoAv+qQsbvCF+BERjJ9smZR2kXf6x0BY
	kcyB7IRASGdKYSzedXmXdHm5ASacxs7Gzfca7IggFu47L8dgz3Mn0xcVrvSVZcL8f8WjK8dOHcR
	QlMvFGtKMoPtjEIIpYEZ0r4Go1hPGsJeESoXcnl/gMMNxJWRpjom71iPOpFhyICpDMcgrzyWSHa
	67SozKm99EipoOh/b417QHjAA9eIfZuwE0w+T9GM6Y330GqGxQ9GxEhPdNvUAdaglL771hLu1FR
	0fGSovt7KhMayQNWqit6LiZfouymytAMTFA7pmzz+jOY3/tZsSlZyw/HsrCvNfOtSsvy2Px91Da
	KUNxNw1uYIioSmzvT6GnMA923WGqBQNGpt0q4+VthVFcOVs=
X-Received: by 2002:a17:902:ef45:b0:2ef:d8ce:83e6 with SMTP id d9443c01a7336-2f03edf6f5cmr584101895ad.0.1796130805288;
        Tue, 01 Dec 2026 05:13:25 -0800 (PST)
Received: from localhost.localdomain ([129.126.148.243])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0fe7f9d1asm84313995ad.54.2026.12.01.05.13.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:13:24 -0800 (PST)
From: Chuanhua Han <hanchuanhua802@gmail.com>
X-Google-Original-From: Chuanhua Han <hanchuanhua@xiaomi.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Pedro Falcato <pfalcato@suse.de>,
	Jann Horn <jannh@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	Michal Hocko <mhocko@kernel.org>,
	Matthew Wilcox <willy@infradead.org>,
	Yu Zhao <yuzhao@google.com>,
	Kalesh Singh <kaleshsingh@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	linux-kernel@vger.kernel.org,
	Chuanhua Han <hanchuanhua802@gmail.com>,
	Chuanhua Han <hanchuanhua@xiaomi.com>
Subject: [RFC PATCH 4/5] mm/mglru: hand off VMA locks without dropping the PTE lock
Date: Tue,  1 Dec 2026 21:11:34 +0800
Message-Id: <20261201131135.2914944-5-hanchuanhua@xiaomi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201131135.2914944-1-hanchuanhua@xiaomi.com>
References: <20261201131135.2914944-1-hanchuanhua@xiaomi.com>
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

Under mmap_lock, walk_pte_range() moved on to the next VMA in the same
PTE table while holding the PTE lock. Since the previous patch, it
drops the PTE lock at each such handoff, looks the next VMA up from
the root of the VMA tree, locks it, and then maps, locks and
revalidates the table again. Userspace allocators often map many
small adjacent VMAs, for example Scudo [1], the default allocator on
Android, so one PTE table can span many VMAs, and the walk pays this
for each of them.

In the worst case, 512 one-page VMAs in one PTE table, the walk does
little but hand off. On a Pixel 6, aging this layout takes about 40%
less time with this patch, about 220 ns less per VMA boundary.

The handoff does not need to drop the PTE lock:

 - The current VMA stays locked until the next one is, and the next
   one lies in the same PTE table, so munmap() cannot free the table,
   as at the other levels.

 - khugepaged collapses an anonymous PMD range under the write lock of
   the VMA that covers it, and collapse_pte_mapped_thp(),
   retract_page_tables() and MADV_DONTNEED with CONFIG_PT_RECLAIM take
   the PTE lock to clear the PMD entry, so none of them can free the
   table while the walk holds the current VMA lock and the PTE lock.

So keep the PTE lock, continue a VMA iterator from the current VMA
within the RCU read side critical section of pte_offset_map(), and
read-lock the next walkable VMA with vma_start_read_rcu() before
releasing the current one. A VMA that should_skip_vma() rejects is
unlocked right away: the table is protected by the lock of the
current VMA, not by the skipped one.

The lock is only tried, never waited for. A writer such as mprotect()
holds the VMA write lock and then takes the PTE lock in
change_pte_range(). If the walk waited for the VMA lock while holding
the PTE lock, the two would deadlock. A VMA that cannot be locked is
skipped, as at the other levels.

If the VMA was recycled for another mm, that mm must be dropped
outside the PTE lock and RCU. Fall back to the previous path in that
case: drop the PTE lock, mmdrop(), hand off, and map the table again.

[1] https://llvm.org/docs/ScudoHardenedAllocator.html

Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
---
 mm/vmscan.c | 77 +++++++++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 72 insertions(+), 5 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 9235006442b6..34ddddab9935 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -3558,6 +3558,58 @@ static bool get_next_vma(unsigned long mask, unsigned long size,
 	return true;
 }
 
+/*
+ * PTE level variant of get_next_vma() that keeps the PTE lock, so the table
+ * needs no remap. The PTE lock pins the tables, so skipped VMAs are not kept
+ * locked, and the VMA lock is only tried, so it cannot deadlock against a writer.
+ *
+ * @vmi must be at *vm_end, and is only valid within the RCU read side
+ * critical section of pte_offset_map(). On success, it is left at the end
+ * of the VMA handed off to, where the next call continues.
+ *
+ * Return false if nothing is left, or if a recycled VMA left *drop_mm, which
+ * must be mmdrop()ed after dropping the PTE lock and leaving RCU.
+ */
+static bool get_next_vma_rcu(struct mm_walk *args, struct vma_iterator *vmi,
+			     unsigned long *vm_start, unsigned long *vm_end,
+			     struct mm_struct **drop_mm)
+{
+	struct lru_gen_mm_walk *walk = args->private;
+	unsigned long start = *vm_end;
+	unsigned long end = (*vm_start | ~PMD_MASK) + 1;
+	struct vm_area_struct *vma;
+
+	VM_WARN_ON_ONCE(walk->locked_vma != args->vma);
+
+	/*
+	 * Nothing is left in this PTE table, or this is the last table in the
+	 * address space and end wrapped to 0, which means no limit below. No
+	 * user memory lies in that table.
+	 */
+	if (!end || start >= end)
+		return false;
+
+	for (;;) {
+		vma = walk_trylock_next_vma_rcu(args->mm, vmi, start, end, drop_mm);
+		if (!vma)
+			return false;
+
+		if (!should_skip_vma(vma, walk))
+			break;
+
+		vma_end_read(vma);
+	}
+
+	vma_end_read(walk->locked_vma);
+	walk->locked_vma = vma;
+	args->vma = vma;
+
+	*vm_start = max(start, vma->vm_start);
+	*vm_end = min(end - 1, vma->vm_end - 1) + 1;
+
+	return true;
+}
+
 static unsigned long get_pte_pfn(pte_t pte, struct vm_area_struct *vma, unsigned long addr,
 				 struct pglist_data *pgdat)
 {
@@ -3674,6 +3726,8 @@ static bool walk_pte_range(pmd_t *pmd, unsigned long start, unsigned long end,
 	struct pglist_data *pgdat = lruvec_pgdat(walk->lruvec);
 	unsigned int nr;
 	pmd_t pmdval;
+	struct mm_struct *drop_mm = NULL;
+	struct vma_iterator vmi;
 
 remap:
 	pte = pte_offset_map_rw_nolock(args->mm, pmd, start & PMD_MASK, &pmdval, &ptl);
@@ -3690,7 +3744,11 @@ static bool walk_pte_range(pmd_t *pmd, unsigned long start, unsigned long end,
 		return false;
 	}
 
+	/* only valid in the RCU section of pte_offset_map(): reset on remap */
+	vma_iter_init(&vmi, args->mm, end);
+
 	lazy_mmu_mode_enable();
+restart:
 	for (i = pte_index(start), addr = start; addr != end; i += nr, addr += nr * PAGE_SIZE) {
 		unsigned long pfn;
 		struct folio *folio;
@@ -3738,16 +3796,25 @@ static bool walk_pte_range(pmd_t *pmd, unsigned long start, unsigned long end,
 	walk_update_folio(walk, args->vma, walk->lruvec, last, dirty);
 	last = NULL;
 
+	if (i < PTRS_PER_PTE &&
+	    get_next_vma_rcu(args, &vmi, &start, &end, &drop_mm))
+		goto restart;
+
 	lazy_mmu_mode_disable();
 	pte_unmap_unlock(pte, ptl);
 
 	/*
-	 * Hand the VMA lock off to the next VMA in this PTE table. The table
-	 * may be retracted while the PTE lock is not held: map it again.
+	 * The handoff above stopped at a recycled VMA. Drop its mm now that
+	 * neither the PTE lock nor RCU is held, then hand off and map the
+	 * table again, which may have been retracted meanwhile.
 	 */
-	if (i < PTRS_PER_PTE &&
-	    get_next_vma(PMD_MASK, PAGE_SIZE, args, &start, &end))
-		goto remap;
+	if (unlikely(drop_mm)) {
+		mmdrop(drop_mm);
+		drop_mm = NULL;
+
+		if (get_next_vma(PMD_MASK, PAGE_SIZE, args, &start, &end))
+			goto remap;
+	}
 
 	return suitable_to_scan(total, young);
 }
-- 
2.34.1

