Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097665;
	b=buopXghUpCZ/z8chWx2ARhGeupIhtJTFVpvWKAXtiQ7tltFJeeoeDstCzMZ/J+ZaRjE3
	 mBXU4hPa7QLEFpU6gZD/3pmt3LvDaCz6iRXnx/m9/B5lRWFql7LvUl3TOs8zojVkmkZpA
	 ZiZtA2g6bFfgudoofUdMld9tdRbluqKofIs0wCO2UUEtjPMRxjHfrbWvD8b5y+1KPVye/
	 yCoA4Ip+OXkme6i2oDlaSoI2zoqa7HlngcEZ/UeaY+011p2CQTK/iNG+R/UgxURjj4VbK
	 eovROw25QgRQGHnPY0TdENSbaYmYvUzTvr4GUrSAX7oc/GR9FdgOlo/6lvqRs93eFaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WdmGScKFuQWTAqCn8FlrDc3LyweWYhZ4R1uscvLEMlI=;
	b=RuCLvNTOmWyA4U7NOrGb0nVS+zAZ6GxOBNS2OwnFk2XGdUgN4FEDIKjy0bK/N0YpFoyC
	 9qxGrJUwz9xjai+LH8bFdtkE8GVk9je5R+t6Ks2w0e+/mcm+J0x04pAPNKes0qTTGwNK9
	 8qVgnK88AieVc+AnYXCVc2SNaK+uTDnkE/7TEEeLANJ7XJ5C5qFyzDs1Z2M2hEgy7ByZy
	 CnMvZuLTYFbHDUi+XNmvDBzZg3j7RrDtHzbNynW6OigVa13WKgqJRsGPSTVHtl4r5onHt
	 gyDUavc2LWaV9sNbYdEwybPbj+b5Cu9wDWYAXBNYwMmRgJTvjO5LwXeAfEuEeW013hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a8+Vl93W;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C02606A320
	for <linux-doc@vger.kernel.org>; Thu, 24 Dec 2026 07:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15C02606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a8+Vl93W
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a2a394335so3595079eec.1
        for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 23:34:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097664; x=1798702464; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WdmGScKFuQWTAqCn8FlrDc3LyweWYhZ4R1uscvLEMlI=;
        b=a8+Vl93Wi5kJzqVZDut0Xwdk6gbLasnY0YWhT3jwXmEA29TOn0WTMSo8+hj93AV+C9
         y7AnvDaXiGfRrmdURppSeJYo+wQ6e+HUhbfdfs/Lb3MOiO0LyDwLABQjr4wk226EkFNY
         ydaAGZuTTyOIjrkXOVE+D9sNIC9RrOdPYFbREjxO73B5WgEkdwrPSMPOI6n1Ws26iSBE
         HN199u/Ox9beHzF62ogHP8/Bc9/7cRlQLFWTIXrDJKU6b4Z9w0ooAmp5Vf8LibelyBTC
         u5YIcHr0U5kB0mvSuGxne6CgbmW1n1RDCo+MDpjBb15hOo/DYyJZEUNfpxxusFed3d/w
         EQmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097664; x=1798702464;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WdmGScKFuQWTAqCn8FlrDc3LyweWYhZ4R1uscvLEMlI=;
        b=0adfRCmbDEoKLkZAxoNnMXZihCh23D6KqEg9QCfTb+gLeBlu/7F+ojJp54bwkjjG8e
         cHOEOhwfAE37WmxR9PXYu3Gqd+L2dMXbGsBPLgnV1bPn1JyfyqwFXxghdo2ut9pmePLD
         5n0GRFeY8jMupE8qla0PXUX75I1MOUHEiVbAWNzS+a1lHiphRrJAt9aOvK7SDHQnO76I
         0/+2cAdxOAFpGCQK3NkeBuGda1cIUVzGuk5iAoBLu2iIfFRBxi3LWpBvIUN5HahFFgx2
         y/PsXeyElhB4M+C/ZTbrxwEARLJGpddqePqeeso+kttqvmkU2VuyzXIZYgRJkU0M/bix
         18JQ==
