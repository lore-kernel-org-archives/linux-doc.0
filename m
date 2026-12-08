Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701566;
	b=2dVJyzjMFkKQntn19lZ3GWkKMeCd66A37kPI2ixcPbNoGU7PparbqmvWzzR84ZIH6Y+p
	 4uoMw6IOxyX4tcETF1jvwH74/KLt0bNbBFBBNLvCJ84uvGgBVZVLLvjivXLNgbWYCsNiJ
	 cluvjjE/xocPE/6PkOcpbWqnkRWkcorgQKariYXlRPORwrPkCTtZ7uhz5gAbukqga2kwZ
	 V52mgBT1guCyCawlVW6BEhTnns6son3y3IRmaxvSTHYmqn9ErH9EDUHtq8WDQbzazeH9Q
	 J8V+ypiAq0YEMYMZB0QGayw7FsU07dVPE7tPuJGMTUxXHZs0dMMHHqjO+/YVy6xHmXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=luU9zIZldZrbeNRaGe0REJcj4vpCgO0p20D5zm7dcO0=;
	b=477LxVHpknduct4kTUpyb6TYgsXy68fsLqFkoFtTUZ80okFdiln0KKLKQxOFAQbvUAzF
	 y/aX0nkJph44eU0nkUqQmQdfhrFF3cUFP+a8A/WqQPjZ3y3XHyiVicP2jq5lJDgm+Wl0o
	 wpwTDCYj6PtnG0pJ0bzGk+WqkA9IN8Vx59ehbiYHAH8wyqMmH1CWaw7FLzaJ2DzHDLPRB
	 +IYuzmQHDhiHPnwswosmoSnpcjTQc5tKOHAyto0aqCqT/f+l/JKdSbbMfi1vBvL7Kg7ZN
	 EVZ+/ZUzDFbSDNUtoUc1ph/kw88aWjn+RyxsYbvOGpmJExX6NuR1giFeaMeNnSoGV+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Eg2Td4rV;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A93CE606A334
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 03:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A93CE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Eg2Td4rV
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo341734f8f.0
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 19:46:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796701564; x=1797306364; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=luU9zIZldZrbeNRaGe0REJcj4vpCgO0p20D5zm7dcO0=;
        b=Eg2Td4rVH+dsY9Fjf/YC8CiVSaUYgnpT7RmSC3wJR/mT+kRzwMQVukhXstg0mFEwoD
         fSEBrayOdyWnNX7QiwO5BMGjepsx/2/tc9Ruw0Uo4dDqcnx41Ww9+qyv/lH4jBZKBrMj
         ibkhscu3cnoU4zbrp3gwRWoqhUw0VbxUAKBzQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701564; x=1797306364;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=luU9zIZldZrbeNRaGe0REJcj4vpCgO0p20D5zm7dcO0=;
        b=kzrMR0yxvELvqvP7F5GlHKtwMSBwuPrsJi5fK3sBZ1ij8oAfq/xuiSDQR2mG2C+aoV
         k27gN0h8spfH3dn2qz2EB9n5zQgYGlMEqcKQuei2CH3S5S6qCQIyW5/ORwOQZeMHgU7U
         0y2WbkmJYnbehg6RPBK67qBQ6qIFtrtzs7ZMwIWW34dVFfbGhBeP0+zV4lw/ouhrlvPV
         Z0ZwBitbxk4A+6Zg2uqBta3ImiMfJ2J7PDgsDjOM9Wg3qjptXkmjT7Dc5SNWGY+qdOJY
         GWyvW8JZNBC0YJ9UfrWWE7QCgihK0DGwy8p0NXiH/3UboeU5yIQzbC9zfBLnOEkTuiL9
         xFUg==
X-Forwarded-Encrypted: i=1; AL+hErHH0BG0TpXfBZNK/2RPOpAV6gsoHxi8VBWTXojXnDPqboOQMXzfIyyQ9Hq/hQZRlqRPnXDmbWv1IK8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXG/At6Y604fycbytBcW5uf7+3P/fYjCiuD9khvrJ034KuxP/o
	QbKGQ/TUvzypv6BFQErbcV1uklWdPviLmmAZ+a3a4u7Rg8xnHBhA8Pgox3QNqbcN02A=
