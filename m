Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905361;
	b=a8rAWmWOdq0D69cMypp3Jfv2x+Bt4MxjnDaBlFiZlqN3jb43roAo8q9bdKVELFkRhwLx
	 Zp3TS//8dJM7hCtDiHz1Bas8j/rlPXLIhm2IQf5WyGC8xv5tBULUBn84u6BC73oBEVCzY
	 zOWbeDQX8UfEPpyOSK13izwgxwPa+ycazgY/3M4oBozrujA6nJeSmhUQOALjFOhhv+dIT
	 3WoPyNiEYCWnlQ1fgxS5GJgcU+NMuNWGk15kW3DKQdA3TpJcEU/x6prVXn1W08oqz29xr
	 9JwVq2KOQUNbluABVXnoPWK4Qd3jDXHRapoJJKLppvxAvwkR7RwEuwcKkRxcI/XBkDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=syCw66TRWGjhx8S6eplwqzU7OMVJZDY2EqKcHH7GdnA=;
	b=JA+SQzCzqZkvR3Hwi5hlYyCUH7gYcOF87iXdXO+1WzPUte7k45Du7qiQ5w47grN+MVZb
	 6fQ66idoMBPy9S4LTDovgfNENHqs/1ysAxRp+xCiwPJAHv4hYA7pGmKzrsmrhwpmMxIUo
	 5qAiP/MySIl5FRBEPRlpw2HTzjIw3y7WWtaPUvIrd30ZCQNc8A7lM9euoRId4CBif3E/f
	 WDxSlN5iiHRttRhky7KCvtrA/kzVLOUiXfszV4iIYVXe+ScsYQPcVCv1uxKw1K8z4MrX+
	 YB8DKTDBa53FSZyZStA2OOisq8J7HROA9xdv/FDgyZ1v/LcIyTHXsjA5mC11sa79MpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lists.scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=m2U7OxqT;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92F4C606A32E
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 12:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92F4C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lists.scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=m2U7OxqT
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso7824055e9.0
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 04:22:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796905359; x=1797510159; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=syCw66TRWGjhx8S6eplwqzU7OMVJZDY2EqKcHH7GdnA=;
        b=m2U7OxqTdlWdHeBVscj8E2iqQU11mHlxKLJmsm3fc3TtqDsf4u8J1Jq+HN89NLbsDM
         6uuKBA7Gov3hJZgaIakjAYlBRIrB7P6YfuUpNmrNV1Kj0ijgi23Bp7N332DRTXaUe1s1
         fwrWJLTGKRLttO98JKA7tlOyXlu6Xkw77breJqxafeuzAT04j5MBLfViRM4MYDF/rnxd
         jG87O0PzEotpnjp3J1oR1qYEWzopDvwnZWGVkW28rsUq+El1r94MTBU/p0roco5B+FDx
         gQafpIYwFDqhWeqymmXIADV/rJuxqrDY2l1/sWbUZhcBSJpunmtExhN9zkF3wokJLAUJ
         TY3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905359; x=1797510159;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=syCw66TRWGjhx8S6eplwqzU7OMVJZDY2EqKcHH7GdnA=;
        b=NnzeokchL5y3lWITYdt6t0FINJLAoD8fvOw9wyUYAZJ5Rp+IEASsQgrUNOst8eyz5t
         gOo21sR0qI+t48JvY5AclrixeaERFCtSj99ddO1+AznWotI83H7eOHdIGNQZPuMGcUNs
         1UoYPIvbFMyhePGAmNgO/5KoICdlNuVVF7Kdvq5v4OQThEwJRHxvOSmHydg3H5tQ155r
         6UR/RJWuNoAtJCDM8A8eyDe+5PTZB1pSPGJa5l3r+5tzToikt8TEejZPkNR4xItSKlfW
         fnAu6DBR/a/WuySZhvgO4sS17V2/g9zDz4UnpYgXkZ5UbrAgu91aogQwUk7W4CG0E3L7
         G9VQ==
