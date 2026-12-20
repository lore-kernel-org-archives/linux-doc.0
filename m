Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787657;
	b=Isa8lRG+p5wk+LHfYy+Nyi4gQacbN4XninZgsfwPIepnybH9jC2koxEPtbn3V+tXGA+f
	 rIRTxBO/yqNvYmRFwbErQdsZpW4bGxZ9EF7Bgulruf3waB0HVg8IDprr0EWmAS2xYm3we
	 KuGJcPkr+iUCDuervnXKPobeWkN4IfTLZx9qSLLEpVRn+CeY9NzWW7OtB7bO1cO0tbrpH
	 OUERanakpMtTAsOOrxgWeVo3OixjwmXyTThbqp5ue6j5OorYdZjFYMHN/WZ+AP+BkSf5z
	 ZO1Y/2twEjIgMm7KP+g7PfsflLG/eGxvKS/Iau/+l7pTPPebTOSh7JHZ95+IV28v5sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=nNvM5s2koW/XwS8QAsQaiaedgVEBFa+NmvawiUXzdNE=;
	b=uHv99B7M+gsxaQ4VgTPi9IL1jQnv46Pb7gXvOR4pDX36ved+rHGQ7C4vPwuFg4kkJ2q9
	 HJ2sHTRIO4X3cjubtUS/kGGc+pgTItHRIbWGIRaZw5svLF7ahBYZT193Op+b/Ix4q7syP
	 U1zDjSUyWgzyXvZvm9szBbdO6aKFGwrQQwBLj2+ptYbFKij7AZxWvx8gOTpjb6KBP+cH0
	 WdgOlsZ0XVLFavgJ9A1Hkzj6oyh3Th1jCt0ljqRxzCuZUyHQ7s0rY5cude089fwnLDR15
	 x4KpbISnliyPInHNQqmMhT0mwAjv1OYQePtGX4mIbc+CKAas3hHCa29JTpEHAGcsnSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jxrYsQ91;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8388E606A6B5
	for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 17:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8388E606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jxrYsQ91
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso201078f8f.3
        for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 09:27:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797787656; x=1798392456; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nNvM5s2koW/XwS8QAsQaiaedgVEBFa+NmvawiUXzdNE=;
        b=jxrYsQ91kaAK+4s96vMHzuyrKfDoHJY+0tQC33dqsJcQKAhFgWudJFlEMJFWkn1WfM
         jA0j6gaaiTly0kthU4H+zMF/TWh+pgn82n+Q2dUjlZ0ka1clf4TjuMbdhsrj94Ms3w5c
         Kg+DD9UhJ95MmyK9XK9MxMUwOWWMHHyG+Ui60=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787656; x=1798392456;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nNvM5s2koW/XwS8QAsQaiaedgVEBFa+NmvawiUXzdNE=;
        b=l1xYxb/TXLMJNsGq7kT5s93vPXM+2vgTwgO7qXknPH4MqSaVmXauRaBnWrblYLU8Ja
         NOFcJO1+jLSMWbOTDvnauq6NFW+hGkehNCUau8Pa3A1fNpC++r0CeT5dJQPUhxqBIRI6
         zZ2lHPui42bBK0wHK0Sy2ZVltthWs4CfpMy3+ziEHgqOfp5CXtinq2DNQP8wRqIKkx1s
         QmfFOdvU2Z0oSQDzxUucUgTXHvn+NfjMyLjtLgSUHJ2Ks9YxH45eBYH1fdqSMZStaM7p
         KKhDC4wk3I0ie7I2QGmNu27MNNccrWDdmmo+X3jU0WbX2ddzGxHdS8r67/7s+GelHOMq
         hKvQ==
X-Forwarded-Encrypted: i=1; AL+hErGd3sxWILIML2QXwzTtbbtFXuK/luo6Wpar+TuQVD/tnU+AVH86Z+8+RXgLiTy6d0yGdqVMfi1H7hY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXq/JJ/Q+7TopxblowC4x7ce1iAFyQbXK1enXYAgX5iIq6zosZ
	mZLP2UsRWccsBmnCZ8E4fGPTsuiDC9WUZ0MrySVIeBB34jtns2SJQeKvtsRRCD63+bw=
