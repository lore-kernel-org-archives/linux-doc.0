Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133016;
	b=DGIvUJrmV3w4BYc0XAYFQlIjqh1Yp0lvqPmkxzv+6gC6LR56mYhinpyO9TPcsQvUevwO
	 fu324SrhFKu/LenDg6DEVztEc+cwW+0Z7RAmCLf9UtslcwSy9fbRogh/lAIBidxtpdTf0
	 tgS4A8Sqjk5eygrYMe09C9SykoSyd5A3Ok7tgo/jAETEGAKziYDbpY+tLj4xalS6RN+dj
	 h2ek/zluOhRyU4jZxSDEUFlsnc3/o8VjxNq5K+k/90Ima1g8yX3z+vubzQTpQcJZTdt8V
	 Zc/pF77dvqUoP2zHD7IRYwHsG8+uNIfVGijAZw9wvOwfVBF1DrSkIDXam+ugZnOzdbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=vfL2xseCI3t5Kp/r1Cm317QQbXLd+k4gFD2OJHOMrIM=;
	b=5t9FbpSLmDyJ8QFKANF9HKEcpDOc0lQBNRljxyqLWYS5Fc49UDHHVzCiGVywmo99osX/
	 0qrbibe2XhKbzf5Qkhim4+KKBM4rpB1Wh34Ra2APO8sGbZ9cNsZRBK6JN4nJ4evyYEijl
	 hwTra0FH2nNuP7qwI283B9JsDQZzoRtTg3+ZrKwcjBlF1gJtII1EWD++bvqJP3uuiqFY0
	 /eQtmGUoR3EaLLVqOnD8LeF/7ixK3IkFQtdQSUae3TatK8d5spBqWOCxb3/VrMAPvaL0s
	 WzuxQtrmCPl/KMNdDjX4YPutcnR4S+TpuYrt1nNtWb1BocBlN464HOwUS5zXpWE6Mmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IvqKmwtE;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AEA2606A336
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 13:50:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AEA2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IvqKmwtE
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so10765250f8f.0
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 05:50:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796133014; x=1796737814; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vfL2xseCI3t5Kp/r1Cm317QQbXLd+k4gFD2OJHOMrIM=;
        b=IvqKmwtEYDRhGKJ6Pw7ycAtp2hnowTnSVqtDjqSxC2FuzDKWPlWs9fCER92qx4qscK
         lcI7idUdQCCWYLpHtBJMrrpTwiYy2MxrxrMyE0HZmkkrOFTjVhcy6GTX0GanxC6WnJwe
         D5towAQn4bYx9SPqyaI1jX/WccJ0w6nSaf8AkuBzzbJkmQSji7RfmNAxj6B8uptf23Ud
         T+TM6pqsDAkRarORNmG36Es64azM/OcKyjYL7c1tb5MsAdfx8t5WIz9vnWqG8PN9eMCr
         iHA3MLD1ipoacjHL2UTWkJ2ns39WlS4w6DEpFgusPfhI88I7/FcoQ2lK3P3Ypl3n1Q+X
         0W1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133014; x=1796737814;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vfL2xseCI3t5Kp/r1Cm317QQbXLd+k4gFD2OJHOMrIM=;
        b=o+menZJKpJysxLjQSFsq1GHNdebAuRPWEJjqSeplmz3UAqtOFuR/vy1ZcOXZOrIjF8
         xXTb0wEA5/oZHhyArmxJPH7mZXiWKZTKqzDD9jputWZeoKvRlUxqZxgX2JGgLG+onT4U
         KoDwHwQdevskFP48yJxzvgLFE2hfuBk1s/bqu181uI6burWoL/pdvWuD0PLURD5NaiCJ
         jOMphrl1hPvNfQbo4Xk+Vukpp3ynLktHF256Wa+xRnpZMRUb9dtrl69N6xvBuV8ZVSsC
         /G76VH5Vw6bbzkxL1K1FzEqhe7k4pBKLNlCjvG0QDrmQn0Ktz/lF2okNZChxF04STTIq
         n+Jw==
