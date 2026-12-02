Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170828;
	b=aK6wk8NbXbft0aijdsH9dtQNKbD49OBSuTBjshEB3XRNafNZAZ/BgFWyrk2kMBUK4af5
	 ddqeQBJKXlJ1r3iGsFHbMw1DrjqNM0ff4BvAfKW0aetA23ddU/h+THC40V5SD4lADByVs
	 Xm+I1CtWCYs92lT/TC5AHm4sg7IjliXBghA0PeN4D9EDlgDE9WDv/uF1vb0okJ3a46xFv
	 5qYwep1qisMxU+tvma4KyGB9a8Z3+wVF/iB/bK1lvZwbms9f3UGQQjmu7MIYrBcLCG+JH
	 U99wn60HyeqZr/ZpsROlmBqTqSjK5Hrjdn3EyK7Pu4SlyLXYtJPEDo3jwmzWDwUB6Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=OOTR7VVik+8d3AWLEzzmeQhvJPXVL7UuzYPEGX1b5Kg=;
	b=eAg9z+Wyy1DKacc9iJ3GAXLoOobVG0JLaqp3MTUH3a3o6cBifPIJ9SSZdgcHsD/wNREb
	 rh2d/tf2agl5v9RKQ8/GpbKIy+syk8PnVIbzSf2PFE636F0oWPJ0OakP+zfKBSkc6goxW
	 yIBIJ+cHKUTBYKyCrMjM97qsqwdzzfMIl7C4u7htuFN29uXdrE2UEq6xJvI0SCEIGVOYr
	 KZKTrfN0fkYZC4bXiDg8Na1we94ayThfhOAkQXACeKko7QBCID9miB8jc/0Wc+TjFmACo
	 l6N/VM4CEmrfwmioU6NZsYLKKxJe7CXv7nvl0mahRQuducxvbTswwTG0Z7pLOeJaqYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H3+YkLmB;
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E55D360A2624
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 00:20:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E55D360A2624
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H3+YkLmB
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8a05b68f851so9846759b3a.1
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 16:20:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170827; x=1796775627; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OOTR7VVik+8d3AWLEzzmeQhvJPXVL7UuzYPEGX1b5Kg=;
        b=H3+YkLmBjhV3tCLlguuuLh153Gk+UtpjUg1TetJRYn0cnoQFxfs9NKiAo+LDNB8Y4C
         CHRi09rJrAJ9UbNz6to7qwN49YRyRadcO4v3+oIzZvAZAFhRfoIwRzt2cpU9IRJuvN3A
         TJYzYFB5Q8iFgytjyiwFJ/5ZeRDKvLyGN+p1LQmR3QO8pq3OT5nHa9h+M31pShysbJBF
         IjZCfxxZYUmxK0upgpOYoyyqjKrfMxwSYWSXsQmwlKSzbPrNRiDtG29IfbEUcIn/NW+h
         xP52b/37KpjQy8hIzAq2c++reaEoicSFXjwU81N4TvUSj6J6hZT0X1NqAqrC3MlbOqJn
         p/XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170827; x=1796775627;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OOTR7VVik+8d3AWLEzzmeQhvJPXVL7UuzYPEGX1b5Kg=;
        b=nPbIuc3fyq5nm2Xypkoff+1rk510FdTFHar2faMqKPpbz+N0mgAJ+LgCDW22ASa8c1
         9PCOBK+3L3J2fCWYYS31FU/eZAF+XiaK1iuQeVL7YEU8STAX0DOlN8KyOiqn0/O0aIY+
         h8RsWrcyIjLVaEHCwjj86KVr+/v3RDZN3HHpBcW93HHKsex4tspHP52DsQgHHSAxBQth
         5EpbZ1Lzml+yKKv0dj8yiYfXM9yvPiLC/1dJylmiDcxobHqnky5kRXHFenU8tkjlt8vu
         QNyy6s2Y0NGpvctqwF5/6eSQFBwEDlHmoR2fGF3yi+aiI73Ahtt4VyL4Sqr/eNdBhRoj
         Ux9g==
X-Forwarded-Encrypted: i=1; AL+hErEf2aO+LUqr4Ol0SW9mPuyFp93woZG4ypwnKcn7QsEph4c7RQahu7lE5JGalj1+umnE9vVn7/4/chM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9aVTVxC3QUJRDc2mMHuvQIV725Fz8WFMJ0tPWUc467MsrPa8T2
	TM73lg+TA+I1JjrIUFxtiHiO2E1BtvCSHIeEprDNn5o8s0iFsEOU/PIHrbcaYgE1bSKRCR2qDtQ
	vryAoxqoT3eTiLOXM5mZAHou1lQ==
X-Received: from pfbld1.prod.google.com ([2002:a05:6a00:4f81:b0:88f:f68e:660b])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:a4a:b0:3fa:c74c:756c with SMTP id adf61e73a8af0-4014e45e611mr30249926637.35.1796170827061;
 Tue, 01 Dec 2026 16:20:27 -0800 (PST)
