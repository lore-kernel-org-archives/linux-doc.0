Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905366;
	b=izloXDqpOYWHX/i9zZRDKK1PbpOXLOZpO58qpJlHze6NI4gVXj/HWK0Ljgtl6EzYXpA2
	 PYpT1G3d2+q1iuyGt4qxKvfuX/SQIOmg+wFdf2gAaqA4shTJSA3waAWWPkh6rLIC6MCox
	 pXutQdYjgjgG32OnZWgdfjQN7EispnPJ1gLKmEuberzr0dCCtMm4fMtx334QvRDlrvdSX
	 wZCqx3geXUBXY4H3YDXe6VtfRDv0lwe06qlZdaqC0O5U+iznFUkiagflqzCIP68JyVolq
	 8deb8Ubu2Xwwr5OHuQzGWKh0BXvxuRjo9ZER6mG3uqDl9ezg4dQzsHf9rHlLPvTu0OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=XgcL/G2j37MKFyK9GQ+l11WWacAB+P+sMYoQyJzDDwI=;
	b=B1QmGi6tQKu+m3hK2uNM9gDCqHV6e3Cu7uTlLwlHcRtI7UxfWkST2bcSRYE/yh/yUr+z
	 UZBqiMz/SewGYHz4gU+N423UbA52adb9KiARZvJTIiD80fyR1zI866m/PknzXQo70oAiC
	 kOphA5OIVya/EncxcCwEzJNdfwNejFrQItK1CAqHRU5qyh76DQf+KFx3pH4QHIJmO8K8I
	 BYgBDhyDt31FLXFLYkO4cUtMwQEFcK7hQZEy0JWeBefbkO9Aes2OOh03H21fqzGi0xJG2
	 W0I5bo1XelGRV+hD9QLtMCCkP/d+Vm94XhyjHLgPxPmQG2Urc9MIZ6oMnP5xF/McOug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lists.scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=MIeQjish;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE2B8606A33A
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 12:22:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE2B8606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lists.scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=MIeQjish
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so13881055e9.3
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 04:22:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796905364; x=1797510164; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XgcL/G2j37MKFyK9GQ+l11WWacAB+P+sMYoQyJzDDwI=;
        b=MIeQjish/A/rIcaFUmcM2km2v2+Tlb/vYJNN6ujLPpwtxrgefGRg49vrNqIiqi+86a
         DMefjrAspNjSZqQznoU+JLan0lVN3SEdpyvUJkcmMBP9lLvGd71Q875+bOkIdSk9IYL0
         UBIJxwr7NDY+i3cFNtd6s9RT3RlmsZrbamMAkRGIlVk3D2ziGnitC/yJWioCjEJIzoAH
         jR0H2i+75EN+vmdA5xaBf1y+fG0ykU0Aq+pQS3SW6wvVLuH+QO3Xn7K1UviffVRr2zpY
         bUD6HTToIPnR8g4suFM4bFlGe8d99eF3cmWuQ6AIs9ngQjLztFm8m3+Va5I2+yj6LfoH
         ZQHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905364; x=1797510164;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XgcL/G2j37MKFyK9GQ+l11WWacAB+P+sMYoQyJzDDwI=;
        b=s0p0cD5xpyIW+S0mQt4f4Jx/i83nW5ZAPY4OtZpa3xh+nULUpm1bSUWewQwRD1pDom
         SW6hERrM5DYyQ+G0TIwtFNTdf47aQEVQjqhyyGj6vJh+7w1pmz4NIx3rqwtmRV9O1kxd
         za/cehF4febj04LRU9F63BzaVhRfwip8wG7v5sFN4x8Gj0rlUTiGGzfcoKykRRvhy28l
         BG0kblGEqw8oZXdqR0v1k33SITJdY33+6BButT/CR0ZBOljrPIuIHMw6/0+OHioojMgE
         vgKLfbwXof2X5tjhiPOOcGR73UylfUrS2uVlecg0u3zv+B/BrW25QV/evLNaMSkmkq8P
         sw2A==
