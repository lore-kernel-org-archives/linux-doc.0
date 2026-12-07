Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612971;
	b=IyF8irQZhEutWMlX0ylai2SLZfnDNo40AVPBXouuZmm3YqvUfkKbMFAH2W168+zzYH8A
	 Tqe8ALoZP94PrhaQaJIb9kiLpH4oC/67UF4JklwtXY1zSPJAnk9WuEP5Ahv8fA2W6ArHQ
	 /sHPxWyAENkQu+kAA7ULI9c+5ziC0i9xYgHKTZpPBOho3n/TwdTjgExRajogjDpg5HhqL
	 qdx7UPBLbiAgoqUsuF/79paV1ENAdCtjFTZHxGfh8YixTBytlyNPet468y+BIl8tp8W4i
	 eNi71257H0mO0LnGO717NLBtE4/csA5+HuF47/FaUuOMld3xakcaZqHoMUsOsWDrQfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=IBCVw7ZIdG4mUiat0zbKmqu5ZIN6mHiScwWFfhmPwHY=;
	b=J+dBP6Gef7/+rqgyw4tdhDZiNY+YrPHAeGX8ACkGOhBQm81GjwQTI5d8XDM0TA7j9pVH
	 SzfgyFbA8IHkgjlVeeclmGb3sS+3ziUm1Psyveb+Gk6czxwX3G44udixdLI/ixskeROll
	 8BCO5783r+d8Z73yh+CRO9C+1Fg6OmiYW9Yq352hKXrQp3ui+1chY5u1D2IreuAWbz1JU
	 jLrg6Y1njZpBB2XtQixY0OM7g+PLgcQtTTtetNt/JCQNgsIZnBjlzbjn8HSrDfUz6zpLD
	 A6xOxY6Ij+gw6luQmorhUhqEQUac0cgy86ociD9m3yZ8WGRJSYCn8ZHKI2KH1oKSptA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RQXInv0E;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E16ED606A333
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 03:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E16ED606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RQXInv0E
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b503e2a87bso25766937b3.3
        for <linux-doc@vger.kernel.org>; Sun, 06 Dec 2026 19:09:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796612970; x=1797217770; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IBCVw7ZIdG4mUiat0zbKmqu5ZIN6mHiScwWFfhmPwHY=;
        b=RQXInv0EmyAe+CHRKoxPYE61ivWRfSLHrwjVK344Hykc5zqcciesvNdhbn5WMUqJ+H
         shTgrP9X9eE1CKnfBh3hNGUjz74m+xf64W1UN9w6SbnLa+4W/b3m7KgS4/bZotfIu38P
         9qt8noDJLZpp+gP6kxkvJPe3xVroVQevXRwpA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612970; x=1797217770;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IBCVw7ZIdG4mUiat0zbKmqu5ZIN6mHiScwWFfhmPwHY=;
        b=ju8uUS5rbwA+CD6AW3kwA3osX0TpbYolkbsYhOXV6WUDKcSYYXpxCkJmPMt5VL0uJ5
         tdLhu3L1fur9d36py7MfDIgVv/tfVFDlgwp/2LDS3tlQ4aR1fOCloNush8L8ok/BW8cY
         JwOt6pGhLtsMqBteFm+wJ+yuATFEA5JVLSKPi5gjBi3iFYfv62ykbsPsPtdSCGmdc3AH
         nO295vefa9HansMdgv/R/J6JzchhfcGDafXR1LUknCezkF68QWxH4TcDPi6XZeSK/mV1
         yyGW/8SvzRu2xui++ilB+G46mLX/U5YNKdnO959x0vsZU043QWGOrfx0gp+8obxXmhSI
         uomQ==
X-Forwarded-Encrypted: i=1; AL+hErHogDifsgbk1oiZ4UzU5VwT/C5uwZuLsCIoFIpMfnn1O0G4kU5+ghS5nqqVMTSVnM0fcmiPeOlZTS0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtyHAXNn0ueCR3bJnxyg3LRjuYW+HVyGdWejU/UW+1h1xwZAMp
	ATIupSNeGKuFrad/ALByh6gk3F2mqxbnfyHectiLsaNMNkTh3ztMxNSlEcgM47FU3u0=
