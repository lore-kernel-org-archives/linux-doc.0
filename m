Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443554;
	b=yKS7Cb3LE3JMAlakqCuO/X9pfhqdHWCNPBK4t5CNfsZlTBSJ70jxyYyisq8VRTCtBWH4
	 THfwmSRBR4jsDo7+wqrNBfAljQrJVgn03BSZrOuboq0SSbmD17ylLwnPpVqvA0yuCEaA6
	 9zar79NYpZWcVXmaNzmwuJTEDTYYngUOhu12cTcOuRzYN8qHCANpB3CvCbxfQCFju8oJt
	 ChZeGi3L9dO90h2Z9bMsLjotFUIF9PM6pyI4GsMfHjgmDrInjeKiP+IhV3sp8YSJgIxMO
	 QzliIV0E0OGKaoweZArcwb7bFpRhJHxlIdXe/A7Kdb1h4VsNAIKYTEO30KWgfjQRH7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443554;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3DIHN1+E5SwMhBEBCHmK8fxNgfO7Lu92nTEHQjdggw8=;
	b=4jR/wqHfsrhz7YlZJSm0++IFpparBdDySkNCNOOJQMk8Adfsp1Ht6V2JTjwGj9pKIFw7
	 ogm+Wdf/8DGkEHb0QbPN+aBo8aws4Qk3jl8F5q0Pa/R8OGU0qolSJwmj9fLRqxeQ+Qci5
	 KxM2eR3et7eD695Vj3N9mdvjHkeZFtIxlUe0Z1Z173Y+uigxZi1cKDUI8xrnO0C7Wn7sq
	 0Nffi9axzouGYIu2JkTSu45SJAvzQgVk/S9xJzn0mL7Mun48r3AG8Dy1zLfcC9lqDHTsa
	 WtxNYCJcKpm2WLASQLffMULSDIpOE5pHn7yoclfLzARQRIel758KnM2pet0y41TA5Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RQDTH/MO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC71B606A690
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 17:52:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQDTH/MO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D83C21F00936;
	Wed, 16 Dec 2026 17:52:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797443554;
	bh=3DIHN1+E5SwMhBEBCHmK8fxNgfO7Lu92nTEHQjdggw8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=RQDTH/MOyeUZdxof9CveAPSaR1r/fz9cDe3EzJCuKohzb4qRxIhvL7ccUVq25B5KB
	 zxLnGMnCgZqZCVdfdOp/8JekJvvIzxSLUV0x4w8UN4/7JJhpRDXg28TJVjZOLy5aql
	 zAZocjYwC3Rs5M/G5jqdKA449HzWqGqf2vecyAM0W5NTb1KOrf8BoyecP2wdPZdqXs
	 kMTG+ftojmmzX0g/sH2+1xLfNRsnndz1Nq5T0AnxpO/+6vEsXohm3LWM6utWpvSJ9P
	 tijZWrmLshSGabuTPVQVXv0vo+NfA91NTFXRmYJsQcbccSz2JSr8jOsuEwaZzECGFV
	 /zo2n3xSHOAhA==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Wed, 16 Dec 2026 17:52:05 +0000
Subject: [PATCH v2 3/4] mm/madvise: don't hold zapped pages over a uffd
 wait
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
Message-Id: <20261216-some-more-ai-fixes-v2-3-547e9a8dd805@kernel.org>
References: <20261216-some-more-ai-fixes-v2-0-547e9a8dd805@kernel.org>
In-Reply-To: <20261216-some-more-ai-fixes-v2-0-547e9a8dd805@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Hugh Dickins <hughd@google.com>, 
 =?utf-8?q?J=C3=A9r=C3=B4me_Glisse?= <jglisse@redhat.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org, 
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1237; i=ljs@kernel.org;
 h=from:subject:message-id; bh=b7kjpi7t8Th2wLPSNJtv1SV8VoalLhudDyVharliabs=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLKVzp+8bPn8TdH2JpN/Ox4E1sT/fTwpO7Bh52q+Os9K+
 bdb11uu7yhlYRDjYpAVU2R5/kV8f5BI2LzOC/5uMHNYmUCGMHBxCsBEWt8xMjznFV0oXW96RiQh
 4fAuB79ueYHtOVqsCRuPv5zx8ojl0v2MDN/CJ2y9Wplhk/ezT3aHpa/Fx8+X4iOe7p3WO+FSnq6
 9CS8A
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

madvise() opens one mmu_gather for the whole call, so pages zapped from
earlier VMAs can still be batched in it when MADV_DONTNEED or MADV_FREE
reaches a VMA whose userfaultfd has UFFD_FEATURE_EVENT_REMOVE set.

userfaultfd_remove() then drops the mmap lock and sleeps until the
monitor reads the event, and until then those pages are not freed.

Flush the gather before calling userfaultfd_remove() on a uffd-armed VMA.

Fixes: 43c4cfde7e37 ("mm/madvise: batch tlb flushes for MADV_DONTNEED[_LOCKED]")
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 mm/madvise.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/mm/madvise.c b/mm/madvise.c
index ebb4ce7daf6c..d59d1ef7581c 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -929,6 +929,10 @@ static long madvise_dontneed_free(struct madvise_behavior *madv_behavior)
 	if (range->start == range->end)
 		return 0;
 
+	/* Don't hold on to zapped pages while waiting on the uffd monitor. */
+	if (userfaultfd_armed(madv_behavior->vma))
+		tlb_flush_mmu(madv_behavior->tlb);
+
 	if (!userfaultfd_remove(madv_behavior->vma, range->start, range->end)) {
 		struct vm_area_struct *vma;
 

-- 
2.56.1

