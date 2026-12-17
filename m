Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536601;
	b=zAu1s7MTE2NVKxG2A5s0BL4zK752OCZEjDJOfC+njW5a0GXZJm7RLso/jOLMdCM0TOv0
	 DmfsgCMuFtTs5ujetUxLid61Y7GKt/tYULLhICcwq2CsL8pSAQQh3CRAGu46C/TQKMuuT
	 vK0+4STJ26DwnaNEIWviNZINfTsTwfwYpwFPS4NH84To21WW5qObhK1XWJMYP3CEqX/Px
	 aLCqfi2mHjmkUjG0oc7NeTY4ZTMNIyN23RaMIlaPxHMDYrWnZatfRHGH8QmFcyjIoGuis
	 zs95s7lwRi+Li/h5Qy6OWzzCn0fvNESpcNgG8Hd/hCvsJpBxjKT7PYyOhLRtKT3tOzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=SLC/BcapE4Cfc7pVH1oIyDSdLUUwh86AQ+MqOqMsbZE=;
	b=Koqtcg9qvLuTB8yi7TfnQgVa4BA8ieOUH2q5jAZ/R7pIVso6o2DQ3Yr1sj3Zgz7BHSmm
	 onjR/vntrZAcYQFBw8KZL1lllEiO7JInnJPB/8EjuI3bHt3lExa3TdZuTm5N6cCPIb42L
	 Gi5EoESDyikWkCuIUpqHGAOuiyztmUPr76F3fF/Y+qBwBLJG2//u7aBrpo0Uls0J/PNTV
	 5itbLcyHMdYA8WuCvxOZ2lQVrJfHdLB9t/zYanP6SPAXpwVZjHBbSU2gAghtl1WaA/Nng
	 dSIRdxAUtejFjl94Y32ja76RIlniITGXW8X2O+YTEl3WbwEEeIXxPAHizZYn5yfQN+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j3b43PCG;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC61606A332
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 19:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EC61606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j3b43PCG
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so9445585e9.3
        for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 11:43:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797536600; x=1798141400; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SLC/BcapE4Cfc7pVH1oIyDSdLUUwh86AQ+MqOqMsbZE=;
        b=j3b43PCGzbeQSJztnKRNjIFbY2/+7o6ucy8Y1jccTBBXQLwG3g10bgPH44p+wgvkWG
         SGBZNOsuq59kb5JjpGW3Gpqv2HuJpp5E6Sz403TXnX+g9pN+idEHyM1KkjFRMna3PJgS
         3P05HOJUR4AhaiziPdnYx+4ljjgFx4aDJQDxzV8vz0HK9sVckhiNvyCsFxaS6j73opI8
         ZNwkaqeIXDiizZ2vbnnDpy5GzH/F72+Ru0+bxhMDq9KznXYjfQ1ZF6WUdvrDvHUIaBCs
         2HIFqhiczOBT1z3Jexlf+TMlTcHjhD9jAPwxeVSyhIL0P8o1U1p4StoGt+P9J5a1EM+5
         BMVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536600; x=1798141400;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SLC/BcapE4Cfc7pVH1oIyDSdLUUwh86AQ+MqOqMsbZE=;
        b=rudiuFUNJzkvqSO7l7AVLvMOmaGookf9yypu02J/ptM6RFlneIaqBrASO62Mzb0tCZ
         UBVENJNAMvvOwF3t3CE1zXntk2614Mx6c4w1UVH+X1ZNXx8+1P6mEVyJ2uEmXnfKJCol
         xX+X8sSjFM5wXM02jLG4RiZ7jjKSnzOk+W6GI2vRDr3iMMz8BqvsiW6p/x47MrU9VxUq
         ZDuqV32HhK2tVwAJIzNbCoKpHxjm2qY9JDbDKbDYD6Oer9qGjezuUWCsg7CcJhzbXkD4
         ALx3jieW9WiK+7gDlPrIiZHpQfp/pDoBu1YFRma2NLHSys2VF4RaRuOaz2la2UPExTIk
         8SnA==
X-Forwarded-Encrypted: i=1; AL+hErGP03+kdGnbmYYGKnF9roAIsXHtFGCj4lMMH9/vDzJ5l5sVkdhjIHTbnLlK7+JUi5Vu3ehdu+mx7XI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYrgdccZoC2QTNrN5fpWMJ8r1KrPzEp5GSmykdZgfEAQWflZSf
	MsK8P9zEV5qOaqx+0R/exL3Qh0TI1ot/IVezmg47xMnUDS96okvcyJknVyMm81a3JD4=
