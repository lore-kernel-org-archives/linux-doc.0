Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097675;
	b=POvv5o54lXLeH5c2peZi0TmgAnjPYc1nond82J6bE1TvIOPjjhwQdGkbzf0buzZyfc0c
	 qsngSDw3oAFcrneTs8tyRp4Huys7f8P1glMksBAXbIO575ywjR+p9FEKiHWwHWvMdC0NC
	 v30LX39XRbFNSuCy/1dLEVQWcX6ebZgVpD9jOpV6qPHL4rIDibYFy4oWK/VHbx3LrqNIQ
	 GI2uwCb/qG6ECBYPu+SG9j/JH8do4ksOkXzvWnhQpxTCtzf5NIgoNvRx0MbqIWQST+Qa8
	 DmxaqgYONOCydAuQgqO5W7jIBt/Vg9Th6xb2r0OeAix81GW9+PeS9zklFTqPwKqz9OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+UZF+WmBOfEtkBAaU1zGJecDzJhlcsATv8XmGzX3x1k=;
	b=4ZXGP9TxFwxpmxWQaDzBF0KDpJ5UGmCa/CZzd57XWsjJDhzTxSJvT/ArL0TibUF387Om
	 31JQbSI/n2Wy2sQt1hHzqAmO9M6jPs4YXPWGL3jMwpHhhdR0P49CzZvTHfguKqL3GLU8w
	 z8ds1wyWJ0aE5qw+nd8Rsl4MT3dpccmhVWTGsjcceaNKi8yogaiztoPvT0Uahx6NtKXSf
	 kQMvfJDRO9pIlHBcnYeFiaSO8ATmP2nFRmNEMTfhgTr+LuqDRF2eoNEIxkRWqEsrzsDph
	 sFoBoCZ2JYO5nRBqbF1Gw7PrWn+XdQ9M2NNCIYnBPx8doSOpUS7FGTs/EvIx6QzYxbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gjU2zoeU;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E655606A339
	for <linux-doc@vger.kernel.org>; Thu, 24 Dec 2026 07:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E655606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gjU2zoeU
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38adbe81e8dso3302074eec.1
        for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 23:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097674; x=1798702474; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+UZF+WmBOfEtkBAaU1zGJecDzJhlcsATv8XmGzX3x1k=;
        b=gjU2zoeU+/v1hghCNEyH+IYlnfxDv0fnZ0QrTPDz/zMJcgsiytriaxRbMwIOrh2NiJ
         9cNju8h8zGSIn8r0VTWm1BQcl/EYp2Z5hKS212Ii6oyC0/oB7XMYj/6o8Adnodrn8KF6
         pRU46EzYNFgcuiTNIr+nTGnGhdUYG3SI04vY6owdwMs8fXVuCfzT8yjXVUvFLHnqX6dk
         yZYYOCwTY+h3FF7zxVCzu8kt7OWF7UZSxnSYciUMi4w72Xaq+LdQ6oErNyV4fV52FI4Z
         MJA+8TGXGLFZ91hdyQPdfQ6MlV430hdCAO8hKZs+lsx3YH6oyKAfMeH6veK+z/+KVf+h
         vymQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097674; x=1798702474;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+UZF+WmBOfEtkBAaU1zGJecDzJhlcsATv8XmGzX3x1k=;
        b=CLg2zqKoSMwHNfAqT5xDoeMOI5yU1AAM7dkAfkeo3OQ3JhO+NZLbxxVTBon3gf/kw7
         rzPPxH4Olmy+XXyspNm0Ush96h7hEStBYSWXWJveR2Iyo+ki+EJcS4gNcFAIhzkUAxr0
         rV+MsaaxPz0j6vcb0McuPeqZxyZOMh98verexsjI6PIbtYiSD8s/bWHkeYVFJkjdfuAu
         WJZy/nGyHdz3X6PuX3PTkWl6ha1QDgmXnZD3qZJ0ubglg+cdMXgiAaPWoUOZDEPtWvZC
         Pc2e9YwLR+p/UWnPcxYBhFHyDxWbcK5L7RcVtvzbgEwDu0NbliDMa10ZIW2ElrxAF7wV
         vVZQ==
