Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797152074;
	b=GWlXU3vJl1i/wIzUT4rzc3z0InHbt130jWNfdhIAPOHhCVZ3t0cRBaTSP1Oo6Gx1Ew1A
	 p2bxO7tG976TDyj3r9wmYEoPCKRMe0QbSasedJjlHxfdQmBqUsySYxgN7dkxZIfSMRiwx
	 MxJPDbb+Y6lUcDhutw77QN2MP2QuiXKH/P0lWZzXeAlJxLaBOLrLZUARl+TFSQfspKZqd
	 u/Xo/2QMy5BpdGS5Ayc7efgvPFD68w+6gl5k4L5LYSXknZpGEuSKUWQGkQ6NBb2YWOU0O
	 tYvGatdYlNO3IepWMMu0BSGh+qMCw/cnYB5z2tpsiMbYeTQpLakI1Wfd/zUeLf3KblA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797152074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O+gpeMHvWS+3H9WNQ/9atb6f8F0HFVk20SQnbUMxjFg=;
	b=2TWfG+ok9AiPOS3fV2+MULkw3ohA45NnqnuS09PdWbx43vq70lqoFdahQcAGWO4C1vQN
	 1Pa8ROJos3UMrf4fF/7RwNEMrkM8xfRJixGt1cvqQuXjlpfkb13UlteMxPlfH7gmeD0kT
	 ooFkLZ/KdR8LGh/8x+xohdL7Hpw0eJlUmLSBN1byU35YsEe3rR1JImiJjKvehzSoeni6a
	 cZFTLt4E4to63a/pntNnP7QTEyDXQIwhQ+WLNZ+mUw9F2rkCOV+jlX09MSp/GzytjJH2M
	 j5BwUV3gk5enS9iVsWKVJcLs1j4/7MV/mTr5U7IoYhHLR4mPHlx05O8cEm+/Xta+GbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=MsVxOKjj;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 046A2606A31D
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 08:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 046A2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=MsVxOKjj
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1bc747a59so211511a12.3
        for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 00:54:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797152073; x=1797756873; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O+gpeMHvWS+3H9WNQ/9atb6f8F0HFVk20SQnbUMxjFg=;
        b=MsVxOKjj3oGj5GQvUuHTB616Y4E2o6+EQbGMOHC86s0tmzr/YPrQpiJzpdX4r3peCX
         mYIaD60IUa3ZTkL9tei4HO6KK6si0JyCe61EfGS8SpDsv2G7zrvbNQ8IGjm3NfOtaWXH
         pFtzs+SB8Ztf7fKbRgT09XcsQKzg+JlAexhutJ81jPMNL4wkhWv5VvrsWqR/X/jEmplN
         j0jOWqbVLk9JBP7pUQfZn9/Bz/8r1RiuKZ2hvWXBbSOv+rOA/QW6oSrhZpUMzu+9MCvw
         8dZ0sSFxxCOZnuFr3m/XozGEfUyz0QD3QfQY135rIFekjOuFS4k0Javn0I2Nenh5aYGo
         3X/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797152073; x=1797756873;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O+gpeMHvWS+3H9WNQ/9atb6f8F0HFVk20SQnbUMxjFg=;
        b=w2LvKcTEnwMngs4U6QzFeIVEkxrMQ0820jlv1dphcze6yYUpvqy0L9ex1EoTLyt+Sc
         N2+6EKUJxiEtVIUEoodOZrUxoDTLre1gvLE+B2v5dA8/FcpfUhCOofGBFwV9GUYLX6zo
         dKh3jx/m4S6Iz8RU9aQFRFIvUal9u1hpe61p0kP7ujOE2rqZNeNUTWFNOa/KhlK6xwI/
         34+/Rxi+ivT266Ay/FA3WFjDFXdrK//FI1acp8fg37N3807Xd4R5RwNrCNHrCDmPFVH3
         WPN49U3kO3mP552k3Rx3u+rmMfVWee18sJnZFM+Yt2UB8fPN3dE3afKgfAvZag4hSH/8
         FrxQ==
