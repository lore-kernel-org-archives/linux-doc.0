Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349698;
	b=5KGoBdznvB5ck4AbMCW0ArY1iRL7tsSZSdnzxuGTlPu9LTfb+KrVDMegP2ouUON9N4lS
	 CXifqaMdmrGctQ7HKfbqja+il5Mct0SvVrZrwcBlCLW7H48e+mjDhYvaakVajHoCZdVyY
	 lw1kfh/xHyaF9kMoBuK4IOBYoKxNyDJdtn1pGNqQ3q5fRz8gidiAsmxJPEy9hBLqEo2ks
	 swxUHZrcZ1NrrMjT9Jcn2/Kg2tA+yxymHvlfj8oHT75osMe7r7j5StbGYyJPQCzrQrgRT
	 vcBKSh6s0eesypEjmOsq0rNULpgpBk3zJkNaR92jmkIRBfzZAvegaSsoHhVchdN1H/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349698;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=22/HFWXIb05kRFyBvu+vfxd/jFSmwB5o3U90z4Q93Vc=;
	b=rL0xIl34Pwzups6jcPh8HJP4ogAS/HXlAOTHW/D6adJeQbHK/6/tidbgRVgHg6Y5JG0r
	 fQ8qMrevb5On40xS9F0DH9kyt6PzqWwE4fH2Dcn2X1xtHCB7XSi/NbNOTtHW4W1xoSOKY
	 Rg2F1mWHi2XSvnhOiWmx2q2KWgGKqPPBVBQf02mCtIMe3OAnQtdy9z9c4HH9skBngsfIR
	 FSwrvRlWC869ThlAdxBVbNguDtOMdfaUaAxpHABE0cNsiRXe6oOPcgS06Xi55CUssAvL7
	 nE2vLTw0lssX+vSg1by78Zo/bTILN73pMqsjJ4KeP2mfT36I3wf1OKAxVEIGGd4GmgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fflZVD7d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74075606A31D
	for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 15:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fflZVD7d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 099B71F00936;
	Tue, 15 Dec 2026 15:48:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797349698;
	bh=22/HFWXIb05kRFyBvu+vfxd/jFSmwB5o3U90z4Q93Vc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=fflZVD7dZSgG3OA+oNmSts4N1gJNZf8PMMYuhlmfzdjBcNSPjVDZJDW7eTd1ba9yt
	 9X4mvZbvS5u/xKY656Hw/jIOT9IzmSSRvllEcIGT32U5uB9FTz4goRsB0I1HuS7+xn
	 FGTec7oYGtJaA6FWsLIE0MJSzs/F9m22FjljfIL/eC4nRrKRmoDLzKukGHa3A6J/dV
	 8NG0QTeZIB7iGID+M0dL0w0B1WhkhWjR0hKe67OMkRMB7RcrF1cIofkA7k7QfnLT4J
	 BLVcsKjCqiYTyffMNRGiSLeVOO4vZKVvsD1u+QyTLT3HxCB837EvI+a+5ty5oMWVnf
	 lpkj2BwBM2KwQ==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 15 Dec 2026 15:47:38 +0000
Subject: [PATCH 4/4] mm/madvise: stop MADV_GUARD_INSTALL on a fatal signal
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
Message-Id: <20261215-some-more-ai-fixes-v1-4-e6449ef993cc@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1020; i=ljs@kernel.org;
 h=from:subject:message-id; bh=HxJwIcRSvTsgleGq4QmmZDnfKhHO5ZbS0FUB5E8jqLc=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLIVE2WPHRLySr47s7v47YfvsXaT0isK99lPmPDPoYNn9
 S65deFLOkpZGMS4GGTFFFmefxHfHyQSNq/zgr8bzBxWJpAhDFycAjARuYmMDPN9/vwV4HAyWLn9
 w5c962qDXJ/cedvNu6j0S8n8fTz3XzozMpyRuNRSqPIoaXv0DW4/ydViMvd2vw4VTTl+Xb9a9vC
 BNh4A
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

From: Chris Mason <mason@kernel.org>

madvise_guard_install() walks its whole range in one go, allocating a
PTE table for every empty PMD entry, and nothing in the walk checks for
a signal. A killed task therefore populates page tables for the entire
range before it can exit.

Bail out of the walk at each PMD entry if a fatal signal is pending.

Fixes: 662df3e5c376 ("mm: madvise: implement lightweight guard page mechanism")
Signed-off-by: Chris Mason <mason@kernel.org>
[ ljs: trim commit message ]
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 mm/madvise.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/madvise.c b/mm/madvise.c
index d59d1ef7581c..1a204d907d6a 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -1113,6 +1113,9 @@ static int guard_install_pmd_entry(pmd_t *pmd, unsigned long addr,
 {
 	pmd_t pmdval = pmdp_get(pmd);
 
+	if (fatal_signal_pending(current))
+		return -EINTR;
+
 	/* If huge return >0 so we abort the operation + zap. */
 	return pmd_trans_huge(pmdval);
 }

-- 
2.56.1

