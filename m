Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097630;
	b=W0Hw1QoZB7hB3YRX0E1W4uoRdBQ01pBtSrXm7FU5IPIfjc5pvMAYUnPUb4GvguNZa5RO
	 X7sxepPTgdfYNmV0jFoQCKKIHEE/TgosazOCCvCZOccSYDndjDKZxzhvFMzAZht0aDS7I
	 sGLh0+DJvL0Hym5pQRA0gggyGdE1ERn+A5usA6Cav+nLp9O2a+Yr4mlotMnS0+v/AWAkd
	 YNeOa225HqbldPcAGALcfMwUK4PXjLdbuAtTJ3UfFMuuLMa5FBZKb/zIJeWbXWhsY1M1H
	 dXkfFeSnSSO/Vgla4jEPBnL2kUce8C3QcKnJ4PFF4xxlhuRfJgvhHfMbhsz8ITvEUBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T1GX+HEFkF1Ixo8nbxukoIGodZs6g+Ci7b2/NcRvagc=;
	b=2mRXeyVx8aoLAscsGcJNuxwN8izIu+Wo6XW0pdQ2mIyhXJ3kNMvL1Vg7nFoe2xIcZXdY
	 WPngXkPc2JIcnGtYbqw2mfzRcIF4XH5Ed7liKcKaw8AFtCI8/hV6BNHUV/mmDehjWUMnB
	 mVqcJX2yX/72YETCDxMI0UCrHSDsZwpLPXY3+YDatdkj7Rfg2TbijctYkou6o/wAMVJ/G
	 9ITeDyzMCW0uJvb52U2/MJrji3wNchP1Rvw/BJENUrBi9OPleD2PzCgHnSHtshtGPnAnl
	 XFV8B0Db57uGBcrmXztWkSW4H85iiHnxW3h2yBsZbyWvrxOMR0BXpEosmHSijOQopTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jwBatOT+;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C0AD606A321
	for <linux-doc@vger.kernel.org>; Thu, 24 Dec 2026 07:33:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C0AD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jwBatOT+
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a2a394335so3594630eec.1
        for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 23:33:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097629; x=1798702429; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T1GX+HEFkF1Ixo8nbxukoIGodZs6g+Ci7b2/NcRvagc=;
        b=jwBatOT+bH3613qMvHxnF5/I88s7Udk+IRI+71Z7DPR/O1ow4pAPlgiHjhBrK8HdNA
         2WxwOYPtOGwVmZbo0zvQpk3OmCFbZ5Ty9oi/fo9AXgGJe0QJ+6o8JNdSOIgV5BUqhosi
         YhMgstrDHscGXPrlsJxQ85pgzSbQ0SI9DC/tkfdpJVwFC8TU38J09QFRKof26fetJFk1
         QOwEW8MlLhw+jMOhq3RFoMqAteEFF7TBvz1UIyN/qTv4ABv1rJc+1DMDEn+yIizPPAP3
         bXW2n+nFSW6xKMGpLiSjBagfLvl/Z/2GMxBltcQIUGj7QpWEnEQvmZp/g/FjZER9acma
         c9Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097629; x=1798702429;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T1GX+HEFkF1Ixo8nbxukoIGodZs6g+Ci7b2/NcRvagc=;
        b=BqSXy/DRhFwZECNXqhO+MEgRJZ13c5d3bsXwDvN60t8Kb0uIEaVNfGCvwx61lJbwZO
         x41WLWZZv57AL4peRrs5jSgwYmNdT7t/tQjolEWCy954VHVOzyNFjyCzSHrQcy0D+Cfx
         qpH5FPatK58HHLuQvfD724zt4B2Uq4iwnOR1u6i9jJUspvLcWHYf5es4Kaj5iOCj52At
         dRWT6V/B5aQ1MigYS2Q1mOb6QADcSCYdVz07M6eUWvwSW4l+5HPnoJQIdKzAJGXEIKRx
         ScgU0PLSlU9NHjVhmBtjv435RHwJ1nv1TIrMMxzTq1Yw1i5Rm48Q04ZFoYmB69q0eoQq
         ipww==
X-Forwarded-Encrypted: i=1; AL+hErGZGUUkLzQB7YFMUJ+MVd5vnRJk4Q+D3HxhLqc2Dvf97f7AzcwW3nCSCgBdy5CXQ6bQL7liPEA3Xb4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+MSpgKknC8OV5w9tC9gaBsmyq03CE4wV3tLICr+KZStjtXMTi
	1PoCC2aIJp+9fjsOBS+34KHs9B/hx/Szi0CUpkYReFP0GbPK+IVqn/cW
X-Gm-Gg: AZFdTZdV9GxGHtxCp2WW3mB1AMcbRI1pwQCgivb3R6vkBLCVG1BqEgL/Lf/dnBxx1Wc
	1fDmsFUu2ZjkEr0t3yxQY0+aDG9bLn0MNbgfh98COIpu56VRv7w6unqJUmj77JryQK8EXsMN85E
	Grwr5JC3VRhKVuQiHRx+joRaugnpphDkBnS9aqsD8A42UOfjDEAwfsZMrPwi3QT5ZHGGZxZoIpS
	bPpurqU6fcZBxRcYCSoBcRPdl/3DAb35rolCFqKmaV3LPwmYtRklHCr0NgidPRFnJb29GR5mip2
	CqldkiX4UlBMnBcW35fkoVwT3k8rRvxu8XXQWA2LZDFPZ/5XlUmuEfhbwbJtyJ4lyaRzAB0XFM+
	apAdfqBljRRl3I3lE9IVRpzGboE9BEw5pmT9O3h+XbL0ftyLhnMOFkUuvUn9Ao3otOZ7Mk66D9u
	A9RzB408+e1yW5A7PK6eV5N92FdIEcv+hGfhR8HKDpzuwrLdkkeBQywSIC9RrKeuzvI0siNB+tq
	kZArzaUA0eXRDS8DFwiwVOaLa6DoYWP4h//kIYt3jbHAnvmJl+YimIQzHfuJeST5bA1KNXn9oZe
	Xa3vJopYURiGKQh0fn4P5NXsIGW4CXR68lNfvVeFPRI1qxWBjfs1e4B0q28+4/ZRGBryb1OECi4
	dM6IS8agffqcYsW+GKncAgbXX3KaHZpCf89g5gExk0wQo8TMDbqWifPGz4tkGjIDITA==
