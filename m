Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657775;
	b=pgI24N2UA/mA2sBJgmQw/BjjIChmhXfOYfIxkY/Qg8Ba5WMTIW9HxX/0BcK5SkAbTZ8W
	 QIRMj5jsWgVdBL2gORhPAX+GtJPiKtinhHzcjL1YJOXyFvjQKa5uUlvJ7ftWH7UIAp0nu
	 1VWmwx1m3yKYuKXEadc1qEGY3wqynvOTNDEsUA4QzwZS/1L91FYZuzq0LMVvD07Iijdfs
	 wQxO55o6uHQ+GkofmeiPUqGkbATt47OMJjJ4Q73N2bblsnISWXSVMqcS2yvbVGsrAneAb
	 +MWqgTf9ntAKGA/HonI1dD7QkAF1TkFKcFtx1lCWn/6BESYtngFr9nJozCxZKt73BeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=gGEj1W8/VULU+C3pxnrwXTGnmh2/ZRqvN9M7fIbCewg=;
	b=CWrBSIpyNu6pusFOkj0+qpf8JieIDGKdB75t56/ppGissPyk5D+SDpGmmo9LuxEGNUWm
	 pseXBGvRjRdg2BtRh3aJm0Y+eYOiZKrTu7/fc4MXfCetz/+/fBwfhtkkWy768oa8YmkMV
	 TpC9fj68jUpJgOnuFBBfBZ9Dhlk+5mGYPH8MTSQNovDrVVqXpCLYvFpueDbB3tuUbDoUP
	 f/JgbQq/2rvffG7nqilRvYyjTYe58U3QXUt8VPjzC1zbqv+acq5DYAgmREBtG6/E04XX1
	 a//3HXxhHxHsUY3wIUyn/JX+RCsJg1AtmRTPebxklLFy3ag/XTOFi65kQKweFxAGevg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lists.scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=mK8wBhRw;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D4B4606A688
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 15:36:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D4B4606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lists.scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=mK8wBhRw
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso38941485e9.0
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 07:36:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796657774; x=1797262574; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gGEj1W8/VULU+C3pxnrwXTGnmh2/ZRqvN9M7fIbCewg=;
        b=mK8wBhRw+Nf3MDvGp/+C6pqOybzftSg4hAOaSMMrBbH6HTO5btifW2fkaLBZa0eDfi
         oxaWgJW7P32x+YBKXA2g0AcnHRuhEWeku+qr2vtMdySl+9xpavqatQVX/A9Ut04MfhBi
         CA2yxUgc2xhZ5lB1g5fzbKa2+jzw+sDcP4+tCMHDIZOHmDdeIPwGayPDII7LGrSiLdRM
         azh67FrcnOkK/QwP8WM4QH5TpvnsYaFOje15T1OFpYn0hnf0yTc8EMBZowpzy6aYmI+l
         CHDBiJV3jGH5NEqfVcbCZZWgOv49+HwzYu1Puq6RtKcS5tuv0nhBOAPZtNATZ6xrpAZZ
         VTxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657774; x=1797262574;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gGEj1W8/VULU+C3pxnrwXTGnmh2/ZRqvN9M7fIbCewg=;
        b=mbFlCs8B4LNu5Pausflw3hUyJugawZEyLkqqTccCw/YkNzsdHRKuGuK1ChSishY4yz
         5cbLWHCdAGrXVwovDP7qP6bNWjbhJ2/L0+V1l5eDlqpcYoqHNyqygbqqyxlGaVjJd6Ro
         1AvM2KTD/yR42XC5rjS59qOGxeDwgaFM8//LgLPglp1B8F3i+h95rgZRSwDNllVxvZ5A
         0t4/F2aTTqjevERNYh5pv6yh5onRyR00WK7aOS2HCns3czHA6veL4z+qsUIk9zhaKGmh
         tUc8IT04udRp0xCFmDY+yqNEp2Tk9l5j7hqyRb7uMPqZibiFA15gZf0epraUIU+apk2F
         onuw==
X-Forwarded-Encrypted: i=1; AL+hErHOsS84Ik3PFdmjQ2i5Ny1Eyd2YyEZU3jbPtxOki7R7Sbm7SXUoC4JTSl2KJZUSiAop8SRKTD2dIbs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FKYZmRYsZ0LFhY9ls2sUehTbYgUd2xPESWuJpaJ6QBokoTYcl
	mTrcIe9V0HXXYf3g4rQUCX9BUgsL22m0JglqyvI5Sa0KUnCTGtBtJkC8wKAgPVjP464=
