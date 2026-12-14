Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259289;
	b=uIOmw0QBNvOu/32fsqEh9CjE0wCWO827AkIBG2ccwSlhoUEvoTs+aAquc9N/YRdCcV0S
	 rmGC1Daq1vascICfz8TS+TWvVXy2XkS7hmGcJWWlBMRI3snfItg3JP4NMvNVoSdtawqGn
	 xWAAg1qmh0TPTrRloijUkr47BOcqVV5NHmnSGNmLeJ1F0brFZVnbLTXJ8gFeQXJFg9y5S
	 S5hzWOI2D9Tg69oKG1emcoGB94M9oU4l5RGg7nkEbvh2rFUcKBjN89M9uE49NFIF0sWTq
	 F5aTSIpja2hVpP+RNbYxR7qStYZ2GUUNbWxNXP7bEVT1TqNMVH3IV8NDjT8kSKmwvjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259289;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=02LPja0nqZRPua4df/uEj0fPrXTg/bv7PRAc9TAlgvQ=;
	b=M0xWguOiQeskgcdkZ6bSn6amyVhkbdf5+YGoffClT5G82SE1/+JTyxExRFhjrHU2HS5t
	 1Ip7wjh7ihu5RV9WLrrRF8XTIOGBJKvhukFTQhcwsN8gWv7hIZtaGFequYs3WL57Y2hV4
	 K4tUG9EC1PwyiPEVmEXDYtH0BpyxCECif9CMEahqLqDtvgAl5GvmP+TrneMXAAdxGZmaU
	 vxs4A505s4zVRTyDzWkMo6Bjygine5ujUcVYREAYrhMI6qOHOAi5vkSUpDuPQq7lNGlJ8
	 DxBZ4kgrYEcObJEQkqGU+XeDK2eGCRjNqFtCJcYgU1j2g5bf5DQZnlv/Uch5Wz8PihQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DbGIZqdI;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B30D5606A32E
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 14:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B30D5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DbGIZqdI
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48e47347279so2121625f8f.1
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 06:41:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797259287; x=1797864087; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=02LPja0nqZRPua4df/uEj0fPrXTg/bv7PRAc9TAlgvQ=;
        b=DbGIZqdIOUS6stDCTKJ6FqjolhLRRxCp5pnD52V8p/uAhjdoFDGT+K7Va+XZPGWWoS
         lYyIsmjGV0cVQwqZm184jZN/bWhDNLsiQT0x/ssWYbizgR/Zk3AoDEWqXmrw5b1cedx2
         KKeE+XuKSIEt43WCX/ArEXtQJjOuJ1DBvVzms/b/OGIh9xZsoYqoMS6uK44aSQziWkZ+
         y90KEeSRhhXFpWdDz2J4fhwUIzyz98UbvpZ4tmZv4peH6gQfeH13JzPpILmfWqG9lM//
         VIFH64tYNPCoeCE+OopsIO1bZ9juTIeRgY013w2Prx642eehqN8KjHTwG9X31BZ6WOJN
         3YDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259287; x=1797864087;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=02LPja0nqZRPua4df/uEj0fPrXTg/bv7PRAc9TAlgvQ=;
        b=Y8Lsu6Eo9a7JA2xsOeKtY1FVSbhMkXSi5U+csGzslS8ZjoJ5A83oIDVAZw40WZI3pN
         JpkK/DrdkEJel8fxe40u1mxxn9pTH3HrxuRd+roHdBRbgHzh1GLISLSIcact4V0xEn4I
         avL4oQKfgBcm1vwn3hOZUs1uOzGfNql/wHyCZ5onjn0HV8Lehk6iR1y050WHMqZmd8Ty
         aCCzmncL3H8Cgcc3oDqWiMGvNr6YPbW2X6jJ3lXbbf8pBS1gsfbVOJjtwq1894xyORnq
         OD/Mq9OVNpynMRNeR/vawqaql+ihyjnvrsjssgLIsyw/JBEOIlyYKc/EMilzaTDiGniT
         jgDQ==
X-Forwarded-Encrypted: i=1; AL+hErHrYrimin41DmS0xgp/GjZmVJ0z9fVxpLyypdvyiMeD0sJOc2lfOCK2fFYZzVHuD8A06OBWEiYbJWI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyN7bk/SwiAtyZUQZimUTWtVE4/0vN9Fn6xhqOEI/q64CLCIVV
	nimKUTJFhzNFZ/csbV9/0URYQEfzAGe3ZF1+7aXbaHvDDLXnfVMG3o4fxmZgCRRD9T0=
