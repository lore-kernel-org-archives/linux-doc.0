Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259290;
	b=t5yNj+Cm2ck1RUrrcCdBopPZncUy8udrUywNpwQh4sQk5XM6xkzzg9lwTzU3u+APxozD
	 GgNORgyid0dcc7oVC/I/TGpXGa0w91wEpXiXb6FQAF2Ctqhz/5Bzu4XOLeZHf/9F2Y8Wy
	 eZUO7y7/i9Kofh+BdYl/LzCLj2HIwAVZK9tUNeurGqbynLw3UpJUhVeMR89XqZij863Av
	 dh8dJUA1viG3es5lp8qu3vEEH7Rrljd5T+0czDjVuH1yp4pNw51+1YC7SLlex9YRcgYRS
	 DbmpjxHjOm+jTMrxw4OH5ZohmDdvTMJ9K8o778u+2fqTFEFsp2hCuzqj0GLS43lj8LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=FStHv9H+GyS+pEt1ilPmNcfP2WwY+r8DwRY3KWkNN8E=;
	b=BymbdZnoyabtJd22Yz9DzonSzsiVBXSLecjNs+UvTRExA2V56YXA1wb4N1SU66B0SCku
	 DeQbfxAOCFJHxs+rkfxfFuVxxAofH9GclBjsfJgiEO3GcIkcC2B0ji3bvzdr6/SqYF4iV
	 A5Yc4LZfsPh8xc1hXSrudDhJZTEDXMGn0wyMH9BHgbjIhVLioRF9+wxZRW4ZEMQknN8G+
	 SaKoi7Xi6PBs9m2JcurPBCVIcFQr8CjfcjTYMekIVw6B6BP8AgmeNf/3MFXjDt7YtBmlH
	 LocNezMgPc0vT5J3Jp9sUN1B22s3pRSHXLlkvjU9qrutcLL9bj8qRw2X4bVaTDgQQ9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lwghEG9P;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 098B9606A31D
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 14:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 098B9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lwghEG9P
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso2768267f8f.2
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 06:41:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797259288; x=1797864088; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FStHv9H+GyS+pEt1ilPmNcfP2WwY+r8DwRY3KWkNN8E=;
        b=lwghEG9PnADRWAYeG7oMPGs076GGIjkreEJeWcVFueTEWvKCWejPYTckxHHrXb4ofJ
         V0/Nosk9DzG7046jKTBmIY+KF+0iCoe1cohK1f7Apyp7OnZ5geI3VlmA0W5eVD5ynyw5
         Dli2CkY6Ezfh8wN9eJHWhFehW3jrfhKmC/1CORWZY/bKH58bPjPJck7wRJW5v13dF3xe
         YEdCZaS8Oyt2OP+uKl9L1NYkLb+fapXt4fTTCsMWQeU1zQ8D0dXOfrl8IAM1QoyvXIRm
         YGYap59W8g7w6uHDOt9HQZ32jokh6vaji/yAIhNsiOCKSTL/nsIGH9UFdtoWTg0gP0lk
         bysw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259288; x=1797864088;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FStHv9H+GyS+pEt1ilPmNcfP2WwY+r8DwRY3KWkNN8E=;
        b=nmu/puwNw5PxZ0ROA+kuWn7ckB95WVqdm4+/FHQ31PRZRZykCClGS8m/6DXl4ZLXN3
         hU7wM2b31mGZ8vWmARw4+kvyUxjCJGhyZ2zC9pwXeyxMEV2B70+VxWg52A17CGDIGng0
         0pA739OmjNanrzp5mJtAVLp0aHEiGa5co5+Neb1tqqJ68EB4MwE59cPCsGKUHduEI72c
         4jBW4n/sqDU7wnGNkwIGEQMUIjpN1ngY3O1uJP0sq/VReaQGt7FE7CvDJtjYWvAoj18q
         7WYeN/2bGagF+GRO1459a4bYXfqKU2AWkYxY8QaoJdDF8k5R7OrXcrrgT5g+90wsNbpF
         yIOA==
