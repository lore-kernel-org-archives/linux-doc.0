Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787645;
	b=Pcej+Ox5KMY28ikoSPpK+qwRzY1iImd7QGfL861JSHxd6n/D/3JGTQIwxTg5RYUX0yxv
	 FQMx6u23D5SmiiaVOPb9tVxK0WFzgdj5KJMxR3Vc0c/kPL6UZxtv+LsVl350hg8dgKka5
	 OS80480wfdP62yGPOPvylO/Ku1foE0fH51vz67AT6lka1kd2+GoqKeTfTFg7WPOumpbG0
	 6QLx/waxi2r1auT+0+KSmIXibRizlvokSzmhmAW4sbbqkgN5rvOPsgJHrS7RNozYZxdd6
	 PE780xYYiUcwxH4vgfeor4JEqjdIIWpVHIvMrWCgmVKBOEANnsopnqwFrpLaygh4jaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=LOD5H2VpYNr+hI2kUfNSWY81g8UvspZw/7+vZuLXYd4=;
	b=ZkDIa5/k54oU5z4kRszQZIiBNA0Jp5ATi7q4ddXoJisjpSplm71vRzcEn65EgmrO8w35
	 NGY+2JfJZv2BuUVocrV3lCHAMxvPhCz+CdJKFen/yCQMObeuWK0O9IVeSQSnHDaSZKCiV
	 iH1Q4SME0j35FmcE1C6d/xpLACmTZe/Y/wcnAFK9rup1GCywgj8/V6TrwqwBkBt1SVrYq
	 fInyxVvSjHAIIHZAl2C3k10B3hlCkZFX2Om+z8/KLT9GNxPqH5/3/4Tss5tPamzmiuOO6
	 16FwvQYpohy65/dVefUoBuEb8DFySDB5me7im8JW60/eg/M88Ifgp08DOqZBtzogSYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=HRixpeG5;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26A26606A684
	for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 17:27:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26A26606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=HRixpeG5
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso4214515e9.1
        for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 09:27:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797787643; x=1798392443; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LOD5H2VpYNr+hI2kUfNSWY81g8UvspZw/7+vZuLXYd4=;
        b=HRixpeG5ptoy4V9/5JHLPg5M3Hq9X9qF+CsuPmo6G7/94Pz5UXjUwFLRAHs+MPTdZb
         9T3TY5jmBTh3uaSkEc8Ttd7v+yaS8SNHKR3GFectAp0+PNirpw1ha1aFEiJ1Bfq7cz0I
         2HE5A5X/o2MPFPKcHLiD3jdWlB4pEgorzDXB4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787643; x=1798392443;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LOD5H2VpYNr+hI2kUfNSWY81g8UvspZw/7+vZuLXYd4=;
        b=oJuZc+ueN+Ho53LR1+Nnj1jTOonQMAOR/r6zXddxXt/DSbjcRcmrCeMH6ZPTsDiBvz
         BHyWFqxoQmh6ztYll6tr6fISzOvc5Dg0+xLxP4kWB5fs3ONMVpFdGKd3mTk5TbneRqQc
         c2Fj4lwzWvkgJFRUM9Y179alsFfBbZJHf6c19WBYfqO+WAXg8rZ04snJ8wK1Q7zuYNou
         Mn49ME0M1LQELuHEIedht/bqZ7tn8yQxD5F0ojn2w44EcRMoxqNMBA4JJCl0mg1+JAU2
         r30e9Zt31wMeuaBfXDV36BlB1oO1aZnKR0cPJs0jzgb0Ru+ud8nglhKgf+sRdtm/ISBu
         svsg==
X-Forwarded-Encrypted: i=1; AL+hErG3eXkONiN5F1NQj+0hnF5b1+kSZcGKkYEmlz6F+btiolBHPN6PNgCeyt5Jg/Lr6klahNj3PoStLEU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMw4LsyuQ69Mw9NtHph0akBE1oXyeqnQIXnJ/GhIMs8qA4+28v
	gcguqKvHsQxy3+K2pDuETf9k0BxE8l1ydORRWecRA/EpsdJlmT193cky/VRYdzpnl98=
