Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214892;
	b=HHYzl7+uiyLYgvvybAYdF5oCgiiZLvc4CsX3gFD9Bf8c0kKFR3SjYw0KU8l/PAu0G3/O
	 9u7lPXW1lCwL2Guv4aq5Xy4Iw5GvPLbWJ2FcL4YIs3yPKjjvFnmaAWopVTqKF0VFj9QUH
	 el1bivAcNi6rF+VrFWbIiTUEl1Ftd8LExNabwE1nGazx2wKt0tD9nYcKV3zhHtNKlxLAA
	 uOA4XWnhIpx1WEqYeHTmPxAimA7AZ1TZUOprNGVfzoUh9577ITTmZs3+TH6CLnkkHxEls
	 mQFXpWyvPNjVLnVbqrsDUsprcfOt0s1nf/KXFKy+Mr1T89FDYj0DnaRJvsB/GpIIP0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Y38e2WCAd63xTG+8xtMFrGJ+C2i786KD38pKk1leC3k=;
	b=sPWXtAPIfVhzY3HwlUIJygCnUSD3CD3iwDkQu5WrEvuHc6J44fPMu0OvLqmyp0PQ+SES
	 hR6bgq1VBi/SDLbOFkaqro7u9/a1jgRbF7hI2Iv2HrwFLXeJ9TRsDAJOQwvPY69xofzDu
	 QkzOYJ8Xw8v3LW63B0RK3cgTVaYr90rr1ebGmewJXgWWK+qzXC3Ve5qWJ3sf0QtY+OAq8
	 hbGVftx5C6P94j/eZ1DobF87ol7Pu2do9w2p/Yhvx2NhPdraCOCUkrtlI6q5kSxH3iSla
	 gFvHweCmWL2AXzm087hwOO3+HfRy7taHn4JovgprgJ8rpCm6l1JPCFm/++CjJ+Wdiog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bnSWIYoT;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD41606A33A
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 02:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BD41606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bnSWIYoT
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a0f79047so3612111eec.1
        for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 18:21:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797214891; x=1797819691; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y38e2WCAd63xTG+8xtMFrGJ+C2i786KD38pKk1leC3k=;
        b=bnSWIYoTacKJTc5HZVygzlCl6HOLQ9ez/Jiz+kPj8+93jKyvSbHHs/mpwxIazHjPqH
         PabB1UAB+c4B41OLKMz/6MHki8WNSflG89Ah8NCIaIpaM4Rx7iHRds75zLoNgC3ezHPa
         rjXyNPyuLjXEQSxQDHcWdTckF42fcfJaj097On3MwW2ASbWktWiUIAYT9YNPVs6q8fL2
         /VifB6zmXkYnuKwHBlg40yQOVbImaW1TrM2ncWY6+gOP8bMMiXsQaQ8qD0K7t1jj9Bw/
         W8REpXHDXcOHSdrWrJ7G/veSevbY9KV3o01wVJ2YMB3bIyELBS18RzxUrBcES5lGHaD5
         mBiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214891; x=1797819691;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y38e2WCAd63xTG+8xtMFrGJ+C2i786KD38pKk1leC3k=;
        b=AdaKT0i8nQFQ3HCtLXlV8QDgGUfk3x1bCnRxbSNvoIGcLvvG06CnwG3uw0zpcCIMHG
         IxlbZg5aWPDExzerA/1ZFUOm+biwfEQSke1BUrM9QA05qb8lDhIWjGTjffbXnJHISTmk
         eJbtpKW2nDK2eBK65dwti3Pzix8BMDrjPg3YfSUkZz70705D4SrxL+CPL2+nFbsn3Rge
         BCGnTlqixfzR4p/s8YhO0gQbRiHtdbL8n1VdxiKTwvgEQ1JJjufOuVB1mOoL7zWKVVyJ
         6ivEGvLbe/nfSJHcH8ECgnEqvhKRHqjvCuqEQo4iu/zvPTUNNRPsFDJehZ7koIrmJaa2
         CwCA==
X-Forwarded-Encrypted: i=1; AL+hErFBxlyvqtEhPok1fcYrboBh48h911TXiUoYGZ9vwRztho43OPs6yVrFAMzB/kVAqYY+OP1US/atAyc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHQn9zq7JdB+DHgAD1Pqyhf6TWszC/4qE5dhXG3EkIRk8NbIUY
	AZKMSdSpvJ5R3g79CD3dbMH6/qkh33E5d2uuOgAEMzZQlJaDNK2VT1D2J6rKJWDJKyl17+5XiU7
	idd4X5A==
X-Received: from dyu28.prod.google.com ([2002:a05:693c:811c:b0:387:55a8:cf49])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:2150:b0:389:9758:295f
 with SMTP id 5a478bee46e88-389f6414da9mr7306038eec.29.1797214890983; Sun, 13
 Dec 2026 18:21:30 -0800 (PST)
Date: Sun, 13 Dec 2026 18:21:22 -0800
In-Reply-To: <20261214022125.150073-1-surenb@google.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214022125.150073-1-surenb@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214022125.150073-2-surenb@google.com>
Subject: [PATCH 1/4] mm/vma: do not drop the RCU read lock in vma_start_read()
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
	linux-fsdevel@vger.kernel.org, bpf@vger.kernel.org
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
2.56.1.987.g2ec0ab4260-goog

