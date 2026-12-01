Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154168;
	b=ywcdy0Cb1s0szWeNAesGptVRm4+WdAIrEexubB8f3TIoUeGLvR+aICVdBgnT9zXUJkSE
	 OSy+vGx+EETqRtMcX5zxMcC0/L/PQyobM946eO6F56ykdKgHvAmWx5oD9MxJJHuWaQSdU
	 vEajgVtlxZM4NKVtCDWwDGi24TNRkxkz+CUEQMK1z7hjHV/WpJvRRNBVwv7q6hTG3/W6e
	 TgjN9EiusV+U7Nc7IQlbs6ady/rLuW71N5KdEYD+Uvs36oBUY5yIIyWTI9uTYbB0k9DnR
	 R0M40KKa8DpP8785YmWO5ybSxcDtFzT5/CvzcNT5cwe//S8ZfXnNa6EmX3Ypy2vPKFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=olKUPkmP9hW+2OU0LGHbC1b+2ehB4A8sfMtAfU1mQEY=;
	b=4ViTvnqV2Y2eoZeeMuUqyswVkr/YPYjazKx+Fmqz6q1BBPlzCwmnq4WDRb8sjPtQYUO+
	 1kXqplCHmNVU6lSkHw43G3D+3hGdSIhcJPNd4NVzQg5csMkKfCAoQQUGgMviMEk4HiVqk
	 ES5xaSd0zYg0kGyI+/+WyGUmAeSfzmgek+0DVMFqGTV5B6FhAuZjpguzbcmu+nkXCZuUb
	 u12W6AfzOxsz1985P9RCgswfNHVRbdtTxCb4Y88vGiqmDGkU6VwUqafBfF0fBQMud7wcs
	 wLua1mi77+67rniJJGaM83vQiJFF7/Nic6deSmdatWqX17Y9mnVhhIze7P0SPJYZcCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pLW+Y2kx;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63ADF606A684
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 19:42:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63ADF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pLW+Y2kx
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so14244655e9.1
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 11:42:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796154167; x=1796758967; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=olKUPkmP9hW+2OU0LGHbC1b+2ehB4A8sfMtAfU1mQEY=;
        b=pLW+Y2kxfeSFhyCXsa2owYuugvhMgLF/gDteo1bsgIF3URM5rcGdjSmTyGjnm/lXGs
         JEGSUWadpw9KyqeoPkFKD0hiDTabFIM1/XEjbrVY4vdxfUkE9B5wokWBoMHARgV5nIga
         O2ZNjK2haqkP9bWD03dAQGN9tsdb7UihNm37C4DJvAtFUec1/Dab7Klwu9gfjE6GxHEY
         6pNpqWnxHqihOSqmK+v25TAqo/SrhqZVV6MfmN8IZhIESG1uTud372UT1GAn+HVFbI2I
         H5Qd9Rt1nzYHhSFNTQ+rwZW5je7Va3gKoSoGgYkwB9RUdEntVgChpQr8SDN5YZXLXncB
         0swg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154167; x=1796758967;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=olKUPkmP9hW+2OU0LGHbC1b+2ehB4A8sfMtAfU1mQEY=;
        b=GQHfn2BQA0twJI+EEarQefKLrKvcK7AjuFH3BH32vRR0UtD7wavU3jRy9owEKuN/Xb
         Vgn2lMEY4ZiGmYIaxg47MbpsfwAmMPyjTCl7mAPlXJilyTj7Arz9Dr6qxFPPNl3u7Uly
         A59QVEa24GgyF7FwZ79S2ih+fPL+zHFF75lHfAk2jdpsGtpDBk3ATMccz62BK9ZbsJnF
         POPYFicR2wK1bq5Tv0ONf43Rv0BnuCt1iVKzvW/G6kg2E9EX9HkfbGYAo5xaXKOEgrT1
         +tbpH/OwHed4OeEs3998Ax+BP3Ela4U/e0W3mPvavsBRmog+pv9qKCK6W7tn4HxVVMF3
         oULg==
X-Forwarded-Encrypted: i=1; AL+hErGbQLwAWfoSOjm/knQGoXF/AwGSCGSil4lX41/l85Iwp1QABKNAcCXptEBgA1mr/+1ZDUMXPmBCJGw=@vger.kernel.org
X-Gm-Message-State: APuU4Z92vTq9szIZFUxtzHnnzonv6vDIIi8Df5vIot5Xrl8Wloq8J1Ap
	59OeUv1xAiur+eAtOsiSJCCNEcdFjeO+2G66cWxaLOplOycI5UrQQLDK
