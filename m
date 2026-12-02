Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213689;
	b=HeSgGzvEF+ljcA3+IUb5KeXSswlU5o+1J/DfpLOkPxqxbNsLOXAoDg6b4qCX5ZbZKw+C
	 Szwg0X1vjGdy3GJltLmqzR1b7F0tqsdMAeIg94BY2IGm0dFlI+MNm+t2p0u+QrxZM9Ozw
	 RHj7U0rrzW4qQzizxSTBs9kLOUot55uJiKqE1VLIdmc/RR0LJ9jRASGjMaoZgZGZipG3v
	 zRgTF7kmW1ffvGXy0otFQs9Fn/BKxpbubEqrvb+CAVzNMnw5RS14dyu11baUIPazsTJj+
	 aXumxt8+Yjc8smowkmixdyfiDwfB7STNqthf1gNsoI14soLVDn9omrPysUKbDFBfTFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nnuSYjJjHwvjH/Z//OFgbv83pPZJUlIXBJkP6ppiDTc=;
	b=2ntoAuh54449bMGybqVEAZsOGlz5rvc+J3FmJdLXQtvbSJAzKxWsaBgte3cB1SWH3nXK
	 zLYL+jr0yVrVUg2JZDUhzqcpQ2XFfEZYV6moJ7EH9KLH8vd9sk1rwj6z6YLV1vI21aYEV
	 VS4AimKeQKNRhBR9rJ9k9dHdZaCexTBOeoug8MZVns5LG50TvoxusoXChVhBb7Bwl5n/E
	 Ee1IQSssO17qE7trCyOV5W5YOsiX+bZntOGYSqUqWBZFgdqlROPentlmSIYTyUWWO8S/e
	 O/nQklYrRSe5pTk9MjU8s494rV7N4gQ5BIE+jdtcuT7uIVt8YtzYQy65n7kbAocM7jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZcueVG3v;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFED7606A322
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 12:14:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFED7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZcueVG3v
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cdd8c20bccaso660574a12.3
        for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 04:14:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796213688; x=1796818488; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nnuSYjJjHwvjH/Z//OFgbv83pPZJUlIXBJkP6ppiDTc=;
        b=ZcueVG3vSXXhRRm2H95ZrFt0v8h00uiG2GJ65j8LYDJ4AdiHQYbQzZhzxhd29KJ/+0
         2ynd712exRDImw+h0xATeiIeVJjdg66MrX7hpMstcuwARAOAXyWFE8a4UiP3ufA1nqIw
         hagATQa/SEDcCE/Xt9Xm9P2qwJXy2DQJC5Xd32TshQvYtz8bd+JM/L2IAvfWO5wt8lgM
         3Fb1J3fSY690nvzlB0ogeMlVhwcWn0G5xgPmyU1xP7XMN6fCXjVR3CScQ4VH2LVNR4uf
         g5sGkMJ1rE/JST4Td+Ee35XrTNzoFmjHhCUymjZF6METd9E5rfyuIt6XrzX1QwMdJcfv
         bb+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213688; x=1796818488;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nnuSYjJjHwvjH/Z//OFgbv83pPZJUlIXBJkP6ppiDTc=;
        b=N43LDPzX9eT1M+jZUnaNlhFxocF6rJIH+h5hCTk26jnESkQC3YaKA8Ao8BZM8Kch5a
         4bWr6M3rjl5Btyz9QPKy8j5u2DMeB8Isf5k9P7vhTrGwhVCi2pbZ7oM7kojOdQ44/Zed
         i3kjoPZbGONVuhARug/sO4Ca/lTXEsymyFFZ76pt/ON0KHzso6XQZ0TcRQKKNT3Z8rWu
         p0ONa+mpjVjpfb3o2VLfyUqjE3VSxrATLKy2p4CtkO8eNdVimkgbQKgJLkgeEYxRSCxB
         nmW57Frb3ujm7llEMnFdOdR0GFhs6NVAfvJ2o/ygkZHnOQ2lTxd85gRjLwf5PFm2Orv5
         sagQ==
X-Forwarded-Encrypted: i=1; AL+hErEyZgayCxlELqOzRyewuzmhfCurz5QAG8lMd6Mz52bnBcohZlDUeif1/o8ekAgla4W4Fymx2itSVQI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9nVdYT+yLQODQGkcJJXMUBMmo3x/FKGox75rAvMTYsYm8oSKC
	ngJaI557YcWwsLqt39D39d5hTVrA61vKpmTsOBNc3C7gg8P8CKQdJKQQ
