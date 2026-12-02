Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170821;
	b=vxBU3gm7d/dp7CecX/v2RmIvbYKjK1zlbfBR8yOMKg4ue0XDpGVNw/8QycV2B9sN8L+a
	 1SrEUq/k6zEpYO5uG4fO9UxSyL1ybMNPalj8l2C3xMDQafbFJX9GjZVOwo5z8jrW6tmaP
	 Y+wykPlJJPFkRCd4X2jNxSV1r1Fr2kPd/DDHF+cqkS3B5fYcEI7s7g7ctyNaXjeS5xE4p
	 1ZKQTngZPeR7fJS7HJbIrQODtfSweTGREjzF5R5hvMupNKaW0BP+2z1qgsqKSBv3HU5ZB
	 GH+8gW7rTJtygYPm9y6qJBP33EhGKKRQATRbv9W2VK/HIMZTFvqXoVuwr/plF+A9KBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=p64afgbZutNjZh9pHqxrzChtE0+hd5MB94z/UWj6xBU=;
	b=rtVB4IdykbGRrce1IXZ4T4XoTLwvRQ1DjnxHx6h3DTGb5rLlUTD/4vFcdyHTNlw1gtws
	 ErIod7u3MT5nvGlELdPkvn+YX/OobHw3+soISukb87qwvZIBn/Bl04qesYWPLwWXaXyUY
	 cxt4OZfHjYQvHxOplPliExICrQVdMcD5R9kKLriDzUgUejhtJljG+4k3gWxDRJkv9gsvX
	 w9prAcvhZRDwbqJ8KGpSunNgRZddPqIQWy3JNEbAukBfdpOkCHfrB0tvGDfEKCKRdaZh4
	 ihY73R/8/yfKE7bv7DNA+Y0bR2MI/cRL5mf9nder17R5I7gqZe9kqqOy5bngFJlg/OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E1BDvEhA;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3CB9606A6AF
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 00:20:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3CB9606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E1BDvEhA
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdb8931aeeaso5902066a12.1
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 16:20:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170820; x=1796775620; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p64afgbZutNjZh9pHqxrzChtE0+hd5MB94z/UWj6xBU=;
        b=E1BDvEhAXP3LPyUgXMlKS/wGCXcnjJIgZ8YXLrSjcFKgS8q7UzGl7xnes69NbADSud
         tFCPKg5TTm15Ag4VX7uypugtufNb2moVUOd1xohGPmT1VBXUV5kxEY1FcXj+nBQliCgl
         KA8DqKMiAE2xUBX+mysEi/rhY1JzHJe3NYGFPhwpVgIgOxE4pe6s/7ndUvN86LX+wl2Z
         ZZ6D5V06k1FZYgmLMapH7mDJHN9JNee+xojsWa8ReVy9aHOB/mkyhG/bOqJj1+wXnUnu
         iE9mv3vPapmdusnEyOKfLiYZKN2DX/y+FZcW+OjMmLoGrCCuZvYnJgfcSgoZMAB0NdIK
         aRSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170820; x=1796775620;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p64afgbZutNjZh9pHqxrzChtE0+hd5MB94z/UWj6xBU=;
        b=LUqOL15HKjVoH1VQoBRQpDTci4HW+nPCaVrqcRO43OLj3yk30PiR8YdSJi8iUdUdqK
         Hn3El1HqILqt97y7Ng9PsTEemm/Bfo0xtgYcKAVScOXvgNNR0ru7ZB8LKOEkavgUG7UG
         fxPQjnkV6Uo2UWtu9OvF8mFjxp0t/8qwfZutVsQkeLFCvLTco4TwfVoY8/+ri3vpwACi
         ttsIfkxtCJSjwDjzFwvyLzecpHMWl59dsV6znVmlI/cseA38bVUbkKWwsqtcC0e4L9Dl
         FPLDTWydQmpWk1deaUmMCiEMsqRsOlehVotiPj03+ktE4rhM69k+vMRQxijvQpmG/U0U
         I3Ig==
X-Forwarded-Encrypted: i=1; AL+hErEz6jOnISNbIJZ9Y8UdSmx+JYgPQItJEQ7hEei2q1ENVTiGqN9rz0EH7Auxd9mXj8q77SShmzg6K5I=@vger.kernel.org
X-Gm-Message-State: APuU4Z9jbZDKW5tjZ6epHr5JqXbD72pRoKJNfl2kRtaCRN8mDg//ZgG8
	AqqbK/Zck4MQqMG8oCkZVLAxxIwVBN5n+v0iIKqLbFym8jwFX7KP4KnbaNB9vlmHEmA9rXQTObI
	N/hfUKKPx8n380jDVdIbHvSdHzw==
