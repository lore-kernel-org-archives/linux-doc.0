Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335232;
	b=sWxezHwy8637ziqA89gP0pIZmGomhdI63XhtzIqBpPLBBldgR20ctu3fCFaWuzB27XMO
	 MM5TC5L9X/kemxWSurH9anxyEWimey7RmnL1msSYjTcOhK6dX/FG8BobdVtzE1k8I31kM
	 5l12IfVWQDyiLlVX1wa+fZUGWdc9tqEzNTp8vpnIRpLWBDdJ7hvPYDAkaQh+N8pNjgYyR
	 BHWMlqIzpj/YUAxViJjxth4TWmgoiPqL4+DpoO4Wkk/nO2nvIVN9G7BFZHeqMpftTdNfy
	 DRcoKNTPkFdfReW34MG0rlRHqAJCXPXW4l0v3ve+5Ugu3sbgH8CeWL5LnUPgk4O4y9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9QziVl0DHREswV71XXjMx+nXZdHtqEnzs1vJvu2U7Tw=;
	b=GEfECz8GxLw9zGd02y562/+p7+O2fgf0JJxHQazrXpgKn55JqaJtb4bCrLBOpqSuMfQt
	 fq1X+RkOHU00yVsTJcrfTHD92227SlPvusYcyhUCMTQS2wvLIo9VZOd9L82nPUFBZnIqg
	 gSS9pWkMS9S1LUHPh1otx1pQ9Hi4J5zdQkYRoJyz9V14iprtbuLLRo0gK/3OnOlaxgmqW
	 3HtwdFL9GJLqVI6s91dADCOct2Ad0CrFJRG8Rt84zcZtjK1UNBgWpaiPU8gaU/gZIFiMp
	 /B2+MUfy7jOtG9Z4yngdwZJOvtiqChcc41g5prai7DFM8tS1rvalEDX7uZf/fYXWM0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M2pDoMu6;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B51606A6A3
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 22:00:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53B51606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M2pDoMu6
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4ea3c5afaso2209547b3.1
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 14:00:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796335231; x=1796940031; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9QziVl0DHREswV71XXjMx+nXZdHtqEnzs1vJvu2U7Tw=;
        b=M2pDoMu6yF97LUb4w+hr2B+u5//S8lJ3LfDDTtIi1ycx7aXvsEmRt7nxJyMxXOa7CD
         dpcbbLBRX89JISR85JwQ4YTOKpDs/KBa9QdmwuYw+Og5oY3DfKuCMTEa5cOidlpymlG7
         US5oQnEHScv8I0717YYfTVvtQ7az800vULuw3mp0CG/2GB/rCHg2evKj6/rPqPalvbF5
         N4OAg7z/WFB1nfJK+Dy/jw1cCKw/XYA0Fn87uAQLtXZFq1aqBGAkaIuOmSaiT2N0ka6I
         yuLLOjyUmgSAazDm80wNvcTcWjA5ejkzQjt3kRDOxQKVycwFBPDGOrJ8EJN1xs4LOumn
         2CSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335231; x=1796940031;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9QziVl0DHREswV71XXjMx+nXZdHtqEnzs1vJvu2U7Tw=;
        b=WP+Qrnd8lULmGK9gL65zlr3i4FNiKrW1FjWGI3Pgl7KlseOnyNgk7RcdRl/COQhVLP
         Guuu3YcQgLPQ9mdYOHCnlkiHG4heDkIoKjxc77CUrukKSUNzzFSVygt7e5XsWgjlMu3Z
         dUaAvXzWoqkxaZ+LcgoDVqWtLIDF0oTGRAji0wVK1os5lTUs+vR1fSx+LoN/I4FFsgEB
         HeKdkGsQQlsOD13e6ZSn+v10vyWjkHOlM9gXBwuoFWxGgglPSrtN1wpQrsoaL5lfgZUs
         JGXdgLGiQ12brYq6zUMT87sCtngLTGMA9q5EvO8n5i5H4cc3TaLrbyS6Xolal9kVurlJ
         mTgw==