X-Gm-Gg: AZFdTZchVZb8I0pFPKo9RxUTYhigGcGXx5XORAK/uDQdAyMdo0sAMF9AQc/FztGZUPq
	JLXrRzEgwqj7Kkga03yPibUgF935unPmpBG+1vFr6fxhi5r3XlzCk52MBbXr7MawreP+oIsYiCv
	64gbrIss0RQP2DK2LMGxrudWV9jA41LUYKAUPzpO1mKBvPFE56h5rl1zprS0LKaDu/lEyY88Nfs
	sSW+D/y5Sk474e5UbQFcYAJ0QuGXTU4mWDMegTZFyqvCCZXuXZNKgB+vtINevrdCKHPDzEq7YBp
	onqAiFW5ftISK+Qx6kcxNPw8DYx4QqMfiAaw6uBh1p0VNplOPWQq1YOz4cImdAA5pTzcVStW5Ri
	sVgKtvZ69Db/euooJox7nYvG5+er+czM2fcxQNpfWoAPELbGlp1SOJ1bIqkBzIGkg7xeYtBh48a
	k9srRBz0/sF2t5pQbFhVPHgHuM7ftxphUGZYUdkwrtS9b40V7a4ioWv2hWPXdPAvbME++mSAizx
	gYRP2D3NJH8mqSWvXu0Dit5pFNvNoieCjYeWnGUAGfc7hRg6XD3fVGNKi3szv8PNC7DCLxG+U7S
	io5UJ0TOVt/ztdT76MZKTWBkcTBHnvo4roPH7bTV7yLzZ0JYNyDbtsID+GRNH1O9PVixiF1OP9A
	IQ6QyWD3UBePH+GvmcFs7oUu2J8G9hWVuqUQSOlm6rqjyBR+2Iwp9OgdAQjZWgaiyVxJQyj0l9e
	sEDsybw5nR1um7v1MO4Rklb6fm1FgrVGwS4qZA4JbzVPQ+cPiT2HFaJau26+rYg7lKbCa0BE1TG
	NfBYb872uQ6e5PIzO9j7dQSu08m3SUzTRvdEm87ZJQ=
X-Received: by 2002:a05:600d:2:b0:4bd:bc2e:8bcd with SMTP id 5b1f17b1804b1-4bdbc3dd15dmr26898835e9.11.1797787643438;
        Sun, 20 Dec 2026 09:27:23 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm64234695e9.1.2026.12.20.09.27.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:27:22 -0800 (PST)
Date: Sun, 20 Dec 2026 09:27:20 -0800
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
Subject: [PATCH v5 1/5] mm/mseal: move MSEAL_SYSTEM_MAPPINGS to mm/Kconfig
Message-ID: <bf54fdd073a21193179849c7d952830960c993dc.1797787473.git.chris@chrisdown.name>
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

MSEAL_SYSTEM_MAPPINGS is in security/Kconfig, but it's an mm feature,
it's implemented in mm, and changes to it need to go past mm.

Let's move it to mm/Kconfig, next to the other VMA features. No
functional change.

Suggested-by: Lorenzo Stoakes <ljs@kernel.org>
Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/Kconfig       | 21 +++++++++++++++++++++
 security/Kconfig | 21 ---------------------
 2 files changed, 21 insertions(+), 21 deletions(-)

diff --git a/mm/Kconfig b/mm/Kconfig
index b0b8bbf8d9b6..ceee5d051882 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -1346,6 +1346,27 @@ config ANON_VMA_NAME
 	  area from being merged with adjacent virtual memory areas due to the
 	  difference in their name.
 
+config MSEAL_SYSTEM_MAPPINGS
+	bool "mseal system mappings"
+	depends on 64BIT
+	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
+	depends on !CHECKPOINT_RESTORE
+	help
+	  Apply mseal on system mappings.
+	  The system mappings includes vdso, vvar, vvar_vclock,
+	  vectors (arm compat-mode), sigpage (arm compat-mode), uprobes.
+
+	  A 64-bit kernel is required for the memory sealing feature.
+	  No specific hardware features from the CPU are needed.
+
+	  WARNING: This feature breaks programs which rely on relocating
+	  or unmapping system mappings. Known broken software at the time
+	  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
+	  this config can't be enabled universally.
+
+	  For complete descriptions of memory sealing, please see
+	  Documentation/userspace-api/mseal.rst
+
 config HAVE_ARCH_USERFAULTFD_WP
 	bool
 	depends on 64BIT
diff --git a/security/Kconfig b/security/Kconfig
index f7bf6cdc6229..1679e8d009c3 100644
--- a/security/Kconfig
+++ b/security/Kconfig
@@ -49,27 +49,6 @@ config PROC_MEM_NO_FORCE
 
 endchoice
 
-config MSEAL_SYSTEM_MAPPINGS
-	bool "mseal system mappings"
-	depends on 64BIT
-	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
-	depends on !CHECKPOINT_RESTORE
-	help
-	  Apply mseal on system mappings.
-	  The system mappings includes vdso, vvar, vvar_vclock,
-	  vectors (arm compat-mode), sigpage (arm compat-mode), uprobes.
-
-	  A 64-bit kernel is required for the memory sealing feature.
-	  No specific hardware features from the CPU are needed.
-
-	  WARNING: This feature breaks programs which rely on relocating
-	  or unmapping system mappings. Known broken software at the time
-	  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
-	  this config can't be enabled universally.
-
-	  For complete descriptions of memory sealing, please see
-	  Documentation/userspace-api/mseal.rst
-
 config SECURITY
 	bool "Enable different security models"
 	depends on SYSFS
-- 
2.56.1

