Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797134798;
	b=BD5hGPG6JJQDwq2ld14xlciSp0cG9cr2P8KM1Di9ggGGZyJ5WyMVVSIYr47FMwEzo0FA
	 xeuA/DzfS3y68gv1KDpPvMtjGMCep/iGlSVlFzpnrmLgl+kO3CuSU3mZ5woEHf2o/++pJ
	 64aff3hZB+Gjx8YTIUnxuzay99K7wnJWr1TBrKUKFn1kBMTucGVpIth+nHuOQYsDsr3zA
	 ZzgIYW1IgTDPQkPMVla30vrWUTTqJGXHN/VahDky0OzKs0Swa7CuhVFto2Tw7Upqd3FOv
	 3JGqtiZmOq+X0dMzCNmB8xJcnsqZHv9chj0paqX4/EVIiR1JnCVJZD/IR9dHvwU09bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797134798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zjWvk8E4MRQ6maJBtOjs5R14jcGbFDgPCYWVt4xiBp8=;
	b=WHr4IRRBsYfyIV/sbmiSobIgx9ms0NOqenjVVAZiFeTEdYpJnb9aWmWDL3NSlU4bgd7Z
	 l3KSdlnSj9PLXIKNKWRSLXqxlYB72VfaZPkrTOQSlDJxDb07R0hfb75hh8PgE919jrYV8
	 Vf5jk29HdSJ56gvJj0khWEDnmTTtBmPPgqz7HRfklQS1Smt9pr4TZnSfkkyh83UV7cMfe
	 3xFyz0U8GA3U3Qocs47gLRYx/R8Ux6TMzrPdw2Lu55TKIbwvlxI/k6i9ljkPfOyBYzml7
	 /WqRI7sdii8/0rQz10ZXM2AmM6WNEUp+9MRWEZa2r6V0FwhCmqENVMZym+wPDcaHlYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=CJMRGy9W;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC97D606A327
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 04:06:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC97D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=CJMRGy9W
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f02f04a426so19067595ad.1
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 20:06:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797134797; x=1797739597; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zjWvk8E4MRQ6maJBtOjs5R14jcGbFDgPCYWVt4xiBp8=;
        b=CJMRGy9Wa/8BsYeJG0cgZT41OWDXlWIndvStZazuTHO1N/BE0pidwybQPVaIL64hw2
         3f9EtCr57uQC3GYrgXQn4u74GMLqfEU8/rayNUVsKshTL/U2VOJrZFKfICB1e9Vqzg5y
         y4CVGeY7ypToDmaA7r3T3xmOxXGJDtQq2F4EAPHWtNNexRQ3x4PBrKqVwQFExHmg96tR
         0AJvSy3AIwv3YrekK86t6vCqeoysRicw42Mj9qsGookpyZnr/UqjRYIqvHUbFDHAgFSg
         0LA2/PrLM+OU+7hwBpF85B5fc6VTcFmsViiGDRW1EBwL0ITVaSCCvZYGdOMl61OznpAC
         yW8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797134797; x=1797739597;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zjWvk8E4MRQ6maJBtOjs5R14jcGbFDgPCYWVt4xiBp8=;
        b=CrHA6HGXxvmzc2Q6yAOAF4NeS/7C2fvPuhTRWISBOdwg8nIN4XYqAZ0m1ZZP9BxU6r
         iL12w5n4LhjkfnQqDG05v4J4hoMjOmIk1TTu0dp8s+iSjaU290Fezy1TEV5zs5V7UrbB
         q/97uu9tHkXgA+WwKncVJJYFhJh+VR4MsfS7MDl6NgKw2oewGc9t4VrrRCfVvOHvtJse
         nkmFA8C0y3S5xnHE0p4sLOCyrWLrC9zWotqo7tAfzhV8G6q3le9ktauoDo4M9u55Neuz
         LfNsw6gVojLDmMkghbS1esiuJxT9fz3ppmsdE2kt4b2V5tW+8X4J5bTnSs8e/nrsLT9w
         /TbA==
X-Forwarded-Encrypted: i=1; AL+hErHOXZYWwXwMWHg0PSrICKfWf1oR+gSNyaMvcwZNl5pHDvOCC9/gGAOx6eLiCNhf420V+z/R6HUmgTQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uESeMA3wy6zCBwEZFKkbJKTtmeoMTYs6P7CvQ4lgyGEXljcV69c
	gjn+w9equU3liZEp3pnyqM95nqe+opVG7BekfqvWJOUqE7NMWlO5nrcOGm0ee6C0OMg=
