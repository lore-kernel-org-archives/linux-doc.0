Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797152067;
	b=0Lh6IrllGe3yavnhBRVEaX0EaThnKTQ3QsKGMTe5Zf9B0vrOzIYg8dne4rvboU0WpONi
	 qHUoJO0WqMl8iEpi58O8Xrqi2bm6uKez2BfCqzbHeairkBgLhulxFtSY7QlkmmamQHgq9
	 yvwjZCjoadxJ7SHgY2jTAfsekbCus5uTcw83xFqZ3gvVHnumnG+3AEDjxxIUsF0Qmb+98
	 FTjBTOPItflXt56XkYtBm/O9/YQxJXhv/7frQs7jqKHTIYC2yeUnIUI7I8k2q0C0UNp0w
	 koa3znrOWIyW3Cv/YBkoqhL85p/4UJYkNEmxk09Qc2rCrCsvAFi/E2LU4fns7R6uRHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797152067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9Y0+CqGNccdYvZ5saJWBe6Keza853oLO1uwxJjP9EDM=;
	b=bZZIzTq9rilRRp47wMFX04wYuE/wNmsUwcs423P9kA0ebpBBMzgdfjZBMWUTDwyZP2sx
	 LDUdT/PfmAVYQwP1MD5S/GMRdz4ilAMTKly6AKk2c27hZTjm7v10YRiUdpMS/8itsTSXv
	 hu72gpVCuzdLYs3O8T5cXfzIV0A0JRsCcS7xjD8783Ec42QtLlURUD5aGWmmg1JoDJlsX
	 4wqxi+eFmUX7JNM5+a15rCGRcS+9YgDYjhMNc4qK+7ulJFg/Cb08ie6BX5zkqOEAFnY+e
	 PSLf2jc+2voczz29Mf8hPZ/9QFOxKJfedIeh0UySqYPAEWfRPIGMBJwVK2oP6uXrHLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=VWkw+rnf;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D80F6606A327
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 08:54:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D80F6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=VWkw+rnf
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce170fb9dd4so1624280a12.1
        for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 00:54:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797152066; x=1797756866; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Y0+CqGNccdYvZ5saJWBe6Keza853oLO1uwxJjP9EDM=;
        b=VWkw+rnfxp9zPePI0pGKYPLOOPIvyYtomVZpg3WtVEZPSaF9v5rPZk26gLHq/2wLtl
         DyjtAYFXbAaUXUaU+ckii/XpyG+NKHIrTwIpVYInubowb9s7FDa2SZ6iI1J0M+lAw3kz
         ZVtT5DEqD6z4qWVUt1Q8G6BZr+YVHbaxYB+AigoJdBmNdjSEkw45uGePeZYJEv7lQPbU
         7G5HG0HzFNwpIFr4gF34OPZFIcLIl9762L4Tgg4wfyA+1mh5ARpcyQZZ00MsQX+4aN/y
         tkHeCOrZ+gZF2q7KaJzuKlojUwov9NRkqSaL7F4+1fG8r5Q4ENyUDDfr/UR29/2W52Vp
         2yYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797152066; x=1797756866;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9Y0+CqGNccdYvZ5saJWBe6Keza853oLO1uwxJjP9EDM=;
        b=QGplPcTBOGj97rhzsXv9zUdJExlBJRoRv0EEKIOKcNhPWdhDj1cc1Qug2sAtig70bH
         72Wj6tAoAfCKZOl0mZ9JOsw47+bZ6EG9QiRc0rArzbFyDgqHFfHqCsSPnWl2slvQAtdG
         5UrGCZQZLCiGvYJN+5l9KkSHmFnYGqePXHUBpa14Zx3N9ttL+3N2vg7Vb7xZRigwVjaL
         f2dtc3fFznDZmCva6Wndi/2DLYB5lJl4rTOqsUYtM70IXUBxRZwuhLqbQDsFK0KeKUyx
         saBcHPf2uuAuvHOsTS2UQd4/svdDE0MO/XOW5e9nQQguVohZ5Wsrw0V4hbBU/GEXxRY6
         /yRQ==
X-Forwarded-Encrypted: i=1; AL+hErHnB/05tgGxBfORimfhYC16AwMYog3ULbrPhdywJDC8PPH9qsWlj3t0a4LpCMVrAgppTKLGPxvLmJo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9WNB0rFV3zfIefms7SvYv9B9e44RBSv3ALYk7i3f+MZ6ePDCZR
	nqSDKwaiRowuhrIXxH1I7dV47KJpmMlJ5SlYfRQFGhRVPGy9UyF2HdE5lMsAiRcwE2A=
