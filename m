Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523106;
	b=Ypcewg9RtkDfhxLXYaI4GtZo4r/7iakM8Pbt3/IhA3nDxpZlT+0PpEj+KJ7FGsr3luFm
	 UYxe19LWlApFfwUVTiebmGCPxVAhnUOuv6ZWPrLNIuAlF4KlvB8xmsKdHdqWkwUL3nj/2
	 EhsmOR0RyElINOnwk5b6ieVxg0VMjp53g3NMq25vzXtU0AkmYxCD6m9Lrsz+sTk0OcT12
	 bs7CLsUJxTYEwa5gRx6o1hzznRRT6hhDJmxj2WuRkta7lBYJmfMfZPM/GBpVVTPPWyp6l
	 H6g3/UnRh8z21Tp8oPhzNIT8PCKpVqTqEXMfKPWGB3dR1ZbinzajgzvIYZEqur2Sspg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=OAcLHtwJeufk67EJU77WSNlUNZEc9sJzGv5C7cawtJk=;
	b=aOK+75H9VLlWkvU8+GVbCI6Q9DAMvdCqS+i3W1gotF1qRE1CNpzsB9ruCzUNpZKsEm/D
	 FYpAkPfP5DnrbM59Th4MgE20R7pGyyn/nGA/53HVhpLh/AMRTqMYOClISMEldfrB9dbOW
	 kjQ9dTwPO4GhkNqkemHm6dLDxeC6Y3DHqR9pE0EJs7w8OTsLs8nUHIMIB7asb3dvRqBmL
	 SnhjU19O0A7FrMRF6e+W3d51Vp0AND3gqrV8ew0ahOR71OxNpQG61hl9lDpOPoITeT3Aw
	 84nWHc0CBDYbl9vhwZupR3WdxXOkx51TIii+bqaiq0YlGk5dRaWtMlq4pG5v99tOyew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oOSQYzOA;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 937E3606A323
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 15:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 937E3606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oOSQYzOA
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f81059so723786c88.1
        for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 07:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797523105; x=1798127905; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OAcLHtwJeufk67EJU77WSNlUNZEc9sJzGv5C7cawtJk=;
        b=oOSQYzOA3Hux/nmIOY5Y93F0KVSmc+CLxcwmndeEwQ8taXvmbDF8GAauQqH8srlhfo
         Ld/9AZddTKJ0os6LtMF7EeCO9AZI7qFQ4DzWYejnEM4vX/+So8LQf3yLqak/OmqAAhR5
         Xoi3UAkpCCDj/4HSVgOo6ZyaL6CY3oLsZquF7KHm6iYkHqha4ly+CPJYR15R5AhE//EN
         nQgOOQ7YYxaqXIJsCRQR5uSnLN6gKR7FG7VMf3lJmfMHF8+TlY0Gs9rP31n7BOEigejA
         gZtFcE2hzRmQ/d9KoYZDz12rfPOevKO4t/IoeNOalHX409bbanCq5bVg4G0zLMQyCn0N
         aZ5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523105; x=1798127905;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OAcLHtwJeufk67EJU77WSNlUNZEc9sJzGv5C7cawtJk=;
        b=uJZupvN8150N58kVPsicI1rlJJ4O6sh1DsqblKK4ERxW7qNhqNmXno5hYTyQbTz4V7
         6NiJUe56ETWsD9B5aukGZeIfyd2W4+9x6Dr2zM+7yQfsupp19paDAK7KpZ6Z+FHr3m7L
         X8249cOKGu4BlZ4WZ7Dp1Kx2V2QPQZ/XLuqEe11+mBHVmm0IRIoGkoU5NuAmqKJ2TFiI
         z0gHvChusgpK6quK2zgYAhMO0aYwwdaR6qMpvJFaF/LsIM8o4w3avjQXIdajukBXVnaK
         09r7v4VzVq9ujt5NepFhK2j9sgq1qyLDmYI4gXsSzSGe+okA6zcSlRxlisvuZ4e1M5oF
         yUog==
