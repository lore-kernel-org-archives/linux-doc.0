Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798690307;
	b=PyW0dHFNu7FRa1y1OzzZHewqj1UDeTSNdznCdafDB0KEF6En7PcghP4yqjyuEfhFy9k3
	 gLsZ+3g7FVHHvKtet8sQreGXpDuwvhe9DVzkW3r0WVoIF/6DrI+pWJQ8qF2ZgjdrDOx+q
	 JlosESeKml73wFucUXtEY1syxqr4ZrfmnLcRFy2FPyfVn5yk6z8plrJTVnfg4eVmoQC5S
	 5cDG06TU5FyosaE5EfKee5zf4ST9pX8q8ZO5gTT0L6SYR1SwVlZQStLJO3t+Yw5SgLbbh
	 J6zgNBPgZiIEq8EHebUiDEuygCmFoaWa6/K+LIupnIHn0sroyufFmCGSd19BDpRkqnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798690307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fxlb2kdME5aVBu8m5/f+dnvUKGeuJEJO81ZRhT7pMtw=;
	b=bBUuu4uRT7HRGwlITNkyr4XdVLoXn9Er2D4s2kKQkPja9jC+4jE5VVCZvFLKUxzT7bOt
	 +VWb4Q9DzR10tnOZkq4aYVdR/9TrTEgSseVt26466kpr9m1Sa1+zLOFJ0AtsYe1qOdFQd
	 6YvSpLCP2A7VNuIXl+KBcXwNywE7KE0dMRh8/Nhc1ln4mGeP7DW8Fc/FTuBJtPJLMChkP
	 ZL3vmM5pPmVr6ofWKx/wo0SipaJEi8Ti339c+yRek9F7t8wt93AIY06JW/ahf8eqHzQay
	 ERBqEVMUS5YW/29vCchUP8uOm+uuihIaG2pyiLPK1CemEKDBfQeTL7kwsCtL4qPBqGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TT5uCMyX;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD1C606A31F
	for <linux-doc@vger.kernel.org>; Thu, 31 Dec 2026 04:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BD1C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TT5uCMyX
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-38d493b323aso56391eec.0
        for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 20:11:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798690306; x=1799295106; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fxlb2kdME5aVBu8m5/f+dnvUKGeuJEJO81ZRhT7pMtw=;
        b=TT5uCMyXFwccX5n3avW/qkHWrumtaRRJrsd3CfVXlIj/bIEGd0KpoxWiOW+DS9GxIz
         BP/3lX6PrgaUB3vj3RDF5ARUI3u+AExR6LlGTPLv4+yoepAQlgOhwVios7mj99AIHChI
         z0pd2x5Su4avdMvS+Z2LAfCwY8yGQ2npr+0MBYhys6HTHvoxh71RG/UVAJ03PtwyqIir
         ogOi02MkpvZWZPPsnUfwpVTzNqmIq+zyQmBNv31XsJ++PfQL8gihImhdl/PO/sFSGstX
         7F2+EFnKrmiccOAsZlDfldtjkcx/fwhjXayyv/K76+H/ZA1woeLhhddLb1FT9xh7lPvr
         lXTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798690306; x=1799295106;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fxlb2kdME5aVBu8m5/f+dnvUKGeuJEJO81ZRhT7pMtw=;
        b=fEByql9/zqpCZ83G3eYeQJpw5C14p4nvUOTpQyc5E7gbH/yaUWT+aXvshM5J3oeaTf
         /IKlnPZDwbBI3F/qqe0cang76ovED7NsBKESpgnwfStoxDgWY+ByfmE4ZgSuseEANeii
         gtro0/PwHDtDSnrXcI1E6E9PcxKG+jvPAZ+JlYgMQEAG5BsqfKLMQVohASm43SCxTZRT
         LXEl8oObZHNfy7cPCOMUEupsuARxC6rtymKQDuvuQcmWm0hDvqyr2mxA4LM7/Nglvnub
         QHh6DonEpxSyWjXTxPPAh3vlVb+QWJILC6HIbXSmjk+FVV2N9CS07Tb2c0qWrIPdYz5I
         7Nzw==
X-Forwarded-Encrypted: i=1; AL+hErGdOxEOdcJbMMYeNrAlbx8wZR736X+X/SMDjX36WaDp6AVbI+D2XLui6baQ+XrGOLfvpuHdApsVObQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGx/Hce4qYcNfgedaOLj9j6wwwif9um0WuJdpPl0ZX6ISzFkIFv
	q8pfvsU/MZZVNVov3943rqqbpMBI5dP2TgpyDY9aukuyNTiLC39TF7F5
X-Gm-Gg: AZFdTZdVjnV1fIRLQJP70LNV9R4xVr3jAWDt5jdAZLNxxTYYElrfqhZdei10mIrkCug
	mfWTOHzrWy64Fa0ocbbFeSnh7VamCEmP0NjoBf96BThsB221XKBP46fSmT/p42uhEBtUXRUAlQF
	DTUrvaiTT2KYug0hMd7n4G4wsJvjhKA7w7rqfOiAtek8Nu8b5lCSZqI7bhoZe+5JIHhFMXYlipt
	hPJpF59OGw0PE983Ub2bT2UG5xuRekiAVhHv/ju5hWo6Yj3v6FeJZUa5ENbI1UkqcG2CQBz0gVU
	6q0kfliaWcXaDYcVCdUYhUQGa1PwdfiITqzKAmwxMqXBZDzsiycP+uaKLKP0OzHpVXRLdInKYcZ
	6vtDbPChKqYI0smQppge31QQXckKur/Ii0tf4CdkEd/byLy4OvVgjUeEuOxGtiZZv1OGddtgv5J
	XZoy57feUPqmgZRijWp/7YHXencAzDnKWyWHaDga2HxtMeGpZgj3Aknjcw5c+Tb/cayJUIwr56/
	exXrQfEStLJWAtelKSRtNWBAeK2WEfV4BmZoI9cmpU0QqP+39G9qmQ015/yF7y7pnxQhR8fhNx2
	KJuj+vDZlOVTy0zKFy6QQyHNK9aiWr2ZmiAXYBNF+t9+SA==
