Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797152062;
	b=4LnjE2BxEzHVrEvD4VdES7776WIbRfV8wGFAxpWdjevH5wHuONUcT7YXIdpz24P7Sh2b
	 9Bo2ND7jEc4oK3Gu1tIjYdCT62W0G4zHp6b1WXNRP5ZDb20LVkdwJiKluJdcdYOYZ0moB
	 A/9VXuDV+11LjjCMTLqZ+vTDVNY4MXdzo4qIHJ0cKvDhDPDJk/Y8Gng8dbi4OhWOrPD2k
	 Q56bGW81TSThUvhTwnzkojEyQjAyqeHI1HdlbEN9acqNS/aDop8iBDdsnD8Riyw/rOM2e
	 Qp4+scSTaHpkpvVdws545u0vlT4pmA9GT3vWfKZuijbJPzs8BpXYYBf2dIBu5OkJtGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797152062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=woWQt3bUEWLWr7MwOrQiNaJrNbeARUecINUFe5Bd5KA=;
	b=cqXRdmg1Q/56bI61qPms7yNTYA9e0wCTaYF8FF+l+POhtMT9tdGX1mEXnAR7vPcLNyGQ
	 so2B6GIFHEgkoRKANGAu2d3LK3w20YBVY0TxGN9S0mlCxDvfZEweFR5BaqHphZfC5uTeg
	 v+KSLDt0ziYiE/NE3D7MKr4P8lpbzZhLlco6yfBh6PcAIhopBUlVX+yLbejmtLoHwuUYm
	 10NZ6kTrNElLBCeJDK281WamzR0JiNBSkxhsQ6JUdxRV9aOiqg5uk6WrXz5SZAeGBR78r
	 h/BT224Ps8fMGi9GyP1etYGGl2DbBwyW7nGcIj9E5GNJoX/4jdqTHPc1ygW9QTdS8OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b="Ee4/k/y9";
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9177F606A31D
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 08:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9177F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Ee4/k/y9
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so1081977a12.1
        for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 00:54:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797152061; x=1797756861; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=woWQt3bUEWLWr7MwOrQiNaJrNbeARUecINUFe5Bd5KA=;
        b=Ee4/k/y9KzzAEGie80d0T6TkKAnrbeB2Wylk9TL5/XshPVL1ZlpkoAyicesnzCEgD1
         JNeWbSGA11oTa6NjG3RY50Hmenagk3TNPPmMwLJPyUzoPAwdjIqZyyiSrSqJI2312MTk
         uxU/zSdvjwfCiGzCGFcp5c52cDb8bpAWwtabzlP3g3xhsYUzuFBrDtSVamXUTKTLlJnJ
         iAf1umYY75nQN1962HC3ZgYgcRqQaDIZ1GOWQ2YDRCe25XlPAUPYqRXOJ6S785PKWKtE
         MS4VZ1BtLBnerDYAhGcwTxjvz+qnVmLongYxLOCK82P5G1zf+x6Iwq1yECHiXujf60SH
         iXpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797152061; x=1797756861;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=woWQt3bUEWLWr7MwOrQiNaJrNbeARUecINUFe5Bd5KA=;
        b=UexdpIjEAwiTymc34L9Wd2z1RbzCewSVpLAHsYRE3azAhAOqj4KpeeFIaXl592uBuW
         gKVcw4ThLkv6ODCGjmyXQiPY1vtkt/0HzNK165Xou/mbJLeuE0lZ0166arGZRLRu+5qK
         SkmENoTL0WoEJLtPm20x8pUNo9n+FfFKbsJMgUiMO3ElImmFSEgSXdqogndyemHlycHg
         Ss0NQFoAphg00Tee9bAEKBfF2Znj1VjL+uPdPfsbQyw4JyIn4vykq/Pzsy76UFeUx7mO
         RmYHBpJvBfZ7QFJXEIVGGHUPjemli9aa2X1mdMhL4jjXrsM+kIPJLz9YpOH8e+Wa9tYT
         p30g==
X-Forwarded-Encrypted: i=1; AL+hErGy2yzqfliIYnMECom+9KSsHmr27ygg3u36o0a4A0EbBEBhn4/RBuZWYYTrqDpJx6EjskXkb5mKess=@vger.kernel.org
X-Gm-Message-State: APuU4Z8NM4O2e1InN+phW5nPQEv8umh7lradT0aiyAxyBQJYJaXHtEuY
	drUKu8K6QOEbbYQJZKICWxnY5az2Ula6rWWYh8unvVijhjtQ2Ob/KxKf2Soel6D3UnY=
