Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675719;
	b=zeMJgx3SzU0jBEuvY1ASESBOLkPJR0F0l+yK45StYvyw1sDoVnX0OJ1d88fNamxQcLJd
	 t5BefByTdYnLQNr10TsvHB7dL6mg9cK2L27Z5A3FrdIkm5CifENoyUOTSBzkUH4QUpPEd
	 ChUceyaaD5sgUmKBGPNUhUZ+6h/1j4lkEGEOvKaZGR2opkGLR3OKewWtW8NK0SLlz/t7F
	 liqd8cJ2GqRA1PNmCFA4JLcXPiiN9ZLYFds3CD+usk25f/CMX9fkdJIP2RvU1yOC3ilNN
	 R2V88DXDg3LDVW8RUyLmxcBGcEsfLuY6hpHHoJNLLAFj0OucdDkxzjEGYPU3hiCGcRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=OyKVmMoIzNALOLlsNkDGwHY3UpeaNnrlEleAsyZK2xk=;
	b=SClP/QYPwT7aQym0eEyGh3bRGm1auLs5BI0j3gGDF6NYiuWL+K0TmZ+xxbdp1c/UlhVi
	 TyRVC96ojFTwUxR2NvetMX3h5uGUzp5OWTOq9DsXYfJIamx6/nU0NMdRe8lvRupVsy+2N
	 5P0L9YQ4J9Etgq5B5z+zrKxs9t6W+gOamDJ8MMUTNgt/Q1/W7iHboPnih6thsmtiQt3SS
	 sS7LSL/slnraJp1XCoclXIHktqcofmuohupF7/IqzV9VobVpnzCGqwo4uaS/6YPVUHvF6
	 DjTTRbljW5p/0lCx7uE3vH5IsrNhZBe+j7xQ558+EOvsIFejknDDKhHGRqSll6xIEwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uW5Qop5W;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA7B606A69E
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 20:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAA7B606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uW5Qop5W
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b51389f58cso39549057b3.3
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 12:35:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796675718; x=1797280518; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OyKVmMoIzNALOLlsNkDGwHY3UpeaNnrlEleAsyZK2xk=;
        b=uW5Qop5WiDd+VidefxX+BITnqSxWunbssiMrUoK3G93H6SEaBvizN4yTTfMDzvrXJK
         ty6WK98SA09q2fXWti4gmpS4AZE1iyKSCxdHfE45bu9DIVhlMOiAnWxmftSkBqCNWlRn
         CfzeFeI9RhuyKvgBzYO45uczfVvKMU7I2mxNk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675718; x=1797280518;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OyKVmMoIzNALOLlsNkDGwHY3UpeaNnrlEleAsyZK2xk=;
        b=XfT7tlgqR7Vm1w9ayWqgrtjUG8LVZAOKjTrg3fHD2g2iPpqH9WUv5Bmixc4z/tjaDk
         DuPb4f14JBB2x3UUcPtVYwTSTEagWNt+db8qK2Ray/exp1d9rmn8y9wHSQmxcxWWoInO
         C8RqaZqO4E/lFwSCzf3L6szAzJ+LHkiOaa0J95cf/1e0+ZJqKoL7vrsRpSsStm3DLrWZ
         k3SeBIgW4FYSFoVjXKndIxZaoMqi95pTeWM5zE3BRYY4S0tWRygxGyJ/WWhofjFhclAM
         1Er9XV+lQL3lX9g6LJ0u5ebvmv8tDUp0HVUoGpbEzbgH63/dpbFB4uQkEtXchZWtASjZ
         Nf7A==
X-Forwarded-Encrypted: i=1; AL+hErGoFCUFS7x5yv9hJBGLHiA1yNLB5jTLtjvhqsGtAqp7qBAFwcGx2EpfAFk9tP74xapqvkGPQOKoUk8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7MYcn84VCZxpMbW5C1m3UNbZeVqtbqHR6glkZLzvXw9YSooa/
	lbCDZQE5CUMtjy9RaI5yqJc0FAQ3q48gPzITx1ywnAVwA+p10hG3s/d2OB2Hmr+H3i4=
