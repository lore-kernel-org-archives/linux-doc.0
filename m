Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612966;
	b=iaoIQVD7oDsWp9oV2WWC1FjldBHM/lzdl8TNeSelgu8Xv2Y4NOrGknVT1QpaHKa8h4Um
	 wGdeYpfR/dWJPgghT6VA1VgM8IRak7z7wS6y88tBQxwWpVi02ZOUEYCs+NqoRaIa7/HWG
	 c/dAmOeyZC1ECGWgU4J2f8k9D+sUNLxThfExMIb51Id2SnmbvG7nRDvC8f0OzC/QKfdeE
	 zQu3710/Ol8Ww6KlGAXKXVkTd3KUO55jAmG3sLRziJSt1m65hC2oMy3mgaGFirVfBIHEn
	 rsS8wXJlnEj5tBncXk+g+wAM80JRC83prvgolItZyR/Yz9Rcc4wdMRNQO36+6n/twFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=AF+7tPHlE9YgQu2AwiKRmuK7BaZSlXbTYiX9l3n6xwI=;
	b=lUZqPsAe7chnyQ4U2htm6zi6alKRoTNqcPEeoPO9K0QyWEy5j78XI1hYmojVGB5qwdAX
	 aUWoGePJ351xBr+ObSJl8bxJ/vF33gk8pFo88706f0xANa/2s36loLsNMjgFTRMKQnSqc
	 aejZ4u7QrVHoquA+yQGeskhxebqg34T2g866MpG8a2UGRmvuO/p+MT+scJiMVZ3fINxrN
	 dRujBctm3gQhn1CGvBqVXoIPq+dFYZAAJg6/9vy6R07lDBpFkjDSRh42mw2KLm4McAoM+
	 RLfEfJaUYxIO2k+e1m1cU10KspBdh5hT/V6w12G6zXCUOSRrt5twyoYhsmoq3/eM9YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=fNdw8TA3;
	arc=none smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9124A606A682
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 03:09:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9124A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=fNdw8TA3
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67ea52372f7so3249483d50.1
        for <linux-doc@vger.kernel.org>; Sun, 06 Dec 2026 19:09:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796612964; x=1797217764; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AF+7tPHlE9YgQu2AwiKRmuK7BaZSlXbTYiX9l3n6xwI=;
        b=fNdw8TA3CtN83W1bXAPITMh2cYAYRC4un+/qAecx3q2xJBljbSLOx8bQj7J1VvZnzU
         77VcA2iMvQGgxEqtKsf7dZwMhy34WKtGQwVO5Z4q2NZD6YEq8jLzFpB2ZJtZNpvz4Hs+
         memCj7uOxgeNn3cLqG4XY/pDHJWrHh0FiNYcA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612964; x=1797217764;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AF+7tPHlE9YgQu2AwiKRmuK7BaZSlXbTYiX9l3n6xwI=;
        b=hGJAkhXzuhcMkwJ01KdwsEPb9y4aD9Fx0zTtOF0RE86gfmglJbdXagUhgyXKrM588Y
         4/zcv8nEqEy3NleQdmtM/pJ+puP6EvNiaZgh6o/CCf+d56gKmiiY20vYPvIy75Uliuq5
         7+zInL7HwnkZBHZIIUKL7rAf2MlaSfh12xAGJAmtRa9MA3jkLRjmTQuz/KdHTs8BCzuI
         53R3Ss+Q1dAZD1/ARqSsoRO3/NRsDGiAeOCdj5uk1tpHh0j28HIpQigSlpnfSXaUIgIS
         Zp8WgXKOth/xqgKDn+6fxm/JDSnALz1DrGoy6+w9qdcDasv9c7+cCIqWmbRLOMOkobv2
         yiEQ==
