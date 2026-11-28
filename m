Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795890170;
	b=qYvjOloXcQoZS0oMtIya3NPUhpu54spFCyLwByAL0TZycftpNcWRI4oIYEIRBw5o9OSv
	 LQYEoA/CG/3EhNBvuCqUzvfSM78g10MsGXeViXhuDJEdA/h5PXWJ28nJ/1LUBc9RIzT9v
	 4R7FRJhdpbMCjZtaMBEGpVcAJeEvx9PXA1SPe3UErUcsGWJkS2+mZogkLU5wbS5GvQhfG
	 etvOMdUzNRHPcQ+tYFL/xdxeZEIoiN6k+XDIdaLPI6O3rPYBc+FSa2qCk6K5TmT2sbH94
	 Tz+z/VUT8WEQAfYRK8yzVif0ygPkrUWrX81kPLid9Fg5vBgTOcWePcMBfS/KE/zEuPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795890170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=aV005nlXwa4FadjJiJVdiBlTfLpXomA4NMKCwUnRk8c=;
	b=CDhXBHkvUPy09AsQ1uaDTvh59cx/cV9JgnWVeatgnY8RQPUbq8zLIaFo0XctWUD8A9l+
	 7XNWJmNm5+/TbCeTgNzFGv3jdtWhlQgh6H3/MI2NrU0Pe16d0sBdkQacN2k94c+NS8FiA
	 3l/MsxLxlnuqDD+v3zTOwM+ZAVeINwuVrlhz++Iz1KsYRH0m/6w3t1Q3NeUhUZf71noj0
	 GLsWYz1cHN0G2HIdngqis2vpXPuw/WyQixnycaWtS9q/e9LjyJRcqDGzHUJx/78IWrVa/
	 j/t1V+NYf4BF64ZFYk9tjPotNiMQz5vQRtYNYO6h8cnY9mUZWyo4OpAyfRod+CZY4+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gFQ3Zn08;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB1BD606A31C
	for <linux-doc@vger.kernel.org>; Sat, 28 Nov 2026 18:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB1BD606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gFQ3Zn08
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4d86f5328so60290277b3.0
        for <linux-doc@vger.kernel.org>; Sat, 28 Nov 2026 10:22:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795890169; x=1796494969; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aV005nlXwa4FadjJiJVdiBlTfLpXomA4NMKCwUnRk8c=;
        b=gFQ3Zn08Kt6gUMcglUm7ISwQT2MTsvnMA3TfVjqEOfUW9sPTB1x4mjJ79b3s10Uoba
         4/ZLLYtTiWiUG/ZB17NEjVMnxzoDwDHb4xakVhIjdm/4s4yTalXk57mkbHGCHxd8zWXY
         QaN5pNAyMYAGVPDqqcec4V3D1h0uG0IYliT5k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890169; x=1796494969;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aV005nlXwa4FadjJiJVdiBlTfLpXomA4NMKCwUnRk8c=;
        b=VLvi2EMWZH9C8oaA7pId83txhL6JDwtBy4D3+UFBZ1ER/An3im7U0sctNkQY99tS1B
         wFow/ADhs6r5yY3GwS/KBj4YM2VIlmg9vb7TRedOQsg1A3/FVh8fvz33GhWiXen7jfNY
         LcvzRMiMicRxXoVpqOX6iLNIFwMXQwe1Pywkgza7CA0/gJ545gPIocLJsgjRW0fFmp5d
         s7oH3ddRZ3RcSSvhPMGurnaMJng5fziRnlRuo742bkF43A2Z7xsS0RQyTvBimCYcZp3A
         W4Uy2PvKUBFQVxUc/0zOCd5I6oiTzsv1GhIKCb3ZOgnxwBub+s2vi391RwNBRIATz0Y4
         IEHA==
X-Forwarded-Encrypted: i=1; AL+hErFT9KIWNruw5vSwaUZXyc00eeQjMcwnxZ7Aft/jdNsyQqgc1es8Ey6FPztCubBAzSRNH48NvCdbqg4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/iwmwNMJWFkbq7J40iq6md693Fh2v/SVmuLTkZuHaLTN1oC6Jb
	4/OjuOvbu2NfiXXWNeFo/29DukwtRy09Cm0sUh/FfukPQqMeP2RuLjeCZCn2Oq6olJw=
