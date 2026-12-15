Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797309379;
	b=CIhkr9A6MtK6MZgqpzOJytiJVV0QHmh2WAzwjHNaTi1NffIY1WeVULI0qVH4V7bzWK9o
	 ya8CXsn6L+zdc0y0tOvDzsKP0Gjn8m7wDb3ly8URuPJNGZepO/6pWyxJPSTU9pdfbiH3A
	 4Yuu3tBmh7nX7o7pNKmAFgc9BiILMQxPSCnXJyZWBfMW3v3lwmF+CidaaYLS1ZwFaNRxi
	 oI7pWQ/OJbxPSgGWePvojsBdniyKUSk2yB9rayKiz009dCkHI09Vx3a7X7Dff0WSnbitq
	 /CNGvEPRFSApNZMAciD8Hr8y3oZSuJGknA4mlvoOKYeIkXOZBFooq+tKmv7PJ03AlnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=IH6hYmYHxzAkBsJFuX+aaXtM5MDQKsR7UnMdUw7p/sQ=;
	b=JweeVGx5z9pz1/dNOytLYCXo78mwAp+sT03Asl27ct/tTzJmII5EvMxmPYsjwRoHmbFH
	 vL12XaFqdRHVW985BQDWKYpffjmzGj6jQHsf+bajsclBABMW7YIcaBIDGt2LsTtKhO73N
	 fOX3u3Ld8p3a+lxfBtLnU1/sRc9w06L3XY/x0SZV0Q8qTxlvRRiao6emS9tlr2CiQyCIL
	 loIOlDUS8RVL6lmhq8vxbttwHd4VFpL/2Oxpg+y26BUzm9DYrlyiHXUHzY+RKvfM/vPoU
	 2mbz00SOBzahODZ0IthT9FInD87XaviZUp1IRe2wdQ1fhqz2xX1g8OP5d7vb5ftXidg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w91ftTi1;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CEBC606A31D
	for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 04:36:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CEBC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w91ftTi1
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f47a869962so1750575ad.3
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 20:36:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797309378; x=1797914178; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IH6hYmYHxzAkBsJFuX+aaXtM5MDQKsR7UnMdUw7p/sQ=;
        b=w91ftTi1rNAJugy2X+FJpysV5Gf7hGb57IDuF7OXne0JsnJv0llsTTrLawFoLiG+vq
         UQhO9EJluHD/zcQLDjGmrhuP7KxO1IvTtVGp0HRvwXihIQ3DyK2nNlL8up4eVp0Mq3dk
         TSqS69nEWWAc8fpggtXO22qCSJUOyFVmJHEVIFs/Z38j93PFzVu5zzCnOpWMJUNLi5N7
         pg9srYfMowtZ0M4BYOjpdyH9BI0pIFRrN+ew7NxlO8GcbjqxnRcyEdB8zdhL2E6K3LmE
         2cge3PVjtE1gpy2y4qk+gCjnN/l0jOGCsY70MQj8h4i9hW0i/AX2fjbFqwGf2IxYbqXN
         rzWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797309378; x=1797914178;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IH6hYmYHxzAkBsJFuX+aaXtM5MDQKsR7UnMdUw7p/sQ=;
        b=Tw3/3nJashZcOJ+9rNz86aslVtUwE1tyOOBCpy2qL3mP0d/XQv9EdIBp4GTrEMnW1j
         uz36tLZksg797iUvEZyRWPGkU8EpocOm6alClYYdSSy3G8IavKAx4OOy5foH9KFWev5L
         gYZqV8e02Tfd3k64bfD+jiqrl34DhzPhlp0ZQDO+DMsoouoqbnSR02km1OOkfWr5wlb4
         BnW5UccGF9kz/kgBAhtqWjYk6uCx+zZAwGd7ONZ7kIn4peIl4qc8yuodCAOIyvC4hLGz
         Ker511yfgXDGeDB+hX0EMXSmfcSmLfg3zTa73Tw8b9ObUQixB0k1RS+AsT8nLu298Dte
         evPA==
X-Forwarded-Encrypted: i=1; AL+hErEkOX3+xmlt4typTToTlgBtDTh/yVk/hfK19VAJxWjL2t+oRP3o6pOvu5cn7R4dOqDCtthVj/HWTXM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfQPbe5OSVXFeTEe8OTfJ4Xj+ihlZt/canhU9oAcmhFfMlt1cm
	yWnvUQyAxxyep81KXyRTBofUa1PsLL8IXpladqSd39wdJ0af0FLkuG86
