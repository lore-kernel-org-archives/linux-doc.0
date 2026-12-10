Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862784;
	b=NpFmDqBkGIMiEaZP4gFwu6z90xNsIraxurLwlziO60LyiXKlxvayj+34m97f/JHMNFOH
	 9jgAsuCOU1Zd8HIJEzAM4QhD7meVoD/dxxGp+skiZ/H9Pf0E3oTrV/jbTGSDZRpHsu5KM
	 NeOsT2U0lhmz7VvT6/f9OC013nhMKIq0qLpYG6gwjlZhD/g3ANxbWFxWr88MDTw2cL1zj
	 ejl160sXcA1eczbNwPHtZ9vjJwYygC6Yb7fq0uWOBEbTNhxJgHlErXO0VfU6OYhv68Fbd
	 UGtNXXEjSYj1rNAWAPReh4GBpYHoFqTQvFsFkOAQwcGDs40B7KVwWF/0EaxiKx7sdrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=HrwGb+2z3qiE35JPGn3FnEMoGk9xMSpVLLEICpf6evs=;
	b=Ppfc+gW7fkU8J/B0F41I3d7ge/CElP+Sog01PX9FYf6dvMpAOF9NCGjvWTbywq0jx9ON
	 IhJaDACetL20W3LSW4RN4Az6KfVJ8HzPrPXPQKbJ/3ye3u72as40zZJ+e/PnMBMc5kj6G
	 iribLFLnYlYMpbn8AFU6vf06qcdPnxkY8IaM0iMJgpqak35SgA6CCLcGH5xkuYwlCciKA
	 CFH1Y7EAUbRKBWiKIzvuqvuMkhproP0GtIxJIOXNyc/nB6CcweEnmGUxoHje+crUJ7g5/
	 QK1o8buC8BYIJWWlflwQCdQRqww7TkSTgfhAihD7hnp/4AJiiNQdNJu2VQB7ONo16rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rFrD81nD;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CDE4606A33C
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 00:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CDE4606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rFrD81nD
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b5e346b658so17564967b3.3
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 16:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862783; x=1797467583; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HrwGb+2z3qiE35JPGn3FnEMoGk9xMSpVLLEICpf6evs=;
        b=rFrD81nDTr519wm+Js6FH98l+hSpqKGY0sG+RLKFfxii/sV0YxTxVf2JZREBUJ0Up6
         79LgSr13lMdscWM/yrQe61364qsTTwhBHGMRC10DrTb1vZ1K+VDPVBCwj9/1kOfLbQoz
         jjp38Wu4h4eTnu1OLvXGjf71Ogi+9RyeiUvT4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862783; x=1797467583;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HrwGb+2z3qiE35JPGn3FnEMoGk9xMSpVLLEICpf6evs=;
        b=yK05PlhDetE20jp6gHzGV02qU7NE3k4tdWfFByy9+C+6D4LZ5/mxn8BODiBdQ6QscK
         7VzPU5fcJzNKtu8eSGssyDayp04Ufm3nKtkyNJjg7nLx361UXFLf2WIP642LK/dJuXJf
         A74GJdXpzwsmagIVbvqb4xQontDeUZR2MdBYPzRqZSaV7aRejLZbvQ/2IFNk6okykRcZ
         CX37XZZRV06juDpxWtugXrcKG8oVRv5U51t3ByZpZ7NdB5JbYBToaT9cjB/3Sj3iV4s6
         2M6MX0gPgQt7cl29y6DZAYXu4MDZFtdzyxBCiR/B9RN0TDDq9BqdesyYPIZa7lslWKAi
         vChA==
X-Forwarded-Encrypted: i=1; AL+hErGMu/fGK1k48wC5ZGZpqt7ULNY94Meyun5Go4U+MPMTNE6ukWvcU7nH85tnfgO5gwHGH+eGb4tGuz4=@vger.kernel.org
X-Gm-Message-State: APuU4Z//3t/pxtPYxfKaMJeP6Ai6AuCekGistRnK4gfcwhn7x4JxcgLR
	fBkyHphJbF+qNkYvo9llEMGLnAZ1EMD6oCRF6jCw3Y5aQBP+1Vhf2zFoYlwv90vSrxY=