X-Forwarded-Encrypted: i=1; AL+hErHpznwlflwi+niAhKzAzblhaY+KbPUJYDLaVJPxr6gVUMHaGsW7qzXMFCYbQEPyM5ti3oSfBF9958w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsPn36Hvnh1k3moZ+d+W5EexfaCt9lQdTeXlAhQIVcd4dgWdpu
	nXY0RsxEA3xkKvMvxT8VL2Uu7tWoSiFfrfwqvvUBdSywgm9Q02XFYUC2ksY5Mh2vgVS6SwUo+yS
	0k0zq4g==
X-Received: from dlbrx10.prod.google.com ([2002:a05:7022:170a:b0:1b6:23cb:ef51])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:8145:20b0:1b5:1c22:6fea
 with SMTP id a92af1059eb24-1bbffe32485mr2156177c88.0.1797523104264; Thu, 17
 Dec 2026 07:58:24 -0800 (PST)
Date: Thu, 17 Dec 2026 07:57:55 -0800
In-Reply-To: <20261217155756.3506853-1-surenb@google.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217155756.3506853-1-surenb@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217155756.3506853-5-surenb@google.com>
Subject: [PATCH v2 4/5] mm/vma: add trylock_next_vma() for iterating without mmap_lock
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

The BPF task_vma iterator cannot use lock_next_vma() because it can
be called from contexts which must not sleep and which might have
interrupted a holder of the mmap lock, so it cannot fall back to that
lock.

bpf_iter_task_vma_find_next() therefore reimplements the lookup without
the fallback, by walking the VMA tree under RCU, remembering the bounds of
the VMA it found and then looking it up again by address with
lock_vma_under_rcu(). It reads vm_start and vm_end of a VMA it does not
hold a lock on, has to step by PAGE_SIZE when those turn out to be stale,
and has none of the checks lock_next_vma() performs to avoid missing
VMAs when the address space is modified concurrently.

Provide trylock_next_vma(), which is lock_next_vma() without
the fallback. It never drops the RCU read lock. To avoid ERR_PTR()
returns, have both trylock_next_vma() and lock_next_vma() return an int
error code (0 on success) and pass the read-locked VMA back via an output
parameter (updating lock_next_vma() callers in fs/proc/task_mmu.c).
Where lock_next_vma() would take the mmap lock, trylock_next_vma()
returns an error instead:
- -EBUSY or -EOVERFLOW if the next VMA could not be locked, with the
  iterator left at that VMA so that the caller can skip it using the
  new vma_rcu_iter_last_end();
- -EAGAIN if the VMA tree changed during the lookup and it should be
  repeated;
- -EOPNOTSUPP if VMA locks are not available (!CONFIG_MMU).

lock_next_vma() is now a wrapper around it which adds the mmap lock
fallback. In lock_next_vma() the vma_end_read() (vma_refcount_put())
is now called before the RCU read lock is dropped when falling back,
rather than after. This is safe, vma_start_read() does the same
(calls vma_refcount_put()) on its own error paths.

Convert the BPF task_vma iterator. It keeps its policy of skipping VMAs
it cannot lock, but now takes the end of the skipped VMA from the VMA
tree instead of from the unlocked VMA, and retries the lookup instead of
returning a VMA when one might have been missed.

Chuanhua Han timed the lookup and locking in bpf_iter_task_vma_find_next()
before and after this patch with a debugfs benchmark over a task with
one-page VMAs (the worst case), running both versions back to back in one
kernel. On an Intel Core i7-14700 (turbo on, pinned to a P-core), median
of 24 runs over 8 boots [min-max]:

  VMAs   before               after                change
  50023  3736 us [3719-3788]  2176 us [2157-2210]  -42%
   5023   344 us [342-346]     199 us [197-200]    -42%
    523    31 us [30-31]        17 us [17-18]      -45%

With turbo off, the change is -41% to -44%. BPF task_vma selftests pass.

