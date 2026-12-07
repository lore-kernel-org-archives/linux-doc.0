Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612969;
	b=EioR1GfEBBMRc3t6dC/HmoYRLi9DhvMPTFb8+P+WMW/2ERYVzNy6EkSlD3gMFgHHmnjR
	 IphD3icv26BgRdxNiAmIUrzdIorK28shWNsSRYJOaad1LnMSIjIvPArMT0hGhlbsxJ0fJ
	 E0DA45/g8ZCNE3rFO/vY7OmIFyO8UPl8Mj5WJLFtp+nsVJZGA8cn0BCS4zQtjCruA/+fF
	 vFmv0dBiBcNxhaEyCotAI7R3/menWt/4L/aGkVANAp6lcILUA/25V4WTIB3XfoTjVd6F+
	 aYmzTycoOm6ozQMn/ZV66BQpT+MmkaSfwx/BzT60UOkW1lm22VWyMW1wrnR0XF5lFfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=8c/YOFfDy6tM67Yz63oTJ6EAhuHg2+MAD/YDzL343f4=;
	b=B7xTnMtfkkHcaTv/3CaRTDii9mZPg6yTEJbrlg8WbQaMjUlJJlZcx4zNnD2CSyTheVwF
	 xxAb2id2fwMo3gUUyzc/d5h7m8SuKUgT2FP5/+ZwKN86R3g67JYK5vPtZoDRGDKHFUag/
	 u382hUhXXm8dAnY4+i3Lll1hypZgGjkH9uALFHyRpFOgAWoxFYiNwP1xMvJp+JiPeTRUP
	 HMl8EZHlX0kuh7Luam1J0IOMIpRasZGw/wzMpAiDnL+JO3B0LP8XtPoUcpLj11c6KyyZd
	 eNU552rEnotab6cD+QZHqRBZuK6J8124sw7fEmWzho+yVIYuBnlCppUK8qEt8L0yuog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=VS6whija;
	arc=none smtp.remote-ip=74.125.224.133
