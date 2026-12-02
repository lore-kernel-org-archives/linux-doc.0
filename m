Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170823;
	b=LcTr1t9fBuER8rZIg2p2mVns3JTmDI2D373dtGCFW/3vV1BMBRfovxfc17KlwmEm/rDI
	 d7pT9qW4fbduTcryuGoeMkzaJu+FrUm9NCHV9nz0mUl2RlyRWoEuZrZFz05uNl0xuIMl1
	 l3uY0TREHerheJ9k42AOCvxTNDEtP8TsNs/keUkkWKe250OmB20rCc/Aou4QIaNZmFYX6
	 /BsQ3OQmTLt/FwjD+pAaeKHAFNa+jn1/QRiFtUwHxCnxG+hsLGDtBFqI1gKNOmCgBJI6w
	 xtIRCvkRsZQi0hnpItNbPKSib7IvJtuJLhaRALMhl9fqR2WgyX2AUrxbwKMbruM+0qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=9W+SqybSEz5csQYL5AEi/XR8+5MCVvcJkRnYJKuR5sQ=;
	b=fdrT1tlbMXmcAc2oYyaMVEVbvzTDH5hDLO6ZJ7B+Ldz4OPKBDpxymME0JMPIRNwQroLL
	 RYJ6UDJ0VtWxzamKPCrKt/w+bI/NWh0NEkjteyl5euwDJXDpQOOgS0eOo+unjdHiNm2sm
	 BL62+4uSQ4YD8lWX+jyoq7GBFVuQfPNkAoKA1D5PIqgseKwhh3U48UnQxyqGySCN4bbwJ
	 CEqYR/90F/T/zuBHM8hHUfUD4BGFC/gtFBUQkOzvUAu7vc/Jq49A9oOSSyiDLancxYVxe
	 /sX+HPCevyyWxvHC0YchXLb7Ge2SslJgrFdYs5iYBn8aJXyvKaAzVnb1FX2aSEON7Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j2dt9XkM;
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4749260A2604
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 00:20:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4749260A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j2dt9XkM
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8a0619b1fe5so10201863b3a.3
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 16:20:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170822; x=1796775622; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9W+SqybSEz5csQYL5AEi/XR8+5MCVvcJkRnYJKuR5sQ=;
        b=j2dt9XkM//n1Pg3ScEzG3kFtDmyi6HhpEPgbhq5dq1GcyDnDJM+eLTp28/4vOonEPX
         kl/uQU/HXlTufTFHp04lwsivfaR7kt77ChIpM/YXAVHcZ0NMt5kGLuyD1SGGJT2iEyoK
         FHhqQw8QoEcQMceuMd9vcQlwzIVl9jBir4Sx9NXCRHueoj5PZNWKyFYDgLuHc4y37bJ3
         bYXmj2B3QrRBuE/yEJuCZrKn8ctzLILGCYChWUnPTGRwabE25gWw6wc3vMrLPuoExhqi
         Lc57xToACi1c12wbo8iDJwichCG5nJ4DHAj4t3RpC5IKzuxxctksquVXnmIfXVpPMy3p
         TntQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170822; x=1796775622;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9W+SqybSEz5csQYL5AEi/XR8+5MCVvcJkRnYJKuR5sQ=;
        b=OZJfcrJzkzG9GNaycjALWEjD04v3irHNlcGCJdB4dy7GB8HJHg41F2M12ixWj1DpxG
         EFNsneI6RXZIx/j/8PXO331JArSoPlnMSKQd86uLredOGjCesV17mstH9Q08gD8+I2cC
         O3OV4T2tX0p12cnk+wCsQuxc1T49NT36rW3v81PKYXVlbZ+HGHH1YR+yohqPrZtZoNrw
         TX9oTRlqZFEP0VLhlXcbLzrUeiY2LcxUdWEvxfA/3qiDwV8TtYY+SJBY+GhRNVqGY8iL
         cSlCMGM8u1LnyGHqHJ3dpwb68kUeQB9+4Kkaem/3OdDky2msJKhJfXKHnUsW6ahtfRDn
         TZQw==
X-Forwarded-Encrypted: i=1; AL+hErGOQ5/aE5tMkhI3zPzI1r+yglWo8IPstSqD1Z0M3ofLlJ1aJwexdd8BtNrBgjnAoDemxiYrdzgyr0A=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vFoJDyUo2PlYUmo1gajwUN6UW+vSaXuLJddENGUwMFfv1AuLj
	+G6uc+ZttEBmkwVCayYiR1wcrMMsb2aBnuJ8uzinzVfUmcsy1V1PLY9OsrF1d6qCUM95pDEKg03
	DeMMtVAQ63w2rVcq8Ar4oVEbeRg==
