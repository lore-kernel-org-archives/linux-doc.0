Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797134808;
	b=xADaC7aFRAQMmLJPXJa+Idsi+M/YRtsxJCq/5okZ6LMrhXz3hEl0v5asfLYQ+hUL9Pl0
	 mgG8waD90Kp+GUC3Bn5X5EI9pCC8mJmYZPvwazrjmMPRnaRI/ucX82tbNdtyjTJHTEvNE
	 SvB9xkhb5FGuhFl5rkyO9DtNC2v4fB7DeUb4M448hr7LCWBZHCMN+kRLgm3MP7osDnKuL
	 18HvhndiN2qJTyE70Lei3gaLUv1ArCEZwiDdsk7jgGSpnFmERwwglc1ndWQNtQk1iqpWW
	 gGVFPosUN7EkiJM8KKA8eUPJqHd3+h7zySWztFmOQxsKsipQsRm+IWpmnCpJBtCIH9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797134808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bKh9/Q1fIUNq6hudfLSJ+Be7m3UStKnPs+CYMxrTxf8=;
	b=D+LRYSQEyW8xpu6NDjmqr7e6pJBTNWmaBS2SrJUOgjfioLQDePJ2p4KgW+ryFyFSPhtB
	 6WeCcKxbZGAk0yP/87hyGxDYE224icm5yOCU0400WRXoa2J9UtO3/DBQvbDhvnOPpEFIf
	 L0woe7t9QHkkx70nZei5Lvrvw1erzut/aeuuKRyjYPewvrvlsjlfGDMITXkKfrxN/3but
	 TYv2z+yZ4UYs1A4KERCoZKTrlkd9GoSPED1AGzmdvNR+UAOFTQME87VDQRtZxoqVhIIUl
	 lX1d00UgJkirWv6Ej/4OZgsBtyIjLYT5aJ4FmtohZFIJs3n38XzmIpZnhmcXKqn10AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=VN2vkeQH;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C749606A32C
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 04:06:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C749606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=VN2vkeQH
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso989912a91.0
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 20:06:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797134807; x=1797739607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bKh9/Q1fIUNq6hudfLSJ+Be7m3UStKnPs+CYMxrTxf8=;
        b=VN2vkeQHaR2mD9voTzqa1c6ryhdB4DL9Fns8le76geQFE27B6LFQY8ylP8mAXXBuUU
         DoKKVX6Ua1LLkFCOgpp5NlSCkEFNiaNXxNx8Xq5E2epGzfLUWA0CokLSs2TAkw3Scj7e
         4wXb1nfUZh0uIG+f/OYLTm8j+Xe4E1suPJ6j4OQWWaGUgVxOr9S8q1gaiHKXfgRZ0Onz
         cnOcc8He3Os2M7DkSA5xpAtujBoUWuWhbswHoU0yN4Pz0IoiiyJ2CUb74z30e+RPuZx+
         QBgLeKWRwja6Rhg87rtCEIL/g/wemHjJANJXo2OAEKS8q9a1XyQXrg6Gkh01asvJmwK0
         VhpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797134807; x=1797739607;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bKh9/Q1fIUNq6hudfLSJ+Be7m3UStKnPs+CYMxrTxf8=;
        b=avzdsbPfkJR5ADiZ2I2qjEfFRazjUNtBA0HxFb+x8IO906axH+3aV8QXpPpeRWrscC
         MIHGBMQqdOahVN7LTZnnfnKOKH7VPCIZaTJtdPhFEUm/wUnifST/BWxHi0YUx11314Be
         dZjm0OpiMD7Cv48M+lANdAo9UVHco5kwJqbD3/+seNLg8zRumdJVkQlbXO8HJ3MkRYc9
         +4qYi+CoSut+6UjsCtEb2dplBfYiiL66TA5pzm2QEWISRmQdPjZ+7QUxSr3UAtIkT6Ik
         jRy5hIqfeYJLsHFHgBib8Tk1t65zzvU81o6N8je63ew0R/gFjD70dV61LVmJ27ZckyV7
         6A3g==
X-Forwarded-Encrypted: i=1; AL+hErHFeV35xYfSl6dZO3ezLcAnH20UfAmgEDufrsg3MssgmyYAd1CaaeMngHry5odsWIpJDoZhh26BhP8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcclOCIXnwx8YINFwsNAgnceJ8kGBEDm3mg27POLV5eAgv0f/q
	sgDmmCBU9sj/+0tCPwHmF6df5ds12dC6IEsKM6PdbBd9KR/Wv1BHHNPJI8caB9LkqMI=
X-Gm-Gg: AZFdTZd53x4aTvyZk6OldtyVX+z4P8ukCdWT21LaR+Srd+3XzXTEzj2QEXszbZXlvGq
	s2eXOEnzNHrZBs3X2WSw0mDLrhRZNaFdv3zGUOC9LuRNCED6mEJw4HDl12aStnIevXEHZiKB6t7
	he9d7DRLejlNFVAt7oNG4TXlNj1Y4wlZV/mnnBpjQg0JTfGmj233re4tes57/we3xs9p+hr18xG
	tQrs7cemga7RuHzl2gvlWcGr/nNeeBkIwg42uiaihuRxiTxY4bCf3RIqREB1ibEXLS4QQVp0Zoy
	jxggzO/lotlBf43f/TKYUyLQtrESBUIW7af/PpOyBdrj0TVgA4e//1Wc1zLg9VCrb8rjArQGJQT
	TXby32+jREvm66Aswf2yeFeQhI1nYZan09y/fnYZI0rKWesNTdEPhY+u6DKBgEO24VxA8szp7xj
	V/3/uvfKh9SfsL4883mVc5OSZZdP/oN1XGEx8jxSD+t8MNuSXesJAA4nDfoYb9Pf2V9wGlyOSyY
	WUglvoMAgNefqBYXKTJRZ56eMbDXGucViV5jtTWDINzyJ1kbefTNPtq4+xAKr6+sXvubBu3WpRU
	tgHaTWWYuKnZp/MCiSehLOO+45OV2NqU56+uykmluGSSABigYxdQzL82/B9k
X-Received: by 2002:a17:90b:4f81:b0:3b8:4e7c:ad7c with SMTP id 98e67ed59e1d1-3b8e9fd50c7mr1503833a91.33.1797134806789;
        Sat, 12 Dec 2026 20:06:46 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:bc00:ad4b:597b:c231:2a99])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71e28sm11525615ad.53.2026.12.12.20.06.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 20:06:46 -0800 (PST)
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
Subject: [PATCH 2/3] Documentation/arch/powerpc: drop the vmemmap_dedup.rst document
Date: Sun, 13 Dec 2026 12:05:57 +0800
Message-ID: <20261213040601.93822-3-songmuchun@bytedance.com>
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

PowerPC now uses the generic vmemmap optimization interface, so its
architecture-specific document is redundant. Remove it.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 Documentation/arch/powerpc/index.rst         |  1 -
 Documentation/arch/powerpc/vmemmap_dedup.rst | 47 --------------------
 Documentation/mm/vmemmap_dedup.rst           |  1 -
 3 files changed, 49 deletions(-)
 delete mode 100644 Documentation/arch/powerpc/vmemmap_dedup.rst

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

