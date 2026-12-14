Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259282;
	b=jhwu6gcDi2rdntD92VVStHvcKCySRAKL8gJZCAG/U64aV/k7ya2CdnuphdZWSsNt8A/4
	 vWwi5DmJMIXpn7pU3ytcg+wFkKPoPqA/fc+trgMjacyr8egfG0LO+OoJhcJWx5lKp5UIp
	 Z5NPIy9f/ooKSbR0eSaY0iLHHvC6j6Oj0xSCcW+ePSSY92WwbU1QjtbtsTnKQ8ACLbWnm
	 RYd8HtPwNFylx09B+jv+5TkL5wi+4u8cqCjn0Hm4mxSeG/AM27aT/zKvv6W+8StRtcwUS
	 iugShfRatsI+A8qihmOQ5QHVjlRY9f9CW1OjwwgNCjuEkqcQqBDbDkw/XAtdCDgIx2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=6YmPwQ4NJs7kP8ii2Dc6zJP0G+p3QI7fE3UuuoKG6lw=;
	b=AGOGq32YUbgfBO5UZLBNCnHlZoJABqPxrioTLmR82bLRlgmvxj7YIp+E+r4TeOHmJO9V
	 9BvRB2L4UKl8eGxSfV7z2JOicTALispqNDhytVu1yclFkeXG/Cg93R07b9dCepF2pD+C6
	 VtApcH5l5JHEvoubVbJmY61CCvUNTY7tOH1SNChDZ3kfIwsBypGAhgQCVQNGrR2Z5/RxC
	 YoN9WqaPg0x5sPpOPVVpao0kdSRWsJN63KecwatYBeMo9J6QXgD06HTAvVMWkyUJLxuKw
	 oTklIgVPDLaq7pBWhjWmKcYJbrgCw+K04/62uKAWgElr2eutAGsKgop7fvdkktdDxDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DboZgKmT;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79993606A31D
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 14:41:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79993606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DboZgKmT
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so35146425e9.2
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 06:41:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797259281; x=1797864081; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6YmPwQ4NJs7kP8ii2Dc6zJP0G+p3QI7fE3UuuoKG6lw=;
        b=DboZgKmTTp2tB3fN4r+V0tnO8OuVCRAGoloKV2uxtK8XtBkJN6HkBFdv3+DAgsyaVD
         dTCdy9Q1EN9FPbUZuvmp4POg5tK5144/wmaEifQIajevcFnvlaEtwxXV3FvV0s0of6kr
         1pKlobXPel1yBRbI15T7pdKRna0jUUfFi2Fycu9P/2+yZQbEJQM6D/nzmy0G/ll5+u6r
         X4r8NIxaXXCL8xoTV96tuEEyozsdQkyDYksoiSiX4u1ISHCAoO995ouEmyhjd9nyklnC
         z/UoNE5yxh0CJ52RKrG5Zde+jgCEdXdX5HJL2FQKRvuektH/2Qf95CHmq81t9944gJwO
         jI6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259281; x=1797864081;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6YmPwQ4NJs7kP8ii2Dc6zJP0G+p3QI7fE3UuuoKG6lw=;
        b=BlYKl06J3yrMn/RHgGWENf7HNx7e24JW5e9wbgjRM+xv5S+3sHSZeoGMgDYwBGbNir
         pyywQ7+MZ/PCIrgrnkVyOIPBhKbh+xCTcZik3jdy6VOX4EAiFirW5hFqyOiJYp38/Dfy
         T8w5UstXrw442p0OeCUEYuUsoz+sATgrTvPw4XMj6uVT4a9H85vxjjCWqD99zSZ1Wf2d
         oashPBk7L3LV9amvPmzQ24WoRkhnpts2/blsWDa8UgSO8Pilx1S1v5NLVo9FY6lj9HeZ
         33aA9xnutXdETbQMPLGKKvXM/pEbCLgqT7QmPxZ6A1R3QdVNbYbIisUKb2xiEZ+TEexF
         pYDw==
X-Forwarded-Encrypted: i=1; AL+hErE/rSkRbVLco61pBfb/Q6bJLpBVcqA8loTiLkK1E6Q2Z689JfrO7AyPiZFhUTURO2lJIrfE34Mmbv8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9MkInEcFEO6Rwc91gr8lBGbV3Hfhl2lklSpl3YwnAln4O3eQIS
	uOsz/oNjVWvfmGjJqVWezSEWt1qh9EFn1ff9hSYRz2UfONaXCs/u9IXs+050Z5hB8sc=