X-Gm-Gg: AZFdTZcDekdMTeulYRjusQRc3Kqw7hcUa2Epr7tq2X+mmEAi1NKP6pTv2uxW8diZ8PA
	D1+vU/+/YDsEFyuBnkGKlzLNLidKerCG2FSL/xMuSdByMds7hf0Jva6km2+0RXNKJpuixOK4hm6
	94QIFVzy+OzdVsrx0hMNY4+J0GsWsRw87T/ff0i3TTRKcd/1qf8elSsQTWusgPC97ITPYZcM18G
	ykc3CPw3WJAbJBN/rpmsR+wg88SMY8e0qyQPgegfiV1yEl8xsuptwZpICOO/LVL/FN5q6bVWgHo
	HuxUecX0W10vKPnBPfxsKUS0mZI5V29+qOlAKBr17hUkYYkdazZ0Fn6adnDmTUWEVhF+nJTTRbF
	KW5ZcVKyiNsi4N0B/5LnMmoTJGQiZ/ZaWUEtVwdJLjOn6aFq78DlnxfovwheeZSosFsxmCNzTeI
	Qo5/H9fE/LRc+MWlzewPCKZIMaZbLXPR+M4TY+/5Iu5n+uZ7L5oRGcwJllgsdkDp/Sz3IFRGd+o
	On7wRWdyqFW8sa1F4cVBY4mMVAWP0O/lOm3H5RDGYns3MrmtQuAamNBEF/ChnEYvxNMlwB1yjQP
	zB8R8nK8DuVwyQdn4X3Y2GBI9xEHWjgxY0ynHEc9Imz077BknEp91ye2zB8HspHH/SJbckOncm8
	qhW3nOmo0vgVyhJpuDiXULzZxDxwO9y8QawT58fwf6TFwd6GgGf8Bb4E82mMxpxEVqzhXYa7vPz
	F2MNPpgeTdL8637bpW/FG+eyCdvUe0ZGVpVOKGMUWjGtRcI2YEcKBWIwzUTrePNFldIkooPrRd0
	/uCn0ix6Q==
X-Received: by 2002:a05:6000:4310:b0:4a9:6c58:178a with SMTP id ffacd0b85a97d-4dd81a59c7amr2776264f8f.12.1796701563470;
        Mon, 07 Dec 2026 19:46:03 -0800 (PST)
