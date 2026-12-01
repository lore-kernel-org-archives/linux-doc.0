Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130769;
	b=m0OHywdawgliK3ZV+pgs5v+LWm+kyf1vuM+J6lUCEGHvEny37NgSt/q8iibfSv7ETRf7
	 Z2EZA8Kx+TqsCdNpNurxhP0vHiv+Zri5UDoQ98iDvyoD2PGfjIp7sCXJ+LT3Om+HBOORr
	 9hH95fIQQy4h+06aFSkfeswkSBxsRgR1YY+6jaSHKEbh54ajZHvDzp+tCJtr7jDxxbNOm
	 67IwooxR68nSVqV4JFGtid3+Kt9JpHlsLJ+OIqSuQtZ+F5FofX4FxAe1TiKiqnO2dPC1+
	 qQYQfP//VAlGwPxGicpY0L6ZsFzNal4bdRoYgXhlhNW7IXFYJv8pDipESZvheVT+Rjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lc+36bSD3STqREm468HkZT5k/sqv0j74mdRVDRSC/Bo=;
	b=q9cAb26dIlbBtr+TrKbSdBqPtm+O++InrbUR0XLdANklaSnrzNzI8I6+Ocx91kVwPJMc
	 QF5z9J66i8LmAEqcrHMkfYfXg7geV8e1KLl9tBgoMNOHFfdECdYRRKZYBjAeK1sR+x0Or
	 7r88IZYxkzGSrd4y8al+0FcxlTCPYpEMjz2WqA0tP2qGWuATlAaZWFIGvk96auGfhMUSQ
	 XAeaAJQxBUewGsGW1qtgXeXfqSuaWGl3IspQufU93SS/IaVhkkR6wNJ+oKDSP+80r9VMa
	 Qw+2bIWkHgNqeVM+UoNhdKm1mes7jRzKpw08so61+ZW+YtYNFoaEly8fUgF2rmqquGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wGMQWEJ2;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D66606A320
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 13:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3D66606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wGMQWEJ2
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b5ae415f7fso863351b3a.0
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 05:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796130768; x=1796735568; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lc+36bSD3STqREm468HkZT5k/sqv0j74mdRVDRSC/Bo=;
        b=wGMQWEJ2PBm+7Y4LYXYm5TAr3KUxbps1OepPJ8N9HSY69LFU7YkPBqrVnX8gIg9l3i
         1FiGdSvgSlf0O6VWWJGW5pH2IUCdIx4lqCBHPKhJ2lYlSumaLYFPiTqRE5Q0wEUaU5+2
         dTYMZSA/I+qZXKDQitOsceHFeM6xSX7bZPQqWh5SF4TtbynxsKQiiTOODDtUxRkjQg66
         HOIYbAaNqkAO3pTu104cPoLPiV45rjgtJx9TUDWboONK6POAo0uz/Nd1iVQ10M2ZiYov
         EKMYc7MEvEg5wYTSOgzFbLIFPlOrjyOHX1xIVwtzqvNAbH86AL63FS06mguUJIzcsXP9
         05NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130768; x=1796735568;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lc+36bSD3STqREm468HkZT5k/sqv0j74mdRVDRSC/Bo=;
        b=CWXtpagz7bMGY85duVZWqaG9r1v8VOJNuT6x8jPiP8pLVG83NI8STlYnViF6M+0O+j
         DyasSZOF5GCQsWKe0PhxpaqvYbvCNGmmjae1qNxf4KlYJuHPHW6LoKiQNAftgNx9xGx0
         wCGiLkD2smZ4dO0BkY1QbNtS+jS5zBuveULyz8ydZj5dScglAp/nMUrfzhF9bYwhlzzA
         ffzEL9d6gMUnZyGs7enD+K8fav4jidGCiLcCoKoNP73MSJXulDemCa+IOhvy8h1ShyB8
         752yZv6uZeycvm1XUDS33GJgaOJ0LlU3DVt9sMVv91PdNYA2Pa9NZpEbTf8iWNwE4mEK
         u0dQ==
X-Forwarded-Encrypted: i=1; AL+hErEbXaHNx2QFdhb4fCr6irdM7ojiXi7S038SpzrcHYNdGFmGIw6OW9Ct21XhWv28+jclQ/8r7qt6ClU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/mAwIrdiv7U7wfBzP8PEtjmVNRH4j1xne9ediWZ2acPSZRgK9+
	MEGg4yEiOgrWF0yC/+ok/esLKwRQ/cWDCTw9MiqyRrhJasS+dgGSfX4d
