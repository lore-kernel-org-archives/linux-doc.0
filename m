Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020593;
	b=qqCfdZN8xaujF87eNm1fu/sEOvdcRlmn63ItpJuKT5d5TdqkjnSq79v9nJkh6KVzfodo
	 V6rCAjTVpR1/WBVH5KgF7D6ElrC6E9s7ci7eYGFFX2BM66ya7Lx9VqkhjPAHIaX/iHkak
	 2PCwpYWD0/lrZkGuBW9ITA/JFleMzASAnnHpdykSshICk59WY5d5qFjrbylNaZG9LTSC2
	 ea6pUOa1c8aduI7zXoaBQ0Gkajqxw9CIz2aHdhVnpN3Nwuj2FqaJ2mRCLdwyFWknUyJCo
	 7sWIjFzfjsz1GGJYnW4nr55ePvn92gH/L1R4ZzyCg7C3kVOjLfJcPpMTnvt0CJtF6dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v73lnBxXLvBxSu7XkVP0pFYU3Balrjs//m2fQ2pstrU=;
	b=KFcrvfdM7tOc6+0+3eUGAg9ixdHRcCFZLtd8PHh699glez61TwAwkq3d1UJ2GJ/x9toX
	 6fa0HYADjPckFmHrxqWEy1s1A21/djMTqldEsuQB9Da3wy87XGZnxyF4fU7se8XztKFQV
	 bGO4BzVfKnTOL5EaPUrgwmhrXYDnzuJxtftbLlGIG04mSuWM+/OuZld/S52rHCHC3pzUO
	 VxvK6yqdxZLtguuAgOMvk3LO7dSa2r4FJZBs56bCJ3cm+tEYyJ8PhHSQsyNJAOYsiRLcd
	 zbBrqEr1Q8m7CL7xWZtjKqXpBejpKVrM3O0kkbeBZoWe+f6723/kq+5bRpqy00QgtHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qlo+drKt;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAAD5606A684
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 06:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAAD5606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qlo+drKt
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cde5a7d7849so4322552a12.0
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 22:36:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796020592; x=1796625392; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v73lnBxXLvBxSu7XkVP0pFYU3Balrjs//m2fQ2pstrU=;
        b=qlo+drKtWPQ/Un9EMwzXiRESzjY00U/3bBge2DR8mGTvaluhqQuZd3rKzAjX5rzQv1
         fo25WnLCHSWf62RB9bfDN+NlsC1O3CVOYfscYBWER7amg50U6fKoGcDdK9JMHnH+z6On
         tJUhxS92QGbeotxSkHxPDCWUvRD1ipCj5PNbb1UvIkfObCTvgAYyx5gkirefyAQNtAbR
         Tzsyzs4K6R9lsN2KwYb7kCpsKzaQDhhELvsgH0J+X9Dm/4uycdJ99haTz4QdWj7eyQjx
         RH24Vk6tleFC3lW/KLAFpbmA70IwTb8GSBn1dR4Os1sWztlXWcCGfECkgOnk7+mROhBQ
         i3oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020592; x=1796625392;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v73lnBxXLvBxSu7XkVP0pFYU3Balrjs//m2fQ2pstrU=;
        b=1dSHIjMzLYGAEE6cNVj0fROs/fq0LCV6oFHluhePqkRK9B9fPbCqKHuo5VeKd2VDhp
         g3U/oDfUVH2zXSG/yPwDOApatcaKkEpfc/a8MDev73/4MRuDGqInEqrwds/5yfDjYzEM
         9OCQR3VZcNfc0MAVwQR0DK5djpRh06Ho8r9UOIc8Wa4CtUNBo540746cvQDq5tSPPq9J
         Rwjibtw0yAA2xsH8jveLFUHxvVI56LP6IQnclVJh6OzlsuBo/cLBtSM692YInEvYqZ2J
         cvC3hdv9E8GPQY8Nw9LfhG5FZ7Pv+IDYojLtW/6V0yrvJkEC8DQ8kKNVkCvaMIspw/C3
         E12A==