X-Forwarded-Encrypted: i=1; AL+hErHxrAF0MWBPcidQRtwJ0LNDljnS9bgT/T4mwc7XIqWiXuBb955nTJCVlQs+ER7qJrb9egj0gxsjhRs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFttbzqT7/NJ6DgpwPImMn2gPo0mZE9ZplcdUhup0+vJ0POE0eP
	WVIqlm0pQ8ENPu3TlUkFinZG9VvQc0wrHKM+55fBnwNpR+xtQYqWZfeCTdyg98mk4Ss=
X-Gm-Gg: AZFdTZdXMR38iOSDaNbu0jpgESAjE+kuXVEtJ79L/GN2Ft7W74g+oKCwr/yz2q0MGvO
	qnoFqiPyJqNmipKoo35CjlXhbBos5MhRG1LrwG5MdI9BjLIfd8Pv+f9FuXOYi+gxWLRU/AxeC3O
	hj4Xrcv6qOZOXFvHL99nhXCSmkVTUKzhK/nCNMOoqBjPI57xEBU6GxsE0iebbUpy+rN1T//Fm1V
	LYTZYfZSrA26U3FTsM5vn9Z5vDiG7cBhqkjyZ/SnYFH5JRMJ3JCPK+q+4KpdKXiJOpfldHcNFob
	98cLkciY2sSUQ8j7nHMoPq2ZWlkRB6kszVVdzZ+zAef1CVp5Y894Nr+6kKLp1l7YjqZ8G8/bDOS
	45K7Atwj1HBgneDv/OuBFPFFI6FaIeyQxfm1aDu4KRhMhDakGqK4pqSP2IMF6DRkadiEuo5PLOJ
	mMP98WRKfHb9/3AUoFQofvPXSJMZLi4Xoj5WPjZRGbi+EZy3JFTjO44pl6tl6N6Pa64yHevYPFG
	8zVU27L2niX3d/UNXuFQRNcRQOr6idsXEYk1+0TMPkAdsQ97tq/YMbh+lVhxQNJH2ph3zEhi9bJ
	CKRsfwZ3L1JfPFcErGU+dChlOl9iBPMhQ3PJvgIWcVbRbVhnZZXvH2L63xRiwCABzcq5QBWvS/L
	W2/bMpZf6iHxe6mj50cEAjZaN1iU0OB3ZjfMl99yXWkNbUC06RIVt3MQba4hTDHEBSkX9bDJI7a
	soqVZyFrpPTAUKbTuhx/OW7dMUDhkxEKDN2kwBWubrQbJ1ZHfWO/8uMqd1I33OuOAm7vIY95oDY
	cI0F290M6mj30M7tfPXRk+FW63xVfAYmcZmGl6jwhsL
X-Received: by 2002:a05:690e:1689:b0:67d:a102:b8f4 with SMTP id 956f58d0204a3-67ecdd77380mr5922823d50.0.1796612964436;
        Sun, 06 Dec 2026 19:09:24 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd04b79sm4252718d50.10.2026.12.06.19.09.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:09:23 -0800 (PST)
Date: Sun, 06 Dec 2026 19:09:21 -0800
Message-ID: <eb48b4b725265420361362019100cabdd1d327fb.1796415960.git.chris@chrisdown.name>
In-Reply-To: <cover.1796415960.git.chris@chrisdown.name>
References: <cover.1796415960.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 3/6] mm/slab: Support selecting SLAB_BUCKETS at boot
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

SLAB_BUCKETS gives allocations with user-controlled size and contents,
like memdup_user() and msg_msg, their own set of kmalloc caches, at the
cost of the memory for those caches. It can only be chosen at build
time, so hosts which want it and hosts which would rather not pay for it
need separate kernels.

Add a slab_hardening= early parameter which takes a comma separated list
of options, so that the buckets can be turned on and off at boot with
slab_hardening=buckets and slab_hardening=nobuckets.

kmem_buckets_alloc() and friends now have their own entry points, so
building the buckets code no longer adds a parameter to the
kmalloc_node() family. So, let's always build it and have
CONFIG_SLAB_BUCKETS only set the default. Kernels built with
CONFIG_SLAB_BUCKETS=n still have the buckets off, but can now turn them
on at boot for the hosts which want them.

