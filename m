Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935031;
	b=3jihq6AYMKQiBx8/7aiP1Skig5K3n6LKCpNJQDL1nv/DpJTxy+6egEFUlrXuf3u3sEB2
	 z0AtL3E2XMeR3Megl7v8lF5XAwb/buI9EfYa4xvZptl1zV6zwW8rQrPuV3OREaKwHUfrr
	 C9qqBar0jA/R4PyxQBF80grQG7T7jg19nFFrB5NUdRnDXF8ISFRTGCf8YBgKMEJCqRbRa
	 IdXjKmxSkJb/KLBKXFPlKoS8binmAaw0tlYH6Yx6AG4mgoXCSxQDQjKzs43yZpZDf7+/X
	 B3W2SN+pOxMcTmmZtdmbN8ZzZaAowd+YMIOtc7oyJAHFdonCuVAlnNTMoazZ1PQN4TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=OYBtjLeozlF4KpHleuImxHU73nkkxKUSU3jzuCQowv0=;
	b=V07FGUeEtTofE1MsNMZm6qYoPFeigttzaPUjIEXeR8q3wZVIEQ3xL4PE0euTqDd9KMAQ
	 WmWgQy39rvVrJledy5AsUOjqW8p1enoBFBAPyIWRXiiuzvqBxyYfwbGObm9ansgG9bvxF
	 SnkHs0P2EdFZvRL6981SbS5wWBCRFrbm3qJy5GNJ9sn79qqXNd5wiR0JzlU/jyvcMCuHh
	 Eg9hgcORQ2/gvyQSfafvz6uGxD0Gm3qkhXIqVZZC/FaANALb/zwev8kd97FXa2ixg82nl
	 Dq43IaEI4P5RuB/JgBViFbHDrkijmYLPsWFNLlIUUJS1N4QOg9xFjlkHKj/eHNCAjoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="FvPGK/IG";
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3020B606A693
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 20:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3020B606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=FvPGK/IG
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b2d14968c9so2051427b3.0
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 12:37:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796935030; x=1797539830; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OYBtjLeozlF4KpHleuImxHU73nkkxKUSU3jzuCQowv0=;
        b=FvPGK/IG1lk+OW5801H3LhKhtfx59q6fEMWzPen4v++Hxj8cMyUcps9n2KSNMSIre8
         KEwchRPMOp7ifLhxVSVcaLcL2vfaXhJsYgU333dAVAB3q8a74dgBZdnflBBAP8qxBZC0
         lnCD4bIasIFo5rBaQhW5QyUQ3wWOlhB1bw4bA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796935030; x=1797539830;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OYBtjLeozlF4KpHleuImxHU73nkkxKUSU3jzuCQowv0=;
        b=zhf0PlPSRQxq40N9QCudBv4qzoAkbNZ8epwwGtV7gcyHFc9eJ/Fg6BltgpRkDXfn9d
         JUvA7t0NAHCRkzOtW6oFF3QMfprVIzYVfY4QYez1P13eD1VWCUHbkL2BwpYZefdXYAAk
         vF06EqXJBYPHGvV016uHfL3eVT8xqikrtCRo6L3tOgPtTa23uAzdy9OM+pSLi77ByUoS
         k5bEbidqFRJmJ1p+WJLfz4Xa4RXmflrq7ZL7KQefpZTgmyFLToy0qr98F4OpYn/uJk3B
         qAZfq1IjNHHBjgW4IENPWhvxcqsSWloHABJmNwdT3GhGYVD4jwrkkLh3I5BWRz/9kRt0
         95gQ==
X-Forwarded-Encrypted: i=1; AL+hErGBy4Se2n30IfeViHgYtQNExKl5yIvVqiy4hvFYlXKf+X3IfUbKZUqmNad7TPFSEFsabXUDFyaBlF0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8kwfIRHfhesRSqDsDsBtahbIdDaqJ3RMl0o49pr31XPrFLxlGn
	8gyHFdAcTjvohptE1E6+eNpimroBa5bRcEkYflGmNC1Ve8/GSwZqWZ0K9H/8K60lQUM=
