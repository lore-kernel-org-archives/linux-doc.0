Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262673;
	b=cEJztWS+ENPbWDf0DSRi24jqrjyfhb/Eclb5ClI1F0B8jUtu+In7GpQsqRffxVwGpOKh
	 gf9vecdMKO/FdUI/RloMyTu/tpd/ETHZoh9swjBCpWYbm8KCdloZ0kyoxV5HZKq3pVi16
	 1/ptlp2QqENoNYVcoLKiGflta1BsjTe/QQytysT2Wq8UKMO9Nmk52tvUERO5y9ycvHx4c
	 T6Z1h8Lo15Uxdy12HKOG7P/hlFxtDqYnnM7dfA1zJlUL/0Ta60XDzulJ2vqibEMakTiiu
	 tcYbbBSlm7gw7txesEeiRbsmyo/7cfKxQKWr08r/Nxibzersw2ZRWHARwBRGfJVVvbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IzeCOhpB6VkkWja3AQF4eH5TTVAueL0syG51fe0WSuw=;
	b=Zdf3i/X+HlYng7QZTXVovRK5q01Sfb1cIHXmkErsO4PJ2ShgGWnTyULSnDfpES/nNZQa
	 6SaRtZ4Du+nm0KoRtLQfGspdT8SAAvHAvgFCbjGkAGs96MHdm3NOpjRNVuAGOqOKPkjqM
	 RZvwZ/6eckqkzntbHjPsFvZpVDuG2yJ1rCPSX9Ogsu7UXmHb4dQlWyt4tGuONtri6cSjt
	 6GX2wNtA9Ya4hLMbHp0roKv+NzyjRHs5bppbrIwx7PJ7GtktuF6LEfxmMRrMOEcb8RgtQ
	 XZbHBtEM080fI0x33xhdlyu00MeoprpcGCnY0aZpnquHWKULpvZFXTzhYRqI5eWzfKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qGzkTo+9;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72CA5606A339
	for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 05:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72CA5606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qGzkTo+9
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f77259413aso19985925ad.0
        for <linux-doc@vger.kernel.org>; Fri, 25 Dec 2026 21:24:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798262673; x=1798867473; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IzeCOhpB6VkkWja3AQF4eH5TTVAueL0syG51fe0WSuw=;
        b=qGzkTo+9I6+JH126kMMicXt2xll2u60Hn3E6wRHlzdERz47CHnF+UGluH+NXwnA2pt
         jkFRSJkEsKYPVLlPMk9nihHwytkkPiP5PUSdARouahqx1kaMFp2W7WF79p0yS0/lwULM
         x82Ir9UX1gaqGQ58RU4E382NdMQGAWiY1Dq8Ps9w5KVhYaSumRlmLzpIJOi+5J+fMQAx
         aVCuN3PWFHlq9L885a3jVNqg9OBRxUZHKW+nkrNh+MR77rZLcBwHByCKM/1p87tlMYa8
         nZa4MHCqa8vyysnc4WNO/wfqNJRRR1K5M7rrfQsQJrGl4Uu+vVHPMfEuvWiRb6MKrToT
         HsEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798262673; x=1798867473;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IzeCOhpB6VkkWja3AQF4eH5TTVAueL0syG51fe0WSuw=;
        b=CxG2bI+yIMBF6TalewVmGVqbPHjhQ06clS6QJppRvA7/cU98nLfgxO+/3EyBkxQY22
         4nzRjh4pBEYNhDwPXuK/Eg4Bs8dcy+QGgqfCsHrUWKsZy0TuefSy2zmnv6o6dYLcGicC
         L/aBh9kGnuQWHJCOkOstSYugDDjhkj2LgVzBVQll1MTNd4lyYG7ZMfLKLxbubDtBqweb
         D1AqO7VdyurcWi2jHAMaTdu9ZyoHyCAqqQsRB+2OGqdwv8erN1yTCtBW3m+BA8mfbVaW
         dgzYNSiLF/YdIyHe2NcqJ++XJ2d1yjbQbIvz1ylBeneKYFZGaxHIgYaHA/u6bpZX+Myu
         2O6Q==
X-Forwarded-Encrypted: i=1; AL+hErHVZ0x9MOi4ow3BpZtz5sdg5SoCLs5rp4uq/JWC5wxTPpkpUKcmcgKwMqF7NeTTjFxcPwvl3NFfFdc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGe9x1QJItJnDnd01f8QHp5sjrQzjjMwqdGEzgE9WB7UoDyFHe
	agO0WxpLRpHOjzohRM3ZgWcxXK45lEkkLhKjdzHFtTp68TxbGhD4bDKj