Received: from mail-yx2-f5.google.com (mail-yx2-f5.google.com [74.125.224.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABCBE606A33A
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 03:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABCBE606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=VS6whija
Received: by mail-yx2-f5.google.com with SMTP id 956f58d0204a3-67bfda43022so440697d50.1
        for <linux-doc@vger.kernel.org>; Sun, 06 Dec 2026 19:09:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796612968; x=1797217768; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8c/YOFfDy6tM67Yz63oTJ6EAhuHg2+MAD/YDzL343f4=;
        b=VS6whijac8xdvBJUaX/+wZVN1ozhoVD3esgWmKrSCoSHplvL1mjDvA0TCN3ewuF7qV
         mHxzrFR7gJ/Z+1CtJtUZqd0+s/p7Z4FZmuekP/zdcJTd2KgOuSLTr7ZLbcTBBYwjnTny
         FYCv99kiUtZz28JM60gwH8Af3WwN1hYLHy46Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612968; x=1797217768;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8c/YOFfDy6tM67Yz63oTJ6EAhuHg2+MAD/YDzL343f4=;
        b=C4HK9T47QZI0VscSnwHNDg6b3YcQO3g++WFe1mnDQXLfSOC4Mcg2BIge2FabZj4XqK
         9o/O7jpH4uDl+s2njNZrc0NgiNSpENRSKL7ZMV1OdHJGGBsHcnIBGBgO9YN6039rebbG
         uVilRdKmB0vA6f5Y9RjUQdOtZAw1YtXsz/oa9KoTNHx5782IrCjvK1Om3irSKJ/BVo5Q
         +D2bMoj2TvL/kFa3anm2P2xdwj3jH4fLQJzoa11TU4I7YtB1mGqpKl6YF0NpOVn2ydce
         uYIFRGAkm4bmHeOKe6WHVhPN9+h7C5FCudGLEMcVg/YZ4fpQRLmg/7YWPIUNkZA6Dx8I
         Oz3g==
X-Forwarded-Encrypted: i=1; AL+hErGtAYJ6HDend3pj9j0/lsaBG56DlPE4cqwLBD0sA+lej22bM5hDR+RJaascX9GKAn5Cn60/8US+z7Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqzIkA30EUyWUl0LsQguV+SByJtBTYoFu+CzRxXycG1SH6Zj62
	KMmiY+mtMOHcCUzjZ5kPNXITHUByT+byXg4O93ux/YFVAo2eIsoU4CJcJ8S+Rx1zjk0=
X-Gm-Gg: AZFdTZfEQEaC13KA654cmjFA0rp5+qYLqkR1SHAvwddv0+Rmg5hYqfR6FhJszg5whBB
	foHqsM/sjhXtF2J75De7OROerXUIcIvg2YYymaEvRXoYrtd2UINvs4QC245L+J5mgHXjvY4dE3x
	cAwtRu/IdSfTO/tUab4oigBc9uRC3nKOsRDDEru0nYAS+7XSMtSBlZc7P58+0u6YGFhjl3we+zA
	wwpzfX6rofLokAOnaVjw+uVQc71i0lm56D01dHwMkOOu/76IPkud4llQU+G1/D0WQfcsyOW/oAB
	AFdBIw3ZVYNy53i2BF+pbyc3vdevQD+Jew51dnuvVg+vg4pvxfs6QrVnoRaHapqJPuFl7641j4D
	LEv2fraDLli3RFoV7KxiCJJaoO2x0cAsJwgnlmHeaT0TG+A//L6gBnon5pBEkGXENWAob6Tth5E
	hkcfxMsb1Au476nm+EL5npoHvN9SU63plIIeo45WX3xqg2b0PQ8tRRDFo98FlQdrrTDuU29j2On
	pNpPMuXWfmT38g9iSfNeVg+BPOtHqY19bnjczaV7w9k3tYDdRGEgAuZSDZQ8+xh723yYpz6icJM
	ZAO3fOH4DWoK6tQk5A3jydN2paz1qZ8TgRG3UZJMLmo7hGzN5JSh9YIZcaOImqemsKR/iQIDHvG
	Mgmmd2G9+TqphQ7oU9smpQEbjGITXm3CBsEqI+cU+4DTSbdcrYS4er7KWMcndHvbR5+13X4pk+H
	VQPNf5pfcQHz9vl5jZQpUhrG4mph8EQ9wYobJWFdPFcjnvzbcGw1qzlW3QH7P1BgHwoVxnsLtXE
	vynLmC+aL3Oem5njmSQ/Dg=
X-Received: by 2002:a05:690e:191a:b0:67c:332f:3fdc with SMTP id 956f58d0204a3-67f7248bd41mr4262467d50.82.1796612967849;
        Sun, 06 Dec 2026 19:09:27 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd1e19asm3923302d50.18.2026.12.06.19.09.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:09:27 -0800 (PST)
Date: Sun, 06 Dec 2026 19:09:25 -0800
Message-ID: <52dee5b5e00d5f469729485690e981800184b5ce.1796415960.git.chris@chrisdown.name>
In-Reply-To: <cover.1796415960.git.chris@chrisdown.name>
References: <cover.1796415960.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 5/6] mm/slab: Support disabling KMALLOC_PARTITION_CACHES at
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

KMALLOC_PARTITION_CACHES creates several copies of each normal kmalloc
cache and spreads allocations across them. That costs a fair bit of
memory: Harry measured about 18 MiB more slab memory after boot on a 64
CPU, 64 GiB VM, mostly from under-used slabs [1]. It can only be chosen
at build time.

Add partition and nopartition options to slab_hardening=. Partitioning
is still enabled by default on kernels built with
CONFIG_KMALLOC_PARTITION_CACHES=y. When it's off, the copies alias the
normal caches rather than being created.

Unlike SLAB_BUCKETS, the config option still decides whether the code is
built, because with it every kmalloc() call passes a token and picks a
partition from it. Kernels built without it shouldn't have to pay for
that, so partitioning can only be turned on at boot where it's built in.

Let's leave kmalloc_type() unchanged since each index simply resolves to
the same cache when partitioning is off.

Link: https://lore.kernel.org/r/179312451613.474906.1475329637924619088@kernel.org [1]
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../admin-guide/kernel-parameters.txt         |  7 ++++++
 mm/Kconfig                                    |  5 +++++
 mm/slab_common.c                              | 22 +++++++++++++++----
 3 files changed, 30 insertions(+), 4 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index df77d75a1de1..0061767a99f6 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -7010,6 +7010,13 @@ Kernel parameters
 				When disabled, allocations use regular
 				kmalloc caches.
 				Default set by CONFIG_SLAB_BUCKETS.
+			partition, nopartition
+				Enable or disable kmalloc cache partitioning.
+				When disabled, the copies of the normal
+				kmalloc caches are not created.
+				Only available on kernels built with
+				CONFIG_KMALLOC_PARTITION_CACHES=y, where it
+				is enabled by default.
 
 	slab_max_order= [MM]
 			Determines the maximum allowed order for slabs.
diff --git a/mm/Kconfig b/mm/Kconfig
index 86b10b5f2d0c..7c1b09769fc5 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -265,6 +265,11 @@ config KMALLOC_PARTITION_CACHES
 	  limited degree of memory and CPU overhead that relates to hardware
 	  and system workload.
 
+	  The partitioning can be disabled at boot with the
+	  "slab_hardening=nopartition" kernel parameter, in which case the
+	  copies are not created and all normal kmalloc allocations use the
+	  regular kmalloc caches.
+
 choice
 	prompt "Partitioned slab cache mode"
 	depends on KMALLOC_PARTITION_CACHES
diff --git a/mm/slab_common.c b/mm/slab_common.c
index 9fadd8e723ac..ddae8721ba4c 100644
--- a/mm/slab_common.c
+++ b/mm/slab_common.c
@@ -422,9 +422,13 @@ static struct kmem_cache *kmem_buckets_cache __ro_after_init;
 bool slab_buckets_enabled __ro_after_init = IS_ENABLED(CONFIG_SLAB_BUCKETS);
 EXPORT_SYMBOL_IF_KUNIT(slab_buckets_enabled);
 
+static bool kmalloc_partition_enabled __ro_after_init =
+	IS_ENABLED(CONFIG_KMALLOC_PARTITION_CACHES);
+
 static void __init slab_hardening_set_all(bool on)
 {
 	slab_buckets_enabled = on;
+	kmalloc_partition_enabled = on && IS_ENABLED(CONFIG_KMALLOC_PARTITION_CACHES);
 }
 
 static int __init setup_slab_hardening(char *str)
@@ -443,6 +447,10 @@ static int __init setup_slab_hardening(char *str)
 			slab_buckets_enabled = true;
 		else if (!strcmp(opt, "nobuckets"))
 			slab_buckets_enabled = false;
+		else if (!strcmp(opt, "partition"))
+			kmalloc_partition_enabled = IS_ENABLED(CONFIG_KMALLOC_PARTITION_CACHES);
+		else if (!strcmp(opt, "nopartition"))
+			kmalloc_partition_enabled = false;
 		else
 			pr_warn("slab_hardening: ignoring unknown option '%s'\n", opt);
 	}
@@ -1032,10 +1040,16 @@ new_kmalloc_cache(int idx, enum kmalloc_cache_type type)
 		flags |= SLAB_CACHE_DMA;
 	}
 
-#ifdef CONFIG_KMALLOC_PARTITION_CACHES
-	if (type >= KMALLOC_PARTITION_START && type <= KMALLOC_PARTITION_END)
-		flags |= SLAB_NO_MERGE;
-#endif
+	if (IS_ENABLED(CONFIG_KMALLOC_PARTITION_CACHES) &&
+	    type >= KMALLOC_PARTITION_START && type <= KMALLOC_PARTITION_END) {
+		if (kmalloc_partition_enabled) {
+			flags |= SLAB_NO_MERGE;
+		} else if (type != KMALLOC_NORMAL) {
+			/* Use the normal caches, which have already been created. */
+			kmalloc_caches[type][idx] = kmalloc_caches[KMALLOC_NORMAL][idx];
+			return;
+		}
+	}
 
 	/*
 	 * If memcg_kmem is enabled and this is a KMALLOC_NORMAL or
-- 
2.56.1

