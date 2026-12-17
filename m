Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508988;
	b=BHo0bcEkwaYGhk+PZ4QQcBT8npCUxKKJkQ6L36vsu5v6tcdPFUgZ2lFlEEvtlusgiMXg
	 5KimG7booFUERuB/mnp+JV3gMKm2G4qufmOS+SVh5iSsB9YXBi13S4GdeeLcUAZrlH/D0
	 Ncv2IrDhDgIDtZdVA1hVYkaCLm5WFxpL44ElgOr7aEOV8lnz2dzm69bYrR5Vs5ihfIb/s
	 03SszJfIMkVfNworr4Z/a3RtLyK38rdZcvPVrqlt+e/vjBo7dGNO0cwXcL2d/rX1dkDht
	 uNUnhitJ10gVOT7jAHRdmv54rLCc9NyCtC1xa+vV6qiapWBZUgLLuC3DFCzZwK1Mvcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sOwEFXcnz5rY+pzWcF+Xe+xXHHhKYzVpjDdpRvf4m/s=;
	b=wzuPgikki3+S7OXwkns5aIPFQrUK4EK7FrNx8Do/JztgUV4F78Yxp57bjoyJUOT2TQy2
	 IqjXosItxQIzLTiVnBoUe0N72pwAJZyLJevN98cONw2sPmAXfXy2NfpWmxWr/nFpRANjc
	 It0rxc/lz5ZomkwqsE90nSmz6SJb0pJT4dVRjvYcifKiR0wmjkYn38+edeP8YN2n2T19J
	 YPh2NdDJhoeKJlZHY1MQQ+mgHMynzBaSioveJ5jDNIhVPFNEg34eQdQ3CYdXjBs8T9Cnh
	 XRbKtajVt6PRTHlDTFOKilmTtpJnuxo6GgapW7YYbOxdxgmfH0i5WfeDXREs7m/DL+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RBLXHLVM;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80EE9606A31D
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 12:03:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80EE9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RBLXHLVM
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b959916493so79020a91.1
        for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 04:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797508988; x=1798113788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sOwEFXcnz5rY+pzWcF+Xe+xXHHhKYzVpjDdpRvf4m/s=;
        b=RBLXHLVM7zM+iTC3omcYrmMP38fyDogTFniiHH/nDLBWQQwEJ7ZVf+FM/jcZb8cqnG
         x0PtTtnbgnTfRObpomTQZkQ8uUcgWlki0C3bGl8flerThBwiHtylEk3YjhztLl/eKGyM
         rY0tw92MSGCxC+8U4sCxqydWAJx1gk4EnG1bVKCsU+EpERA5L7JT1hw4J2ooqIWEbQN3
         NfDdazLJTwSvs3imY/Lho/IYYqblR6LZC0cijMgP6gWDsRx7Jbdp2Qynn7GyDo+NNjme
         zh7R+Hmk3T6DKoQkB/JtpPj5pujFsyu5zEOP3W2YHGy77ZyHXs/rf0ryPuPWBAjiBBaz
         ZarQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508988; x=1798113788;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sOwEFXcnz5rY+pzWcF+Xe+xXHHhKYzVpjDdpRvf4m/s=;
        b=GjKgBYXLI9H3K9SbhbuNDwgP5CNZaMMKI+zzCv49BhO8OSpgkuq/ClTILvyA1z9mw+
         MjqUpccKHQ3wA2+keLnDsN5FEuUQW0om4rPuP9RRbxbUE74um3VF8qI9yV+qxJAS8Mei
         iTIb4G791I50ut4V3sqcM3AeaFlswAhowCXvT4vpbGJLFOEt/NwLEXxZWDsbLHnLfHuW
         8RH8NKLOdd25+xFldSu8WdNxwJgM/8XYY6i+fPij7wqZqJWHOiY8AOWeu0V5l9lERz+7
         LmTS9r4hfl450AnHRaxQqiZBxA7Losf/RTadMr/aVlkNzedNl9g5WHVi13rBVFMNiFha
         1LzQ==
X-Forwarded-Encrypted: i=1; AL+hErHWvP0l2KlTgSBPWdTbIZ5tAvMhMm3374SPcwUsuNgtUFvZ7/T85L9E1XvztdfKDlpkn3nwd/92HlI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpy0JOVE7fNGnG+DL8s2PNnNB1eH0nBJoy9scCv0/07xhzQH7I
	StzTpEvBAxH72Nc+XNc+48rUIt0G697oLUMe3RA/I0MgyeHq3qRjgKk9
