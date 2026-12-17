Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536602;
	b=H/nuqXhC8ZHrQasxNxLjv4LqWWzo6MIR2yA0HJWzHTQljKPgCYHcmXLeBoqK/7aokxcN
	 Ac5HgkP6V43m8uPFIqe99d5GJa/4wRW7bjurwJWfdRAAvADv9tc5t5w/Q3KuyqDuqQtRi
	 gQXRDYfhofmVjXKvQJ5zzAqu9ZbOxXF1iSSgK5cvIH2MYeQyx16Zwb5ihUfbwtZfpvxWX
	 OFCeHfy2+wjS8CaM/+BDGPKpws/GROZsKkH7MalP/yBJUGDDUI+gqzDMXV3Y0IP+PG7vm
	 Vayi4B8Z0Xm8J/JgeXvSB+dTwMZL0LH1k2POb1rY0fDtdQL7yg6LxITgClK7ZPgNL+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=O80fTwRBrpeP2UhApjJ4cuMGzcYVvJo4SNoUDCcUEkw=;
	b=1lj7YBToCDoVJzScGuJ4w/6bgi4mM7i/Xv7+NGZh6jZqb87+TfU6iyU8AWYzSd2zf+W+
	 hxHQKqPzoDSUrDffUdiC3BOuLmtfIPZqe2Ag/u+Dy7gxh03DlaEdB+xWWt8ooFynJVkrx
	 FKe5HltvUdYXINsHf6yKlrJgDeV92v9PS1eWePSlg04kAPiYPSH2MMaP7xv2G/nW3mk8c
	 90LpG8kFz6vHZgbQi7JOsoiRHm/Uc+4eTx5ipKhNCBRrjNSLW2Om/gZiFfwzUooqa5jcR
	 ld/x2osxeWcHEqhyhZbnb8jQeEeZzkUxO1p1ZQNr1r2dU5tnJUKn9EBL8TgV/819vBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTPhyH+0;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29487606A31D
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 19:43:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29487606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTPhyH+0
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so637551f8f.0
        for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 11:43:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797536601; x=1798141401; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O80fTwRBrpeP2UhApjJ4cuMGzcYVvJo4SNoUDCcUEkw=;
        b=fTPhyH+0WjXMt78W8AOH2e9WVlMo0zKrg1I7KHd2sgj3HFQhdUb25clMlWOXWHjYfS
         lNsQ8pLyzUEIHaQdSKUaQIQbD65Av23rXFo7cJIMsQb5XdfbMf8M5/ugBktlyRttoBcf
         AHTgQ/S0u5zE819cCsCIU6XqqTD9+Da4U6sdTCC7m/x3ScihRL42TuBf/Z8tCbATbdEg
         gMSwCfzUzNRrVknmfGD2vRrMsPsgJtjjNJMXUFn8Ix9rUi4hoBGPOJ7oMU6D6NtGPuE5
         fuTXO8k1mLYqDwtOyPCyzhy1X2fsXoQEm+1owqB92Ahk8Pb5UsIZxGsJ8BW0Vncurify
         T+Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536601; x=1798141401;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O80fTwRBrpeP2UhApjJ4cuMGzcYVvJo4SNoUDCcUEkw=;
        b=Ttg1ruEj04ykbj8lmwAGM2exPzVNSeb9DKRU8vWR23uQEIMUJWI0Kyc4EG9fY4Cj0+
         +fnqdJx0uZ0kOsnDM5hnRliAXJv3prI+fxT8b6Vu4mBUufKWrrCw4KyS8UcfXB+k/YPI
         Yfp9M6GnnYY9QN4eBnlHAjjqcZqcLqqODgPDXosftTUy7HvFD2DplwmRmzbatpck017u
         tGBMJjFGIIj+ckWMLgIMiZLG5ashg48K1H4qEIj9R6oIzeZc20Vur23S9id08iG5QzwD
         7InTDQi2r8/XXrHzBxViochBETmMobpWxFCpl8mYMn8RM5/U4CwEUWvwyP61/ZERo/46
         WG0Q==
X-Forwarded-Encrypted: i=1; AL+hErFQsjQQwKVY3VsbGq2zAQ7SW+OuNIEaqaafnqRK+6zhmhuSV0P/dABwKucNyo9GiHPznJDYT3jIe34=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5yC9vD4w/qoFDcgsKgor9QskoP6BagvfjFzcjPKP5SFN31toQ
	V4i6ZULMIv+UiCDGODCpye55kEhx/2rGwM/GajPoP7q3MXvbz30FqBl6
