Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130782;
	b=MYY59t7p91ohucwDdw+MUHUt1F8IhkgVeFTZGAP2D2+1inAie+Ax7aU7K/iGouPSY0sl
	 UPDlRPL8ZMxu86yi6SyjcM50RzjzF3TkiOBve5ut18clBxlRfWrPxBc8G8eI2i8aDSBgH
	 XiNMaRbN4YPgsre4TcVGOkEHdoPK9sWW1Cbzwt1z5iJ7y5r6OagZ21g0imUMQ0yJ2Eron
	 M1ShJPq2XKza6Qjlt4V2xPxwZH8czt2YRPhFBj6YMnkA1GhRqHZ60JfqPqUSs52jX3MX5
	 +sS3Xyv111iH6rtE9y0aYCL7W5xFU90pTjSZGrCrgY6pnDlVh66pVvz64MVxdyHDs9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GJlFoRhGh2Z2PomAq5aFne2UojXY8arsgJwsheP/ALY=;
	b=khAmK0jK1KYCV+SZsjK7JXnGR4XiqbGDCETeGiQCiuvle43CG4XY+szoudPjW2gdNNrd
	 3ytOB9XLqw9y1ee5fCcGtSx7ARNFwdyakfQQOKARgkD3mLYSgi4VeiRsLiwIa0Bx59NOY
	 76ZhgXXVaT1BjxbQ4OnKSl+JT6HU3p1bpjt+bPJUP0vfHCt5TT6oKw5JcjvHqHVO5f1tf
	 AzfFc1vp+OLdvmrZqmfuLXg+HbwSNprUOYUWo0I3BiavZ9zD+mE1bzWbiq2ye0mL8yY2a
	 CZ1AUGqTffy+4k/kgELi7gIgg9XoX1A5sKKO7PxriOSz8S47vhs8JJroLxwxWWYypcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pFmKz/U9";
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0513A606A32A
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 13:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0513A606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pFmKz/U9
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0b8a221acso9080965ad.2
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 05:13:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796130780; x=1796735580; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GJlFoRhGh2Z2PomAq5aFne2UojXY8arsgJwsheP/ALY=;
        b=pFmKz/U9eKYioyoedPp5CFhGW2CQ4LcV95TUTUj0djoFirc26929dzkWvHTjJPo551
         a9nUtzVe+swZfwPrw3LufO6lXN/iy9pa8Qg1NDXUqLe0E4J0Fy1QJ6O8bNMbp0tR+wGh
         XHxthcpjin1d5R3JJDs+JAW/TmbWRWC80IBQrS2yqtDFwnDilYoab+jXM8ynGarm/RWf
         ISXcVoRk45U2mtM7NGmStdnKSO5RaUtz0AmoeEYU3C3nP6/Jt5wsureSEnJrrhc+NZsk
         z+bTxyG1A5RwRuX5RfUUCt6PeIr/wGLDHbFxAc8zEQSK2mEObaJsbj1DlFKh+YZ7Q+JX
         Dr8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130780; x=1796735580;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GJlFoRhGh2Z2PomAq5aFne2UojXY8arsgJwsheP/ALY=;
        b=mA43SczLd3pNf+vkBqQG7TAbHjHDLs0ohpXHPTtKIYru0YymXhaOHONOe5oiDM7iYZ
         CtyS67TYoeJTFQZ3AAMdoNsQYPlTNCMnV0hhnB6cQ6p+EcxJTLkZwBr4pyeOv5GvcFUo
         L5VFEIa+5cKm4ztz2V84d3ds2rFSnRjM2YNAqQUNdwfUgeyLEjQULS+GpX/1hNLi+0lA
         t9dwlIYPebGd5XTND2hSei4Uue6KjW+Y9zYq0aglR98y2K67mKjVCkKnVmpEIb3VklRW
         S8ckcH/XWlAzZRNZa+sKXZQ2L7DkaTxD+duVdnmJqB6Jv+ZBV8QkNQ/ESjFvOsGPamUH
         Mfgg==