X-Forwarded-Encrypted: i=1; AL+hErF8ZYmYh60X6IBmfsa6N+GaqxgnO/eE7VDprs8jDpIhzhDcNdCMxb0Rguyi492oqb3Vxr/CfZKpri0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxV6985RIk9D2v3JHxhtTgBvxMMmR782xtg9yf4UN8HwBT5dnB
	rpaXyWWxppuiyTp5cwfUnYirKaxLd/lx8cDHDIrhMmx0pwP1fd58/tMX
X-Gm-Gg: AZFdTZf2+hMPbPoh87stqV7oMDHVHsBQJC+Thy8tRxVw2fXmWOZQNgcbImItyUYXQ7J
	1RnP5SS8e746awoemwRdfhST2ZhvaLOObwhpvtdPeGoZXfWgOF/uSTyaoeY0dlbYq3XGN+pdS9h
	Y7SJmFw2TamwO1jfYrL+4h76k8KWairN20ucuxAAaqPqeeByPJaWEVWo5ptgKliT0IxUqyKicbH
	wVOroZb/sdNichdoIMyuPCxU4xKOES9c4i0GYgvXFnF7/DMjEhpavGdoksccAu+tlaNEHNBMd1V
	9j24Z+altX2Cd9C14qGz6giEhYGxc4AAv/feCcrQJS3wUSrvNJAgyitWDhbfy22o+saXCo3WJxb
	72JnjA9NRuA00M3P6GmtmYeLXq6odaRgBa8gUbxuW+YzpDibapUYqi1ymB4rIaStQva2uQZeFPc
	y3sTF5SMTZpgk/spL+TZYlDsuo9+RBGRLhy2Tx29kN1T35KnyfbswNTGNDd63ox9Vn16JJjlUki
	OLlB+EWrNHQteUFf5QykKkywhLQvxfo7NZtvtUlUdx2+nEIfbpnWSuWxD9+lRRNwT4g4+p0/mCI
	4xhZLw91SouJJwmpfjF8ZQxGQQbZ8Y4TYjuKfVWdPxdxux934/pqPpbK6iQoUbUxod9aWtwS8Qk
	fHRFpWVdgPXgZ3e/ZNitTB4wyUU2DoXd8lTB18Vjozh2qxM1VhxsisG2zP5ogIpqJTg==
X-Received: by 2002:a05:7300:6902:b0:38a:4b1b:1b3 with SMTP id 5a478bee46e88-38b278334a5mr11652477eec.20.1798097673576;
        Wed, 23 Dec 2026 23:34:33 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.34.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:34:33 -0800 (PST)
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
Subject: [PATCH 6/7] hwmon: (bcm_pmb_pvtmon) Add BCM47622 support
Date: Thu, 24 Dec 2026 15:32:58 +0800
Message-ID: <20261224073316.285601-7-hjf3108@gmail.com>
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

Move the bus and device numbers to match data and
add BCM47622 specific data.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 Documentation/hwmon/bcm_pmb_pvtmon.rst |  8 ++-
 drivers/hwmon/Kconfig                  |  6 +--
 drivers/hwmon/bcm_pmb_pvtmon.c         | 73 +++++++++++++++++++-------
 3 files changed, 63 insertions(+), 24 deletions(-)

diff --git a/Documentation/hwmon/bcm_pmb_pvtmon.rst b/Documentation/hwmon/bcm_pmb_pvtmon.rst
index 8d2412daeed1..1d4bd9175f78 100644
--- a/Documentation/hwmon/bcm_pmb_pvtmon.rst
+++ b/Documentation/hwmon/bcm_pmb_pvtmon.rst
@@ -9,6 +9,10 @@ Supported chips:
 
     Access: Power Management Bus (PMB), bus 1, device 6
 
+  * Broadcom BCM47622 (BCM6755) PVTMON
+
+    Access: Power Management Bus (PMB), bus 0, device 2
+
 Author: Linus Walleij <linusw@kernel.org>
 
 Description
@@ -26,8 +30,8 @@ Sysfs attributes
 ----------------
 
 All attributes are read-only. Temperature is reported in millidegrees
-Celsius and voltages in millivolts, using the BCM6846 vendor conversion
-formulas and input-divider ratios.
+Celsius and voltages in millivolts, using the vendor conversion formulas
+and input-divider ratios, which BCM6846 and BCM47622 share.
 
 ================ ================================
 Attribute        Description
diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index 5e42c3dc70f1..94465a8ad47f 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -346,9 +346,9 @@ config SENSORS_BCM_PMB_PVTMON
 	default MFD_BCMBCA_PMB
 	help
 	  Enable temperature and voltage monitoring through the