X-Gm-Gg: AZFdTZfHFrnjsZQWTecybp90TvhDC8DZCxCZioOdth4xJnbS5uYNoQKGCBl5Q+NDMgQ
	sZZgbglNIRWVvgzqRZEdaxzd+qc54robzXcT0qQEUNnK0elxYOBV4DxHini2+QWPRxEluGvf8n7
	ZZCtRyu6VFzPISOKnXpYQs2T0hQONtD9aLkR0514X8X6xSJQm1ssI0gS7GlDbm9AEydFtYWsIO2
	7wgeNqGki2QJ7aaW5xqsPu9CqNfCYlBM+XwtN72RtJ/ERRyO27QNICKZXwefuoXMLI3JkkIGOHs
	Ve4r9PLyqQqF5o3P1PQLTV8Hz19v3SFAQqmQQ0pPHyw7k/Pvwv9CWGxSc0xKyNNUIMdPznKKS4y
	OWCW5Fs1yEZbjlSn+EKrCepbNpTNZ1J7QOm3txIOd7jaGWOZ21r4bDimaTyvyI1Sh0oop6uATZu
	5gwCYC3e1mVKR2BMyGkExNlgR+lnIx0OejpgcjjMrSFXTfZLpTdQGfAsXABWbBi07AO8MASA26u
	vuPkacv0MATtBW+5DB+lhWkzjbnx9YYIcdoptMAgxDSY4Z9108woju7v5J23vQU3snRiTY9gEYV
	UGzqM72JItA177t4On5G1FkpRBSdNiZSquJtsgUdu46kZtndnAq0rlNkgd7ebfkYGld7
X-Received: by 2002:a17:903:32ca:b0:2e9:5c29:9955 with SMTP id d9443c01a7336-2f03f1e871amr610192015ad.4.1796130767727;
        Tue, 01 Dec 2026 05:12:47 -0800 (PST)
Received: from localhost.localdomain ([129.126.148.243])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0fe7f9d1asm84313995ad.54.2026.12.01.05.12.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:12:47 -0800 (PST)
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
Subject: [RFC PATCH 1/5] mm/mmap_lock: add vma_start_read_rcu() helper
Date: Tue,  1 Dec 2026 21:11:31 +0800
Message-Id: <20261201131135.2914944-2-hanchuanhua@xiaomi.com>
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

A later patch makes the MGLRU aging walk lock VMAs one at a time instead
of holding mmap_lock for the whole mm. The walk only tries to read-lock
each VMA it finds under RCU, and skips the VMA if its lock is held for
write, rather than waiting for the writer. It does so in two places:

 - While iterating the VMA tree under RCU.

 - While holding a PTE lock, inside the RCU read side critical section
   of pte_offset_map(), to hand the VMA lock off to the next VMA in
   the same PTE table without dropping the PTE lock. Waiting there
   could deadlock: a writer such as mprotect() takes the PTE lock
   after the VMA write lock.

vma_start_read() does not fit the second place, and is awkward in the
first. When it fails, it leaves the RCU read side critical section,
which the PTE table mapped by pte_offset_map() depends on, and the
iteration has to look the next VMA up again. If the VMA has been
recycled for another mm, it also mmdrop()s that mm, and __mmdrop() is
heavy enough that vma_start_read() already defers it until after RCU;
it should not run under a PTE lock either. lock_vma_under_rcu() and
lock_next_vma() build on vma_start_read() and, on failure, retry or
fall back to mmap_lock. The walk cannot open code the locking, which
relies on helpers private to mm/mmap_lock.c.

Move the body of vma_start_read() into __vma_start_read(), which stays
in the RCU read side critical section and returns the other mm through
@drop_mm instead of dropping it, and rebuild vma_start_read() on top
of it with the same behavior.

Add vma_start_read_rcu() on top of __vma_start_read(). It returns NULL
both when the VMA cannot be locked and when it is detached, since the
walk skips it either way. The caller mmdrop()s the mm returned in
@drop_mm after dropping its spinlocks and leaving RCU, and, as with
any VMA found under RCU, checks that the locked VMA still covers the
range it expects.

No functional change.

Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
---
 include/linux/mmap_lock.h |  3 ++
 mm/mmap_lock.c            | 75 ++++++++++++++++++++++++++++-----------
 2 files changed, 58 insertions(+), 20 deletions(-)

diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
index bada7a03ddf4..04bab16e3de2 100644
--- a/include/linux/mmap_lock.h
+++ b/include/linux/mmap_lock.h
@@ -536,6 +536,9 @@ static inline void vma_mark_detached(struct vm_area_struct *vma)
 
 struct vm_area_struct *lock_vma_under_rcu(struct mm_struct *mm,
 					  unsigned long address);
