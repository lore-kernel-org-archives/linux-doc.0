Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798335941;
	b=x+XtXB/4vigBSL6d5Q/jvEbTAXHm164+5YEsnoxdhG68T8819rcDqphwrKAge9G6GWUn
	 ZLmcI29kR28K9VdpY5xlD/6u5DXUkVS+uVjQ4lm+pJGM4UwISaZHmmsV196tQEQkafO0c
	 T3GBz8fDuaza8LJ/IOY9dOXUp9mEffRopKQ48CoAux//1nwnlEZuEn7PPOOEduRlIukZE
	 Vc1ZWiPmDB0Y/bYcDPtNIOoWZKIiVdpGxDRoOY0kGxEIS9vg3n4GFDwptBcEMzqWfBOVA
	 zK5MzaezP0Bz6cmFx9+IsmI/eInV/9bZJcdujJFNqfvH4MJhSnLsOecSIpkE0bzNpkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798335941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=IMl0DurFilZPRoj3TcFeBciSEd7Db2OIwZkoaHg76Wg=;
	b=rPJBp4u93zFWp133nQvo6dkxw6pWlkcx4CzMwPntA4t+nfOqOkc5nYrMd13ymcTkeWrG
	 /uO2ZlmWRs5pPd70HbjUehEG5bmiq5UOLf+KtE4n0SBrA3zgbR57pISt4IMv+PMZ+vUQM
	 CqQCS/S3xRh/WYqjmr6UzOs6VqqbHtbP/exxQKYf5DA61GWuYL5xwmJnVJ3K7uR4SuOsD
	 P37KKs3aUqlX974VqzgzZsC5a8P2i8lEfT0CMuVckqqLHsXCAndMywJDRVy9DejNWkcci
	 /vLLfks7MUW4UMyH/cLuMUIWvYKykA3PKp0vI+khQuaZhIoj2ixCi24w9ueYpXV0h1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lubrNDv+;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7171606A323
	for <linux-doc@vger.kernel.org>; Sun, 27 Dec 2026 01:45:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7171606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lubrNDv+
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38d06971444so4100926eec.0
        for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 17:45:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798335940; x=1798940740; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IMl0DurFilZPRoj3TcFeBciSEd7Db2OIwZkoaHg76Wg=;
        b=lubrNDv+DFlLwk0eqzoncP78j1Oe5mEw7kQxz32Wy0WQvt8HiXSH2tDPclilMgHCjP
         dmFGnXQXhRTbj/w6Gu4TvElsnXPspgL1xvkfsBOTE/96/z5J5QRN+xkJAanPV9nyszW9
         6Hr3hEQF7rd+4bCfEeE5zw1mQcpwDVZS+YZ20H9OWg+z9ivgDKAD9x6gG2eQF/It9ErD
         nE2PjHYlQBCTWxFfpIBMR+DZKnBv4FXgglzyhnhWZeLZpLMr3fkrY2z4sNLAfSs+xNSU
         WQ3TrPDHxsVvsWBCOn8KkDq1wPbWYl5rvr9vT6DDRFCOWuLdcD2cx7KPxTSM/K4FzYxE
         +V0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798335940; x=1798940740;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IMl0DurFilZPRoj3TcFeBciSEd7Db2OIwZkoaHg76Wg=;
        b=BUzt0kCxQ4urATxq8rNTgkTmrQb35sQlVn+XY8BIqHiZ1DsPFamWGyCt+QDd0i7BWH
         /KN4UItLb7dPEqJavAhyCqM8+o5l+tTMpsO6GsUv10JWjhAwW0ZWJF8bmD8qiTuwPWSs
         1N2ZwrKwO0CE9BdJv9FbZb7xorubuPFJ2HDLNpDy8yl7NTdF7HOLWu4/DJOPTZXKY6BZ
         iiVPGkiqN+mNNERgJ6vot6YUxzEDUF2YAgiOoJH6t701Bt6rSD+X2DwZAap29d2bnZ7W
         BmEVlI/T8HLXvK9HO9Hc1iNfEqOl4/tWkYyXoVqt6spZLqRpk2XtL7G3SNpZJlnJrBjo
         /H1g==