X-Forwarded-Encrypted: i=1; AL+hErFWSupaOoHt4IkIw0HtwZbsI+mW2hXeeNM1ZuHAVNXvLK3Fxzo+rst4rC1lOynWLIUc/vkbuEAVbsk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/lm1Vtb2HhqKPcyMGKohdduyqj59FP38jVmnwwu2tFgHxN7DpO
	9E4hE6ElVhiiCrfUOd/wRXJL+zZ0ZydemzKCXaeqXuEoQGTQVOGDUgHgonr3gJac/ww=
X-Gm-Gg: AZFdTZdHWFisQ1ZqQx2OD/ppDAeXYy7nyLWrkYqblCaGrlOflPoE0haJaV0cT0zpoB3
	oeZaVXhJz4fZZuYKwUK9IMoMQE6oeUbAdOPRwt3ROu5lYOp7YXebKS/8JHWYnxsLdueQ/yUi146
	2U/r+1oWj+K7vlSOr+l/y6h6vdtd2Wucc5OYa8y1IXAHnyzdXtu/N1XnEGbR/7P/ZMiCd0awr1h
	xaA/oDw+otD9DKUy6LxkeNWlhiAZ8GhTIO9+Empd5y5qlQFR1y1GMZ6QWnRykJj0uMLtNXXhcu4
	o4hnmchzmNmNerWNzzAcDY0BSv3aEmiZXuas/HIi1NnzO85bKyjV0Nm0VmlmGX3ZA2xMebzUUVR
	JdTRcUsSKkWXJviXSGpraePiKzKG/wnHC8pYuhvHB+xA5MXt07K85YL1oO+54RxPwW9Hlz37YsK
	tglaz25rscMz5kNCNgjFgd9jPl99eK1gFxipGuWYGPpGjH1PyympuGKdfVUgbU7ZjpXp9YmCMkw
	BaWACJBnHiwe/1G1btU2lB8SX/A5m8TKxbasTC9RtOF0n7224YeCXMFFOnhpfPZfSHR1iVTYlhP
	k4ym/m28y8/tF9wkikN9ICaEhcEaRCBdYohJ6yak9m7r5+XX0c5lLs0rf/P4bRLMEp+mTo6Ld2F
	mzZciD4vX
X-Received: by 2002:a05:600c:8709:b0:4bc:d9d:530b with SMTP id 5b1f17b1804b1-4bc0ed29500mr121960805e9.23.1796905364036;
        Thu, 10 Dec 2026 04:22:44 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac6:3a92:194b::285:9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4551dasm60943505e9.1.2026.12.10.04.22.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:22:43 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
Date: Thu, 10 Dec 2026 14:22:28 +0200
Subject: [PATCH v4 2/2] kho: allow disabling KHO at runtime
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
Message-Id: <20261210-kho-runtime-disable-v4-2-1cd6fb99a347@scylladb.com>
References: <20261210-kho-runtime-disable-v4-0-1cd6fb99a347@scylladb.com>
In-Reply-To: <20261210-kho-runtime-disable-v4-0-1cd6fb99a347@scylladb.com>
To: linux-mm@kvack.org, kexec@lists.infradead.org, 
 Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Avi Kivity <avi@scylladb.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796905356; l=14491;
 i=avi@scylladb.com; s=20261207; h=from:subject:message-id;
 bh=AG/McCmVLMNRKANIP9EfcjGRG/Si33pfdpyDlIcx1Es=;
 b=7AXU0LDrCvsA8F/ahRdGW6vgmiJ08ibkgsVesY0fXZbF6phYYhLMonyzLWEpIRIiTUtYwh3ki
 eCwr1a3qYtIDZEjdr8kCHNmvo4Pe63pH0RCXOZrMEx3Ys5x5b52s0Nk
X-Developer-Key: i=avi@scylladb.com; a=ed25519;
 pk=2K+yhJKeAwIimoqtYsyAFF0oL6AXRvX+aWeqM6IjA8g=

From: Avi Kivity <avi@scylladb.com>

When KHO is enabled, its bootmem areas are released to the page allocator
as MIGRATE_CMA, so only movable allocations can use them. This shrinks the
memory available to unmovable kernel allocations, which hurts workloads
that mlock() most of memory, even when kexec handover is never used.

Set up the bootmem areas with cma_pageblocks_init_reserved(), or after a
KHO boot with cma_pageblocks_claim(), and keep the handles. KHO no longer
accounts the areas in zone->cma_pages and totalcma_pages itself, nor
looks for CMA areas inside them.