-	  Power Management Bus on Broadcom BCM6846. With THERMAL_OF enabled, the
-	  temperature channel also supplies the thermal zones described in
-	  the device tree.
+	  Power Management Bus on Broadcom BCM6846 and BCM47622. With
+	  THERMAL_OF enabled, the temperature channel also supplies the thermal
+	  zones described in the device tree.
 
 	  This driver can also be built as a module called bcm_pmb_pvtmon.
 
diff --git a/drivers/hwmon/bcm_pmb_pvtmon.c b/drivers/hwmon/bcm_pmb_pvtmon.c
index 3c58e0be3251..0b7b9ed74162 100644
--- a/drivers/hwmon/bcm_pmb_pvtmon.c
+++ b/drivers/hwmon/bcm_pmb_pvtmon.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /*
- * Broadcom BCM6846 process, voltage and temperature monitor (PVTMON).
+ * Broadcom BCMBCA process, voltage and temperature monitor (PVTMON).
  */
 
 #include <linux/bitfield.h>
@@ -9,12 +9,10 @@
 #include <linux/mfd/bcmbca-pmb.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/reset.h>
 
-#define PVTMON_BUS		1
-#define PVTMON_DEVICE		6
-
 /* PMB register offsets are in 32-bit words. */
 #define PVTMON_CONFIG		17
 #define PVTMON_RESET_N		BIT(0)
@@ -31,7 +29,7 @@
 #define PVTMON_SAMPLES		GENMASK(26, 24)
 #define PVTMON_CHANNEL_ENABLE	BIT(31)
 
