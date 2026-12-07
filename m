Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656457;
	b=UyA2hn9bA7z4WwzvMFMSOwwZZRY0F4/yAzygHtWAyoYTLBRuswxiaLwgyhDqsDQJUwqm
	 IAfNjeQejEvRgi3OxX1ozDGDH51wzHdPOJO92XCt1sM7kX9OVI66/HgpF44Py/sYhNLQz
	 7Q+gzFyCwUMyRdx6uefrjpucYw5+81lTEzQJfBudc8mN2fe/khwKxafkhrA/IsBFD6O4R
	 2uvwzm0JGayh9L/ur0nGwmHa1IwJ9v7szX+fBEF4qaSUsTu6YEgwzBiV+7i50G2vjxd2b
	 ErArs6DTij39B7p8yb7TdKCEj7XpJCUe4110oGlGlLIk8g1k4Orvr45TYKf3fkHVyWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Mkb8N52hbYWHfBtFyg3sUGBteEjxRSBROZy6HU2bcdU=;
	b=I5EhqMerQlyn3oA6dxx5MPMnpG9D2zI72OMB+DTGKmPYGxnv40dwQMydG91HSrZVUdZO
	 R2PcMpbRz3xQI3lzwDbmbow8Q18zJzXSsAz8qI3hdA68/mviGwtXSI+uQEQ8bBVFipfBZ
	 m1CL0NyAUhkZ/E95XJC18Hdqcv4eGV/fdnwqalWVotOcptEBjqX+W3hK8f6+Z2RlX3H89
	 dsBbGooBU6JwUT3h6QpO1MEEs9innbjdh303dTCF5x5dKR3jeY2GkppI8e043jnTm1rhF
	 sZRVUT7voeB/RYORs2A0gpeaxO0X8VUdoq1yl1b7nF4OfJ65Mh9/z/ARaFP7KaDG0ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0klPcUqj;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1B28606A69D
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 15:14:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1B28606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0klPcUqj
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1a2af4c8d00so4445550c88.0
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 07:14:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796656454; x=1797261254; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mkb8N52hbYWHfBtFyg3sUGBteEjxRSBROZy6HU2bcdU=;
        b=0klPcUqjtjuTdNZi2kbb3vsrv+7KFH9FMRiG3MD72zBP0mIMBrfYfZ+q1KcsWIsEKC
         V0cw7PsOirFD4TRqpqBt7PqZspeN/rHKCKa2lyY2byIRCtR1BKHI0wCgCc2dZyTvVzqZ
         XCXUywMp+jO/0jHvCixyHOHnJ8cf+gRuRf0fkmIncxcS4aPlUJfodtIcvj6iFTcH9NrC
         s7a42nDR4T9UnIeJK2qM47OIuE0FDHx4BaA/fxL7yjscCuLkWDDkQwt3rUkCIN4FymRw
         uMaqcFw6LTulpEEYvFTxFJHCGcWRZa10V5Aws+0UnN+HeZXFQ0jdYzm4nzy6kjjOwFVt
         oL4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656454; x=1797261254;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mkb8N52hbYWHfBtFyg3sUGBteEjxRSBROZy6HU2bcdU=;
        b=0/hV6gvrcG40UD6R8qDiSmdZQErXGx8Bwc7a2ALlzN/sz4kv1J6xpmzjMl5y3Kj7Ga
         ayj23PGlXWt8/cBwKqQ/5H9EypMG66CT3fbQJV7pWzXPhdl25452Kv4ppBx4zzU06rNe
         SDPw9xYlL0IECz0ReIeRWAuASUgc9xRhMtSqVKCUi+wCKojTu1sWDbjf+2ppt0Ky0WQ5
         Q8XTmnmV7Wbij/3nfwQfhQtXqrKNC2ij0pKggXfIguaZIMMjW2SD9oYZJCsvCOorMteD
         37q9xM2tbDvpY3RdiZ6626fJ4kom7YZbNV5o1CAo1o8vbYofFlOu35lh32N2K/TBi/pS
         G4lA==