Add /sys/kernel/kho/enabled. Reading it reports whether KHO is enabled;
writing 0 disables KHO and converts the bootmem areas to MIGRATE_MOVABLE
with cma_pageblocks_release(). KHO cannot be enabled again afterwards,
since unmovable allocations may now land in the former bootmem areas.

Disabling is refused with -EBUSY while a kexec image is loaded, since its
segments may live in bootmem with checksum verification skipped, and when
live update is enabled, since it relies on KHO to carry its state. The
kexec lock is held while switching KHO off to serialize against
kexec_file_load(), which consults kho_is_enabled() when placing segments
and deciding whether to verify checksums. It is dropped before releasing
the bootmem areas, so crash kexec and crash hotplug updates are not
blocked by the scan.

Disabling is serialized with a mutex that is held until the bootmem areas
are released, and reading the attribute takes it as well, so that neither
a concurrent write of 0 nor a read reports KHO disabled before the release
has finished.

After disabling, kho_bootmem_cnt is cleared so the former bootmem areas
are no longer special-cased by kho_bootmem_overlap(), e.g. for hotplugged
memory or new preservations. Readers of kho_bootmem_cnt snapshot it with
READ_ONCE(). kho_enable is no longer __ro_after_init and is accessed with
READ_ONCE()/WRITE_ONCE().

Signed-off-by: Avi Kivity <avi@scylladb.com>
---
 Documentation/ABI/testing/sysfs-kernel-kho      |  12 ++
 Documentation/admin-guide/kernel-parameters.txt |   2 +
 MAINTAINERS                                     |   1 +
 kernel/liveupdate/kho_core.c                    | 208 +++++++++++++++++++-----
 kernel/liveupdate/kho_debugfs.c                 |   8 +-
 5 files changed, 191 insertions(+), 40 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-kernel-kho b/Documentation/ABI/testing/sysfs-kernel-kho
new file mode 100644
index 0000000000000..3342b6e2ee126
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-kernel-kho
@@ -0,0 +1,12 @@
+What:		/sys/kernel/kho/enabled
+Date:		November 2026
+KernelVersion:	7.5
+Contact:	linux-mm@kvack.org
+Description:
+		Reads 1 if Kexec HandOver (KHO) is enabled, 0 otherwise.
+
+		Writing 0 disables KHO and returns its bootmem areas, which
+		are otherwise restricted to movable allocations, to general
+		use. This fails with -EBUSY while a kexec image is loaded or
+		live update is enabled. Once disabled, KHO cannot be enabled
+		again until the next boot; writing 1 then fails with -EINVAL.
diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index a2098fdc83bed..37d7ad3aea773 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -3018,10 +3018,12 @@ Kernel parameters
 	kho=		[KEXEC,EARLY]
 			Format: { "0" | "1" | "off" | "on" | "y" | "n" }
 			Enables or disables Kexec HandOver.
 			"0" | "off" | "n" - kexec handover is disabled
 			"1" | "on" | "y" - kexec handover is enabled
+			KHO can later be disabled at runtime, releasing its
+			bootmem reservation, via /sys/kernel/kho/enabled.
 
 	kho_bootmem=	[KEXEC,EARLY]
 			Format: ll[KMG],mm[KMG],nn[KMG] | nn%
 
 			Defines the size of the KHO boot memory region. The