+struct vm_area_struct *vma_start_read_rcu(struct mm_struct *mm,
+					  struct vm_area_struct *vma,
+					  struct mm_struct **drop_mm);
 
 static inline void vma_rcu_iter_init(struct vma_rcu_iter *rvmi,
 		struct mm_struct *mm, struct vma_iterator *vmi,
diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
index 073c5125b424..028a41d6804a 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -220,11 +220,13 @@ static bool vma_seqcount_is_write_locked(unsigned int vma_seq, unsigned int mm_s
  * Returns the vma on success, NULL on failure to lock and EAGAIN if vma got
  * detached.
  *
- * IMPORTANT: RCU lock must be held upon entering the function, but upon error
- *            IT IS RELEASED. The caller must handle this correctly.
+ * RCU lock must be held, and is kept held. The function does not sleep. If the
+ * vma got attached to another mm, that mm is grabbed and returned in @drop_mm,
+ * and the caller must mmdrop() it, outside the RCU read side critical section.
  */
-static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
-					     struct vm_area_struct *vma)
+static struct vm_area_struct *__vma_start_read(struct mm_struct *mm,
+					       struct vm_area_struct *vma,
+					       struct mm_struct **drop_mm)
 {
 	unsigned int vma_seq;
 	unsigned int mm_seq;
@@ -232,6 +234,7 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 	int oldcnt;
 
 	RCU_LOCKDEP_WARN(!rcu_read_lock_held(), "no rcu lock held");
+	*drop_mm = NULL;
 	/*
 	 * Check before locking. A race might cause false locked result.
 	 * We can use READ_ONCE() for the mm_lock_seq here, and don't need
@@ -241,10 +244,8 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 	 */
 	vma_seq = READ_ONCE(vma->vm_lock_seq);
 	mm_seq = READ_ONCE(mm->mm_lock_seq.sequence);
-	if (vma_seqcount_is_write_locked(vma_seq, mm_seq)) {
-		vma = NULL;
-		goto err;
-	}
+	if (vma_seqcount_is_write_locked(vma_seq, mm_seq))
+		return NULL;
 
 	/*
 	 * If VM_REFCNT_EXCLUDE_READERS_FLAG is set,
@@ -257,8 +258,7 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 	if (unlikely(!__refcount_inc_not_zero_limited_acquire(&vma->vm_refcnt, &oldcnt,
 							      VM_REFCNT_LIMIT))) {
 		/* return EAGAIN if vma got detached from under us */
-		vma = oldcnt ? NULL : ERR_PTR(-EAGAIN);
-		goto err;
+		return oldcnt ? NULL : ERR_PTR(-EAGAIN);
 	}
 
 	__vma_lockdep_acquire_read(vma);
@@ -288,14 +288,9 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 	mm_seq = raw_read_seqcount(&mm->mm_lock_seq);
 	if (unlikely(vma_seqcount_is_write_locked(vma_seq, mm_seq))) {
 		vma_refcount_put(vma);
-		vma = NULL;
-		goto err;
+		return NULL;
 	}
 
-	return vma;
-err:
-	rcu_read_unlock();
-
 	return vma;
 err_unstable:
 	/*
@@ -305,16 +300,56 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 	 * releasing vma->vm_refcnt.
 	 */
 	other_mm = vma->vm_mm; /* use a copy as vma can be freed after we drop vm_refcnt */
-
-	/* __mmdrop() is a heavy operation, do it after dropping RCU lock. */
-	rcu_read_unlock();
 	mmgrab(other_mm);
 	vma_refcount_put(vma);
-	mmdrop(other_mm);
+	/* __mmdrop() is a heavy operation, leave it to the caller. */
+	*drop_mm = other_mm;
 
 	return NULL;
 }
 
+/*
+ * As __vma_start_read(), but upon error the RCU lock IS RELEASED. The caller
+ * must handle this correctly.
+ */
+static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
+					     struct vm_area_struct *vma)
+{
+	struct mm_struct *drop_mm;
+
+	vma = __vma_start_read(mm, vma, &drop_mm);
+	if (IS_ERR_OR_NULL(vma)) {
+		rcu_read_unlock();
+		if (drop_mm)
+			mmdrop(drop_mm);
+	}
+
+	return vma;
+}
+
+/**
+ * vma_start_read_rcu() - Read-lock a VMA found under RCU, staying under RCU.
+ * @mm: the mm_struct the VMA is expected to belong to
+ * @vma: the VMA, found under the RCU lock held by the caller
+ * @drop_mm: set to an mm the caller must mmdrop() after dropping its spinlocks
+ *           and leaving the RCU read side critical section, or NULL
+ *
+ * Unlike vma_start_read(), this does not leave the RCU read side critical
+ * section on failure, nor mmdrop() a recycled VMA's mm, so it may be called
+ * with a spinlock, e.g., a page table lock, held. Failures are not retried.
+ *
+ * Return: @vma read-locked, or NULL if it could not be locked or got detached.
+ * The caller must check that the VMA still covers the range it expects.
+ */
+struct vm_area_struct *vma_start_read_rcu(struct mm_struct *mm,
+					  struct vm_area_struct *vma,
+					  struct mm_struct **drop_mm)
+{
+	vma = __vma_start_read(mm, vma, drop_mm);
+
+	return IS_ERR(vma) ? NULL : vma;
+}
+
 /*
  * Lookup and lock a VMA under RCU protection. Returned VMA is guaranteed to be
  * stable and not isolated. If the VMA is not found or is being modified the
-- 
2.34.1

