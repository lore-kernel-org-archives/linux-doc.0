Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020604;
	b=wR2/5s6iKWbXT2/BXLFgYDD3HtOVuPNcmAIwfs6ewbOYj1KRn0CQku+PpmlhErblxMUV
	 MbiLCuRFvPitA7NCQgAPCa8vTemIO4O+bwdAIuovc0waV3091cGo8v2LMZHxY6B1DRfSd
	 eQQumng+F/T/3ll8GjeEVpGtRTxL5hJQMO1/GEFwNEXxFURGxp3bQXouZ8vY904EepSVi
	 LEsmLzSppGXSPTOYhT6aSzlNwKkvNKsBnIXT+hJkJ8ifJT3aEVAYKMMyMlzoh4azSlKhV
	 uyU/GGcMOQJoY+rYbvYIb5zsW3XUSODrRXj7aNsC/PWYSrNhAf86DC8GypoHmTeqmqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Cj7SJS22ovWqVoAONdLtsgSUP7ccYKoEdjqfmFBZwl4=;
	b=5scVCG22QjxQUnejerT7TxUA47OpigdsSW3c7LZnra4ylwMZtprwCVeF2DL93pZRt+YI
	 eafTtHeqmPvDhVYFML58P9ZmTuXX3vrINHbvZwKOduepdy7QHsSoPhy8NhLD1ZfmJLqr5
	 mAen7OcJ24Q4e9YJacfgAnRuHPrxNxWXOxdBIreNFE8f07IIIq0nyRKtXyCqVnI+XlxqY
	 478OS4/CeIVlzKrkLg0e8sNfhMIY8XxYnqSxsVdV+GAegS+eFQESwBZ+iNI9hCY2/d6xN
	 6YtZ3juQYqtPQeyeWi1TWNFJ03bFFf/5AmsfClO8PY83cOPZHVIZiEpkGya/lQOuhJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NOuv/A5R";
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D111606A685
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 06:36:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D111606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NOuv/A5R
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so3213971a91.1
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 22:36:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796020603; x=1796625403; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cj7SJS22ovWqVoAONdLtsgSUP7ccYKoEdjqfmFBZwl4=;
        b=NOuv/A5RaXb8ql+XxgoZ1jewzOJNQM9tDQhm4GsvhTlW/ubMet54kxrP9Q94GHs4Rs
         g4VwbjceN8sc2yi510pVbuUF0tSymd0+PXkSktAHtz0QxU/FKtc7ETDSi0r7YKMn4/yI
         V3OEWQlz0AQdYygj8TaJag3Atpse6YGTG0jIvGAX46nIu0J7hK/+elphq3t85b0kHYFy
         c9hCxfQU7etCoAF+EtTGaEYDZF7Jy40BsMCNqBfzsTKqIwEhoM0dgS+427AfAOCKn3vI
         6bbnSDjRiaRmGKTV9vufGi2Wbod+Fc6rzY0tYF+3NQnJ69fm7IGr8IzQy+LsFMsGbVRs
         CwQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020603; x=1796625403;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cj7SJS22ovWqVoAONdLtsgSUP7ccYKoEdjqfmFBZwl4=;
        b=PUBmWC3X161hMZ2hHFeESeQB2+xbWfPOF1tdTtwz6ZI5g4qUuVaau60sGbI+x/OXd4
         p4b4vNB6va7t1B1Fy68XEnOIJO2jmF3+vT1RD6VWCOFS3ubwMjnw0qveiz/PfuHDGpdq
         c1bfaxSb37rgauLee8mmjM0Li+u1RnvYSshCzofGUJPb9OISnTO4kO0gSlRNA7KLpBy4
         b0kukqgNGGG7RiiT6LAjJ9dAwc98EKdntAAHh/P0XSG8HnhpP2hBA9LQ/i2SgBXKwq55
         VmzjY8trk31zMbPHsD1pY9Db8qjKLjQESzo409Qgh6jwkrvLpU/Cr2o3dHfr7VPQqkZ1
         oQ/g==
X-Gm-Message-State: APuU4Z+XOYtPNNg550UgOw8B+Dz1HlgoCs3Dd12gaVPNgiRargxw1inq
	2B5wltYdtgnzPckBvyysFmkbt2cS2WDlk0PsS/oBNOjY67EnjufUUt48