X-Gm-Gg: AZFdTZc3qj1jaZkU7wJARV89z8N7WdQRauKCbTOC5EdmJvc4irjmHKa9DO5BqxzPF1e
	C0oUG9Vf4Yd3HGENCeTHkJzWGiEgBJoGqddujBEG9GbcW3OO4JZHgEgb23GsSrf8dJk//VEH38h
	hk7i64qrzx64H8wCdCw8bOhtH9YpXRrU2QaqB2ORMLSZc78Hp9tiNmi7EwV0DYbQTYkq4U/dU8a
	8+gYIuCCsJ1SakLL15WX/UzdiMsfjq87DEfJnN3b3MC9t8FK18BoS2ezw8UljBVNRgp8d8D5W7S
	yy80HaeA3pGCn2kKlIxLfySyJmGAswQjBwdS04zZpkJ/Vcf06alSoa2+G+GjmcrhR3W7slgpi35
	intu3BCzXS21YMjSbS34oJUXL1cHrbs3iHgQbkDkqz3qVO2bAYFooQLtpWAz+j0ALKRLWLKwlSJ
	LCQawO//JFVxYncylxlveyNp5ynU7YZPBOLZ2y/A1LbGi9Ea53vYIz4KVVzcgYKC+oMzskTqhDY
	jLNcLczu8/1B4DlEceO15cOEa39mME6m1iQrS2kDTsudFvLpfmhOmhSi/QoS5Y+9Mg+lVfuitmK
	lF6MHH/GznnkoHMzAUe/ltQT2R0SNnBe9N4yg/M5488lEWyk3oGKGPpNCnCoSpdvbKBs+aFsvp3
	bACKw8RmEgecv9KoltVP5IeOH/jzdYqIk5Z2g7FG2dVWvaAsDNIhrSnoaBdoScgYCxzBovcorrZ
	Uc5F7jDryzYtFhAdXfr30f7VGI+6hwXoZu6KVVf8XGMHF2ZQ==
X-Received: by 2002:a05:600d:82e5:b0:4bd:9759:e0d with SMTP id 5b1f17b1804b1-4bd9e0baff6mr52374625e9.16.1797536599780;
        Thu, 17 Dec 2026 11:43:19 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm16273088f8f.4.2026.12.17.11.43.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:43:19 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>,
	Nikita Dubrovskih <testname142@gmail.com>
Cc: Denis Yakovlev <denis@mfthesun.ru>,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH 1/2] hwmon: (honor-fmi) Pass a four-byte buffer to \GFNS
Date: Thu, 17 Dec 2026 20:43:15 +0100
Message-ID: <20261217194316.20917-2-christophm30@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217194316.20917-1-christophm30@gmail.com>
References: <20261217194316.20917-1-christophm30@gmail.com>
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

The driver passes a buffer of three bytes to \GFNS, with the fan in
byte 2. The firmware of the Huawei MateBook 16s (CREF-XX) reads the fan
from a 16-bit field at byte 2 of the argument:

  CreateField (Arg0, 0x10, 0x10, IBUF)

With three bytes this fails with AE_AML_BUFFER_LIMIT.

Pass four bytes instead. This was also tested on the HONOR MagicBook
Pro 16 (DRA-XX) [1] and on the Huawei MateBook 16 (CREM-WXX9) [2], where
both fans are still read correctly. It was not tested on the FMI-XX.

[1] https://lore.kernel.org/all/20261217041858.150099-1-denis@mfthesun.ru/
[2] https://lore.kernel.org/all/UwMfSVQXhOLEko8Ac3H996Z_Q3bSyacKpnV-U-oIhayaJX4MJEnH-5OrEYcmY4a-Waj8n5p2YBddGy3HxW-hDltCosukBqUfIMT-ErLpdA4=@protonmail.com/

Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
 drivers/hwmon/honor-fmi.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/hwmon/honor-fmi.c b/drivers/hwmon/honor-fmi.c
index c43a736b99ed..a72d66006c23 100644
--- a/drivers/hwmon/honor-fmi.c
+++ b/drivers/hwmon/honor-fmi.c
@@ -2,7 +2,7 @@
 /*
  * Read-only fan monitoring for the HONOR FMI-XX.
  *
- * The firmware-provided \GFNS ACPI method accepts a three-byte buffer.
+ * The firmware-provided \GFNS ACPI method accepts a four-byte buffer.
  * Byte 2 selects fan 0 or 1. It returns a status byte followed by a
  * little-endian 16-bit fan speed in RPM. The method owns all Embedded
  * Controller access and serialization; this driver deliberately exposes no
@@ -16,6 +16,8 @@
 #include <linux/module.h>
 #include <linux/platform_device.h>
 
+/* Some firmware versions read bytes 2 and 3 of the argument as one field */
+#define HONOR_FMI_GFNS_ARG_SIZE		4
 #define HONOR_FMI_GFNS_RESULT_SIZE	3
 
 struct honor_fmi_data {
@@ -39,7 +41,7 @@ static int honor_fmi_read_rpm(struct honor_fmi_data *data, int channel,
 	union acpi_object input = {
 		.buffer = {
 			.type = ACPI_TYPE_BUFFER,
-			.length = 3,
+			.length = HONOR_FMI_GFNS_ARG_SIZE,
 		},
 	};
 	struct acpi_object_list arguments = {
@@ -48,7 +50,7 @@ static int honor_fmi_read_rpm(struct honor_fmi_data *data, int channel,
 	};
 	struct acpi_buffer output = { ACPI_ALLOCATE_BUFFER, NULL };
 	union acpi_object *result;
-	u8 input_bytes[3] = { 0, 0, channel };
+	u8 input_bytes[HONOR_FMI_GFNS_ARG_SIZE] = { 0, 0, channel };
 	acpi_status status;
 	int ret = 0;
 
-- 
2.56.1