X-Forwarded-Encrypted: i=1; AL+hErEcLGlIN2mJriw59eMCXZldnmeP1wz4rC/3NiBGc/eIg2Ey7Kg19bRuqgpCek319XwmdrpEyGhmgjs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/IPmDqeTEIdNKC0EGm4rOIQH04uro1sht2Z7uldnKlFfrWhP5U
	8XRrZC07toph0Kr2/SCNZNMHBgzCQyZvEHqgbq34KnaIp1hlhG0ORzwj
X-Gm-Gg: AZFdTZcdZ0QxtyyKGRbpE83Gw9IodKYLLnIycqsXwXJUyQHMGiWWQzI8lzIFDmzq0Or
	oHrtacj822Gnji3OOIeIa3a8QBxKwdVVleI3M+7Y6ETs+EoChqpVplpC8n7WaS1NOsUOWepgyjR
	owQ/3E3bGfJ1286n2catUcb7m3rEJpp8cbSg/OLP28m5TbGS7Z31ZPj3i+r3bsxiz30iZ7qUjB8
	Of7AtDsIo+lPQD20Q9MXsh331wTBOuCM7OW5vcW/G+oF5vGGOZRjqggbySR/HdR99wSVLVGKG/w
	WDDyzkL3KqqNYeLJEWziczyjOcHQgBGh7TeZQy2sCLtRX6/sVcgNB+bhD42KnLKfhdyneSsWS0D
	H2/rh86xCry/r11Z2hPxcCRn27McAec+1mAydv582BD11TLXYNFJRKATzZRQYycmnmKl7NqFTeF
	R8PPOhl4utqQQkumKL95paaUj0YUt5nIzXCH+Vpma+2CvwE7vVsA2Xkjvg+OBhlGxojtJAewcOX
	miSsBTXYKIE2A1uPbdjGBFtQ/LXAgZdwC6nfNH+wkERvszUQSzn8PlpEvJr/gO7YCcClRj01CLT
	609zUu0PhkJ7QxxoNIfQpH8Aebp6cE7pNtGeLB3uvdCNUW16C3MJgKIfbYN7nZbW5hb1
X-Received: by 2002:a17:902:f70f:b0:2f0:3956:3a67 with SMTP id d9443c01a7336-2f03f113631mr613118325ad.1.1796130780194;
        Tue, 01 Dec 2026 05:13:00 -0800 (PST)
Received: from localhost.localdomain ([129.126.148.243])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0fe7f9d1asm84313995ad.54.2026.12.01.05.12.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:12:59 -0800 (PST)
From: Chuanhua Han <hanchuanhua802@gmail.com>
X-Google-Original-From: Chuanhua Han <hanchuanhua@xiaomi.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Pedro Falcato <pfalcato@suse.de>,
	Jann Horn <jannh@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	Michal Hocko <mhocko@kernel.org>,
	Matthew Wilcox <willy@infradead.org>,
	Yu Zhao <yuzhao@google.com>,
	Kalesh Singh <kaleshsingh@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	linux-kernel@vger.kernel.org,
	Chuanhua Han <hanchuanhua802@gmail.com>,
	Chuanhua Han <hanchuanhua@xiaomi.com>
Subject: [RFC PATCH 2/5] mm/mglru: split the VMA flag checks out of should_skip_vma()
Date: Tue,  1 Dec 2026 21:11:32 +0800
Message-Id: <20261201131135.2914944-3-hanchuanhua@xiaomi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201131135.2914944-1-hanchuanhua@xiaomi.com>
References: <20261201131135.2914944-1-hanchuanhua@xiaomi.com>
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

In preparation for walking each mm under per-VMA locks, move the checks
that depend only on the VMA flags into should_skip_vma_flags(), so that
the walk can skip a VMA before trying to lock it, instead of locking and
unlocking VMAs it skips anyway.

Before the VMA is locked, its flags are the only field that is safe to
read. vm_area_cachep is SLAB_TYPESAFE_BY_RCU, so as long as the walk
stays in the RCU read side critical section in which it found the VMA,
the memory stays a vm_area_struct and the flags word can be read, though
the value may be stale. The checks that follow pointers, such as vm_file
and its mapping, need the VMA lock. A stale flags value only makes the
walk skip a VMA it could have walked, or try to lock one it will skip,
and should_skip_vma() checks the VMA again once it is locked.