X-Gm-Gg: AZFdTZenioTuBrpGxPZKM3CdqijHoeohAMAwn4CieS4+ieOQjfrb7WBtnOfzLNyrFRF
	vDtI+O+dPZl3/JISUwQxXqoTpHTpZDNRPQAc4cqQ6cwn8NfnjXH31kD6dJlA3TRVC9SAQ1DG/A4
	BXUQ4KTb3rucWJf5eAgHqki7Ga24RsycKud0qu8g4ClVWOvuOMZQCs+pIaSD4h7PlFCyhtUfG7x
	jYBnOZCq18OeleFUgOyc++vaF3hDVLg2J0+ZbCL58HL3KLy1aUx/9FD6KT0MQPJa36DX+cqwe2X
	1/X9K2MH0Rx7gxPAkTh5eIIl3sv2fS7sq10IS5a1UQ7lZgfDSV4k/HF0YNbah/xo4+Jw7qojbyY
	fNaMvjObL/MHB8kVFLQnHHL+clZG1YBO0wK8/UPM5sjd1vMlQQKCXbe2km9bifEU0lo1EJrvQju
	ipo+f3kSV8kPkKanx6bWYvUCNQP4mZlf7JksJ/j9fE3mV/ISwcT6SLPdueuNXooq6llgErHQwD3
	te8X6932/wLq04wPfobEaZiNYnMZRCTfA+1PqgNlSOxvRPCVMPXUHe7hCCDIy9p7X5x+GSgevON
	ccwuN4wZZBb4525kFJo4SWnPj/A=
X-Received: by 2002:a17:90b:39a7:b0:3b3:bb55:d9c with SMTP id 98e67ed59e1d1-3b41c7b5dfamr31954328a91.2.1796020602889;
        Sun, 29 Nov 2026 22:36:42 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0b2c4sm50851254a91.4.2026.11.29.22.36.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:36:42 -0800 (PST)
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
Subject: [PATCH v6 4/8] phy: core: Add phy bulk data helper functions
Date: Mon, 30 Nov 2026 14:36:03 +0800
Message-ID: <20261130063607.294823-5-inochiama@gmail.com>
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

Add several helper functions that allow drivers to operate the many
PHYs in one operation. This can relieve the driver owners' life who
needs to handle many phys, as well as each phy error handling.

Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
---
 drivers/phy/phy-core.c  | 120 ++++++++++++++++++++++++++++++++++++++++
 include/linux/phy/phy.h |  38 +++++++++++++
 2 files changed, 158 insertions(+)

diff --git a/drivers/phy/phy-core.c b/drivers/phy/phy-core.c
index 5004d28b167a..6991e5359afb 100644
--- a/drivers/phy/phy-core.c
+++ b/drivers/phy/phy-core.c
@@ -1100,6 +1100,126 @@ struct phy *devm_phy_get_by_of_node(struct device *dev, struct device_node *np)
 }
 EXPORT_SYMBOL_GPL(devm_phy_get_by_of_node);
 
