Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170826;
	b=kfWMtoFbVJgQJ5/sLHWibOtKkxzgxE5JIY4OEI1hGipGyJX9nIC8qNjB1MQ41p8v5DVT
	 ezHltEojARY2Z5pMdLpzlkyf/BL3qMHDHKPP138i83SOv1VnZ9S/Z936GVXcFmjwWQSVd
	 qkyw3K8u1eaiQ3ZVAKXK1b8mcJB4qMTP3CvaTUEKTHYSSyBszZwp4PEtwnxv2gnhT7GBH
	 NC33XHD4OtHmE61sdg469VFl9+Gi8ed5L91cryTjfHdkHzhqZEwYgkk4i2JRcTs17VXjm
	 3OUWlPNAUXS3sTd0pM8bf6TMU1DynBxleLLK1/1agFgDBAcuQ5FGcbMUdv6ZSH2Gf5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=4+30iyl4mLO4DQ+DvO7qM/KmVRjgolAkbYMXOQY9MCU=;
	b=n3Dxa8ZxsQFMXRdcZO1wDxGEsbPT0WjJkTJOXXCnFrsaHzYfd4u9kZiZUhR5WXbqpskI
	 AWRNx/nIGp/vOkV2wLcQkF0mK7y6azviZhx4rgUkVt1dh3UgfNh4jmh0k95tDymSlEm4m
	 /R3yFD4v4R9WQPGeMeYOElhyPLyJgOCYh3p2fSp1kAt9JOjqfzutiHe6KhTiBqaOkB3ix
	 QGHmrhaS8UiAy4QS/oH/nQ2KcUHXRsGsPoCoyqqJPzSQlDYrDTlFdLBW1Tv3OwE7PZwLa
	 qBp/1xF9nZ0/9cg1oW6NOt5fcqA9cwSIe36Kf9Shnii3i3XHRL5mRCk2DxHCfg8knPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IWlYyxoO;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CAA860A261D
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 00:20:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CAA860A261D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IWlYyxoO
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f040c6e0ceso113702995ad.1
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 16:20:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170825; x=1796775625; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4+30iyl4mLO4DQ+DvO7qM/KmVRjgolAkbYMXOQY9MCU=;
        b=IWlYyxoOm6lTRj4rEt5b4gGYbHBBtwk6wD4QwsQfW8GO28csIXmblBgpi/Cv1trItg
         QPskT8IrwOTBpRTcFHrDJ3GhC1VJiVNOdpXzZ4326DksqFZqyP1cB71DJn9DSD9winqt
         y/DpQ9zrKZ7dfY1YCQBElZcWFTnhFUvG3JjicBkSr8AJJoRYQgxLA731sMcf+WlwXvaS
         cviQX/u03SC8A+xZDtFR0K4pDFzuLOU42jbUDv+YW9wU7KJ8ROeteXT88islCC/9dNeT
         BhtDPLgI1fueK8rWt9N1UDLeQtQTGljbPQ4q5MEVHO/ZK6P3KMtpTz13+c/PsL6fX7mj
         bjQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170825; x=1796775625;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4+30iyl4mLO4DQ+DvO7qM/KmVRjgolAkbYMXOQY9MCU=;
        b=QeH5KgUOVmrbqRSyV8GTzP60zN8baKysgwteMpfZCCuMKOXO4R19loLUCvuZpa4rdN
         NSl3IOtfwW3es0L2bVR4lVaO2WZ3PUZ3UTelC/B64AomXoTHvZBFWl+hmRVZbRX37LTf
         hRhbMD0bDBCCwwcF0wAbTe/yJ2WzlUzmwAon380iXU9PnM5pZMDiFMu/H+Wv5xjxJJdq
         ysI2Op9TomfWijLvzMkU0NNzYW8JMfFmhmRXJIEJX63N1aexnHPKTkHwH+1nNChgxta8
         jEXiNCr1bWqlFeJDPwpg39cWm3SkYBC6lzFYXocH/xerDcGGXM6J1wFty4h0YTuvgav3
         a8yg==
X-Forwarded-Encrypted: i=1; AL+hErFoALDzxX+NMUL/0QCGHv56Tfvg+ueAeMN6PzAXHpdbV1buqEjnw3px2WQaN/XZrukrgWM/BEB95QE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9TtFS4EC+e1IbwE8ZHJgaqv3r+4wrxVkOM2ZKfAjaic06P7k24
	gjXcdfZHoAKAMEXmS8VHh4JHmXB4NY8cdBes030YqtTaF0kuf33TpEp9QzAsdnKrdx9Rj7xijbm
	NBPiluSIAWtKQegO3DTCKpJ/ZLA==
X-Received: from pgcjt8-n2.prod.google.com ([2002:a05:6a02:8b08:20b0:cdb:4f65:709a])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:24b:b0:2e9:9bac:2e90 with SMTP id d9443c01a7336-2f03f1aa1d0mr344405095ad.65.1796170824809;
 Tue, 01 Dec 2026 16:20:24 -0800 (PST)