X-Received: from pjbft5.prod.google.com ([2002:a17:90b:f85:b0:3b5:125e:8331])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3d4d:b0:3b0:a511:fb75 with SMTP id 98e67ed59e1d1-3b41c95b149mr38583146a91.40.1796170819987;
 Tue, 01 Dec 2026 16:20:19 -0800 (PST)
Date: Wed,  2 Dec 2026 00:19:42 +0000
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
Message-ID: <20261202001946.1226273-8-suseendranb@google.com>
Subject: [RFC PATCH 07/11] nvdimm/ramdax: manage bus and DIMM allocations with devres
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

ramdax_probe() inherited a static nvdimm_bus_descriptor from e820_pmem,
sharing a single descriptor across all probed pmem-region platform
devices (and omitting nd_desc->of_node). In addition,
ramdax_register_dimm() allocates dimm, nd_set, and the memremap()'d
label area without freeing or unmapping them in ramdax_remove() or when
a multi-resource probe fails partway through.

Allocate nd_desc, dimm, and nd_set with devm_kzalloc_obj() and map
dimm->label_area with devm_memremap() so each device owns its bus
descriptor and devres releases DIMM and region state after
nvdimm_bus_unregister() on unbind or failed probe.

Fixes: 43bc0aa19a21 ("nvdimm: allow exposing RAM carveouts as NVDIMM DIMM devices")
Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>
---
 drivers/nvdimm/ramdax.c | 123 ++++++++++++++--------------------------
 1 file changed, 44 insertions(+), 79 deletions(-)

diff --git a/drivers/nvdimm/ramdax.c b/drivers/nvdimm/ramdax.c
index e76fca736d76..cca470d071eb 100644
--- a/drivers/nvdimm/ramdax.c
+++ b/drivers/nvdimm/ramdax.c
@@ -11,7 +11,7 @@
 #include <linux/libnvdimm.h>
 #include <linux/module.h>
 #include <linux/numa.h>
-#include <linux/slab.h>
+#include <linux/err.h>
 #include <linux/io.h>
 #include <linux/of.h>
 
@@ -31,16 +31,16 @@ static void ramdax_remove(struct platform_device *pdev)
 	nvdimm_bus_unregister(nvdimm_bus);
 }
 