Received: from [172.18.0.2] ([37.120.207.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d6asm28557193f8f.25.2026.12.07.19.45.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:46:02 -0800 (PST)
Date: Mon, 07 Dec 2026 19:45:51 -0800
Message-ID: <bac553d5e37a66a8be2aa20714b8767230b442ef.1796692823.git.chris@chrisdown.name>
In-Reply-To: <cover.1796692823.git.chris@chrisdown.name>
References: <cover.1796692823.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 3/4] mm/mseal: remove VM_SEALED_SYSMAP
To: Andrew Morton <akpm@linux-foundation.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>,
    David Hildenbrand <david@kernel.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Jann Horn <jannh@google.com>,
    Pedro Falcato <pfalcato@suse.de>,
    Mike Rapoport <rppt@kernel.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Michal Hocko <mhocko@suse.com>,
    Kees Cook <kees@kernel.org>,
    Andrey Vagin <avagin@gmail.com>,
    Alexander Mikhalitsyn <alexander@mihalicyn.com>,
    Shuah Khan <shuah@kernel.org>,
    Oleg Nesterov <oleg@redhat.com>,
    Masami Hiramatsu <mhiramat@kernel.org>,
    Peter Zijlstra <peterz@infradead.org>,
    Jiri Olsa <jolsa@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    Dave Hansen <dave.hansen@linux.intel.com>,
    "H. Peter Anvin" <hpa@zytor.com>,
    Andy Lutomirski <luto@kernel.org>,
    Catalin Marinas <catalin.marinas@arm.com>,
    Will Deacon <will@kernel.org>,
    Mark Rutland <mark.rutland@arm.com>,
    Huacai Chen <chenhuacai@kernel.org>,
    WANG Xuerui <kernel@xen0n.name>,
    Paul Walmsley <pjw@kernel.org>,
    Palmer Dabbelt <palmer@dabbelt.com>,
    Albert Ou <aou@eecs.berkeley.edu>,
    Alexandre Ghiti <alex@ghiti.fr>,
    Heiko Carstens <hca@linux.ibm.com>,
    Vasily Gorbik <gor@linux.ibm.com>,
    Alexander Gordeev <agordeev@linux.ibm.com>,
    Christian Borntraeger <borntraeger@linux.ibm.com>,
    Sven Schnelle <svens@linux.ibm.com>,
    Vincenzo Frascino <vincenzo.frascino@arm.com>,
    Paul Moore <paul@paul-moore.com>,
    James Morris <jmorris@namei.org>,
    "Serge E. Hallyn" <serge@hallyn.com>,
    Jonathan Corbet <corbet@lwn.net>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-mm@kvack.org,
    linux-hardening@vger.kernel.org,
    linux-kselftest@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-security-module@vger.kernel.org,
    linux-trace-kernel@vger.kernel.org,
    x86@kernel.org,
    linux-arm-kernel@lists.infradead.org,
    loongarch@lists.linux.dev,
    linux-riscv@lists.infradead.org,
    linux-s390@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

__install_special_mapping() now seals system mappings itself, so
passing VM_SEALED_SYSMAP to _install_special_mapping() no longer does
anything. Let's remove it from the callers, and remove its definition.

No functional change.

Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 arch/arm64/kernel/vdso.c     | 9 +++------
 arch/loongarch/kernel/vdso.c | 3 +--
 arch/riscv/kernel/vdso.c     | 2 +-
 arch/s390/kernel/vdso.c      | 2 +-
 arch/x86/entry/vdso/vma.c    | 5 ++---
 include/linux/mm.h           | 6 ------
 kernel/events/uprobes.c      | 2 +-
 lib/vdso/datastore.c         | 2 +-
 8 files changed, 10 insertions(+), 21 deletions(-)

diff --git a/arch/arm64/kernel/vdso.c b/arch/arm64/kernel/vdso.c
index 50596dab23f9..542adc47cd02 100644
--- a/arch/arm64/kernel/vdso.c
+++ b/arch/arm64/kernel/vdso.c
@@ -127,8 +127,7 @@ static int __setup_additional_pages(enum vdso_abi abi,
 	mm->context.vdso = (void *)vdso_base;
 	ret = _install_special_mapping(mm, vdso_base, vdso_text_len,
 				       VM_READ|VM_EXEC|gp_flags|
-				       VM_MAYREAD|VM_MAYWRITE|VM_MAYEXEC|
-				       VM_SEALED_SYSMAP,
+				       VM_MAYREAD|VM_MAYWRITE|VM_MAYEXEC,
 				       vdso_info[abi].cm);
 	if (IS_ERR(ret))
 		goto up_fail;
@@ -254,8 +253,7 @@ static int aarch32_kuser_helpers_setup(struct mm_struct *mm)
 	 */
 	ret = _install_special_mapping(mm, AARCH32_VECTORS_BASE, PAGE_SIZE,
 				       VM_READ | VM_EXEC |
-				       VM_MAYREAD | VM_MAYEXEC |
-				       VM_SEALED_SYSMAP,
+				       VM_MAYREAD | VM_MAYEXEC,
 				       &aarch32_vdso_maps[AA32_MAP_VECTORS]);
 
 	return PTR_ERR_OR_ZERO(ret);
@@ -278,8 +276,7 @@ static int aarch32_sigreturn_setup(struct mm_struct *mm)
 	 */
 	ret = _install_special_mapping(mm, addr, PAGE_SIZE,
 				       VM_READ | VM_EXEC | VM_MAYREAD |
-				       VM_MAYWRITE | VM_MAYEXEC |
-				       VM_SEALED_SYSMAP,
+				       VM_MAYWRITE | VM_MAYEXEC,
 				       &aarch32_vdso_maps[AA32_MAP_SIGPAGE]);
 	if (IS_ERR(ret))
 		goto out;
diff --git a/arch/loongarch/kernel/vdso.c b/arch/loongarch/kernel/vdso.c
index 1edc8fb720de..c9ffc124bfb1 100644
--- a/arch/loongarch/kernel/vdso.c
+++ b/arch/loongarch/kernel/vdso.c
@@ -109,8 +109,7 @@ int arch_setup_additional_pages(struct linux_binprm *bprm, int uses_interp)
 	vdso_addr = data_addr + VVAR_SIZE;
 	vma = _install_special_mapping(mm, vdso_addr, info->size,
 				       VM_READ | VM_EXEC |
-				       VM_MAYREAD | VM_MAYWRITE | VM_MAYEXEC |
-				       VM_SEALED_SYSMAP,
+				       VM_MAYREAD | VM_MAYWRITE | VM_MAYEXEC,
 				       &info->code_mapping);
 	if (IS_ERR(vma)) {
 		ret = PTR_ERR(vma);
diff --git a/arch/riscv/kernel/vdso.c b/arch/riscv/kernel/vdso.c
index 5666cec180ac..4213de6afb9a 100644
--- a/arch/riscv/kernel/vdso.c
+++ b/arch/riscv/kernel/vdso.c
@@ -140,7 +140,7 @@ static int __setup_additional_pages(struct mm_struct *mm,
 
 	ret =
 	   _install_special_mapping(mm, vdso_base, vdso_text_len,
-		(VM_READ | VM_EXEC | VM_MAYREAD | VM_MAYWRITE | VM_MAYEXEC | VM_SEALED_SYSMAP),
+		(VM_READ | VM_EXEC | VM_MAYREAD | VM_MAYWRITE | VM_MAYEXEC),
 		vdso_info->cm);
 
 	if (IS_ERR(ret))
diff --git a/arch/s390/kernel/vdso.c b/arch/s390/kernel/vdso.c
index a905f989f910..a9dd3876e7fd 100644
--- a/arch/s390/kernel/vdso.c
+++ b/arch/s390/kernel/vdso.c
@@ -65,7 +65,7 @@ static int map_vdso(unsigned long addr, unsigned long vdso_mapping_len)
 	vdso_text_start = vvar_start + VDSO_NR_PAGES * PAGE_SIZE;
 	/* VM_MAYWRITE for COW so gdb can set breakpoints */
 	vma = _install_special_mapping(mm, vdso_text_start, vdso_text_len,
-				       VM_READ|VM_EXEC|VM_SEALED_SYSMAP|
+				       VM_READ|VM_EXEC|
 				       VM_MAYREAD|VM_MAYWRITE|VM_MAYEXEC,
 				       &vdso_mapping);
 	if (IS_ERR(vma)) {
diff --git a/arch/x86/entry/vdso/vma.c b/arch/x86/entry/vdso/vma.c
index 4bd3b22beea9..e49d4e4d7b67 100644
--- a/arch/x86/entry/vdso/vma.c
+++ b/arch/x86/entry/vdso/vma.c
@@ -178,8 +178,7 @@ static int map_vdso(const struct vdso_image *image, unsigned long addr)
 				       text_start,
 				       image->size,
 				       VM_READ|VM_EXEC|
-				       VM_MAYREAD|VM_MAYWRITE|VM_MAYEXEC|
-				       VM_SEALED_SYSMAP,
+				       VM_MAYREAD|VM_MAYWRITE|VM_MAYEXEC,
 				       &vdso_mapping);
 
 	if (IS_ERR(vma)) {
@@ -198,7 +197,7 @@ static int map_vdso(const struct vdso_image *image, unsigned long addr)
 				       VDSO_VCLOCK_PAGES_START(addr),
 				       VDSO_NR_VCLOCK_PAGES * PAGE_SIZE,
 				       VM_READ|VM_MAYREAD|VM_IO|VM_DONTDUMP|
-				       VM_PFNMAP|VM_SEALED_SYSMAP,
+				       VM_PFNMAP,
 				       &vvar_vclock_mapping);
 
 	if (IS_ERR(vma)) {
diff --git a/include/linux/mm.h b/include/linux/mm.h
index abd427c13640..e0d230456a36 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -568,12 +568,6 @@ enum {
 /* Temporary until VMA flags conversion complete. */
 #define VM_STACK_FLAGS vma_flags_to_legacy(VMA_STACK_FLAGS)
 
-#ifdef CONFIG_MSEAL_SYSTEM_MAPPINGS
-#define VM_SEALED_SYSMAP	VM_SEALED
-#else
-#define VM_SEALED_SYSMAP	VM_NONE
-#endif
-
 /* VMA basic access permission flags */
 #define VM_ACCESS_FLAGS (VM_READ | VM_WRITE | VM_EXEC)
 #define VMA_ACCESS_FLAGS mk_vma_flags(VMA_READ_BIT, VMA_WRITE_BIT, VMA_EXEC_BIT)
diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index 6015289fd92c..e1d08f68f646 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -1729,7 +1729,7 @@ static int xol_add_vma(struct mm_struct *mm, struct xol_area *area)
 
 	vma = _install_special_mapping(mm, area->vaddr, PAGE_SIZE,
 				VM_EXEC|VM_MAYEXEC|VM_DONTCOPY|
-				VM_MIXEDMAP|VM_SEALED_SYSMAP,
+				VM_MIXEDMAP,
 				&xol_mapping);
 	if (IS_ERR(vma)) {
 		ret = PTR_ERR(vma);
diff --git a/lib/vdso/datastore.c b/lib/vdso/datastore.c
index 1426bf4e0c12..e8933ff44aa4 100644
--- a/lib/vdso/datastore.c
+++ b/lib/vdso/datastore.c
@@ -124,6 +124,6 @@ struct vm_area_struct *vdso_install_vvar_mapping(struct mm_struct *mm, unsigned
 {
 	return _install_special_mapping(mm, addr, VDSO_NR_PAGES * PAGE_SIZE,
 					VM_READ | VM_MAYREAD | VM_DONTDUMP |
-					VM_MIXEDMAP | VM_SEALED_SYSMAP,
+					VM_MIXEDMAP,
 					&vdso_vvar_mapping);
 }
-- 
2.56.1