X-Gm-Gg: AZFdTZezVy3c7cSJxRWTkCcefeV/d227LFbKxP1Nlp6PG1vc8/hnWfcRsRLkIsnonrS
	BYv8YKDcfiN+j721zdeQNzqJqXWruRDedUK3bwxiaRazpfuXg9otUSW38/jEYg5v2/bp3AuKhHY
	0cOuCElVFpfjqpuydScQ54tObxLozLdB4sjlAayppLdTOaxpxxSwnJXPEKAnRPxD4E5pBL8outg
	Xjj72kEwcalu83dtrxJyg4ZHqWZ+Fd7/Skmc1QmOf/gOuAGvlxwHClvtVHUaN0JCMFk3HB70hEA
	TqXvqn0UZIBd9tjqGPXyQTRzp/7/4eWgu1d6BlKjELjS56rEGtobT/S3GfxhxatccZ+zR9/cg4M
	PnK0gD5M7VoIsdv/1dFB2w2f7hmqyGOvgoZfYyDTtS6THfuwdiOfpYpRQzlPzQvq0ntgbU+XIlY
	fRatOriYdlbvdqgxWkE0wbE6VTQYFeUkFNB5Qxn4ebjQHXJzBT3wyeJQrDSIHWr9leHpQxs911j
	k1lNKAe3kPXKtz29FKB0Z56F3Zu5Nl4+DgdkBrXBbhbsu1yJpPeJeBcHGraAngeaN1VYMBQ9QNK
	Pt1Lf+Qw3+ZJxkwFH7T2ouSGk7ld0C6Fiwu6BlyhV8kmXqxj3juc4en902u8YkmN3sKxZz3jPtn
	ATYSoVqmf
X-Received: by 2002:a17:90b:35c7:b0:3b5:29e:11bc with SMTP id 98e67ed59e1d1-3b970027898mr1999335a91.6.1797508987717;
        Thu, 17 Dec 2026 04:03:07 -0800 (PST)
Received: from mi-ThinkCentre-M760t.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm15400537a91.0.2026.12.17.04.02.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:03:07 -0800 (PST)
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
Subject: [RFC PATCH v2 1/4] mm/mglru: make should_skip_vma() take the VMA and the walk
Date: Thu, 17 Dec 2026 20:02:18 +0800
Message-Id: <20261217120221.4124777-2-hanchuanhua802@gmail.com>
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

In preparation for walking each mm under per-VMA locks, change
should_skip_vma() to take the VMA and the walk, instead of the (start,
end, mm_walk) arguments of a test_walk callback, so that the new walk
can call it directly on each VMA it locks. Add test_walk_skip_vma() as
the test_walk callback of the existing walk, which the next patch
removes.

No functional change.

Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
---
 mm/vmscan.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 3db55735b862..fbd087f664e6 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -3677,11 +3677,10 @@ static void reset_batch_size(struct lru_gen_mm_walk *walk)
 	lruvec_unlock_irq(lruvec);
 }
 
-static int should_skip_vma(unsigned long start, unsigned long end, struct mm_walk *args)
+static bool should_skip_vma(struct vm_area_struct *vma,
+			    struct lru_gen_mm_walk *walk)
 {
 	struct address_space *mapping;
-	struct vm_area_struct *vma = args->vma;
-	struct lru_gen_mm_walk *walk = args->private;
 
 	if (!vma_is_accessible(vma))
 		return true;
@@ -3718,6 +3717,12 @@ static int should_skip_vma(unsigned long start, unsigned long end, struct mm_wal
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
@@ -3737,7 +3742,7 @@ static bool get_next_vma(unsigned long mask, unsigned long size, struct mm_walk
 		if (end && end <= args->vma->vm_start)
 			return false;
 
-		if (should_skip_vma(args->vma->vm_start, args->vma->vm_end, args))
+		if (should_skip_vma(args->vma, args->private))
 			continue;
 
 		*vm_start = max(start, args->vma->vm_start);
@@ -4143,7 +4148,7 @@ static int walk_pud_range(p4d_t *p4d, unsigned long start, unsigned long end,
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