X-Received: by 2002:a05:693c:a892:10b0:38d:1ff1:36b3 with SMTP id 5a478bee46e88-38d1ff1430cmr28618567eec.1.1798690306231;
        Wed, 30 Dec 2026 20:11:46 -0800 (PST)
Received: from fedora ([8.220.206.228])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm43783963eec.17.2026.12.30.20.11.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:11:45 -0800 (PST)
From: =?UTF-8?q?=E5=9D=87=E8=BF=9C?= <lijunyuan482@gmail.com>
To: sergiomelas@gmail.com,
	linux@roeck-us.net
Cc: linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org
Subject: [PATCH] hwmon: (yogafan) Add support for Lenovo Legion 82WK
Date: Thu, 31 Dec 2026 12:11:30 +0800
Message-ID: <20261231041130.514646-1-lijunyuan482@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Lenovo Legion Y9000P IRX8 (DMI product name 82WK), also sold
as Legion Pro 5 16IRX8, matches the generic "Legion" quirk, which
looks up 16-bit tachometers at
\_SB.PCI0.LPC0.EC0.FANS/FA2S. Those objects do not exist on this
Intel platform, so probe returns -ENODEV and no hwmon device is
registered.

The DSDT (BIOS KWCN42WW) exposes two 8-bit fan tachometer fields under
the EC0 namespace, and the firmware WMI fan queries (feature IDs
0x04030001 and 0x04030002) multiply them by 0x64:

  \_SB.PC00.LPCB.EC0.FANS  (fan 1, ERAX offset 0x06)
  \_SB.PC00.LPCB.EC0.FA2S  (fan 2, ERAX offset 0xFE)

This is the same layout as yoga_pro_83dn_cfg. Reuse that config and add
a DMI entry matching product name 82WK ahead of the generic Legion
entry. Document the model as Legion Y9000P IRX8 / Pro 5 16IRX8.

Tested on Lenovo Legion Y9000P IRX8 (82WK, BIOS KWCN42WW): probe
bound, hwmon registered, fan1_input/fan2_input read 1900/1900 then
1900/1849 RPM. No EC writes or fan control.

Signed-off-by: 均远 <lijunyuan482@gmail.com>
---
 Documentation/hwmon/yogafan.rst | 1 +
 drivers/hwmon/yogafan.c         | 8 ++++++++
 2 files changed, 9 insertions(+)

diff --git a/Documentation/hwmon/yogafan.rst b/Documentation/hwmon/yogafan.rst
index b49dbb3ad1c5..5c828dd4eca1 100644
--- a/Documentation/hwmon/yogafan.rst
+++ b/Documentation/hwmon/yogafan.rst
@@ -94,6 +94,7 @@ immediately to ensure the user knows the fan has stopped.
  83E2           | Yoga Pro 7          | 0xFE      | \_SB.PCI0.LPC0.EC0.FANS        |  8-bit | 100
  83DN           | Yoga Pro 9 16IMH9   | 0x06/0xFE | \_SB.PC00.LPCB.EC0.FANS/FA2S   |  8-bit | 100
  83LC           | Yoga 9 2in1 14ILL10 | 0x06/0x03 | \_SB.PC00.LPCB.EC0.FANS/FA2S   |  8-bit | 100
+ 82WK           | Legion Y9000P IRX8 / Pro 5 16IRX8 | 0x06/0xFE | \_SB.PC00.LPCB.EC0.FANS/FA2S   |  8-bit | 100
  82A2 / 82A3    | Yoga Slim 7         | 0x06      | \_SB.PCI0.LPC0.EC0.FANS        |  8-bit | 100
  81YM / 82FG    | IdeaPad 5           | 0x06      | \_SB.PCI0.LPC0.EC0.FAN0        |  8-bit | 100
  82JW / 82JU    | Legion 5 (AMD)      | 0xFE/0xFF | \_SB.PCI0.LPC0.EC0.FANS (Fan1) | 16-bit | 1
diff --git a/drivers/hwmon/yogafan.c b/drivers/hwmon/yogafan.c
index 6fb7960ddeb9..2cbb514f1887 100644
--- a/drivers/hwmon/yogafan.c
+++ b/drivers/hwmon/yogafan.c
@@ -395,6 +395,14 @@ static const struct dmi_system_id yogafan_quirks[] = {
 		},
 		.driver_data = (void *)&yoga_pro_83dn_cfg,
 	},
+	{
+		.ident = "Lenovo Legion Y9000P IRX8 / Pro 5 16IRX8 (82WK)",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "82WK"),
+		},
+		.driver_data = (void *)&yoga_pro_83dn_cfg,
+	},
 	{
 		.ident = "Lenovo Yoga",
 		.matches = {
-- 
2.98.0