X-Gm-Gg: AZFdTZfaF1CFpjp+eVK6P9MmK+C94DUJDjMIQPg0R304pvrwCzDPgOaZrOuhduTw+OQ
	HIuOe9w2aE2eCCtifNc0BogeVgnrAvsgp/k9uoEMwER4/YHt1g+frRJPH/uSkbIHuBpNUMon//E
	vKG1mc+NMH17RDVxJYVB53r1+RPLw2VIkHeJNk+5TIb9vrw6WNDiXDMcdVJSLUqzjenh67WjL8f
	M/Y3omId1XcPWEhmzXPAQWpmXClC8WVbfd6ZkZx3jNJLzufg/8aPLjWHJ1StiPeuegGsKL9pZen
	jU41pwU46FykQrWqUTDo3UiIMWORFK9wUUm7uySlkylPfAmIjtZac3BRltwMhv4XY92QMQRMdTI
	nBm9x1Qcgqem7MkIrOSITIRwYnxd+Fslp8M89U3jj/cMo9QdUA033gWC9J0xY2fvu+VtFxG1Yvh
	D22giiX/dsmKsdJv+HlJWWIipZLBxLh4RITgir43Eq921ruAXMqD8wbW9SboM488rmNa9WYV1zv
	2hR08UTrLIc6TmbzJpOLQ/ZASlY3m3s+h8ZbUN3f4QzB0nDjKpVzN66DDQ3k5BLwRLiv6dZkTri
	Xxuki5a4Oa2JiyCFpBbhI7BEOOaivC2NcM6T4GpV3NI9E9HlMnGyYn2sNYOH
X-Received: by 2002:a05:6a20:3d19:b0:423:8c6f:1ddf with SMTP id adf61e73a8af0-4238c6f212amr2022529637.21.1797152066160;
        Sun, 13 Dec 2026 00:54:26 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:bc00:ad4b:597b:c231:2a99])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbc0064csm704374a12.28.2026.12.13.00.54.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 00:54:25 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org,
	linux-doc@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	David Hildenbrand <david@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH v2 1/3] mm/vmemmap-optimization: redefine HVO as Hugepage Vmemmap Optimization
Date: Sun, 13 Dec 2026 16:53:59 +0800
Message-ID: <20261213085404.18807-2-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261213085404.18807-1-songmuchun@bytedance.com>
References: <20261213085404.18807-1-songmuchun@bytedance.com>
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

HVO no longer refers only to HugeTLB vmemmap optimization. The same
optimization is now used more broadly for large compound-page mappings,
so the old expansion is too narrow.

Redefine HVO as Hugepage Vmemmap Optimization and update the generic
documentation, Kconfig text, and comments accordingly.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
---
v2:
- Collect Reviewed-by from Qi Zheng
---
 Documentation/admin-guide/kernel-parameters.txt | 2 +-
 Documentation/admin-guide/mm/hugetlbpage.rst    | 4 ++--
 Documentation/admin-guide/mm/memory-hotplug.rst | 2 +-
 Documentation/admin-guide/sysctl/vm.rst         | 3 ++-
 Documentation/mm/vmemmap_dedup.rst              | 3 ++-
 fs/Kconfig                                      | 9 +++++----
 mm/Kconfig                                      | 2 +-
 mm/hugetlb_vmemmap.c                            | 2 +-
 mm/hugetlb_vmemmap.h                            | 2 +-
 9 files changed, 16 insertions(+), 13 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 62868c746143..4a5450f01d40 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -2097,7 +2097,7 @@ Kernel parameters
 	hugetlb_free_vmemmap=
 			[KNL] Requires CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP
 			enabled.
-			Control if HugeTLB Vmemmap Optimization (HVO) is enabled.
+			Control if Hugepage Vmemmap Optimization (HVO) for HugeTLB is enabled.
 			Allows heavy hugetlb users to free up some more
 			memory (7 * PAGE_SIZE for each 2MB hugetlb page).
 			Format: { on | off (default) }
diff --git a/Documentation/admin-guide/mm/hugetlbpage.rst b/Documentation/admin-guide/mm/hugetlbpage.rst
index 282bc420d97b..146923502d04 100644
--- a/Documentation/admin-guide/mm/hugetlbpage.rst
+++ b/Documentation/admin-guide/mm/hugetlbpage.rst
@@ -175,8 +175,8 @@ default_hugepagesz
 	will all result in 256 2M huge pages being allocated.  Valid default
 	huge page size is architecture dependent.
 hugetlb_free_vmemmap
-	When CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP is set, this enables HugeTLB
-	Vmemmap Optimization (HVO).
+	When CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP is set, this enables Hugepage
+	Vmemmap Optimization (HVO) for HugeTLB.
 
 When multiple huge page sizes are supported, ``/proc/sys/vm/nr_hugepages``
 indicates the current number of pre-allocated huge pages of the default size.
