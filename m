Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612968;
	b=AAC+krHs1hXmLKJQ18idF1MuFV6XcSO+JVS71jQ984WUVL//UTSKhryyzQtxr9rSlXmC
	 FbEDS5pVA8gNP3hbCsczOIYq2VDfEpim3FYl0tf4WH7qkdtCdNfrctD1JYfNHiWwUM5NY
	 l7cxTOgjqCBPZcBYPMDxddSNg2WNRUhYdvF9BsDc+amR28mjZhxlQtVeTtOt7wRfRfmaW
	 CWps9XDZXEPOOjHJq9Vyb9//Lpl2Ku3yoVXIb+PZCck5IJ1iLMuGBFdPJH4n5xpT8GAlX
	 Us8ijZfjoSFoWMwFZ1hquJr8QbXzrS+mqLz9LGt0dt/ZbmP5RFOlx5zt/G1pPwJaTHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=hnF6eigSYXBSwTBXGakYilXcK2H00H/Sv3VqngorEow=;
	b=uNAA+UPg3xWh40O/jqUhRefNXSTIk96ttFKdtV8SwodSXDI6YS4Tnmu3W81MdCnHLO9q
	 v/UkAkK09tcOazsuYdigw8D9hQbCURV6IZvZu7nz6La8tLZvIF0HOyX6wxSlENr6EY+ij
	 LXWCPVO7wAiK4LBkZNlnhR7kwp1ax8+i21chr9m7aoYdzrP/j1ftgfq4pGZvGDLHdQ1g8
	 lVlmU2wlB29zWNdje1RIMT69FHTP+2IbBBkY/hXNZ0QH16xJaQZhyjxZvj7UGC2FbCOuR
	 XfKddS3mu+WNcr9jFeh6p5XjRJzn7QYp7M/WeX56VtY0Jo+fzmCqEaN9bscpJ/42DgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Tqob9Ppl;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06EA606A33A
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 03:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A06EA606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Tqob9Ppl
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b5f67966adso24172547b3.3
        for <linux-doc@vger.kernel.org>; Sun, 06 Dec 2026 19:09:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796612967; x=1797217767; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hnF6eigSYXBSwTBXGakYilXcK2H00H/Sv3VqngorEow=;
        b=Tqob9Pplli4TlUWwk/BJ9fFHjnGEW0vtu6y+bcgST7ZmnF/xX4hFrRrDwGq/dr2yBY
         b9slJUSmjmQBik86FD7OvQEtx/Q/5J4B3UFtbeCddzNqeILjzYboMbznUqV2fIym0nA7
         YdsLJbOYLlYNOnefXw25YAC1EcB6ybiIS7GTQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612967; x=1797217767;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hnF6eigSYXBSwTBXGakYilXcK2H00H/Sv3VqngorEow=;
        b=OLSI0CEr0yUoNRP/JYhBV9oh2F+KBg3YbdSL307x+y+CTG5H+fvtf4lwm3HjLamILp
         dh9K80Ulavdr5Zvff0PQsYIigQptm+J1gOb2wwh86NBJrTA7OZdimIsvaTPn2N/maLtb
         EzcYJBhQ4YU39ihrjmk8ZIaTtFWLX5WbL+eK7RYuwjz+V2NgLskOymuZOU3jjPfo1Vfi
         tiEeZ2jTmotFUndg7IJsZOoAl1yqkmxBiCuOf7a/Kg8Qo8O3Yrzk1ekJsjmLHe1fWPbE
         UzOgQgdfdn//pTMBweYS2WaLWGOkbC+5bD+gzwl6oSUX6bGrIBm6aSUDcL1lE6GrTeo/
         kF4Q==
X-Forwarded-Encrypted: i=1; AL+hErGXG8Vc6r+N/u8HWQcV8agD1qb1eUndyQoffgvLOayd9g1LIfyVT3+qancEJEbrQefkVhVOpaORSXg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2jf4so3ENB1bbIe5YvqbUW14shtnxA7GG/VBopdnRaWGZfJsp
	Yyttwwe84QvIKRkmfnM1R+SUsa73YYOX2aOSWdsb2POSSXIJwMBqL10gzLoZH9CpsEU=
