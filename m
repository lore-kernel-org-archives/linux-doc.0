Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270413;
	b=aqQvv7GSwCDPtaEWJJRPKUX0ILWhhPkf0F6MYd7SXF7tY+eTT4nSf6pSm6A/V0v/D7Df
	 ktrYnDhtNkd1rm6S9wpaUV/My9HXcNQPqKi/TqVZpccN999NvP6Pg/Y3yxTi+Q8ttcqAr
	 ESmLtpqG7d9HltLOjbsvb2wV+CXXRkShGnm9OyjVH1Auv3063X4W/u1ywk/aa0hAwY2Et
	 YuqukKfDEZL+qule6nKQ6QmunMgGb5JTBdph86hHWgb8LjXFRelysHQK+zMZo2oLp0LJW
	 nAzPmOQExjxC7YD8CfxKCvvbcFCQ1Fswpcy0dVjLAibntqTXYi46AFZsyU3MLNacuRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xCsr1kNUTGEtgs8f6RPspEANwfl+aCSCdNE2NR6lb6M=;
	b=Her3bqEBR7VcQBI82wjpcNekOdG7khTbe0dQGpQ8gPvP8uxmS5iKJasgm16EiqlfRP8X
	 cxRRB0526E2Mn90jYV+GmR73DEnAr16XGDcMcOwz3PQtwc+yqEW4LJo2L2Miu9tl08IaX
	 iKzmCwf1BZRK/T/k3O+4oTj3J9o4upU1yzgakXPjKHVD26/dAKnHZ32NSHm4ZAKXOyjG8
	 ou/S13SNrINZJdDgqnM0eqj3SH6FYM2lNHRPdZu668RUntEmW+Arba0wnNEYrXMJkHFwr
	 8WXUL2LUNbACl1MGBirl1Tex3JllVu2sXuUH41c2RwyyvJau8P8jlvAVXRe5Td8QNcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JgqLS0Kk;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34961606A330
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 04:00:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34961606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JgqLS0Kk
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3b59bbfc8b0so45407a91.0
        for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 20:00:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796270412; x=1796875212; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xCsr1kNUTGEtgs8f6RPspEANwfl+aCSCdNE2NR6lb6M=;
        b=JgqLS0KkkIERkUS5KrN5i28JvyJAnneIPfX9GUzBf+y0OWHc1V7Rz5EQnLnGBhMHgO
         db3ZB7K9jk2oUIt8SlFPk8fPDG2iUC+DEMcqVccmuUG1vV+XajSVOxMQZ8WwejpTkFj9
         maNyWQSiJUBVbfdaV9osu54oYj6pfzawPjr2JXdsKna5YcKiLD74Ids0jYNSsVTAY11f
         eFQD7AMs5i9QeuFdrFmRpiELEXMyaYd8ZRWCRKqVkwdS6M8mBw4ItVUaHmsNOuOWYx5p
         3dGST3cGkYucyd4kGL/XpkqIGa1ZdPPdpQwDuvM+pQKNR82OHOLEPH0147erXKGV1gh6
         sFSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796270412; x=1796875212;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xCsr1kNUTGEtgs8f6RPspEANwfl+aCSCdNE2NR6lb6M=;
        b=NIySsp2sokhpJd9pBdRPfTCbothkbiixDd6dD6L8tPbuzWFj3+7sRzvMM+hZEla8Gq
         wGlOtYO10hE7qUxwQdfYy5I+snRx3+wgu08h3ySzdWEgkV1umiQ8cCDlo83FMyaZc9jP
         zzWizk+FaHaUhfwIeTA8x+CMNocjgCQNcWQ5pipG+TQBKXAkFdQa3JDZTXkj95kdCcos
         r8iHRRWlIpwegSWe7b9z0Ax9aEUwqaENAp6MNwG6aImTbWFw8KMONIbmQjPXX4wRt8wv
         th+0PyQVou0VxWk+9oJfACZji/sJWk34CL9KABvBWN4Y7Qf5HUWdIhbFrlACfTEGXyVU
         RvyQ==
X-Forwarded-Encrypted: i=1; AL+hErFAkaQQEmgio9VsB/NJyGljTs6VK8eird4cUaLlyIouxm/ZplhMycccXbEiGJtgmM06fiEw7+TNRRM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8v101PSf5JEq5jbjOVGi79Zeb4l4wBOL1CID3vD9WfDiXtKGPg
	OENP31N8J7t6A/NG++ToGh2T71U846Nu2Etm3orxaIXcW6I9X8L3vy8A
