Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417951;
	b=CfqZ7Bz9cIoc0svYYVsod21ZYzSYn3o4Iiw3lEe8jyHehac9AbFcNzfsjd8CFXhwfHvu
	 ki2ye59hX6VqlVySxx8qu8EkqTSlXcQI/5R+nl0dTjRFHqi52M0knLE0nvl+f0ACWwr+9
	 alrrogIxrJr2WOXUrTRqRvuhw1k3KCYpykwMmyefD853H90Gtx45R/Ixno1+3jkAuuowf
	 8haXnDjTUhWQ8cMlUhBywORM+kJMhec775Np1/0i2/1g7RY6QBI8dFo2PewsVkka6mmzU
	 uPbYvuHoqCPxNS3d/Cc4otEECy7zhGYJFCoLCOLp6gKhyMRarz14+e3RDayF5g+Sehg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=DLVqDCbOjnlVnzKsGTr6e7C0u7P2XpTyfFvqRoQ/syk=;
	b=DMgPK13Gzi8Ai2lCAk5sLFPRK7j9KZXlgoxAQYspKgYmrbhfdhrsFiyb4nCio2rxDVcf
	 x7W703LUy75rDQISCMEw/R80BWbD6ssOpYkXj2Iysjg+f8quk0hv2+5CqeQjPcyhbrwry
	 P36Lr1RONV1OsFSCx3BA9Axrfvcu7xwwyG6DAKPh5e90crOGsAxzLgFijdgPR1s12AX22
	 7TBht1H5Nm4imJIyaGpRZ7kw8SFPCZhpvvloCVBjNpJok71mkrPXmj5wtAiFLl6lFnGt6
	 8vJzgqa/CLb48wF0u4FsBtfukHKc+zbaVglyhk36+TR9LP5wU/EcnjM+i9+rGUGTPCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rGEIrcrR;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7718A606A6B3
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 20:59:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7718A606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rGEIrcrR
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b5f67966adso12792407b3.3
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 12:59:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796417950; x=1797022750; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DLVqDCbOjnlVnzKsGTr6e7C0u7P2XpTyfFvqRoQ/syk=;
        b=rGEIrcrR9xGRryZB04cPLeR9ntSqiSwDti5X+1jev63PDjqgSWIb+o51NW38zf+38X
         5BWcqKTOoVY0OfnUATKHl1TVh6W3L/Jxgd/2j7G5frDQV2Mj8lOWIL8te5ZlfuozuIE2
         89wWiBw5Iu32+TeKBBjQ66uaNgGnbIy0WWlnw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417950; x=1797022750;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DLVqDCbOjnlVnzKsGTr6e7C0u7P2XpTyfFvqRoQ/syk=;
        b=VusXINRwOaEOA6hdZMZIu87dkFS1VSLfsmmc13T6QBB+17E/fGqfo4Vb3JVMWOiw3M
         87FdmJomEKOLeo/TGcSapNw0yWFqsz1g6ihl7b3jaIVkkn1M7jtOYR5EY4eWpaSzkgFZ
         VzgPINNOy49Il4ypnUAsAnq26CmnV7NJwU7nSEAqVyWmI7fGa5pdLzThSBQHGf457je8
         54/ehRDcK/aIdZ1txAMbMvIkGHX2hnZV1WKN3aGO4ayQJ9/YVDC1+AKL8FMbAdORWKg1
         Qoexbd837XQyfHW7fgQNe0BbWx8A09qb8pHVO0isLYzhxLcPZfC2OgEnOQrHUbxiE4x3
         leOQ==
X-Forwarded-Encrypted: i=1; AL+hErGJm15DXgzOz1rV7Qq+6mHLaL2FOEwPpPsjmTi3KrmwKFXRWuRlzYubVm2G/MKXmHIWgO+nH3jieU8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJylNXXXcHmUqTLMY8QW+GT6kXdzCjzkI2bpsGLFmyzPkATv8P
	B1OFYbUWq2sXGgO6DOV5yLsdk2Sk84+gcFLvCGSj7sjbndiE3+wcorkseJ2W5R9fFXM=
