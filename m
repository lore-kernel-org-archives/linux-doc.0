Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898850;
	b=H3SJ/U6McIkQtCj35n/WFJi5O2VGGY67NfBEoZlKDpZbxMfQx1r3mH8eyQu+5cfMvx75
	 kGGqx0THsTb7+WhQpIZyxiISNuTKdDCLmtgUhPp0/8tc8oKfLErUPH9Q/wYDsvmIfh0E9
	 EeuX6643hyxYv+vXm+HNHqZJEelTefRSew41Hnvz8mE99sMvncxR3VUzicwG+lABKiTRf
	 vHT8af1hliq3gmnxrmRZYk9mKRDCBoUVkObJxnMJQ/4wHP+SXGbvnCCyFVTC4fFuwKQfH
	 Y0Eu33Se3wZZGYclHOWzjZDru42eJLhfT/c7jMbQ0LBHQ1fxq/P8jzwBn8uhDY0H4KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=+8+0fso1oIG2XiHmPdTXTVwyhqpe8AcsUcad2z5QSrY=;
	b=An9E3IHrXz2Ijz7t1ECdnsZ1HdPOdkUP0xpzcb5HLH1ZlCB7YKuZNLw/60IuNOtDMyU0
	 6gC3mCDzY+jw7DBg/5I7opAvmVAeQXDyD6Sc16tDpTETTIdPYU5QYr/ZWdNE7IyAOXdhm
	 G+S3t2ulh2CtCtFWNuMGJVK41jt07Q6N644HsQzuVKhim4yLWTLd+vvQl54kM/MablO9+
	 yj4TlDNvTeCI3dAgHeJqbHUTVdeA04svwnyMELreVuxgjQVsJRI1yKBNN/3514n/0vQcj
	 o3D+VlfmVCJKwmwby0SXJb+oeHp9FCu4yxqtaglHYMgjmrF4umH2i8fvVcnUcYUkNYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lists.scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=SAxIaqac;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D24606A32E
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 10:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6D24606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lists.scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=SAxIaqac
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1349340f8f.1
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 02:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796898848; x=1797503648; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+8+0fso1oIG2XiHmPdTXTVwyhqpe8AcsUcad2z5QSrY=;
        b=SAxIaqac15KC8yI79Hzi38LLwfeLmNxASRC3ixmSC1rZ5rmi2OBc2hdanzIjoaSPkc
         dj67+wB6uYqITz9itH81hMdrlW1sb9egbEEB+l6ilzovuDnpssft8yE53WJ8xN0EAso7
         0HMXRVsQJPALu2mPmwv+DqVMOgPMecva3T2g03o2vizVfvQq6bgsPBM7FNvtckhPUc4g
         MYewFF+FiqgH4ou9nc2e+DqKKP6Y8HF0PmHsSNkGoDlr2GMlcWAjM/qgsjmfGZdVWaIk
         nBRz3Snf3J4R2dFcvxtZMmDiDqVNtGbwRxIBn6VTouSlyMvUIbPw82DURg2Ij1xE1qJA
         5gog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898848; x=1797503648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+8+0fso1oIG2XiHmPdTXTVwyhqpe8AcsUcad2z5QSrY=;
        b=2MZW3E92H+sh9qAufVzc4UDDkXWIKOEHYAsIj2mAubw55DVbDkFgaeRCfHDEYHgmtF
         2YWNZVg9Vr4/iQ4+vye8i6F+sm+ebzGBRxzYPKB4/x1r0NLHf1QsbJf0uw1hJWYLdbLx
         udRnGhTnIGfzr6VD/H/9pX7MH62kq4E0QJsb3YhCb1Zw9VOGoKEL+hwj4RjZa+Vpbhgx
         nxSRdVFQNM+X1I2f3Iisld7QFjLeaN/ClcE7VNqp8YPiQeHhldhjWiaNBWnX2fXow6EI
         SdF5zfjJgBkwBMgv3bxv3aUUe10N2FticKQS1/nj7es5DSced04JG3GCcPi1H4qODgtP
         CCxA==