X-Received: by 2002:a05:7300:238f:b0:38a:5ce0:3919 with SMTP id 5a478bee46e88-38b1822abadmr11175056eec.7.1798097629194;
        Wed, 23 Dec 2026 23:33:49 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.33.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:33:48 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH 2/7] mfd: bcmbca-pmb: Add BCM47622 support
Date: Thu, 24 Dec 2026 15:32:54 +0800
Message-ID: <20261224073316.285601-3-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224073316.285601-1-hjf3108@gmail.com>
References: <20261224073316.285601-1-hjf3108@gmail.com>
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

The BCM47622 has the same PMC3 keyhole interface to the Power Management
Bus as the BCM6846.

Move the cells to match data and add BCM47622 specific data.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/mfd/Kconfig           |  3 ++-
 drivers/mfd/bcmbca_pmc3_pmb.c | 38 ++++++++++++++++++++++++++++++++---
 2 files changed, 37 insertions(+), 4 deletions(-)

diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
index b2cee8a493d9..e72ee103fca2 100644
--- a/drivers/mfd/Kconfig
+++ b/drivers/mfd/Kconfig
@@ -209,7 +209,8 @@ config MFD_BCMBCA_PMB
 	select REGMAP
 	help
 	  Provide shared Power Management Bus (PMB) access through the third
-	  generation Power Management Controller (PMC3) on BCM6846.
+	  generation Power Management Controller (PMC3) on BCM6846 and
+	  BCM47622.
 	  This driver provides a shared register map for the power-domain,
 	  clock, reset and hardware monitoring drivers.
 
diff --git a/drivers/mfd/bcmbca_pmc3_pmb.c b/drivers/mfd/bcmbca_pmc3_pmb.c
index c49bf3de8d48..f25b6b8bfc2d 100644
--- a/drivers/mfd/bcmbca_pmc3_pmb.c
+++ b/drivers/mfd/bcmbca_pmc3_pmb.c
@@ -18,6 +18,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/workqueue.h>
 
@@ -49,6 +50,32 @@ static const struct mfd_cell bcm6846_pmb_cells[] = {
 		    "brcm,bcm6846-pmb-pvtmon"),
 };
 
+static const struct mfd_cell bcm47622_pmb_cells[] = {
+	MFD_CELL_OF("bcm47622-pmb-power", NULL, NULL, 0, 0,
+		    "brcm,bcm47622-pmb-power"),
+	MFD_CELL_OF("bcm47622-pmb-clock", NULL, NULL, 0, 0,
+		    "brcm,bcm47622-pmb-clock"),
+	MFD_CELL_OF("bcm47622-pmb-reset", NULL, NULL, 0, 0,
+		    "brcm,bcm47622-pmb-reset"),
+	MFD_CELL_OF("bcm47622-pmb-pvtmon", NULL, NULL, 0, 0,
+		    "brcm,bcm47622-pmb-pvtmon"),
+};
+
+struct bcmbca_pmb_data {
+	const struct mfd_cell *cells;
+	unsigned int num_cells;
+};
+
+static const struct bcmbca_pmb_data bcm6846_pmb_data = {
+	.cells = bcm6846_pmb_cells,
+	.num_cells = ARRAY_SIZE(bcm6846_pmb_cells),
+};
+
+static const struct bcmbca_pmb_data bcm47622_pmb_data = {
+	.cells = bcm47622_pmb_cells,
+	.num_cells = ARRAY_SIZE(bcm47622_pmb_cells),
+};
+
 struct bcmbca_pmb {
 	struct device *dev;
 	void __iomem *base;
@@ -228,11 +255,15 @@ static void bcmbca_pmb_stop(void *data)
 static int bcmbca_pmb_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
+	const struct bcmbca_pmb_data *data;
 	struct bcmbca_pmb *pmb;
 	struct regmap *regmap;
 	struct resource *res;
 	int ret;
 
+	data = device_get_match_data(dev);
+	if (!data)
+		return -ENODEV;
 	pmb = devm_kzalloc(dev, sizeof(*pmb), GFP_KERNEL);
 	if (!pmb)
 		return -ENOMEM;
@@ -263,8 +294,8 @@ static int bcmbca_pmb_probe(struct platform_device *pdev)
 	if (IS_ERR(regmap))
 		return dev_err_probe(dev, PTR_ERR(regmap), "failed to register PMB regmap\n");
 
-	ret = devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, bcm6846_pmb_cells,
-				   ARRAY_SIZE(bcm6846_pmb_cells), NULL, 0, NULL);
+	ret = devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, data->cells,
+				   data->num_cells, NULL, 0, NULL);
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to register PMB functions\n");
 
@@ -272,7 +303,8 @@ static int bcmbca_pmb_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id bcmbca_pmb_match[] = {
-	{ .compatible = "brcm,bcm6846-pmb" },
+	{ .compatible = "brcm,bcm47622-pmb", .data = &bcm47622_pmb_data },
+	{ .compatible = "brcm,bcm6846-pmb", .data = &bcm6846_pmb_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, bcmbca_pmb_match);
-- 
2.53.0