-static int ramdax_register_region(struct resource *res,
-		struct nvdimm *nvdimm,
-		struct nvdimm_bus *nvdimm_bus)
+static int ramdax_register_region(struct device *dev, struct resource *res,
+				  struct nvdimm *nvdimm,
+				  struct nvdimm_bus *nvdimm_bus)
 {
 	struct nd_mapping_desc mapping;
 	struct nd_region_desc ndr_desc;
 	struct nd_interleave_set *nd_set;
 	int nid = phys_to_target_node(res->start);
 
-	nd_set = kzalloc_obj(*nd_set);
+	nd_set = devm_kzalloc_obj(dev, *nd_set);
 	if (!nd_set)
 		return -ENOMEM;
 
@@ -62,34 +62,28 @@ static int ramdax_register_region(struct resource *res,
 	ndr_desc.nd_set = nd_set;
 
 	if (!nvdimm_pmem_region_create(nvdimm_bus, &ndr_desc))
-		goto err_free_nd_set;
+		return -ENXIO;
 
 	return 0;
-
-err_free_nd_set:
-	kfree(nd_set);
-	return -ENXIO;
 }
 
 static int ramdax_register_dimm(struct resource *res, void *data)
 {
+	struct device *dev = data;
+	struct nvdimm_bus *nvdimm_bus = dev_get_drvdata(dev);
 	resource_size_t start = res->start;
 	resource_size_t size = resource_size(res);
 	unsigned long flags = 0, cmd_mask = 0;
-	struct nvdimm_bus *nvdimm_bus = data;
 	struct ramdax_dimm *dimm;
-	int err;
 
-	dimm = kzalloc_obj(*dimm);
+	dimm = devm_kzalloc_obj(dev, *dimm);
 	if (!dimm)
 		return -ENOMEM;
 
-	dimm->label_area = memremap(start + size - LABEL_AREA_SIZE,
-				    LABEL_AREA_SIZE, MEMREMAP_WB);
-	if (!dimm->label_area) {
-		err = -ENOMEM;
-		goto err_free_dimm;
-	}
+	dimm->label_area = devm_memremap(dev, start + size - LABEL_AREA_SIZE,
+					 LABEL_AREA_SIZE, MEMREMAP_WB);
+	if (IS_ERR(dimm->label_area))
+		return PTR_ERR(dimm->label_area);
 
 	set_bit(NDD_LABELING, &flags);
 	set_bit(NDD_REGISTER_SYNC, &flags);
@@ -99,24 +93,10 @@ static int ramdax_register_dimm(struct resource *res, void *data)
 	dimm->nvdimm = nvdimm_create(nvdimm_bus, dimm,
 				     /* dimm_attribute_groups */ NULL,
 				     flags, cmd_mask, 0, NULL);
-	if (!dimm->nvdimm) {
-		err = -ENOMEM;
-		goto err_unmap_label;
-	}
-
-	err = ramdax_register_region(res, dimm->nvdimm, nvdimm_bus);
-	if (err)
-		goto err_remove_nvdimm;
-
-	return 0;
+	if (!dimm->nvdimm)
+		return -ENOMEM;
 
-err_remove_nvdimm:
-	nvdimm_delete(dimm->nvdimm);
-err_unmap_label:
-	memunmap(dimm->label_area);
-err_free_dimm:
-	kfree(dimm);
-	return err;
+	return ramdax_register_region(dev, res, dimm->nvdimm, nvdimm_bus);
 }
 
 static int ramdax_get_config_size(struct nvdimm *nvdimm, int buf_len,
@@ -210,60 +190,45 @@ static const struct of_device_id ramdax_of_matches[] = {
 };
 #endif
 
-static int ramdax_probe_of(struct platform_device *pdev,
-		struct nvdimm_bus *bus, struct device_node *np)
-{
-	int err;
-
-	if (!of_match_node(ramdax_of_matches, np))
-		return -ENODEV;
-
-	for (int i = 0; i < pdev->num_resources; i++) {
-		err = ramdax_register_dimm(&pdev->resource[i], bus);
-		if (err)
-			goto err_unregister;
-	}
-
-	return 0;
-
-err_unregister:
-	/*
-	 * FIXME: should we unregister the dimms that were registered
-	 * successfully
-	 */
-	return err;
-}
-
 static int ramdax_probe(struct platform_device *pdev)
 {
-	static struct nvdimm_bus_descriptor nd_desc;
 	struct device *dev = &pdev->dev;
+	struct device_node *np = dev_of_node(dev);
+	struct nvdimm_bus_descriptor *nd_desc;
 	struct nvdimm_bus *nvdimm_bus;
-	struct device_node *np;
-	int rc = -ENXIO;
+	int rc = -ENODEV;
+
+	if (np && !of_match_node(ramdax_of_matches, np))
+		return -ENODEV;
+
+	nd_desc = devm_kzalloc_obj(dev, *nd_desc);
+	if (!nd_desc)
+		return -ENOMEM;
 
-	nd_desc.provider_name = "ramdax";
-	nd_desc.module = THIS_MODULE;
-	nd_desc.ndctl = ramdax_ctl;
-	nvdimm_bus = nvdimm_bus_register(dev, &nd_desc);
+	nd_desc->provider_name = "ramdax";
+	nd_desc->module = THIS_MODULE;
+	nd_desc->of_node = np;
+	nd_desc->ndctl = ramdax_ctl;
+	nvdimm_bus = nvdimm_bus_register(dev, nd_desc);
 	if (!nvdimm_bus)
-		goto err;
+		return -ENXIO;
 
-	np = dev_of_node(&pdev->dev);
-	if (np)
-		rc = ramdax_probe_of(pdev, nvdimm_bus, np);
-	else
+	platform_set_drvdata(pdev, nvdimm_bus);
+
+	if (np) {
+		for (unsigned int i = 0; i < pdev->num_resources; i++) {
+			rc = ramdax_register_dimm(&pdev->resource[i], dev);
+			if (rc)
+				break;
+		}
+	} else {
 		rc = walk_iomem_res_desc(IORES_DESC_PERSISTENT_MEMORY_LEGACY,
-					 IORESOURCE_MEM, 0, -1, nvdimm_bus,
+					 IORESOURCE_MEM, 0, -1, dev,
 					 ramdax_register_dimm);
+	}
 	if (rc)
-		goto err;
+		nvdimm_bus_unregister(nvdimm_bus);
 
-	platform_set_drvdata(pdev, nvdimm_bus);
-
-	return 0;
-err:
-	nvdimm_bus_unregister(nvdimm_bus);
 	return rc;
 }
 