X-Gm-Gg: AZFdTZeWtb3sYEQaDaZsz10Vx6DMZPAROc1qDyL9EPnvl5ZYnISC7P1yCbfs+kciVFf
	zEV5OodNMAwLnYv0F/gp1qhpfjmwrLANKakDk//6oefQ1sk9c1FTL9/xiUvsQykgffAkTxDCxGE
	BBPhPexZTYWETP30Z0ULveMjVddJM+KGMShjTfMuNnlWuw1l9lTP/hOIy9hQOIDU062NfxYW8wZ
	URkA9rDLdWX04jOJVQo0OiWLfuYV/vuToyNEh9V/y/DnB36vX17N/WADXBm2d4KwJ4mUqR43tcd
	uMqmv24WZ5K3xt0C1cpTEf6x1TbuUpssGzwOFi3ZNjjLairLAhRD+8T3SmWdhPHCI6PBq4u+zYm
	eP/GAR5T1jizJP8wgF9+oWQkfE9aGpsX2sybIHhkoEnFWvhfbaMgcY7qAcv9KUqlyNBXBlu8b1Y
	h2b7dEIqwm1PxljzYWLnAQ2VaXqo27HKGASqdSer2d2K908mY01134cRaQzEpgdgGGKWKi3Pvc2
	O9z6UGxRuPNIXw3lSx8a8SrJce3RhJj3mI2bE+GpH/4XEmELa3yxo9eI3RgzW8n0z8S3XeBqy1E
	1YuEPw0PXNbafA5ZBw1BC3nGA7Jc9AV8330CYfrNeDBCK+gumxzxeMC4lfRIWM7mLCdNlZG4nj8
	eI+sysmRbb953IAmRC138GEzxnBq3ekwS5Q==
X-Received: by 2002:a17:90a:d88c:b0:3b9:5cd4:1ecd with SMTP id 98e67ed59e1d1-3bbbb456e37mr10641593a91.37.1798262672779;
        Fri, 25 Dec 2026 21:24:32 -0800 (PST)
Received: from localhost (144.34.225.111.16clouds.com. [144.34.225.111])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm30627990a91.1.2026.12.25.21.24.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:24:32 -0800 (PST)
From: Lai Jiangshan <jiangshanlai@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>
Cc: Waiman Long <longman@redhat.com>,
	Matthew Wilcox <willy@infradead.org>,
	David Gow <david@davidgow.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	Lai Jiangshan <jiangshan.ljs@antgroup.com>
Subject: [PATCH 4/6] locking/semaphore: Use a clist for the waiters
Date: Sat, 26 Dec 2026 13:24:14 +0800
Message-Id: <20261226052416.87131-5-jiangshanlai@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261226052416.87131-1-jiangshanlai@gmail.com>
References: <20261226052416.87131-1-jiangshanlai@gmail.com>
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

struct semaphore points to its first waiter, and the waiters are linked
into a circular list without a head. down() and up() open code the
handling of that list.