X-Gm-Gg: AZFdTZeqqcGDfMzehdRDqP2qv6E/tGvZEBYTHkBCtLtfTJuXVacd+xDhpcBy8PNZskc
	vBO6AYcsXINttiRhpnUThO5Kfo5jWc8n1YlyARTfl1esKsXJHi6w80uco9/5OxTUokxWGRrQMBm
	WuI1iInjJXhdlWt1myc+89BIdOWN2OSeBlFgPERGv7jASX7OTKJ8Z7d7I+5f4GMfBbUQA9Onnlo
	n82V4Y/hIedjArGF13B0lQr+fMdI/YzletBziUpqeWbpuk9bs6smjfJ+bqONVn5D8fIkctZ1A/t
	znd1Pr9dFgeQWwdBpdpl9zX8f9tSSkMYeHA53l+lsZBm+JskYwfXGOFWPzMkLw7H/cX4lh8fMxu
	TuGNfZfGE/nc72Wq72+cLdPDoj8HLyvWYSIvC4KOUZ+iBCp51ToUdjLhCBhF5CnB7IETG/w88Rb
	DX10UcTDs89x10mJDjMTJypr6RT/GxMKGLopmZmG7j/hbnnCGjtT8RA6TIpNBlfD66Ux3+Pd05Q
	0/nJ2z6rCFvDdPAOTtZfbbeiey3VYPWWTxznJW0vnBZcjJeRZRTdvHNt2ZRKwTKqul05mqK81AM
	meUNszP5yzYEwVjhh9aUC6pLgOSXn0cXwur3Z+jQUk2RDf39o49MZAzk5gtE5hS96RdxOk7I5uG
	KTKUpz65PmCH7NCbRFu4MJtavGIEUbSK94+hfXlzfLY4W0ps97ZFiImHIPVtSfYMSVGOfSJItHj
	O2Ow==
X-Received: by 2002:a17:902:db09:b0:2f0:a586:81d9 with SMTP id d9443c01a7336-2f4a93e1fdcmr73767365ad.50.1797309377369;
        Mon, 14 Dec 2026 20:36:17 -0800 (PST)
Received: from localhost ([153.61.198.245])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc9effsm4768345ad.67.2026.12.14.20.36.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 20:36:17 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 04:36:16 +0000
Message-Id: <DNL100ZAB8EB.1W7WIL156OMDI@gmail.com>
Cc: <kasan-dev@googlegroups.com>, <linux-mm@kvack.org>,
 <linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <bpf@vger.kernel.org>, <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH 0/4] kasan: share shadow pages for sparse vmalloc areas
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: <rx@enzoventuri.com>, "Andrey Ryabinin" <ryabinin.a.a@gmail.com>,
 "Alexander Potapenko" <glider@google.com>, "Andrey Konovalov"
 <andreyknvl@gmail.com>, "Dmitry Vyukov" <dvyukov@google.com>, "Vincenzo
 Frascino" <vincenzo.frascino@arm.com>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Jonathan Corbet" <corbet@lwn.net>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Uladzislau Rezki" <urezki@gmail.com>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Shuah Khan" <shuah@kernel.org>
In-Reply-To: <20261213-kasan-sparse-shadow-v1-0-9d0de5194925@enzoventuri.com>
References: <20261213-kasan-sparse-shadow-v1-0-9d0de5194925@enzoventuri.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, Dec 13, 2026 at 02:59 PM Enzo Venturi via B4 Relay <devnull+rx.enzoventuri.com@kernel.org> wrote:
> Share a single reservation-private shadow page across the interior of
> eligible sparse vmalloc areas, retaining ordinary writable shadow at
> the boundaries. Update the shared page in place during activation and
> removal, preserving poisoning without replacing PTEs or adding data
> TLB flushes.

The problem is real. It hurts bpf CI.
But 1019 lines is way too much for it.

Why does the page have to be private?
It differs from a page of zeroes in two windows only:

  window                           who can hit the poison
  -------------------------------  -----------------------------------
  inside get_vm_area()             nobody, the address is not out yet
  free_vm_area() until the purge   a late access, that's a kernel bug

KASAN has a read-only page of zeroes: kasan_early_shadow_page.
kasan_add_zero_shadow() maps it at run time already.
Without CONFIG_KASAN_VMALLOC it's the shadow of all of vmalloc space.
Lets map it as the shadow of a VM_SPARSE area.
Lets also align the area, like MODULE_ALIGN does for modules.
Then the area doesn't share a page of shadow with a neighbour.

  the series                                 with kasan_early_shadow_page
  -----------------------------------------  ----------------------------
  alloc_page() per area                      the page exists since boot
  try_get_page() per pte, owner reference    no refcount
  FOLIO_REF_COUNT_LIMIT fallback             gone
  write via direct map, dcache fallback      nobody writes the page
  VMAP_KASAN_SHARED, kasan_shared_shadow     the pfn in the pte says it
  head and tail with writable shadow         the area is aligned
  unmap, flush, free stale shadow pages      memset() them to zero