X-Gm-Gg: AZFdTZfQrDtwgvjfGnvJzGs92FuDQvCMfvflyBtVklrKXtY9TAbBreWQNqNy06rZACI
	hsY0ZOyKYd2zyuevkWmxTruKwlmdizGm+eWiTgAHxN137NvoF8Y5AlzKPOONU5ww/ZIwJk3ro4G
	UQfYefMhbGM8zVI66LHx8O4c4ECndgB91Ucm4cHTaW/1R7LCl6/hBen8DHZoVftAGEiSFEEiBXv
	tqWFxPpUcugEhc+TFJH7Sp9vSn19b/2c58JvulXbbLN+Lvtfsf/P2oARvtq3ED/NkMB9Z7p1+xo
	U+5WckMnmtodyRYZPIOXDHOCxAuKedqKk/f57BLlp4D9UFOLX7yziPvMX7eT7ltP36IHl5PHBrj
	oX3qSQAkDsbKA+2UWdo4nUdUZgaUUPv5a1Kp3BRh+/f1loX61k96Ij/29tM6XSc8viRrluJUErl
	47gfGRyCiXSgIMmsaIqY3xocQtSDlT6NCFUVsD29s7DzXbTWHF/TmVKiRf7gavVIBEkVqXp8g2Q
	y33e98M0hq7poCSeOaWzik2YlcxsjnnbooUvZtgUQ+GrshFcrmrgy7Riu3hATeXJytGEFwoqYVg
	5ONmTztZ79gJZ2DR5MGHDJbwgXteQpZDMJlCJeR25bYAvidXMKhkXOUeR0qj+t7db+6FUrNU/Z2
	ubtRwJkIpn2zMJM01KtiKxfAygw8z5E+OoxpmBw==
X-Received: by 2002:a05:600c:4e01:b0:4b8:d17e:da27 with SMTP id 5b1f17b1804b1-4bc368b8f55mr114049105e9.27.1797259280853;
        Mon, 14 Dec 2026 06:41:20 -0800 (PST)
