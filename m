Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765898;
	b=Tl5FRjGHJ6tzsQmpeavRcTeej+ic7lyiehVIizQ6fc2BHcQH2QKzrdCkDXtYPaFv7qOo
	 HrF1K1j2fJoSClSKSjrLVYHJI05tQ7PvVzCZnEcu/xDckrSFziQjglvsC9qF/2fqTcxhK
	 io1YY6h7gD7UJa+zmAicqeANpV4Z31eoarcaSC8+yVkcBLPHaHSPobvV57FO5rkqXFvo0
	 HXUPZQUJwoCeTkKQo+JZAWfRfyXoNMtC4IFPIW8dDHT/ndaRgED1qynIJDLWo3gOq6/Or
	 jtzJxuo0RycRKmOJd05MyoF0zIX4omsFuI3z58aLBzBvMYeOilYsoyMOmyctsnca6ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=kB60IkJxWTg3orp33zt7wM12zPOIaZYyvyPQGJ/QFW4=;
	b=m8nI9V0kEhl2zjBKKOriU3MfiWmtlMxtZUc7MbK17j4p9plrANPQak2w3LY7ENDK8uXF
	 0nARL991JwRSmh9cRBOcnFPlVIwJFLLDZ4WtQg9vR0v8zDRoAv/cdG4aleYnjf26UcLHA
	 SWW50rZYw7hPxjm25zqrGGvx/KeWa2ZVmR7L8NJWGmQH5a3ya0x6wR45PacEsdvVodbA+
	 /h7OE8ltwkeIUnE5iAdtC4G/6RpWpTVh0898uWXYwYutSe6jKHi0HLb45gLuYS0SsL/7U
	 DjSjjOwyT3OQXs0oPhnti9LvL6ka5lirUCs472wjpr+ac0zPTRXc300PSU+ShzUL+YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=wqKkVGa2;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC733606A6A2
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 21:38:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC733606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=wqKkVGa2
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b30cbfa628so2631327b3.0
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 13:38:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796765897; x=1797370697; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kB60IkJxWTg3orp33zt7wM12zPOIaZYyvyPQGJ/QFW4=;
        b=wqKkVGa25Yd9irAuhSvu6818LgSC9V+DLvC5POjQ9OaVOR6WUH9/E0NmwxAS3T/GS8
         61MG2WPLbCW52E7nld1/9DRTLUffWY3S/3WjZno0dpEW7gO9/MxzkmPhTeqlPboh51pv
         OxPD7DFrfqRZfjrTvG/8ZPtMkfv1jQ+JBYlmA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765897; x=1797370697;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kB60IkJxWTg3orp33zt7wM12zPOIaZYyvyPQGJ/QFW4=;
        b=lFpMPRcKN+EM+K9BqyXl4+1QbMxMLLVPRLJyqWyZwtrIfiElL9nsN1JxK1KUOUtiYN
         lzj+ecNhp9gkuF+3xNQub3QEiu2wS0F+xbb0AxxLVaXo0N738L7hWZVqdlu/kC6r9XjN
         8g0lKtEPIkMRDYEEAi3UNz2rDE1+18UPPpmvYTvQJ/gSupKfQYgQd26YeX32mHXJ/naG
         gulgqhLYS/PaKfzwC1La+OpH+GXtB+A5X2rLB59hqR7r2GdnH9nlIKfjBB4Ov0589Wx5
         90qcx8xQJe8TJktA2NorvHJ8fjbs5PakDDBLmzoHLIDJ7B2WRPPOwFF1ceNQ6vggARDH
         x/Gw==
X-Forwarded-Encrypted: i=1; AL+hErEOKyGV9UyKliaxx8930p0+dU6KpashHdEsHLMFExhyBznKfo8pDvOUE1H6692PxwZgcPi1Vvi0bm0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGB2EzMZsmIEW7qn+rD6c9h3hWyJuhdIDOtXVLJTQoeTR0t8VsK
	N5FSE/kj8WL0HsZpsNTv5QiARRfjD/8ASC/kVQ1J7Dg4gm/2Q5LMvYLyuphZ7o3skGA=
X-Gm-Gg: AZFdTZfmHxmk0TfJ7WDklAY1PAoCRlgYZm6b9+Ox2ZyVHX7WgN+J6uTVGTAMXcXpr++
	Uzn6Ltm4+8fZ3tkLFCn1TLoRBFZgJrOkkvEchQoA8wW49Yzu0auyiOaaQzz3aR2AipDeR//4HAE
	+U8/830sRx7/f2gLFMcG0y2up4NdJf9PbmaHghJ3ySaop9n8eALu3xYZfqeFNPqM85xKc3CAQzt
	Yo0YnBDoNr6yhWKwnXxEM5Ph4PrL1q2B4hMXUGqaRAmOmsmkLYNpPVrDkHvfEqsUJzetAPQ89NO
	LjhzgigsVTzHtC4H9/r2IfiXVxfgxE8ZQlQcXWoNHDpOP0oZP5e6rX8YbVe1ykrLfAXg4+5OCWQ
	pwKLwdcVJmTNZKElzsbclS75HEgjufV8iv/z+z7chohGXzehDDZ8afAgBU08u2+4sJXXz3WQcg7
	01LnOJfKBJGi6ZpnASbDEdFidmrEIhNBWXzXBihvQqVOHJ15wYAtE0ZwJ41/P1qxAC5vaBwW2p6
	icyS5979M9JSLAtTe/ZU1gjJB++a9lkbHLwlWk8kRG50wNmdi3fvQwEPLv0UUQ8a6aiAiE916Ba
	EqMeqcIs6mzYCm4K7HUI6rO0e9lIR2ly/6r8x7g/0Kyep088nNqDnA4R2I+kjxXAmS33AwsSE1f
	cyk2OqytFiO/xkPcZ+W1KnpWPNQ9KkSzSPxQYz0Pvu1+24NTC0DELY7da9m1rm6WWjwRwqF59DV
	P4fDm/+AGVEXZ0zzaEBnREv8wXUm/gdyzRQw1NPuwbYqkGtT4JKxKHryU3PxBdLAZo7VRO3BhFA
	dIgDZw9gCkAlPOwCy8=
X-Received: by 2002:a05:690c:4342:b0:8b4:e51a:c4f7 with SMTP id 00721157ae682-8b735b8b5aamr2049767b3.60.1796765896831;
        Tue, 08 Dec 2026 13:38:16 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366dec83sm1530087b3.36.2026.12.08.13.38.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:38:16 -0800 (PST)
Date: Tue, 08 Dec 2026 16:38:14 -0500
Message-ID: <2eca4e934dd7aabb5f39e80e8f7b2b2f55e76572.1796764253.git.chris@chrisdown.name>
In-Reply-To: <cover.1796764253.git.chris@chrisdown.name>
References: <cover.1796764253.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 3/3] Documentation: kdump: Mention that the crashkernel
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

So, let's document the rules here to avoid confusion and a missing
kdump when it's needed.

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
index dce9b8f3ae98..91592d86e998 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -1061,7 +1061,9 @@ Kernel parameters
 			upon panic. This parameter reserves the physical
 			memory region [offset, offset + size] for that kernel
 			image. If '@offset' is omitted, then a suitable offset
-			is selected automatically.
+			is selected automatically. Some architectures require
+			offset to be aligned, and will fail to reserve anything
+			if it is not properly aligned.
 			[KNL, X86-64, ARM64, RISCV, LoongArch] Select a region
 			under 4G first, and fall back to reserve region above
 			4G when '@offset' hasn't been specified.
-- 
2.56.1