X-Forwarded-Encrypted: i=1; AL+hErEixVGxji7hTp/3D4IzukabT6xClm7NwsWqsuuWBCB48VKSKx7Yd/MAU5x3n2f9Wo6R8z7e4Qa4ZSQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYTtRY4qPRXQPYBJ+/+KtQv+pdl8rNyjN34AQzExbcwvrxDEon
	kNF0G2DX64J0JOPigKKW2rAR79KDhmMd031IqKt5PJSmA72CjLNkMJ6ioV7J8eyWX1Q=
X-Gm-Gg: AZFdTZd83F4PxqXKUZDzdsVMkFIi1zfDBwOMEyA4BcdybRdqyN4TdWA3AyrHhze8X60
	fMAQCd6+0KnewAWv3pPmMWO0c5IgyubQrHyJAelGR0PyVv/FQLjKQFj/qsYLlDVwmCYl0H+mdsz
	Hp3XCLW9PRfRdfFXrXXpW9P0JDmAjV6Fgo9SfEyejDechyIfSgFj3fkRiCG1w7xrUhundT9JyEw
	D572dRNhLT9PRShTtJWm6n2nkh4ERt6i5lxRvWLF8mc9l3tIZ5KF6iXh5lGj6WKacy1zjVQP7qy
	cdY+ZGXujOzxk4ySQHOJuU+hrOdGaQo6wWU3V5sdPJFwByY44XRryV8AKvY6iGBcrGpazA1Sm2X
	MLgGDM5X/yj1U18BOBunmUb8XcAoEf1W0ESxg0mH0KWhD5UmrAAee48/wp2FRNbOi0wWVjLhwwA
	ONg6r63+EuR3QWcc9uNohuApVNukOjJ1Egzw7G1LI2ENMOqPQg88I8ShqGCmEKAoTdMSNgcdQiv
	4w+KD/iYdPkF/L8dfxuZEL5DzCs3GTABY+fYr+Ka3U1jb1KeNZ6DMICF0JOifm1Zki7xzNKzoBv
	zmyvkmFvIbo1rhTQ8I8FveXGkfSTnYTH0LptgzhThb6FQMElEvRjmFGmhop1TSP0OyjUaNNCxuS
	v01BDMgiNIpZcm0/C2zo16XkgzGzz1akumf+EwA==
X-Received: by 2002:a5d:5886:0:b0:48d:db77:d124 with SMTP id ffacd0b85a97d-4e55710067amr11261484f8f.6.1797259288451;
        Mon, 14 Dec 2026 06:41:28 -0800 (PST)