X-Gm-Gg: AZFdTZdLT9Bo8VBuTrqNoOXnDa7VxJ4Z08aofS+luO/uTTJGneVmKuB3HVMtLPX2qym
	7Tto1VTwYS8RcI07mCfgQsww1wVk6wOIkOLmP7dGkbRU3LrGTfbJpCZGA+4gdpqB6hYLHYTo3Xv
	HACu52ipBbnR7XWVuG24T8ECV+nixQK2CSNRmOTvPj+/olMlDl5RHhQfzA0Zb+fJw4GfTbZvd46
	IcEli2AoqMry2h4RHwsrM3CZJP9m4iJKGfwWaCzWm17Uw5DSz1agfKD8xPJLDCoOkide4FKDG1I
	qPa7pL85vaCdPF/unQLdlvyKbKTNTiRk8olOmmQKeyvxwbvyosbe0QKsXfzPuJM+JeDoqUZheQU
	ojxzcuazmR4V36YkK+jK0dw0qYf0DVS6LJigIh+C9unGYewGHHFdFKED2aCfd/TzCo/Rj4HOBJW
	Vw8LiuTf3gbEMEZBloMHzpq/SREo8f2Hj0jr1ord06uBKwkNNO+dkogagB27bCJJqGZAb2CgTkw
	2f7TpynyB6ML3rSgZ2a0hpVvF+42j/afB6OTfT+7UNtlUvHCbC9JBfAdGyoqKsJrmvaiEk8Wm4P
	8Sg9SZUl0PkwtKTxwOoNlifruc5XajtSAZKMTj83HsuBxvJxLtJUuosphLIazzxvhwh5iEusZhq
	360DY80G0/5fcKijomoRBcoKlYo6cGN3YWWO4uMwSucpuf2jIsOLVWQoW+VSHECugJ+4WnxxrtO
	3bvRVeq27zt8J3Bw/4kxGHUbK9YdgNzCpVhVXjw1CfXWGNAO9m546H2sHmsIJ+LNVdRra9enOSR
	xxC9QKQrCndryvt7rmWKqrBIpe8rAkivqn0NTGtJCep
X-Received: by 2002:a05:690c:6207:b0:8b3:5121:3d57 with SMTP id 00721157ae682-8b660e13573mr37497777b3.63.1796612969958;
        Sun, 06 Dec 2026 19:09:29 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d59e7esm40363837b3.19.2026.12.06.19.09.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:09:29 -0800 (PST)
Date: Sun, 06 Dec 2026 19:09:26 -0800
Message-ID: <fc642c2ac7003ef4da583c859f4f43d182a3877d.1796415960.git.chris@chrisdown.name>
In-Reply-To: <cover.1796415960.git.chris@chrisdown.name>
References: <cover.1796415960.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 6/6] slub_kunit: Add a test for disabling
 KMALLOC_PARTITION_CACHES at boot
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

Check that the kmalloc partitions are separate caches by default, and
alias the normal kmalloc caches when they're turned off with
slab_hardening=nopartition. The test is skipped on kernels built without
CONFIG_KMALLOC_PARTITION_CACHES.

Make kmalloc_partition_enabled global and export it to KUnit so that
the test can see it.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 lib/tests/slub_kunit.c | 45 ++++++++++++++++++++++++++++++++++++++++++
 mm/slab.h              |  1 +
 mm/slab_common.c       |  3 ++-
 3 files changed, 48 insertions(+), 1 deletion(-)

diff --git a/lib/tests/slub_kunit.c b/lib/tests/slub_kunit.c
index 30820e041d34..4409e727659a 100644
--- a/lib/tests/slub_kunit.c
+++ b/lib/tests/slub_kunit.c
@@ -359,6 +359,50 @@ static void test_slab_buckets(struct kunit *test)
 	kfree(p);
 }
 
