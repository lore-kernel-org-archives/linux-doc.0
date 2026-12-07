Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657774;
	b=Sm0tyOH1uVXLkrpWSOOryhk/Sd2YpyJViEu3DfdnNPG6v/oX1y/Kcurc53XHCyM5o78k
	 29U9CDo2UNDbLdiBbqTxwygR8CN7agHkGXJPYVo1qODwTxkhp3l16NOt4uy71tuHeR5+u
	 x3C2Q8ufCIO7qrXC3fTuifMSXjyaNjxoHDMU6ogFhJg9skK0XNQzRa1espfrWMXAMiSiV
	 SeuBJQM0m/+6UBP4A9FrO73lySIOqXex5+i4qYuYAhD3rhCDae0J0tIztC7DCHa7e43qN
	 YOOb/t4oU5MmWAA1gZX4YiAwKQmXPPq7n5tD6e/klkREGWD9AuHwqj9vKn4O7zXQFsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=fJQ3ja8X7GUkbxhVaAE5IfeM7V3hWmrj0Bg01xuHrt8=;
	b=tJOboXX9uAAsszAzkc9IkxT4lnQZhHLEVNKXxEAd8qm3TOU96Ut2kUyp5RMHtCUcXiki
	 zXW301nSKnb++Wcvm1K8hpNF0Xp+r/OlOLnIm+mmJEEwMF+5CXydN+DnTPl+RFvPoFoO2
	 P+2o7oeC5K/ExLQDCCbI3zhmDShzCY7qhmNvjZiMaVfNBRfaFIlkTL99P6qE3oCTQ+S1i
	 GTS1oD8RZoMDYY2Wk9IJUCO60G7DWYrMFZb7LVWURvL5nByHrSYdvfgjNppN2bVkMAyg+
	 ELE5qkxp78avjDGXtfKHOIIiekZOJ5iakk42y0S8a/pEZ3df/T+I+8wEUwi3GUeRBqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lists.scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b="m/Z/aG++";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B16B1606A680
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 15:36:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B16B1606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lists.scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=m/Z/aG++
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4aa5833c263so2606903f8f.2
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 07:36:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796657771; x=1797262571; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fJQ3ja8X7GUkbxhVaAE5IfeM7V3hWmrj0Bg01xuHrt8=;
        b=m/Z/aG++pI+ZCRc1P+70SwXlvN+CYiPXJsiCb8EmLory5ld63HnvEuYIfOysqzQYNC
         OMJGyvCfs65166i4TEHxEzpx9//AfdbBcDWqLOcE+oQeL7g1ZY9uxaRwMgXC/ldAuLD4
         +RzFAaLCEYlVtViTSX98n2l4Q2eYaeYn5am9gR9tn4QsTNrSJY4Ymy7xdKMQBzhgDFm7
         RlMSQ+E6K5pZrUkCAk6RZo++nwq4m438EQk76BvywnUPZ7lo3jw8vg2fyLybsc+sgEWI
         VcusmwvEgHNQt7gWsjaNO53xuVLaIwMnHnQ+C8zgZ2i665oopGyoMJWY8LNs5EhNmXhX
         Q4hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657771; x=1797262571;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fJQ3ja8X7GUkbxhVaAE5IfeM7V3hWmrj0Bg01xuHrt8=;
        b=QA+wST60/h94vi3OWYRDD47ZHG6YAa5y1RaZ9rONZfr79rXbgZuJRYIaxal5v6Qc+8
         4MxnXMIkvetH3RAigyUt5TP8AvElhnlJB8nrAsyAQt0h3mRgCJluQrv8sBNOb91vDDi3
         Iym8CWaxRtRblI9KBmZh2FyR4RZdkYi0M6Cmd4z/jieHrrsSy5CEI6t4jHY12KUKrd0H
         yR25o34r1plpNBj2/4+H9ZxXwdrogvBTeuMuGVpNRUN71Z/FVKd1/Pfi6ZcczwDrFn57
         riOB06RlNHcHyRPYBwRW0XAMnleMqI2hCi+coVvGlvenDu1a2+5844szV7kVXJoWxjq6
         BZsQ==
X-Forwarded-Encrypted: i=1; AL+hErE1pz++xNOUYhXrf577Wsj4hwhO9hjlxD29vxZ/3jpHuCj3vYKROxpdNJHm3rZ97hnZ7jt4twPQ87Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9s3AWQdyl4sUD6xPC3wGil4EHNzPwjEBKOMdLEhkTkLacoDbi
	SsIIKLl029uvjDCUwNJZUNACfqqnyrjsG1PuQ+dnrozrcqjfgjYJpISRKv24dlnk0bk=