X-Forwarded-Encrypted: i=1; AL+hErF7OHFBBhRe5OiyKKnyDCSE1qSDc1H/tmlMrybErlruUlNilCe5MTx2uhewRztqWinsbTINnqLLwSA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUwbo5Cf+TYkli0pmMdsPVaaOcCbbb3bGbDbvhfKmQr8bumcGx
	cEzvqavIqpSF9UMdngU6kQmMhtTbuWLv06bzwq0p9QRGDnnmt89WA1egrfBx2W1sObg=
X-Gm-Gg: AZFdTZd4Ax+J03yA2CCkVYmMzkTaQPO8yYx3EZe7ukcsxWMnRaCfIlcKrFLfpXiYwd3
	tAZfcWBkHJbCxdPAxNAMg/vgWPqNS+g/G6xlVYBg/QGdmm5t8Fzrd03aMKWLG0Xbc71uuPOtK0f
	5AU+Z3dxgiT/x8aJEY7SoK9V2x7sR3FMmwjpbrCJhvlkChrY1KZ/dIne0UGz9QAT9eoA75I8tvU
	4MkbxbMvtz5R0Ogi18J0Wr+QzQCl8v72Dcqa2inWgGReDWHYC3WDn5MKolveFNn7jpVSQ1JXixk
	KtYHoAq22peGx9ovhgp9GPUETzo7RSBgwihlZNjc6GBB3pMK0xsR53dyTx7zkFQsFfdLTzqNyc2
	zlq0EvYvbFkym4wL4X0fEwfZhETk1+S/z/5t/yvqZFCqyTB1MQv+HFiZh2Do4z+TwuoRKHiHb7G
	HX1iD0f3Uh2z1HiPrqntxygcJPmP6UepxQJ3c6/aXzKKR285uexzh5X6rL39k6QBzzKEPaQnc8v
	ixeuFRBpzdDflkiEEzhjVJ2TxIyq+CoX53NdIuqNAmVjO1hXfmRsjmg10CjsO4QAcNgGIMFreF0
	eyJLRkUa/8Ug5CSxCxwAzZ/Nq0phv7VOWuZ1AQQfETx0ePTAj20HuSQNFst4jDU=
X-Received: by 2002:a05:6000:4310:b0:4a6:bc53:2466 with SMTP id ffacd0b85a97d-4e0487985demr9167340f8f.16.1796898848085;
        Thu, 10 Dec 2026 02:34:08 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac6:3a92:194b::285:9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa4cfsm12300281f8f.44.2026.12.10.02.34.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:34:07 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
Date: Thu, 10 Dec 2026 12:33:57 +0200
Subject: [PATCH v3 1/2] mm/page_alloc: add release_cma_pageblocks()
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-kho-runtime-disable-v3-1-8ea70b1b94a6@scylladb.com>
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
In-Reply-To: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
To: linux-mm@kvack.org, kexec@lists.infradead.org, 
 Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Avi Kivity <avi@scylladb.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796898843; l=6730;
 i=avi@scylladb.com; s=20261207; h=from:subject:message-id;
 bh=XdweJgXpBJBd+i/cZ6oQOx3L1Wvm+ekJ5sYXFhjTBiw=;
 b=UyqHp9oX7m5tpCtcOCTAclIyJ4h3prA8Hxne9dyycPfmF2Joun2UwW+0pptsicUQwttK7/VVE
 SkDsBSqh8a5DOVNPo2gQ7VmL0sZMkTa0DrGCcWxy3AVpfrIh9WpwPqz
X-Developer-Key: i=avi@scylladb.com; a=ed25519;
 pk=2K+yhJKeAwIimoqtYsyAFF0oL6AXRvX+aWeqM6IjA8g=

From: Avi Kivity <avi@scylladb.com>

