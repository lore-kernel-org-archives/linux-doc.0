Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133014;
	b=V36J6FuRdor4wnuQbPA7e9JZipAemkKLXwsPQS2gawcEEZxxGc8Fs0o0MkhFvvqq54XS
	 Dq9ZBsNdOHxdb8LqjmkrcNyzh+lFA9OQcxkEQxiI6AH6Tis1rgk1t1E6mcr8BQhmeX1SQ
	 2IrNsFLcC2uWAuyrOLjFeM1gK4rRjLMSxU0EPv+KZOryp+gP2NN6X/1BpZxuz0R8rCB3H
	 EXvBqIsYXihj+GtgxwtumBcZlIyw55KOQOV5pvlOAASvtAqKGypir1m/auMda+3RaZjan
	 TjeE1RxpHnynFMbbqpXpj3tsv54/Am1dIZCQTGRcAEkn8QzE3Bnh4KR84n5dYv9s20A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=OYKrYmmWh/u7fNY32kPDWqe9RVRTzSeVsi06FJ4AiuQ=;
	b=KuwiPpWPnU9dA5vT2dCXdGzVgRemZGef97IEgqqP94Ibr3aY8cm3HudhusOXHxjMe2lI
	 X4F4Wb1ebMNdOs6QCcko8HnWg7F9SfGvFOWjWJAlf6PwkhsbemBsi64oEFUn7Z7CZsRi2
	 kwz40P9BY8byt0FlM0UtgBGL0pJdEZtjcxuJRNDLNqvIq5w3rspx4nHutASo5ePkiEq0R
	 XVIx0hELWZkLwj3Flo6prSYXxNaqyW91Rk+HK0bD3m2du0FFPDpHwnqjrITGInh5Akiw+
	 76m3TNcJdNGC1MigcGopT5pGt906ZqFzR1UN4HuqXU6aknrfK41Mi0yitxLnCToZ9Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iZRtaoFs;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB52606A325
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 13:50:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFB52606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iZRtaoFs
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso83995345e9.2
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 05:50:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796133012; x=1796737812; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OYKrYmmWh/u7fNY32kPDWqe9RVRTzSeVsi06FJ4AiuQ=;
        b=iZRtaoFsEyg9K+08ob/xm2zwN1iusIGwkY1bNR6RRNi6U7FuFgY6bgmVV+nTiNy6VK
         kwKXzVM0FYzXZlFIEqaN+AgYQfcXFQ7plKwYoUO1szpkK3h2LDc16o0FtS0SzSYUgulR
         l3u3PkdvBUXPviVXt9wMxtDwKjlmKlQUjMAoziuENi/19uqaIk8d4bVFS2FhbLrHwOr6
         rEZP3fhgjFcGHRYbxKdoTIev/IN2xY+nDYAjm213Crekd50wIXC7dKbORaZQGWrTxYtK
         oQ7YU0D7r2268WpumS9STis5hp38gk3LPLljCEob1G07f/ls+Captgh3BH3psrlbCfsJ
         0Mhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133012; x=1796737812;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OYKrYmmWh/u7fNY32kPDWqe9RVRTzSeVsi06FJ4AiuQ=;
        b=1hY+EBONdNWCi9igbvhnl0dWNs8FbEzYaE3FhLyP3IaBJ2lwGcOL2l4E5Zkb9jApUX
         oS1FarR+Himo5wVqubNfBtexxaGGpxTThgO5GsVLwvCwndWTAUBZ40yQlKtM2MUG9noP
         q5nwZR1GK4tnmaUgMEjKeOpFd6orY3eQpQ2Xgtz8ziQUbn/xVJR+DoiA9/CqTBEC2AwE
         jGWdxI/ZGnMv5gnFUuDOwVb6UnMVIhajEhpOUsdEBoVCWt6A6aF1FJiAJvxiipb3a/Tc
         iYnAtABCr9tzgTQhtkcbg8HJCa/600K4fHbrlK72I41QY8KerrduhUVUnpvZnYsSFqoM
         dJzg==
X-Forwarded-Encrypted: i=1; AL+hErFO3gYe4JBw88pmX3mDZd0DQVjinLNnnwaUSXH8g2Is8TDZ5oliP46kvZWS/rjWqBXbvsKZBvtO4GA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Qvb8hTpTsH7y1O7hevqephLRaJYFPdRNSUGMO+5eIbnJzGoRF
	/AOALmnZtIyhWo36aE6IbLYpcXUWZqSLRmZiH1tenttuuJ+crZqLU6qj