X-Forwarded-Encrypted: i=1; AL+hErG7IFgPSrcYUIWrb1Uv44yx1sh4/t8bHFw7Bh4V/+G43vQiGDfNoNE2LikXfel6cUz+phbHCiyMACM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+G7ExgVk9Ptt4hkhhhBxCgraHnqtK6OmCyMap3WBXGPqgOjpWc
	lZq4kbE4/g5HQM4XRnFoWEhZCC0/s61kb3P79H0MECW5B58hrgE5WsM1
X-Gm-Gg: AZFdTZdhTvWyYKo6QqvIaFix4Ce2sDsX89JU3cTZempbknianE9Ytcw211uLNeE9nd8
	PXPsltEaE5dPLuB7D/LPwiUn3UC88sfB1M3M3MSLDER8zxi4VIn8vrBnx4yx1aaUalnrz20NTIz
	8OWmFbMkb3ZyZ8hNr7sjATh2PWcIjzc0YAzGEEhQMZ4CLYLqT4pPILsFSGAy2LPp14zGhZOkEuS
	VtTsacsKlfdu1T1odAX8QNx52IBsY1xJHRqYu/1MQiBq4RS5+q9SE764nxJd21Yzsy8+PSUGA7L
	5zwqGvj+HNJhrQppqoa0/SL1lemlunViaM7boigYyGoPyN6PfPXleR5eWHfgs9VNjp1mk3y/zD/
	JUvUwBmBye1r1ujTmDFZ+62MdWnj4dy2uYmzcO3FuoXA/7tG/0rbxLhHq+PxvR2TeuQ9ZfTW4hr
	Igy4rn5GXu2LWMEkmPF9qDNA+XZy5osPA5Q90hdDykZgMRy9t4GopPQ/UciHuGNz3jnGY+EFGhL
	dxXUrBTDKuNW6eddbVzzuMI4K9Jo2HAfMoFTj1HOn82huwdBafgO7d9Wi2H7iNuTsEIlvqVmp2d
	RaG9ytpor/s12ptesNfY66kVjcDB+0NcDe9hzTGqqaVRpoCx2YVT2pDnWeC0peYExQEWTnngxat
	qtCVVuiCQIpqj
X-Received: by 2002:a05:693c:3697:b0:387:3032:8cfe with SMTP id 5a478bee46e88-38752153c3fmr10941550eec.25.1796656453491;
        Mon, 07 Dec 2026 07:14:13 -0800 (PST)
Received: from localhost (144.34.225.111.16clouds.com. [144.34.225.111])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm47785692eec.19.2026.12.07.07.14.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:14:13 -0800 (PST)
From: Lai Jiangshan <jiangshanlai@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Lai Jiangshan <jiangshan.ljs@antgroup.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>,
	Peter Xu <peterx@redhat.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-mm@kvack.org,
	linux-doc@vger.kernel.org
Subject: [PATCH 2/2] userfaultfd: keep unread faults on a separate list
Date: Mon,  7 Dec 2026 23:14:00 +0800
Message-Id: <20261207151400.91251-3-jiangshanlai@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261207151400.91251-1-jiangshanlai@gmail.com>
References: <20261207151400.91251-1-jiangshanlai@gmail.com>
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

From: Lai Jiangshan <jiangshan.ljs@antgroup.com>

Reading a fault moves its wait entry between two queues. A concurrent
waker can see both queues empty during that move, so it needs a
sequence counter to retry the lockless check.

Keep each fault on one wait queue until it is woken or withdrawn. Give
the stack waiter a second list entry for unread faults, protected by
the same lock. Insert faults at the head of the unread list and read
from its tail to preserve FIFO delivery. A read now removes only the
unread entry, so range wakeups can check a single queue and refile_seq
can go away.

Unlink the unread entry before publishing removal of the wait entry
with list_del_init_careful(). The faulting task can then use
list_empty_careful() to tell when it can release its stack waiter.

Signed-off-by: Lai Jiangshan <jiangshan.ljs@antgroup.com>
---
 Documentation/admin-guide/mm/userfaultfd.rst |   2 +-
 include/linux/userfaultfd_k.h                |  14 +-
 mm/userfaultfd.c                             | 243 ++++---------------
 3 files changed, 52 insertions(+), 207 deletions(-)