X-Gm-Gg: AZFdTZcx9U0tJAUTgLnGqssn+7nwLlbc+9H803cBa3cSFo0Xddu2MPqOv16ikA3Pcbr
	mnSBT2/45fDLFVjcaZPVpROEMKnefikuVk7ouLOgcu2+64oflVY+Yhmh/tK9Gan4xa0gDgPisjQ
	RsZnzfNs2A5dVQiELWxu6alHsweD5BuzT8gB3JHFkFEu0mJJpKgRFSZmSRwafYU+o9FHqkpcQx7
	suqOc28iyDybWxotq+3EGP77HO6u0D5NeH8hnuZ1MH4OmxXVCFaqcc1jbdkF/PW7GgFY/CaGl/d
	rvQGRZirTJyZ42gBLku1YpkJFcvA8Jr+WmZAiJnNZg6FwbZqb3nI2wI+nc/4DhsqbIpVKIpQwvo
	i9TsGUz7Fvws1bY/AKG92irZSYWWPVUF6DhIERWK+ywqLXv1thgWgHF8YAomCLU3//qa9BezA4a
	oSMwR0E6qAc8zxkrZB8+Cw1401rVitXNr2a3SChqEQpsbDWKZIQ6kWlUvR+zeYncsGcqEoNEW+E
	ik8ZKSADcNIpOlUGWr0LWcMVNGxyQbpKRNrmobd3pE3Wqpes+4MFuaFZXZAzoy6Vsy35RTKEkSX
	GDTV50951afIhbMZlGA6r739tittQX/E0RY1ZiT4JWzYxqO9IIE9x3mOuySmBDNB
X-Received: by 2002:a05:600c:1d15:b0:4bb:875b:3d91 with SMTP id 5b1f17b1804b1-4bbeb8d0a28mr228434075e9.30.1796657771093;
        Mon, 07 Dec 2026 07:36:11 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac6:3a92:194b::285:8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17ee1fbsm127814355e9.4.2026.12.07.07.36.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:36:10 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
Subject: [PATCH v2 0/2] kho: allow disabling at runtime
Date: Mon, 07 Dec 2026 17:35:50 +0200
Message-Id: <20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf+1AHEUhVyldpGbUoW0siRVBv
 LvgO8A7UDSbFng6kHWzYkuCJ6kIwxzSpGwRniBOulpcz+954fxPq32Vo5Xw+ijX0gZtmhA716M
 i/LKOtt/r43meF2LQQwVlAAAA
X-Change-ID: 20261207-kho-runtime-disable-124ae33ad607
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796657768; l=1853;
 i=avi@scylladb.com; s=20261207; h=from:subject:message-id;
 bh=Xm4TQ0wNqxpkn0hjXsejxaPEVdJONCZ9yY6DuEdTOBo=;
 b=QyPt1PGZOoDFXa70If/JEbKQ8ONT+W8CxJxMKS4HS5shW6D8ZdEuHy+VKEefrcoPYwhuu/2At
 ZnY9vPQD00MAMAhvXH/5YH2YzgeIaHerT/LkwLFloQ4gv37Xx0f95gp
X-Developer-Key: i=avi@scylladb.com; a=ed25519;
 pk=2K+yhJKeAwIimoqtYsyAFF0oL6AXRvX+aWeqM6IjA8g=

KHO requires a bunch of memory to be migrateable. This conflicts with
applications that preallocate and mlock the majority of system memory;
they may start, but any reserve they leave for the kernel will be
shared with this reserved movable memory, and OOM will not be far away.

Since distributions are moving to default KHO to enabled, add a way
to back off without resorting to a lengthy system restart.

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
      mm/page_alloc: add release_cma_pageblocks()
      kho: allow disabling KHO at runtime

 Documentation/ABI/testing/sysfs-kernel-kho      |  13 +++
 Documentation/admin-guide/kernel-parameters.txt |   2 +
 MAINTAINERS                                     |   1 +
 kernel/liveupdate/kexec_handover.c              | 144 +++++++++++++++++++++++-
 kernel/liveupdate/kexec_handover_debugfs.c      |   8 +-
 mm/memory_hotplug.c                             |   9 +-
 mm/mm_init.h                                    |   1 +
 mm/page_alloc.c                                 |  85 ++++++++++++++
 8 files changed, 254 insertions(+), 9 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261207-kho-runtime-disable-124ae33ad607

Best regards,
-- 
Avi Kivity <avi@scylladb.com>