X-Gm-Gg: AZFdTZdwvv2JI6xpmPm2osKHANN8sYUg1+j9n2xg9xtIBM04fjGTeQqdFX0Zl3V3H6l
	qQO57cmSk1dZYU7nyccvpaNA2QQEu8eP3xMIypFyfQVLnEJ6AVfniJxb+UB5OCjstYSgnXzQfhp
	wZqv7H2m4hIStjYBpQaAd00M2U8WeoikjJpzGmLC1I+42VHhPHjLiOjy3p212/IO6NEUYzvc7IW
	KeIGMaZ5zvmSGwFT+g3ASOD4k5XHyJS7ayD6GpSuK73tQN7JbFoE5Syez1A0JgEChraTj94kAQq
	30Nm+Gq8Hc5IpqHFaTCkBy8Tl5Jkgboz1oe5gh1UCr6QqLaPBaOVmXHKJN24M8qIaWj5db5X+aY
	Fhw8tNRc9ZygwCVbDhVtjxEjHVDqkuZq70mg10gmj5wIPoXyhWVkq1noVGSJ/Urkh+hdEdcH9pd
	LG7qN6nCRTyMDFYh6Kj5fpjHldrmO477A0goH/wadn/e0/Fi6bSmA1JS5S+2IwD0NkbCJb+qWqn
	ssgpmKQGsZlzrFpr+GK+2eIk2TY9fCilkEFOhDpzkdfVzZGaYNEbzFjVRZU+FuXlBmbcMiL21PB
	MWVcqyb2ceOE1uVI8e5hhK5h8bFqjj2nfgZkr/OdrZnHB+9EYsB1YiQJUM/GB8trXgtzQqCYgC5
	RUb+NUVNbiyhxPch12sZH5uc40SHl67UVK7hQAQ==
X-Received: by 2002:a05:600c:530f:b0:4ba:6d8:dfad with SMTP id 5b1f17b1804b1-4bb88811eecmr698148725e9.14.1796133012120;
        Tue, 01 Dec 2026 05:50:12 -0800 (PST)
