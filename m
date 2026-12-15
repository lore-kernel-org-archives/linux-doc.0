Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349683;
	b=CLae3puwGBdUsllSS/sdfK25Iy0j69JJvzg8b3iAboacazALhx5jPcApc5Rt5VQGNp0c
	 OJh4jHeGKiZd9UdCfDP50YaN7VZ+09KzExjf8WmDYHm41iOd9MXxtaKLGH/z60J3Q6Q+9
	 NJXALmbNSMjWCI1XP7Zsc2c6R7h1cWLzBalkmNDfSRQjAtX63blkoGZLiPaaxn+ppin5s
	 W3D7pvGIkrMNA7RCJ0ypHhLEbhH/SkHpp7UtdtrwmRuJpwfWsFUs06QJ7fdGg/mw4ZGW2
	 t7/u0Dp7pCWNzmAHtU+bzfGD4oJjjfBdF+Z/ISSVRpNzUk7eSFxyWGwxCUry90iJ2bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349683;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=nxGpWquVMxvxlh6arzjwJpJMopzB6JyQ+UKSQCs9214=;
	b=GlVHmdLc0MuwzsWbvBI2ZQIfE9QJHZunog1PYkWY1z9dt9asn/qHkRMx6yOJyfYFi+nw
	 c1900XvkY2EZEZZElqK4Pgkfsz3CMPSZWWrlO3CVXKHtDisomhcNaMnB2A/+PG10hVNIp
	 fMJ55sMB0/Diq3UnZm06taCESkuvz2xuHsmTTLwitCeyjQzX1iFk2hk2AdNANOg0IFPE2
	 G4ZlWiSXJlRj+SlE/rw2Ia4xlx8l7v39X7YBYEgX5ixgEvbexm3BGOrH5fAFMEiACdulT
	 ACAAops1rIp7X275NxQ05Tajp/RTlMycj86Sr0xkEHSjshRwkRi6MBptj/VnWKIHfQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TffQVxEm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59DFF606A31D
	for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 15:48:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TffQVxEm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E0DE1F00936;
	Tue, 15 Dec 2026 15:47:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797349683;
	bh=nxGpWquVMxvxlh6arzjwJpJMopzB6JyQ+UKSQCs9214=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=TffQVxEmhRByO7ivHZQ/0dzbFzAlbh6eizmKtkvQKDOwcAixzdDNuU0m1m3xp6foK
	 oQXKGDJj4adwDFN/UZtoJmNCbfL2MR+SnuvNwuws3loTtqblPB7GgqImYa23lVl6Xd
	 Pjn44CdkwzPSJSgkVM1Ri6wuYI+9siQJXzVU5d0JfaPG+zSwUE8i707TJS+huFKnVv
	 Lo53hXdt4TUfz8kW4HPK16WRWrhS67Nm6x2V1dCXz1z5LBmrtYwuaSHYuD2WWUZ+EF
	 r9Xdor/QvGkBtvWmkwwXJsJV+xL9oXV0J01Eqf6QMfDeC4bWFuJ4g34gpu/UpvWOdz
	 ivFKwUCrCnVJg==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 15 Dec 2026 15:47:36 +0000
Subject: [PATCH 2/4] mm/mlock: don't mlock ZONE_DEVICE folios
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
Message-Id: <20261215-some-more-ai-fixes-v1-2-e6449ef993cc@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1330; i=ljs@kernel.org;
 h=from:subject:message-id; bh=cc9uImXyIsw2Kxall6GRBZLSlipoRBW7gg/aYi6qoCU=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLIVE2X2dS3RUrEIWccx2y+yQtLwXGa/SruBwdEo4fsfx
 JmcXRQ6SlkYxLgYZMUUWZ5/Ed8fJBI2r/OCvxvMHFYmkCEMXJwCMJEjGxkZ+p/f5zKYcqjxJpNE
 jOL5wI+Xz67Nfnum7aXv3B1G1xbN4mZkWGL8clG41vJvMS5bVugGxVe//deavMv5Rv/Mv5mPmE/
 f5QcA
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

Fixes: a5430dda8a3a ("mm/migrate: support un-addressable ZONE_DEVICE page in migration")
Fixes: 3218f8712d6b ("mm: handling Non-LRU pages returned by vm_normal_pages")
Signed-off-by: Chris Mason <mason@kernel.org>
[ ljs: drop documentation change, trim commit message ]
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 mm/internal.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/internal.h b/mm/internal.h
index 7f360bb2b6ab..823b35ab638c 100644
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
 

-- 
2.56.1