vma_has_recency() tests both the flags and vm_file, and is also used by
the rmap path, so open code its two halves here instead of splitting the
shared helper.

Change should_skip_vma() to take the VMA and the walk, instead of the
(start, end, mm_walk) arguments of a test_walk callback, so that the
new walk can call it directly. Add test_walk_skip_vma() as the
test_walk callback of the existing walk, which the next patch removes.

No functional change.

Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
---
 mm/vmscan.c | 37 +++++++++++++++++++++++++++----------
 1 file changed, 27 insertions(+), 10 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index bc7579d47f9b..5820d6fdb452 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -3361,22 +3361,33 @@ static void reset_batch_size(struct lru_gen_mm_walk *walk)
 	lruvec_unlock_irq(lruvec);
 }
 
-static int should_skip_vma(unsigned long start, unsigned long end, struct mm_walk *args)
+/* The checks of should_skip_vma() that only need the VMA flags. */
+static inline bool should_skip_vma_flags(const vma_flags_t *flags)
 {
-	struct address_space *mapping;
-	struct vm_area_struct *vma = args->vma;
-	struct lru_gen_mm_walk *walk = args->private;
+	if (!vma_flags_test_any_mask(flags, VMA_ACCESS_FLAGS))
+		return true;
 
-	if (!vma_is_accessible(vma))
+	if (vma_flags_is_hugetlb(flags))
 		return true;
 
-	if (vma_is_hugetlb(vma))
+	/* the flags half of vma_has_recency() */
+	if (vma_flags_test_any(flags, VMA_SEQ_READ_BIT, VMA_RAND_READ_BIT))
 		return true;
 
-	if (!vma_has_recency(vma))
+	return vma_flags_test(flags, VMA_LOCKED_BIT) ||
+	       !vma_flags_is_mm_backed(flags);
+}
+
+static inline bool should_skip_vma(struct vm_area_struct *vma,
+				   struct lru_gen_mm_walk *walk)
+{
+	struct address_space *mapping;
+
+	if (should_skip_vma_flags(&vma->flags))
 		return true;
 
-	if (vma_test(vma, VMA_LOCKED_BIT) || !vma_is_mm_backed(vma))
+	/* the vm_file half of vma_has_recency() */
+	if (vma->vm_file && (vma->vm_file->f_mode & FMODE_NOREUSE))
 		return true;
 
 	if (vma == get_gate_vma(vma->vm_mm))
@@ -3402,6 +3413,12 @@ static int should_skip_vma(unsigned long start, unsigned long end, struct mm_wal
 	return !mapping->a_ops->read_folio;
 }
 
+static int test_walk_skip_vma(unsigned long start, unsigned long end,
+			      struct mm_walk *args)
+{
+	return should_skip_vma(args->vma, args->private);
+}
+
 /*
  * Some userspace memory allocators map many single-page VMAs. Instead of
  * returning back to the PGD table for each of such VMAs, finish an entire PMD
@@ -3421,7 +3438,7 @@ static bool get_next_vma(unsigned long mask, unsigned long size, struct mm_walk
 		if (end && end <= args->vma->vm_start)
 			return false;
 
-		if (should_skip_vma(args->vma->vm_start, args->vma->vm_end, args))
+		if (should_skip_vma(args->vma, args->private))
 			continue;
 
 		*vm_start = max(start, args->vma->vm_start);
@@ -3826,7 +3843,7 @@ static int walk_pud_range(p4d_t *p4d, unsigned long start, unsigned long end,
 static void walk_mm(struct mm_struct *mm, struct lru_gen_mm_walk *walk)
 {
 	static const struct mm_walk_ops mm_walk_ops = {
-		.test_walk = should_skip_vma,
+		.test_walk = test_walk_skip_vma,
 		.p4d_entry = walk_pud_range,
 		.walk_lock = PGWALK_RDLOCK,
 	};
-- 
2.34.1