+/*
+ * Each partition copy is a separate cache, unless the copies were disabled
+ * with slab_hardening=nopartition: then they alias the KMALLOC_NORMAL caches.
+ */
+static void test_kmalloc_partition(struct kunit *test)
+{
+	enum kmalloc_cache_type type;
+	struct kmem_cache *s;
+	unsigned int idx;
+	bool found;
+	void *p;
+
+	if (!IS_ENABLED(CONFIG_KMALLOC_PARTITION_CACHES))
+		kunit_skip(test, "requires CONFIG_KMALLOC_PARTITION_CACHES");
+
+	for (type = KMALLOC_PARTITION_START + 1; type <= KMALLOC_PARTITION_END; type++) {
+		for (idx = 0; idx < ARRAY_SIZE(kmalloc_caches[type]); idx++) {
+			struct kmem_cache *normal = kmalloc_caches[KMALLOC_NORMAL][idx];
+			struct kmem_cache *part = kmalloc_caches[type][idx];
+
+			if (!kmalloc_partition_enabled) {
+				KUNIT_EXPECT_PTR_EQ(test, part, normal);
+			} else if (normal) {
+				KUNIT_EXPECT_NOT_NULL(test, part);
+				KUNIT_EXPECT_PTR_NE(test, part, normal);
+			}
+		}
+	}
+
+	p = kmalloc(64, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, p);
+	s = virt_to_slab(p)->slab_cache;
+	idx = kmalloc_index(64);
+	if (!kmalloc_partition_enabled) {
+		KUNIT_EXPECT_PTR_EQ(test, s, kmalloc_caches[KMALLOC_NORMAL][idx]);
+	} else {
+		found = false;
+		for (type = KMALLOC_PARTITION_START; type <= KMALLOC_PARTITION_END; type++)
+			found |= s == kmalloc_caches[type][idx];
+		KUNIT_EXPECT_TRUE_MSG(test, found, "allocated from %s", s->name);
+	}
+	kfree(p);
+}
+
 #if defined(CONFIG_PERF_EVENTS) || (defined(CONFIG_KPROBES) && defined(CONFIG_SMP))
 #define NR_ITERATIONS 1000
 #define NR_OBJECTS 1000
@@ -553,6 +597,7 @@ static struct kunit_case test_cases[] = {
 	KUNIT_CASE(test_leak_destroy),
 	KUNIT_CASE(test_krealloc_redzone_zeroing),
 	KUNIT_CASE(test_slab_buckets),
+	KUNIT_CASE(test_kmalloc_partition),
 #ifdef CONFIG_PERF_EVENTS
 	KUNIT_CASE_SLOW(test_kmalloc_nolock_and_friends_perf),
 #endif
diff --git a/mm/slab.h b/mm/slab.h
index 9fbbd6ea5755..179a82d52f8c 100644
--- a/mm/slab.h
+++ b/mm/slab.h
@@ -401,6 +401,7 @@ extern struct list_head slab_caches;
 extern struct kmem_cache *kmem_cache;
 
 extern bool slab_buckets_enabled;
+extern bool kmalloc_partition_enabled;
 
 /* A table of kmalloc cache names and sizes */
 extern const struct kmalloc_info_struct {
diff --git a/mm/slab_common.c b/mm/slab_common.c
index ddae8721ba4c..bd966d8afcc6 100644
--- a/mm/slab_common.c
+++ b/mm/slab_common.c
@@ -422,8 +422,9 @@ static struct kmem_cache *kmem_buckets_cache __ro_after_init;
 bool slab_buckets_enabled __ro_after_init = IS_ENABLED(CONFIG_SLAB_BUCKETS);
 EXPORT_SYMBOL_IF_KUNIT(slab_buckets_enabled);
 
-static bool kmalloc_partition_enabled __ro_after_init =
+bool kmalloc_partition_enabled __ro_after_init =
 	IS_ENABLED(CONFIG_KMALLOC_PARTITION_CACHES);
+EXPORT_SYMBOL_IF_KUNIT(kmalloc_partition_enabled);
 
 static void __init slab_hardening_set_all(bool on)
 {
-- 
2.56.1