X-Forwarded-Encrypted: i=1; AL+hErHtR4D3xFbegit8DLCZtOI1pinlE4ll4Dmty/mhq4DsZx89eXykfoNDQ+SLGPOUwdpvZXLfk4MMOME=@vger.kernel.org
X-Gm-Message-State: APuU4Z/DVZynYPeq7d5AteAGlvOsI1F6HZomTcoD3sePvVbPiLPYWmvV
	bOQ5xYj4vJ8eYbBnffQzV2liyjIPD97A0kcScEYR0f5cAeJmcOMcGioBVFdx6dRizGqG277m2lY
	+ub91
X-Gm-Gg: AZFdTZdBjP2thvSNnM/HIO7K2XKDlbPuhcLicYFAIpOIwLkXw87zCoehmaQj65thjDy
	e1+RFWaBt++In5x4Ug+ahU6V6RNIfe1lM494Rir+4omHdt2BGLyfZeOWmc5cOshSkBch1Xj+mAD
	u5DAxHlJRkIAn3pY0XP5k426ZvA2IIDDeEqW3UEb3R1zAGE7yPPLxCZsaKWZvVCr32wLB6E5Gbn
	nrHcory65hxR948iSX5aF1nq/0g/MLY1nBE1EFACqgtXwCjFyTLRwpBRfi6aggEuTTRJJVBignj
	XfGtR7RYG2AFsFCLLKU9jOBegj0Oh46C0X5JUQVF/NLvK4gLwMaOi0Mnu5029oV49RYZgphJRXv
	w8MhJqyF+A8TxflD97Nh/RIyqvMdIMOJaqpl1eKKqpm0tdyt0inHB32VoEfOG9NSVpB7WC9ThNx
	8gQvbMb+AAUXGzy7VgUS2OREhKBtw91PMxk7/926O7+kou4rfjI6+3gX1JLPUlu1aDUi0+bvm1Y
	cSyxVvpTKuDiPYi9MCLqSl6YnhMeGcC9c4KN9qdglbi8o83Tn017VGWEpceZ68E54pTJRJzb5AA
	xUbtIcaY9A0nr8h3lgu0L9ns6flrOoZ97JOp5+31YT0MmOQKuAXY6jVY8XWW
X-Received: by 2002:a05:6a21:328a:b0:424:ab04:7c64 with SMTP id adf61e73a8af0-424ab047d3bmr322559637.5.1797152073157;
        Sun, 13 Dec 2026 00:54:33 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:bc00:ad4b:597b:c231:2a99])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbc0064csm704374a12.28.2026.12.13.00.54.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 00:54:32 -0800 (PST)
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
Subject: [PATCH v2 2/3] Documentation/arch/powerpc: drop the vmemmap_dedup.rst document
Date: Sun, 13 Dec 2026 16:54:00 +0800
Message-ID: <20261213085404.18807-3-songmuchun@bytedance.com>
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

PowerPC now uses the generic vmemmap optimization interface, so its
architecture-specific document is redundant. Remove it.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
v2:
- Drop the stale powerpc/vmemmap_dedup entry from
  Documentation/.renames.txt (suggested by Sashiko)
---
 Documentation/.renames.txt                   |  1 -
 Documentation/arch/powerpc/index.rst         |  1 -
 Documentation/arch/powerpc/vmemmap_dedup.rst | 47 --------------------
 Documentation/mm/vmemmap_dedup.rst           |  1 -
 4 files changed, 50 deletions(-)
 delete mode 100644 Documentation/arch/powerpc/vmemmap_dedup.rst

diff --git a/Documentation/.renames.txt b/Documentation/.renames.txt
index aa7e5aa4a81b..d729cea34a70 100644
--- a/Documentation/.renames.txt
+++ b/Documentation/.renames.txt
@@ -901,7 +901,6 @@ powerpc/transactional_memory arch/powerpc/transactional_memory
 powerpc/ultravisor arch/powerpc/ultravisor
 powerpc/vas-api arch/powerpc/vas-api
 powerpc/vcpudispatch_stats arch/powerpc/vcpudispatch_stats