diff --git a/Documentation/admin-guide/mm/memory-hotplug.rst b/Documentation/admin-guide/mm/memory-hotplug.rst
index 0207f8725142..d5e350607baa 100644
--- a/Documentation/admin-guide/mm/memory-hotplug.rst
+++ b/Documentation/admin-guide/mm/memory-hotplug.rst
@@ -682,7 +682,7 @@ block might fail:
   ZONE_MOVABLE for increasing the reliability of gigantic page allocation
   against the potential loss of hot-unplug reliability.
 
-- Out of memory when dissolving huge pages, especially when HugeTLB Vmemmap
+- Out of memory when dissolving huge pages, especially when Hugepage Vmemmap
   Optimization (HVO) is enabled.
 
   Offlining code may be able to migrate huge page contents, but may not be able
diff --git a/Documentation/admin-guide/sysctl/vm.rst b/Documentation/admin-guide/sysctl/vm.rst
index 3cb0138e850c..321b574a3a03 100644
--- a/Documentation/admin-guide/sysctl/vm.rst
+++ b/Documentation/admin-guide/sysctl/vm.rst
@@ -670,7 +670,8 @@ This knob is not available when the size of 'struct page' (a structure defined
 in include/linux/mm_types.h) is not power of two (an unusual system config could
 result in this).
 
-Enable (set to 1) or disable (set to 0) HugeTLB Vmemmap Optimization (HVO).
+Enable (set to 1) or disable (set to 0) Hugepage Vmemmap Optimization (HVO) for
+HugeTLB.
 
 Once enabled, the vmemmap pages of subsequent allocation of HugeTLB pages from
 buddy allocator will be optimized (7 pages per 2MB HugeTLB page and 4095 pages
diff --git a/Documentation/mm/vmemmap_dedup.rst b/Documentation/mm/vmemmap_dedup.rst
index 9a7b4b9ac6d9..2e0e12b2f442 100644
--- a/Documentation/mm/vmemmap_dedup.rst
+++ b/Documentation/mm/vmemmap_dedup.rst
@@ -7,7 +7,8 @@ A vmemmap diet for HugeTLB and Device DAX
 HugeTLB
 =======
 
-This section is to explain how HugeTLB Vmemmap Optimization (HVO) works.
+This section is to explain how Hugepage Vmemmap Optimization (HVO) for HugeTLB
+works.
 
 The ``struct page`` structures are used to describe a physical page frame. By
 default, there is a one-to-one mapping from a page frame to its corresponding
diff --git a/fs/Kconfig b/fs/Kconfig
index 70a1d0760d28..a3c87ca7d830 100644
--- a/fs/Kconfig
+++ b/fs/Kconfig
@@ -261,13 +261,14 @@ menuconfig HUGETLBFS
 
 if HUGETLBFS
 config HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON
-	bool "HugeTLB Vmemmap Optimization (HVO) defaults to on"
+	bool "Hugepage Vmemmap Optimization (HVO) for HugeTLB defaults to on"
 	default n
 	depends on HUGETLB_PAGE_OPTIMIZE_VMEMMAP
 	help
-	  The HugeTLB Vmemmap Optimization (HVO) defaults to off. Say Y here to
-	  enable HVO by default. It can be disabled via hugetlb_free_vmemmap=off
-	  (boot command line) or hugetlb_optimize_vmemmap (sysctl).
+	  The Hugepage Vmemmap Optimization (HVO) for HugeTLB defaults to off.
+	  Say Y here to enable HVO by default. It can be disabled via
+	  hugetlb_free_vmemmap=off (boot command line) or
+	  hugetlb_optimize_vmemmap (sysctl).
 endif # HUGETLBFS
 
 config HUGETLB_PAGE
diff --git a/mm/Kconfig b/mm/Kconfig
index 18925ccb4adc..b0b8bbf8d9b6 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -458,7 +458,7 @@ config VMEMMAP_OPTIMIZATION
 
 #
 # Select this config option from the architecture Kconfig, if it is preferred
-# to enable the feature of HugeTLB/dev_dax vmemmap optimization.
+# to enable the feature of HVO.
 #
 config ARCH_WANT_OPTIMIZE_DAX_VMEMMAP
 	bool
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 92dd407a60a7..5cf9c1ed970e 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
- * HugeTLB Vmemmap Optimization (HVO)
+ * Hugepage Vmemmap Optimization (HVO) for HugeTLB
  *
  * Copyright (c) 2020, ByteDance. All rights reserved.
  *
diff --git a/mm/hugetlb_vmemmap.h b/mm/hugetlb_vmemmap.h
index 376790a1564c..9a794cdb0433 100644
--- a/mm/hugetlb_vmemmap.h
+++ b/mm/hugetlb_vmemmap.h
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
- * HugeTLB Vmemmap Optimization (HVO)
+ * Hugepage Vmemmap Optimization (HVO) for HugeTLB
  *
  * Copyright (c) 2020, ByteDance. All rights reserved.
  *
-- 
2.54.0