Received: from zeus.unificl3slsbnxe8mz.com (212.71.14.70.adsl.dyn.edpnet.net. [212.71.14.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8533579csm861351085e9.2.2026.12.01.05.50.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:50:11 -0800 (PST)
From: Sander Speetjens <sander.speetjens@gmail.com>
Subject: [PATCH v6 0/3] hwmon: add Raspberry Pi 5 PMIC driver
Date: Tue, 01 Dec 2026 14:49:41 +0100
Message-Id: <20261201-hwmon-da9091-v6-0-3e08054ea066@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/33QS27DIBAG4Ksg1sHmYSB41XtUXfAYO6ixnQJxU
 0W5e2V7k1pVdjDw/cxwxxlShIxbdMcJ5pjjNOIWqQPC/mTHHkgMuEWYU64YY5qcvodpJMEaahj
 RFsB6FY7QHfEB4UuCLt7WuPePbZ/g6xpzLFsRO5uBlATQolMpl9zWdR9L9QlphHM1pb6+XF2d/
 VCf43i91dvBcqce4Va2KlmWVR8LGmwukJan12A/DUMsLdJBMnDWhM7qIKh11lGnpdQUTKcVlUI
 paKTDS5OnmMuUftYvmNna5f/Tzoww0knZUdsZr6x46wcbz5WfhjVo5s/Y7DAnlATlFW+45tbAH
 otXWBBKmDRSUSGDdnKPm1e4IZTQoEA00gul1B7LJ8zVDssFeyE1ddYw8Wfmx+PxC6I8O9xBAgA
 A
X-Change-ID: 20261117-hwmon-da9091-7aeeac6d8ef8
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3028;
 i=sander.speetjens@gmail.com; h=from:subject:message-id;
 bh=oO708dWNzygNA42uRG4ZcNchhtfASw7+nbyfYSJAhK0=;
 b=owEBbQKS/ZANAwAKAXjNeEUMBchnAcsmYgBrDtCTW5dbCfs4ltJqWuZDWQ5dNt5dSqSMig5iP
 dabSjV8NUmJAjMEAAEKAB0WIQRWUkqLABoRw+7JUQF4zXhFDAXIZwUCaw7QkwAKCRB4zXhFDAXI
 Z+OZD/4i8HhJMye5Kw0U19KOKHZhcikAAg1jadw8K0+8Woz+lZzQukopXMsze5hV5TUZ6ZrXydz
 xWCrf2tyP12rtd5TtLkgtaXsN+CGGBeVvf+POGtQZSKWT1OSLesr68zDnaagAnPWLGoA0OL/vfg
 JCNtV+IEOjAeQ4QraeOv059cq7cDgtJBJLFr0bBuSUXVqNCw078R9SREkLAIQZdg/vD+bfe7ToM
 gXIxM+zsEMnvvAIrvU06U7Ie6V2u4o2C1/a0BN2BjAz8m5WnL9UStM9/GXaNUWBPyx7ksgysBR0
 dZZWbkI6el1/PSQ2bh7839u4sl3Wb6k8guJwI2SnRACFfkPJMOFD+ozbnXA/32cJaVHUVfjef2U
 1l15rAnnSb7RKkSoijv4GmZcApSSl2dmcvieR0McMpszFdIP4a4eBJzSbl0cEYetgKYrNFnhj/g
 +9ax0PH9mzEi9AosybgMPAJr56lygUoAg9KaBeBbMFBeF4AwGVduiufVTFZFnqG/jECvcAdHwVJ
 0LeKmkzW/evPkgEFddtMbu+RAnm/uf3iexj753JKCGAoMnj7HquvPl3feJhCTAdQ1LljumxSLi1
 LQHBdugJoX8K21OZTSPmEH7LdWcX6v3Luvtab43UjBX2Fr//9k8zgIg05e9uZ+4k1cml/8yYb20
 DxXX5dS2lDidtcw==
X-Developer-Key: i=sander.speetjens@gmail.com; a=openpgp;
 fpr=56524A8B001A11C3EEC9510178CD78450C05C867

This patch adds an hwmon driver for the PMIC used on the
Raspberry Pi 5.

The PMIC exposes a set of voltage, current and temperature sensors.
Access is only available through the VideoCore firmware mailbox
interface; there is no direct register access from the ARM side.

A structured property tag (0x0003009f) was recently added to the
firmware. It returns the ADC values in binary form (index + length +
array of values), which is much cleaner for a kernel driver than
parsing the text output of the existing gencmd interface.

The driver follows the same instantiation pattern as the Raspberry Pi 5
RTC driver: the raspberrypi-firmware driver creates a platform device
at runtime, and this driver binds to it. All channels are read in a
single mailbox call and a short refresh-on-read cache is used.

The sensors are exposed through the standard hwmon sysfs interface so
tools such as `sensors`, collectd and node-exporter work without
modification.

Dependencies:
- Raspberry Pi firmware that implements property 0x0003009f
- CONFIG_RASPBERRYPI_FIRMWARE

Tested on a Raspberry Pi 5 with recent firmware.

Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
---
Changes in v6:
- Add a check before registering the driver
- Log mismatched msg len once
- Remove goto
- Add a log for the initial mbox call
- Link to v5: https://lore.kernel.org/r/20261126-hwmon-da9091-v5-0-0c3570ba9133@gmail.com

Changes in v5:
- Split include into a separate patch 
- Move the firmware registration before the driver
- Link to v4: https://lore.kernel.org/r/20261119-hwmon-da9091-v4-0-0d6e345c3666@gmail.com

Changes in v4:
- Fix sashiko reported bug 
- Link to v3: https://lore.kernel.org/r/20261119-hwmon-da9091-v3-0-15956035d7b5@gmail.com

Changes in v3:
- Fix sashiko reported bugs
- Link to v2: https://lore.kernel.org/r/20261119-hwmon-da9091-v2-0-d6c624272a9e@gmail.com

Changes in v2:
- Add documenation
- Split firmware in a separate patch
- Remove DA9091 mention
- Remove extra lock
- Use 64-bit jiffies
- Remove lookup function
- Link to v1: https://lore.kernel.org/r/20261117-hwmon-da9091-v1-1-f55f0af9c6a3@gmail.com

---
Sander Speetjens (3):
      soc: bcm2835: raspberrypi-firmware: Add PMIC ADC property tag
      firmware: raspberrypi: Register PMIC hwmon driver on Pi 5
      hwmon: add Raspberry Pi PMIC driver

 Documentation/hwmon/index.rst                  |   1 +
 Documentation/hwmon/raspberrypi-pmic-hwmon.rst |  49 ++++
 drivers/firmware/raspberrypi.c                 |  28 +++
 drivers/hwmon/Kconfig                          |  11 +
 drivers/hwmon/Makefile                         |   1 +
 drivers/hwmon/raspberrypi-pmic-hwmon.c         | 300 +++++++++++++++++++++++++
 include/soc/bcm2835/raspberrypi-firmware.h     |   1 +
 7 files changed, 391 insertions(+)
---
base-commit: 7d51eba9dfa7d30abab0b75570e9f7605366e45b
change-id: 20261117-hwmon-da9091-7aeeac6d8ef8

Best regards,
-- 
Sander Speetjens <sander.speetjens@gmail.com>