diff --git a/Documentation/admin-guide/mm/userfaultfd.rst b/Documentation/admin-guide/mm/userfaultfd.rst
index 783d969f0e28..a3bf14f1b2ec 100644
--- a/Documentation/admin-guide/mm/userfaultfd.rst
+++ b/Documentation/admin-guide/mm/userfaultfd.rst
@@ -532,7 +532,7 @@ never traps on its own ::
                       off, len);
             /*
              * Wake any vCPU blocked on the RWP fault for this range:
-             * fallocate() does not iterate ctx->fault_pending_wqh.
+             * fallocate() does not wake userfaultfd waiters.
              */
             ioctl(uffd, UFFDIO_WAKE, &(struct uffdio_range){
                 .start = (uintptr_t)guest_mem + off, .len = len });
diff --git a/include/linux/userfaultfd_k.h b/include/linux/userfaultfd_k.h
index 5768a3902c7c..5ecb3dc981d2 100644
--- a/include/linux/userfaultfd_k.h
+++ b/include/linux/userfaultfd_k.h
@@ -36,13 +36,9 @@
 #define UFFD_SHARED_FCNTL_FLAGS (O_CLOEXEC | O_NONBLOCK)
 
 /*
- * Start with fault_pending_wqh and fault_wqh so they're more likely
- * to be in the same cacheline.
- *
  * Locking order:
  *	fd_wqh.lock
- *		fault_pending_wqh.lock
- *			fault_wqh.lock
+ *		fault_wqh.lock
  *		event_wqh.lock
  *
  * To avoid deadlocks, IRQs must be disabled when taking any of the above locks,
@@ -50,16 +46,14 @@
  * also taken in IRQ context.
  */
 struct userfaultfd_ctx {
-	/* waitqueue head for the pending (i.e. not read) userfaults */
-	wait_queue_head_t fault_pending_wqh;
-	/* waitqueue head for the userfaults */
+	/* All waiting faults, including those already read by userspace. */
 	wait_queue_head_t fault_wqh;
+	/* Unread faults, newest first, protected by fault_wqh.lock. */
+	struct list_head pending;
 	/* waitqueue head for the pseudo fd to wakeup poll/read */
 	wait_queue_head_t fd_wqh;
 	/* waitqueue head for events */
 	wait_queue_head_t event_wqh;
-	/* a refile sequence protected by fault_pending_wqh lock */
-	seqcount_spinlock_t refile_seq;
 	/* pseudo fd refcounting */
 	refcount_t refcount;
 	/* userfaultfd syscall flags */
diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
index 086eb9f75481..e0466f94c1b7 100644
--- a/mm/userfaultfd.c
+++ b/mm/userfaultfd.c
@@ -2434,6 +2434,7 @@ struct userfaultfd_unmap_ctx {
 struct userfaultfd_wait_queue {
 	struct uffd_msg msg;
 	wait_queue_entry_t wq;
+	struct list_head pending;
 	struct userfaultfd_ctx *ctx;
 };
 
@@ -2485,6 +2486,15 @@ bool userfaultfd_wp_unpopulated(struct vm_area_struct *vma)
 	return userfaultfd_features(ctx) & UFFD_FEATURE_WP_UNPOPULATED;
 }
 
+static void userfaultfd_remove_fault(struct userfaultfd_wait_queue *uwq)
+{
+	lockdep_assert_held(&uwq->ctx->fault_wqh.lock);
+	/* read() may already have removed the pending entry. */
+	list_del_init(&uwq->pending);
+	/* Publish removal of both entries before the faulting task returns. */
+	list_del_init_careful(&uwq->wq.entry);
+}
+
 static int userfaultfd_wake_function(wait_queue_entry_t *wq, unsigned mode,
 				     int wake_flags, void *key)
 {
@@ -2502,20 +2512,8 @@ static int userfaultfd_wake_function(wait_queue_entry_t *wq, unsigned mode,
 		    start + len <= uwq->msg.arg.pagefault.address))
 		goto out;
 	ret = wake_up_state(wq->private, mode);
-	if (ret) {
-		/*
-		 * Wake only once, autoremove behavior.
-		 *
-		 * After the effect of list_del_init is visible to the other
-		 * CPUs, the waitqueue may disappear from under us, see the
-		 * !list_empty_careful() in handle_userfault().
-		 *
-		 * try_to_wake_up() has an implicit smp_mb(), and the
-		 * wq->private is read before calling the extern function
-		 * "wake_up_state" (which in turns calls try_to_wake_up).
-		 */
-		list_del_init(&wq->entry);
-	}
+	if (ret)
+		userfaultfd_remove_fault(uwq);
 out:
 	return ret;
 }