Signed-off-by: Suren Baghdasaryan <surenb@google.com>
Reviewed-by: Chuanhua Han <hanchuanhua@xiaomi.com>
Tested-by: Chuanhua Han <hanchuanhua@xiaomi.com>
---
 fs/proc/task_mmu.c        |  22 +++++----
 include/linux/mmap_lock.h |  29 ++++++++---
 kernel/bpf/task_iter.c    |  57 ++++++++++------------
 mm/mmap_lock.c            | 100 ++++++++++++++++++++++++++++----------
 4 files changed, 137 insertions(+), 71 deletions(-)

diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
index c7394f80157e..023868625acd 100644
--- a/fs/proc/task_mmu.c
+++ b/fs/proc/task_mmu.c
@@ -160,14 +160,17 @@ static struct vm_area_struct *get_next_vma(struct proc_maps_private *priv,
 {
 	struct proc_maps_locking_ctx *lock_ctx = &priv->lock_ctx;
 	struct vm_area_struct *vma;
+	int err;
 
 	if (lock_ctx->mmap_locked)
 		return vma_next(&priv->iter);
 
 	unlock_ctx_vma(lock_ctx);
-	vma = lock_next_vma(&priv->rvmi, last_pos);
-	if (!IS_ERR_OR_NULL(vma))
-		lock_ctx->locked_vma = vma;
+	err = lock_next_vma(&priv->rvmi, last_pos, &vma);
+	if (err)
+		return ERR_PTR(err);
+
+	lock_ctx->locked_vma = vma;
 
 	return vma;
 }
@@ -522,6 +525,7 @@ static struct vm_area_struct *query_vma_find_by_addr(struct proc_maps_locking_ct
 	struct vm_area_struct *vma;
 	struct vma_iterator vmi;
 	struct vma_rcu_iter rvmi;
+	int err;
 
 	if (lock_ctx->mmap_locked)
 		return find_vma(mm, addr);
@@ -530,25 +534,23 @@ static struct vm_area_struct *query_vma_find_by_addr(struct proc_maps_locking_ct
 	unlock_ctx_vma(lock_ctx);
 	rcu_read_lock();
 	vma_rcu_iter_init(&rvmi, mm, &vmi, addr);
-	vma = lock_next_vma(&rvmi, addr);
+	err = lock_next_vma(&rvmi, addr, &vma);
 	rcu_read_unlock();
 
-	if (!vma)
-		return NULL;
-
-	if (!IS_ERR(vma)) {
+	if (!err) {
 		lock_ctx->locked_vma = vma;
 		return vma;
 	}
 
-	if (PTR_ERR(vma) == -EOVERFLOW) {
+	if (err == -EOVERFLOW) {
 		/* Fallback to mmap_lock on vma->vm_refcnt overflow */
 		mmap_read_lock(mm);
 		vma = find_vma(mm, addr);
 		lock_ctx->mmap_locked = true;
+		return vma;
 	}
 
-	return vma;
+	return ERR_PTR(err);
 }
 
 static struct vm_area_struct *query_matching_vma(struct proc_maps_locking_ctx *lock_ctx,
diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
index 8013e3d6dfa4..bd08f0924735 100644
--- a/include/linux/mmap_lock.h
+++ b/include/linux/mmap_lock.h
@@ -548,13 +548,30 @@ static inline void vma_rcu_iter_init(struct vma_rcu_iter *rvmi,
  * Locks next vma pointed by the iterator. Confirms the locked vma has not
  * been modified and will retry under mmap_lock protection if modification
  * was detected. Should be called from read RCU section.
- * Returns either a valid locked VMA, NULL if no more VMAs, -EOPNOTSUPP on
- * !CONFIG_MMU, -EINTR if the process was interrupted or -EOVERFLOW if the VMA
- * has too many readers, in which case the caller may fall back to using the
- * mmap lock.
+ * On success returns 0 and sets *locked_vma to the read-locked VMA, or NULL if
+ * there are no more VMAs. On failure sets *locked_vma to NULL and returns
+ * -EOPNOTSUPP on !CONFIG_MMU, -EINTR if the process was interrupted, or
+ * -EOVERFLOW if the VMA has too many readers, in which case the caller may
+ * fall back to using the mmap lock.
  */
-struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
-				     unsigned long from_addr);
+int lock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
+		  struct vm_area_struct **locked_vma);
+int trylock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
+		     struct vm_area_struct **locked_vma);
+
+/**
+ * vma_rcu_iter_last_end() - End address of the VMA the iterator looked at last.
+ * @rvmi: The RCU VMA iterator.
+ *
+ * Meant for skipping a VMA which trylock_next_vma() could not lock.
+ *
+ * Return: The end of the range occupied by the last visited VMA.
+ */
+static inline unsigned long
+vma_rcu_iter_last_end(const struct vma_rcu_iter *rvmi)
+{
+	return rvmi->vmi->mas.last + 1;
+}
 
 static inline void vma_assert_can_modify(struct vm_area_struct *vma)
 {
diff --git a/kernel/bpf/task_iter.c b/kernel/bpf/task_iter.c
index 2ee7b3b3c10b..736d9b630fb5 100644
--- a/kernel/bpf/task_iter.c
+++ b/kernel/bpf/task_iter.c
@@ -944,47 +944,44 @@ __bpf_kfunc int bpf_iter_task_vma_new(struct bpf_iter_task_vma *it,
 /*
  * Find and lock the next VMA at or after data->next_addr.
  *
- * lock_vma_under_rcu() is a point lookup (mas_walk): it finds the VMA
- * containing a given address but cannot iterate. An RCU-protected
- * maple tree walk with vma_next() (mas_find) is needed first to locate
- * the next VMA's vm_start across any gap.
+ * This can be called from contexts which cannot sleep and which might have
+ * interrupted a holder of the mmap lock, so use trylock_next_vma() and deal
+ * with its failures here:
  *
- * Between the RCU walk and the lock, the VMA may be removed, shrunk,
- * or write-locked. On failure, advance past it using vm_end from the
- * RCU walk. SLAB_TYPESAFE_BY_RCU can make vm_end stale, so fall back
- * to PAGE_SIZE advancement to guarantee forward progress.
+ * - If the address space changed under the lookup (-EAGAIN), look again. This
+ *   only repeats for as long as VMAs in the range keep changing.
+ *
+ * - If the VMA cannot be locked because it is write-locked or has too many
+ *   readers, we cannot wait for it, so skip it. The end of the VMA is taken
+ *   from the VMA tree rather than from the VMA itself, which is not stable
+ *   without the lock, and is always above next_addr, so this is guaranteed to
+ *   make forward progress.
+ *
+ * - If VMA locks are not supported (!CONFIG_MMU), stop iterating and return
+ *   NULL.
  */
 static struct vm_area_struct *
 bpf_iter_task_vma_find_next(struct bpf_iter_task_vma_kern_data *data)
 {
 	struct vm_area_struct *vma;
+	struct vma_rcu_iter rvmi;
 	struct vma_iterator vmi;
-	unsigned long start, end;
+	int err;
 
 retry:
 	rcu_read_lock();
-	vma_iter_init(&vmi, data->mm, data->next_addr);
-	vma = vma_next(&vmi);
-	if (!vma) {
-		rcu_read_unlock();
-		return NULL;
-	}
-	start = vma->vm_start;
-	end = vma->vm_end;
+	vma_rcu_iter_init(&rvmi, data->mm, &vmi, data->next_addr);
+	err = trylock_next_vma(&rvmi, data->next_addr, &vma);
 	rcu_read_unlock();
 
-	vma = lock_vma_under_rcu(data->mm, start);
-	if (!vma) {
-		if (end <= data->next_addr)
-			data->next_addr += PAGE_SIZE;
-		else
-			data->next_addr = end;
-		goto retry;
-	}
+	if (err) {
+		if (err == -EOPNOTSUPP)
+			return NULL;
+
+		/* Skip the VMA if it can't be locked. */
+		if (err != -EAGAIN)
+			data->next_addr = vma_rcu_iter_last_end(&rvmi);
 
-	if (unlikely(vma->vm_end <= data->next_addr)) {
-		data->next_addr += PAGE_SIZE;
-		vma_end_read(vma);
 		goto retry;
 	}
 
@@ -1020,8 +1017,8 @@ __bpf_kfunc struct vm_area_struct *bpf_iter_task_vma_next(struct bpf_iter_task_v
 	/*
 	 * The verifier only trusts vm_mm and vm_file (see
 	 * BTF_TYPE_SAFE_TRUSTED_OR_NULL in verifier.c). Take a reference
-	 * on vm_file; vm_mm is already correct because lock_vma_under_rcu()
-	 * verifies vma->vm_mm == mm. All other pointers are untrusted by
+	 * on vm_file; vm_mm is already correct because taking the VMA read
+	 * lock verifies vma->vm_mm == mm. All other pointers are untrusted by
 	 * the verifier and left as-is.
 	 */
 	if (snap->vm_file)
diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
index af0f46fa7af3..84e2fcbfae9b 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -412,16 +412,18 @@ struct vm_area_struct *vma_start_read_unlocked(struct mm_struct *mm,
 	return vma;
 }
 
-static struct vm_area_struct *lock_next_vma_under_mmap_lock(struct mm_struct *mm,
-							    struct vma_iterator *vmi,
-							    unsigned long from_addr)
+static int lock_next_vma_under_mmap_lock(struct mm_struct *mm,
+					 struct vma_iterator *vmi,
+					 unsigned long from_addr,
+					 struct vm_area_struct **locked_vma)
 {
 	struct vm_area_struct *vma;
 	int ret;
 
+	*locked_vma = NULL;
 	ret = mmap_read_lock_killable(mm);
 	if (ret)
-		return ERR_PTR(ret);
+		return ret;
 
 	/* Lookup the vma at the last position again under mmap_read_lock */
 	vma_iter_set(vmi, from_addr);
@@ -429,12 +431,14 @@ static struct vm_area_struct *lock_next_vma_under_mmap_lock(struct mm_struct *mm
 	if (vma) {
 		/* Very unlikely vma->vm_refcnt overflow case */
 		if (unlikely(!vma_start_read_locked(vma)))
-			vma = ERR_PTR(-EOVERFLOW);
+			ret = -EOVERFLOW;
+		else
+			*locked_vma = vma;
 	}
 
 	mmap_read_unlock(mm);
 
-	return vma;
+	return ret;
 }
 
 /* Is there no VMA in [start, last]? */
@@ -461,8 +465,39 @@ static bool vma_rcu_iter_may_have_skipped(const struct vma_rcu_iter *rvmi,
 	       !vma_range_is_empty(rvmi->mm, from, to);
 }
 
-struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
-				     unsigned long from_addr)
+/**
+ * trylock_next_vma() - Read-lock the next VMA without falling back to
+ * the mmap lock.
+ * @rvmi: the RCU VMA iterator, see vma_rcu_iter_init()
+ * @from_addr: the address to continue from, normally the end of the previously
+ *             returned VMA
+ * @locked_vma: output pointer for the read-locked VMA, or NULL if there are no
+ *              more VMAs or on error
+ *
+ * Finds the first VMA which ends above @from_addr and read-locks it, confirming
+ * that no VMA between @from_addr and the returned one could have been missed
+ * due to concurrent modification of the address space.
+ *
+ * Never sleeps and never takes the mmap lock, so it is usable where
+ * lock_next_vma() is not. In exchange the caller has to deal with the
+ * cases which that function resolves by taking the mmap lock.
+ *
+ * Context: The RCU read lock must be held.
+ *
+ * Return:
+ * * %0 - On success; the read-locked VMA (or %NULL if there are no more VMAs)
+ *   is stored via @locked_vma.
+ * * %-EBUSY / %-EOVERFLOW - The next VMA is write-locked or has too many
+ *   readers; %NULL is stored via @locked_vma and the iterator is left at that
+ *   VMA, so the caller may skip it by continuing from vma_rcu_iter_last_end().
+ * * %-EAGAIN - The address space changed during the lookup in a way which
+ *   could have made it miss a VMA; %NULL is stored via @locked_vma and the
+ *   caller should repeat the call.
+ * * %-EOPNOTSUPP - VMA locks are not available (!CONFIG_MMU); %NULL is stored
+ *   via @locked_vma.
+ */
+int trylock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
+		     struct vm_area_struct **locked_vma)
 {
 	struct mm_struct *mm = rvmi->mm;
 	struct vma_iterator *vmi = rvmi->vmi;
@@ -470,8 +505,9 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 	int err;
 
 	RCU_LOCKDEP_WARN(!rcu_read_lock_held(), "no rcu read lock held");
+	*locked_vma = NULL;
 	if (!IS_ENABLED(CONFIG_MMU))
-		return ERR_PTR(-EOPNOTSUPP);
+		return -EOPNOTSUPP;
 retry:
 	/* Only trust the iterator's position if the tree cannot have changed. */
 	if (vma_rcu_iter_maybe_changed(rvmi)) {
@@ -480,11 +516,11 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 	}
 	vma = vma_next(vmi);
 	if (!vma) {
-		/* No reason to fallback if nothing left in range. */
+		/* We are done if there is nothing left in the range. */
 		if (!vma_rcu_iter_may_have_skipped(rvmi, from_addr, ULONG_MAX))
-			return NULL;
+			return 0;
 
-		goto fallback;
+		return -EAGAIN;
 	}
 
 	err = vma_start_read(mm, vma);
@@ -500,13 +536,14 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 			goto retry;
 		}
 
-		vma = NULL;
-		goto fallback;
+		return err;
 	}
 
 	/* Verify the vma is not behind the last search position. */
-	if (unlikely(from_addr >= vma->vm_end))
-		goto fallback;
+	if (unlikely(from_addr >= vma->vm_end)) {
+		vma_end_read(vma);
+		return -EAGAIN;
+	}
 
 	/*
 	 * vma can be ahead of the last search position but we need to verify
@@ -515,21 +552,34 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 	 * not be there.
 	 */
 	if (from_addr < vma->vm_start &&
-	    vma_rcu_iter_may_have_skipped(rvmi, from_addr, vma->vm_start - 1))
-		goto fallback;
+	    vma_rcu_iter_may_have_skipped(rvmi, from_addr, vma->vm_start - 1)) {
+		vma_end_read(vma);
+		return -EAGAIN;
+	}
 
-	return vma;
+	*locked_vma = vma;
+	return 0;
+}
 
-fallback:
+int lock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_addr,
+		  struct vm_area_struct **locked_vma)
+{
+	struct vma_iterator *vmi = rvmi->vmi;
+	int err;
+
+	err = trylock_next_vma(rvmi, from_addr, locked_vma);
+	if (!err || err == -EOPNOTSUPP)
+		return err;
+
+	/* Wait for the writers to finish by taking the mmap lock. */
 	rcu_read_unlock();
-	if (vma)
-		vma_end_read(vma);
-	vma = lock_next_vma_under_mmap_lock(mm, vmi, from_addr);
+	err = lock_next_vma_under_mmap_lock(rvmi->mm, vmi, from_addr,
+					    locked_vma);
 	rcu_read_lock();
 	/* Reinitialize the iterator after re-entering rcu read section */
-	vma_iter_set(vmi, IS_ERR_OR_NULL(vma) ? from_addr : vma->vm_end);
+	vma_iter_set(vmi, *locked_vma ? (*locked_vma)->vm_end : from_addr);
 
-	return vma;
+	return err;
 }
 
 /*
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