When the buckets are off, kmem_buckets_create() returns NULL, which
kmalloc_slab() already takes to mean the regular kmalloc caches, so
nothing on the allocation path has to check the setting. It no longer
returns ZERO_SIZE_PTR, which was only for kernels built without the
buckets code. Neither of its callers checks the return value.

slab_hardening= is intended to dictate every slab hardening feature
which can be selected at boot rather than only this one, so it also
takes "on" and "off" to switch all of them at once.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../admin-guide/kernel-parameters.txt         | 15 ++++++
 mm/Kconfig                                    |  7 ++-
 mm/slab_common.c                              | 52 ++++++++++++++-----
 mm/slub.c                                     |  9 ----
 4 files changed, 61 insertions(+), 22 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 34fe7d926ab2..df77d75a1de1 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -6996,6 +6996,21 @@ Kernel parameters
 			option which can be undone by adding the
 			"hash_pointers=always" option.
 
+	slab_hardening=	[MM,EARLY]
+			Format: <option>[,<option>...]
+			Select which slab hardening features are enabled.
+			Options are applied in the order given.
+
+			on
+				Enable all of the features below.
+			off
+				Disable all of the features below.
+			buckets, nobuckets
+				Enable or disable separate kmalloc buckets.
+				When disabled, allocations use regular
+				kmalloc caches.
+				Default set by CONFIG_SLAB_BUCKETS.
+
 	slab_max_order= [MM]
 			Determines the maximum allowed order for slabs.
 			A high setting may cause OOMs due to memory
diff --git a/mm/Kconfig b/mm/Kconfig
index dee16cb0e238..86b10b5f2d0c 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -217,7 +217,7 @@ config SLAB_FREELIST_HARDENED
 	  freelist exploit methods.
 
 config SLAB_BUCKETS
-	bool "Support allocation from separate kmalloc buckets"
+	bool "Allocate from separate kmalloc buckets by default"
 	default SLAB_FREELIST_HARDENED
 	help
 	  Kernel heap attacks frequently depend on being able to create
@@ -230,6 +230,11 @@ config SLAB_BUCKETS
 	  of extra pages since the bulk of user-controlled allocations
 	  are relatively long-lived.
 
+	  This option only sets the default. The separate buckets can be
+	  enabled or disabled at boot with the "slab_hardening=" kernel
+	  parameter. When they are disabled, these allocations use the
+	  regular kmalloc caches.
+
 	  If unsure, say Y.
 
 config SLUB_STATS
diff --git a/mm/slab_common.c b/mm/slab_common.c
index 193b5a03bc47..3659ad7f3f7d 100644
--- a/mm/slab_common.c
+++ b/mm/slab_common.c
@@ -418,6 +418,37 @@ EXPORT_SYMBOL(__kmem_cache_create_args);
 
 static struct kmem_cache *kmem_buckets_cache __ro_after_init;
 