X-Gm-Message-State: APuU4Z/rVIoUq5drrZViEWWcge/QAmb4BmM6q9lqN92iaXUVePm74QUn
	BNR57vAwTfMG0nnI9vvQevu3AadQMGO+Alr7XMdriXVccEbgm13XkKgK
X-Gm-Gg: AZFdTZdH9K+v1DwsQC32gME9TsLqXflEkXn6ooN/oAiwK29mYUiIuoobZhpoI/sKyaK
	GcFyd8MowkmIgpGNfUg5IKHNdXy5OeCwenXU27liyTYmsznYb2HP98i1cikgojFzLNqGi2KqwCA
	zlVHZS8B2LgXx+Px+dpIzct3eg7IIaWuAVtaJl8uYL3VMW+OTSWDw3rBBkC1AcruPrnLxl2b+HI
	d3p93LiL5E+ZZWugYIag8TruDmzJn/SpTgm1qgl37f2Yp6T5REo1a1/9HN/hb4OLyE/Tdu+tKEW
	HHnz1rGQtp0/Bv6X7/hIbutC8LZOC8LWAtBWy05eI9UQHRyAVCMSMfZ2lwC7PvDpPt1Sp7va7p9
	Xm0uC27THhW9MHuwxtMEH6yxrHrhQV7O/keIpP1XsFJsix/d7DXek9gbcg/slpF4O9SEFLpBtV5
	M4wk/BSVp9E7Ikl4vlSGdBnbnKdFX3KLYEIvxos/cTnMAHwawXJM3CAdkYzGdg3+gMqx4X5vp6Q
	hPAkjqXDwO4AlkP2V7wgQP71BYuU6ZfzU9ih3gB2tSeqR+cJF99lyWtOryZPTG3N7tPp7UVnEA7
	qrS33mmPdLneL7pRxGD3NaiLJD7GxpOpafhPoiIGQwP/qFof
X-Received: by 2002:a05:6300:2201:b0:3eb:b9e1:4341 with SMTP id adf61e73a8af0-4014ed57644mr34522094637.67.1796020591936;
        Sun, 29 Nov 2026 22:36:31 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077fe3fsm17596096b3a.4.2026.11.29.22.36.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:36:31 -0800 (PST)
From: Inochi Amaoto <inochiama@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Aksh Garg <a-garg7@ti.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Vladimir Oltean <olteanv@gmail.com>,
	Rhys Tumelty <rhys@tumelty.co.uk>,
	Inochi Amaoto <inochiama@gmail.com>,
	Qiang Yu <qiang.yu@oss.qualcomm.com>,
	Manikandan K Pillai <mpillai@cadence.com>,
	"vladimir.oltean@nxp.com" <vladimir.oltean@nxp.com>,
	Hans Zhang <18255117159@163.com>,
	Yao Zi <me@ziyao.cc>
Cc: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-ide@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pci@vger.kernel.org,
	linux-phy@lists.infradead.org,
	Yixun Lan <dlan@gentoo.org>,
	Longbin Li <looong.bin@gmail.com>
Subject: [PATCH v6 1/8] phy: core: Add common helper to add phy phandle device link
Date: Mon, 30 Nov 2026 14:36:00 +0800
Message-ID: <20261130063607.294823-2-inochiama@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130063607.294823-1-inochiama@gmail.com>
References: <20261130063607.294823-1-inochiama@gmail.com>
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

It is very common for adding a device link for phy phandle
for device managed phy helper functions. So add a common
helper for future reuse.

Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
 drivers/phy/phy-core.c | 46 ++++++++++++++++++++++++------------------
 1 file changed, 26 insertions(+), 20 deletions(-)

diff --git a/drivers/phy/phy-core.c b/drivers/phy/phy-core.c
index 597e6b234f5e..b7550ca37e66 100644
--- a/drivers/phy/phy-core.c
+++ b/drivers/phy/phy-core.c
@@ -606,6 +606,27 @@ int phy_validate(struct phy *phy, enum phy_mode mode, int submode,
 }
 EXPORT_SYMBOL_GPL(phy_validate);
 