-/* BCM6846 voltage channel labels and input-divider ratios. */
+/* BCM6846/BCM47622 voltage channel labels and input-divider ratios. */
 static const struct {
 	const char *label;
 	unsigned int divisor;
@@ -45,10 +43,28 @@ static const struct {
 	{ "Vtest", 10 },
 };
 
-static int bcm_pmb_pvtmon_init(struct regmap *regmap,
+struct bcm_pmb_pvtmon_data {
+	const char *name;
+	u8 bus;
+	u8 device;
+};
+
+struct bcm_pmb_pvtmon {
+	struct regmap *regmap;
+	const struct bcm_pmb_pvtmon_data *data;
+};
+
+static unsigned int bcm_pmb_pvtmon_reg(const struct bcm_pmb_pvtmon *pvt,
+				       unsigned int offset)
+{
+	return BCMBCA_PMB_REG(pvt->data->bus, pvt->data->device, offset);
+}
+
+static int bcm_pmb_pvtmon_init(struct bcm_pmb_pvtmon *pvt,
 			       struct reset_control *reset)
 {
-	unsigned int reg = BCMBCA_PMB_REG(PVTMON_BUS, PVTMON_DEVICE, PVTMON_CONFIG);
+	struct regmap *regmap = pvt->regmap;
+	unsigned int reg = bcm_pmb_pvtmon_reg(pvt, PVTMON_CONFIG);
 	u32 config, acq, channel;
 	unsigned int i;
 	int ret;
@@ -67,13 +83,12 @@ static int bcm_pmb_pvtmon_init(struct regmap *regmap,
 			return ret;
 	}
 
-	ret = regmap_read(regmap, BCMBCA_PMB_REG(PVTMON_BUS, PVTMON_DEVICE,
-						 PVTMON_ACQ_CONFIG), &acq);
+	ret = regmap_read(regmap, bcm_pmb_pvtmon_reg(pvt, PVTMON_ACQ_CONFIG), &acq);
 	if (ret)
 		return ret;
 
 	for (i = 0; i < PVTMON_NUM_CHANNELS; i++) {
-		reg = BCMBCA_PMB_REG(PVTMON_BUS, PVTMON_DEVICE, PVTMON_CHANNEL_BASE + i);
+		reg = bcm_pmb_pvtmon_reg(pvt, PVTMON_CHANNEL_BASE + i);
 		ret = regmap_read(regmap, reg, &channel);
 		if (ret)
 			return ret;
@@ -90,8 +105,7 @@ static int bcm_pmb_pvtmon_init(struct regmap *regmap,
 
 	if (!(acq & PVTMON_ACCUM_ENABLE))
 		return regmap_update_bits(regmap,
-					  BCMBCA_PMB_REG(PVTMON_BUS, PVTMON_DEVICE,
-							 PVTMON_ACQ_CONFIG),
+					  bcm_pmb_pvtmon_reg(pvt, PVTMON_ACQ_CONFIG),
 					  PVTMON_SKIP_LENGTH | PVTMON_ACCUM_ENABLE,
 					  PVTMON_ACCUM_ENABLE | FIELD_PREP(PVTMON_SKIP_LENGTH, 8));
 
@@ -101,7 +115,7 @@ static int bcm_pmb_pvtmon_init(struct regmap *regmap,
 static int bcm_pmb_pvtmon_read(struct device *dev, enum hwmon_sensor_types type,
 			       u32 attr, int channel, long *val)
 {
-	struct regmap *map = dev_get_drvdata(dev);
+	struct bcm_pmb_pvtmon *pvt = dev_get_drvdata(dev);
 	unsigned int index;
 	u32 value;
 	int ret;
@@ -122,9 +136,8 @@ static int bcm_pmb_pvtmon_read(struct device *dev, enum hwmon_sensor_types type,
 	}
 
 	/* Release the PMB between samples so other clients can make progress. */
-	ret = regmap_read_poll_timeout(map,
-				       BCMBCA_PMB_REG(PVTMON_BUS, PVTMON_DEVICE,
-						      PVTMON_CHANNEL_BASE + index),
+	ret = regmap_read_poll_timeout(pvt->regmap,
+				       bcm_pmb_pvtmon_reg(pvt, PVTMON_CHANNEL_BASE + index),
 				       value, value & PVTMON_VALID, 1000, 100000);
 	if (ret)
 		return ret;
@@ -182,6 +195,7 @@ static int bcm_pmb_pvtmon_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct regmap *regmap = dev_get_regmap(dev->parent, NULL);
+	struct bcm_pmb_pvtmon *pvt;
 	struct device *hwmon;
 	struct reset_control *reset;
 	struct clk *clk;
@@ -190,6 +204,14 @@ static int bcm_pmb_pvtmon_probe(struct platform_device *pdev)
 	if (!regmap)
 		return -ENODEV;
 
+	pvt = devm_kzalloc(dev, sizeof(*pvt), GFP_KERNEL);
+	if (!pvt)
+		return -ENOMEM;
+	pvt->regmap = regmap;
+	pvt->data = device_get_match_data(dev);
+	if (!pvt->data)
+		return -ENODEV;
+
 	reset = devm_reset_control_get_exclusive(dev, NULL);
 	if (IS_ERR(reset))
 		return dev_err_probe(dev, PTR_ERR(reset), "failed to get PVTMON reset\n");
@@ -198,11 +220,11 @@ static int bcm_pmb_pvtmon_probe(struct platform_device *pdev)
 	if (IS_ERR(clk))
 		return dev_err_probe(dev, PTR_ERR(clk), "failed to enable PVTMON clock\n");
 
-	ret = bcm_pmb_pvtmon_init(regmap, reset);
+	ret = bcm_pmb_pvtmon_init(pvt, reset);
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to initialize PVTMON\n");
 
-	hwmon = devm_hwmon_device_register_with_info(dev, "bcm6846_pvtmon", regmap,
+	hwmon = devm_hwmon_device_register_with_info(dev, pvt->data->name, pvt,
 						     &bcm_pmb_pvtmon_chip_info, NULL);
 	if (IS_ERR(hwmon))
 		return dev_err_probe(dev, PTR_ERR(hwmon), "failed to register hwmon device\n");
@@ -211,8 +233,21 @@ static int bcm_pmb_pvtmon_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static const struct bcm_pmb_pvtmon_data bcm47622_pvtmon_data = {
+	.name = "bcm47622_pvtmon",
+	.bus = 0,
+	.device = 2,
+};
+
+static const struct bcm_pmb_pvtmon_data bcm6846_pvtmon_data = {
+	.name = "bcm6846_pvtmon",
+	.bus = 1,
+	.device = 6,
+};
+
 static const struct of_device_id bcm_pmb_pvtmon_of_match[] = {
-	{ .compatible = "brcm,bcm6846-pmb-pvtmon" },
+	{ .compatible = "brcm,bcm47622-pmb-pvtmon", .data = &bcm47622_pvtmon_data },
+	{ .compatible = "brcm,bcm6846-pmb-pvtmon", .data = &bcm6846_pvtmon_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, bcm_pmb_pvtmon_of_match);
-- 
2.53.0