X-Forwarded-Encrypted: i=1; AL+hErHTFBs4+8Hx2a+SA1sp7QDwu2LB70RQQFNmnOYpa8LjCdWyDYNiZNiucpHNfG4NXh3vngQAdmkDRhg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6vrcJQKYg5zq+nSyfGbAx2H2mAQ5WTKRhtFXinfKj/UH6pko+
	cfM5tGz2trKIh43SMYArbCXKH1GlEiES0Yv3E/ZEPBnQU+tCV2xmQX3jO/nNQC8ZfEtcp6XQGrz
	wc1PCZg==
X-Received: from dyba9.prod.google.com ([2002:a05:693c:63c9:b0:38a:c007:d9ed])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:5808:b0:38d:356c:ca6
 with SMTP id 5a478bee46e88-38d356c1dfcmr6933921eec.32.1798335939370; Sat, 26
 Dec 2026 17:45:39 -0800 (PST)
Date: Sat, 26 Dec 2026 17:45:28 -0800
In-Reply-To: <20261227014533.2705394-1-surenb@google.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261227014533.2705394-1-surenb@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261227014533.2705394-2-surenb@google.com>
Subject: [PATCH v3 1/6] mm/vma: do not drop the RCU read lock in vma_start_read()
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, ljs@kernel.org, liam@infradead.org, vbabka@kernel.org, 
	shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, rppt@kernel.org, 
	mhocko@suse.com, hanchuanhua802@gmail.com, baohua@kernel.org, 
	wangzicheng@honor.com, ast@kernel.org, song@kernel.org, jolsa@kernel.org, 
	ihor.solodrai@linux.dev, daniel@iogearbox.net, andrii@kernel.org, 
	eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, 
	yonghong.song@linux.dev, emil@etsalapatis.com, brauner@kernel.org, 
	jack@suse.cz, adobriyan@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, surenb@google.com, linux-mm@kvack.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, bpf@vger.kernel.org, 
	Chuanhua Han <hanchuanhua@xiaomi.com>
Content-Type: text/plain; charset="UTF-8"

vma_start_read() must be called with the RCU read lock held, but it
releases that lock if it fails to lock the VMA. Callers therefore
have to track whether they are still inside an RCU read-side critical
section depending on the return value, and the two callers compensate
in different ways: lock_vma_under_rcu() drops the RCU lock only on
success, while lock_next_vma() has to re-acquire it before retrying a
detached VMA.

The RCU lock was dropped on failure by commit 0b16f8bed19c ("mm: change
vma_start_read() to drop RCU lock on failure") because mmdrop() had to be
called outside of the RCU read-side critical section. In the current
code, the mm is dropped via mmdrop_async(), so this is no longer needed.

Make vma_start_read() always keep the RCU read lock locked. This makes
the locking simpler. Simplify its users.

No functional change intended.

Signed-off-by: Suren Baghdasaryan <surenb@google.com>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Chuanhua Han <hanchuanhua@xiaomi.com>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/mmap_lock.c | 49 ++++++++++++++++++-------------------------------
 1 file changed, 18 insertions(+), 31 deletions(-)

diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
index cadd85b304ea..e2651ebfd689 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -220,8 +220,7 @@ static bool vma_seqcount_is_write_locked(unsigned int vma_seq, unsigned int mm_s
  * Returns the vma on success, NULL on failure to lock and EAGAIN if vma got
  * detached.
  *
- * IMPORTANT: RCU lock must be held upon entering the function, but upon error
- *            IT IS RELEASED. The caller must handle this correctly.
+ * The RCU read lock must be held by the caller.
  */
 static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 					     struct vm_area_struct *vma)
@@ -241,10 +240,8 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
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
@@ -257,8 +254,7 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 	if (unlikely(!__refcount_inc_not_zero_limited_acquire(&vma->vm_refcnt, &oldcnt,
 							      VM_REFCNT_LIMIT))) {
 		/* return EAGAIN if vma got detached from under us */
-		vma = oldcnt ? NULL : ERR_PTR(-EAGAIN);
-		goto err;
+		return oldcnt ? NULL : ERR_PTR(-EAGAIN);
 	}
 
 	__vma_lockdep_acquire_read(vma);
@@ -288,14 +284,9 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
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
@@ -309,7 +300,6 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 	mmgrab(other_mm);
 	vma_refcount_put(vma);
 	mmdrop_async(other_mm);
-	rcu_read_unlock();
 
 	return NULL;
 }
