Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509017;
	b=fJUmo8TTdFqqCLeYY87JafdtrguISywX173sNebBwMg49BU4+GX584Rho1hX3o0p74/a
	 euoV57SMD56awr2aQ6vuzBhB9S2qIVDQe2pSSPD11/Ra6gDipwRrS57AAsZk2a6NtWFdA
	 iDdIPdkNWgHio3NcLWONX3r+ZEFpj95aGsIQYm8VUJ/Ruik5I28MKR/YhH/d4ge2u/CVL
	 51pkG20JHPEbK6p1teWnL7188uka7IwRQGoXmfFnw2hSGZpGuuukQMOT7ttSuZvy342BT
	 enjPyIYgD4/zgQmBLHQI1cg5MNzQ84uG2g2Tz1NWpialIkXcTgne6HeQwYivC72uIVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ugLKv//9rVZx567zfnbx353zzBJlb1YSaZ+Uz55k7FA=;
	b=CRNwR7VRopZ7JoDhFfiSi5AvEIDzQPzhBvvMAt8CFonVV+UIglidc5No8uwZ2f5pumq9
	 cgn1+hTImsDTEuODsc/Hlh1GnXkWVG15pgesjepZTgSg33LUnhqqZz1kZnzsnio9BWiZb
	 If/KNJgBVNgKgpv+tQFvPPubA+24vkXoHe/VU9U0q3sNJ+pdfJKUqvFxXUb3HHWNN4YUf
	 nPHGlOSLw8Zy2PKEk1CWOFkNfZmZT0pJuH5bjH9W0ddDEmkEpJmoldgRoovshMnqkP3+k
	 G95l03cfIw6Uvbff68Z6n4e5lee+461FfiviUlr+A5MQh1z772aH+fsY+ZtCFKCjl1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F5gLDdAg;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8436F606A329
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 12:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8436F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F5gLDdAg
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8ef47d9a135so47853b3a.1
        for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 04:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797509016; x=1798113816; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ugLKv//9rVZx567zfnbx353zzBJlb1YSaZ+Uz55k7FA=;
        b=F5gLDdAgogVoz35QyjggzrpAkPjXVoMgpGxh7f8PCACpBNNGAOCM5CXrYZfjWKKYMX
         hZH6De6+N2f4voG0cfrt0n4uQ0KtCdpSuc2ozfOG7K53Hk0Votclx+SYBux5m1AwK7iI
         V6dT0k79NPzi0Jk6Ge8CeFO9OjJl4K7QNkp3E9QrWFiIW9DpozeZIPTfQkD3lOQ6xrkJ
         B2RNPr4WaCxGe6VJj1v1N1YYCL5ZPNvfqd4lD2axYbuHueN25xZTCtV/MnEGk3PWNE4M
         a1qWR9Ph9m6ydJzMxVfc9UNi4zi5hYyxhiwuonbfGufOSsPkKkNXsS5URFn3v4tfm2oe
         qwew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509016; x=1798113816;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ugLKv//9rVZx567zfnbx353zzBJlb1YSaZ+Uz55k7FA=;
        b=RMr0RdR9QAIoKqGg3so8qJ3HL1Y9HRjsXgO5qsEZkmqdpOBmYu+e86XqPAZTMg47T+
         6bk2tBFkl+8kTgJQ+hCjTMYfb+q7RY7Kwcep9hiXOuehQhPozQcfBwqLAiyFRpocBJbt
         ehb9ta1xEW01/EJB5P6cu/AIs2gP+4sRbrBlavBqBixHNCj5JoAQJHi3sn8XXvOMxndh
         1ICQsSoD2X2AoYad+AIiovzoLCzZZPC3bZHcA7RxBZvuDRS5jmEtkKhGBcLZwAP1dM5x
         htXruI1egxXxffT8Pf3ya/xcWZ3WhjCXVK/OTl9yfEUNNWsTgauziJ/cRBOAUKNjGvfy
         v0sg==
X-Forwarded-Encrypted: i=1; AL+hErFoAjPm48IdIlz7CiyC2GYZZbE7fGLNjDobLW+tH+jR3VfWU89j66MA8tNe/WnzmImREepyeZUMxa0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHe9vEa740/vX9sg6lrxgCZ4gpXL5rqQ6Ue6CnO/nAdAXsc+V7m
	oTIAvlQJM8b+bxyJM1vp+vnZs2r+A6n6hqIow2xdiSYdplehm8ii6UnR
X-Gm-Gg: AZFdTZfyd/2EoMUgOr/dxNZSxQF6lw/JE3Y8Wr4vQrriI7SugLCwZgHzZCkwRoIwCPk
	CSgZC5gxX4IhX9TrDhP91GPf2gwMGw0SSsYOq+UABP4sLGdOEEMeLHy9kqniYmcpFQP2MNP5JCp
	Q4pivXOQdjVclpDOsh5IavpLOLO3LLMz5ePzKf6s6sBnZiGXFbqDg5OSSdrFr98OTMGKDfDA4AL
	Lp31tU1Glamav4mV4iZL7x8Lqa8wW/BLxLEM3dDMrqnuKgA/7/IRKk2D+8LoHdL1X2zSmQEwnYg
	wiPygsGi/YbMe15ZaiWW/bGaVU0k6oK/lG3uqYPPr22Bd+jCsN9Q6JSUpAw/4CixbOvKQzPHqNT
	Camlnp3ct8FtujN0zf1UkbGCgdV3FxaFJCwG/Y/nECtlr8x4B0Te97SeGGE7KjFEeiAO13N9xFZ
	SLPeN7t8jAednM+clhkzqkhLGjksK2n0kr5+h0CUXnNjPo+uy0QTvc5vtyeD5GXdRWvGh1fYHDj
	KKx2t5Yg/FUY5zDovNaanrwzgsCC9uuvHmRx8le3k6MiVjPwcsLaBHcC639iobPxk8rGuUeVSj+
	evbXbQg0057tzSHGtq2LTwq0YhXVs+z5hwkPbXHo3aA2KDZD5i3M/U2+RR/t4EyVs/MND8WCODI
	UcWA5SkZW