X-Forwarded-Encrypted: i=1; AL+hErGI6Ftc1Sd+BFpFmw/dkKS2ZymgiaCpoybyTKa9Mmkb9TM6i8M73KusTGatBXFeziOnhPMimL/EH9k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/X4iPB8bK8QTENJEGtSLOoOOVF0feSavvN9+TzrRBu95Q2K/Iq
	CWYvDUf3ahOMDAi0CUhPvBXslXgm+K9PJ+De4TiQ+/9gBiLpKhCjn5W2
X-Gm-Gg: AZFdTZf7KwJ04X32LZjBjZblG9XP7Tsadf+mvwMShfTBPrZpfYCJYASKRQW4MCQ8MCI
	KjzX+Vkx6SQjl99CKLwf3VDsB+FBxRTCFzukIBd8UGGpsabu3vZbLyx5J+btR2OPu8qlVRE0hu4
	My9976S6IKrORCDQWo+pImODc6vcEJd+j/QlgfB7j+kWz/Vv7H7DENfyjwf2GAMXBHysMmBQv1S
	l1AZJPDop38VVkTLx6DpJFxrdzCVo4ECCRhyi3nzOcSc50qpEvdhG30ukEqRpiauCsh1h20+FkE
	GvLMfxNJ8H3XO88JulYY+O7NvXGBh/b74U/KawoNrXXzB4hCBI5SGJxHFGZmmOsvwfEPfor5N6e
	srDO5D9i84sTYzS0SgzA1D2pAGxYmXj0Sz9sUcogo5YCTecJv+gNJ8w9Nct2BxQFDyPbD7X4b4R
	DZv4hoy2EYD6UG3QTKYfTg6/hH8LhkqWfbYjSU0R1pGm7sgry+ZZ/G80CE+qHNBfCKFyC0dKQNp
	x3SAX/HmR8+Zit/F41ux4LoU4wzVzOWrxYAEy0Z9RpKGPMKOMPY+W+AC+rEIYai6aoFjWJXBnGd
	2OsPe/xbK/SHKh9/Hh9TiYW36JtjzMISwU/qigyNWijehG+htTXOhj4EUZWCE4k0z+K5X1DprWr
	ITbWl4zpugfs9Gik=
X-Received: by 2002:a05:600c:4e93:b0:4a2:190f:cf6a with SMTP id 5b1f17b1804b1-4bb8894283emr745025805e9.35.1796133013686;
        Tue, 01 Dec 2026 05:50:13 -0800 (PST)
