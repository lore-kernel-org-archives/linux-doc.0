Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154168;
	b=ALkiGWq9a0aDQgmj8MP4e6THzIQhvZG1XoF8tze9Vz5ibjtabOAY2TnrqJ/sQKkYCCOr
	 suENBRC5IQZS/Lvubbsa9O6FJ86vQSwQeza/1eIUHmTeDuvHwc4nWzDurXgnaCIWmTlaW
	 tObD9rcGITr+ig3jfkZAI0QkL960QTAM6KjyDokKmLERnYQFbu7DCQ3opOxz6tOBoDNBl
	 AtxjfTfjy5ILAJ8Q26XeYSe8PslVSCWbcnD9KoW46z9r9X1+pA38z/II/R3YFu14v5/jx
	 zvB1rkkVwIHWykYRpmo8aDCf4CLgT7D1QS63KdYyPGRB3lWA3NaYaak8E1ELpXeK9Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Pgy/LqViivjz+vBeamFRAxJjrlPLa2NnrUA8TY0Ipuo=;
	b=fCAFAGCcMA36/HvY+2KDLKpMvphswTFSNsiSyUsLxGj+XCCpFf/lEPHhIoj5rwTHrT/x
	 HiW0PHzMvi9F9McVFxpvroLVCnkXJVgZuVLTNtHCrG4tGagwCX424D7+C9iOB31dp5zts
	 9ANN0qSoZxVeJmsz24dQmsvrptD/kf8E8JLqqKhk9rgyszd+asW6gvctqZiBSoj4W4gOE
	 Uclc6bz+8gfG5GNihRJdIJFkUM0U++6qwjpHTH9A003CyiRJqzzkkBFDF1B4Oyee1gf7N
	 OvrHmkxqqeSz8S3BXCKaSMcOYjPKTZBdaEfaKHbbyH5nNf1LmBggm56rm1rpGirYHiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=saRVD4BZ;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 016A5606A33E
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 19:42:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 016A5606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=saRVD4BZ
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso87484675e9.1
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 11:42:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796154166; x=1796758966; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pgy/LqViivjz+vBeamFRAxJjrlPLa2NnrUA8TY0Ipuo=;
        b=saRVD4BZ4i6LN5JhJPStRD+AZAKeaZPRwyNbF/yfrvv+HPBZvz5zEHMhhL2StAfTqZ
         9nFF5wMuufwRlwFHQpGRurcHMWE6l6ge+shkWogfhl5JD5ur8eAfzhFLXrBpKELmjyQR
         +kZ8zdQ22WkEG8Z/cRBXVacMsOfQUnHOp/Nq8DEk18aoGHIxCkvtJJAT2nlOzIRlff2S
         kYXA7F47bsaw/XZ0oijCGf5bz48efIKNKmCaJ1mI4i9tK7P5vuF2xGlzolL6vj9fPLJn
         iRM9JMVdxJmYYg7BQ4s1vbunNK3LwNFXHrMC7xpo7jPYfJMHwm7Y8N91XxtXWe8LbxXt
         NjFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154166; x=1796758966;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pgy/LqViivjz+vBeamFRAxJjrlPLa2NnrUA8TY0Ipuo=;
        b=Q5RuPLGRWbXU00tuZY7OLMByzbDkXg/ws23dF6ap1r9lTEG82XR2VAhDoK16MgfY82
         2/1oy06SGOu1KTYsw9i0fX2XkDuu5IMZtVasHhUGGcSbbMZPBwGvYJc57ajJESiUIWqF
         /O5Hm1hUsLqgrhG5+uyNlirCUrMbgzaIxdvTmmD3MyXrmfigPP+BrVeC0pC+fFANRjls
         jd7ItVCplYnenzf2Kyb8GipFqpoFj+JkuoVYCb+5AI+ivlwvCy3FxAfqAm6Nc3UAFR1h
         wKSkEqFfREQQ62YWwqyLazpaHmRGevFCF2+MqIorMPQ/gtLUxdFq3ibBDXsg+Ecc9Plp
         FQbQ==
X-Forwarded-Encrypted: i=1; AL+hErH71EbLGZ8kMR4h/lB+ZgSY06h5AOfYxis4ju0DE6s/rsZQg9yBBleNRChldIeLGq+HFmwzczYSgIU=@vger.kernel.org
X-Gm-Message-State: APuU4Z88Z5jRJIseOVAdkWDnhVDrJu0N2b5DrtQ/92h7lUIpLR//UcGr
	UPJRR/r1JrWnC2/ja1gSXsiD4Ea8xigSHE/4988lyVBlF6E1oJm251cU
X-Gm-Gg: AZFdTZeWmJk4ieEkFsd7v3/WK/DNKsbXG3wKQRucU/56RWb4AHKQKFQB+OsoMHOHxig
	FpX8l0cnTL5YP6jKt+CAjRbb60UwVzbAa50nyVIU6TDN+fB3SE/+nzr83HM7trS3iK1jjZLJz3v
	CcF5KBnDzpRRy9fbEDsaLythw1Pc5EtgjUBHgrjM35fYaJA8g3cjIn1kc/8xYZyWAbL+fqmkpor
	UZyoqqT5rEMjHPkO8FXxk4tZCaHWvrvhw3PJtbxc7OKuvr6VTVmDUDwMddf+1+jpetjuAr4A+qG
	Y41oXTD088TDbNyJ1Mu7MdzC9mHuAPyivoraTw/OCpCbNdwK67RPM7bjK/YdAJKGionwRGbJ8bi
	7GTSap3ywHw5Dctb0HbhLg/SNgnXOV6hp+oUhE0upOSk9GSU6juU9vpUOBw+YbCYzYIkqD3jbKS
	CPWrFPltwK3uuBST8J1f4ak9ptZFVwMwDfDQIiDp0C6BRLBAZbLLzNsAFFJXBxnGMIrxB2RfEuC
	NgitmtOJiMM75vbxIoXePSZlR8hZ0pV0PuHOjIK878SNECwxqVNBqXAOn5RF5dUfeGXcOmkIbAc
	giBU8fgOiL+jpEGb8SIr+VmszzoTCLUGovg4iPXIJaO1kr9ksEaWPeOEugY2yWexxbe/TGuLBfR
	DSYFHrMhprMLMiIk=