X-Gm-Gg: AZFdTZcLHn8qXRv2vsnwUcxIaAn6TpDewuCAF0VhjpCy7q9n3UEK6PSfDEAoMps1G9f
	7Z7GDvL4fQchOjWnOWo1tDG5N/jt5DDqmpSVsSxKcT8AKzOEZQg1/yB9TU3qMr9CB2MEYfZfu4A
	mMeUJ+8ZKMrlB/NTV5gCTMYwFytvCH0h5wcM9BCl34doc7XuljTe8RhWXT3x6kcpswaln0JINz2
	SrZ9bmQshLnbvFAMPw8o4WbKXLxMqQJigMZXglUA0klQd785R55F7+3aQ4YjxQK210JWDNE2Hjw
	20s5MahY5ePXSNRQaaDapKMP306W6PXcCojHy0T1YzULg5W3OEYnCoXp6uBlU9+cQtdQgJjAYYE
	oIHmblAKiEFjbEtNrQ2caVAt++rAHX5KbzXQlkal2ir9v8Z8mduO1dy9SbRyI9p+3jP46d/KADI
	D0mvByJ3FuugAO7mbci+OE5qfk3wrmn2G9rHIQVkLuRO+e5WfnH3ceaKpiM3494MI8ez2FvEi6l
	ETS2mOT8zmWDCjvxq4OWCC8JAbt6zI1JbXd6/ARUJOAofM4SeMPH2zUC7MvTt6RKuflu2d3HV/p
	mnCWVNmRny4kkiObiBwa0beQwYqPzZM6snCmXf+ZdhfCGE+OvjqKWbBRrAQ8NVfpP9xacmHtHDp
	bR8+w/hIS06m/bog=
X-Received: by 2002:a05:600c:5303:b0:4ba:4928:8aec with SMTP id 5b1f17b1804b1-4bb88807d7cmr702272515e9.9.1796154166766;
        Tue, 01 Dec 2026 11:42:46 -0800 (PST)
Received: from zeus.unificl3slsbnxe8mz.com (212.71.14.70.adsl.dyn.edpnet.net. [212.71.14.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865b1sm1056160715e9.5.2026.12.01.11.42.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:42:46 -0800 (PST)
From: Sander Speetjens <sander.speetjens@gmail.com>
Date: Tue, 01 Dec 2026 20:40:52 +0100
Subject: [PATCH v7 2/3] firmware: raspberrypi: Register PMIC hwmon driver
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
Message-Id: <20261201-hwmon-da9091-v7-2-cfe7a426f645@gmail.com>
References: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com>
In-Reply-To: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2395;
 i=sander.speetjens@gmail.com; h=from:subject:message-id;
 bh=uHB47Fau/QRuGU+5Domc0vMVEMqFCFcEi36XjbvJ+W8=;
 b=owEBbQKS/ZANAwAKAXjNeEUMBchnAcsmYgBrDyM01X0CLAv2nbldE+w3sXpkR5yQnnPuX4LeY
 +UqF2QDjg+JAjMEAAEKAB0WIQRWUkqLABoRw+7JUQF4zXhFDAXIZwUCaw8jNAAKCRB4zXhFDAXI
 Z1jQEAChZlcayVLXs4lPtOCn0srCp5Gl+2yNFzA9lzHQOrtJaaLUqktygsHEl/10TmhUbn9zAbr
 F6enzbY7SKkLRWwytckEl/HQKGQmpqSLypV5u6fYtur3vM2u8+OjNPCbtynTdOAXmq1PU2X0jKo
 U3r1B/YgbZbZ/hT7uCNxrva2lkapXnnioGl/dDD7rMgDusNV7qILnfcrxQB7HIehH9I2ozcfo8E
 LSLWjOIPXay59QyVN2n4ktWzgWCoGox1DBuxuOalEYYWUcw2GbJzh6J4aJxl4gE205IQAVE91j8
 sK62C3rYpMZS922DBCSUJFulQFAlHlYcw+hWrY50NLUHuW2cmO3dFDpHTAj3KGILFRdDjLhvaPo
 QxB4WfNtxhYcQLvgcZBrmbNrgh4VbpXXYBuzh3RESMEBMEyWYom7HToPLXB6kNxPi9lNcba6XOM
 dFJ8zxHi9jgdQU0rrVMxHzn5ojstWhE9hYTUrDgzLYyZ4H5B5mQF6Wbw4ACWLdwkaDJqDoZx+wz
 p2M3q9IBYqL5eay0uML85Cx55Ui2ZvvlyjSDQcHF1Tjz4wmTqnNItL+l4gzlKFklUwonsz4NBjx
 3gXH85R16u+DPxwcP7xT3c3oDNJfQ1f21oAaYVzbo13trtR4ha5kRV4XG4GFzSfDqJqAevMO3TH
 lKXrnQeE0T7MhCw==
X-Developer-Key: i=sander.speetjens@gmail.com; a=openpgp;
 fpr=56524A8B001A11C3EEC9510178CD78450C05C867

Register the raspberrypi-pmic-hwmon platform device
on BCM2712-based Raspberry Pi 5 systems,
including the BCM2712 D0 revision.

Store the registered device in the firmware state
and unregister it during driver removal
to ensure proper resource cleanup.

Reviewed-by: Stefan Wahren <wahrenst@gmx.net>
Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
---
 drivers/firmware/raspberrypi.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/firmware/raspberrypi.c b/drivers/firmware/raspberrypi.c
index 68512224e3ce..96bca4aaaa10 100644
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
+	u32 packet[3] = { 0, 1, 0 };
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