X-Gm-Gg: AZFdTZfXock7n+d5qzFMsP821p28U3C99bEy2mJUz+VAaAQuBWuqGnIVhZavsOA8uQ9
	X0l8r92e9W1CEr2m5RrRmpqXD78qpLR4wgOzKITf4WYOMLIVi2EQrUGABgLo0vyymx7kPBwlsQv
	qXYBO/IwoMhEYDMH0QcgxIMHqJ+YuissAMc+g2wocVZes4bWdc4pZGSI2GvKv+Aq6d1tAVV4Asz
	l4PYnhQ5oaYm5mg2jf+V8OW7PmoA+d6m+8OX4hBQ2cIw+hwutrGQK9Lp7uDVFPJFoivJI1uwJdA
	Jj5+nzkhPrCFE60zwm2f1X6kTv4M56XSTxAuTxQAwg1HzBbFGl4eTA/ynDKACDTzCcHRRUQ6IZT
	ISJ2YR4L3k3zaU6GfpAXLXD5LTJwSc0cThVCw9b1QoQvmFKgxOFMhSLpjoAQax1C71xnmf1ZBl5
	RrPGfc2ee83smUBtiFYeI2LxHZCYw0LuVVA7Q/4iv/1FvuKnFpQLCil4edG642D0TguWoj2JibD
	I+IGFJoK3LDuRKjsnASiXAossHng7i6JXDrd4N7BxkWIizE5AR+eHUmlThvmet1NKjLb53gc2V9
	mTVNss2A0zWXwS30O9dG5uv+yN0y2WiriJBWvGi6CWGrHS9dU1Wroa5IrCuGOxfJWbCqcbIlpg0
	ARDhgquuIbVFgJSuWCmvzp/AnTWaSg3NhBrFsGvZdl7e1G8UgWe/IF3m0q2MZDRAIuoWXxtaCcY
	vhnY0Lb/737og1ZF2exmL37s4uSn/C2Z5gNrNfKfl8gUqKG+jcCkP8jtPPIDNbZb0ORbWCohoD9
	kjoML2zi5er2McNBeER
X-Received: by 2002:a05:690c:a20e:10b0:8b4:c8c5:6b11 with SMTP id 00721157ae682-8b735a8a32dmr19325097b3.36.1796862783251;
        Wed, 09 Dec 2026 16:33:03 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73666793esm17524147b3.14.2026.12.09.16.33.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:33:01 -0800 (PST)
Date: Wed, 09 Dec 2026 19:32:59 -0500
Message-ID: <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
In-Reply-To: <cover.1796862702.git.chris@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 4/4] mm/mseal: add no_mseal_sys_mappings boot parameter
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

CONFIG_MSEAL_SYSTEM_MAPPINGS seals each process' system mappings, such
as the vDSO, when they are created. These are read-only or execute-only
mappings which every process trusts, so sealing them means that a memory
corruption bug which can pass a bad pointer to mprotect(), mremap() or
munmap() can't be used to make them writable, or to move or replace
them.

However, sealing can only be chosen at build time, and it breaks
software which moves or modifies these mappings. This is not ideal,
since hosts which want sealing and hosts which run such software then
can't share a kernel.

For example, at Meta, we build sealing into the kernel for our VM hosts,
and we'd like it on as much of the rest of the fleet as possible. The
problem is that the rest of the fleet also runs things which it breaks.
As one example among many, Reverie (which our deterministic execution
tool, Hermit, is built on) patches the vDSO of the processes it traces
by injecting an mprotect() [0]. So right now the hosts which want
sealing need their own kernel image, and this option is one of the
things which forces that.

So, to improve this, let's add no_mseal_sys_mappings. That way one
kernel can be built with CONFIG_MSEAL_SYSTEM_MAPPINGS=y, keep sealing on
by default, and turn it off only on the hosts which need it. Kernels
built without the option are unchanged.

Since sealing can now be turned off at boot, MSEAL_SYSTEM_MAPPINGS also
no longer needs to depend on !CHECKPOINT_RESTORE. The option is off by
default and already documents that it breaks CRIU, so let's drop the
dependency. For the same reason, the documentation no longer needs to
say that it can't be enabled universally.

Link: https://docs.rs/reverie-core/latest/reverie/vdso/index.html [0]
Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/admin-guide/kernel-parameters.txt |  7 +++++++
 Documentation/userspace-api/mseal.rst           |  9 +++++----
 mm/mseal.c                                      | 12 ++++++++++++
 mm/vma.h                                        |  5 ++++-
 security/Kconfig                                | 12 ++++++++----
 5 files changed, 36 insertions(+), 9 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 62868c746143..95f6a2eaa840 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -4606,6 +4606,13 @@ Kernel parameters
 
 	nomodule	Disable module load
 