X-Gm-Gg: AZFdTZcBtEr2gNM0iu5aA36EUheAUiPmtDAqavgAErtgzUN2DDewKwNEfhrya2tt3em
	ORYEEyewK6TSj4YbXXW1A6SWEVsY458LXbmfCtSDqnNd1GbZFMXydCm/9HCb1YKU1khqbkzNbpi
	+ffan+Pi+97D/d6fb9F3aUJ26HUPNKUg+TPYSgLXzZD5MwMbhcFd5ha9MRIJYwICP7bZpKbm0bQ
	d7qFq0jmzLo0dH4X199oWYHxnlWUxBWgVwBZfbJ4GuRTugjmKWHhjnddWSMG5dz3lfK1SpjQGys
	BKvgQqfiQVveDszWx1kt8imrsP+T2yrVoGLZYW6NnFGGvfdRcPgQVqmaL70G6FIzvBk3uchlDFH
	CWV5oeeRzguVsQpKD/w6CgdJmO9SOHi+kEoyI4oFP/VrbkW7OILHdNapieba7PyDONow2Z6x4XH
	N32EJSV17CJFJEd1UqZORtM7ysIZrpRWwKafr4R4XKmiJzfgJGOXFyFuUM1PCVBhBFR0Z0KIQiH
	NTgcW4wgWipV46C1BgGh+EsO5Ufih0mSbOmezgpAKGDkz/t5Hpk364OQFHXdzgU0EdcXwZ4I8Fk
	2dbbG57smydaofYsolJCfHvl9dDpVRnbyAfT60tIgKLEu2DSmuRFIig8oaElHA==
X-Received: by 2002:a05:6a20:4311:b0:41b:5e47:874 with SMTP id adf61e73a8af0-42340c2a047mr2735959637.15.1797152060859;
        Sun, 13 Dec 2026 00:54:20 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:bc00:ad4b:597b:c231:2a99])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbc0064csm704374a12.28.2026.12.13.00.54.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 00:54:20 -0800 (PST)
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
Subject: [PATCH v2 0/3] mm: Vmemmap optimization documentation updates
Date: Sun, 13 Dec 2026 16:53:58 +0800
Message-ID: <20261213085404.18807-1-songmuchun@bytedance.com>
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
uses the generic interface, and replaces vmemmap_dedup.rst with a generic
vmemmap optimization document. The new document covers the HVO design,
the section-based and folio-based interfaces, their locking and TLB-flush
rules, and the architecture and hardware requirements for enabling HVO.
The interfaces and helpers are also documented with kernel-doc comments
included through a reference section.

No functional change.

v2:
- Collect Reviewed-by from Qi Zheng for patch 1
- Drop the stale powerpc/vmemmap_dedup redirect entry from
  Documentation/.renames.txt (suggested by Sashiko)
- Rewrite the locking and deferred TLB flush rules for pteify,
  optimize, and restore separately (suggested by Sashiko)
- Drop the stale vm/vmemmap_dedup redirect entry from
  Documentation/.renames.txt
- Introduce the vmemmap concept in the introduction, reference
  memory-model.rst, and state that the optimization applies only to the
  sparse vmemmap
- Add kernel-doc comments and a reference section for the vmemmap
  optimization interfaces

v1: https://lore.kernel.org/20261213040601.93822-1-songmuchun@bytedance.com/

Muchun Song (3):
  mm/vmemmap-optimization: redefine HVO as Hugepage Vmemmap Optimization
  Documentation/arch/powerpc: drop the vmemmap_dedup.rst document
  Documentation/mm: generalize vmemmap optimization documentation

 Documentation/.renames.txt                    |   2 -
 .../admin-guide/kernel-parameters.txt         |   2 +-
 Documentation/admin-guide/mm/hugetlbpage.rst  |   4 +-
 .../admin-guide/mm/memory-hotplug.rst         |   2 +-
 Documentation/admin-guide/sysctl/vm.rst       |   3 +-
 Documentation/arch/powerpc/index.rst          |   1 -
 Documentation/arch/powerpc/vmemmap_dedup.rst  |  47 ---
 Documentation/mm/index.rst                    |   2 +-
 Documentation/mm/vmemmap-optimization.rst     | 268 ++++++++++++++++++
 Documentation/mm/vmemmap_dedup.rst            | 207 --------------
 MAINTAINERS                                   |   2 +-
 fs/Kconfig                                    |   9 +-
 include/linux/vmemmap-optimization.h          |  33 ++-
 mm/Kconfig                                    |   2 +-
 mm/hugetlb_vmemmap.c                          |   4 +-
 mm/hugetlb_vmemmap.h                          |   2 +-
 mm/vmemmap-optimization.c                     |  22 +-
 17 files changed, 336 insertions(+), 276 deletions(-)
 delete mode 100644 Documentation/arch/powerpc/vmemmap_dedup.rst
 create mode 100644 Documentation/mm/vmemmap-optimization.rst
 delete mode 100644 Documentation/mm/vmemmap_dedup.rst


base-commit: 1bfff9916632e78274678a161cd701e73af2957a
-- 
2.54.0

