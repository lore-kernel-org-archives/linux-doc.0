Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862778;
	b=sqourgoKrlh0mOmCpVzyni+IbNT41XvYCtAhVs4Ka1VkQPDzbtofMzCSCEbjeFdHSU9U
	 IePFBMuURV9pPA42MDhINKFdFkcrcdo2SW4n/7wcbUKYeynn1YZWf3Bj5iA62Y2tocr2w
	 1v/f62vDOBVAU0AiJLH+Tpf92IKiWefn7RJpHtuL/BGy8emIrBCrPqIFpHAY06N8fJS/F
	 YTzccoFJwjXVmfZG9gkD0OpUvCarlpb+3qT/zG1NDcTmBCQlvn2U0y8kkoCtguCI7z6zU
	 w0myBDOS669kZe4BzkCfHqFlSnlu271M0La7FhLJKhvjREHw6zF1Y+YAuG40DKeAfbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=ao+stzRqGpyzhzWbC27xJ3ajxZqrCdAtDLmxwrP+U4E=;
	b=N3018XfAEF/fxtf5Xq9kraqKrMC3qB/yhOK1K2YFGq3pKLtZpZ7Q5qGYiCwnqY79DrRJ
	 sAk7rK1KF/fTRx5AKysmWbFW/PjzN8iz9SgO0yAakqazTY/qCqEG/J41v2g96MyfrIvdh
	 TONY6/bE1FNDkUCzZEUs/AFXIljCTWSMh5hJcfSiooOyC/AuIQQO+c1AC6PZZUmZyWDFr
	 oZM0xW8eJVDqigiqN1pbAGW1aAHkosQsIMtwybVFQyu78/tuyCdQ3y/SZIZlxJL5aEsU2
	 UsMziTiLYayN5m9O2cXy46QtkflV6m/myul/mlWnDr88CsqoZWD8rNJ42lr1DwE+0BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sBZTaW51;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D695E606A686
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 00:32:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D695E606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sBZTaW51
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b51871c5c4so3618157b3.1
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 16:32:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862777; x=1797467577; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ao+stzRqGpyzhzWbC27xJ3ajxZqrCdAtDLmxwrP+U4E=;
        b=sBZTaW51C/Fc2Qj2Er36jpHaYdS68epAN2XPvcp5eu9YR0oBreA5iaYMYedvnEZgUS
         Bt/m/j/+Mz/nfcSTJoSEbJr4xF7K/NYBb0Ru87JwITm4GiRz9A/4lDAmpVIlSXYuBCja
         YqRa1+cgeHeD0KXzRmf4Rju7Egtzc4HIP3MxQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862777; x=1797467577;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ao+stzRqGpyzhzWbC27xJ3ajxZqrCdAtDLmxwrP+U4E=;
        b=AjXRKXGaXrNJ137bREjT0McWJ07RXiEptTaxAuvcbtTOcfBSkbEzu0FCUQ+IPF8pTX
         1M3CbhvKYVkfr3nanJqeTWc5v+HKEuo8/jJbI4EkqHePEchC7p581ZyeQws4gDiqU/2r
         6hb1iEBPVoojjQqT1nOPqYBB6L8XZdAjH0Ngne1uy82iAj81cPtLJXwqWsf2ynPEGhSR
         pL6/m6AM54HGa2L2UxkoWe7prmzoS80FUzAAxEYOcwkDcwkttngLN+jrDZD8cvdz6sd5
         MB2ImAEHEQzNWGmZ5fmH3hxkRcYoKUynmN0cTNH/bfEwwnKLANyv3PqI8hJQ6kJ+6QOi
         yKmA==
X-Forwarded-Encrypted: i=1; AL+hErFEjGcysV7Gp+eUqopUtmreNnCXZgqUs4EqwJ8cxTfyN+MwfvldmxMB+qvRZw3CDypSExjcdbgCiAE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+SdMaQfpn0T/Mj9uaPzhOpiI4v+bX4ZI/iT/zAWlvPZY34Ease
	cxaX5kKHJMhXbmXIjmbp3sLVbgxNEaCrdHTqclI0ThcpO5Fm958BxLPuEQ03jAUnB04=
