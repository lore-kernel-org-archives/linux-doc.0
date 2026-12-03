Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335241;
	b=RbHDhNluGZonPi/McMBbbm+c5sYno/7uIVgQvkFt5yADHstJlRTHcXDBUlH108sQdRJP
	 ku57h5rjxeN4owFdT/P6Xu8U9wY3Z718UXx/hK3Em4/9xJ3ecXdAjKRQcXoj65iQetJSg
	 Hz8VuftJnJKB0KWP55BjgjFkgVnYshjxixFnGbgIgoYQAHrqLlFr382+WqTyndN574UzR
	 d0R3PUYyoh+Ng/qt5nRC7xL9WLdicn29JIVEkWZ5Bhv37A94N3Y0TDm4rC+8bWYt8WIc6
	 IDXQyQO/O+UVvTDJElXhyxSEPkDNIpE3Kaxe1f7ItUlZHCXOYKEwlXbcNO3CYOypQfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/BeyLdN/6gbc0IU4uyZ0pvRJ2wIxoL5vensV6B0VioQ=;
	b=Ft49/dkLAGJQKUQxZsjp5RWLA9rvT7k90UaSu0S6OoS/1CnECCn6cza81AAZufJZES/D
	 Tc5zIcKTEtK382mttEjG0pFgrcsuc+b4v5PLQy7lUooH/Ic8gZbKGK4gbJDi5njXssM8d
	 xl4I4Csj6yDKksMR1v+RSZ/BoKcjswyCjkkEyOtXz7w71FC1ts9M9QQvEzGiioDXA+fpX
	 WL3uRT+kmfE/K++hbEnB91Y2W6JRMOdySSuFzehjsFPJGdtKDd1VTYwdY2jWdpcdv+0Nm
	 69zn1BZezZGD52NnD6ubV1JK4lOcQup2XuhIYRAn1/72j+PUBUrJ3M0eMT8rgS3Lscg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWvtSQZG;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B738606A6AD
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 22:00:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B738606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWvtSQZG
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4c685c751so2497217b3.1
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 14:00:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796335239; x=1796940039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/BeyLdN/6gbc0IU4uyZ0pvRJ2wIxoL5vensV6B0VioQ=;
        b=NWvtSQZGhxX7Zja4QulfWQDBvpGTjUHhV9zP8T1QJSWdwprIzhZ0/dkqvcfkm4QTVZ
         uOkorrESftYO+CkNEmtRLbppS9PP6HqthwIXJLJwkIRCePpglw4EH4ZKHgtZZ16jTLTO
         E79RnED/jgqPW7fPk0PYhqZaopEvNtc0QmhGG7zp9uYWJIXqrfQveUEiOyMx0rg0AI8i
         6gAa6XoVzxd44pZc1qlUbL/zZEpLqcffxswC7AtY29qo6chfwB9XKbwM510T0IYiqr8B
         PFbJ/3fBj9plbKiwjuPjGy2oA/L7uAwV3zBqnLKP/vu69Ha8kS8sVIa2p1SwpmGcSsdv
         n2oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335239; x=1796940039;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/BeyLdN/6gbc0IU4uyZ0pvRJ2wIxoL5vensV6B0VioQ=;
        b=EnxhIjatUt3Age9KnYU4mQbeqQi1t/Pj1lVBh1yv6KZWfJtAueSkraPOqhslkqpZSC
         9EqfQEOprFPKp+41O1gQbc7w/EbDVVRp+DCx3fwYWG8A3bPraabG7YOwyOcS6DCxjDBT
         dV4vueA3ybIaFycw3kxP1uO9wipIZ9pmcifGELDQiDW9ig0QA05VbzmRZxFRYwu1JLKD
         nkCFXACao9DgC9X/2xz4UTewI0fz/KsnEHY8QcEnnR9L1BmBfV7YJ2Lb5ZNpcQVfEmij
         8ZjUwTXG+9TkU2fzcvBXgwCFUW8Z9NA4i3Dw3TOZwoovrSPXmuN64GBXOmfqFjNtnD6d
         L2iA==
X-Forwarded-Encrypted: i=1; AL+hErGQSJ4Na7YKtnyYv+UAw0iM8vqJPTSo37cPH3WIZQ9T7NI6T2OFoRI+YYke5oxnZU1mO4NgeolfrfA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ndckgHUn8QZVt1Rp2A41RyPXuE7Lu27hu973HUXS4jbtFq/KY
	6CjbM7bk+izlwTfmotjupnfN07HeLiS5EFWIol3Y9hUDI8uJay3UF+Lv