X-Gm-Gg: AZFdTZfb8/pEVIk8LDbYsWCsy4Ne2MyN4lqqsHYEl39jmGW5r8ZcMU9LX03VdS2DqlM
	Jl4UVeiOYxsi6ZvovHvsJxEqIk+BWivWRaUhMcqrElA0uIc4pJEiGefAh67VipSVPznUcyXTIGh
	CzMq1z5cxYcio/PHri1NiAnN0kSAwgufUBKTPRyQgv7Q/AQMPDhNLYY2/GwNLpONJ1795nONXJy
	6Lx34WgTNOI/jb5IGUjKrPaNwMXMXZjf18Pu9bstXrMKOJM8kQ4525U6A+no0NVf6nUOKWnCDL5
	wPhTskHTALqDzg21vUGAy5NRctD934v5ih92A0M4AQrHYzt2TcsRNzjpvkolj0PhgVHDJ4Xf/k1
	1t3gmcAUbZCAzP19oTWlYhQbWDLDBvXPV6YhgL8EEdtB1TOLsYi/VKIqYfX7aLRTvqdG3LyCr+N
	9qkG/ENin/E8u2YEAGmRPAp6Qqi3jwEMRZSqqc/uzBEsxSMGyxMVoLpwfkfefX8KHkWGjv1S5Yt
	PBte7HsNaHG1xMIxhFKtpimTOVL9R3i5E1799bK98kPnfbdFXXF91f/fxPjihGRVQUbbHH08WK1
	w7HkVR3qB3ATvdMuPL2PLq+Q7oCY9o3kRVOkgpcUCzfR5LkUO7CdhCDR5hDNC5AU/y2TmoQcDm6
	3eAAReiP1b2buIIDvRNU4RThA6KYTUgdOb9VUpQHReuWiVlWg/XGe1VdG09NyCAg2IzIgZt5YPi
	c743SqA3QPx5ZfSq4GWvGcDkJ3xQuMKp1QFfyMPVTIkLRwPIXkUFXzNc/PXmkJSZH0H/r+OxVWh
	xPiRbeC4TJ5DNS2kgecfLs=
X-Received: by 2002:a05:690c:48c3:b0:8b0:a352:f999 with SMTP id 00721157ae682-8b660651c9emr41411297b3.36.1796675717900;
        Mon, 07 Dec 2026 12:35:17 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0be01771sm4926734d50.2.2026.12.07.12.35.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:35:17 -0800 (PST)
Date: Mon, 07 Dec 2026 12:35:15 -0800
Message-ID: <8f39bcdbac601d37bc939d43e62cd03588c5b10b.1796675686.git.chris@chrisdown.name>
In-Reply-To: <cover.1796675686.git.chris@chrisdown.name>
References: <cover.1796675686.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 3/3] Documentation: kdump: Mention that the crashkernel
 offset must be aligned
To: Andrew Morton <akpm@linux-foundation.org>,
    Baoquan He <baoquan.he@linux.dev>,
    Mike Rapoport <rppt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    Dave Hansen <dave.hansen@linux.intel.com>,
    x86@kernel.org,
    "H. Peter Anvin" <hpa@zytor.com>,
    linux-doc@vger.kernel.org,
    kexec@lists.infradead.org,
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

kdump.rst says that if the start address in crashkernel=size@offset
isn't aligned to the architecture's alignment, the space below the
alignment point is wasted. That isn't quite true even for s390, which
rounds the start address up, since the reservation then just starts at
the next aligned address and the memory below it stays usable. But x86,
arm64, riscv and loongarch pass the offset unchanged to
reserve_crashkernel_generic(), which actually has different behaviour.
It, instead, simply reserves nothing at all, which is quite different
from what the docs say.

So, let's document the rules here to avoid confusion and kdumpless
chagrin.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/admin-guide/kdump/kdump.rst       | 15 ++++++++++-----
 Documentation/admin-guide/kernel-parameters.txt |  4 +++-
 2 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/Documentation/admin-guide/kdump/kdump.rst b/Documentation/admin-guide/kdump/kdump.rst
index 7587caadbae1..b0c270ba66e6 100644
--- a/Documentation/admin-guide/kdump/kdump.rst
+++ b/Documentation/admin-guide/kdump/kdump.rst
@@ -264,10 +264,14 @@ crashkernel syntax
 
          crashkernel=256M
 
-   If the start address is specified, note that the start address of the
-   kernel will be aligned to a value (which is Arch dependent), so if the
-   start address is not then any space below the alignment point will be
-   wasted.
+   If the start address is specified, it has to be aligned to a value which
+   is arch dependent. For example, it is 1MiB on x86, and 2MiB on arm64,
+   loongarch, and 64-bit riscv. If it is not aligned properly, nothing will
+   be reserved.
+
+   However, note well that on some architectures like s390, unaligned start
+   addresses are rounded up instead, and the reservation starts at the next
+   aligned address.
 
 2) range1:size1[,range2:size2,...][@offset]
 
@@ -341,7 +345,8 @@ Boot into System Kernel
 
    On x86 and x86_64, use "crashkernel=Y[@X]". Most of the time, the
    start address 'X' is not necessary, kernel will search a suitable
-   area. Unless an explicit start address is expected.
+   area. Unless an explicit start address is expected. Note that X, if
+   explicitly specified, must be aligned to 1MiB (0x100000).
 
    On ppc64, use "crashkernel=128M@32M".
 
diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index dce9b8f3ae98..8a41b45b1e47 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -1061,7 +1061,9 @@ Kernel parameters
 			upon panic. This parameter reserves the physical
 			memory region [offset, offset + size] for that kernel
 			image. If '@offset' is omitted, then a suitable offset
-			is selected automatically.
+			is selected automatically. Some architectures require
+			offset to be aligned, and will fail to reserve anything
+			if the alignment is not cromulent.
 			[KNL, X86-64, ARM64, RISCV, LoongArch] Select a region
 			under 4G first, and fall back to reserve region above
 			4G when '@offset' hasn't been specified.
-- 
2.56.1