X-Gm-Gg: AZFdTZeT7t1nWDKuYuyYWH0sTBuVk8HkW7Wnn9WZ8EdByZjzqBrpa4Gz32oeOP2PLiL
	2bwquO4EJlDmjDMAX5hKHIXIVFToIwnUmyYxaktuxsiHRh2MEAmu/ja8J5QEkhMDUQ8BSbJ6cKp
	AgaeYZS+3A21VDi7Pe/RjFqGvexCaWvdkLpHZ4ZROZyGLK4+r1dp6Hyrh91+nJADvz5xWWqd+UX
	Myb7MusemWSwoJfKTxbCAsjDOpWqeaL9kSDHksBrllmFVcrB+uuwW5H1ItlkxnBmmMIJpQ4upvT
	/Q+xEJQ4tRdyY32FfX1wVVZAs7yRUlhcre8kQlwK5g7BJT/XQh2asmTYoIBcPBUEwyfTCuXZtNa
	ZGJHOl7Gx0jOQNl9cppEd/QDVeHYtFC2RCQs/kc/nYEIZRTMBaAp5lOyC4d0JP7kXDXtOCEdSrH
	oT1CUkp98HNaxZR/YMaeR//oIZS9AaG4YHfK8lq0SvtT+ujkGGUXDLZXn8N5kTcXHCReRxQqRCf
	Gkbv7X5SbQzVtnTMUUZuG+5YOtsesSXmxH92CQIXd1actNSaoiWb6C3IW1qgzz4cSFsMt8y0ezX
	SXLmjHevklaKRR+fddze34389cUUqan3fSBQcG8AbTcV6fZPt2fMwpnpXvw47Le2AdNS3c+UtU5
	64aHj4cEyZ6eaoNOBFul0Vk4yQv7tG/9Eu6LH8xjRFREEomenfMd1jfFzM6EyhPqzU8HxpjtI6M
	rzafKShgji248afe4SCNPadp00EMtesWFl+XJlndVTKCiLn3lW8cFVUGC/P0AQUjwVG39eUZLX7
	mWofVLHDTaJfQvKPK8=
X-Received: by 2002:a05:690c:689:b0:8b5:9d75:1856 with SMTP id 00721157ae682-8b74866f24bmr6112767b3.11.1796862776725;
        Wed, 09 Dec 2026 16:32:56 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736676f86sm17652797b3.19.2026.12.09.16.32.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:32:56 -0800 (PST)
Date: Wed, 09 Dec 2026 19:32:54 -0500
Message-ID: <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
In-Reply-To: <cover.1796862702.git.chris@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline can't be
 unmapped
To: Andrew Morton <akpm@linux-foundation.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>,
    David Hildenbrand <david@kernel.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Jann Horn <jannh@google.com>,
    Pedro Falcato <pfalcato@suse.de>,
    Mike Rapoport <rppt@kernel.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Michal Hocko <mhocko@suse.com>,
    Kees Cook <kees@kernel.org>,
    Andrey Vagin <avagin@gmail.com>,
    Alexander Mikhalitsyn <alexander@mihalicyn.com>,
    Shuah Khan <shuah@kernel.org>,
    Oleg Nesterov <oleg@redhat.com>,
    Masami Hiramatsu <mhiramat@kernel.org>,
    Peter Zijlstra <peterz@infradead.org>,
    Jiri Olsa <jolsa@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    Dave Hansen <dave.hansen@linux.intel.com>,
    "H. Peter Anvin" <hpa@zytor.com>,
    Andy Lutomirski <luto@kernel.org>,
    Catalin Marinas <catalin.marinas@arm.com>,
    Will Deacon <will@kernel.org>,
    Mark Rutland <mark.rutland@arm.com>,
    Huacai Chen <chenhuacai@kernel.org>,
    WANG Xuerui <kernel@xen0n.name>,
    Paul Walmsley <pjw@kernel.org>,
    Palmer Dabbelt <palmer@dabbelt.com>,
    Albert Ou <aou@eecs.berkeley.edu>,
    Alexandre Ghiti <alex@ghiti.fr>,
    Heiko Carstens <hca@linux.ibm.com>,
    Vasily Gorbik <gor@linux.ibm.com>,
    Alexander Gordeev <agordeev@linux.ibm.com>,
    Christian Borntraeger <borntraeger@linux.ibm.com>,
    Sven Schnelle <svens@linux.ibm.com>,
    Vincenzo Frascino <vincenzo.frascino@arm.com>,
    Paul Moore <paul@paul-moore.com>,
    James Morris <jmorris@namei.org>,
    "Serge E. Hallyn" <serge@hallyn.com>,
    Jonathan Corbet <corbet@lwn.net>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-mm@kvack.org,
    linux-hardening@vger.kernel.org,
    linux-kselftest@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-security-module@vger.kernel.org,
    linux-trace-kernel@vger.kernel.org,
    x86@kernel.org,
    linux-arm-kernel@lists.infradead.org,
    loongarch@lists.linux.dev,
    linux-riscv@lists.infradead.org,
    linux-s390@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org,
    Jiri Olsa <olsajiri@gmail.com>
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

If swbp_optimize() fails, __arch_uprobe_optimize() unmaps the
trampoline it has just created. The next patch seals all special
mappings when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, which includes
uprobe trampolines, and then this do_munmap() would fail with -EPERM
and warn a second time.

Nothing is really leaked if the trampoline stays mapped, since
get_uprobe_trampoline() reuses any existing trampoline which is in
reach of the probe. The failed optimisation has already warned as
well, so let's just drop the warning on do_munmap().

Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 arch/x86/kernel/uprobes.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
index fc07bcd0f462..f3e99ec2c635 100644
--- a/arch/x86/kernel/uprobes.c
+++ b/arch/x86/kernel/uprobes.c
@@ -1184,7 +1184,7 @@ static int __arch_uprobe_optimize(struct arch_uprobe *auprobe, struct mm_struct
 		return PTR_ERR(tramp);
 	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
 	if (WARN_ON_ONCE(ret) && new_mapping)
-		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
+		do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL);
 	return ret;
 }
 
-- 
2.56.1