X-Gm-Gg: AZFdTZeYPGr+oCyWQT9Kss8+HDQDfYLUVHaP4p4Q85waCRr7p33CjDBSWQSTNVl2O+C
	OT+Cp/DbkM1//71u1lKBD5iigp7+UMu//Ycl+OHnktifR76fDVHpK31eU+tC4F4qQlWwOjkffzi
	ItTXpJMj1w4w+OXcR2na4uIUKknKbjraXeXksdHSkkZI+4BT78kAsgiivZdzX4W0BLKSdiVyooz
	YaCL2Nk132JUhZ9mYRh/aMqUs0rAil5JEqLFctiXi95pHuBQwJUOE0JvOdje68j+QyRBcR7elhf
	iK46vgXxQc+D2q7E/18ibs9nnKjU2FYaKsyT9f4UeetAyFRMntKhnu/qcIW6oo2f3xDYzt9SSAJ
	jRt7tvEKseoU49iAogygDG4eZYJfYN/6XKuAHOx+vYwgVuPOXowMlcPZQlvkuFSFMgK87rSz21R
	4Vo5U2haAMZAHSBpED9m6IjnpWlbLxshRO1bERJNLUWtcZ2g0s2Q5OtjSZPili/mM5Iuz1rr58M
	ysssUKSf8Ce0OkWG1TwkJTWFykid4305flMgq7/ocouK2hg/tuKOw823lhc+H5V1U1oaupBpTIt
	3KDUv+YX5Aqcg5km9dlpSwy3lJQzb097jNT6CDusuAWZudLlMicSiRmr+nCeqHQooNDKcIfSE9W
	wlIIR0rvvkU44V6XoTyfbYEnK84ulBGYwIk2vtw==
X-Received: by 2002:a05:690c:287:b0:8b5:d802:58e4 with SMTP id 00721157ae682-8b660626d22mr1249377b3.24.1796335238685;
        Thu, 03 Dec 2026 14:00:38 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:73::])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660df4977sm987747b3.37.2026.12.03.14.00.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:00:38 -0800 (PST)
From: Nhat Pham <nphamcs@gmail.com>
To: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Michal Hocko <mhocko@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Hugh Dickins <hughd@google.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Arnd Bergmann <arnd@arndb.de>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	Marco Elver <elver@google.com>,
	Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Jeff Layton <jlayton@kernel.org>,
	linux-doc@vger.kernel.org,
	cgroups@vger.kernel.org,
	Tejun Heo <tj@kernel.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Subject: [PATCH v7 14/20] mm, swap: defer memcg_table allocation for physical swap clusters
Date: Thu,  3 Dec 2026 14:00:04 -0800
Message-ID: <20261203220010.1302207-15-nphamcs@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261203220010.1302207-1-nphamcs@gmail.com>
References: <20261203220010.1302207-1-nphamcs@gmail.com>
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

Stop allocating a memcg table for every physical swap cluster that only
ever holds vswap backings. The table costs SWAPFILE_CLUSTER *
sizeof(unsigned short) per cluster, 1 KB per 2 MB of swap on a 64-bit
kernel with 4 KB pages.

Such clusters never have their memcg_table read or written: vswap-layer
charging records on the vswap cluster's table, not the physical one.

Allocate eagerly for each vswap cluster and each new direct-use physical
cluster. A physical cluster otherwise allocates its owner table on the
first direct-use slot and skips it if all slots hold vswap backings.

If the existing cluster has no owner table, its locked swapcache folio
pins the new slots while allocation sleeps. Free the reservation if
allocation fails. Hibernation prepares the table before publishing a
raw slot.

Link: https://lore.kernel.org/all/sashiko-outbox-181084@kernel.org/
Signed-off-by: Nhat Pham <nphamcs@gmail.com>
---
 mm/swapfile.c | 127 +++++++++++++++++++++++++++++++++++++++++---------
 1 file changed, 104 insertions(+), 23 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index a1eef85b9eb6..30c1eed8adfe 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -7,6 +7,7 @@
  */
 
 #include <linux/blkdev.h>
+#include <linux/cleanup.h>
 #include <linux/debugfs.h>
 #include <linux/mm.h>
 #include <linux/sched/mm.h>