X-Gm-Gg: AZFdTZfm0KZjYPiz9mKs/B1K0cjtbUtJdXcRTFcQDd9PKGwExbKHafpGJ9kab/3FgSk
	SPNa4H4T/fNdrgCyjRRphrnHEIefOCbCGlIJg8HIhoOHWH8UmiJFbgvK2uMElDA7SKpTBQvCCQv
	MjhnvOiYie0v2joCZaN0cg3qdBS2dxY93pALLPFXjl1V57gxYMO6BKjoJz1XXc/FEUiH9hX07Mh
	kNwyvo0cSIkK43gL3cgkygQW6a/FlVK/iiDUUucL5Giywmb3f52AaqEQX4OKM2dfz/gxClBds52
	RifqoiY6dVbPS7mFsP47UdZOqKsoEuw2NIeip7fzlhuTyq1bpaUlZHH420rMQWrt2UCT25AgHdy
	CbIWuO5HRI6vSM+XW4W7hvnfZxFoqG8jtzMZoSqKPjYwVFgdEmR09T/+QArNp2Xfc2KPUCuWAgx
	1mQwygrXwFc1b0B8EZcJycbYBNTPONgD3alVVNBrO6oKmf2zCW5sRj5SDuezpDXr7ROGK9XtZBa
	UFU3wH1GEo9Eobgkh1TIn7l/04lp52Ir7V8lBr5069B1OC13d8zdgXAm9hG5SS5wayGTNjFaD8M
	iXW41ngbEKS2uR2mwI6gXXwp3vZJs4eDev/eroD+jHAmGTFmOD5ic0oAtwiSYwq/rsiCG4BanHG
	ZrzRUeVSANl7NCccxpHrAaPrH0BuTZ3oLi2rgjekSkW2yR/UMMFJLrxAKAuL+0Qv3b/eXMuvu87
	VDQx30dEFgKPCFEXjI5pPvt/aCDd6A1Cau5kmppm7U66gEcQmbZjU5t9E5LgPVKux3NOeqDPnu0
	0GMhC2zh9SODDPz4fAyuAk=
X-Received: by 2002:a05:690c:6f88:b0:8b1:7346:f1a2 with SMTP id 00721157ae682-8b660d437b0mr19464947b3.28.1796417950568;
        Fri, 04 Dec 2026 12:59:10 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b66042fbbasm14939697b3.3.2026.12.04.12.59.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:59:09 -0800 (PST)
Date: Fri, 04 Dec 2026 12:59:07 -0800
Message-ID: <75b211a9a4dbd50816719d1f5867d33259a4b662.1796416344.git.chris@chrisdown.name>
In-Reply-To: <cover.1796416344.git.chris@chrisdown.name>
References: <cover.1796416344.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 3/3] Documentation: kdump: Mention that the crashkernel offset
 must be aligned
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

kdump.rst says that if the start address in crashkernel=size@offset
isn't aligned to the architecture's alignment, the space below the
alignment point is wasted. That's true for s390, which rounds the start
address up. But x86, arm64, riscv and loongarch pass the offset
unchanged to reserve_crashkernel_generic(), which actually has different
behaviour. It, instead, simply reserves nothing at all, which is quite
different from what the docs say.

So, let's document the rules here to avoid confusion and kdumpless
chagrin.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/admin-guide/kdump/kdump.rst       | 15 ++++++++++-----
 Documentation/admin-guide/kernel-parameters.txt |  4 +++-
 2 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/Documentation/admin-guide/kdump/kdump.rst b/Documentation/admin-guide/kdump/kdump.rst
index 7587caadbae1..7638881282aa 100644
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
+   addresses are rounded up instead, and so any space below the alignment
+   point is simply wasted.
 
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

