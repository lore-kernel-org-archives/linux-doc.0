Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798309524;
	b=cLSKMpNh0lIIsVePseVWypmEtDVsTQ0paFDBvrQGSjfRktm+l0ZUwCmJ6nGStgTvSD5f
	 E+EbyTccrS9YadppKwkHfSQCPC2WzoWmRdf27D+HFvwkgtGefMs8IukR+NuH3wU6pgPVL
	 G5lZ/9FZMBa5ZYpix6dgIIaGnja9yp9FsbQUumMOqO6OKhhB5YxC8wdUtq9h8uGDRgvzU
	 Kdh27YlzH3Dw8l3UMyPGnPNJxiqy6K3r1/MzOJAFUPxWsQzjrbThmVbfkBoc+5BDLQ3Nf
	 IWR0ajayKhLbcX7J9ij8LDH8vB/XvjwLgmxKFvCOK7buk5xt0XBgiE315JgWzDavpZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798309524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nfZrPORdu/Cvi2NAboMfaHG6oR35+h/OXD2MBUSV548=;
	b=02XgKL1O2AhZ84C0YPS/qM/J1dP6CMy55A7o+ikbsjkvfCS5zAJ8xWChQ1VHwZqfOq2n
	 Y40jRwXfRuT/HvhiWY4374jECJ0agse+Q9hUqZVXg3m7+kJf1/GkZXkjAL8OvvBcrgStJ
	 qqebkAvnVU5kPO5gpSafRi5dsdq8K5kcccMSVxRG+sIlt7M7ubFbircMoMAJsg5mX68I6
	 4T+hKcAOeW5kCdOAIwrau0BBdgIKzW32eQx+eCbbsyVGnSttwVCHCQW3OI4sIPClhGxHY
	 Zo3HN/PMEj2mWBKHgtLpDyxLMNbuxLupLmKEvDupl15e9mCuzqIgcFa/tm8T2kfFG3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTwp8Ji4;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11BFD606A320
	for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 18:25:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11BFD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTwp8Ji4
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd84544573so28755985e9.0
        for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 10:25:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798309522; x=1798914322; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nfZrPORdu/Cvi2NAboMfaHG6oR35+h/OXD2MBUSV548=;
        b=fTwp8Ji42gUmsD0lpb3DYXFOTD2BDncT+FX8JYdPWjUkt5Yo+2NkWS1NAiHJYIgFhS
         +6L1qT4FHMkG8RB6M2hj4/t4DRpknzNcA+kB0+szv00/ihfEVKRLLs0YMjGkksPZLCYt
         TgzIaGynWatMXcWuHUF4jJqDG5BDUGSjkbf+REmEYDijrKh3tNeCOJRy77UD8LTweq1t
         kd3AJabj6zZ3hR57b0bETbdGM2i5Up4Eq+T7G9Nx6IfT7nymLWjsks4KY3ns38bZBmyP
         MZ4Hj75W3016EwNn62ULQJe2rZUMys3zDilTaeCsNkXCZn1gseaBZaS6A7kaiDMnTG2s
         O/EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798309522; x=1798914322;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nfZrPORdu/Cvi2NAboMfaHG6oR35+h/OXD2MBUSV548=;
        b=W2PX8njwoNRSti/74h3dfW1y/juy1TgnsW6cpgJSQ+YOvleFzhtVJupkIYTDwu7J3F
         MkITqEKzgjpEWXv7V2xXywfOWHVHquzsS0H/T7CIoBfmnXss5Q7pPQmAduZsfjqSj1jN
         +XVlkDv7Re2sOYtG7pMWuCNFFayLpvAB9UvoidnIRBBsYjLwFPMPXnaxeMv7+hXUiw+h
         Pb5KpODQsBf4cUOCY/GMyFMC6BX0HUfjBdH320j0GEmYM3sSbVkSssOLp1kBuUAzvQdu
         qQxS8jxBklgNU1SrCCxB79xKJjKbcLhpvFaxvVPHpvybLtSSfNZwPMekslOhhbetMgVe
         EmnQ==