X-Gm-Gg: AZFdTZf/csoE4vFGHKSRnHj8LWAthn/G5pumPB0H0fqbs062QqY4kaCz4JYaB+7BjI3
	+lgtdeIrGCPu8HVz0DsNoOh7hoPzJTPl3RCXRzOHEqYZoFjRmIDwJ+y+Cc8nGyZwaQtVufxJLxm
	cbKM/wDCF+M+dJcugu8sJywClzjC07WgUWQbSZ6CfdBWALte5hngDOFniGP5il1ppVUEKOyXGeh
	B4bD49LGctNYbJBsh3gSNy3P6XlKYXOjLlqAwz/K8Cfen6Zj7vk6o8z1Rkr/cMB8D/6oQCgxFuc
	ixWCa3T1Bcbjb749onlrmVkjrTbDSJ6sUQyam+sfgE6B/k5R3jpueQnFPdpI89YmaK7g5WgCjMP
	PhPW/Fv4dW/mD+3oaKOTPhZUT08B6YcjSojB2MLm30vCiIz7WoJjWJsLbOOlZFJf8urwTt60PGi
	hd5x7E67WrIlxRLe3u94ABgJV2CD+1YY8RN2JoK+VwlX8wH0EGwTrB9Fe6gbHywT70Obm9q4kZk
	OQWNptpgKtvTuBQlv2to5AL9h3Q022M21QCevDC77mWxwp/XlJ8DqA858s6HZbo4t6C9S9tglQK
	LYlVkFmtTkljsJB9H6q9E65wmFdHdlK2LQG3yR8Mv+/4mrD34CUoyVV9u/GfZmwf5uVg6nohtp+
	itWCG/hfrFUVIRKnm3gVAXWaxeZTraZnh+rre4vaywMOrvDLCbH8AHIHJEivjJ38MdMNgD1Alzr
	WzvG8sKlL9MG9ThgCOQWGALyQGJUEROuejb05ffJnQq5007QL2KYWe0w53Nby8syTr5S3jPIWGu
	ilQIVF10aO3j+0V0Odw5k48LVKoiS7nzyuio6x9pgc=
X-Received: by 2002:a05:6000:2c0e:b0:4ec:f2d8:3bf2 with SMTP id ffacd0b85a97d-4eee4b00a98mr8840972f8f.55.1797787655800;
        Sun, 20 Dec 2026 09:27:35 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e04e1sm11474756f8f.34.2026.12.20.09.27.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:27:35 -0800 (PST)
Date: Sun, 20 Dec 2026 09:27:32 -0800
From: Chris Down <chris@chrisdown.name>
To: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH v5 5/5] mm/mseal: add no_mseal_sys_mappings boot parameter
Message-ID: <fd0e3f2774741f89b5a06b7d6e077a45a0686804.1797787473.git.chris@chrisdown.name>
References: <cover.1797787473.git.chris@chrisdown.name>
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
In-Reply-To: <cover.1797787473.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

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

Link: https://docs.rs/reverie-core/latest/reverie/vdso/index.html [0]
Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/admin-guide/kernel-parameters.txt |  7 +++++++
 Documentation/userspace-api/mseal.rst           |  3 ++-
 mm/Kconfig                                      |  5 +++++
 mm/mseal.c                                      | 12 ++++++++++++
 mm/vma.h                                        |  5 ++++-
 5 files changed, 30 insertions(+), 2 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 4a5450f01d40..aaa6e638a22b 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -4606,6 +4606,13 @@ Kernel parameters
 
 	nomodule	Disable module load
 
+	no_mseal_sys_mappings
+			[KNL,EARLY] With CONFIG_MSEAL_SYSTEM_MAPPINGS, don't
+			seal system mappings such as the vDSO. Sealing them
+			breaks software which moves, unmaps or modifies them,
+			such as UML, gVisor and rr.
+			See Documentation/userspace-api/mseal.rst.
+
 	nonmi_ipi	[X86] Disable using NMI IPIs during panic/reboot to
 			shutdown the other cpus.  Instead use the REBOOT_VECTOR
 			irq.
diff --git a/Documentation/userspace-api/mseal.rst b/Documentation/userspace-api/mseal.rst
index c039d782f9f5..c5c624212ae6 100644
--- a/Documentation/userspace-api/mseal.rst
+++ b/Documentation/userspace-api/mseal.rst
@@ -142,7 +142,8 @@ Use cases
 
   If supported by an architecture (CONFIG_ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS),
   the CONFIG_MSEAL_SYSTEM_MAPPINGS seals all system mappings of this
-  architecture.
+  architecture. The ``no_mseal_sys_mappings`` kernel command line parameter
+  turns this off.
 
   WARNING: This feature breaks programs which rely on relocating
   or unmapping system mappings. Known broken software at the time
diff --git a/mm/Kconfig b/mm/Kconfig
index 09b0c26a05eb..2902f0f8fc1d 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -1365,9 +1365,14 @@ config MSEAL_SYSTEM_MAPPINGS
 	  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
 	  this config can't be enabled universally.
 
+	  With this configuration option set, the feature can be disabled
+	  with the no_mseal_sys_mappings boot parameter.
+
 	  For complete descriptions of memory sealing, please see
 	  Documentation/userspace-api/mseal.rst
 
+	  If unsure, say N.
+
 config HAVE_ARCH_USERFAULTFD_WP
 	bool
 	depends on 64BIT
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
index 8ed50a9813a7..8f289f0815f8 100644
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
-- 
2.56.1