X-Gm-Gg: AZFdTZfAbwzElo/9QxvCOLIQlntc0F1KEvfhKy2fwthygj3pB0d9UKveQL66EywS+37
	PxYQKESQAtY+ihcGZbOVHDJxsgmMIt25Bdl/rIBRjJ28fanN67KTfcQUaJTBxSr/lGNv0GlTnCF
	SFM5UkOmNYXgpGYqSrewitP9IfQcdSkGyvxdT9pZ34o7+w81kOi7vCgYxXdg9QJGmDAzHXU8FZt
	QACE3Ceh/CRsU+rmQiTsH86IyP89PdlGRfPBWhzOgbNpL6+4zIrkS+Ejtl1E+8NlhIiGzkakGr1
	NyI2a5VxANkzpz1Rx9amIv+2rF/UlCNzJNGzmnxfNxgMkHqPkZJcVgAeMv+bzm7/xAp3VdUg3rq
	AyY6BEEfVjdXWQntxTu1BlJhRC+OZogwmPSK/BKTOKEiScApG/jG0VljAuIVNxvXQGd8ts8LLTk
	zEDC1WesoKx2KAuAwjBBRvCdbwmYjDu9sdATtNM8bq9DLoB2Arvp0iSmhmwEcjxsKvVQMd9WVEC
	/K2Pf/OmSPmOG8MPWohSHA9a+7FZ2m8dDgiMoWfqFX4kzYH3uTEr85uXbbWRZQsnYkGgSaIkXId
	f9p3aLoNJ8kPEDFCHmgk7hlK7fPRgJuhZW9HONxoqptyH5aQt9NYMJfn3SoGPwwNv2P+uiC5E6y
	v3+SBcl+2OVuTIS6Asj67v+OryiStsHmXCS6XXFE3LoOl79/rSRU0axy2zKtBFUa/Tsi/2HxIlI
	qKmTwTR9PZmj6+3OeuRBQkYZIJujsEIMg3jKEsd481Ia0HyEQFNcriAfI/cg4ob0MlNMXwQPv1C
	LzncLcucwHvM4t9zX0J2ks=
X-Received: by 2002:a05:690c:e3d2:b0:8b4:f326:c4e3 with SMTP id 00721157ae682-8b5204afe1amr116815887b3.39.1795890168721;
        Sat, 28 Nov 2026 10:22:48 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b520330e86sm110398447b3.38.2026.11.28.10.22.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:22:47 -0800 (PST)
Date: Sat, 28 Nov 2026 10:22:46 -0800
Message-ID: <aaa3dca721f847b40f0bd61f2f2fea9348bd77e3.1795889281.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2] kfence: don't allow static keys mode on x86
To: Alexander Potapenko <glider@google.com>,
    Marco Elver <elver@google.com>
Cc: Dmitry Vyukov <dvyukov@google.com>,
    Andrew Morton <akpm@linux-foundation.org>,
    Jonathan Corbet <corbet@lwn.net>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    kasan-dev@googlegroups.com,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    linux-doc@vger.kernel.org,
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

KFENCE can gate allocations by toggling a static key for each sample, or
by leaving the key enabled and checking an allocation gate. Static keys
mode saves a load and compare per allocation, but sends IPIs to all CPUs
each time it toggles the key, which is twice per sample interval.

On x86 the saving is too small to be worth that. In an 8 CPU x86 VM, a
kmem_cache_alloc()/kmem_cache_free() pair takes 8.0ns in static keys
mode, which is the same as with KFENCE off. With the dynamic branch it
takes 8.4ns. A kmalloc()/kfree() pair takes 13.3ns in all three.

So static keys mode saves about half a nanosecond per allocation at
best. At a million allocations a second on a CPU, that accounts for
0.05% of it. Toggling the key, on the other hand, takes milliseconds on
machines with hundreds of CPUs and can hurt tail latencies, which is why
commit 4f612ed3f748 ("kfence: default to dynamic branch instead of
static keys mode") made the dynamic branch the default.

Given this, let's stop offering CONFIG_KFENCE_STATIC_KEYS on x86. x86
configs that have it set will get the dynamic branch from now on. Other
architectures keep the option for now, because we don't have numbers for
them yet.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
v1 at https://lore.kernel.org/r/auA7FdubFEDVPB7v@chrisdown.name

v2: Drop the boot parameter and stop offering CONFIG_KFENCE_STATIC_KEYS
    on x86 instead (Marco)

 Documentation/dev-tools/kfence.rst | 3 ++-
 lib/Kconfig.kfence                 | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/dev-tools/kfence.rst b/Documentation/dev-tools/kfence.rst
index b03d1201ddae..88acca8a00e6 100644
--- a/Documentation/dev-tools/kfence.rst
+++ b/Documentation/dev-tools/kfence.rst
@@ -264,7 +264,8 @@ through the main allocator's fast-path by relying on static branches via the
 static keys infrastructure. The static branch is toggled to redirect the
 allocation to KFENCE. Depending on sample interval, target workloads, and
 system architecture, this may perform better than the simple dynamic branch.
-Careful benchmarking is recommended.
+Careful benchmarking is recommended. This option is not available on x86, where
+it saves too little to be worth the IPIs that toggling the static branch sends.
 
 KFENCE objects each reside on a dedicated page, at either the left or right
 page boundaries selected at random. The pages to the left and right of the
diff --git a/lib/Kconfig.kfence b/lib/Kconfig.kfence
index 6fbbebec683a..0b11010934b6 100644
--- a/lib/Kconfig.kfence
+++ b/lib/Kconfig.kfence
@@ -60,6 +60,7 @@ config KFENCE_DEFERRABLE
 config KFENCE_STATIC_KEYS
 	bool "Use static keys to set up allocations" if EXPERT
 	depends on JUMP_LABEL
+	depends on !X86 # Saves too little to be worth the IPI broadcasts
 	help
 	  Use static keys (static branches) to set up KFENCE allocations. This
 	  option is only recommended when using very large sample intervals, or

base-commit: 23cd682622886800b912219e307cf46a99f69c10
-- 
2.56.1