X-Received: from pgby15-n2.prod.google.com ([2002:a05:6a02:650f:20b0:cca:5338:9514])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:3d24:b0:40f:65dd:a24c with SMTP id adf61e73a8af0-40f65dda2e3mr9116193637.50.1796170822183;
 Tue, 01 Dec 2026 16:20:22 -0800 (PST)
Date: Wed,  2 Dec 2026 00:19:43 +0000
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
Message-ID: <20261202001946.1226273-9-suseendranb@google.com>
Subject: [RFC PATCH 08/11] nvdimm/ramdax: harden probe checks and select NUMA_KEEP_MEMINFO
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

Fix three probe and NUMA lookup issues in ramdax:

 - Select NUMA_KEEP_MEMINFO if NUMA_MEMBLKS in Kconfig so
   phys_to_target_node() resolves the target NUMA node instead of
   falling back to the stub in mm/numa.c that assumes node 0 (matching
   DEV_DAX_HMEM and CXL_BUS).
 - Reject resources with size <= LABEL_AREA_SIZE (128 KiB) before
   subtracting LABEL_AREA_SIZE, and skip non-IORESOURCE_MEM platform
   resources.
 - Reject driver_override binds from non-OF platform devices other than
   "e820_pmem" with -ENODEV instead of registering a bus and walking
   legacy e820 PMEM ranges.

Fixes: 43bc0aa19a21 ("nvdimm: allow exposing RAM carveouts as NVDIMM DIMM devices")
Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>
---
 drivers/nvdimm/Kconfig  |  1 +
 drivers/nvdimm/ramdax.c | 13 ++++++++++++-
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/nvdimm/Kconfig b/drivers/nvdimm/Kconfig
index 44ab929a1ad5..33d83623bfc0 100644
--- a/drivers/nvdimm/Kconfig
+++ b/drivers/nvdimm/Kconfig
@@ -100,6 +100,7 @@ config OF_PMEM
 config RAMDAX
 	tristate "Support persistent memory interfaces on RAM carveouts"
 	depends on X86_PMEM_LEGACY || OF || COMPILE_TEST
+	select NUMA_KEEP_MEMINFO if NUMA_MEMBLKS
 	default LIBNVDIMM
 	help
 	  Allows creation of DAX devices on RAM carveouts.
diff --git a/drivers/nvdimm/ramdax.c b/drivers/nvdimm/ramdax.c
index cca470d071eb..4efffc3ee5a0 100644
--- a/drivers/nvdimm/ramdax.c
+++ b/drivers/nvdimm/ramdax.c
@@ -9,7 +9,9 @@
 #include <linux/platform_device.h>
 #include <linux/memory_hotplug.h>
 #include <linux/libnvdimm.h>
+#include <linux/ioport.h>
 #include <linux/module.h>
+#include <linux/string.h>
 #include <linux/numa.h>
 #include <linux/err.h>
 #include <linux/io.h>
@@ -76,6 +78,9 @@ static int ramdax_register_dimm(struct resource *res, void *data)
 	unsigned long flags = 0, cmd_mask = 0;
 	struct ramdax_dimm *dimm;
 
+	if (size <= LABEL_AREA_SIZE)
+		return -EINVAL;
+
 	dimm = devm_kzalloc_obj(dev, *dimm);
 	if (!dimm)
 		return -ENOMEM;
@@ -198,8 +203,12 @@ static int ramdax_probe(struct platform_device *pdev)
 	struct nvdimm_bus *nvdimm_bus;
 	int rc = -ENODEV;
 
-	if (np && !of_match_node(ramdax_of_matches, np))
+	if (np) {
+		if (!of_match_node(ramdax_of_matches, np))
+			return -ENODEV;
+	} else if (strcmp(pdev->name, "e820_pmem") != 0) {
 		return -ENODEV;
+	}
 
 	nd_desc = devm_kzalloc_obj(dev, *nd_desc);
 	if (!nd_desc)
@@ -217,6 +226,8 @@ static int ramdax_probe(struct platform_device *pdev)
 
 	if (np) {
 		for (unsigned int i = 0; i < pdev->num_resources; i++) {
+			if (resource_type(&pdev->resource[i]) != IORESOURCE_MEM)
+				continue;
 			rc = ramdax_register_dimm(&pdev->resource[i], dev);
 			if (rc)
 				break;