X-Gm-Gg: AZFdTZelx4abAO7g6M4pqjxjEdurhdG6omhIvm5mYm6a96tff5Hh18u6JeG7yhQf6X+
	tmFbdndMIaJ0fWDAcJAmpCFsqmaM+AaVIe+LYDvzt/adaO9+NKelHhGbBK4BqrEmT4b/ASS7HvI
	/tZ7/NYc4nHdN9odKL/VGda4v1GLop6eXmPKVsp+B4hYqBGe5eq0yQNta1ZauD1lrnEkCxZdHaP
	mIr7MmwhapUbbBaBw0Va6Sm+1HdRUafofcT2xsJSSCtrdzFjaziIWph9Ggvh+XQZ4Ih7UqvDY3S
	Igg73pIUkjPosKE935kWN8owyXkUzlApIqGK8Ox1LsOZv6QJ7ZFCBLYF2Kp+YlFK5KtFD8TV+Mx
	t94qmW55igeQav/sQ+kgcJ5UfQ2UcuugAdzNUE3Uf8Z3VF6KGIFRMxSln+DnQdX1upOWjgRYYog
	YATAKnJFxpIUxBYEuXnAil68mzowuKN3czpRyP639CTEniPj5x69YW1OHZLkIYmzWoipiCUB1t/
	nM7UKNv1b6yQsvt3HwL5aaSOSwzmVgTe4T6kf+dr41SvLeHdFWaPyjbWYHW9LXokUojmzXfQmV6
	da7nuYEBo5eLa8OCseSWqSxUSAj+LjCMjO6JF/+53PK0jv/9wtVVlQzu3y8XcHbj7lTU39LJEQY
	yATGci0X6oIMwxuFW1a+4zuI5ePEfh+0sH3SgLS8MCOqLdqUE8W3EYAFpHhrR5sfylBVuPYoKWd
	OcHv2FbR3+cT0L1JEBVFG3sMgH8IT0qC/SURMVZEEV9GcBqGKYTn02TEYbWdmRSS7dsEz218V0+
	HqaYhq63cbq8wj8GVAa6ho=
X-Received: by 2002:a05:690c:7443:b0:8b4:c545:7cd4 with SMTP id 00721157ae682-8b660df9862mr39279597b3.66.1796612966532;
        Sun, 06 Dec 2026 19:09:26 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6603fedbcsm40285797b3.2.2026.12.06.19.09.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:09:25 -0800 (PST)
Date: Sun, 06 Dec 2026 19:09:23 -0800
Message-ID: <b888236ca1176e84a5ad3557b0adb4f1833c7e00.1796415960.git.chris@chrisdown.name>
In-Reply-To: <cover.1796415960.git.chris@chrisdown.name>
References: <cover.1796415960.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 4/6] slub_kunit: Add a test for selecting SLAB_BUCKETS at
 boot
To: Vlastimil Babka <vbabka@kernel.org>,
    Harry Yoo <harry@kernel.org>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Hao Li <hao.li@linux.dev>,
    Christoph Lameter <cl@gentwo.org>,
    David Rientjes <rientjes@google.com>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Kees Cook <kees@kernel.org>,
    Marco Elver <elver@google.com>,
    GONG Ruiqi <gongruiqi@huaweicloud.com>,
    Jonathan Corbet <corbet@lwn.net>,
    linux-mm@kvack.org,
    linux-hardening@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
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

Check that memdup_user() allocates from the memdup_user buckets when
they're on, and from the regular kmalloc caches when they're off, as
with slab_hardening=nobuckets.

Make slab_buckets_enabled global and export it to KUnit so that the
test can see it.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 lib/tests/slub_kunit.c | 37 +++++++++++++++++++++++++++++++++++++
 mm/slab.h              |  2 ++
 mm/slab_common.c       |  4 +++-
 3 files changed, 42 insertions(+), 1 deletion(-)

diff --git a/lib/tests/slub_kunit.c b/lib/tests/slub_kunit.c
index 40427f7edf4c..30820e041d34 100644
--- a/lib/tests/slub_kunit.c
+++ b/lib/tests/slub_kunit.c
@@ -9,6 +9,8 @@
 #include <linux/delay.h>
 #include <linux/perf_event.h>
 #include <linux/kprobes.h>
+#include <linux/mman.h>
+#include <linux/string.h>
 #include "../mm/slab.h"
 
 static struct kunit_resource resource;
