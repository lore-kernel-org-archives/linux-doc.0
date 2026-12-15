Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349690;
	b=mmdE+e6suwx3GlZvtqXDtQiloF3yAobsNr154Ne+y1l0f8uQ1tgzQF84TyvEbNzFnHg+
	 lFWB53+r5p/LRd4V2Ki/Acscy8Kg6loUq8ZbF6FvRSTOPLGGW/T4Deo9WMHJKo9OKxoV5
	 jsWyrctRLd9Vo23MluQPweLvB8bTt1KE6zFpSug+T0+JxSO1HejopRcYGooT5U1Fusbqk
	 NCmlLQWYgNMKGJgWNFmTk/PEWILGUHg9hgz2FWxW8HRYMfwXWobTMQiABavfXGWxOUD//
	 BRBTkGmNsFBjqHN5oWWrT1qRCZetHQWhIPL64yq0QaSruQlB6km37ObuSq8oUqL2fVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349690;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3DIHN1+E5SwMhBEBCHmK8fxNgfO7Lu92nTEHQjdggw8=;
	b=KqV90ynGO281Ni1Zu59Ls6spWQpf3CHjCeQh+XfULWCcjFz/3U6LdPUeucVQ0ImaXZ0A
	 Pn8hPiW3CQuLoQk14ZtinIqcUznRr29AnKk7DT+qvFjL3VyfVy04Hid3P9HRwECysuSET
	 V8GQMJhBfHxGL29V1cFarnf5TfsLCKMmVvJ0U+4rgu7pD1o/It3vnslcwbUZAFE0IrDoC
	 3/INeq/hDDOBJ7q4fyUKSJExzeZ3khp0yx6gBEsgmh9D1zY/B0NCj/90DUR7GsWrZy2FT
	 UmXHCWn4c3qMcB0pEPxpJ9SKbC5b8wrVcjUPQTgcKLuA8iVaNyMxinkv+835EerV5oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sq2wAo5n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D0B606A31D
	for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 15:48:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sq2wAo5n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EE551F00936;
	Tue, 15 Dec 2026 15:48:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797349690;
	bh=3DIHN1+E5SwMhBEBCHmK8fxNgfO7Lu92nTEHQjdggw8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Sq2wAo5nfsK9iCs5pFs0xQ/sapqFFz/NAfOzwTpGxsQTyvTwEEUtl0hiYzxwfo1BE
	 jyBs4ABVwxiD52mdFtepcLfpvTYlGANYZGmdVQoJDEW6f1qcMg7KoZocrChhE0l15/
	 Jq3Dy1R+dCYl6GT5RDM9Tddk72j7Elv0SxCjepARgCXH2cJWiWnagx8ARYYKNa88ps
	 zRVtngM/0ZSRuS3H6fY9vAK7fJ7tuM7AQN6xFU4/Lqiluz/n66/JzH0UFb4jAXgSHp
	 dyEmlUFJPCO9byXD93wWkJ6LY2xoba0UJnSYsHR9O8LIk0hpDwk+uWN/ObTa8H8xr5
	 SKdPiASk+7Ivg==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 15 Dec 2026 15:47:37 +0000
Subject: [PATCH 3/4] mm/madvise: don't hold zapped pages over a uffd wait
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
Message-Id: <20261215-some-more-ai-fixes-v1-3-e6449ef993cc@kernel.org>
References: <20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org>
In-Reply-To: <20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org>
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
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLIVE2Uj81ytmp+emO7kvm5b//1PXsrf37HP2pRmFljvW
 hMUvPFvRykLgxgXg6yYIsvzL+L7g0TC5nVe8HeDmcPKBDKEgYtTACZy+z8jw8E1Gqusu8+f/rbL
 NaCH4duClg+CT1IElAXkw95N33Kq9xwjw8JNvewGD86e3PfeT2j9OtNTC4ouzsipKrlaKcP8p4z
 nNzcA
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