-powerpc/vmemmap_dedup arch/powerpc/vmemmap_dedup
 process/clang-format dev-tools/clang-format
 process/magic-number staging/magic-number
 process/unaligned-memory-access core-api/unaligned-memory-access
diff --git a/Documentation/arch/powerpc/index.rst b/Documentation/arch/powerpc/index.rst
index 40419bea8e10..4dcf6b0f218c 100644
--- a/Documentation/arch/powerpc/index.rst
+++ b/Documentation/arch/powerpc/index.rst
@@ -36,7 +36,6 @@ powerpc
     ultravisor
     vas-api
     vcpudispatch_stats
-    vmemmap_dedup
     vpa-dtl
 
     features
diff --git a/Documentation/arch/powerpc/vmemmap_dedup.rst b/Documentation/arch/powerpc/vmemmap_dedup.rst
deleted file mode 100644
index 8286acbca9bc..000000000000
--- a/Documentation/arch/powerpc/vmemmap_dedup.rst
+++ /dev/null
@@ -1,47 +0,0 @@
-.. SPDX-License-Identifier: GPL-2.0
-
-==========
-Device DAX
-==========
-
-The device-dax interface uses the tail deduplication technique explained in
-Documentation/mm/vmemmap_dedup.rst
-
-On powerpc, vmemmap deduplication is only used with radix MMU translation. Also
-with a 64K page size, only the devdax namespace with 1G alignment uses vmemmap
-deduplication.
-
-With 2M PMD level mapping, we require 32 struct pages and a single 64K vmemmap
-page can contain 1024 struct pages (64K/sizeof(struct page)). Hence there is no
-vmemmap deduplication possible.
-
-With 1G PUD level mapping, we require 16384 struct pages and a single 64K
-vmemmap page can contain 1024 struct pages (64K/sizeof(struct page)). Hence we
-require 16 64K pages in vmemmap to map the struct page for 1G PUD level mapping.
-
-With 4K page size, 2M PMD level mapping requires 512 struct pages and a single
-4K vmemmap page contains 64 struct pages(4K/sizeof(struct page)). Hence we
-require 8 4K pages in vmemmap to map the struct page for 2M pmd level mapping.
-
-Here's how things look on device-dax after vmemmap-optimized sections are
-populated. ``N`` is the number of vmemmap pages required by the DAX mapping
-above::
-
-  Device DAX                  vmemmap pages (N pages)         backing page frames
- +-----------+ ---virt_to_page---> +-----------+   mapping to   +-------------+
- |           |                     |     0     | -------------> |      0      |
- |           |                     +-----------+                +-------------+
- |           |                     |     1     | ------+
- |           |                     +-----------+       |
- |           |                     |     2     | ------+
- |           |                     +-----------+       |
- |           |                     |     .     | ------+        +-------------+
- |  PMD/PUD  |                     +-----------+       |        | A single,   |
- |   level   |                     |     .     | ------+------> | per-zone    |
- |  mapping  |                     +-----------+       |        | shared tail |
- |           |                     |   N - 1   | ------+        | page        |
- |           |                     +-----------+                +-------------+
- |           |
- |           |
- |           |
- +-----------+
diff --git a/Documentation/mm/vmemmap_dedup.rst b/Documentation/mm/vmemmap_dedup.rst
index 2e0e12b2f442..55af722b3607 100644
--- a/Documentation/mm/vmemmap_dedup.rst
+++ b/Documentation/mm/vmemmap_dedup.rst
@@ -194,7 +194,6 @@ the device (altmap).
 
 The following page sizes are supported in DAX: PAGE_SIZE (4K on x86_64),
 PMD_SIZE (2M on x86_64) and PUD_SIZE (1G on x86_64).
-For powerpc equivalent details see Documentation/arch/powerpc/vmemmap_dedup.rst
 
 The differences with HugeTLB are relatively minor.
 
-- 
2.54.0