X-Forwarded-Encrypted: i=1; AL+hErFhmQUabCRcAHcUAyVtXgw2fyaLpLTlhgZiFH38dBbbeH1dQHfIQH8eHN1LE98f9n3e3V6DQ80G9to=@vger.kernel.org
X-Gm-Message-State: APuU4Z+FY3eiXMlMTexCmNfGZsd2SQk2IugP5G7jvsA3pBkcFEXXkr9m
	C4B2Wf/6EigzotNd0Cgab6Blgk7pt4Tl1K37M8nlfKYVg1waZiYzZWycnW4a2whyaCQ=
X-Gm-Gg: AZFdTZdwFZduHD4a1A3VOtiu1W33cRqrhPsg9COqIKc9CkcK0mJeu4oZnCjrxCb69VU
	eQU2hHxrigXhXtezLr+simES+jihHyRwVJNOgAQSvFyK3csxCS1BsZIBvizxMOkUxlS1uxN7Y4P
	IRqorhUGkUSGIkwruB/iIKiH86bp6ZfKILI4/2HXqVMgjDH5oRNm3KqKnhYaYRxaLdgxTLgqkbn
	2L+FoicOUf7u0f4voFAuzgpEKxkgyY3JixLs/qnA26fskaAdu+5+KjGKwNkeI2ZgpzFZGUZ+tYI
	vnhQLGC0UxpQop/uExjTka+u2/b/3k8A8Vq41w33iDRvdYldUKuubqvCrSiGSCTxBB40JU1IvBD
	ZaA3hvyOnqUdtqTDyTwQo1fZx/nQ357Hee6ONeIR136dwGk22Rsb6u4jvm4DHqG+zIN6qyQ/JfD
	rVvQQxVXElavdpTKn/CZUEaerk7wYCusWnuHjK1L8HLZfHZDNdUkdEoypaYesRuufIWL2tVyYy9
	ivDjplIukEeYTBv4FreSu02Uz8JKkq2lBvjBeiKq+5uTzvXJ7Zg7jXGe1Eqab8sl5gIij15zvQJ
	GIm9ONfpl4sQ/xSNQU/kOeqOTOXHen+uSshjUwGHSgkrDqiUxhNBYAWP7ojvRe8=
X-Received: by 2002:a05:600c:46d4:b0:4a2:526b:d40f with SMTP id 5b1f17b1804b1-4bc19d0b4fdmr49429695e9.0.1796905358881;
        Thu, 10 Dec 2026 04:22:38 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac6:3a92:194b::285:9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4551dasm60943505e9.1.2026.12.10.04.22.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:22:38 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
Subject: [PATCH v4 0/2] (no cover subject)
Date: Thu, 10 Dec 2026 14:22:26 +0200
Message-Id: <20261210-kho-runtime-disable-v4-0-1cd6fb99a347@scylladb.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/33NTQ6CMBBA4as0s2ZMf0iLrLyHcVHaURqBmhaJh
 HB3AytjjNu3+N4CmVKgDDVbINEUcogD1KwsGLjWDjfC4KFmILnUQnKD9zZieg5j6Al9yLbpCIU
 sLSllveYGCgaPRNfw2tXzpWDQhjzGNO+TSW71vzdJ5KidrwR3qjTanLKbu8765uBiDxs5qQ9G8
 N+MQo4VWcMb0RxLq7+YdV3fKp/ekAABAAA=
X-Change-ID: 20261207-kho-runtime-disable-124ae33ad607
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796905356; l=3734;
 i=avi@scylladb.com; s=20261207; h=from:subject:message-id;
 bh=N7wk7QurY4zneyZT0vv6a7gvnBSBpgcOxYOwBa0c1wY=;
 b=NFUnoDqhG7x6vxt8Z1FBFe8qbHJV6TsAMhjrbCejnaySgD4dNQUqzlINO8TYEUJ8gUt1Yoj51
 Mekp46of9DeCuTKlHlQUO+20HALBgSjrImngc2zvPwbes9pJdorxnKM