X-Gm-Gg: AZFdTZdIv47e2R3m1apvUJUVRGI8zGpFTVJE5hW4/blrjf3WG2K+KVYv7ZB23aQlppT
	RepEqn6MwMepWf5/UldzppqSAd2FeYNw+9AG/zHxqTNTRdcYcMzKup+O+YLRwrkq9PB1/u8KkXv
	AcZBXbXLP/xe/Koit5TcegLQs4t4csq/Mi2NUX3D3m+a/V9h55nE3jQNuWIzl5Y/ucaVhFfllwb
	5eghvgcsGt1sR8wd9ccahjemcXsAMe3EPD9AcisCbAk8ade978SUksFHTtwgQvfS9Z5Uim8hZgb
	UjwXW7bCUHFoWCTfmc+TwqnPFhm7mrPQKBbRDR22jwqjxY3MfNQk/mOToSTw6ly5yt9v8LilhIo
	+Y60O1d2MEmtdsu6oLzH8MXRmbfdNiO4+7cOKoD/AYVvmYb9Qc9SiojyZrEiFcWOqqwFbZmJAeA
	e27IxuklKsiO2TWbtAtEiK5zGWNuMjhp/2QICD8wFNIFcxPMukLEMjyNumJMal+CpbbaaC6ppEF
	wfTXZ/xOFvhVA0xDdG2SH7gfE+slzIAo8DtOzBzO+D62RACaOMPX4uO/necjEslbLqwHyKh38Ke
	2AojzsNPSnhHyEzddirxQn+IO4HFAII1+L2uwxZMK7ADlPLOyytQeY68S2Us0iB9Or3jrpF6x2y
	9ZY/+XprBF2+uzMB5QYww2CQ6CI1pLvajr2ReiA==
X-Received: by 2002:a05:6000:2907:b0:4a3:d1d0:a38a with SMTP id ffacd0b85a97d-4e55a8ce702mr11207857f8f.14.1797259287293;
        Mon, 14 Dec 2026 06:41:27 -0800 (PST)