Received: from [127.0.1.1] (2a02-842a-aa82-f701-f108-e3a8-38fb-79a8.rev.sfr.net. [2a02:842a:aa82:f701:f108:e3a8:38fb:79a8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm10951910f8f.51.2026.12.14.06.41.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:41:20 -0800 (PST)
From: "Julien Panis (TI)" <jpanis@baylibre.com>
Date: Mon, 14 Dec 2026 15:40:58 +0100
Subject: [PATCH 03/10] hwmon: (pmbus/lm25066) Fix VAUX to VIN telemetry
 conversion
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
Message-Id: <20261214-lm5066h-support-v1-3-d8d49ec150d3@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259274; l=7871;
 i=jpanis@baylibre.com; s=20230526; h=from:subject:message-id;
 bh=HU9EyxOB5moHnVa2DGuY7p9U+N20p8UuDeEygw/Yq8o=;
 b=CASfpmO7bRy5JiT0BSdsJBbJLDlaAGLIbAQi143OKZy+Nu3PDVvE729jmVYcvu7DXdQ9qKE9h
 3QXG0qdfHsWBf/YcZX5EXMRyCNcxQ1zIMgRxgcdU/uv+im/dwf3XSBO
X-Developer-Key: i=jpanis@baylibre.com; a=ed25519;
 pk=8eSM4/xkiHWz2M1Cw1U3m2/YfPbsUdEJPCWY3Mh9ekQ=

The VAUX input is exported as the vmon channel, which the PMBus core
scales with the VIN coefficients, so the driver rescales the raw VAUX
reading into a raw VIN reading first. That rescaling uses hard coded LSB
ratios which are wrong for three of the five supported chips:

  LM5064:  700 / 4530  instead of  724 / 21690
  LM5066:  725 / 2180  instead of  725 / 21800
  LM5066i: 725 / 2180  instead of  726 / 21660

The VIN LSB of the LM5064/LM5066/LM5066i is 21.7 mV, not the 2.18 mV and
4.53 mV the comments claim, so in2_input reports roughly ten times the
actual VAUX voltage. Feeding 2.97 V (VAUX full scale) into an LM5066
yields an in2_input of about 30000 instead of 2970.

The ratios also ignore the offset coefficients of both channels, which
the LM25056 and LM25066 are affected by as well.

Add the VAUX conversion coefficients from the datasheets to the per chip
coefficient table, and derive the translation from them in both
directions instead of open coding a ratio per chip. This also drops the
duplicated conversion of the LM25056 VAUX warning limits.

Fixes: 03e9bd8dbcee ("hwmon: (pmbus) Add client driver for LM25066, LM5064, and LM5066")
Assisted-by: LLM
Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
---
 drivers/hwmon/pmbus/lm25066.c | 108 ++++++++++++++++++++++++++++++++----------
 1 file changed, 82 insertions(+), 26 deletions(-)

diff --git a/drivers/hwmon/pmbus/lm25066.c b/drivers/hwmon/pmbus/lm25066.c
index 89c4b6e39e80..90cc39773c61 100644
--- a/drivers/hwmon/pmbus/lm25066.c
+++ b/drivers/hwmon/pmbus/lm25066.c
@@ -58,8 +58,9 @@ struct __coeff {
  */
 #define PSC_CURRENT_IN_L	(PSC_NUM_CLASSES)
 #define PSC_POWER_L		(PSC_NUM_CLASSES + 1)
+#define PSC_VAUX		(PSC_NUM_CLASSES + 2)
 
-static const struct __coeff lm25066_coeff[][PSC_NUM_CLASSES + 2] = {
+static const struct __coeff lm25066_coeff[][PSC_NUM_CLASSES + 3] = {
 	[lm25056] = {
 		[PSC_VOLTAGE_IN] = {
 			.m = 16296,
@@ -91,6 +92,10 @@ static const struct __coeff lm25066_coeff[][PSC_NUM_CLASSES + 2] = {
 			.b = -14500,
 			.R = -2,
 		},
+		[PSC_VAUX] = {
+			.m = 3416,
+			.b = -4,
+		},
 	},
 	[lm25066] = {
 		[PSC_VOLTAGE_IN] = {
@@ -126,6 +131,10 @@ static const struct __coeff lm25066_coeff[][PSC_NUM_CLASSES + 2] = {
 		[PSC_TEMPERATURE] = {
 			.m = 16,
 		},
+		[PSC_VAUX] = {
+			.m = 3546,
+			.b = -3,
+		},
 	},
 	[lm5064] = {
 		[PSC_VOLTAGE_IN] = {
@@ -161,6 +170,10 @@ static const struct __coeff lm25066_coeff[][PSC_NUM_CLASSES + 2] = {
 		[PSC_TEMPERATURE] = {
 			.m = 16,
 		},
+		[PSC_VAUX] = {
+			.m = 13808,
+			.R = -1,
+		},
 	},
 	[lm5066] = {
 		[PSC_VOLTAGE_IN] = {
@@ -196,6 +209,10 @@ static const struct __coeff lm25066_coeff[][PSC_NUM_CLASSES + 2] = {
 		[PSC_TEMPERATURE] = {
 			.m = 16,
 		},
+		[PSC_VAUX] = {
+			.m = 13793,
+			.R = -1,
+		},
 	},
 	[lm5066i] = {
 		[PSC_VOLTAGE_IN] = {
@@ -231,6 +248,11 @@ static const struct __coeff lm25066_coeff[][PSC_NUM_CLASSES + 2] = {
 		[PSC_TEMPERATURE] = {
 			.m = 16,
 		},
+		[PSC_VAUX] = {
+			.m = 13774,
+			.b = 73,
+			.R = -1,
+		},
 	},
 };
 
@@ -242,6 +264,55 @@ struct lm25066_data {
 
 #define to_lm25066_data(x)  container_of(x, struct lm25066_data, info)
 
+/*
+ * The VAUX input is reported through the vmon channel, but the PMBus core
+ * converts that channel with the VIN coefficients. Translate a raw VAUX
+ * value into the raw VIN value representing the same voltage:
+ *
+ *	voltage = (vaux * 10^-Rx - bx) / mx
+ *	vin     = (voltage * mi + bi) * 10^Ri
+ *
+ * with (mx, bx, Rx) the VAUX and (mi, bi, Ri) the VIN coefficients. Both
+ * exponents are negative or zero, and both results are unsigned, so a
+ * negative intermediate result simply saturates at zero.
+ */
+static int lm25066_vaux_to_vin(const struct __coeff *coeff, int word)
+{
+	const struct __coeff *vaux = &coeff[PSC_VAUX];
+	const struct __coeff *vin = &coeff[PSC_VOLTAGE_IN];
+	s64 vaux_scale = int_pow(10, -vaux->R);
+	s64 vin_scale = int_pow(10, -vin->R);
+	s64 num, den;
+
+	num = (s64)vin->m * ((s64)word * vaux_scale - vaux->b) +
+	      (s64)vin->b * vaux->m;
+	den = (s64)vaux->m * vin_scale;
+
+	if (num <= 0)
+		return 0;
+
+	return DIV_ROUND_CLOSEST_ULL(num, den);
+}
+
+/* Translate a raw VIN value into the raw VAUX value for the same voltage */
+static int lm25066_vin_to_vaux(const struct __coeff *coeff, int word)
+{
+	const struct __coeff *vaux = &coeff[PSC_VAUX];
+	const struct __coeff *vin = &coeff[PSC_VOLTAGE_IN];
+	s64 vaux_scale = int_pow(10, -vaux->R);
+	s64 vin_scale = int_pow(10, -vin->R);
+	s64 num, den;
+
+	num = (s64)vaux->m * ((s64)word * vin_scale - vin->b) +
+	      (s64)vaux->b * vin->m;
+	den = (s64)vin->m * vaux_scale;
+
+	if (num <= 0)
+		return 0;
+
+	return DIV_ROUND_CLOSEST_ULL(num, den);
+}
+
 static int lm25066_read_word_data(struct i2c_client *client, int page,
 				  int phase, int reg)
 {
@@ -255,25 +326,7 @@ static int lm25066_read_word_data(struct i2c_client *client, int page,
 		if (ret < 0)
 			break;
 		/* Adjust returned value to match VIN coefficients */
-		switch (data->id) {
-		case lm25056:
-			/* VIN: 6.14 mV VAUX: 293 uV LSB */
-			ret = DIV_ROUND_CLOSEST(ret * 293, 6140);
-			break;
-		case lm25066:
-			/* VIN: 4.54 mV VAUX: 283.2 uV LSB */
-			ret = DIV_ROUND_CLOSEST(ret * 2832, 45400);
-			break;
-		case lm5064:
-			/* VIN: 4.53 mV VAUX: 700 uV LSB */
-			ret = DIV_ROUND_CLOSEST(ret * 70, 453);
-			break;
-		case lm5066:
-		case lm5066i:
-			/* VIN: 2.18 mV VAUX: 725 uV LSB */
-			ret = DIV_ROUND_CLOSEST(ret * 725, 2180);
-			break;
-		}
+		ret = lm25066_vaux_to_vin(&lm25066_coeff[data->id][0], ret);
 		break;
 	case PMBUS_READ_IIN:
 		ret = pmbus_read_word_data(client, 0, 0xff,
@@ -330,6 +383,7 @@ static int lm25066_read_word_data(struct i2c_client *client, int page,
 static int lm25056_read_word_data(struct i2c_client *client, int page,
 				  int phase, int reg)
 {
+	const struct __coeff *coeff = &lm25066_coeff[lm25056][0];
 	int ret;
 
 	switch (reg) {
@@ -339,7 +393,7 @@ static int lm25056_read_word_data(struct i2c_client *client, int page,
 		if (ret < 0)
 			break;
 		/* Adjust returned value to match VIN coefficients */
-		ret = DIV_ROUND_CLOSEST(ret * 293, 6140);
+		ret = lm25066_vaux_to_vin(coeff, ret);
 		break;
 	case PMBUS_VIRT_VMON_OV_WARN_LIMIT:
 		ret = pmbus_read_word_data(client, 0, 0xff,
@@ -347,7 +401,7 @@ static int lm25056_read_word_data(struct i2c_client *client, int page,
 		if (ret < 0)
 			break;
 		/* Adjust returned value to match VIN coefficients */
-		ret = DIV_ROUND_CLOSEST(ret * 293, 6140);
+		ret = lm25066_vaux_to_vin(coeff, ret);
 		break;
 	default:
 		ret = lm25066_read_word_data(client, page, phase, reg);
@@ -415,15 +469,17 @@ static int lm25066_write_word_data(struct i2c_client *client, int page, int reg,
 		break;
 	case PMBUS_VIRT_VMON_UV_WARN_LIMIT:
 		/* Adjust from VIN coefficients (for LM25056) */
-		word = DIV_ROUND_CLOSEST((int)word * 6140, 293);
-		word = ((s16)word < 0) ? 0 : clamp_val(word, 0, data->rlimit);
+		word = ((s16)word < 0) ? 0 :
+			lm25066_vin_to_vaux(&lm25066_coeff[data->id][0], word);
+		word = clamp_val(word, 0, data->rlimit);
 		ret = pmbus_write_word_data(client, 0,
 					    LM25056_VAUX_UV_WARN_LIMIT, word);
 		break;
 	case PMBUS_VIRT_VMON_OV_WARN_LIMIT:
 		/* Adjust from VIN coefficients (for LM25056) */
-		word = DIV_ROUND_CLOSEST((int)word * 6140, 293);
-		word = ((s16)word < 0) ? 0 : clamp_val(word, 0, data->rlimit);
+		word = ((s16)word < 0) ? 0 :
+			lm25066_vin_to_vaux(&lm25066_coeff[data->id][0], word);
+		word = clamp_val(word, 0, data->rlimit);
 		ret = pmbus_write_word_data(client, 0,
 					    LM25056_VAUX_OV_WARN_LIMIT, word);
 		break;

-- 
2.43.0