+static bool slab_buckets_enabled __ro_after_init = IS_ENABLED(CONFIG_SLAB_BUCKETS);
+
+static void __init slab_hardening_set_all(bool on)
+{
+	slab_buckets_enabled = on;
+}
+
+static int __init setup_slab_hardening(char *str)
+{
+	char *opt;
+
+	if (!str)
+		return -EINVAL;
+
+	while ((opt = strsep(&str, ","))) {
+		if (!strcmp(opt, "on"))
+			slab_hardening_set_all(true);
+		else if (!strcmp(opt, "off"))
+			slab_hardening_set_all(false);
+		else if (!strcmp(opt, "buckets"))
+			slab_buckets_enabled = true;
+		else if (!strcmp(opt, "nobuckets"))
+			slab_buckets_enabled = false;
+		else
+			pr_warn("slab_hardening: ignoring unknown option '%s'\n", opt);
+	}
+
+	return 0;
+}
+early_param("slab_hardening", setup_slab_hardening);
+
 /**
  * kmem_buckets_create - Create a set of caches that handle dynamic sized
  *			 allocations via kmem_buckets_alloc()
@@ -432,10 +463,11 @@ static struct kmem_cache *kmem_buckets_cache __ro_after_init;
  *
  * Context: Cannot be called within an interrupt, but can be interrupted.
  *
- * Return: a pointer to the cache on success, NULL on failure. When
- * CONFIG_SLAB_BUCKETS is not enabled, ZERO_SIZE_PTR is returned, and
- * subsequent calls to kmem_buckets_alloc() will fall back to kmalloc().
- * (i.e. callers only need to check for NULL on failure.)
+ * Return: a pointer to the cache on success, NULL on failure or when the
+ * separate buckets are disabled, see the "slab_hardening=" boot parameter.
+ * In both of these cases subsequent calls to kmem_buckets_alloc() with the
+ * returned value fall back to kmalloc(), so callers that can live without
+ * separate buckets do not need to check the return value.
  */
 kmem_buckets *kmem_buckets_create(const char *name, slab_flags_t flags,
 				  unsigned int useroffset,
@@ -448,13 +480,9 @@ kmem_buckets *kmem_buckets_create(const char *name, slab_flags_t flags,
 
 	BUILD_BUG_ON(ARRAY_SIZE(kmalloc_caches[KMALLOC_NORMAL]) > BITS_PER_LONG);
 
-	/*
-	 * When the separate buckets API is not built in, just return
-	 * a non-NULL value for the kmem_buckets pointer, which will be
-	 * unused when performing allocations.
-	 */
-	if (!IS_ENABLED(CONFIG_SLAB_BUCKETS))
-		return ZERO_SIZE_PTR;
+	/* NULL makes kmalloc_slab() use the regular kmalloc caches. */
+	if (!slab_buckets_enabled)
+		return NULL;
 
 	if (WARN_ON(!kmem_buckets_cache))
 		return NULL;
@@ -1064,7 +1092,7 @@ void __init create_kmalloc_caches(void)
 	/* Kmalloc array is now usable */
 	slab_state = UP;
 
-	if (IS_ENABLED(CONFIG_SLAB_BUCKETS))
+	if (slab_buckets_enabled)
 		kmem_buckets_cache = kmem_cache_create("kmalloc_buckets",
 						       sizeof(kmem_buckets),
 						       0, SLAB_NO_MERGE, NULL);
diff --git a/mm/slub.c b/mm/slub.c
index 29bc004f186d..e051d4a3fafd 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -5783,9 +5783,6 @@ void *__kmem_buckets_alloc_noprof(kmem_buckets *b, DECL_TOKEN_PARAMS(size, token
 		.alloc_flags = SLAB_ALLOC_DEFAULT,
 	};
 
-	if (!IS_ENABLED(CONFIG_SLAB_BUCKETS))
-		b = NULL;
-
 	return __do_kmalloc_node(b, flags, NUMA_NO_NODE, PASS_TOKEN_PARAM(token), &ac);
 }
 
@@ -5798,9 +5795,6 @@ void *__kmem_buckets_alloc_node_track_caller_noprof(kmem_buckets *b,
 		.alloc_flags = SLAB_ALLOC_DEFAULT,
 	};
 
-	if (!IS_ENABLED(CONFIG_SLAB_BUCKETS))
-		b = NULL;
-
 	return __do_kmalloc_node(b, flags, node, PASS_TOKEN_PARAM(token), &ac);
 }
 
@@ -7264,9 +7258,6 @@ void *__kmem_buckets_valloc_noprof(kmem_buckets *b, DECL_TOKEN_PARAMS(size, toke
 		.alloc_flags = SLAB_ALLOC_DEFAULT,
 	};
 
-	if (!IS_ENABLED(CONFIG_SLAB_BUCKETS))
-		b = NULL;
-
 	/*
 	 * It doesn't really make sense to fallback to vmalloc for sub page
 	 * requests
-- 
2.56.1