Received: from [127.0.1.1] (2a02-842a-aa82-f701-f108-e3a8-38fb-79a8.rev.sfr.net. [2a02:842a:aa82:f701:f108:e3a8:38fb:79a8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm10951910f8f.51.2026.12.14.06.41.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:41:26 -0800 (PST)
From: "Julien Panis (TI)" <jpanis@baylibre.com>
Date: Mon, 14 Dec 2026 15:41:03 +0100
Subject: [PATCH 08/10] hwmon: (pmbus/lm25066) Export LM5066Hx status
 registers to debugfs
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
Message-Id: <20261214-lm5066h-support-v1-8-d8d49ec150d3@baylibre.com>
References: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
In-Reply-To: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Zev Weiss <zev@bewilderbeest.net>, 
 Potin Lai <potin.lai.pt@gmail.com>, 
 Robert Coulson <robert.coulson@ericsson.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Guenter Roeck <guenter.roeck@ericsson.com>, linux-doc@vger.kernel.org, 
 linux-omap@vger.kernel.org, "Julien Panis (TI)" <jpanis@baylibre.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259274; l=3620;
 i=jpanis@baylibre.com; s=20230526; h=from:subject:message-id;
 bh=lhAtVSbScZ7NcHIL5yjFO/UGj+AaowXhRU/r8wpnmKE=;
 b=rR6EPhXSXE3EUMSq5HR6TT0IVv5bY2Ryp4YnVA6Gc/BUNPV7B0dxaDkhFiyG9ZgHnwaZQ4Vd0
 HrEQa3v0Z2zAtc1keCqZOhAbhUpCr8iN8o6Mo0jeEaotAblm8ctONlU
X-Developer-Key: i=jpanis@baylibre.com; a=ed25519;
 pk=8eSM4/xkiHWz2M1Cw1U3m2/YfPbsUdEJPCWY3Mh9ekQ=

Besides STATUS_MFR_SPECIFIC, which the PMBus core already exports as
status0_mfr, the LM5066Hx reports a second manufacturer specific status
word covering the watchdog, short circuit, VIN transient, EEPROM
programming, retry recovery and initialisation events, and a diagnostic
word which collects all fault and warning bits in a single transaction.

None of these map to a standard hwmon alarm, so export them as debugfs
attributes next to the ones the core creates.

Assisted-by: LLM
Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
---
 drivers/hwmon/pmbus/lm25066.c | 70 ++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 69 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/pmbus/lm25066.c b/drivers/hwmon/pmbus/lm25066.c
index 8f0fba02fe46..1100d30fdcea 100644
--- a/drivers/hwmon/pmbus/lm25066.c
+++ b/drivers/hwmon/pmbus/lm25066.c
@@ -9,6 +9,7 @@
 
 #include <linux/bitfield.h>
 #include <linux/bitops.h>
+#include <linux/debugfs.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/init.h>
@@ -60,9 +61,11 @@ enum chips { lm25056, lm25066, lm5064, lm5066, lm5066i, lm5066h };
 #define LM5066H_READ_TEMP_PEAK		0xc8
 #define LM5066H_DEVICE_SETUP1		0xcc
 #define LM5066H_READ_VAUX_AVG		0xd9
+#define LM5066H_DIAGNOSTIC_WORD		0xe1
 #define LM5066H_PK_MIN_AVG		0xe9
 #define LM5066H_ADC_CONFIG_2		0xee
 #define LM5066H_DEVICE_SETUP2		0xef
+#define LM5066H_STATUS_MFR_SPECIFIC_2	0xf3
 
 /*
  * DEVICE_SETUP1 uses the same current limit setting and current limit
@@ -1061,6 +1064,64 @@ static int lm5066h_setup(struct i2c_client *client, struct lm25066_data *data)
 	return 0;
 }
 
+struct lm5066h_debugfs_entry {
+	struct i2c_client *client;
+	u8 reg;
+};
+
+struct lm5066h_debugfs_reg {
+	const char *name;
+	u8 reg;
+};
+
+static int lm5066h_debugfs_get_word(void *data, u64 *val)
+{
+	struct lm5066h_debugfs_entry *entry = data;
+	int ret;
+
+	scoped_guard(pmbus_lock, entry->client)
+		ret = pmbus_read_word_data(entry->client, 0, 0xff, entry->reg);
+	if (ret < 0)
+		return ret;
+
+	*val = ret;
+
+	return 0;
+}
+DEFINE_DEBUGFS_ATTRIBUTE(lm5066h_debugfs_word_ro_ops, lm5066h_debugfs_get_word,
+			 NULL, "0x%04llx\n");
+
+/*
+ * Manufacturer specific status words. STATUS_MFR_SPECIFIC is already exported
+ * by the PMBus core as status0_mfr.
+ */
+static const struct lm5066h_debugfs_reg lm5066h_debugfs_status[] = {
+	{ "diagnostic_word", LM5066H_DIAGNOSTIC_WORD },
+	{ "status_mfr_2", LM5066H_STATUS_MFR_SPECIFIC_2 },
+};
+
+static void lm5066h_init_debugfs(struct i2c_client *client)
+{
+	struct dentry *dir = pmbus_get_debugfs_dir(client);
+	struct lm5066h_debugfs_entry *entries;
+	int i;
+
+	if (!dir)
+		return;
+
+	entries = devm_kzalloc_objs(&client->dev, *entries,
+				    ARRAY_SIZE(lm5066h_debugfs_status));
+	if (!entries)
+		return;
+
+	for (i = 0; i < ARRAY_SIZE(lm5066h_debugfs_status); i++) {
+		entries[i].client = client;
+		entries[i].reg = lm5066h_debugfs_status[i].reg;
+		debugfs_create_file(lm5066h_debugfs_status[i].name, 0444, dir,
+				    &entries[i], &lm5066h_debugfs_word_ro_ops);
+	}
+}
+
 static int lm25066_probe(struct i2c_client *client)
 {
 	struct pmbus_driver_info *info;
@@ -1117,7 +1178,14 @@ static int lm25066_probe(struct i2c_client *client)
 	}
 #endif
 
-	return pmbus_do_probe(client, info);
+	ret = pmbus_do_probe(client, info);
+	if (ret)
+		return ret;
+
+	if (data->id == lm5066h)
+		lm5066h_init_debugfs(client);
+
+	return 0;
 }
 
 /* This is the driver that will be inserted */

-- 
2.43.0