@@ -324,6 +326,39 @@ static void test_krealloc_redzone_zeroing(struct kunit *test)
 	kmem_cache_destroy(s);
 }
 
+static void test_slab_buckets(struct kunit *test)
+{
+	unsigned long user_addr;
+	const char *name;
+	void *p;
+
+	if (!slab_buckets_enabled)
+		KUNIT_EXPECT_NULL(test, kmem_buckets_create("TestSlub_buckets",
+							    0, 0, INT_MAX, NULL));
+
+	if (!IS_ENABLED(CONFIG_MMU))
+		kunit_skip(test, "userspace allocation needs an MMU");
+
+	user_addr = kunit_vm_mmap(test, NULL, 0, PAGE_SIZE,
+				  PROT_READ | PROT_WRITE,
+				  MAP_ANONYMOUS | MAP_PRIVATE, 0);
+	KUNIT_ASSERT_NE_MSG(test, user_addr, 0, "Could not create userspace mm");
+	KUNIT_ASSERT_LT_MSG(test, user_addr, (unsigned long)TASK_SIZE,
+			    "Failed to allocate user memory");
+
+	p = memdup_user((void __user *)user_addr, 64);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, p);
+
+	name = virt_to_slab(p)->slab_cache->name;
+	if (slab_buckets_enabled)
+		KUNIT_EXPECT_TRUE_MSG(test, strstarts(name, "memdup_user-"),
+				      "allocated from %s", name);
+	else
+		KUNIT_EXPECT_TRUE_MSG(test, strstarts(name, "kmalloc-"),
+				      "allocated from %s", name);
+	kfree(p);
+}
+
 #if defined(CONFIG_PERF_EVENTS) || (defined(CONFIG_KPROBES) && defined(CONFIG_SMP))
 #define NR_ITERATIONS 1000
 #define NR_OBJECTS 1000
@@ -517,6 +552,7 @@ static struct kunit_case test_cases[] = {
 	KUNIT_CASE(test_kfree_rcu_wq_destroy),
 	KUNIT_CASE(test_leak_destroy),
 	KUNIT_CASE(test_krealloc_redzone_zeroing),
+	KUNIT_CASE(test_slab_buckets),
 #ifdef CONFIG_PERF_EVENTS
 	KUNIT_CASE_SLOW(test_kmalloc_nolock_and_friends_perf),
 #endif
@@ -533,5 +569,6 @@ static struct kunit_suite test_suite = {
 };
 kunit_test_suite(test_suite);
 
+MODULE_IMPORT_NS("EXPORTED_FOR_KUNIT_TESTING");
 MODULE_DESCRIPTION("Kunit tests for slub allocator");
 MODULE_LICENSE("GPL");
diff --git a/mm/slab.h b/mm/slab.h
index 47a6cc8b22ff..9fbbd6ea5755 100644
--- a/mm/slab.h
+++ b/mm/slab.h
@@ -400,6 +400,8 @@ extern struct list_head slab_caches;
 /* The slab cache that manages slab cache information */
 extern struct kmem_cache *kmem_cache;
 
+extern bool slab_buckets_enabled;
+
 /* A table of kmalloc cache names and sizes */
 extern const struct kmalloc_info_struct {
 	const char *name[NR_KMALLOC_TYPES];
diff --git a/mm/slab_common.c b/mm/slab_common.c
index 3659ad7f3f7d..9fadd8e723ac 100644
--- a/mm/slab_common.c
+++ b/mm/slab_common.c
@@ -29,6 +29,7 @@
 #include <linux/memcontrol.h>
 #include <linux/stackdepot.h>
 #include <trace/events/rcu.h>
+#include <kunit/visibility.h>
 
 #include "../kernel/rcu/rcu.h"
 #include "internal.h"
@@ -418,7 +419,8 @@ EXPORT_SYMBOL(__kmem_cache_create_args);
 
 static struct kmem_cache *kmem_buckets_cache __ro_after_init;
 
-static bool slab_buckets_enabled __ro_after_init = IS_ENABLED(CONFIG_SLAB_BUCKETS);
+bool slab_buckets_enabled __ro_after_init = IS_ENABLED(CONFIG_SLAB_BUCKETS);
+EXPORT_SYMBOL_IF_KUNIT(slab_buckets_enabled);
 
 static void __init slab_hardening_set_all(bool on)
 {
-- 
2.56.1