@@ -2541,10 +2539,9 @@ static void userfaultfd_ctx_get(struct userfaultfd_ctx *ctx)
 static void userfaultfd_ctx_put(struct userfaultfd_ctx *ctx)
 {
 	if (refcount_dec_and_test(&ctx->refcount)) {
-		VM_WARN_ON_ONCE(spin_is_locked(&ctx->fault_pending_wqh.lock));
-		VM_WARN_ON_ONCE(waitqueue_active(&ctx->fault_pending_wqh));
 		VM_WARN_ON_ONCE(spin_is_locked(&ctx->fault_wqh.lock));
 		VM_WARN_ON_ONCE(waitqueue_active(&ctx->fault_wqh));
+		VM_WARN_ON_ONCE(!list_empty(&ctx->pending));
 		VM_WARN_ON_ONCE(spin_is_locked(&ctx->event_wqh.lock));
 		VM_WARN_ON_ONCE(waitqueue_active(&ctx->event_wqh));
 		VM_WARN_ON_ONCE(spin_is_locked(&ctx->fd_wqh.lock));
@@ -2668,7 +2665,7 @@ static inline bool userfaultfd_huge_must_wait(struct userfaultfd_ctx *ctx,
 
 /*
  * Verify the pagetables are still not ok after having registered into
- * the fault_pending_wqh to avoid userland having to UFFDIO_WAKE any
+ * the fault_wqh to avoid userland having to UFFDIO_WAKE any
  * userfault that has already been resolved, if userfaultfd_read_iter and
  * UFFDIO_COPY|ZEROPAGE are being run simultaneously on two different
  * threads.
@@ -2910,19 +2907,16 @@ vm_fault_t handle_userfault(struct vm_fault *vmf, unsigned long reason)
 	if (vma_is_hugetlb(vma))
 		hugetlb_vma_lock_read(vma);
 
-	spin_lock_irq(&ctx->fault_pending_wqh.lock);
+	spin_lock_irq(&ctx->fault_wqh.lock);
+	__add_wait_queue(&ctx->fault_wqh, &uwq.wq);
+	list_add(&uwq.pending, &ctx->pending);
 	/*
-	 * After the __add_wait_queue the uwq is visible to userland
-	 * through poll/read().
-	 */
-	__add_wait_queue(&ctx->fault_pending_wqh, &uwq.wq);
-	/*
-	 * The smp_mb() after __set_current_state prevents the reads
-	 * following the spin_unlock to happen before the list_add in
-	 * __add_wait_queue.
+	 * Order queue insertion before rechecking the page tables.
+	 * In wake_userfault(), wq_has_sleeper() orders the page table update
+	 * before the queue check.
 	 */
 	set_current_state(blocking_state);
-	spin_unlock_irq(&ctx->fault_pending_wqh.lock);
+	spin_unlock_irq(&ctx->fault_wqh.lock);
 
 	if (vma_is_hugetlb(vma)) {
 		must_wait = userfaultfd_huge_must_wait(ctx, vmf, reason);
@@ -2941,26 +2935,13 @@ vm_fault_t handle_userfault(struct vm_fault *vmf, unsigned long reason)
 	__set_current_state(TASK_RUNNING);
 
 	/*
-	 * Here we race with the list_del; list_add in
-	 * userfaultfd_ctx_read(), however because we don't ever run
-	 * list_del_init() to refile across the two lists, the prev
-	 * and next pointers will never point to self. list_add also
-	 * would never let any of the two pointers to point to
-	 * self. So list_empty_careful won't risk to see both pointers
-	 * pointing to self at any time during the list refile. The
-	 * only case where list_del_init() is called is the full
-	 * removal in the wake function and there we don't re-list_add
-	 * and it's fine not to block on the spinlock. The uwq on this
-	 * kernel stack can be released after the list_del_init.
+	 * Pairs with list_del_init_careful() in userfaultfd_remove_fault().
+	 * An empty entry means the waker is done accessing our stack waiter.
 	 */
 	if (!list_empty_careful(&uwq.wq.entry)) {
-		spin_lock_irq(&ctx->fault_pending_wqh.lock);
-		/*
-		 * No need of list_del_init(), the uwq on the stack
-		 * will be freed shortly anyway.
-		 */
-		list_del(&uwq.wq.entry);
-		spin_unlock_irq(&ctx->fault_pending_wqh.lock);
+		spin_lock_irq(&ctx->fault_wqh.lock);
+		userfaultfd_remove_fault(&uwq);
+		spin_unlock_irq(&ctx->fault_wqh.lock);
 	}
 
 	/*
@@ -3323,15 +3304,8 @@ static int userfaultfd_release(struct inode *inode, struct file *file)
 
 	userfaultfd_release_all(mm, ctx);
 
-	/*
-	 * After no new page faults can wait on this fault_*wqh, flush
-	 * the last page faults that may have been already waiting on
-	 * the fault_*wqh.
-	 */
-	spin_lock_irq(&ctx->fault_pending_wqh.lock);
-	__wake_up_locked_key(&ctx->fault_pending_wqh, TASK_NORMAL, &range);
-	__wake_up(&ctx->fault_wqh, TASK_NORMAL, 1, &range);
-	spin_unlock_irq(&ctx->fault_pending_wqh.lock);
+	/* Wake any remaining faults after detaching the VMAs. */
+	__wake_up(&ctx->fault_wqh, TASK_NORMAL, 0, &range);
 
 	/* Flush pending events that may still wait on event_wqh */
 	wake_up_all(&ctx->event_wqh);
@@ -3341,37 +3315,6 @@ static int userfaultfd_release(struct inode *inode, struct file *file)
 	return 0;
 }
 
-/* fault_pending_wqh.lock must be hold by the caller */
-static inline struct userfaultfd_wait_queue *find_userfault_in(
-		wait_queue_head_t *wqh)
-{
-	wait_queue_entry_t *wq;
-	struct userfaultfd_wait_queue *uwq;
-
-	lockdep_assert_held(&wqh->lock);
-
-	uwq = NULL;
-	if (!waitqueue_active(wqh))
-		goto out;
-	/* walk in reverse to provide FIFO behavior to read userfaults */
-	wq = list_last_entry(&wqh->head, typeof(*wq), entry);
-	uwq = container_of(wq, struct userfaultfd_wait_queue, wq);
-out:
-	return uwq;
-}
-
-static inline struct userfaultfd_wait_queue *find_userfault(
-		struct userfaultfd_ctx *ctx)
-{
-	return find_userfault_in(&ctx->fault_pending_wqh);
-}
-
-static inline struct userfaultfd_wait_queue *find_userfault_evt(
-		struct userfaultfd_ctx *ctx)
-{
-	return find_userfault_in(&ctx->event_wqh);
-}
-
 static __poll_t userfaultfd_poll(struct file *file, poll_table *wait)
 {
 	struct userfaultfd_ctx *ctx = file->private_data;
@@ -3388,19 +3331,9 @@ static __poll_t userfaultfd_poll(struct file *file, poll_table *wait)
 	 */
 	if (unlikely(!(file->f_flags & O_NONBLOCK)))
 		return EPOLLERR;
-	/*
-	 * lockless access to see if there are pending faults
-	 * __pollwait last action is the add_wait_queue but
-	 * the spin_unlock would allow the waitqueue_active to
-	 * pass above the actual list_add inside
-	 * add_wait_queue critical section. So use a full
-	 * memory barrier to serialize the list_add write of
-	 * add_wait_queue() with the waitqueue_active read
-	 * below.
-	 */
 	ret = 0;
-	smp_mb();
-	if (waitqueue_active(&ctx->fault_pending_wqh))
+	/* poll_wait() orders registration before these lockless checks. */
+	if (!list_empty(&ctx->pending))
 		ret = EPOLLIN;
 	else if (waitqueue_active(&ctx->event_wqh))
 		ret = EPOLLIN;
@@ -3442,59 +3375,25 @@ static ssize_t userfaultfd_ctx_read(struct userfaultfd_ctx *ctx, int no_wait,
 	LIST_HEAD(fork_event);
 	struct userfaultfd_ctx *fork_nctx = NULL;
 
-	/* always take the fd_wqh lock before the fault_pending_wqh lock */
+	/* Always take the fd_wqh lock before the fault_wqh lock. */
 	spin_lock_irq(&ctx->fd_wqh.lock);
 	__add_wait_queue(&ctx->fd_wqh, &wait);
 	for (;;) {
 		set_current_state(TASK_INTERRUPTIBLE);
-		spin_lock(&ctx->fault_pending_wqh.lock);
-		uwq = find_userfault(ctx);
+		spin_lock(&ctx->fault_wqh.lock);
+		uwq = list_last_entry_or_null(&ctx->pending, typeof(*uwq), pending);
 		if (uwq) {
-			/*
-			 * Use a seqcount to repeat the lockless check
-			 * in wake_userfault() to avoid missing
-			 * wakeups because during the refile both
-			 * waitqueue could become empty if this is the
-			 * only userfault.
-			 */
-			write_seqcount_begin(&ctx->refile_seq);
-
-			/*
-			 * The fault_pending_wqh.lock prevents the uwq
-			 * to disappear from under us.
-			 *
-			 * Refile this userfault from
-			 * fault_pending_wqh to fault_wqh, it's not
-			 * pending anymore after we read it.
-			 *
-			 * Use list_del() by hand (as
-			 * userfaultfd_wake_function also uses
-			 * list_del_init() by hand) to be sure nobody
-			 * changes __remove_wait_queue() to use
-			 * list_del_init() in turn breaking the
-			 * !list_empty_careful() check in
-			 * handle_userfault(). The uwq->wq.head list
-			 * must never be empty at any time during the
-			 * refile, or the waitqueue could disappear
-			 * from under us. The "wait_queue_head_t"
-			 * parameter of __remove_wait_queue() is unused
-			 * anyway.
-			 */
-			list_del(&uwq->wq.entry);
-			add_wait_queue(&ctx->fault_wqh, &uwq->wq);
-
-			write_seqcount_end(&ctx->refile_seq);
-
-			/* careful to always initialize msg if ret == 0 */
+			list_del_init(&uwq->pending);
 			*msg = uwq->msg;
-			spin_unlock(&ctx->fault_pending_wqh.lock);
+			spin_unlock(&ctx->fault_wqh.lock);
 			ret = 0;
 			break;
 		}
-		spin_unlock(&ctx->fault_pending_wqh.lock);
+		spin_unlock(&ctx->fault_wqh.lock);
 
 		spin_lock(&ctx->event_wqh.lock);
-		uwq = find_userfault_evt(ctx);
+		uwq = list_last_entry_or_null(&ctx->event_wqh.head,
+					      typeof(*uwq), wq.entry);
 		if (uwq) {
 			*msg = uwq->msg;
 
@@ -3622,48 +3521,11 @@ static ssize_t userfaultfd_read_iter(struct kiocb *iocb, struct iov_iter *to)
 	}
 }
 
-static void __wake_userfault(struct userfaultfd_ctx *ctx,
-			     struct userfaultfd_wake_range *range)
-{
-	spin_lock_irq(&ctx->fault_pending_wqh.lock);
-	/* wake all in the range and autoremove */
-	if (waitqueue_active(&ctx->fault_pending_wqh))
-		__wake_up_locked_key(&ctx->fault_pending_wqh, TASK_NORMAL,
-				     range);
-	if (waitqueue_active(&ctx->fault_wqh))
-		__wake_up(&ctx->fault_wqh, TASK_NORMAL, 1, range);
-	spin_unlock_irq(&ctx->fault_pending_wqh.lock);
-}
-
 static __always_inline void wake_userfault(struct userfaultfd_ctx *ctx,
 					   struct userfaultfd_wake_range *range)
 {
-	unsigned seq;
-	bool need_wakeup;
-
-	/*
-	 * To be sure waitqueue_active() is not reordered by the CPU
-	 * before the pagetable update, use an explicit SMP memory
-	 * barrier here. PT lock release or mmap_read_unlock(mm) still
-	 * have release semantics that can allow the
-	 * waitqueue_active() to be reordered before the pte update.
-	 */
-	smp_mb();
-
-	/*
-	 * Use waitqueue_active because it's very frequent to
-	 * change the address space atomically even if there are no
-	 * userfaults yet. So we take the spinlock only when we're
-	 * sure we've userfaults to wake.
-	 */
-	do {
-		seq = read_seqcount_begin(&ctx->refile_seq);
-		need_wakeup = waitqueue_active(&ctx->fault_pending_wqh) ||
-			waitqueue_active(&ctx->fault_wqh);
-		cond_resched();
-	} while (read_seqcount_retry(&ctx->refile_seq, seq));
-	if (need_wakeup)
-		__wake_userfault(ctx, range);
+	if (wq_has_sleeper(&ctx->fault_wqh))
+		__wake_up(&ctx->fault_wqh, TASK_NORMAL, 0, range);
 }
 
 static void wake_userfault_range(struct userfaultfd_ctx *ctx,
@@ -4396,11 +4258,7 @@ static int userfaultfd_set_mode(struct userfaultfd_ctx *ctx,
 	if (mode.enable & UFFD_FEATURE_RWP_ASYNC) {
 		struct userfaultfd_wake_range range = { .len = 0 };
 
-		spin_lock_irq(&ctx->fault_pending_wqh.lock);
-		__wake_up_locked_key(&ctx->fault_pending_wqh, TASK_NORMAL,
-				     &range);
-		__wake_up(&ctx->fault_wqh, TASK_NORMAL, 1, &range);
-		spin_unlock_irq(&ctx->fault_pending_wqh.lock);
+		__wake_up(&ctx->fault_wqh, TASK_NORMAL, 0, &range);
 	}
 
 	mmput(mm);
@@ -4726,18 +4584,12 @@ static long userfaultfd_ioctl(struct file *file, unsigned cmd,
 static void userfaultfd_show_fdinfo(struct seq_file *m, struct file *f)
 {
 	struct userfaultfd_ctx *ctx = f->private_data;
-	wait_queue_entry_t *wq;
-	unsigned long pending = 0, total = 0;
+	unsigned long pending, total;
 
-	spin_lock_irq(&ctx->fault_pending_wqh.lock);
-	list_for_each_entry(wq, &ctx->fault_pending_wqh.head, entry) {
-		pending++;
-		total++;
-	}
-	list_for_each_entry(wq, &ctx->fault_wqh.head, entry) {
-		total++;
-	}
-	spin_unlock_irq(&ctx->fault_pending_wqh.lock);
+	spin_lock_irq(&ctx->fault_wqh.lock);
+	pending = list_count_nodes(&ctx->pending);
+	total = list_count_nodes(&ctx->fault_wqh.head);
+	spin_unlock_irq(&ctx->fault_wqh.lock);
 
 	/*
 	 * If more protocols will be added, there will be all shown
@@ -4766,11 +4618,10 @@ static void init_once_userfaultfd_ctx(void *mem)
 {
 	struct userfaultfd_ctx *ctx = (struct userfaultfd_ctx *) mem;
 
-	init_waitqueue_head(&ctx->fault_pending_wqh);
 	init_waitqueue_head(&ctx->fault_wqh);
+	INIT_LIST_HEAD(&ctx->pending);
 	init_waitqueue_head(&ctx->event_wqh);
 	init_waitqueue_head(&ctx->fd_wqh);
-	seqcount_spinlock_init(&ctx->refile_seq, &ctx->fault_pending_wqh.lock);
 }
 
 static int new_userfaultfd(int flags)
-- 
2.39.5 (Apple Git-154)