+/**
+ * phy_add_device_link() - Associate the phy with the device
+ * @dev: the device consuming the PHY
+ * @phy: the PHY supplied to @dev
+ *
+ * Add a device link with @dev as the consumer and @phy as the
+ * PHY supplier.
+ */
+static void phy_add_device_link(struct device *dev, struct phy *phy)
+{
+	struct device_link *link;
+
+	if (!phy)
+		return;
+
+	link = device_link_add(dev, &phy->dev, DL_FLAG_STATELESS);
+	if (!link)
+		dev_dbg(dev, "failed to create device link to %s\n",
+			dev_name(phy->dev.parent));
+}
+
 /**
  * _of_phy_get_with_args() - lookup and obtain a reference to a phy by of_phandle_args
  * @args: of_phandle_args to the phy
@@ -805,7 +826,6 @@ struct phy *phy_get(struct device *dev, const char *string)
 {
 	int index = 0;
 	struct phy *phy;
-	struct device_link *link;
 
 	mutex_lock(&phy_provider_mutex);
 	if (dev->of_node) {
@@ -833,10 +853,7 @@ struct phy *phy_get(struct device *dev, const char *string)
 
 	get_device(&phy->dev);
 
-	link = device_link_add(dev, &phy->dev, DL_FLAG_STATELESS);
-	if (!link)
-		dev_dbg(dev, "failed to create device link to %s\n",
-			dev_name(phy->dev.parent));
+	phy_add_device_link(dev, phy);
 
 out_unlock:
 	mutex_unlock(&phy_provider_mutex);
@@ -912,7 +929,6 @@ struct phy *devm_of_phy_get(struct device *dev, struct device_node *np,
 			    const char *con_id)
 {
 	struct phy **ptr, *phy;
-	struct device_link *link;
 
 	ptr = devres_alloc(devm_phy_release, sizeof(*ptr), GFP_KERNEL);
 	if (!ptr)
@@ -927,10 +943,7 @@ struct phy *devm_of_phy_get(struct device *dev, struct device_node *np,
 		return phy;
 	}
 
-	link = device_link_add(dev, &phy->dev, DL_FLAG_STATELESS);
-	if (!link)
-		dev_dbg(dev, "failed to create device link to %s\n",
-			dev_name(phy->dev.parent));
+	phy_add_device_link(dev, phy);
 
 	return phy;
 }
@@ -982,7 +995,6 @@ struct phy *devm_of_phy_get_by_index(struct device *dev, struct device_node *np,
 				     int index)
 {
 	struct phy **ptr, *phy;
-	struct device_link *link;
 
 	ptr = devres_alloc(devm_phy_release, sizeof(*ptr), GFP_KERNEL);
 	if (!ptr)
@@ -1006,10 +1018,7 @@ struct phy *devm_of_phy_get_by_index(struct device *dev, struct device_node *np,
 	*ptr = phy;
 	devres_add(dev, ptr);
 
-	link = device_link_add(dev, &phy->dev, DL_FLAG_STATELESS);
-	if (!link)
-		dev_dbg(dev, "failed to create device link to %s\n",
-			dev_name(phy->dev.parent));
+	phy_add_device_link(dev, phy);
 
 out_unlock:
 	mutex_unlock(&phy_provider_mutex);
@@ -1059,7 +1068,6 @@ EXPORT_SYMBOL_GPL(phy_get_by_of_node);
 struct phy *devm_phy_get_by_of_node(struct device *dev, struct device_node *np)
 {
 	struct phy **ptr, *phy;
-	struct device_link *link;
 
 	ptr = devres_alloc(devm_phy_release, sizeof(*ptr), GFP_KERNEL);
 	if (!ptr)
@@ -1073,10 +1081,8 @@ struct phy *devm_phy_get_by_of_node(struct device *dev, struct device_node *np)
 
 	*ptr = phy;
 	devres_add(dev, ptr);
-	link = device_link_add(dev, &phy->dev, DL_FLAG_STATELESS);
-	if (!link)
-		dev_dbg(dev, "failed to create device link to %s\n",
-			dev_name(phy->dev.parent));
+
+	phy_add_device_link(dev, phy);
 
 	return phy;
 }
-- 
2.56.1