The diff loses the KASAN report in the second window.
The ptes of the area are cleared there. A late access is a page fault,
unless TLB still has the entry.
An access to the guard page is a page fault too.
imo that's fine for VM_SPARSE, but it's a call for KASAN maintainers.

Here is the diff

diff --git a/include/linux/kasan.h b/include/linux/kasan.h
index c1ac797..e9bffb4 100644
--- a/include/linux/kasan.h
+++ b/include/linux/kasan.h
@@ -693,6 +693,34 @@ static inline void kasan_vrealloc(const void *start, unsigned long old_size,

 #endif /* CONFIG_KASAN_VMALLOC */

+#if defined(CONFIG_KASAN_VMALLOC) && defined(CONFIG_KASAN_GENERIC) && \
+		!defined(CONFIG_UML)
+
+/* One page of shadow covers that much of vmalloc space. */
+#define KASAN_VMALLOC_ZERO_ALIGN	(PAGE_SIZE << KASAN_SHADOW_SCALE_SHIFT)
+
+int __kasan_populate_vmalloc_zero(unsigned long addr, unsigned long size,
+				  gfp_t gfp_mask);
+static inline int kasan_populate_vmalloc_zero(unsigned long addr,
+					      unsigned long size, gfp_t gfp_mask)
+{
+	if (kasan_enabled())
+		return __kasan_populate_vmalloc_zero(addr, size, gfp_mask);
+	return 0;
+}
+
+#else /* CONFIG_KASAN_VMALLOC && CONFIG_KASAN_GENERIC && !CONFIG_UML */
+
+#define KASAN_VMALLOC_ZERO_ALIGN	0UL
+
+static inline int kasan_populate_vmalloc_zero(unsigned long addr,
+					      unsigned long size, gfp_t gfp_mask)
+{
+	return 0;
+}
+
+#endif /* CONFIG_KASAN_VMALLOC && CONFIG_KASAN_GENERIC && !CONFIG_UML */
+
 #if (defined(CONFIG_KASAN_GENERIC) || defined(CONFIG_KASAN_SW_TAGS)) && \
 		!defined(CONFIG_KASAN_VMALLOC)

diff --git a/mm/kasan/shadow.c b/mm/kasan/shadow.c
index d286e0a..05313eb 100644
--- a/mm/kasan/shadow.c
+++ b/mm/kasan/shadow.c
@@ -465,6 +465,64 @@ int __kasan_populate_vmalloc(unsigned long addr, unsigned long size, gfp_t gfp_m
 	return 0;
 }

+#define KASAN_ZERO_PFN	PFN_DOWN(__pa_symbol(kasan_early_shadow_page))
+
+#if defined(CONFIG_KASAN_GENERIC) && !defined(CONFIG_UML)
+static int kasan_populate_vmalloc_zero_pte(pte_t *ptep, unsigned long addr,
+					   void *unused)
+{
+	lazy_mmu_mode_pause();
+
+	/*
+	 * No neighbour shares this page of shadow, hence no lock. An earlier
+	 * area that ended in the middle of it left it mapped and poisoned.
+	 */
+	if (pte_none(ptep_get(ptep)))
+		set_pte_at(&init_mm, addr, ptep,
+			   pte_wrprotect(pfn_pte(KASAN_ZERO_PFN, PAGE_KERNEL)));
+	else
+		__memset((void *)addr, 0, PAGE_SIZE);
+
+	lazy_mmu_mode_resume();
+
+	return 0;
+}
+
+/*
+ * Map kasan_early_shadow_page as the shadow of [addr, addr + size): all of it
+ * is accessible and nothing can poison it. Both addr and size are multiples of
+ * KASAN_VMALLOC_ZERO_ALIGN. kasan_release_vmalloc() undoes it.
+ */
+int __kasan_populate_vmalloc_zero(unsigned long addr, unsigned long size,
+				  gfp_t gfp_mask)
+{
+	unsigned long shadow_start, shadow_size;
+	unsigned int flags;
+	int ret;
+
+	if (!is_vmalloc_or_module_addr((void *)addr))
+		return 0;
+
+	shadow_start = (unsigned long)kasan_mem_to_shadow((void *)addr);
+	shadow_size = size >> KASAN_SHADOW_SCALE_SHIFT;
+
+	flags = memalloc_apply_gfp_scope(gfp_mask);
+	ret = apply_to_page_range(&init_mm, shadow_start, shadow_size,
+				  kasan_populate_vmalloc_zero_pte, NULL);
+	memalloc_restore_scope(flags);
+
+	/* The next area at this address writes to the shadow that it finds. */
+	if (ret)
+		__kasan_release_vmalloc(addr, addr + size, addr, addr + size,
+					KASAN_VMALLOC_PAGE_RANGE |
+					KASAN_VMALLOC_TLB_FLUSH);
+	else
+		flush_cache_vmap(shadow_start, shadow_start + shadow_size);
+
+	return ret;
+}
+#endif
+
 static int kasan_depopulate_vmalloc_pte(pte_t *ptep, unsigned long addr,
 					void *unused)
 {
@@ -480,7 +538,7 @@ static int kasan_depopulate_vmalloc_pte(pte_t *ptep, unsigned long addr,
 		pte_clear(&init_mm, addr, ptep);
 	spin_unlock(&init_mm.page_table_lock);

-	if (likely(!none))
+	if (likely(!none) && pte_pfn(pte) != KASAN_ZERO_PFN)
 		__free_page(pfn_to_page(pte_pfn(pte)));

 	lazy_mmu_mode_resume();
diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index a4c22c5..86eb4e8 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -2044,6 +2044,15 @@ static inline void setup_vmalloc_vm(struct vm_struct *vm,
 	va->vm = vm;
 }

+/*
+ * Nothing poisons a part of a VM_SPARSE area. Its KASAN shadow is all zeroes
+ * from get_vm_area() to free_vm_area(), and kasan_early_shadow_page backs it.
+ */
+static bool vm_zero_shadow(const struct vm_struct *vm)
+{
+	return KASAN_VMALLOC_ZERO_ALIGN && vm && (vm->flags & VM_SPARSE);
+}
+
 /*
  * Allocate a region of KVA of the specified size and alignment, within the
  * vstart and vend. If vm is passed in, the two will also be bound.
@@ -2148,7 +2157,10 @@ retry:
 	BUG_ON(va->va_start < vstart);
 	BUG_ON(va->va_end > vend);

-	ret = kasan_populate_vmalloc(addr, size, gfp_mask);
+	if (vm_zero_shadow(vm))
+		ret = kasan_populate_vmalloc_zero(addr, size, gfp_mask);
+	else
+		ret = kasan_populate_vmalloc(addr, size, gfp_mask);
 	if (ret) {
 		free_vmap_area(va);
 		return ERR_PTR(ret);
@@ -3278,6 +3290,12 @@ struct vm_struct *__get_vm_area_node(unsigned long size,
 	area->caller = caller;
 	area->requested_size = requested_size;

+	/* Like MODULE_ALIGN: don't share a page of shadow with a neighbour. */
+	if (vm_zero_shadow(area)) {
+		align = max(align, KASAN_VMALLOC_ZERO_ALIGN);
+		size = ALIGN(size, KASAN_VMALLOC_ZERO_ALIGN);
+	}
+
 	va = alloc_vmap_area(size, align, start, end, node, gfp_mask, 0, area);
 	if (IS_ERR(va)) {
 		kfree(area);
@@ -3292,7 +3310,7 @@ struct vm_struct *__get_vm_area_node(unsigned long size,
 	 * With hardware tag-based KASAN, marking is skipped for
 	 * non-VM_ALLOC mappings, see __kasan_unpoison_vmalloc().
 	 */
-	if (!(flags & VM_ALLOC))
+	if (!(flags & VM_ALLOC) && !vm_zero_shadow(area))
 		area->addr = kasan_unpoison_vmalloc(area->addr, requested_size,
 						    KASAN_VMALLOC_PROT_NORMAL);

@@ -3384,7 +3402,8 @@ struct vm_struct *remove_vm_area(const void *addr)
 	debug_check_no_locks_freed(vm->addr, get_vm_area_size(vm));
 	debug_check_no_obj_freed(vm->addr, get_vm_area_size(vm));
 	kasan_free_module_shadow(vm);
-	kasan_poison_vmalloc(vm->addr, get_vm_area_size(vm));
+	if (!vm_zero_shadow(vm))
+		kasan_poison_vmalloc(vm->addr, get_vm_area_size(vm));

 	free_unmap_vmap_area(va);
 	return vm;

pw-bot: cr