X-Forwarded-Encrypted: i=1; AL+hErHioLJzXHiE/SWCg8cbiCWRzWHmXgHV/L+VqSzsZXdc72/cmgOcOwEj8EhU/WPt3iiYMlIIp/cSDQ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPAT6g37kY+Pzlv/bGrE41y5RnWnnDu4MbfheVtbqXrhtLhl91
	vRx3lG/YTWASU6wwPlwgVtvsuYeyNxTQqdlU6RNw4gz9zfBbvGZxR52h
X-Gm-Gg: AZFdTZdA0xgUiZz4rokehdf118PkZYa/UpdBrDrTJID0qt7FrWZHmGswVNgEu6eJdRi
	g1MhmtN7cR3BEX43J+KiwhpjxfEHiyQihQHjlHzI2ek7ZoM71c3vuwSjcSPTyMIbgh46ehg0iIq
	wk9WA4A7QSE4GHi+JpgyIuLKrWv9CZoWmj2kEK9Lc5jNRP8/NvwwHCiceyHLgwuaN8ZF4ID36YK
	sdB4d8/b1PwapD9JGYlkLctdDWouSrAJwkWnKhCnALBls0nHxoWF9HHrKyXlnRoQrcuXEjg1F09
	O1DW6+c4/0RVf3cg5TJRP7izq4oXjpDe6sGJFDlVQU/iqcW+CmnCbRHtpcibHl7siisRpGrbqZN
	zaHSZKy1q25J32eOIJ5i789sXWKfnUvYw2S9Z2TMQRjKKGqN6HtgwuQAeWkN8b0gFOrHCSq9O5L
	wchHTTN5y5gsIxHS8/r9Mp0W3yBz9sBX6LDOwMcPrVveE9Au3wZZ2rpFvcA+SxR161qJIRseQFN
	sDSM+owtNy/Btfj1ojh5IH0bRww3tMutJcErns/RUP2iTOupHl+S9rQjXjQA/WHiO/ne6UBuyFX
	+FCjLxv4qceWK00GByGyX6mk1QUQl8Vpzfjbm1sIKyIxVd252v9z/Ki+naTjp/ZijsTqAf04WL1
	XY4c8bsxCr5yQLMHkKceX+LG8zQn8JasrBGyzUxjZyxBbKqmgAVnU1AOD05T5Iyr73w==
X-Received: by 2002:a05:7300:372c:b0:38d:74:dbb6 with SMTP id 5a478bee46e88-38d0074de74mr10437085eec.20.1798097664126;
        Wed, 23 Dec 2026 23:34:24 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.34.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:34:23 -0800 (PST)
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
Subject: [PATCH 5/7] clk: bcm: bcmbca-pmb: Add BCM47622 support
Date: Thu, 24 Dec 2026 15:32:57 +0800
Message-ID: <20261224073316.285601-6-hjf3108@gmail.com>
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

Move the clock table to match data and add BCM47622 specific data.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/clk/bcm/Kconfig          |  3 ++-
 drivers/clk/bcm/clk-bcmbca-pmb.c | 37 +++++++++++++++++++++++++++-----
 2 files changed, 34 insertions(+), 6 deletions(-)

diff --git a/drivers/clk/bcm/Kconfig b/drivers/clk/bcm/Kconfig
index 58f815383886..5c432701a303 100644
--- a/drivers/clk/bcm/Kconfig
+++ b/drivers/clk/bcm/Kconfig
@@ -7,7 +7,8 @@ config CLK_BCMBCA_PMB
 	default MFD_BCMBCA_PMB
 	help
 	  Provide BCM6846 PLL output, Runner, crystal, PVTMON and block-zone
-	  clocks through the Power Management Bus.
+	  clocks, and the BCM47622 PVTMON clock, through the Power Management
+	  Bus.
 
 	  The module will be called clk-bcmbca-pmb.
 
diff --git a/drivers/clk/bcm/clk-bcmbca-pmb.c b/drivers/clk/bcm/clk-bcmbca-pmb.c
index fcee63e2ffc6..f82f0b2519e0 100644
--- a/drivers/clk/bcm/clk-bcmbca-pmb.c
+++ b/drivers/clk/bcm/clk-bcmbca-pmb.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /*
- * Broadcom BCM6846 Power Management Bus (PMB) clocks.
+ * Broadcom BCMBCA Power Management Bus (PMB) clocks.
  *
  * PMB transactions sleep, so gating uses the prepare callbacks. Firmware
  * also uses these clocks: leave prepared clocks running and retain PLL
@@ -13,8 +13,10 @@
 #include <linux/mfd/bcmbca-pmb.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 
+#include <dt-bindings/clock/brcm,bcm47622-pmb.h>
 #include <dt-bindings/clock/brcm,bcm6846-pmb.h>
 
 /* PMB register offsets are in 32-bit words. */
