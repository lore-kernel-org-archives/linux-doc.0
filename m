Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443549;
	b=N4SwX9ZHUIE3WFStTviEsXWEuR21HfSrduXUxCaYeyL28sFswgnx5OJk7tURnTpmEyAK
	 LpsUz58bFy18IBIBpNGtdEJjqiDorNV885f7W2KYZKh57+pDNnLBoy+FPGJos44lV/IY5
	 TwTqshR++6bVqr2hHAEd1GXm1tFQefpM4R3KoEFWmP5jtFaxDNdQEZxLrFBHvp6S78QzN
	 cZNPmeevDTwSBY8JPlwg+PhdZtHzeZBVh3xDi5Frt4yfNX78ICnYOJOYCVZBro1iT7nQ5
	 bSQOPxwVd933XhnoTuw6oqREz3sLMPJ5zS5oGnCRj8AHBe9tgcbytw6yrwS2U75NixA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443549;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=jcww8lAsZ31ZAGwt1F8S7/fTQYzavawmdnU9AQE6zPY=;
	b=PSY/nX9l8Sg5Q3SQs5MqeLyvaWEvSofPaHx5wj2n8RLTyJ/mKAx8cdLil6raWmD75rBs
	 PBipBWsAacywIb3rGj8oOXbb5/LigAVqRbwxkhEVxFPUeK4fBdp88VnNHUZdlZnL9GUzE
	 VOuv8SM0x20CMEozidrwtkR/yFCyKW6MxCu3krcsGZL+8Gy+uOqT8RuzWmcEa6uSfQC1/
	 SXBOoUU6IWW2D3RAaFbqGtcR0S3TEBVFu/HLPUztAZgSMemaR8vY3ya01DMsLBynYQZ0C
	 +mLH+CHP4a7NAyG4Vp95HfbxEHQaRpinAcRSSZSJuvub6HjCCmSyFaDVnkUEJis2K4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UqIsPOOG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5343A606A327
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 17:52:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UqIsPOOG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4DAF1F01565;
	Wed, 16 Dec 2026 17:52:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797443548;
	bh=jcww8lAsZ31ZAGwt1F8S7/fTQYzavawmdnU9AQE6zPY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=UqIsPOOGVIuJk41ScB4Czdy6nCgZ6W1EYs/UuE9hXSkonEyVDfb74bLbO01piR7va
	 2vKbegeWDQK6VAwQZnLqaRSH+3QPes33NpiOMTCyWaJghc42weEphwKshLwfJ0e6Xe
	 igBRmnguZhNiFFsP9jaDgPe/ZoFf1pIEbHDFM42hwMugHBR0jUSihyFRPbfMyJ1VkY
	 g/gi247Qzlcjw8M/EYKYrD/fibBhNyxVEmBMHJDzdszZILVb/BeUMhYRHdw5kg0Bxz
	 zypiWdLGNDenVbBKz9Sc/UwRvWiTDemHqjCf1qONiw/sT8xfKhUTm9ildakh1Mxcnf
	 n4X0wBPPOuZnw==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Wed, 16 Dec 2026 17:52:04 +0000
Subject: [PATCH v2 2/4] mm/mlock: don't mlock ZONE_DEVICE folios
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
Message-Id: <20261216-some-more-ai-fixes-v2-2-547e9a8dd805@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2040; i=ljs@kernel.org;
 h=from:subject:message-id; bh=AsMbZMkXpljEZLCrzBdpUC74ivLoFqZbdIajmmWdGCA=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLKVzp/8V+LDk7DZSvKGQMQci2iv+u6A/atk0tKiVx5m/
 ROnW/6oo5SFQYyLQVZMkeX5F/H9QSJh8zov+LvBzGFlAhnCwMUpABNZ+Izhf55UjgnfSnMPgdP5
 MYfV7p4Iu3ro0LfnZ55eNbBbev3MfzeG/2lWXK58YkGLbN0yYpkWtK3fsnFyj/T+P7P33jS6qzy
 vmQ8A
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

From: Chris Mason <mason@kernel.org>

mlock_pte_range() skips device-private entries and ZONE_DEVICE folios
for both mlock() and munlock(), but mlock_vma_folio() only checks
VMA_LOCKED_BIT.

So when a folio in an mlocked VMA is migrated to device memory,
remove_migration_pte() mlocks the device folio via rmap and nothing ever
munlocks it, leaving NR_MLOCK too high.

Fix this by skipping ZONE_DEVICE folios in mlock_vma_folio() too.

Do the same in munlock_vma_folio(), which otherwise takes a reference on
a device folio to queue it on the per-CPU mlock batch, so it is not freed
until that batch is drained.

Fixes: a5430dda8a3a ("mm/migrate: support un-addressable ZONE_DEVICE page in migration")
Fixes: 3218f8712d6b ("mm: handling Non-LRU pages returned by vm_normal_pages")
Signed-off-by: Chris Mason <mason@kernel.org>
[ ljs: drop documentation change, trim commit message, skip munlock too ]
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Alistair Popple <apopple@nvidia.com>
---
 mm/internal.h | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/mm/internal.h b/mm/internal.h
index 7f360bb2b6ab..49eda779439a 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -1008,7 +1008,8 @@ void mlock_folio(struct folio *folio);
 static inline void mlock_vma_folio(struct folio *folio,
 				struct vm_area_struct *vma)
 {
-	if (vma_test(vma, VMA_LOCKED_BIT))
+	/* As with mlock_pte_range(), ZONE_DEVICE folios are never mlocked. */
+	if (vma_test(vma, VMA_LOCKED_BIT) && !folio_is_zone_device(folio))
 		mlock_folio(folio);
 }
 
@@ -1030,7 +1031,8 @@ static inline void munlock_vma_folio(struct folio *folio,
 	 * mlock_vma_pages_range(). An unmap racing with the walk must still
 	 * munlock folios the walk has already counted.
 	 */
-	if (unlikely(vma_test_any_mask(vma, VMA_LOCKED_MASK)))
+	if (unlikely(vma_test_any_mask(vma, VMA_LOCKED_MASK)) &&
+	    !folio_is_zone_device(folio))
 		munlock_folio(folio);
 }
 

-- 
2.56.1