Pageblocks handed to the page allocator with init_cma_reserved_pageblock()
stay MIGRATE_CMA forever. KHO uses this for its bootmem areas, so that they
only ever hold movable allocations, but it has no way to give that memory
back for general use when kexec handover is not needed.

Add release_cma_pageblocks() to convert a MAX_ORDER_NR_PAGES aligned range
of MIGRATE_CMA pageblocks back to MIGRATE_MOVABLE. Free pages are moved to
the movable free lists and zone->cma_pages is adjusted; allocated pages
stay in place and are freed as movable later.

Since free buddies can span several pageblocks, all pageblocks of a
MAX_PAGE_ORDER chunk that belong to a zone are converted under a single
hold of its zone->lock; buddies never straddle zones, so the lock is
switched when the zone changes. Isolated pageblocks only get their
migratetype updated: their free pages sit on the isolate free list and are
moved to the new migratetype on unisolation. Offline pageblocks and
pageblocks that straddle a zone boundary are skipped, and memory hotplug
is held off while converting.

zone->cma_pages could only change during boot so far. Update it with
WRITE_ONCE() and have auto_movable_stats_account_zone() read it once.

The range must not belong to a CMA area managed by mm/cma.c. The number
of pages converted is returned, so that the caller can adjust
totalcma_pages, which it accounted the range in.

Signed-off-by: Avi Kivity <avi@scylladb.com>
---
 mm/memory_hotplug.c |  9 ++++--
 mm/mm_init.h        |  2 ++
 mm/page_alloc.c     | 92 +++++++++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 100 insertions(+), 3 deletions(-)

diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
index b9f02bc6ed0d2..83266da20bd77 100644
--- a/mm/memory_hotplug.c
+++ b/mm/memory_hotplug.c
@@ -788,14 +788,17 @@ static void auto_movable_stats_account_zone(struct auto_movable_stats *stats,
 	} else {
 		stats->kernel_early_pages += zone->present_early_pages;
 #ifdef CONFIG_CMA
 		/*
 		 * CMA pages (never on hotplugged memory) behave like
-		 * ZONE_MOVABLE.
+		 * ZONE_MOVABLE. They can be released concurrently by
+		 * release_cma_pageblocks(), so read them only once.
 		 */
-		stats->movable_pages += zone->cma_pages;
-		stats->kernel_early_pages -= zone->cma_pages;
+		unsigned long cma_pages = READ_ONCE(zone->cma_pages);
+
+		stats->movable_pages += cma_pages;
+		stats->kernel_early_pages -= cma_pages;
 #endif /* CONFIG_CMA */
 	}
 }
 struct auto_movable_group_stats {
 	unsigned long movable_pages;
diff --git a/mm/mm_init.h b/mm/mm_init.h
index 0034e37dbabd6..0be00150d261b 100644
--- a/mm/mm_init.h
+++ b/mm/mm_init.h
@@ -40,10 +40,12 @@ struct zone *pfn_to_zone(unsigned long pfn, int nid);
 void init_cma_reserved_pageblock(struct page *page);
 #endif
 
 #ifdef CONFIG_CMA
 void init_cma_pageblock(struct page *page);
+unsigned long release_cma_pageblocks(unsigned long start_pfn,
+				     unsigned long end_pfn);
 #else
 static inline void init_cma_pageblock(struct page *page)
 {
 }
 #endif
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 2fef4092c913c..c6a500a2dc198 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -2050,10 +2050,102 @@ static int move_freepages_block(struct zone *zone, struct page *page,
 
 	return res;
 
 }
 
+#ifdef CONFIG_CMA
+/**
+ * release_cma_pageblocks - convert MIGRATE_CMA pageblocks to MIGRATE_MOVABLE
+ * @start_pfn: first pfn of the range, aligned to MAX_ORDER_NR_PAGES
+ * @end_pfn: end of the range (exclusive), aligned to MAX_ORDER_NR_PAGES
+ *
+ * Hand pageblocks set up with init_cma_reserved_pageblock() back to the
+ * page allocator for general use. Free pages are moved to the movable free
+ * lists; allocated pages stay where they are and will be freed as movable.
+ * Pageblocks that are not MIGRATE_CMA, not online, or that straddle a zone
+ * boundary are skipped.
+ *
+ * The range must not belong to a CMA area managed by mm/cma.c. Adjusting
+ * totalcma_pages is left to the caller.
+ *
+ * Return: the number of pages whose pageblocks were converted.
+ */
+unsigned long release_cma_pageblocks(unsigned long start_pfn,
+				     unsigned long end_pfn)
+{
+	unsigned long chunk, pfn, flags, released = 0;
+	struct zone *zone = NULL;
+	int new_mt;
+
+	if (WARN_ON_ONCE(!IS_ALIGNED(start_pfn | end_pfn, MAX_ORDER_NR_PAGES)))
+		return 0;
+
+	get_online_mems();
+	/* Read under mem_hotplug_lock, which build_all_zonelists() runs under. */
+	new_mt = page_group_by_mobility_disabled ? MIGRATE_UNMOVABLE :
+						   MIGRATE_MOVABLE;
+	/*
+	 * Free buddies can span several pageblocks up to MAX_PAGE_ORDER, so
+	 * convert all pageblocks of a MAX_PAGE_ORDER chunk that belong to a
+	 * zone under a single hold of its zone->lock, to never expose a buddy
+	 * that straddles pageblocks of different migratetypes. Buddies never
+	 * straddle zones, so the lock can be switched when the zone changes.
+	 */
+	for (chunk = start_pfn; chunk < end_pfn; chunk += MAX_ORDER_NR_PAGES) {
+		for (pfn = chunk; pfn < chunk + MAX_ORDER_NR_PAGES;
+		     pfn += pageblock_nr_pages) {
+			struct page *page = pfn_to_online_page(pfn);
+
+			if (!page)
+				continue;
+
+			if (page_zone(page) != zone) {
+				if (zone)
+					spin_unlock_irqrestore(&zone->lock, flags);
+				zone = page_zone(page);
+				spin_lock_irqsave(&zone->lock, flags);
+			}
+
+			if (__get_pfnblock_flags_mask(page, pfn,
+					PAGEBLOCK_MIGRATETYPE_MASK) != MIGRATE_CMA)
+				continue;
+			/*
+			 * Only zone->lock of the pageblock's first page is held;
+			 * leave a pageblock that straddles into another zone as
+			 * it is, like move_freepages_block() would.
+			 */
+			if (!zone_spans_pfn(zone, pageblock_end_pfn(pfn) - 1))
+				continue;
+
+			if (get_pageblock_isolate(page)) {
+				/*
+				 * Free pages sit on the isolate free list and
+				 * will be moved to the pageblock's (new)
+				 * migratetype on unisolation.
+				 */
+				__set_pfnblock_flags_mask(page, pfn, new_mt,
+						PAGEBLOCK_MIGRATETYPE_MASK);
+			} else if (WARN_ON_ONCE(move_freepages_block(zone, page,
+						MIGRATE_CMA, new_mt) < 0)) {
+				continue;
+			}
+			WRITE_ONCE(zone->cma_pages,
+				   zone->cma_pages - pageblock_nr_pages);
+			released += pageblock_nr_pages;
+		}
+		if (zone) {
+			spin_unlock_irqrestore(&zone->lock, flags);
+			zone = NULL;
+		}
+		cond_resched();
+	}
+	put_online_mems();
+
+	return released;
+}
+#endif /* CONFIG_CMA */
+
 #ifdef CONFIG_MEMORY_ISOLATION
 /* Look for a buddy that straddles start_pfn */
 static unsigned long find_large_buddy(unsigned long start_pfn)
 {
 	/*

-- 
2.56.1