@@ -64,6 +66,11 @@ struct bcmbca_pmb_clock_desc {
 	const struct bcmbca_pmb_pll_layout *pll;
 };
 
+struct bcmbca_pmb_clock_data {
+	const struct bcmbca_pmb_clock_desc *descs;
+	unsigned int num_descs;
+};
+
 struct bcmbca_pmb_clock {
 	struct clk_hw hw;
 	struct device *dev;
@@ -299,10 +306,25 @@ static const struct bcmbca_pmb_clock_desc bcm6846_clocks[] = {
 	PMB_GATE(BCM6846_CLK_BIU, "biu", PMB_ZONE, 1, 39, 16),
 };
 
+static const struct bcmbca_pmb_clock_data bcm6846_clock_data = {
+	.descs = bcm6846_clocks,
+	.num_descs = ARRAY_SIZE(bcm6846_clocks),
+};
+
+static const struct bcmbca_pmb_clock_desc bcm47622_clocks[] = {
+	PMB_GATE(BCM47622_CLK_PVTMON, "pvtmon", PMB_PVTMON, 0, 2, PVTMON_CONFIG),
+};
+
+static const struct bcmbca_pmb_clock_data bcm47622_clock_data = {
+	.descs = bcm47622_clocks,
+	.num_descs = ARRAY_SIZE(bcm47622_clocks),
+};
+
 static int bcmbca_pmb_clock_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct regmap *regmap = dev_get_regmap(dev->parent, NULL);
+	const struct bcmbca_pmb_clock_data *variant;
 	struct clk_hw_onecell_data *data;
 	struct bcmbca_pmb_clock *clocks;
 	unsigned int i;
@@ -310,18 +332,21 @@ static int bcmbca_pmb_clock_probe(struct platform_device *pdev)
 
 	if (!regmap)
 		return -ENODEV;
+	variant = device_get_match_data(dev);
+	if (!variant)
+		return -ENODEV;
 
-	data = devm_kzalloc(dev, struct_size(data, hws, ARRAY_SIZE(bcm6846_clocks)),
+	data = devm_kzalloc(dev, struct_size(data, hws, variant->num_descs),
 			    GFP_KERNEL);
 	if (!data)
 		return -ENOMEM;
-	data->num = ARRAY_SIZE(bcm6846_clocks);
+	data->num = variant->num_descs;
 	clocks = devm_kcalloc(dev, data->num, sizeof(*clocks), GFP_KERNEL);
 	if (!clocks)
 		return -ENOMEM;
 
 	for (i = 0; i < data->num; i++) {
-		const struct bcmbca_pmb_clock_desc *desc = &bcm6846_clocks[i];
+		const struct bcmbca_pmb_clock_desc *desc = &variant->descs[i];
 		struct clk_parent_data parent = {};
 		struct clk_init_data init = {
 			.ops = &bcmbca_pmb_clock_ops,
@@ -330,6 +355,7 @@ static int bcmbca_pmb_clock_probe(struct platform_device *pdev)
 		init.name = devm_kasprintf(dev, GFP_KERNEL, "%s-%s", dev_name(dev), desc->name);
 		if (!init.name)
 			return -ENOMEM;
+		/* Only BCM6846 has a Runner clock. */
 		if (desc->type == PMB_RUNNER) {
 			struct clk_hw *parent_hw = data->hws[BCM6846_CLK_RDPPLL_CH1];
 
@@ -362,7 +388,8 @@ static int bcmbca_pmb_clock_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id bcmbca_pmb_clock_match[] = {
-	{ .compatible = "brcm,bcm6846-pmb-clock" },
+	{ .compatible = "brcm,bcm47622-pmb-clock", .data = &bcm47622_clock_data },
+	{ .compatible = "brcm,bcm6846-pmb-clock", .data = &bcm6846_clock_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, bcmbca_pmb_clock_match);
-- 
2.53.0