X-Gm-Gg: AZFdTZddakBVPT7zuSmp0PLDYtzVuUXD5RzdTDX8A3rUP/++3VG9NINXv/SufDp5DBs
	NdP4yC4z8RT9q0vZqOr16RJciEPY3/yWdV0vuoh+2gAvKZ55K5OsNEvAhZpzReNd4n+6KHNWfD0
	jInhQBKF/IVptqkXypdJ9P30BAvYluhmfIyIWwk1GyePL0IP6rwMmFkSc5BXY+2+m1HUK7V+kIR
	37Too3hsq5tTPUI/8wqSWUEN6uWdfAaLYyUBdDo5X9e9AiX+E0eKnlZ5//ygyNbWp5/upSmc4wQ
	TvUNoHjtb4245a4KttHwHorUaYk5vJIf3sunDHfpPIGqN8DjXne6I5DcjyIJKXZqw/rcOIcJgeQ
	Vn8ZRb0OyhZl+RmzSfXZjSXEtMDsY7wdmUK9D2rXAWRt0fJykMESiaqqCLelFRGpLX/Q7arbLQ7
	U+tzpyFIyMmyLzzu1BHPGFzFyKHVgic9MbxmuzQqmPe78yr9jNEb+S68jmDEyrOBC7n2umQ3VCG
	K8Zji7cPc1vlfXmEXakeNRxOThywg7lBUlQflVXnMIV5EJQKRCI+XEvinaAj7MAufw1ZuKQQsDU
	odCEyuqGk/3gDZWF9iQb/pC+6SkQPStUOwAqUYBzjKg/Ilc=
X-Received: by 2002:a17:90b:4b05:b0:3b4:33a:4cf6 with SMTP id 98e67ed59e1d1-3b41c908fafmr61379040a91.4.1796213687805;
        Wed, 02 Dec 2026 04:14:47 -0800 (PST)
Received: from localhost.localdomain ([129.126.148.254])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b828ab9sm24519954a91.2.2026.12.02.04.14.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:14:47 -0800 (PST)
From: Chuanhua Han <hanchuanhua802@gmail.com>
X-Google-Original-From: Chuanhua Han <hanchuanhua@xiaomi.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Kairui Song <kasong@tencent.com>
Cc: Axel Rasmussen <axelrasmussen@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-mm@kvack.org,
	Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Wei Xu <weixugc@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Chuanhua Han <hanchuanhua@xiaomi.com>
Subject: [PATCH] mm/mglru: document swappiness for the aging command
Date: Wed,  2 Dec 2026 20:14:19 +0800
Message-Id: <20261202121419.4026587-1-hanchuanhua@xiaomi.com>
X-Mailer: git-send-email 2.34.1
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

The fourth field of the aging command in /sys/kernel/debug/lru_gen is
documented as can_swap, but lru_gen_seq_write() parses it as a
swappiness value, the same as for the eviction command.
Commit b40599930f00 ("mm: add max swappiness arg to lru_gen for
anonymous memory only") added "max" to this field, but documented it
only for eviction.

For aging, the value decides which pages the page table walk scans: 0
skips anon pages, "max" skips file pages, and any value in [1, 200]
scans both. Document the field as swappiness.

Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
---
Tested under QEMU x86_64 without swap. A task in a new memcg touched
64 MB of anon memory and 64 MB of a mapped ext2 file, leaving the anon
pages in generation 2 and the file pages in generation 1. After
"+ memcg_id 0 3 swappiness", lru_gen showed (seq age_in_ms
nr_anon_pages nr_file_pages):

  swappiness 0, only file pages scanned:
            1       1013          0          82
            2       1013      16394           0
            3       1013          5       16448
  file pages moved from gen 1 to gen 3, anon pages stayed in gen 2.

  swappiness 1, both scanned (200 gave the same):
            1       1017          0          82
            2       1017          1           0
            3       1017      16398       16448
  anon pages moved from gen 2 and file pages from gen 1, both to gen 3.

  swappiness max, only anon pages scanned:
            1       1028          0       16530
            2       1028          6           0
            3       1028      16391           0
  anon pages moved from gen 2 to gen 3, file pages stayed in gen 1.

 Documentation/admin-guide/mm/multigen_lru.rst | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/Documentation/admin-guide/mm/multigen_lru.rst b/Documentation/admin-guide/mm/multigen_lru.rst
index 9cb54b4ff5d9..431013f098de 100644
--- a/Documentation/admin-guide/mm/multigen_lru.rst
+++ b/Documentation/admin-guide/mm/multigen_lru.rst
@@ -122,10 +122,12 @@ the former is the largest and that of the latter is the smallest.
 Users can write the following command to ``lru_gen`` to create a new
 generation ``max_gen_nr+1``:
 
-    ``+ memcg_id node_id max_gen_nr [can_swap [force_scan]]``
+    ``+ memcg_id node_id max_gen_nr [swappiness [force_scan]]``
 
-``can_swap`` defaults to the swap setting and, if it is set to ``1``,
-it forces the scan of anon pages when swap is off, and vice versa.
+``swappiness`` overrides the default value in ``/proc/sys/vm/swappiness``
+and the valid range is [0-200, max]. If it is set to ``0``, the page
+table walk skips anon pages; if it is set to ``max``, it skips file
+pages; otherwise, it scans both, even when swap is off.
 ``force_scan`` defaults to ``1`` and, if it is set to ``0``, it
 employs heuristics to reduce the overhead, which is likely to reduce
 the coverage as well.
-- 
2.34.1