+	no_mseal_sys_mappings
+			[KNL,EARLY] With CONFIG_MSEAL_SYSTEM_MAPPINGS, don't
+			seal system mappings such as the vDSO. Sealing them
+			breaks software which moves, unmaps or modifies them,
+			such as CHECKPOINT_RESTORE (CRIU), UML, gVisor and rr.
+			See Documentation/userspace-api/mseal.rst.
+
 	nonmi_ipi	[X86] Disable using NMI IPIs during panic/reboot to
 			shutdown the other cpus.  Instead use the REBOOT_VECTOR
 			irq.
diff --git a/Documentation/userspace-api/mseal.rst b/Documentation/userspace-api/mseal.rst
index 060c9829306b..0efdc5469085 100644
--- a/Documentation/userspace-api/mseal.rst
+++ b/Documentation/userspace-api/mseal.rst
@@ -143,12 +143,13 @@ Use cases
 
   If supported by an architecture (CONFIG_ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS),
   the CONFIG_MSEAL_SYSTEM_MAPPINGS seals all system mappings of this
-  architecture.
+  architecture. The ``no_mseal_sys_mappings`` kernel command line parameter
+  turns this off.
 
   WARNING: This feature breaks programs which rely on relocating
-  or unmapping system mappings. Known broken software at the time
-  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
-  this config can't be enabled universally.
+  or unmapping system mappings. Software known to break with it
+  at the time of writing includes CHECKPOINT_RESTORE, UML, gVisor
+  and rr.
 
 When not to use mseal
 =====================
diff --git a/mm/mseal.c b/mm/mseal.c
index 7a8ac66dc215..271b44e628c5 100644
--- a/mm/mseal.c
+++ b/mm/mseal.c
@@ -7,6 +7,7 @@
  *  Author: Jeff Xu <jeffxu@chromium.org>
  */
 
+#include <linux/init.h>
 #include <linux/mempolicy.h>
 #include <linux/minmax.h>
 #include <linux/mman.h>
@@ -16,6 +17,17 @@
 #include <linux/sched.h>
 #include "internal.h"
 
+#ifdef CONFIG_MSEAL_SYSTEM_MAPPINGS
+bool mseal_system_mappings_disabled __ro_after_init;
+
+static int __init early_no_mseal_sys_mappings(char *buf)
+{
+	mseal_system_mappings_disabled = true;
+	return 0;
+}
+early_param("no_mseal_sys_mappings", early_no_mseal_sys_mappings);
+#endif
+
 static bool range_contains_unmapped(unsigned long start, unsigned long end)
 {
 	VMA_ITERATOR(vmi, current->mm, start);
diff --git a/mm/vma.h b/mm/vma.h
index 5107c29e92e8..bcd7fa5e2b21 100644
--- a/mm/vma.h
+++ b/mm/vma.h
@@ -799,9 +799,12 @@ static inline bool vma_is_sealed(struct vm_area_struct *vma)
 }
 #endif
 
+extern bool mseal_system_mappings_disabled;
+
 static inline bool mseal_system_mappings(void)
 {
-	return IS_ENABLED(CONFIG_MSEAL_SYSTEM_MAPPINGS);
+	return IS_ENABLED(CONFIG_MSEAL_SYSTEM_MAPPINGS) &&
+	       !mseal_system_mappings_disabled;
 }
 
 #if defined(CONFIG_STACK_GROWSUP)
diff --git a/security/Kconfig b/security/Kconfig
index a773985726a3..3af1b94665fb 100644
--- a/security/Kconfig
+++ b/security/Kconfig
@@ -53,7 +53,6 @@ config MSEAL_SYSTEM_MAPPINGS
 	bool "mseal system mappings"
 	depends on 64BIT
 	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
-	depends on !CHECKPOINT_RESTORE
 	help
 	  Apply mseal on system mappings.
 	  The system mappings includes vdso, vvar, vvar_vclock,
@@ -64,13 +63,18 @@ config MSEAL_SYSTEM_MAPPINGS
 	  No specific hardware features from the CPU are needed.
 
 	  WARNING: This feature breaks programs which rely on relocating
-	  or unmapping system mappings. Known broken software at the time
-	  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
-	  this config can't be enabled universally.
+	  or unmapping system mappings. Software known to break with it
+	  at the time of writing includes CHECKPOINT_RESTORE, UML, gVisor
+	  and rr.
+
+	  With this configuration option set, the feature can be disabled
+	  with the no_mseal_sys_mappings boot parameter.
 
 	  For complete descriptions of memory sealing, please see
 	  Documentation/userspace-api/mseal.rst
 
+	  If unsure, say N.
+
 config SECURITY
 	bool "Enable different security models"
 	depends on SYSFS
-- 
2.56.1

