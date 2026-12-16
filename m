Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443560;
	b=d+XSZG3/WS7Exu6b+Cqhp46JXOVD1o9enr2I7umuDxKCLmfExnIcCVj+1o6PyfrNROCY
	 CAJY8nME/axtCMMZN66OVPLsBvSoWdYFGxKjznOacH2jX4pRA+sNJDH4Y3FB16QNys1qH
	 H4DpUFZx0cmXPJfIxlIPcowG2b7hRUGAuB+J7leruniBK7+bG3lU739sPBdbjGUcaYfn5
	 nfjv3+udVKoST+jjGFgA3/I0nYd05ulCRfpI70gB8+ejZfRVoDlJ4UFgVRrvMjWo0PEEU
	 z5R0TDjaezDw4SHL7Me1mY3P1RP7c/1aEg+uyUsMHHcUTBysS0VQ0I7xiaAKy02NdFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443560;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=22/HFWXIb05kRFyBvu+vfxd/jFSmwB5o3U90z4Q93Vc=;
	b=McusdQpFWEYKfV1UEcvS8y7PY8hscID9cblLhGPXAIJ/wBk8xBz55hw875mVkjRJSQQu
	 8NH2fKJ70H3gO2UuW/C0KZI0S7J44MJhKaNy96y3WGaKveagTzrndB/ou8OBDCrz7zQlD
	 koLr1TmA5YaZ9fetvXxo8PgJ9d4hbs4kFmlaTECfB/8Oe7P65SayJF9sk5yIUL7Ap1WaB
	 0iCSg9gPTqfHHu27mqbSx6TNmOrEBioYOm02CsovARxhku5oJZiRlwlqkN+1hvmVWWOMN
	 hV+EKkg1rIfPMo3pAxHH7sIoBNqyvX8UVUtfYIh2W5DdKwoIBNl0Sc4NrpR8E7XD9Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pj1HqmZd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9032C606A32C
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 17:52:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pj1HqmZd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D87521F01565;
	Wed, 16 Dec 2026 17:52:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797443560;
	bh=22/HFWXIb05kRFyBvu+vfxd/jFSmwB5o3U90z4Q93Vc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Pj1HqmZdQuNxYe/FYW1c2XL7UWoSKgbJDy1AlJkN4gObxFyKXW12s8ZLj0iYR0WED
	 JQsWSBxYkD9Zdw4pMxSuZNkrnqyjaIb/f3Ip/mQgKKAOuLzAUFCMX/auAG0eVX80te
	 HTbK9y1Vovq/d/HMCSKCyOrG26tZezm9Qv63JozQdaTVKoiV4CEVrMfKN8XAczh5G8
	 TXDSpjWrtfqSMsNYqeSen6+T+biM98pPJd2TFJ4BP8FK+911kPEEF+X0b5FsSBohL5
	 Xzd1IDR0M6KkYb/mZd8JBadgUCY5iVa36rO2g2qEOz257Mdeb3/ckCBodQADqsBvwk
	 aQaqu8IAHDYXg==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Wed, 16 Dec 2026 17:52:06 +0000
Subject: [PATCH v2 4/4] mm/madvise: stop MADV_GUARD_INSTALL on a fatal
 signal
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
Message-Id: <20261216-some-more-ai-fixes-v2-4-547e9a8dd805@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1020; i=ljs@kernel.org;
 h=from:subject:message-id; bh=HxJwIcRSvTsgleGq4QmmZDnfKhHO5ZbS0FUB5E8jqLc=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLKVzp98Ez7ZYZ7qmZX/111nK+XRu6Wk19V579hnN62r2
 jFl842XdZSyMIhxMciKKbI8/yK+P0gkbF7nBX83mDmsTCBDGLg4BWAiMlsZ/kf/1glXz3tu3bLv
 ZeOyBSeKrK/dXRdptWzbThdlXU3tI2cZGba/XVt9cNHHI587Htk/dBfz2rC5cZe+4vnG35YJLfd
 6p3AAAA==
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