X-Gm-Gg: AZFdTZd38ItD9C7knO/dv5b0V1MUUEzPO+kyBHM2gFKpkn1fShhOLpLzEGdxA+x1Z6b
	vQX02gL59zkGAfcLTWyQZxws8mfFy6MUxF9C15vDTRY+XkSuzitBfJjUdvyyJ6ZLyGGHItuU+U1
	xCMPnvgpGoeSt79OdRl+QLK57rr+kS163Sy2vI5L1/HGD9pENvMdk8oYXO+hH3gm9EPx0ixF0lW
	h0OruMgTYfKWVghz1rw+J+Fbo2oSJypss/7RK4ap3PSFTNApcg2UH1UM9UZKhtgl745jXWmJD26
	FGy9XWSDsnccr8fEadPy9LS8gqG9Bvza6UnXkfgxdGg0Y0vL7ShS7VA5x9FNz2y4Wfdc+ZxHcqn
	mvZDKzES+32uIY6+sK/JT8fG1ZgTmUU3BxvaL8aNC2RhdqJaBEMhIvOC2Of/XPpJ0iVXJl+ZQkz
	p0N89uKQ+AN6bPTQmLmc1EjMZKRZQ13dhs1R9o03/RQjqBU3tVXp5XwbSGyI2v/K/ilsIkglfS5
	UNK7HwB3Y12vQLoP3wI86Ljvpn+NHY9UplkYXU9BaDX4M0Q9pl42boJHmYYJ9vKnc18JSdFCgLk
	igjrs/jp4WH+iCwlCpw4jILpRutxZaeVTu8fSFARh1BPMuh+EnuxHsEj5+m6EtN7H1ruHTI0qig
	N8Y1z+/Po
X-Received: by 2002:a17:90b:2543:b0:3b4:33a:4cf6 with SMTP id 98e67ed59e1d1-3b5ce28fa6emr1106400a91.4.1796270412225;
        Wed, 02 Dec 2026 20:00:12 -0800 (PST)
Received: from mi-ThinkCentre-M760t.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cea770asm23649704a12.3.2026.12.02.20.00.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 20:00:11 -0800 (PST)
From: Chuanhua Han <hanchuanhua802@gmail.com>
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
	Chuanhua Han <hanchuanhua802@gmail.com>,
	Chuanhua Han <hanchuanhua@xiaomi.com>
Subject: [PATCH v2] mm/mglru: fix the outdated can_swap field of the aging command
Date: Thu,  3 Dec 2026 12:00:03 +0800
Message-Id: <20261203040003.16978-1-hanchuanhua802@gmail.com>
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

From: Chuanhua Han <hanchuanhua@xiaomi.com>

The fourth field of the aging command in /sys/kernel/debug/lru_gen is
documented as can_swap, but lru_gen_seq_write() parses it as a
swappiness value, the same as for the eviction command.
Commit b40599930f00 ("mm: add max swappiness arg to lru_gen for
anonymous memory only") added "max" to this field, but documented it
only for eviction.

For aging, the value decides which VMAs the page table walk scans: 0
skips anon and shmem VMAs, "max" skips file VMAs other than shmem, and
any value in [1, 200] scans both. Document the field as swappiness.

Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
---
v1 -> v2:
 - Reword the subject to make it clear this is a doc fix (Barry)
 - Say "VMAs" instead of "pages" and mention shmem VMAs (Barry)
 - Fix the From/Signed-off-by mismatch (Barry)
 - Drop the test notes (Barry)
v1: https://lore.kernel.org/linux-mm/20261202121419.4026587-1-hanchuanhua@xiaomi.com/

 Documentation/admin-guide/mm/multigen_lru.rst | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/Documentation/admin-guide/mm/multigen_lru.rst b/Documentation/admin-guide/mm/multigen_lru.rst
index 9cb54b4ff5d9..7c2c6af61fe0 100644
--- a/Documentation/admin-guide/mm/multigen_lru.rst
+++ b/Documentation/admin-guide/mm/multigen_lru.rst
@@ -122,10 +122,13 @@ the former is the largest and that of the latter is the smallest.
 Users can write the following command to ``lru_gen`` to create a new
 generation ``max_gen_nr+1``:
 
-    ``+ memcg_id node_id max_gen_nr [can_swap [force_scan]]``
+    ``+ memcg_id node_id max_gen_nr [swappiness [force_scan]]``
 
-``can_swap`` defaults to the swap setting and, if it is set to ``1``,
-it forces the scan of anon pages when swap is off, and vice versa.
+``swappiness`` overrides the default value in ``/proc/sys/vm/swappiness``
+and the valid range is [0-200, max]. If it is set to ``0``, the page
+table walk skips anon and shmem VMAs; if it is set to ``max``, it skips
+file VMAs other than shmem; otherwise, it scans both. For any nonzero
+value, anon and shmem VMAs are scanned even when swap is off.
 ``force_scan`` defaults to ``1`` and, if it is set to ``0``, it
 employs heuristics to reduce the overhead, which is likely to reduce
 the coverage as well.
-- 
2.34.1