+/**
+ * phy_bulk_init() - initialize multiple PHYs
+ * @num_phys: number of entries in the phys array
+ * @phys: array of struct phy_bulk_data to initialize
+ *
+ * Initializes the PHYs in array order. If an initialization fails, all PHYs
+ * initialized by this call are exited in reverse order.
+ *
+ * Return: %0 if successful, a negative error code otherwise
+ */
+int phy_bulk_init(int num_phys, struct phy_bulk_data *phys)
+{
+	int ret, i;
+
+	for (i = 0; i < num_phys; i++) {
+		ret = phy_init(phys[i].phy);
+		if (ret)
+			goto err;
+	}
+
+	return 0;
+
+err:
+	while (i--)
+		phy_exit(phys[i].phy);
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(phy_bulk_init);
+
+/**
+ * phy_bulk_exit() - exit multiple PHYs
+ * @num_phys: number of entries in the phys array
+ * @phys: array of struct phy_bulk_data to exit
+ *
+ * Exits the PHYs in reverse array order. If error occurs, all exited
+ * phys are inited again.
+ *
+ * Return: %0 if successful, or negative error code if one fails.
+ */
+int phy_bulk_exit(int num_phys, struct phy_bulk_data *phys)
+{
+	int ret, i;
+
+	for (i = num_phys - 1; i >= 0; i--) {
+		ret = phy_exit(phys[i].phy);
+		if (ret)
+			goto err;
+	}
+
+	return 0;
+
+err:
+	while (++i < num_phys)
+		phy_init(phys[i].phy);
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(phy_bulk_exit);
+
+/**
+ * phy_bulk_power_on() - power on multiple PHYs
+ * @num_phys: number of entries in the phys array
+ * @phys: array of struct phy_bulk_data to power on
+ *
+ * Powers on the PHYs in array order. If a power-on operation fails, all PHYs
+ * powered on by this call are powered off in reverse order.
+ *
+ * Return: %0 if successful, or negative error code if one fails.
+ */
+int phy_bulk_power_on(int num_phys, struct phy_bulk_data *phys)
+{
+	int ret, i;
+
+	for (i = 0; i < num_phys; i++) {
+		ret = phy_power_on(phys[i].phy);
+		if (ret)
+			goto err;
+	}
+
+	return 0;
+
+err:
+	while (i--)
+		phy_power_off(phys[i].phy);
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(phy_bulk_power_on);
+
+/**
+ * phy_bulk_power_off() - power off multiple PHYs
+ * @num_phys: number of entries in the phys array
+ * @phys: array of struct phy_bulk_data to power off
+ *
+ * Power off the PHYs in reverse order. If a powers off fails, already
+ * power-off phys are powered on again.
+ *
+ * Return: %0 if successful, the first negative error code otherwise
+ */
+int phy_bulk_power_off(int num_phys, struct phy_bulk_data *phys)
+{
+	int ret, i;
+
+	for (i = num_phys - 1; i >= 0; i--) {
+		ret = phy_power_off(phys[i].phy);
+		if (ret)
+			goto err;
+	}
+
+	return 0;
+
+err:
+	while (++i < num_phys)
+		phy_power_on(phys[i].phy);
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(phy_bulk_power_off);
+
 /**
  * phy_create() - create a new phy
  * @dev: device that is creating the new phy
diff --git a/include/linux/phy/phy.h b/include/linux/phy/phy.h
index c480d6cb42c5..c170d9aeeeb4 100644
--- a/include/linux/phy/phy.h
+++ b/include/linux/phy/phy.h
@@ -83,6 +83,18 @@ union phy_configure_opts {
 	struct phy_configure_opts_hdmi		hdmi;
 };
 
+/**
+ * struct phy_bulk_data - Data used for bulk phy operations.
+ *
+ * @id: phy consumer ID
+ */
+struct phy_bulk_data {
+	const char	*id;
+
+	/* private: Internal use */
+	struct phy	*phy;
+};
+
 /**
  * struct phy_ops - set of function pointers for performing phy operations
  * @init: operation to be performed for initializing phy
@@ -313,6 +325,12 @@ void devm_of_phy_provider_unregister(struct device *dev,
 	struct phy_provider *phy_provider);
 int phy_create_lookup(struct phy *phy, const char *con_id, const char *dev_id);
 void phy_remove_lookup(struct phy *phy, const char *con_id, const char *dev_id);
+
+int phy_bulk_init(int num_phys, struct phy_bulk_data *phys);
+int phy_bulk_exit(int num_phys, struct phy_bulk_data *phys);
+int phy_bulk_power_on(int num_phys, struct phy_bulk_data *phys);
+int phy_bulk_power_off(int num_phys, struct phy_bulk_data *phys);
+
 #else
 static inline int phy_pm_runtime_get(struct phy *phy)
 {
@@ -584,6 +602,26 @@ phy_create_lookup(struct phy *phy, const char *con_id, const char *dev_id)
 }
 static inline void phy_remove_lookup(struct phy *phy, const char *con_id,
 				     const char *dev_id) { }
+
+static inline int phy_bulk_init(int num_phys, struct phy_bulk_data *phys)
+{
+	return 0;
+}
+
+static inline int phy_bulk_exit(int num_phys, struct phy_bulk_data *phys)
+{
+	return 0;
+}
+
+static inline int phy_bulk_power_on(int num_phys, struct phy_bulk_data *phys)
+{
+	return 0;
+}
+
+static inline int phy_bulk_power_off(int num_phys, struct phy_bulk_data *phys)
+{
+	return 0;
+}
 #endif
 
 #endif /* __DRIVERS_PHY_H */
-- 
2.56.1