X-Forwarded-Encrypted: i=1; AL+hErFILqE/jf8frBoG+c8uRedNJ9UktgUWiwGhuPyiRG9XxTep2wM8ZAywllDOx82qTt1Gg2epdf0RNrU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFJ/Q8/xiep/hdmKfVtb6E4PJp+X7HuUyBAEI4AFndpfwlO0fB
	tNvlDfgU3+77yR2YIbU+xfk9Mts/Wh3lh7VB2qyQ8CCP1gZM7M/6aXqV
X-Gm-Gg: AZFdTZeMrxi5enxwqWKUtqKhiYj6sgriAnXMLVQBrVy3g+4R8hY4c1MRbdrexScx8e4
	1cGcM1ZuLgGhXpaWNkWmCVYs3zzJ6wFLL/HGhZgZcAjCao6ZoNPF4Hx1PAZ/6b/kbvTx412wNXz
	JbYpOBk4T4HgiY0chb/nZhgm4UXmRdCZYOJCgtWtLI5MVEU26m54vHKb/LBpuUhB9hyYnB6AROH
	/IWHpZrrKbotlLX/LJomdvJVg8lCYsxeanQGlhhiiB75DBDfNUy9znizZn+UN4zPJv5pi6Hxcwp
	Kno8EggkBDt4RiWAHdl7N1xJqALKQG9M70rBgEm69CCqNUag7QpLXwsp4Bax2Z+TB+ri+VgWjjP
	r/U5ZP9Y/zHElZLStqN2h6Q0vuMtLNSDqenz+iJZBtLnqiil8R/0EsEDtjW6KUb8kS427swOCJw
	j2pCKWUgEG0aWoDtS7B5iIEQ01t5G1Hitz+fE9CQPKzJXbQTUhcEUxGq3JBHmItNcfWyQizDp2D
	CACiC3EB/TzHQTiCN73u9Vmw7SLpVhvugHuwGElnA0W0w+zMkDYvHlVwrWJsnk3qCUuIVDbffKW
	7iNY+Yo9DhmViow/Ok3Mvb73u0FylXRqIVVRv86uaiw4Rg5Rdg==
X-Received: by 2002:a05:600c:8b17:b0:4bd:a1a5:d500 with SMTP id 5b1f17b1804b1-4bdcf8b02camr250861445e9.21.1798309522247;
        Sat, 26 Dec 2026 10:25:22 -0800 (PST)