X-Gm-Gg: AZFdTZfl8olL57C5/ZiwW6NvbGOzxCm1SId+BE6uncEsQo1fk+dy2D0BQWBYH73G1DQ
	DdIXe2RzvcQ4JUJC2YKHOQCVMhnnf+lG4qeSLCrVu68jty5hMiVHw30lYvq6oy6fAcvyN6tmrzC
	oQVaPwizSPJfesYaf5ZFn0mRY9zLgHlzRltcXhNF/QGJ0j/mMMdY34JZbtun80kmdlMPGpAa1jP
	BJmxi4rfZVowgrYwILkh1TuHJHMo0s3mLc4Bu1S1eNCH82Di5X0WyMQBfXiRSEFvrp/7q+ypLa4
	fWoO0GzwJEbmZoHOAfSfRd+lN/g0ou/qd5udCz+7q8Ik3jOd+pEgbW7GULQNWLxSnY4qndomRuG
	WJ+wtnTTK9Y9RnRUFbPx+j1dHc5WJMwFT/3ogNJuV3hCwNknVj/a83O1oO08hbbLMHRLWbKK7ed
	kpn+slouXuEH4Zd8vJRz+lbsXrCqILVRo5FnmX/+siC7Qvhc3h3hCXcLi79D1DbJUeK1RYUspje
	kIvxIL3GU1LWwwjy7Lpa09gvt28NUep3VWGSbcwybV1QAcWc97tkyiA1lTt8VQhmu469RKvOe/T
	9wr1DWsm5Ij7/BFXwNvpSoZwew8BhcsI0ycIEOSQ1KvgZOUmuzzD8FEPp+iCLjHx0dve0O8B9Pw
	uZe7DMvL42gdYnGpJqVJBDlC8qwEgWohXqvF4owrIYQJ7M/nRonwn2j4AzSkleU99d6fwh9DIg0
	FgWhSEOwCf/palHAYUVeh53YTUvuoqTLcTaQbaw7T6JoULp6FzdtYz+fpUqvnuKieujmzKTDKmC
	doSTWwxzrywvDWgpA0=
X-Received: by 2002:a05:690c:e154:b0:8b4:ce75:d141 with SMTP id 00721157ae682-8b75eb16cacmr730227b3.57.1796935029914;
        Thu, 10 Dec 2026 12:37:09 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ebc71adsm948337b3.29.2026.12.10.12.37.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:37:08 -0800 (PST)
Date: Thu, 10 Dec 2026 15:37:07 -0500
Message-ID: <c290893412df36aae1ce31d2abc0e9cbefaf0f1e.1796934988.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] kho: docs: note that early allocations use memory without
 preservations
To: Jonathan Corbet <corbet@lwn.net>,
    Mike Rapoport <rppt@kernel.org>,
    Pasha Tatashin <tatashin@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    Alexander Graf <graf@amazon.com>,
    linux-doc@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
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

The boot memory regions section says that after kexec the new kernel
only allocates from bootmem until the page allocator is up. That stopped
being true with commit 14773e2aa4c5 ("kho: extend scratch"). Once
kho_discover_noprsrv() has marked each 1 GiB block with no preserved
memory MEMBLOCK_KHO_NOPRSRV, memblock allocates from those blocks as
well as from bootmem. HugeTLB pages that memblock allocates at boot are
kept out of bootmem altogether, and since commit fdd843f2be1a ("kho:
exclude hugetlb memory from scratch size calculation") they are not
counted when sizing it.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
This is based on the liveupdate tree's next branch, since it needs
8bf088cb4aa5 ("kho: docs: update description of bootmem regions") from
liveupdate-7.5, which mainline doesn't have yet.

 Documentation/core-api/kho/index.rst | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/Documentation/core-api/kho/index.rst b/Documentation/core-api/kho/index.rst
index b09547e10ba2..92860ed1bdd2 100644
--- a/Documentation/core-api/kho/index.rst
+++ b/Documentation/core-api/kho/index.rst
@@ -47,8 +47,8 @@ Boot Memory Regions
 
 To boot into kexec, we need to have a physically contiguous memory range that
 contains no handed over memory. Kexec then places the target kernel and initrd
-into that region. The new kernel exclusively uses this region for memory
-allocations before during boot up to the initialization of the page allocator.
+into that region. The new kernel uses this region for memory allocations
+during boot up to the initialization of the page allocator.
 
 We guarantee that we always have such regions through the boot memory regions:
 On first boot KHO allocates several physically contiguous memory regions. Since
@@ -63,9 +63,19 @@ Regions that would be empty are not allocated. For example, there is no low
 memory region when ``ARCH_LOW_ADDRESS_LIMIT`` covers all memory, and there is
 no global region when ``CONFIG_NUMA`` is disabled.
 
+The boot memory regions are not the only memory that early allocations can use
+after kexec. Right after ``setup_arch()``, the new kernel finds every 1 GiB
+block that holds no preserved memory and marks it ``MEMBLOCK_KHO_NOPRSRV``.
+From then on, memblock allocates from these blocks as well as from the boot
+memory regions. HugeTLB pages that memblock allocates during boot only come from
+these blocks and never from the boot memory regions, because they can be
+preserved. Allocations made from ``setup_arch()``, such as the area reserved for
+``cma=``, happen before this and can only use the boot memory regions.
+
 By default, the size of the boot memory regions is calculated based on the
-amount of memory allocated during boot. The ``kho_bootmem`` kernel command line
-option may be used to explicitly define the size of the boot memory regions.
+amount of memory allocated during boot, not counting those HugeTLB pages. The
+``kho_bootmem`` kernel command line option may be used to explicitly define the
+size of the boot memory regions.
 
 The boot memory regions are declared as CMA when the page allocator is
 initialized so that their memory can be used during system lifetime. CMA gives

base-commit: f527cc23a314f16773b2d1f75cd57ef08d1f2f24
-- 
2.56.1