X-Gm-Gg: AZFdTZe2T9hexX1S6/dlALntEWcX4zwM3px600EYu+2BZxF0eQ2277LWTdURmmdU14x
	JblCjYRhuxbzpBFU8XsmJEmz/mddU/mnKODW4umYhyhQKaG+eerErbx7knSmM3U1zH5hUgSoDz4
	A3WCTbflHk3TS1DYCIlMUZMcets7bY4L668EvWmulPm9W7G9RJZ0SBQK922KkyvgAjexqeTj7AS
	6dPsjxDlQPyJlAKYVyfBufPS2Frcnf3JKgIEapaQ2x/uHpKM3Ykr11Otl7dq7fYZ6a0fG7PU5ai
	e1wJ/9/idKMw2lWUGK68FnG6w9g5EEOLCIVOI2q2uMIlBjldvIBkwmCqnsmzGZUUPSdFyKbRw2q
	ey4mcJ+FfAu7LDbAO+mCGU1cmI7tL/9O0eAPxANPEES6p4pYe1xoeO19RFAzRL4sVY4LvtxL9PL
	V337O5khlPUKT7tsqoIfonYdcJOdsxMvwhm2PWdieGU736Gtfevr0ZNcWdBN8Re41sH9WO0L3d0
	gyK4TlDE7u8OSViXJQXRM97MessllCEslxwW3LAo16Nqglj/iOMxE4ErHDM4mC/yP5WiMBq6zBF
	RpvpJBkV7bnFO3T2b4Djng3yXi25iRhH9Bx9gVli3vzcLTHH2eQgU3Ybn+9i154=
X-Received: by 2002:a05:600d:82d1:b0:4a1:c6f5:2450 with SMTP id 5b1f17b1804b1-4bbeb8c45a9mr264776735e9.17.1796657773629;
        Mon, 07 Dec 2026 07:36:13 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac6:3a92:194b::285:8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17ee1fbsm127814355e9.4.2026.12.07.07.36.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:36:13 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
Date: Mon, 07 Dec 2026 17:35:51 +0200
Subject: [PATCH v2 1/2] mm/page_alloc: add release_cma_pageblocks()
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
Message-Id: <20261207-kho-runtime-disable-v2-1-6cd810c34767@scylladb.com>
References: <20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com>
In-Reply-To: <20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com>
To: linux-mm@kvack.org, kexec@lists.infradead.org, 
 Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Avi Kivity <avi@scylladb.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796657768; l=6400;
 i=avi@scylladb.com; s=20261207; h=from:subject:message-id;
 bh=GADHCxg27XDQgw3o1dsYirRq4ftOM9pfXP0nIb9CNrg=;
 b=LrfAVsva2NkqNps9ovrW6Szv5vpG6wU2nujmbltYd26T47yhxZ3kJSArHz+Mk2viNkTg5Niat
 YNm9E+3fjXLAugEuOFFf8d4R+0XLtycesiqSaTqzd4oCGz88H3jnihJ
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

The range must not belong to a CMA area managed by mm/cma.c.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Avi Kivity <avi@scylladb.com>
---
 mm/memory_hotplug.c |  9 ++++--
 mm/mm_init.h        |  1 +
 mm/page_alloc.c     | 85 +++++++++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 92 insertions(+), 3 deletions(-)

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
index 0034e37dbabd6..685b9a271a5be 100644
--- a/mm/mm_init.h
+++ b/mm/mm_init.h
@@ -40,10 +40,11 @@ struct zone *pfn_to_zone(unsigned long pfn, int nid);
 void init_cma_reserved_pageblock(struct page *page);
 #endif
 
 #ifdef CONFIG_CMA
 void init_cma_pageblock(struct page *page);
+void release_cma_pageblocks(unsigned long start_pfn, unsigned long end_pfn);
 #else
 static inline void init_cma_pageblock(struct page *page)
 {
 }
 #endif
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 2fef4092c913c..c104a10416f9a 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -2050,10 +2050,95 @@ static int move_freepages_block(struct zone *zone, struct page *page,
 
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
+ * The range must not belong to a CMA area managed by mm/cma.c.
+ */
+void release_cma_pageblocks(unsigned long start_pfn, unsigned long end_pfn)
+{
+	unsigned long chunk, pfn, flags;
+	struct zone *zone = NULL;
+	int new_mt;
+
+	if (WARN_ON_ONCE(!IS_ALIGNED(start_pfn | end_pfn, MAX_ORDER_NR_PAGES)))
+		return;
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
+		}
+		if (zone) {
+			spin_unlock_irqrestore(&zone->lock, flags);
+			zone = NULL;
+		}
+		cond_resched();
+	}
+	put_online_mems();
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