@@ -328,14 +318,13 @@ struct vm_area_struct *lock_vma_under_rcu(struct mm_struct *mm,
 	if (!IS_ENABLED(CONFIG_MMU))
 		return NULL;
 retry:
+	/* RCU is only required for the lookup and the lock attempt. */
 	rcu_read_lock();
 	vma = mas_walk(&mas);
-	if (!vma) {
-		rcu_read_unlock();
-		goto inval;
-	}
+	if (vma)
+		vma = vma_start_read(mm, vma);
+	rcu_read_unlock();
 
-	vma = vma_start_read(mm, vma);
 	if (IS_ERR_OR_NULL(vma)) {
 		/* Check if the VMA got isolated after we found it */
 		if (PTR_ERR(vma) == -EAGAIN) {
@@ -345,18 +334,18 @@ struct vm_area_struct *lock_vma_under_rcu(struct mm_struct *mm,
 			goto retry;
 		}
 
-		/* Failed to lock the VMA */
+		/* No VMA at this address, or we failed to lock it */
 		goto inval;
 	}
+
 	/*
 	 * At this point, we have a stable reference to a VMA: The VMA is
 	 * locked and we know it hasn't already been isolated.
 	 * From here on, we can access the VMA without worrying about which
 	 * fields are accessible for RCU readers.
+	 *
+	 * Check if the vma we locked is the right one.
 	 */
-	rcu_read_unlock();
-
-	/* Check if the vma we locked is the right one. */
 	if (unlikely(address < vma->vm_start || address >= vma->vm_end)) {
 		vma_end_read(vma);
 		goto inval;
@@ -473,7 +462,6 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 		if (!vma_rcu_iter_may_have_skipped(rvmi, from_addr, ULONG_MAX))
 			return NULL;
 
-		rcu_read_unlock();
 		goto fallback;
 	}
 
@@ -486,7 +474,6 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 		 */
 		if (PTR_ERR(vma) == -EAGAIN) {
 			/* reset to search from the last address */
-			rcu_read_lock();
 			vma_iter_set(vmi, from_addr);
 			goto retry;
 		}
@@ -496,7 +483,7 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 
 	/* Verify the vma is not behind the last search position. */
 	if (unlikely(from_addr >= vma->vm_end))
-		goto fallback_unlock;
+		goto fallback;
 
 	/*
 	 * vma can be ahead of the last search position but we need to verify
@@ -506,14 +493,14 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 	 */
 	if (from_addr < vma->vm_start &&
 	    vma_rcu_iter_may_have_skipped(rvmi, from_addr, vma->vm_start - 1))
-		goto fallback_unlock;
+		goto fallback;
 
 	return vma;
 
-fallback_unlock:
-	rcu_read_unlock();
-	vma_end_read(vma);
 fallback:
+	rcu_read_unlock();
+	if (!IS_ERR_OR_NULL(vma))
+		vma_end_read(vma);
 	vma = lock_next_vma_under_mmap_lock(mm, vmi, from_addr);
 	rcu_read_lock();
 	/* Reinitialize the iterator after re-entering rcu read section */
-- 
2.98.0.rc2.307.g244b56dba8-goog