X-Developer-Key: i=avi@scylladb.com; a=ed25519;
 pk=2K+yhJKeAwIimoqtYsyAFF0oL6AXRvX+aWeqM6IjA8g=

Changes in v4:
- replace release_cma_pageblocks(), which took an arbitrary pfn range, with
  struct cma_pageblocks handles: the page allocator sets up the bootmem
  areas (cma_pageblocks_init_reserved(), or cma_pageblocks_claim() after a
  KHO boot), decides then which MAX_PAGE_ORDER chunks can be released, and
  undoes exactly that in cma_pageblocks_release() (David Hildenbrand)
- KHO no longer touches zone->cma_pages and totalcma_pages, nor looks for
  CMA areas inside bootmem
- retested in a VM with the same scenarios as v3
- Link to v3: https://lore.kernel.org/r/20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com

kho: allow disabling at runtime

KHO requires a bunch of memory to be migrateable. This conflicts with
applications that preallocate and mlock the majority of system memory;
they may start, but any reserve they leave for the kernel will be
shared with this reserved movable memory, and OOM will not be far away.

Since distributions are moving to default KHO to enabled, add a way
to back off without resorting to a lengthy system restart.

This series was developed with the help of an LLM coding assistant
(Claude Opus 5.5), which drafted code and changelogs, addressed the v2
review comments, and ran the VM tests described below.

Changes in v3:
- rebase on the liveupdate tree (Chris Down)
- release_cma_pageblocks(): return the number of pages converted
- kho_disable(): subtract the released pages from totalcma_pages (Chris Down)
- kho_disable(): allow disabling after a KHO boot; skip the MAX_PAGE_ORDER
  chunks of bootmem that intersect a CMA area (Chris Down)
- kho_disable(): serialize with a mutex held until the bootmem areas are
  released, and take it when reading the enabled attribute, so neither
  reports KHO disabled early; check kho_enable before taking the kexec
  lock (Sashiko)
- retested in a VM (2 NUMA nodes, DEBUG_VM, lockdep, DEBUG_PAGEALLOC):
  disabling on a regular boot and after a KHO kexec with a cma= area
  inside bootmem, concurrent writers and readers, -EBUSY with a loaded
  kexec image and with liveupdate=on; CmaTotal, zone cma and the CMA free
  counts stay consistent
- Link to v2: https://lore.kernel.org/r/20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com

Changes in v2:
- release_cma_pageblocks(): check each pageblock with pfn_to_online_page(),
  switch zone->lock when the zone changes, skip pageblocks that straddle
  zones, read page_group_by_mobility_disabled under mem_hotplug_lock,
  cond_resched() per chunk, WRITE_ONCE()/READ_ONCE() zone->cma_pages
- kho_disable(): refuse with -EOPNOTSUPP after a KHO boot; drop the kexec
  lock before releasing the bootmem areas
- debugfs: read kho_bootmem_cnt once
- add the missing Signed-off-by
- Link to v1: https://lore.kernel.org/linux-mm/20261206140340.169986-1-avi@lists.scylladb.com/

---
Avi Kivity (2):
      mm/page_alloc: add cma_pageblocks handles
      kho: allow disabling KHO at runtime

 Documentation/ABI/testing/sysfs-kernel-kho      |  12 ++
 Documentation/admin-guide/kernel-parameters.txt |   2 +
 MAINTAINERS                                     |   1 +
 kernel/liveupdate/kho_core.c                    | 208 +++++++++++++++++++-----
 kernel/liveupdate/kho_debugfs.c                 |   8 +-
 mm/memory_hotplug.c                             |   9 +-
 mm/mm_init.h                                    |   7 +
 mm/page_alloc.c                                 | 195 ++++++++++++++++++++++
 8 files changed, 399 insertions(+), 43 deletions(-)
---
base-commit: f527cc23a314f16773b2d1f75cd57ef08d1f2f24
change-id: 20261207-kho-runtime-disable-124ae33ad607

Best regards,
-- 
Avi Kivity <avi@scylladb.com>