X-Gm-Gg: AZFdTZccFu2bnnO+1NX2LSQHsKUal30/iL7kN6TeV8IwarXsIdmPUONpDwIzG9XPa1Z
	49Hw06pxiopuFBDhPzIC6acTprauP4bWRl4nK2vGAmPknwlHG3yU82okX2sZbnwI4d0ww4Xe7l7
	yDbYxJToe0jX6fws/n09nPGPcyEbs/IQkDdR85sc9F3LislVchxIy2rdtvcvcPvNwQw/v0z6RS9
	iPMsPOxaCU/g5MTmHcvNgVSmSNp6yGXDgNRCfKFOTwmpJCSVs2kI8Jh5yqEQan9hVrHZok1vA0/
	WxspNtDX0dUhI3QHVnUDBO4dgxGN9iIXG8m7luvBJqF7ECzYLjDb2Krg0XWT6nIbJEStyRAGjlN
	Hi+bdRay0BDqOsTUg9oBCbTOZjXW7kMndCywRPA5j/WdpclzydcwtQp+0SyU1EVztXY1gMVPqk+
	3NGL4M78H4blAUM6P11mVJxl3U004RlKe8iOTDJzJzGNMbeDASykpCrBAp2p5XYZsKKjDMVDtPM
	Fpdwxh6hH1C7aFofa2fJquiX5KtP+GJyhkv5Q34lP40xotOTFajX2qqPL2jxD9k+YKQAHjkh+0f
	mhZEdnfuSJIm4TGM//RqomdhxYfH6NwkID23tZKmRRoi4owF6dlaJEtmOn29e8CHyoAHtzugZoi
	ZdWejIFjvV/pgZ3CTjiIXxKLcv8tVzdaE3MJWAG27SD7SWCxGOTtIgnlJrJPlmYXnrox0vnBGnN
	TClfBn8zQn8Aa1VfF1vJ+aCU80HxSIgF2Y7+w6seQgjSRQXg==
X-Received: by 2002:a05:6000:230c:b0:4ec:fa6:295b with SMTP id ffacd0b85a97d-4ec1f76f589mr5198146f8f.52.1797536600611;
        Thu, 17 Dec 2026 11:43:20 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm16273088f8f.4.2026.12.17.11.43.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:43:20 -0800 (PST)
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
Subject: [PATCH 2/2] hwmon: (honor-fmi) Add support for the Huawei MateBook 16s
Date: Thu, 17 Dec 2026 20:43:16 +0100
Message-ID: <20261217194316.20917-3-christophm30@gmail.com>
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

The Huawei MateBook 16s (CREF-XX) has the same \GFNS method as the HONOR
FMI-XX, and two fans. Add it to the DMI table.

Both fans are read: 0 RPM while they are off, and about 1800 and 1700 RPM
with a load on all CPUs.

Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
 Documentation/hwmon/honor-fmi.rst | 3 ++-
 drivers/hwmon/Kconfig             | 3 ++-
 drivers/hwmon/honor-fmi.c         | 9 ++++++++-
 3 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/Documentation/hwmon/honor-fmi.rst b/Documentation/hwmon/honor-fmi.rst
index a42a1dd532e8..2feed0488b9f 100644
--- a/Documentation/hwmon/honor-fmi.rst
+++ b/Documentation/hwmon/honor-fmi.rst
@@ -6,13 +6,14 @@ Kernel driver honor-fmi
 Supported systems:
 
   * HONOR FMI-XX
+  * Huawei MateBook 16s (CREF-XX)
 
 Author: Nikita Dubrovskih <testname142@gmail.com>
 
 Description
 -----------
 
-The driver provides read-only monitoring of the fan speed on the HONOR FMI-XX.
+The driver provides read-only monitoring of the fan speed on the systems above.
 The system firmware implements a ``GFNS`` ACPI method which returns the speed
 of one of two firmware fan channels in RPM. Embedded Controller access and
 serialization are handled by the firmware method.
diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index 18c682e1a475..9faa06d632fb 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -2871,7 +2871,8 @@ config SENSORS_HONOR_FMI
 	depends on X86 && ACPI
 	help
 	  If you say yes here, you get support for fan speed monitoring on
-	  the HONOR FMI-XX laptop through its firmware ACPI method.
+	  the HONOR FMI-XX and Huawei MateBook 16s (CREF-XX) laptops through
+	  their firmware ACPI method.
 
 	  This driver can also be built as a module. If so, the module
 	  will be called honor-fmi.
diff --git a/drivers/hwmon/honor-fmi.c b/drivers/hwmon/honor-fmi.c
index a72d66006c23..d5184e1bd3ec 100644
--- a/drivers/hwmon/honor-fmi.c
+++ b/drivers/hwmon/honor-fmi.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /*
- * Read-only fan monitoring for the HONOR FMI-XX.
+ * Read-only fan monitoring for the HONOR FMI-XX and the Huawei MateBook 16s.
  *
  * The firmware-provided \GFNS ACPI method accepts a four-byte buffer.
  * Byte 2 selects fan 0 or 1. It returns a status byte followed by a
@@ -31,6 +31,13 @@ static const struct dmi_system_id honor_fmi_dmi_table[] = {
 			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "FMI-XX"),
 		},
 	},
+	{
+		/* Huawei MateBook 16s */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "HUAWEI"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "CREF-XX"),
+		},
+	},
 	{}
 };
 MODULE_DEVICE_TABLE(dmi, honor_fmi_dmi_table);
-- 
2.56.1