diff --git a/MAINTAINERS b/MAINTAINERS
index 34e5276802c75..3f82b0fa15734 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14794,10 +14794,11 @@ R:	Alexander Graf <graf@amazon.com>
 L:	kexec@lists.infradead.org
 L:	linux-mm@kvack.org
 S:	Maintained
 C:	irc://irc.oftc.net/liveupdate
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
+F:	Documentation/ABI/testing/sysfs-kernel-kho
 F:	Documentation/admin-guide/mm/kho.rst
 F:	Documentation/core-api/kho/*
 F:	drivers/of/kexec.c
 F:	include/asm-generic/kexec_handover.h
 F:	include/linux/kexec_handover.h
diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 15fb892a4412d..b6346359799d3 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -17,16 +17,20 @@
 #include <linux/count_zeros.h>
 #include <linux/kasan.h>
 #include <linux/kexec.h>
 #include <linux/kexec_handover.h>
 #include <linux/kho/radix_tree.h>
+#include <linux/kobject.h>
+#include <linux/liveupdate.h>
+#include <linux/sysfs.h>
 #include <linux/utsname.h>
 #include <linux/kho/abi/kexec_handover.h>
 #include <linux/kho/abi/kexec_metadata.h>
 #include <linux/libfdt.h>
 #include <linux/list.h>
 #include <linux/memblock.h>
+#include <linux/mutex.h>
 #include <linux/page-isolation.h>
 #include <linux/sort.h>
 #include <linux/unaligned.h>
 #include <linux/vmalloc.h>
 
@@ -66,15 +70,15 @@ union kho_page_info {
 	};
 };
 
 static_assert(sizeof(union kho_page_info) == sizeof(((struct page *)0)->private));
 
-static bool kho_enable __ro_after_init = IS_ENABLED(CONFIG_KEXEC_HANDOVER_ENABLE_DEFAULT);
+static bool kho_enable __read_mostly = IS_ENABLED(CONFIG_KEXEC_HANDOVER_ENABLE_DEFAULT);
 
 bool kho_is_enabled(void)
 {
-	return kho_enable;
+	return READ_ONCE(kho_enable);
 }
 EXPORT_SYMBOL_GPL(kho_is_enabled);
 
 static int __init kho_parse_enable(char *p)
 {
@@ -831,14 +835,14 @@ static void __init bootmem_size_update(void)
 	}
 }
 
 bool kho_bootmem_overlap(phys_addr_t phys, size_t size)
 {
+	unsigned int i, cnt = READ_ONCE(kho_bootmem_cnt);
 	phys_addr_t bootmem_start, bootmem_end;
-	unsigned int i;
 
-	for (i = 0; i < kho_bootmem_cnt; i++) {
+	for (i = 0; i < cnt; i++) {
 		bootmem_start = kho_bootmem[i].addr;
 		bootmem_end = kho_bootmem[i].addr + kho_bootmem[i].size;
 
 		if (phys < bootmem_end && (phys + size) > bootmem_start)
 			return true;
@@ -1858,53 +1862,47 @@ static int __init kho_kexec_metadata_init(const void *fdt)
 			err);
 
 	return err;
 }
 
-static int __init kho_cma_area_intersects(struct cma *cma, void *data)
-{
-	phys_addr_t start = *(phys_addr_t *)data;
+/* Handles to release the bootmem areas when KHO is disabled at runtime. */
+static struct cma_pageblocks **kho_bootmem_cpb;
 
-	return cma_intersects(cma, start,
-			      start + pageblock_nr_pages * PAGE_SIZE - 1);
+static void __init kho_alloc_bootmem_cpb(void)
+{
+	kho_bootmem_cpb = kcalloc(kho_bootmem_cnt, sizeof(*kho_bootmem_cpb),
+				  GFP_KERNEL);
+	if (!kho_bootmem_cpb)
+		pr_warn("bootmem areas cannot be released at runtime\n");
 }
 