Date: Wed,  2 Dec 2026 00:19:45 +0000
In-Reply-To: <20261202001946.1226273-1-suseendranb@google.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202001946.1226273-1-suseendranb@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001946.1226273-11-suseendranb@google.com>
Subject: [RFC PATCH 10/11] x86/kaslr: avoid placing kernel in carvable high
 memory when extmem= is set
From: Suseendran Bhaskaran <suseendranb@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
	Dan Williams <djbw@kernel.org>, David Hildenbrand <david@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Alison Schofield <alison.schofield@intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Borislav Petkov <bp@alien8.de>, 
	Catalin Marinas <catalin.marinas@arm.com>, Changyuan Lyu <changyuanl@google.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Dave Jiang <dave.jiang@intel.com>, 
	David Rientjes <rientjes@google.com>, Frank van der Linden <fvdl@google.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Ingo Molnar <mingo@redhat.com>, Ira Weiny <iweiny@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Mark Rutland <mark.rutland@arm.com>, 
	Michal Hocko <mhocko@suse.com>, Oscar Salvador <osalvador@suse.de>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Peter Zijlstra <peterz@infradead.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Will Deacon <will@kernel.org>, kexec@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-cxl@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	nvdimm@lists.linux.dev, x86@kernel.org, 
	Suseendran Bhaskaran <suseendranb@google.com>
Content-Type: text/plain; charset="UTF-8"

Cold-boot extmem= switches early memblock allocations bottom-up, placing
direct-map page tables right above the uncompressed kernel image.
Physical KASLR scans all RAM without checking extmem=, so placing the
kernel above 4 GiB lands the image and page tables inside carvable high
RAM -- breaking 1 GiB contiguity, preventing a clean max carve on
secondary nodes, or causing fixed-size carving to fail with -ENOMEM.

Prefer physical KASLR slots below SZ_4G on cold boot when CONFIG_EXTMEM
is enabled and extmem= is set, falling back to mem_limit if no slot
exists below 4 GiB. KHO bootmem placement and virtual KASLR are
unchanged.

Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>
---
 arch/x86/boot/compressed/kaslr.c | 30 ++++++++++++++++++++++++++----
 1 file changed, 26 insertions(+), 4 deletions(-)

diff --git a/arch/x86/boot/compressed/kaslr.c b/arch/x86/boot/compressed/kaslr.c
index 290153818d0f..73c672d6f2ae 100644
--- a/arch/x86/boot/compressed/kaslr.c
+++ b/arch/x86/boot/compressed/kaslr.c
@@ -33,6 +33,7 @@
 #undef _SETUP
 
 #include <asm/kexec_handover.h>
+#include <linux/sizes.h>
 
 extern unsigned long get_cmd_line_ptr(void);
 
@@ -74,6 +75,7 @@ static unsigned long get_boot_seed(void)
 #define MAX_MEMMAP_REGIONS	4
 
 static bool memmap_too_large;
+static bool extmem_cmdline;
 
 
 /*
@@ -271,6 +273,9 @@ static void handle_mem_options(void)
 
 			if (mem_size < mem_limit)
 				mem_limit = mem_size;
+		} else if (IS_ENABLED(CONFIG_EXTMEM) &&
+			   !strcmp(param, "extmem") && val && *val) {
+			extmem_cmdline = true;
 		}
 	}
 
@@ -823,11 +828,28 @@ static unsigned long find_random_phys_addr(unsigned long minimum,
 
 	/*
 	 * During kexec handover only process KHO bootmem areas that are known
-	 * not to contain any data that must be preserved.
+	 * not to contain any data that must be preserved. On cold boot with
+	 * extmem=, prefer slots below 4 GiB so neither the kernel image nor
+	 * bottom-up direct-map page tables land in carvable high RAM, falling
+	 * back to mem_limit if no usable slot exists below 4 GiB.
 	 */
-	if (!process_kho_entries(minimum, image_size) &&
-	    !process_efi_entries(minimum, image_size))
-		process_e820_entries(minimum, image_size);
+	if (!process_kho_entries(minimum, image_size)) {
+		unsigned long orig_gb_huge_pages = max_gb_huge_pages;
+		u64 orig_mem_limit = mem_limit;
+
+		if (extmem_cmdline && (u64)minimum + image_size <= SZ_4G)
+			mem_limit = min_t(u64, mem_limit, SZ_4G);
+
+		if (!process_efi_entries(minimum, image_size))
+			process_e820_entries(minimum, image_size);
+
+		if (!slot_max && mem_limit != orig_mem_limit) {
+			mem_limit = orig_mem_limit;
+			max_gb_huge_pages = orig_gb_huge_pages;
+			if (!process_efi_entries(minimum, image_size))
+				process_e820_entries(minimum, image_size);
+		}
+	}
 
 	phys_addr = slots_fetch_random();
 