X-Forwarded-Encrypted: i=1; AL+hErHHM8PX6/ro9U5UjWMOGhe5DU4j5eUwtJLNaIgtVcj8crp1IT1tD2giNwZMj9bCRNvqelWon/X93N8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8qdDRPfz6GKY+1k6Zew1ev94gRzGOMKT+ek0P5U9c3+VN01trO
	mldCt3iZfCdyF5EFKUcgtuLfmwNmI/Felb/GgiJMeUf+46Io9indg1Fx
X-Gm-Gg: AZFdTZfX/8p1FDN2qySJZGpt5z6N0QtnxzoRjV53PuJiv89oZy+x+evjusbUT5ssqOb
	udQ+VwsSyo4WlX59LdvsxdQM1MGUwEwZCZWUPFhRab20y7NCyDll6pxFv0JiqUlmwSotU6h+gtm
	kwmrKUtuN+Wb58jPoUC7WugfWTJVSzVJdNin+HxYSdoD+7dqiltY+z2nvYgtH7pR4FEhyXNfbMP
	HspB3TwHDN8/8B6jAwtFiBi6ag2mYl3KQqTbMblyylkNpUtnq8B7LtEygtFg4n88o0X1L6FOIAb
	n3kdzUDsrebwc4SnP0DqgFrMsjtWeMIvD+zAvd4jfx/Gh9Mko2NZLKk8tFqhnxm5UAyphb9RFe8
	ATNaaMNKejwmfkDh3fawlLnCBiIQJzCLr1QfiF6egsDj1xPK2HvFWZrU7HzIVToIQu0EJ0+VvJ7
	YE9Qvi9v7+nvpNtVwidnq8UcEOKthO6FbG5w/tisPxZ6zPL8d1JfZg7lE1FBU8MLNXGq1kzJY9G
	989aLYQhu9PE5IQcaA/n1ofB/+JZqxWzcMGb6fGzWKMXJ9jARxwtgt4a8HknVNUckYu5FAR0f26
	E9oAQaxkaOi6J3pdYOHyz/yjJxQOD2ElYalg1XiaX49n8Xy4kGy07cVWugo4OBPnuRx9QVaRksP
	7Kw+7Xqs4EZDPQ0EUacurzExLczUktRwL3yJvrw==
X-Received: by 2002:a05:690c:c90:b0:8b4:ddd4:d554 with SMTP id 00721157ae682-8b660d7fd8bmr1035067b3.65.1796335231354;
        Thu, 03 Dec 2026 14:00:31 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:42::])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d846besm1018007b3.25.2026.12.03.14.00.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:00:30 -0800 (PST)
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
Subject: [PATCH v7 10/20] mm, swap: write back vswap zswap entries to physical swap
Date: Thu,  3 Dec 2026 14:00:00 -0800
Message-ID: <20261203220010.1302207-11-nphamcs@gmail.com>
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

Add support for writing back zswap-backed vswap entries to physical
swap. The mechanism mirrors the existing zswap writeback path, except
the backing physical slot is allocated on demand at writeback time
rather than already being pinned by the PTE.

Zswap shrinker only skips vswap entries when we're out of physical swap
space.

A temporary swapcache folio takes the slot's v1 memsw charge. If
writeback fails, restore the charge and owner of referenced slots under
the cluster lock before removing the folio from swapcache. Keep its
resident charge until the final put.