Date: Wed,  2 Dec 2026 00:19:44 +0000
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
Message-ID: <20261202001946.1226273-10-suseendranb@google.com>
Subject: [RFC PATCH 09/11] nvdimm/ramdax: support binding extmem platform devices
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

Block-backed fsdax filesystems (such as XFS or ext4 mounted with -o dax)
need /dev/pmemX block devices on the libnvdimm bus rather than character
drivers/dax devices.

Allow CONFIG_RAMDAX when CONFIG_EXTMEM is enabled (including x86_64
configs without X86_PMEM_LEGACY or OF) and match "extmem" platform
devices via driver_override alongside OF pmem-region and e820_pmem (also
enabling ACPI arm64 hosts), registering each IORESOURCE_MEM range as a
labeled NVDIMM DIMM.

Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>
---
 Documentation/admin-guide/kernel-parameters.txt |  4 +++-
 drivers/nvdimm/Kconfig                          | 14 +++++++-------
 drivers/nvdimm/ramdax.c                         |  7 ++++---
 3 files changed, 14 insertions(+), 11 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index e75b35d9a66b..d25265bb0095 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -1704,7 +1704,9 @@ Kernel parameters
 			dax_hmem matches "extmem" devices by default, exposing
 			device_dax instances at PUD or PMD alignment (configurable
 			via daxctl, or left idle at boot with
-			dax_hmem.region_idle=1).
+			dax_hmem.region_idle=1). Regions can also be bound to the
+			ramdax driver via driver_override to expose libnvdimm
+			/dev/pmemX block devices for fsdax filesystems.
 			<align> defaults to and must be at least the sparsemem
 			section size (128 MiB on 4K/16K pages, 512 MiB on 64K
 			pages), and <size> must be a multiple of <align>.
diff --git a/drivers/nvdimm/Kconfig b/drivers/nvdimm/Kconfig
index 33d83623bfc0..2a094ed1dba0 100644
--- a/drivers/nvdimm/Kconfig
+++ b/drivers/nvdimm/Kconfig
@@ -99,21 +99,21 @@ config OF_PMEM
 
 config RAMDAX
 	tristate "Support persistent memory interfaces on RAM carveouts"
-	depends on X86_PMEM_LEGACY || OF || COMPILE_TEST
+	depends on X86_PMEM_LEGACY || OF || EXTMEM || COMPILE_TEST
 	select NUMA_KEEP_MEMINFO if NUMA_MEMBLKS
 	default LIBNVDIMM
 	help
 	  Allows creation of DAX devices on RAM carveouts.
 
 	  Memory ranges that are manually specified by the
-	  'memmap=nn[KMG]!ss[KMG]' kernel command line or defined by dummy
-	  pmem-region device tree nodes would be managed by this driver as DIMM
-	  devices with support for dynamic layout of namespaces.
-	  The driver steals 128K in the end of the memmap range for the
+	  'memmap=nn[KMG]!ss[KMG]' or 'extmem=' kernel command line or defined
+	  by dummy pmem-region device tree nodes would be managed by this driver
+	  as DIMM devices with support for dynamic layout of namespaces.
+	  The driver steals 128K in the end of the range for the
 	  namespace management. This allows supporting up to 509 namespaces
 	  (see 'ndctl create-namespace --help').
-	  The driver should be force bound to e820_pmem or pmem-region platform
-	  devices using 'driver_override' device attribute.
+	  The driver should be force bound to e820_pmem, extmem, or pmem-region
+	  platform devices using 'driver_override' device attribute.
 
 	  Select N if unsure.
 
diff --git a/drivers/nvdimm/ramdax.c b/drivers/nvdimm/ramdax.c
index 4efffc3ee5a0..4fb90e8cc018 100644
--- a/drivers/nvdimm/ramdax.c
+++ b/drivers/nvdimm/ramdax.c
@@ -206,7 +206,8 @@ static int ramdax_probe(struct platform_device *pdev)
 	if (np) {
 		if (!of_match_node(ramdax_of_matches, np))
 			return -ENODEV;
-	} else if (strcmp(pdev->name, "e820_pmem") != 0) {
+	} else if (strcmp(pdev->name, "extmem") != 0 &&
+		   strcmp(pdev->name, "e820_pmem") != 0) {
 		return -ENODEV;
 	}
 
@@ -224,7 +225,7 @@ static int ramdax_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, nvdimm_bus);
 
-	if (np) {
+	if (np || strcmp(pdev->name, "extmem") == 0) {
 		for (unsigned int i = 0; i < pdev->num_resources; i++) {
 			if (resource_type(&pdev->resource[i]) != IORESOURCE_MEM)
 				continue;
@@ -253,6 +254,6 @@ static struct platform_driver ramdax_driver = {
 
 module_platform_driver(ramdax_driver);
 
-MODULE_DESCRIPTION("NVDIMM support for e820 type-12 memory and OF pmem-region");
+MODULE_DESCRIPTION("NVDIMM support for e820 type-12, OF pmem-region, and extmem");
 MODULE_LICENSE("GPL");
 MODULE_AUTHOR("Microsoft Corporation");