This is the layout of a compact list (clist). Replace the first_waiter
pointer with a struct clist_head and use the clist functions instead of
the open coded list handling. The list head gets back the name wait_list
which it had before commit b9bdd4b68404 ("locking/semaphore: Remove the
list_head from struct semaphore"). The size of struct semaphore does not
change.

clist_del() poisons the list pointers of every waiter it removes, while
the open coded version left the last waiter linked to itself. Nothing
uses the list pointers of a waiter after it has been removed.

No functional change intended.

Signed-off-by: Lai Jiangshan <jiangshan.ljs@antgroup.com>
---
 drivers/acpi/osl.c         |  2 +-
 include/linux/semaphore.h  |  6 +++---
 kernel/locking/semaphore.c | 39 ++++++++++----------------------------
 3 files changed, 14 insertions(+), 33 deletions(-)

diff --git a/drivers/acpi/osl.c b/drivers/acpi/osl.c
index 5b7aefb48eeb0..0ee5f222fe862 100644
--- a/drivers/acpi/osl.c
+++ b/drivers/acpi/osl.c
@@ -1263,7 +1263,7 @@ acpi_status acpi_os_delete_semaphore(acpi_handle handle)
 
 	ACPI_DEBUG_PRINT((ACPI_DB_MUTEX, "Deleting semaphore[%p].\n", handle));
 
-	BUG_ON(sem->first_waiter);
+	BUG_ON(!clist_empty(&sem->wait_list));
 	kfree(sem);
 	sem = NULL;
 
diff --git a/include/linux/semaphore.h b/include/linux/semaphore.h
index a4c8651ef0217..012b1839a7512 100644
--- a/include/linux/semaphore.h
+++ b/include/linux/semaphore.h
@@ -8,14 +8,14 @@
 #ifndef __LINUX_SEMAPHORE_H
 #define __LINUX_SEMAPHORE_H
 
-#include <linux/list.h>
+#include <linux/clist.h>
 #include <linux/spinlock.h>
 
 /* Please don't access any members of this structure directly */
 struct semaphore {
 	raw_spinlock_t		lock;
 	unsigned int		count;
-	struct semaphore_waiter *first_waiter;
+	struct clist_head	wait_list;
 
 #ifdef CONFIG_DETECT_HUNG_TASK_BLOCKER
 	unsigned long		last_holder;
@@ -33,7 +33,7 @@ struct semaphore {
 {									\
 	.lock		= __RAW_SPIN_LOCK_UNLOCKED((name).lock),	\
 	.count		= n,						\
-	.first_waiter	= NULL						\
+	.wait_list	= CLIST_HEAD_INIT				\
 	__LAST_HOLDER_SEMAPHORE_INITIALIZER				\
 }
 
diff --git a/kernel/locking/semaphore.c b/kernel/locking/semaphore.c
index 233730c259330..43bf319122f69 100644
--- a/kernel/locking/semaphore.c
+++ b/kernel/locking/semaphore.c
@@ -226,7 +226,7 @@ void __sched up(struct semaphore *sem)
 
 	hung_task_sem_clear_if_holder(sem);
 
-	if (likely(!sem->first_waiter))
+	if (likely(clist_empty(&sem->wait_list)))
 		sem->count++;
 	else
 		__up(sem, &wake_q);
@@ -248,21 +248,6 @@ struct semaphore_waiter {
 	bool up;
 };
 
-static inline
-void sem_del_waiter(struct semaphore *sem, struct semaphore_waiter *waiter)
-{
-	if (list_empty(&waiter->list)) {
-		sem->first_waiter = NULL;
-		return;
-	}
-
-	if (sem->first_waiter == waiter) {
-		sem->first_waiter = list_first_entry(&waiter->list,
-						     struct semaphore_waiter, list);
-	}
-	list_del(&waiter->list);
-}
-
 /*
  * Because this function is inlined, the 'state' parameter will be
  * constant, and thus optimised away by the compiler.  Likewise the
@@ -271,15 +256,9 @@ void sem_del_waiter(struct semaphore *sem, struct semaphore_waiter *waiter)
 static inline int __sched ___down_common(struct semaphore *sem, long state,
 								long timeout)
 {
-	struct semaphore_waiter waiter, *first;
-
-	first = sem->first_waiter;
-	if (first) {
-		list_add_tail(&waiter.list, &first->list);
-	} else {
-		INIT_LIST_HEAD(&waiter.list);
-		sem->first_waiter = &waiter;
-	}
+	struct semaphore_waiter waiter;
+
+	clist_add_tail(&waiter.list, &sem->wait_list);
 	waiter.task = current;
 	waiter.up = false;
 
@@ -299,11 +278,11 @@ static inline int __sched ___down_common(struct semaphore *sem, long state,
 	}
 
  timed_out:
-	sem_del_waiter(sem, &waiter);
+	clist_del(&waiter.list, &sem->wait_list);
 	return -ETIME;
 
  interrupted:
-	sem_del_waiter(sem, &waiter);
+	clist_del(&waiter.list, &sem->wait_list);
 	return -EINTR;
 }
 
@@ -346,9 +325,11 @@ static noinline int __sched __down_timeout(struct semaphore *sem, long timeout)
 static noinline void __sched __up(struct semaphore *sem,
 				  struct wake_q_head *wake_q)
 {
-	struct semaphore_waiter *waiter = sem->first_waiter;
+	struct semaphore_waiter *waiter;
 
-	sem_del_waiter(sem, waiter);
+	waiter = clist_first_entry(&sem->wait_list, struct semaphore_waiter,
+				   list);
+	clist_del(&waiter->list, &sem->wait_list);
 	waiter->up = true;
 	wake_q_add(wake_q, waiter->task);
 }
-- 
2.39.5 (Apple Git-154)