Received: from zeus.unificl3slsbnxe8mz.com (212.71.14.70.adsl.dyn.edpnet.net. [212.71.14.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8533579csm861351085e9.2.2026.12.01.05.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:50:13 -0800 (PST)
From: Sander Speetjens <sander.speetjens@gmail.com>
Date: Tue, 01 Dec 2026 14:49:43 +0100
Subject: [PATCH v6 2/3] firmware: raspberrypi: Register PMIC hwmon driver
 on Pi 5
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-hwmon-da9091-v6-2-3e08054ea066@gmail.com>
References: <20261201-hwmon-da9091-v6-0-3e08054ea066@gmail.com>
In-Reply-To: <20261201-hwmon-da9091-v6-0-3e08054ea066@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Stefan Wahren <wahrenst@gmx.net>, Guenter Roeck <linux@roeck-us.net>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org, 
 linux-doc@vger.kernel.org, Peter Robinson <pbrobinson@gmail.com>, 
 Sander Speetjens <sander.speetjens@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2331;
 i=sander.speetjens@gmail.com; h=from:subject:message-id;
 bh=tAIZr08b4pJaY3BEjHKxazc3qU+0b5EDIvtMZHmGC7A=;
 b=owEBbQKS/ZANAwAKAXjNeEUMBchnAcsmYgBrDtCTQnd2FGlDnhGZXWlRLGmO2vay0/pCePdJG
 5TrJSXpitaJAjMEAAEKAB0WIQRWUkqLABoRw+7JUQF4zXhFDAXIZwUCaw7QkwAKCRB4zXhFDAXI
 Z0iND/9azD0lwPzvzrOaeBtvOsdp3vcNP48ER/6IQVCGyFUSYImZWsLAgt2Lx9zGUu8DVzdGVVt
 E6Ttwz7g3Tl8C2KPGjD3wcfhjlk3KkOLrjVYtEu/LUAA/Cv1XOM5XkBB8gezUR3+oOjCOhHdqyM
 cgxFJGssZyVGEvjhn0/JS97fpetVdqcCiKonSBlLDCWPt/son4NieyZKNjjKjcgsjpQauJgwKyZ
 Ta5fZcXUf9iakTdydBzp2I01/VZsAI0MkO1mnPp5OYwppJNNkXzUD9/BBFY2opV2pQdU64w6Jqu
 +PRNsKB/6QO8EkC9d8IrDTVZUl8kx3kd4tqr4m1f4jGSG3Hn0bxczycN+KMz6vLp79zwfiLN3N1
 0Q/xot9vquAYJ/xsyN2glDkRRCurORclpnw4vxJnB36oB+7xfE+6SC7rZU34agf3LlV5QPPvYHf
 sp3gfcxB0goAtE07+YochG3fxLrzLInGCk7TwUo2eJ22+h3D5ZqXxHuB4Z9HenVMmhvGYMif4gL
 neJvUEg94HT8uqEPY6gkLQcfj4A1MD5wEDggsiLY5nB95kBIYWIxqgVtrw7GtUwILzRTZPV9F+W
 USJ1iN8OqozSMJoarDZ01W36pnbNBashCM6VK3EWgJWpvLxBPSmp49yv7g3uNEAuiHRlj8Kopiw
 UwgCUp/rPNaPnVA==
X-Developer-Key: i=sander.speetjens@gmail.com; a=openpgp;
 fpr=56524A8B001A11C3EEC9510178CD78450C05C867

Register the raspberrypi-pmic-hwmon platform device
on BCM2712-based Raspberry Pi 5 systems,
including the BCM2712 D0 revision.

Store the registered device in the firmware state
and unregister it during driver removal
to ensure proper resource cleanup.

Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
---
 drivers/firmware/raspberrypi.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/firmware/raspberrypi.c b/drivers/firmware/raspberrypi.c
index 68512224e3ce..6c5989cbbd92 100644
--- a/drivers/firmware/raspberrypi.c
+++ b/drivers/firmware/raspberrypi.c
@@ -34,6 +34,7 @@ struct rpi_firmware {
 
 	struct platform_device *hwmon_dev;
 	struct platform_device *clk_dev;
+	struct platform_device *pmic_dev;
 	struct platform_device *rtc_dev;
 };
 
@@ -249,6 +250,30 @@ static void rpi_register_clk_driver(struct device *dev, struct rpi_firmware *fw)
 	fw->clk_dev = pdev;
 }
 
+static void rpi_register_pmic_driver(struct device *dev, struct rpi_firmware *fw)
+{
+	struct platform_device *pdev;
+	u32 packet;
+	int ret;
+
+	/* Only present on Pi 5 (bcm2712) */
+	if (!(of_machine_is_compatible("brcm,bcm2712") ||
+	      of_machine_is_compatible("brcm,bcm2712-d0")))
+		return;
+
+	ret = rpi_firmware_property(fw, RPI_FIRMWARE_GET_PMIC_ADC,
+				    &packet, sizeof(packet));
+	if (ret)
+		return;
+
+	pdev = platform_device_register_data(dev, "raspberrypi-pmic-hwmon",
+					     -1, NULL, 0);
+	if (IS_ERR(pdev))
+		return;
+
+	fw->pmic_dev = pdev;
+}
+
 static void rpi_register_rtc_driver(struct device *dev, struct rpi_firmware *fw)
 {
 	struct platform_device *pdev;
@@ -371,6 +396,7 @@ static int rpi_firmware_probe(struct platform_device *pdev)
 	rpi_firmware_print_firmware_revision(fw);
 	rpi_register_hwmon_driver(dev, fw);
 	rpi_register_clk_driver(dev, fw);
+	rpi_register_pmic_driver(dev, fw);
 	rpi_register_rtc_driver(dev, fw);
 	rpi_register_reboot_mode(dev, fw);
 
@@ -395,6 +421,8 @@ static void rpi_firmware_remove(struct platform_device *pdev)
 	fw->hwmon_dev = NULL;
 	platform_device_unregister(fw->clk_dev);
 	fw->clk_dev = NULL;
+	platform_device_unregister(fw->pmic_dev);
+	fw->pmic_dev = NULL;
 	platform_device_unregister(fw->rtc_dev);
 	fw->rtc_dev = NULL;
 

-- 
2.56.1