Received: from TPE16G3.. ([37.142.158.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm570192595e9.4.2026.12.26.10.25.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:25:21 -0800 (PST)
From: Vladislav Perepelichnyi <9884070144v@gmail.com>
To: Stafford Horne <shorne@gmail.com>
Cc: Jonas Bonn <jonas@southpole.se>,
	Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>,
	Jonathan Corbet <corbet@lwn.net>,
	linux-openrisc@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladislav Perepelichnyi <9884070144v@gmail.com>
Subject: [PATCH] openrisc: Enable HAVE_IOREMAP_PROT
Date: Sat, 26 Dec 2026 20:25:15 +0200
Message-ID: <20261226182515.239162-1-9884070144v@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When a process maps device MMIO into its address space, for example
through /dev/mem, that mapping cannot be accessed with ptrace() or
/proc/<pid>/mem on OpenRISC. The access fails with EIO, because
generic_access_phys() is only available with HAVE_IOREMAP_PROT.

Add pte_pgprot() and ioremap_prot(), and select HAVE_IOREMAP_PROT.

ioremap_prot() gets the protection bits of the user mapping. Reject
mappings that the kernel cannot read, such as PROT_NONE, and clear the
user access bits, so that user space cannot access the kernel mapping.

This depends on pgprot_noncached() for OpenRISC: without it, the user
MMIO mapping is cached, and the kernel MMIO mapping would be cached as
well.

Tested on the QEMU virt machine: reads and writes through
/proc/self/mem and reads through ptrace() of memory mapped from
/dev/mem failed before and work now.

Signed-off-by: Vladislav Perepelichnyi <9884070144v@gmail.com>
---
Depends on: https://lore.kernel.org/openrisc/20261225193711.278470-1-9884070144v@gmail.com/

 .../features/vm/ioremap_prot/arch-support.txt     |  2 +-
 arch/openrisc/Kconfig                             |  1 +
 arch/openrisc/include/asm/io.h                    |  1 +
 arch/openrisc/include/asm/pgtable.h               |  9 +++++++++
 arch/openrisc/mm/ioremap.c                        | 15 +++++++++++++++
 5 files changed, 27 insertions(+), 1 deletion(-)

diff --git a/Documentation/features/vm/ioremap_prot/arch-support.txt b/Documentation/features/vm/ioremap_prot/arch-support.txt
index c0a2d8f56046..a857fcfbb794 100644
--- a/Documentation/features/vm/ioremap_prot/arch-support.txt
+++ b/Documentation/features/vm/ioremap_prot/arch-support.txt
@@ -17,7 +17,7 @@
     |  microblaze: | TODO |
     |        mips: |  ok  |
     |       nios2: | TODO |
-    |    openrisc: | TODO |
+    |    openrisc: |  ok  |
     |      parisc: | TODO |
     |     powerpc: |  ok  |
     |       riscv: |  ok  |
diff --git a/arch/openrisc/Kconfig b/arch/openrisc/Kconfig
index 3a2fce6ffee3..30db9d11308a 100644
--- a/arch/openrisc/Kconfig
+++ b/arch/openrisc/Kconfig
@@ -37,6 +37,7 @@ config OPENRISC
 	select GENERIC_CPU_DEVICES
 	select HAVE_ARCH_JUMP_LABEL
 	select HAVE_ARCH_JUMP_LABEL_RELATIVE
+	select HAVE_IOREMAP_PROT
 	select HAVE_PCI
 	select HAVE_UID16
 	select HAVE_PAGE_SIZE_8KB
diff --git a/arch/openrisc/include/asm/io.h b/arch/openrisc/include/asm/io.h
index 5a6f0f16a5ce..ad26f83ed3fd 100644
--- a/arch/openrisc/include/asm/io.h
+++ b/arch/openrisc/include/asm/io.h
@@ -29,6 +29,7 @@
 #define PIO_OFFSET		0
 #define PIO_MASK		0
 
+#define ioremap_prot ioremap_prot
 /*
  * I/O memory mapping functions.
  */
diff --git a/arch/openrisc/include/asm/pgtable.h b/arch/openrisc/include/asm/pgtable.h
index e862310c3e57..e6b65aec94e9 100644
--- a/arch/openrisc/include/asm/pgtable.h
+++ b/arch/openrisc/include/asm/pgtable.h
@@ -346,6 +346,15 @@ static inline pgprot_t pgprot_noncached(pgprot_t _prot)
 
 #define pgprot_noncached pgprot_noncached
 
+static inline pgprot_t pte_pgprot(pte_t pte)
+{
+	unsigned long pfn = pte_pfn(pte);
+
+	return __pgprot(pte_val(pfn_pte(pfn, __pgprot(0))) ^ pte_val(pte));
+}
+
+#define pte_pgprot pte_pgprot
+
 extern pgd_t swapper_pg_dir[PTRS_PER_PGD]; /* defined in head.S */
 
 struct vm_area_struct;
diff --git a/arch/openrisc/mm/ioremap.c b/arch/openrisc/mm/ioremap.c
index 3b352f97fecb..12c97297bf75 100644
--- a/arch/openrisc/mm/ioremap.c
+++ b/arch/openrisc/mm/ioremap.c
@@ -43,3 +43,18 @@ pte_t __ref *pte_alloc_one_kernel(struct mm_struct *mm)
 
 	return pte;
 }
+
+void __iomem *ioremap_prot(phys_addr_t addr, size_t size, pgprot_t prot)
+{
+	unsigned long val = pgprot_val(prot);
+
+	/* Reject non-accessible mappings, such as PROT_NONE */
+	if (!(val & _PAGE_SRE))
+		return NULL;
+
+	/* Never expose kernel ioremap mappings to userspace */
+	val &= ~(_PAGE_URE | _PAGE_UWE);
+
+	return generic_ioremap_prot(addr, size, __pgprot(val));
+}
+EXPORT_SYMBOL(ioremap_prot);

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
prerequisite-patch-id: 3fe35f8d8bd0849bb2a3a0d1b2a1db0f12e9fd94
-- 
2.43.0