X-Received: by 2002:a17:90b:2243:b0:3a8:9db2:a59 with SMTP id 98e67ed59e1d1-3b96f3c0d6amr2228500a91.0.1797509015725;
        Thu, 17 Dec 2026 04:03:35 -0800 (PST)
Received: from mi-ThinkCentre-M760t.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm15400537a91.0.2026.12.17.04.03.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:03:35 -0800 (PST)
From: Chuanhua Han <hanchuanhua802@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Chuanhua Han <hanchuanhua@xiaomi.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Michal Hocko <mhocko@kernel.org>,
	Pedro Falcato <pfalcato@suse.de>,
	Jann Horn <jannh@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Matthew Wilcox <willy@infradead.org>,
	Yu Zhao <yuzhao@google.com>,
	Kalesh Singh <kaleshsingh@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Zicheng Wang <wangzicheng@honor.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 4/4] mm/mglru: update the docs for the per-VMA lock walk
Date: Thu, 17 Dec 2026 20:02:21 +0800
Message-Id: <20261217120221.4124777-5-hanchuanhua802@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
References: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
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

From: Chuanhua Han <hanchuanhua@xiaomi.com>

The aging walk no longer takes mmap_lock, and walks each VMA under
its per-VMA read lock instead.

Update the design doc, which says the walk calls walk_page_range()
with each mm_struct, and describe the VMA lock handoff. In the admin
guide, the page table walk no longer worsens mmap_lock contention,
but it can still delay a writer to the VMA it walks: say so instead.

Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
---
 Documentation/admin-guide/mm/multigen_lru.rst |  2 +-
 Documentation/mm/multigen_lru.rst             | 22 +++++++++++++------
 2 files changed, 16 insertions(+), 8 deletions(-)

diff --git a/Documentation/admin-guide/mm/multigen_lru.rst b/Documentation/admin-guide/mm/multigen_lru.rst
index e59621fb052f..c36e6de1a010 100644
--- a/Documentation/admin-guide/mm/multigen_lru.rst
+++ b/Documentation/admin-guide/mm/multigen_lru.rst
@@ -38,7 +38,7 @@ Values Components
 0x0001 The main switch for the multi-gen LRU.
 0x0002 Clearing the accessed bit in leaf page table entries in large
        batches, when MMU sets it (e.g., on x86). This behavior can
-       theoretically worsen lock contention (mmap_lock). If it is
+       delay a writer to the VMA being walked. If it is
        disabled, the multi-gen LRU will suffer a minor performance
        degradation for workloads that contiguously map hot pages,
        whose accessed bits can be otherwise cleared by fewer larger
diff --git a/Documentation/mm/multigen_lru.rst b/Documentation/mm/multigen_lru.rst
index b532ce961371..c0b3a8e36a4d 100644
--- a/Documentation/mm/multigen_lru.rst
+++ b/Documentation/mm/multigen_lru.rst
@@ -118,8 +118,8 @@ generation when it finds them accessed through page tables; the
 demotion of cold pages happens consequently when it increments
 ``max_seq``. The aging uses page table walks and rmap walks to find
 young PTEs. For the former, it iterates ``lruvec_memcg()->mm_list``
-and calls ``walk_page_range()`` with each ``mm_struct`` on this list
-to scan PTEs, and after each iteration, it increments ``max_seq``. For
+and walks the page tables of each ``mm_struct`` on this list to scan
+PTEs, and after each iteration, it increments ``max_seq``. For
 the latter, when the eviction walks the rmap and finds a young PTE,
 the aging scans the adjacent PTEs. For both, on finding a young PTE,
 the aging clears the accessed bit and updates the gen counter of the
@@ -163,11 +163,19 @@ An ``mm_struct`` list is maintained for each memcg, and an
 ``mm_struct`` follows its owner task to the new memcg when this task
 is migrated.
 
-A page table walker iterates ``lruvec_memcg()->mm_list`` and calls
-``walk_page_range()`` with each ``mm_struct`` on this list to scan
-PTEs. When multiple page table walkers iterate the same list, each of
-them gets a unique ``mm_struct``, and therefore they can run in
-parallel.
+A page table walker iterates ``lruvec_memcg()->mm_list`` and walks
+each ``mm_struct`` on this list one VMA at a time, calling
+``walk_page_range_vma()`` on each VMA it locks to scan PTEs. When
+multiple page table walkers iterate the same list, each of them gets a
+unique ``mm_struct``, and therefore they can run in parallel.
+
+A page table walker holds the per-VMA read lock of the VMA it walks,
+not ``mmap_lock``, so a writer to an ``mm_struct`` only waits for the
+walk of the VMA it modifies. It skips a VMA that it cannot lock
+instead of waiting for it, and a later walk may age it. Within a
+page table, it hands the VMA lock off to the next VMA in that table:
+it locks the next VMA before it releases the current one, so the
+page table stays valid.
 
 Page table walkers ignore any misplaced pages, e.g., if an
 ``mm_struct`` was migrated, pages left in the previous memcg will be
-- 
2.34.1