X-Gm-Gg: AZFdTZera5XpLQyt9dKlA3mppa1WUd0RBU6B/P+dPgcDnkVBOdyNUs8qsc4hsEwz7qy
	KVQwaFkbNgay/u35TQsblvFKbQjb3DYr6q4u4789oFLYnmi1err/Ge+B/KLYcPbprXw4MIfCwwq
	WzGbTuHcDCkk2EmSnJ/XA12G7CHpcWTkcOmWFok5GengNO5GMEGStSR3I8ncW8tM4bugskB8Rfm
	LXaezbDGkK2LcpnvOLC89Q+Tv1eLMLjLzyWpOrltXoJ6srtljMdlzYM9kJE9mgsqyyJmltvQu2Z
	n0jtGMEMiS1qRYtzuM5tx/Dl3V/UC77XrY3ZM1AUH5njsSV/FRVAaAJnDlIZLmF+loVA9GEMauw
	MnLmCb/7YRdhxI5DWce6l+ZzKZmVEXqsdEooT/9Z+Sp7pcnymF0WzVwiiz48jPi7C/JqJSUJpeA
	MfnRg3O1rMjpo08lHwubPb7evUxqdjvHBGwFygq+s3c/bapSCyzuj0txJfmzqjczRZi6PRx4OwM
	1R7m2rRYmYzLiI0ai+oOd6cF7ynsG7SX8E9olzKRvYuEcNMlLMaomWqNfGLk0QPq+Dw4q5ZKsIu
	+h286S77PkwAX5chg6I4s4brmqupaOTCxantpDqH22Mt0VIM7Y5Y2KvWEZWE
X-Received: by 2002:a17:903:1a8e:b0:2f0:6b8c:deac with SMTP id d9443c01a7336-2f49f38af5cmr26367145ad.4.1797134796850;
        Sat, 12 Dec 2026 20:06:36 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:bc00:ad4b:597b:c231:2a99])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71e28sm11525615ad.53.2026.12.12.20.06.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 20:06:36 -0800 (PST)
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
Subject: [PATCH 0/3] mm: Vmemmap optimization documentation updates
Date: Sun, 13 Dec 2026 12:05:55 +0800
Message-ID: <20261213040601.93822-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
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

This series updates the vmemmap optimization documentation to match the
current design. HVO no longer refers only to HugeTLB vmemmap optimization:
the same optimization is now used for large compound pages in general,
including device DAX, so the existing HugeTLB-focused terminology and
description are too narrow.

The series first redefines HVO as Hugepage Vmemmap Optimization and
updates the generic documentation, Kconfig text, and comments. It then
drops the powerpc-specific vmemmap_dedup.rst document, since PowerPC now
uses the generic interface, and replaces
Documentation/mm/vmemmap_dedup.rst with a generic vmemmap optimization
document. The new document covers the HVO design, the section-based and
folio-based interfaces, and the architecture and hardware requirements
for enabling HVO.

No functional change.

Muchun Song (3):
  mm/vmemmap-optimization: redefine HVO as Hugepage Vmemmap Optimization
  Documentation/arch/powerpc: drop the vmemmap_dedup.rst document
  Documentation/mm: generalize vmemmap optimization documentation

 .../admin-guide/kernel-parameters.txt         |   2 +-
 Documentation/admin-guide/mm/hugetlbpage.rst  |   4 +-
 .../admin-guide/mm/memory-hotplug.rst         |   2 +-
 Documentation/admin-guide/sysctl/vm.rst       |   3 +-
 Documentation/arch/powerpc/index.rst          |   1 -
 Documentation/arch/powerpc/vmemmap_dedup.rst  |  47 ----
 Documentation/mm/index.rst                    |   2 +-
 Documentation/mm/vmemmap-optimization.rst     | 249 ++++++++++++++++++
 Documentation/mm/vmemmap_dedup.rst            | 207 ---------------
 MAINTAINERS                                   |   2 +-
 fs/Kconfig                                    |   9 +-
 mm/Kconfig                                    |   2 +-
 mm/hugetlb_vmemmap.c                          |   4 +-
 mm/hugetlb_vmemmap.h                          |   2 +-
 mm/vmemmap-optimization.c                     |   2 +-
 15 files changed, 267 insertions(+), 271 deletions(-)
 delete mode 100644 Documentation/arch/powerpc/vmemmap_dedup.rst
 create mode 100644 Documentation/mm/vmemmap-optimization.rst
 delete mode 100644 Documentation/mm/vmemmap_dedup.rst


base-commit: 1bfff9916632e78274678a161cd701e73af2957a
-- 
2.54.0