Link: https://lore.kernel.org/all/sashiko-outbox-181080@kernel.org/
Signed-off-by: Nhat Pham <nphamcs@gmail.com>
---
 include/linux/memcontrol.h |  6 ++++
 mm/memcontrol.c            | 44 +++++++++++++++++++++++
 mm/swap.h                  |  5 +++
 mm/swap_state.c            | 26 ++++++++++----
 mm/zswap.c                 | 71 ++++++++++++++++++++++++++------------
 5 files changed, 123 insertions(+), 29 deletions(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index e20183a9c834..338406969510 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -1999,6 +1999,7 @@ static inline void mem_cgroup_exit_user_fault(void)
 
 void __memcg1_swapout(struct folio *folio, struct swap_cluster_info *ci);
 void memcg1_swapin(struct folio *folio);
+void memcg1_swapin_abort(struct folio *folio, struct swap_cluster_info *ci);
 
 #else
 
@@ -2010,6 +2011,11 @@ static inline void __memcg1_swapout(struct folio *folio,
 static inline void memcg1_swapin(struct folio *folio)
 {
 }
+
+static inline void memcg1_swapin_abort(struct folio *folio,
+		struct swap_cluster_info *ci)
+{
+}
 #endif
 
 #endif /* _LINUX_MEMCONTROL_H */
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index a3d065c594bc..978c47ad4b93 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -6040,6 +6040,50 @@ int __init mem_cgroup_init(void)
 }
 
 #ifdef CONFIG_SWAP
+#ifdef CONFIG_MEMCG_V1
+/*
+ * memcg1_swapin() moved the slot charge to this temporary folio. Restore
+ * referenced slots before an aborted read drops the folio. The caller must
+ * remove it from swapcache before releasing the cluster lock.
+ */
+void memcg1_swapin_abort(struct folio *folio, struct swap_cluster_info *ci)
+{
+	unsigned int start = swp_cluster_offset(folio->swap);
+	unsigned int end = start + folio_nr_pages(folio);
+	unsigned int i, nr = 0;
+	struct mem_cgroup *memcg;
+	struct obj_cgroup *objcg;
+	unsigned short id;
+
+	if (mem_cgroup_disabled() || !do_memsw_account())
+		return;
+
+	lockdep_assert_held(&ci->lock);
+	for (i = start; i < end; i++)
+		if (__swp_tb_get_count(__swap_table_get(ci, i)))
+			nr++;
+	if (!nr)
+		return;
+
+	objcg = folio_objcg(folio);
+	VM_WARN_ON_ONCE_FOLIO(!objcg, folio);
+	if (!objcg)
+		return;
+
+	guard(rcu)();
+	memcg = obj_cgroup_memcg(objcg);
+	id = mem_cgroup_private_id_get(memcg, nr);
+	memcg = obj_cgroup_memcg(obj_cgroup_from_private_id(id));
+	if (!mem_cgroup_private_id_is_root(id))
+		page_counter_charge(&memcg->memsw, nr);
+	mod_memcg_state(memcg, MEMCG_SWAP, nr);
+
+	for (i = start; i < end; i++)
+		if (__swp_tb_get_count(__swap_table_get(ci, i)))
+			__swap_cgroup_set(ci, i, 1, id);
+}
+#endif
+
 /**
  * __mem_cgroup_try_charge_swap - try charging swap space for a folio
  * @folio: folio being added to swap
diff --git a/mm/swap.h b/mm/swap.h
index 018250b814bb..0d87de6eaddf 100644
--- a/mm/swap.h
+++ b/mm/swap.h
@@ -377,6 +377,7 @@ bool swap_cache_has_folio(swp_entry_t entry);
 struct folio *swap_cache_get_folio(swp_entry_t entry);
 void *swap_cache_get_shadow(swp_entry_t entry);
 void swap_cache_del_folio(struct folio *folio);
+void swap_cache_del_folio_rollback(struct folio *folio);
 struct folio *__swap_cache_alloc_folio(swp_entry_t target_entry, gfp_t gfp_mask,
 				       unsigned long orders, struct vm_fault *vmf,
 				       struct mempolicy *mpol, pgoff_t ilx);
@@ -556,6 +557,10 @@ static inline void swap_cache_del_folio(struct folio *folio)
 {
 }
 
+static inline void swap_cache_del_folio_rollback(struct folio *folio)
+{
+}
+
 static inline void __swap_cache_del_folio(struct swap_cluster_info *ci,
 		struct folio *folio, swp_entry_t entry, void *shadow,
 		bool swapout)
diff --git a/mm/swap_state.c b/mm/swap_state.c
index ee3d8fa5c1f3..f7df517cf66a 100644
--- a/mm/swap_state.c
+++ b/mm/swap_state.c
@@ -374,6 +374,20 @@ void __swap_cache_del_folio(struct swap_cluster_info *ci, struct folio *folio,
 	__swap_cache_do_del_folio(ci, folio, entry, shadow);
 }
 
+static void swap_cache_del_folio_common(struct folio *folio, bool rollback)
+{
+	struct swap_cluster_info *ci;
+	swp_entry_t entry = folio->swap;
+
+	ci = swap_cluster_lock(__swap_entry_to_info(entry), swp_offset(entry));
+	if (rollback)
+		memcg1_swapin_abort(folio, ci);
+	__swap_cache_del_folio(ci, folio, entry, NULL, false);
+	swap_cluster_unlock(ci);
+
+	folio_ref_sub(folio, folio_nr_pages(folio));
+}
+
 /**
  * swap_cache_del_folio - Removes a folio from the swap cache.
  * @folio: The folio.
@@ -386,14 +400,12 @@ void __swap_cache_del_folio(struct swap_cluster_info *ci, struct folio *folio,
  */
 void swap_cache_del_folio(struct folio *folio)
 {
-	struct swap_cluster_info *ci;
-	swp_entry_t entry = folio->swap;
-
-	ci = swap_cluster_lock(__swap_entry_to_info(entry), swp_offset(entry));
-	__swap_cache_del_folio(ci, folio, entry, NULL, false);
-	swap_cluster_unlock(ci);
+	swap_cache_del_folio_common(folio, false);
+}
 
-	folio_ref_sub(folio, folio_nr_pages(folio));
+void swap_cache_del_folio_rollback(struct folio *folio)
+{
+	swap_cache_del_folio_common(folio, true);
 }
 
 /**
diff --git a/mm/zswap.c b/mm/zswap.c
index 25d4c3f7785a..54b4ddcf7d73 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1101,11 +1101,12 @@ static int zswap_writeback_entry(struct swap_io_ctx *ctx,
 				 struct zswap_entry *entry,
 				 swp_entry_t swpentry)
 {
-	struct xarray *tree;
 	pgoff_t offset = swp_offset(swpentry);
 	struct folio *folio;
 	struct mempolicy *mpol;
 	struct swap_info_struct *si;
+	swp_entry_t phys = {};
+	bool is_vswap;
 	int ret = 0;
 
 	/* try to allocate swap cache folio */
@@ -1113,12 +1114,7 @@ static int zswap_writeback_entry(struct swap_io_ctx *ctx,
 	if (IS_ERR_OR_NULL(si))
 		return -ENOENT;
 
-	/* Vswap entries have no physical backing to write to. */
-	if (swap_is_vswap(si)) {
-		put_swap_device(si);
-		return -EINVAL;
-	}
-
+	is_vswap = swap_is_vswap(si);
 	mpol = get_task_policy(current);
 	folio = __swap_cache_alloc_folio(swpentry, GFP_KERNEL, BIT(0), NULL, mpol,
 					 NO_INTERLEAVE_INDEX);
@@ -1139,24 +1135,44 @@ static int zswap_writeback_entry(struct swap_io_ctx *ctx,
 	/*
 	 * folio is locked, and the swapcache is now secured against
 	 * concurrent swapping to and from the slot, and concurrent
-	 * swapoff so we can safely dereference the zswap tree here.
+	 * swapoff so we can safely dereference the zswap tree (or vswap
+	 * vtable) here.
 	 * Verify that the swap entry hasn't been invalidated and recycled
 	 * behind our backs, to avoid overwriting a new swap folio with
 	 * old compressed data. Only when this is successful can the entry
 	 * be dereferenced.
 	 */
-	tree = swap_zswap_tree(swpentry);
-	if (entry != xa_load(tree, offset)) {
+	if (entry != zswap_entry_load(swpentry)) {
 		ret = -ENOMEM;
 		goto err;
 	}
 
+	if (is_vswap) {
+		/*
+		 * Allocate physical backing before decompress so a failure
+		 * wastes no work.
+		 */
+		phys = folio_realloc_swap(folio);
+		if (!phys.val) {
+			ret = -ENOMEM;
+			goto err;
+		}
+	}
+
 	if (!zswap_decompress(entry, folio)) {
 		ret = -EIO;
+		/*
+		 * The phys allocation above took the entry out of the vtable.
+		 * Restore the zswap entry to the vtable, which also frees the
+		 * allocated physical swap space.
+		 */
+		if (is_vswap)
+			vswap_zswap_store(swpentry, entry);
 		goto err;
 	}
 
-	xa_erase(tree, offset);
+	if (!is_vswap)
+		xa_erase(swap_zswap_tree(swpentry), offset);
 
 	count_vm_event(ZSWPWB);
 	if (entry->objcg)
@@ -1183,12 +1199,15 @@ static int zswap_writeback_entry(struct swap_io_ctx *ctx,
 	folio_put(folio);
 
 	/* start writeback */
-	__swap_writeout(ctx, folio, folio->swap);
+	if (is_vswap)
+		__swap_writeout(ctx, folio, phys);
+	else
+		__swap_writeout(ctx, folio, folio->swap);
 
 	return 0;
 
 err:
-	swap_cache_del_folio(folio);
+	swap_cache_del_folio_rollback(folio);
 	folio_unlock(folio);
 	folio_put(folio);
 	return ret;
@@ -1197,6 +1216,17 @@ static int zswap_writeback_entry(struct swap_io_ctx *ctx,
 /*********************************
 * shrinker functions
 **********************************/
+/*
+ * With vswap disabled, all zswap entries use directly mapped physical swap
+ * entries. With vswap enabled, such entries are rare.
+ *
+ * A zswap-backed vswap entry needs physical swap capacity for writeback.
+ */
+static bool zswap_writeback_possible(void)
+{
+	return !vswap_is_enabled() || get_nr_swap_pages() > 0;
+}
+
 /*
  * The dynamic shrinker is modulated by the following factors:
  *
@@ -1342,7 +1372,7 @@ static unsigned long zswap_shrinker_count(struct shrinker *shrinker,
 	if (!zswap_shrinker_enabled || !mem_cgroup_zswap_writeback_enabled(memcg))
 		return 0;
 
-	if (vswap_is_enabled())
+	if (!zswap_writeback_possible())
 		return 0;
 
 	/*
@@ -1428,7 +1458,8 @@ static struct shrinker *zswap_alloc_shrinker(void)
  * were scanned but none could be written back, or -ENOENT if @memcg has
  * writeback disabled, is a zombie cgroup, or has empty zswap LRUs.
  *
- * Also returns -ENOENT when vswap is enabled.
+ * Also returns -ENOENT when vswap is enabled and there is no physical
+ * swap to write back to.
  */
 static int shrink_memcg(struct mem_cgroup *memcg)
 {
@@ -1439,7 +1470,7 @@ static int shrink_memcg(struct mem_cgroup *memcg)
 	if (!mem_cgroup_zswap_writeback_enabled(memcg))
 		return -ENOENT;
 
-	if (vswap_is_enabled())
+	if (!zswap_writeback_possible())
 		return -ENOENT;
 
 	/*
@@ -1474,11 +1505,7 @@ static void shrink_worker(struct work_struct *w)
 	int ret, failures = 0, attempts = 0;
 	unsigned long thr;
 
-	/*
-	 * When vswap is enabled, zswap entries are almost all vswap backed,
-	 * with no slot to write back to.
-	 */
-	if (vswap_is_enabled())
+	if (!zswap_writeback_possible())
 		return;
 
 	/* Reclaim down to the accept threshold */
@@ -1559,7 +1586,7 @@ static void shrink_worker(struct work_struct *w)
 			break;
 resched:
 		cond_resched();
-	} while (zswap_total_pages() > thr);
+	} while (zswap_total_pages() > thr && zswap_writeback_possible());
 }
 
 /*********************************
-- 
2.53.1-Meta