-static void __init kho_account_incoming_bootmem(void)
+static void __init kho_claim_incoming_bootmem(void)
 {
-	for (int i = 0; i < kho_bootmem_cnt; i++) {
-		unsigned long base_pfn = PHYS_PFN(kho_bootmem[i].addr);
-		unsigned long count = kho_bootmem[i].size >> PAGE_SHIFT;
-		unsigned long pfn;
-
-		for (pfn = base_pfn; pfn < base_pfn + count;
-		     pfn += pageblock_nr_pages) {
-			struct page *page = pfn_to_page(pfn);
-			phys_addr_t start = PFN_PHYS(pfn);
+	kho_alloc_bootmem_cpb();
 
-			if (!is_migrate_cma_page(page))
-				continue;
-			/*
-			 * A KHO boot can reserve CMA areas inside bootmem, and
-			 * those are already counted as part of their CMA area.
-			 */
-			if (cma_for_each_area(kho_cma_area_intersects, &start))
-				continue;
+	for (int i = 0; i < kho_bootmem_cnt; i++) {
+		/*
+		 * A KHO boot can reserve CMA areas inside bootmem; those are
+		 * left to mm/cma.c.
+		 */
+		struct cma_pageblocks *cpb =
+			cma_pageblocks_claim(PHYS_PFN(kho_bootmem[i].addr),
+					     PHYS_PFN(kho_bootmem[i].size));
 
-			page_zone(page)->cma_pages += pageblock_nr_pages;
-			totalcma_pages += pageblock_nr_pages;
-		}
+		if (kho_bootmem_cpb)
+			kho_bootmem_cpb[i] = cpb;
 	}
 }
 
 static __init int kho_init(void)
 {
 	struct kho_radix_tree *tree = &kho_out.radix_tree;
 	const void *fdt = kho_get_fdt();
 	int err = 0;
 
 	if (is_kho_boot())
-		kho_account_incoming_bootmem();
+		kho_claim_incoming_bootmem();
 
 	if (!kho_enable)
 		return 0;
 
 	err = kho_radix_init_tree(tree, NULL);
@@ -1931,28 +1929,27 @@ static __init int kho_init(void)
 	if (fdt) {
 		kho_in_debugfs_init(&kho_in.dbg, fdt);
 		return 0;
 	}
 
+	kho_alloc_bootmem_cpb();
 	for (int i = 0; i < kho_bootmem_cnt; i++) {
-		unsigned long base_pfn = PHYS_PFN(kho_bootmem[i].addr);
-		unsigned long count = kho_bootmem[i].size >> PAGE_SHIFT;
-		unsigned long pfn;
+		struct cma_pageblocks *cpb;
 
 		/*
 		 * When debug_pagealloc is enabled, __free_pages() clears the
 		 * corresponding PRESENT bit in the kernel page table.
 		 * Subsequent kmemleak scans of these pages cause the
 		 * non-PRESENT page faults.
 		 * Mark bootmem areas with kmemleak_ignore_phys() to exclude
 		 * them from kmemleak scanning.
 		 */
 		kmemleak_ignore_phys(kho_bootmem[i].addr);
-		for (pfn = base_pfn; pfn < base_pfn + count;
-		     pfn += pageblock_nr_pages)
-			init_cma_reserved_pageblock(pfn_to_page(pfn));
-		totalcma_pages += count;
+		cpb = cma_pageblocks_init_reserved(PHYS_PFN(kho_bootmem[i].addr),
+						   PHYS_PFN(kho_bootmem[i].size));
+		if (kho_bootmem_cpb)
+			kho_bootmem_cpb[i] = cpb;
 	}
 
 	WARN_ON_ONCE(kho_debugfs_blob_add(&kho_out.dbg, "fdt",
 					  kho_out.fdt,
 					  fdt_totalsize(kho_out.fdt), true));
@@ -2203,5 +2200,140 @@ int kho_locate_mem_hole(struct kexec_buf *kbuf,
 	else
 		ret = kho_bootmem_walk_bottom_up(kbuf, func);
 
 	return ret == 1 ? 0 : -EADDRNOTAVAIL;
 }
+
+static DEFINE_MUTEX(kho_disable_lock);
+
+/**
+ * kho_disable - Disable KHO at runtime and release the bootmem areas
+ *
+ * The bootmem areas are kept as MIGRATE_CMA so that they can only hold
+ * movable allocations, which leaves less memory for unmovable kernel
+ * allocations. This hurts workloads that mlock() most of memory. Users that
+ * do not need kexec handover can give that memory back to general use here.
+ *
+ * KHO cannot be re-enabled afterwards, since unmovable allocations may land
+ * in the former bootmem areas.
+ *
+ * Return: 0 on success, -EBUSY if a kexec image is loaded or live update is
+ * enabled.
+ */
+static int kho_disable(void)
+{
+	unsigned long released = 0;
+	unsigned int i, cnt;
+	int err = 0;
+
+	/*
+	 * Held across the release of the bootmem areas, so that a concurrent
+	 * disable or a read of the enabled attribute only completes once the
+	 * bootmem areas are fully released.
+	 */
+	guard(mutex)(&kho_disable_lock);
+
+	if (!kho_enable)
+		return 0;
+
+	/*
+	 * Holding the kexec lock serializes against kexec_file_load(), which
+	 * places segments into bootmem and skips checksum verification based
+	 * on kho_is_enabled().
+	 */
+	if (!kexec_trylock())
+		return -EBUSY;
+
+	/*
+	 * A loaded image may have segments in bootmem and no checksums, and
+	 * live update relies on KHO to carry its state over.
+	 */
+	if (kexec_image || liveupdate_enabled()) {
+		err = -EBUSY;
+		goto out_unlock;
+	}
+
+	WRITE_ONCE(kho_enable, false);
+
+	/*
+	 * Stop treating the former bootmem areas specially: preservations
+	 * there are now allowed and hotplugged memory is not made CMA.
+	 */
+	cnt = kho_bootmem_cnt;
+	WRITE_ONCE(kho_bootmem_cnt, 0);
+
+	/*
+	 * kexec_file_load() now sees KHO disabled, so drop the kexec lock
+	 * rather than hold it across memory hotplug locking and the long
+	 * bootmem scan below, where it would make crash kexec and crash
+	 * hotplug updates fail their trylock.
+	 */
+	kexec_unlock();
+
+	for (i = 0; kho_bootmem_cpb && i < cnt; i++) {
+		released += cma_pageblocks_release(kho_bootmem_cpb[i]);
+		kho_bootmem_cpb[i] = NULL;
+	}
+
+	pr_info("disabled, released %lu pages from %u bootmem areas\n",
+		released, cnt);
+	return 0;
+
+out_unlock:
+	kexec_unlock();
+	return err;
+}
+
+static ssize_t enabled_show(struct kobject *kobj, struct kobj_attribute *attr,
+			    char *buf)
+{
+	/* Do not report KHO as disabled while bootmem is being released. */
+	guard(mutex)(&kho_disable_lock);
+
+	return sysfs_emit(buf, "%d\n", kho_is_enabled());
+}
+
+static ssize_t enabled_store(struct kobject *kobj, struct kobj_attribute *attr,
+			     const char *buf, size_t count)
+{
+	bool enable;
+	int err;
+
+	err = kstrtobool(buf, &enable);
+	if (err)
+		return err;
+
+	if (enable)
+		return kho_is_enabled() ? count : -EINVAL;
+
+	err = kho_disable();
+
+	return err ? err : count;
+}
+
+static struct kobj_attribute kho_enabled_attr = __ATTR_RW_MODE(enabled, 0600);
+
+static struct attribute *kho_attrs[] = {
+	&kho_enabled_attr.attr,
+	NULL,
+};
+
+static const struct attribute_group kho_attr_group = {
+	.attrs = kho_attrs,
+};
+
+static int __init kho_sysfs_init(void)
+{
+	struct kobject *kobj;
+	int err;
+
+	kobj = kobject_create_and_add("kho", kernel_kobj);
+	if (!kobj)
+		return -ENOMEM;
+
+	err = sysfs_create_group(kobj, &kho_attr_group);
+	if (err)
+		kobject_put(kobj);
+
+	return err;
+}
+late_initcall(kho_sysfs_init);
diff --git a/kernel/liveupdate/kho_debugfs.c b/kernel/liveupdate/kho_debugfs.c
index 7bc5ccf325da8..08234ca0042ed 100644
--- a/kernel/liveupdate/kho_debugfs.c
+++ b/kernel/liveupdate/kho_debugfs.c
@@ -81,20 +81,24 @@ void kho_debugfs_blob_remove(struct kho_debugfs *dbg, void *blob)
 	}
 }
 
 static int bootmem_phys_show(struct seq_file *m, void *v)
 {
-	for (int i = 0; i < kho_bootmem_cnt; i++)
+	unsigned int cnt = READ_ONCE(kho_bootmem_cnt);
+
+	for (int i = 0; i < cnt; i++)
 		seq_printf(m, "0x%llx\n", kho_bootmem[i].addr);
 
 	return 0;
 }
 DEFINE_SHOW_ATTRIBUTE(bootmem_phys);
 
 static int bootmem_len_show(struct seq_file *m, void *v)
 {
-	for (int i = 0; i < kho_bootmem_cnt; i++)
+	unsigned int cnt = READ_ONCE(kho_bootmem_cnt);
+
+	for (int i = 0; i < cnt; i++)
 		seq_printf(m, "0x%llx\n", kho_bootmem[i].size);
 
 	return 0;
 }
 DEFINE_SHOW_ATTRIBUTE(bootmem_len);

-- 
2.56.1