@@ -481,12 +482,13 @@ static void swap_cluster_free_table(struct swap_cluster_info *ci)
  * physical bad-slot setup passes NULL because the device is not published.
  */
 static int swap_cluster_alloc_table(struct swap_info_struct *si,
-				    struct swap_cluster_info *ci,
+				    struct swap_cluster_info *ci, bool direct,
 				    gfp_t gfp, bool locked)
 {
 	struct swap_table *table = NULL;
 #ifdef CONFIG_MEMCG
 	struct swap_memcg_table *memcg_table = NULL;
+	bool vswap = si && swap_is_vswap(si);
 #endif
 #if !SWAP_TABLE_HAS_ZEROFLAG
 	unsigned long *zero_bitmap = NULL;
@@ -505,8 +507,19 @@ static int swap_cluster_alloc_table(struct swap_info_struct *si,
 		goto lock;
 
 #ifdef CONFIG_MEMCG
-	if (!mem_cgroup_disabled()) {
-		memcg_table = kzalloc_obj(*ci->memcg_table, gfp);
+	/*
+	 * Backing-only clusters keep quota owners on the virtual cluster.
+	 * Physical owner metadata is prepared on demand for direct use
+	 * and physical-slot statistics.
+	 */
+	if ((!vswap_is_enabled() || vswap || direct) &&
+	    !mem_cgroup_disabled()) {
+		gfp_t memcg_gfp = gfp;
+
+		if (direct && !vswap)
+			memcg_gfp &= ~__GFP_NOMEMALLOC;
+
+		memcg_table = kzalloc_obj(*ci->memcg_table, memcg_gfp);
 		if (!memcg_table)
 			goto lock;
 	}
@@ -601,7 +614,7 @@ static void swap_cluster_assert_empty(struct swap_cluster_info *ci,
  */
 static struct swap_cluster_info *
 swap_cluster_populate(struct swap_info_struct *si,
-			 struct swap_cluster_info *ci)
+			 struct swap_cluster_info *ci, bool direct)
 {
 	int ret;
 
@@ -616,7 +629,7 @@ swap_cluster_populate(struct swap_info_struct *si,
 		lockdep_assert_held(&si->global_cluster_lock);
 	lockdep_assert_held(&ci->lock);
 
-	if (!swap_cluster_alloc_table(si, ci, __GFP_HIGH | __GFP_NOMEMALLOC |
+	if (!swap_cluster_alloc_table(si, ci, direct, __GFP_HIGH | __GFP_NOMEMALLOC |
 					      __GFP_NOWARN, true))
 		return ci;
 
@@ -630,7 +643,7 @@ swap_cluster_populate(struct swap_info_struct *si,
 		spin_unlock(&si->global_cluster_lock);
 	local_unlock(&percpu_swap_cluster.lock);
 
-	ret = swap_cluster_alloc_table(si, ci, __GFP_HIGH | __GFP_NOMEMALLOC |
+	ret = swap_cluster_alloc_table(si, ci, direct, __GFP_HIGH | __GFP_NOMEMALLOC |
 					     GFP_KERNEL, false);
 
 	/*
@@ -713,7 +726,7 @@ static void __free_cluster(struct swap_info_struct *si, struct swap_cluster_info
  * this returns NULL for an non-empty list.
  */
 static struct swap_cluster_info *isolate_lock_cluster(
-		struct swap_info_struct *si, struct list_head *list)
+		struct swap_info_struct *si, struct list_head *list, bool direct)
 {
 	struct swap_cluster_info *ci, *found = NULL;
 	u8 flags = CLUSTER_FLAG_NONE;
@@ -745,7 +758,7 @@ static struct swap_cluster_info *isolate_lock_cluster(
 	if (found && flags == CLUSTER_FLAG_FREE) {
 		VM_WARN_ON_ONCE(list != &si->free_clusters);
 		VM_WARN_ON_ONCE(cluster_table_is_alloced(found));
-		return swap_cluster_populate(si, found);
+		return swap_cluster_populate(si, found, direct);
 	}
 
 	return found;
@@ -920,7 +933,7 @@ static int swap_cluster_setup_bad_slot(struct swap_info_struct *si,
 	need_table = !ci->count;
 	/* Need to allocate swap table first for initial bad slot marking. */
 	if (need_table) {
-		ret = swap_cluster_alloc_table(alloc_si, ci, GFP_KERNEL, false);
+		ret = swap_cluster_alloc_table(alloc_si, ci, false, GFP_KERNEL, false);
 		if (ret)
 			goto out;
 	} else {
@@ -1173,7 +1186,9 @@ static bool swap_prefer_free_cluster(struct swap_info_struct *si)
 /* Try use a new cluster for current CPU and allocate from it. */
 static unsigned int alloc_swap_scan_cluster(struct swap_info_struct *si,
 					    struct swap_cluster_info *ci,
-					    struct folio *folio, unsigned long offset)
+					    struct folio *folio,
+					    unsigned long offset,
+					    bool *nomem)
 {
 	unsigned int next = SWAP_ENTRY_INVALID, found = SWAP_ENTRY_INVALID;
 	unsigned long start = ALIGN_DOWN(offset, SWAPFILE_CLUSTER);
@@ -1202,6 +1217,19 @@ static unsigned int alloc_swap_scan_cluster(struct swap_info_struct *si,
 			if (!ret)
 				continue;
 		}
+#ifdef CONFIG_MEMCG
+		/* Hibernation needs owner metadata before publishing a raw slot. */
+		if (vswap_is_enabled() && !folio &&
+		    !mem_cgroup_disabled() && !ci->memcg_table) {
+			ci->memcg_table = kzalloc_obj(*ci->memcg_table,
+						      GFP_ATOMIC | __GFP_NOWARN);
+			if (!ci->memcg_table) {
+				if (nomem)
+					*nomem = true;
+				goto out;
+			}
+		}
+#endif
 		if (!__swap_cluster_alloc_entries(si, ci, folio, offset % SWAPFILE_CLUSTER))
 			break;
 		found = offset;
@@ -1211,7 +1239,15 @@ static unsigned int alloc_swap_scan_cluster(struct swap_info_struct *si,
 		break;
 	}
 out:
-	relocate_cluster(si, ci);
+	/*
+	 * On a discard-capable device, relocating a cluster whose memcg_table
+	 * allocation failed queues a discard for slots that were never used,
+	 * which folio_alloc_phys_swap() reads as progress and retries on.
+	 */
+	if (nomem && *nomem && !ci->count)
+		__free_cluster(si, ci);
+	else
+		relocate_cluster(si, ci);
 	swap_cluster_unlock(ci);
 	if (swap_is_vswap(si)) {
 		this_cpu_write(percpu_vswap_cluster.offset[order], next);
@@ -1232,18 +1268,25 @@ static unsigned int alloc_swap_scan_list(struct swap_info_struct *si,
 					 bool scan_all)
 {
 	unsigned int found = SWAP_ENTRY_INVALID;
+	bool nomem = false;
+	bool direct = !folio || !folio_test_swapcache(folio);
 
+	/*
+	 * In rare cases alloc_swap_scan_cluster() can fail due to
+	 * memcg_table allocation failure. Short-circuit to avoid looping
+	 * over the list indefinitely.
+	 */
 	do {
-		struct swap_cluster_info *ci = isolate_lock_cluster(si, list);
+		struct swap_cluster_info *ci = isolate_lock_cluster(si, list, direct);
 		unsigned long offset;
 
 		if (!ci)
 			break;
 		offset = cluster_offset(si, ci);
-		found = alloc_swap_scan_cluster(si, ci, folio, offset);
+		found = alloc_swap_scan_cluster(si, ci, folio, offset, &nomem);
 		if (found)
 			break;
-	} while (scan_all);
+	} while (scan_all && !nomem);
 
 	return found;
 }
@@ -1268,7 +1311,7 @@ static unsigned int vswap_alloc_cluster(struct swap_info_struct *si,
 	ci = &ci_dyn->ci;
 	spin_lock(&ci->lock);
 
-	if (swap_cluster_alloc_table(si, ci, GFP_ATOMIC | __GFP_NOWARN, true)) {
+	if (swap_cluster_alloc_table(si, ci, false, GFP_ATOMIC | __GFP_NOWARN, true)) {
 		spin_unlock(&ci->lock);
 		kfree(ci_dyn);
 		return SWAP_ENTRY_INVALID;
@@ -1292,7 +1335,7 @@ static unsigned int vswap_alloc_cluster(struct swap_info_struct *si,
 	}
 
 	offset = cluster_offset(si, ci);
-	return alloc_swap_scan_cluster(si, ci, folio, offset);
+	return alloc_swap_scan_cluster(si, ci, folio, offset, NULL);
 }
 
 static void swap_reclaim_full_clusters(struct swap_info_struct *si, bool force)
@@ -1307,7 +1350,7 @@ static void swap_reclaim_full_clusters(struct swap_info_struct *si, bool force)
 	if (force)
 		to_scan = swap_usage_in_pages(si) / SWAPFILE_CLUSTER;
 
-	while ((ci = isolate_lock_cluster(si, &si->full_clusters))) {
+	while ((ci = isolate_lock_cluster(si, &si->full_clusters, false))) {
 		offset = cluster_offset(si, ci);
 		end = min(si->max, offset + SWAPFILE_CLUSTER);
 		to_scan--;
@@ -1394,7 +1437,8 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 		if (cluster_is_usable(ci, order)) {
 			if (cluster_is_empty(ci))
 				offset = cluster_offset(si, ci);
-			found = alloc_swap_scan_cluster(si, ci, folio, offset);
+			found = alloc_swap_scan_cluster(si, ci, folio, offset,
+							NULL);
 		} else {
 			swap_cluster_unlock(ci);
 		}
@@ -1434,7 +1478,7 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 	if (order < PMD_ORDER) {
 		/*
 		 * Scan only one fragment cluster is good enough. Order 0
-		 * allocation will surely success, and large allocation
+		 * allocation rarely fails, and large allocation
 		 * failure is not critical. Scanning one cluster still
 		 * keeps the list rotated and reclaimed (for clean swap cache).
 		 */
@@ -1449,7 +1493,7 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 	/* Order 0 stealing from higher order */
 	for (int o = 1; o < SWAP_NR_ORDERS; o++) {
 		/*
-		 * Clusters here have at least one usable slots and can't fail order 0
+		 * Clusters here have at least one usable slots and rarely fail order 0
 		 * allocation, but reclaim may drop si->lock and race with another user.
 		 */
 		found = alloc_swap_scan_list(si, &si->frag_clusters[o], folio, true);
@@ -1670,7 +1714,7 @@ static swp_entry_t swap_alloc_fast(struct folio *folio)
 	if (ci && cluster_is_usable(ci, order)) {
 		if (cluster_is_empty(ci))
 			offset = cluster_offset(si, ci);
-		found = alloc_swap_scan_cluster(si, ci, folio, offset);
+		found = alloc_swap_scan_cluster(si, ci, folio, offset, NULL);
 	} else if (ci) {
 		swap_cluster_unlock(ci);
 	}
@@ -2058,7 +2102,8 @@ static bool vswap_alloc(struct folio *folio)
 		if (ci && cluster_is_usable(ci, order)) {
 			if (cluster_is_empty(ci))
 				offset = cluster_offset(vswap_si, ci);
-			alloc_swap_scan_cluster(vswap_si, ci, folio, offset);
+			alloc_swap_scan_cluster(vswap_si, ci, folio, offset,
+						NULL);
 		} else if (ci) {
 			swap_cluster_unlock(ci);
 		}
@@ -2079,8 +2124,37 @@ static bool vswap_alloc(struct folio *folio)
 	return false;
 }
 
+#ifdef CONFIG_MEMCG
+static int swap_cluster_alloc_memcg_table(swp_entry_t entry)
+{
+	struct swap_cluster_info *ci = __swap_entry_to_cluster(entry);
+	struct swap_memcg_table *table __free(kfree) = NULL;
+
+	if (mem_cgroup_disabled() || READ_ONCE(ci->memcg_table))
+		return 0;
+
+	/* The caller's locked folio pins the slots while allocation sleeps. */
+	table = kzalloc_obj(*table, GFP_ATOMIC | __GFP_NOWARN);
+	if (!table)
+		table = kzalloc_obj(*table, __GFP_HIGH | GFP_KERNEL);
+	guard(spinlock)(&ci->lock);
+	if (ci->memcg_table)
+		return 0;
+	if (!table)
+		return -ENOMEM;
+	WRITE_ONCE(ci->memcg_table, no_free_ptr(table));
+	return 0;
+}
+#else
+static int swap_cluster_alloc_memcg_table(swp_entry_t entry)
+{
+	return 0;
+}
+#endif
+
 static swp_entry_t folio_alloc_phys_swap(struct folio *folio)
 {
+	bool direct = !folio_test_swapcache(folio);
 	swp_entry_t entry;
 
 again:
@@ -2092,7 +2166,13 @@ static swp_entry_t folio_alloc_phys_swap(struct folio *folio)
 
 	if (!entry.val && !folio_order(folio) && swap_sync_discard())
 		goto again;
+	if (!entry.val)
+		return entry;
 
+	if (direct && swap_cluster_alloc_memcg_table(entry)) {
+		swap_cache_del_folio(folio);
+		return (swp_entry_t){};
+	}
 	return entry;
 }
 
@@ -2895,7 +2975,8 @@ swp_entry_t swap_alloc_hibernation_slot(int type)
 	if (pcp_si == si && pcp_offset) {
 		ci = swap_cluster_lock(si, pcp_offset);
 		if (cluster_is_usable(ci, 0))
-			offset = alloc_swap_scan_cluster(si, ci, NULL, pcp_offset);
+			offset = alloc_swap_scan_cluster(si, ci, NULL,
+							 pcp_offset, NULL);
 		else
 			swap_cluster_unlock(ci);
 	}
-- 
2.53.1-Meta