X-Received: by 2002:a05:600c:34d3:b0:4bb:c483:ecb2 with SMTP id 5b1f17b1804b1-4bbc483ee3emr177618165e9.2.1796154166217;
        Tue, 01 Dec 2026 11:42:46 -0800 (PST)
Received: from zeus.unificl3slsbnxe8mz.com (212.71.14.70.adsl.dyn.edpnet.net. [212.71.14.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865b1sm1056160715e9.5.2026.12.01.11.42.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:42:45 -0800 (PST)
From: Sander Speetjens <sander.speetjens@gmail.com>
Date: Tue, 01 Dec 2026 20:40:51 +0100
Subject: [PATCH v7 1/3] soc: bcm2835: raspberrypi-firmware: Add PMIC ADC
 property tag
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
Message-Id: <20261201-hwmon-da9091-v7-1-cfe7a426f645@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1334;
 i=sander.speetjens@gmail.com; h=from:subject:message-id;
 bh=/iUxca9FTu0bgiQQeq8SBVCAGFP6lu621MvCErbuE0Y=;
 b=kA0DAAoBeM14RQwFyGcByyZiAGsPIzSjVL6Id61J8eU+GtmMGTlMYAnO4nScpKchTpkjucpSJ
 okCMwQAAQoAHRYhBFZSSosAGhHD7slRAXjNeEUMBchnBQJrDyM0AAoJEHjNeEUMBchngtIP/2A2
 wjGXNGaEMYw5XAxHitCmwEoM4GGCBO2pG6BjOBdjhtiR+Aw80mfF0FJpO1y2OjmIqIjhDU0fhf2
 UEzF4Z5RnRIi7oFdEhwiXFIOTMsoOrpWx+R27GGohabCf+XzQEWCO9Y/azVGjAI2XAoAbWqMZy9
 vZ7Ku9fZaee6ilYi4zm2NbdHHThs9jKlV4nbS4nQXTuIYr6S4sO4PoQRX9aKPDOF96Hodx4Pt2S
 veEmNV+W+YS7I/wwtY/QA/se30pOtIp1SB2jkUcH4c3S1k8DPg1MAROYGy/5JdrUdwS05J3obsJ
 WeSSt2GS38oGEiJndlJu0uNf5DvVS7X3p9VUBOYEisY335Xjp2xV3RhayQDuzynH6/noLCedqiF
 QUCwnDEzCC6xTzO094dF+Sh4157hF0peH3lSC0j4XZztE7l1kLADtMmDRNfhOAxJHlx27AKwWuZ
 +kIpdoFUzJ7+uAYUZYV6DCvvJs7Y6/zPUPUMyDMP4HTu/eX9Y4YKctTUZ3PtZNOC7XY4Y+mDIR4
 rWvlMwnuaxo63AtzyQjV5bHDJ8W5nzaY7cXHsP6oXgf5co6VZeeJbP1DwiekVmnLkG/nHSSYr1k
 U0FQ8p+bUvZvqvrYFvBNDSFA6gXlPZxRj1x7/Zp5CYGX/pFoPv0/GHsnqA6sqGsd3j5jegl6KLv
 oiYzD
X-Developer-Key: i=sander.speetjens@gmail.com; a=openpgp;
 fpr=56524A8B001A11C3EEC9510178CD78450C05C867

Add RPI_FIRMWARE_GET_PMIC_ADC (0x0003009f) to the firmware property
tag enum.

Recent Raspberry Pi firmware exposes a structured mailbox property
that returns PMIC ADC readings (voltages, currents and temperatures)
in binary form[1]. This is required by the upcoming hwmon driver for the
DA9091 PMIC on Raspberry Pi 5.

[1] https://forums.raspberrypi.com/viewtopic.php?p=2391319
Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
---
 include/soc/bcm2835/raspberrypi-firmware.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/soc/bcm2835/raspberrypi-firmware.h b/include/soc/bcm2835/raspberrypi-firmware.h
index 20141eb2cb67..90d7b66b96e3 100644
--- a/include/soc/bcm2835/raspberrypi-firmware.h
+++ b/include/soc/bcm2835/raspberrypi-firmware.h
@@ -84,6 +84,7 @@ enum rpi_firmware_property_tag {
 	RPI_FIRMWARE_GET_REBOOT_FLAGS =                       0x00030064,
 	RPI_FIRMWARE_NOTIFY_DISPLAY_DONE =                    0x00030066,
 	RPI_FIRMWARE_GET_RTC_REG =                            0x00030087,
+	RPI_FIRMWARE_GET_PMIC_ADC =                           0x0003009f,
 	RPI_FIRMWARE_SET_CLOCK_STATE =                        0x00038001,
 	RPI_FIRMWARE_SET_CLOCK_RATE =                         0x00038002,
 	RPI_FIRMWARE_SET_VOLTAGE =                            0x00038003,

-- 
2.56.1