Received: from [127.0.1.1] (2a02-842a-aa82-f701-f108-e3a8-38fb-79a8.rev.sfr.net. [2a02:842a:aa82:f701:f108:e3a8:38fb:79a8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm10951910f8f.51.2026.12.14.06.41.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:41:28 -0800 (PST)
From: "Julien Panis (TI)" <jpanis@baylibre.com>
Date: Mon, 14 Dec 2026 15:41:04 +0100
Subject: [PATCH 09/10] hwmon: (pmbus/lm25066) Export LM5066Hx config and
 actions to debugfs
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
Message-Id: <20261214-lm5066h-support-v1-9-d8d49ec150d3@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259274; l=10424;
 i=jpanis@baylibre.com; s=20230526; h=from:subject:message-id;
 bh=s13G49FXEP3yDQUw7njVwJacEi01ffahqOiEaxZiLbs=;
 b=B9YZxFqRkIvW1sBdJ1o7E+YdXDba1BqKP1qQF/OthHpnNT/mmYnO9zQSnCJ/FM1vh/cfw2tZz
 d+h8rkmQIf2Bs7EvZJWkY8/pAcWI3S9r2uLVji93UfmelaaiFIpK/Qr
X-Developer-Key: i=jpanis@baylibre.com; a=ed25519;
 pk=8eSM4/xkiHWz2M1Cw1U3m2/YfPbsUdEJPCWY3Mh9ekQ=

The LM5066Hx has a large set of manufacturer specific configuration
registers - gate pull down strengths, overcurrent blanking and
regulation timers, retry and insertion delays, watchdog and power limit
blanking, ADC sampling, black box recording, alert masking and input
current offset calibration - and a set of send byte commands to power
cycle the output, save and restore the configuration to and from the
internal EEPROM, and manage the black box.

None of these have a hwmon equivalent, so make them reachable through
debugfs. Configuration registers are read/write, action commands are
write only and execute on any value written.

Assisted-by: LLM
Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
---
 drivers/hwmon/pmbus/lm25066.c | 193 +++++++++++++++++++++++++++++++++++++++---
 1 file changed, 183 insertions(+), 10 deletions(-)

diff --git a/drivers/hwmon/pmbus/lm25066.c b/drivers/hwmon/pmbus/lm25066.c
index 1100d30fdcea..59bcc9b4f256 100644
--- a/drivers/hwmon/pmbus/lm25066.c
+++ b/drivers/hwmon/pmbus/lm25066.c
@@ -14,6 +14,7 @@
 #include <linux/module.h>
 #include <linux/init.h>
 #include <linux/err.h>
+#include <linux/fs.h>
 #include <linux/slab.h>
 #include <linux/i2c.h>
 #include <linux/log2.h>
@@ -52,20 +53,44 @@ enum chips { lm25056, lm25066, lm5064, lm5066, lm5066i, lm5066h };
 
 /* LM5066Hx only */
 
+#define LM5066H_RESTORE_FACTORY_DEFAULTS	0x12
+#define LM5066H_STORE_USER_ALL		0x15
+#define LM5066H_RESTORE_USER_ALL	0x16
 #define LM5066H_READ_VIN_MIN		0xa0
 #define LM5066H_READ_VIN_PEAK		0xa1
 #define LM5066H_READ_IIN_PEAK		0xa2
 #define LM5066H_READ_PIN_PEAK		0xa3
 #define LM5066H_READ_VOUT_MIN		0xa4
+#define LM5066H_USER_DATA		0xbc
 #define LM5066H_READ_TEMP_AVG		0xc7
 #define LM5066H_READ_TEMP_PEAK		0xc8
+#define LM5066H_POWER_CYCLE		0xca
 #define LM5066H_DEVICE_SETUP1		0xcc
+#define LM5066H_DEVICE_SETUP4		0xcd
+#define LM5066H_DEVICE_SETUP5		0xce
+#define LM5066H_GATE_MASK		0xd7
+#define LM5066H_ALERT_MASK		0xd8
 #define LM5066H_READ_VAUX_AVG		0xd9
+#define LM5066H_BB_CLEAR		0xe0
 #define LM5066H_DIAGNOSTIC_WORD		0xe1
+#define LM5066H_BB_ERASE		0xe3
+#define LM5066H_BB_CONFIG		0xe4
+#define LM5066H_OC_BLANKING_TIMERS	0xe5
+#define LM5066H_DELAY_CONFIG		0xe7
+#define LM5066H_WD_PLB_TIMER		0xe8
 #define LM5066H_PK_MIN_AVG		0xe9
+#define LM5066H_P2T_TIMER		0xea
+#define LM5066H_FETCH_BB_EEPROM		0xeb
+#define LM5066H_READ_BB_RAM		0xec
+#define LM5066H_ADC_CONFIG_1		0xed
 #define LM5066H_ADC_CONFIG_2		0xee
 #define LM5066H_DEVICE_SETUP2		0xef
+#define LM5066H_DEVICE_SETUP3		0xf0
+#define LM5066H_IIN_OFFSET_CAL		0xf2
 #define LM5066H_STATUS_MFR_SPECIFIC_2	0xf3
+#define LM5066H_READ_BB_EEPROM		0xf4
+#define LM5066H_BB_TIMER		0xf6
+#define LM5066H_PMBUS_ADDR		0xf7
 
 /*
  * DEVICE_SETUP1 uses the same current limit setting and current limit
@@ -1072,8 +1097,41 @@ struct lm5066h_debugfs_entry {
 struct lm5066h_debugfs_reg {
 	const char *name;
 	u8 reg;
+	umode_t mode;
+	const struct file_operations *fops;
 };
 
+static int lm5066h_debugfs_get_byte(void *data, u64 *val)
+{
+	struct lm5066h_debugfs_entry *entry = data;
+	int ret;
+
+	scoped_guard(pmbus_lock, entry->client)
+		ret = pmbus_read_byte_data(entry->client, 0, entry->reg);
+	if (ret < 0)
+		return ret;
+
+	*val = ret;
+
+	return 0;
+}
+
+static int lm5066h_debugfs_set_byte(void *data, u64 val)
+{
+	struct lm5066h_debugfs_entry *entry = data;
+
+	if (val > U8_MAX)
+		return -EINVAL;
+
+	guard(pmbus_lock)(entry->client);
+
+	return pmbus_write_byte_data(entry->client, 0, entry->reg, val);
+}
+DEFINE_DEBUGFS_ATTRIBUTE(lm5066h_debugfs_byte_ro_ops, lm5066h_debugfs_get_byte,
+			 NULL, "0x%02llx\n");
+DEFINE_DEBUGFS_ATTRIBUTE(lm5066h_debugfs_byte_ops, lm5066h_debugfs_get_byte,
+			 lm5066h_debugfs_set_byte, "0x%02llx\n");
+
 static int lm5066h_debugfs_get_word(void *data, u64 *val)
 {
 	struct lm5066h_debugfs_entry *entry = data;
@@ -1088,16 +1146,129 @@ static int lm5066h_debugfs_get_word(void *data, u64 *val)
 
 	return 0;
 }
+
+static int lm5066h_debugfs_set_word(void *data, u64 val)
+{
+	struct lm5066h_debugfs_entry *entry = data;
+
+	if (val > U16_MAX)
+		return -EINVAL;
+
+	guard(pmbus_lock)(entry->client);
+
+	return pmbus_write_word_data(entry->client, 0, entry->reg, val);
+}
 DEFINE_DEBUGFS_ATTRIBUTE(lm5066h_debugfs_word_ro_ops, lm5066h_debugfs_get_word,
 			 NULL, "0x%04llx\n");
+DEFINE_DEBUGFS_ATTRIBUTE(lm5066h_debugfs_word_ops, lm5066h_debugfs_get_word,
+			 lm5066h_debugfs_set_word, "0x%04llx\n");
+
+/* Writing any value to an action attribute executes the command */
+static int lm5066h_debugfs_exec(void *data, u64 val)
+{
+	struct lm5066h_debugfs_entry *entry = data;
+
+	guard(pmbus_lock)(entry->client);
+
+	return pmbus_write_byte(entry->client, 0, entry->reg);
+}
+DEFINE_DEBUGFS_ATTRIBUTE(lm5066h_debugfs_action_ops, NULL,
+			 lm5066h_debugfs_exec, "%llu\n");
 
 /*
- * Manufacturer specific status words. STATUS_MFR_SPECIFIC is already exported
- * by the PMBus core as status0_mfr.
+ * Block reads are dumped as hex bytes. The chip reports the block length
+ * itself, so there is no need to know it up front.
  */
-static const struct lm5066h_debugfs_reg lm5066h_debugfs_status[] = {
-	{ "diagnostic_word", LM5066H_DIAGNOSTIC_WORD },
-	{ "status_mfr_2", LM5066H_STATUS_MFR_SPECIFIC_2 },
+static ssize_t lm5066h_debugfs_block_read(struct file *file, char __user *buf,
+					  size_t count, loff_t *ppos)
+{
+	struct lm5066h_debugfs_entry *entry = file->private_data;
+	char out[3 * I2C_SMBUS_BLOCK_MAX + 1];
+	char data[I2C_SMBUS_BLOCK_MAX];
+	int ret, i, len = 0;
+
+	scoped_guard(pmbus_lock, entry->client)
+		ret = pmbus_read_smbus_i2c_block_data(entry->client, entry->reg,
+						      data);
+	if (ret < 0)
+		return ret;
+
+	for (i = 0; i < ret; i++)
+		len += scnprintf(out + len, sizeof(out) - len, "%02x ",
+				 (u8)data[i]);
+
+	/* Overwrite the trailing separator, if any, with the newline */
+	if (len)
+		len--;
+	out[len++] = '\n';
+
+	return simple_read_from_buffer(buf, count, ppos, out, len);
+}
+
+static const struct file_operations lm5066h_debugfs_block_ops = {
+	.owner = THIS_MODULE,
+	.open = simple_open,
+	.read = lm5066h_debugfs_block_read,
+	.llseek = noop_llseek,
+};
+
+#define LM5066H_DEBUGFS_RO_BYTE(_name, _reg) \
+	{ (_name), (_reg), 0444, &lm5066h_debugfs_byte_ro_ops }
+#define LM5066H_DEBUGFS_RO_WORD(_name, _reg) \
+	{ (_name), (_reg), 0444, &lm5066h_debugfs_word_ro_ops }
+#define LM5066H_DEBUGFS_RO_BLOCK(_name, _reg) \
+	{ (_name), (_reg), 0444, &lm5066h_debugfs_block_ops }
+#define LM5066H_DEBUGFS_RW_WORD(_name, _reg) \
+	{ (_name), (_reg), 0644, &lm5066h_debugfs_word_ops }
+#define LM5066H_DEBUGFS_RW_BYTE(_name, _reg) \
+	{ (_name), (_reg), 0644, &lm5066h_debugfs_byte_ops }
+#define LM5066H_DEBUGFS_ACTION(_name, _reg) \
+	{ (_name), (_reg), 0200, &lm5066h_debugfs_action_ops }
+
+/*
+ * Manufacturer specific status, configuration and action commands which have
+ * no hwmon equivalent. STATUS_MFR_SPECIFIC is already exported by the PMBus
+ * core as status0_mfr, and SAMPLES_FOR_AVG and PK_MIN_AVG are reachable
+ * through the samples and reset_history attributes.
+ */
+static const struct lm5066h_debugfs_reg lm5066h_debugfs_regs[] = {
+	/* Status */
+	LM5066H_DEBUGFS_RO_WORD("diagnostic_word", LM5066H_DIAGNOSTIC_WORD),
+	LM5066H_DEBUGFS_RO_WORD("status_mfr_2", LM5066H_STATUS_MFR_SPECIFIC_2),
+	/* Configuration */
+	LM5066H_DEBUGFS_RW_BYTE("adc_config_1", LM5066H_ADC_CONFIG_1),
+	LM5066H_DEBUGFS_RW_BYTE("adc_config_2", LM5066H_ADC_CONFIG_2),
+	LM5066H_DEBUGFS_RW_WORD("alert_mask", LM5066H_ALERT_MASK),
+	LM5066H_DEBUGFS_RW_BYTE("bb_config", LM5066H_BB_CONFIG),
+	LM5066H_DEBUGFS_RW_BYTE("delay_config", LM5066H_DELAY_CONFIG),
+	LM5066H_DEBUGFS_RW_BYTE("device_setup1", LM5066H_DEVICE_SETUP1),
+	LM5066H_DEBUGFS_RW_BYTE("device_setup2", LM5066H_DEVICE_SETUP2),
+	LM5066H_DEBUGFS_RW_BYTE("device_setup3", LM5066H_DEVICE_SETUP3),
+	LM5066H_DEBUGFS_RW_BYTE("device_setup4", LM5066H_DEVICE_SETUP4),
+	LM5066H_DEBUGFS_RW_BYTE("device_setup5", LM5066H_DEVICE_SETUP5),
+	LM5066H_DEBUGFS_RW_BYTE("gate_mask", LM5066H_GATE_MASK),
+	LM5066H_DEBUGFS_RW_BYTE("iin_offset_calibration", LM5066H_IIN_OFFSET_CAL),
+	LM5066H_DEBUGFS_RW_BYTE("oc_blanking_timers", LM5066H_OC_BLANKING_TIMERS),
+	LM5066H_DEBUGFS_RW_BYTE("p2t_timer", LM5066H_P2T_TIMER),
+	LM5066H_DEBUGFS_RW_BYTE("pmbus_addr", LM5066H_PMBUS_ADDR),
+	LM5066H_DEBUGFS_RW_BYTE("user_data", LM5066H_USER_DATA),
+	LM5066H_DEBUGFS_RW_BYTE("wd_plb_timer", LM5066H_WD_PLB_TIMER),
+	/* Actions */
+	LM5066H_DEBUGFS_ACTION("bb_clear", LM5066H_BB_CLEAR),
+	LM5066H_DEBUGFS_ACTION("bb_erase", LM5066H_BB_ERASE),
+	LM5066H_DEBUGFS_ACTION("fetch_bb_eeprom", LM5066H_FETCH_BB_EEPROM),
+	LM5066H_DEBUGFS_ACTION("power_cycle", LM5066H_POWER_CYCLE),
+	LM5066H_DEBUGFS_ACTION("restore_factory_defaults",
+			       LM5066H_RESTORE_FACTORY_DEFAULTS),
+	LM5066H_DEBUGFS_ACTION("restore_user_all", LM5066H_RESTORE_USER_ALL),
+	LM5066H_DEBUGFS_ACTION("store_user_all", LM5066H_STORE_USER_ALL),
+	/*
+	 * Black box records. bb_eeprom returns the contents of the shadow
+	 * registers, which fetch_bb_eeprom loads from the internal EEPROM.
+	 */
+	LM5066H_DEBUGFS_RO_BLOCK("bb_eeprom", LM5066H_READ_BB_EEPROM),
+	LM5066H_DEBUGFS_RO_BLOCK("bb_ram", LM5066H_READ_BB_RAM),
+	LM5066H_DEBUGFS_RO_BYTE("bb_timer", LM5066H_BB_TIMER),
 };
 
 static void lm5066h_init_debugfs(struct i2c_client *client)
@@ -1110,15 +1281,17 @@ static void lm5066h_init_debugfs(struct i2c_client *client)
 		return;
 
 	entries = devm_kzalloc_objs(&client->dev, *entries,
-				    ARRAY_SIZE(lm5066h_debugfs_status));
+				    ARRAY_SIZE(lm5066h_debugfs_regs));
 	if (!entries)
 		return;
 
-	for (i = 0; i < ARRAY_SIZE(lm5066h_debugfs_status); i++) {
+	for (i = 0; i < ARRAY_SIZE(lm5066h_debugfs_regs); i++) {
+		const struct lm5066h_debugfs_reg *reg = &lm5066h_debugfs_regs[i];
+
 		entries[i].client = client;
-		entries[i].reg = lm5066h_debugfs_status[i].reg;
-		debugfs_create_file(lm5066h_debugfs_status[i].name, 0444, dir,
-				    &entries[i], &lm5066h_debugfs_word_ro_ops);
+		entries[i].reg = reg->reg;
+		debugfs_create_file(reg->name, reg->mode, dir, &entries[i],
+				    reg->fops);
 	}
 }
 

-- 
2.43.0

