Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797134802;
	b=aYMM5m0i0UmE88JLtJshe/80BEwBOfdk/hDK1mcTPvPPL7EYmvAjO+hUzVQDINxhRcF6
	 +uc/Vcq8RaCpJi6ydX09OJpjhDqSiOYNx/SoKQHV5YUoPC/cuf422iZkrh35oBNCSp5dR
	 oQfR5x/8lkzWqdHjFAH+cAhyYvqTvQSILQKWKOupWvqhAbki9XYzYimwCMLohbQ+h7yBz
	 1BTLt37Ek4LJ4sEjQj7+aNcZwZDUoE3T1XaBbOQPYh5RIYKydJMEOrMalazacmM/vqhwU
	 cMfSaCb9UGHVheeqQuXUw2lt7UjDIVFUKWIoqEvOtZB5Evc6pLbo80iVe5Co7uEVaIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797134802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5HHNoAo735vJBUcUqmbBt0BxYWK2932UVshcDRN3Iv0=;
	b=G2KfD+yTNR1MUpGbOrSsFWUozWAJBo3Pa25SVj01tc8sAXVsjTHmp09v5WDjogxOdRmd
	 RqrE7Bcb08OYh/icuK4OTjVxfYZSMx735/GDUWUbPjGpJIkvYXyisYkRzxdmI6qwucpHA
	 GL6mio1dQXWLDTEtkN7wTlFVCKlqc+6AT6kZVjXv1kQIe73BN18KwxqgFtym3lJoYjXGY
	 WcgCZRX4rEuU7G6n17xpIIU+oeFwgBtHdqROBWwcUXW18pMgymQ7HOth3CDrLFvyPIayD
	 7I2vWwkODfiwALz5MaJqlUmZvzC4axIyLS9m5sQWhxWCoof+bhA3LWRsDzU9WWv2TXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=J0E2E3Cw;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D7F1606A329
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 04:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D7F1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=J0E2E3Cw
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f05b465cd1so12905185ad.3
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 20:06:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797134802; x=1797739602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5HHNoAo735vJBUcUqmbBt0BxYWK2932UVshcDRN3Iv0=;
        b=J0E2E3CwMUZEaxg4wE8UmvkGmvw+i20djLqSGbsXnqfK+jpFwCejMGCWHPJ3SVePNH
         oaXKm7WMnPipx4OVK0GskhBsH62RBd7VD74VXwJ2e3FicFrELGJwUhFIuMVvG8rZGQ3T
         WfIh3xKWrsbggobhdhpCttcWHOOUjb3THiLmRwhpb5vmXt02bbAutGh3Hg8qGLl/C9E3
         A6QSWq0/aVsCQyN5vjFNfalciM4i8Rrp6JlV0gvMOLT9v+TqczeF2amSGUG7kJPaoReL
         O+RdtGs/vShRNroIvdavfkO+pUt6IC7s7rhP3RTY9QwG+gqV+kNu/Q6M7v5zJ2A+cS1t
         et6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797134802; x=1797739602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5HHNoAo735vJBUcUqmbBt0BxYWK2932UVshcDRN3Iv0=;
        b=TlASgvNJNdwEKQ8KehsYPBJDz7obJRqOjvE/nS+k3WeyTj+5sKizsy9RXdf3fkEoVi
         rPxWlv/zERzmJEOlRdRXscGd5Hf/a/IZjzDq7ewjf+OMM+WwZ/aUPOWztoAufZh2zAiH
         8l+nP72t5jeAykfhS5J/crWdDW20/e8PR9EWTNsnVfBlojVSmztHpVDo4kvukKInVX82
         JIibbBCAu9EtoFhXHPt+yTsBpgDO1FOhZi1Vt3BBFPCUYAQ5J0awsNth2bWrw7O+Ng0I
         7jzrdUwuVB5LrTOEyW1mtQf+MF9tBixldJMz8folTkxy40WCUKvNE5a+/+MUZmXg5Eav
         oYEw==
X-Forwarded-Encrypted: i=1; AL+hErFTB+gfnneMiubtNawuWyVeCr+ZnK9PPtNTlPJsZe7j++1H6sr90tvsFS5K6YJuG6rBJJBE/C/OppY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcpTiOEIcMAHgoW3D4ZqeZbJZ0O/pw/4UUokm32dtM8iEUufLe
	EGLqVLhPs0tJTjWgHYe7gVAnh1rlkkNUXQ8cDcx7x8cSCZ2nFAf503CV6nYsVzMUa6Y=
X-Gm-Gg: AZFdTZdeyGZt/xVOC2sPdkyI0MGSZCI157BUK/uc+FdULvglZxY5aer/st05peZFMrr
	/vIg0iE9NYjlFutVJWdWAIzebGaHEdpianTf1eWd9IdE8ckBegFnSwX4d4+AZwNcxY0W5xNOu0x
	Ks8twKADU3QJQBjHHNG1nIIMdkcqwpHXOWikssOc9dZ9wz0tiAuPvAOyJxADXKsAoyMCJV5cGMh
	+Il9bmHyc7ZIH7l0SA+vSz3FDUwb81MIrXQCk7z6fmq8KaJ1KWpSYN6Z3WnkQ5wTvbvljW9P4wC
	6DAkEkAjqkFdKbvJ2JQ28GWoFnnz29znjvhCKVOb3qqRqJ2iQ8MRZcTSpr4xjkY2oNgIGy7bixN
	ForCIg49CAiAVo7dxjikRHqleAgvNZBAaJ3w2fPqJ4FYhqRJ1BVnwF3V7K/z58CH6dAi11yTUrj
	5sEjWaQkM4Wj+u/1Ye+b7ZTVoZhymSzYD19fWEqc+WDXhHIGw/KNipROe5KG6wRio255/lItdy3
	WhkakugjaY5B74ujY/+DAkzshU5+4x3F4FG2GYOFDmBVmU/mUu6OMRct5b9G76ZHfCPPe2DcsCN
	gRPccI+aphio1ldmv/Q8/+8MzB1L/YtNx/E650RuvfrRckB5zJL2dEmY9nY0wnNrG23zh7F8UOy
	/RwKx14c=
X-Received: by 2002:a17:903:2308:b0:2f3:9109:fbd9 with SMTP id d9443c01a7336-2f49f53cab8mr24023155ad.33.1797134801634;
        Sat, 12 Dec 2026 20:06:41 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:bc00:ad4b:597b:c231:2a99])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71e28sm11525615ad.53.2026.12.12.20.06.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 20:06:41 -0800 (PST)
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
Subject: [PATCH 1/3] mm/vmemmap-optimization: redefine HVO as Hugepage Vmemmap Optimization
Date: Sun, 13 Dec 2026 12:05:56 +0800
Message-ID: <20261213040601.93822-2-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261213040601.93822-1-songmuchun@bytedance.com>
References: <20261213040601.93822-1-songmuchun@bytedance.com>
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

