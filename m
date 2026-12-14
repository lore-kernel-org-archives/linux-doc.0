Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259281;
	b=cs4s4TCxVCegGEa9OqkzW21gjyd/yENOCSsZAvkJ7vlX8FhGWAmJ1Hm2oAVGz3eBeCIa
	 mJE0VCenNhGt6H5ZFbtLTLJ9rMepAnvlf1a8X7CKmUTC97wnOp7/8gsTYY7ywSX0bgT1F
	 rmhQczQr/6j3AHsr06EX3LGCBbmUE+TEJSj6PrA81kCeoCsIQnOQTWomA8VRfgUYaVoMn
	 lpoxA2M8KF/ohGDJoacz1G7XN6D1E+91WENf6wvfVIE2d2gY9+lt+BpFqncM38NNzcKJ4
	 PLynkZkgIPV4uBTX9ElcOVyrt705gwbN12vYcbhn0syW52xHq+XJB/Kfwv1I4Ghu79w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=nY2f2I2ukQN94DcWXoseeCPb08Rfrt78s/BMJgaIx7c=;
	b=p4i4dQ2awPJL0uQSP8+sM77T1j2pAw3LD7t5QGGp+m3k9zDo+n6DdbhTdfXOssmIzvxq
	 3IZNpbQTxQOYdEJ3qx1uQiV1mfl4ob0nLR9be93RZ4VRuxcUtgUyaEj3Akbfp5CjxHMKS
	 BWSRtTV3oGH8kPpWKELC5flcaql33Q0P2VQcGVPzd4UcoltNYpXcQid7TOhgHs3KTbq2Q
	 BQ8TwinSb6dQ+LIuL+vm9ATRBFq53UEfUBZZVpzobwEdSoIbBzyLwqXrG0iuluyBDc9Ff
	 4/gTbouTutgYVJ2SHdWUFiw8KfjmtgXofB4sHuGJdNEpDr3oRJg8fu/1WYGfmTP+zew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fKcLrZDD;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA59606A682
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 14:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CA59606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fKcLrZDD
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo88019f8f.0
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 06:41:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797259279; x=1797864079; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nY2f2I2ukQN94DcWXoseeCPb08Rfrt78s/BMJgaIx7c=;
        b=fKcLrZDDG5JhLpHH5rTv1aolI67M2E2F5iYzHq/NSrSe8fxOszT6hl71Ca0uvG4n+S
         lNY9vSqcrIRRB+9+o6r/6YunxobSf9iMMUJziQW02LrwsolQ++27V5DCm2a1HlRvcGKL
         OqgpT9kG9m3P83nKCxzh/DN8dgrscqsLeEGLMJcdaxNi8tL9F2X8BiJT5AH4tQTm9gwg
         wRV9+h/RMrj8AShgsnhmasbYXiggTq6EOn4Cvst0aLoVY5AALlRbPF9OY1JPWuneZYbQ
         eMLQ4wUR0R64JtDw/5RNYxKVM2ZTlUMsOYKknxK4QSUxQLDQSzYMMw0/r3q7o6HvrKfm
         RI1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259280; x=1797864080;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nY2f2I2ukQN94DcWXoseeCPb08Rfrt78s/BMJgaIx7c=;
        b=liXsV4pTagzXAbIe/2zONr3Fm04D4zgY/MkOojiRgLCigdSsezWQ5n+UzKpD8+0rTB
         LMmXO+6r/7JjSBy5CgdrmqIcGEoisG0tYRiicXDJyvr7puNOZD3FjhAiwh2S63p+ObnO
         eJnOF8f18/PfnEtGnokV7hLIk49XjCP/p6RAKzqZQrgZHvUFzMG9E2FvX0+gC89FXIkg
         xtFiOe6nH3dLfCyWrf1JqmFj7o4WxL7RmKErHsARJlW3UpUANxArgTWPNeXfrhleHnTC
         1l3cbZckMsQASQIR0MVDFDqOlBOXCC4+gX1P0g1TXG1SworZdsjPJwjq3Tjggfxz8TWv
         pVRA==
X-Forwarded-Encrypted: i=1; AL+hErG0pi1SmgknqG+4vx/a8MFyrcOIKnQMw3DzsxbKYF+pc1HQLCCL0AEgpDGP0x9GF24X0JO1drtBllo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFk/p3ZtO7phYHxamg9b3cdKtqjimCzAUU1AVqvGOM7hM40ZmkW
	B1pl10keGwjXCYN5jV5UZgarlVtTM/RQK495Y0dYhpQfyTDMy/GgdgLrv4ltuFFoF1w=
X-Gm-Gg: AZFdTZfz+lewBxD/zmp/10bMeANNQJGdn/a+Y0Zf4/iGZTaFgP0wSEmXItNxlUScv8W
	aJa62G32pBuaOLGxX3mTQURXCNiP8ONZw2AK/FdwK/b0TGHZObjvauzrvChfbP0KtkX6r3oCUJ9
	oBM2nCyiwYyboH7YdnaESEyyFDrVjF9J9aRjesLyoTi4PiyKTHgidSnG2LzQDmSgqBpSt/zVC7S
	MzSbwRBdNoXwhGsR8G6PDLiEhRmxz9pbSKlsXrkLQJ8rKt8NkvTinup51n1AoGpYHQhjEYtD6a5
	MMNwhi4USl3hghwp4E3YuAevbXt/yqI7YEHPr0zxlMxUVGaoiTdkn6hEfv2qS2YKb9OT4/eligZ
	rtyznjp/Oj+Ra6RrSPbNDTQ5pmWqK5xt4wTSwAbiHfZUazsAdEaVY07z+31LkCefzG5kt9YfbD5
	n94FJA4FU3TmYXJwoflKbpvo1QyeJy3MabrduAKgEKaaaCLk5WVMBa+jgty5i7uciooDwK4N5zM
	vY09jhHUXk90yv6+GGb1chh6+lX1BxelWSnkMMxog1Odg9nsnbrZz1IpcFjJFrheKQ7R5ouM1GD
	AF8/1WRsHveIYE9WB5PeVRAb0ma85KMnvhA7BWSnoHscLuTuE2M8SARt0To30HY1oeoT4g/Der0
	LBnKH0m0VIqV54gjnBNOUwVbWfRZu/GqJBT7Qwg==
X-Received: by 2002:a05:6000:220c:b0:4b5:7aed:6812 with SMTP id ffacd0b85a97d-4e8a4a10a73mr486228f8f.4.1797259279511;
        Mon, 14 Dec 2026 06:41:19 -0800 (PST)
Received: from [127.0.1.1] (2a02-842a-aa82-f701-f108-e3a8-38fb-79a8.rev.sfr.net. [2a02:842a:aa82:f701:f108:e3a8:38fb:79a8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm10951910f8f.51.2026.12.14.06.41.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:41:18 -0800 (PST)
From: "Julien Panis (TI)" <jpanis@baylibre.com>
Date: Mon, 14 Dec 2026 15:40:57 +0100
Subject: [PATCH 02/10] hwmon: (pmbus/lm25066) Do not scale telemetry with a
 don't care bit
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
Message-Id: <20261214-lm5066h-support-v1-2-d8d49ec150d3@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259274; l=4439;
 i=jpanis@baylibre.com; s=20230526; h=from:subject:message-id;
 bh=icAshvnzZdGm+SRLPkIQXMRqXZ8UK9KjIxbmev2YTb8=;
 b=IVb9BgNemZEKcCkahIfOglCi0LWptn7s91d8PsHqPFyGIXa5SS/jKLb+s+Dm4HK3k+lchlTnm
 SCN2+TrsNrqDvXT57kF7y3S9Hbd/5OmLyefEg3OsLfGsxQuTLomJ7tA
X-Developer-Key: i=jpanis@baylibre.com; a=ed25519;
 pk=8eSM4/xkiHWz2M1Cw1U3m2/YfPbsUdEJPCWY3Mh9ekQ=

The current and power conversion coefficients are picked from bit 4 of
DEVICE_SETUP (the current limit setting). That bit is only in effect
when bit 2 (the current limit configuration) puts the register in charge
of the current limit. When bit 2 is clear the CL pin selects the current
limit instead, and bit 4 simply reads back whatever it was last
programmed with - on the LM5064/LM5066/LM5066i that value even survives
a reset because DEVICE_SETUP is backed by EEPROM.

A board that leaves the current limit to the CL pin therefore ends up
with the coefficients of the other setting as soon as bit 4 happens to
be set, which scales the reported current and power by roughly a factor
of two.

Only trust bit 4 when bit 2 selects register control, and otherwise
assume the default state of the CL pin, which matches a cleared bit 4 on
all affected chips. The 'ti,current-range' property enables register
control, so boards that describe their current limit setting keep
working as before.

The LM25056 is not affected: it has no current limit configuration bit
and its bit 4 is a plain current sense gain select which is always in
effect.

Move the decision into a helper and document there that bit 4 does not
stand for the same thing on every chip: it selects the wider sense voltage
range on the LM25056 and the LM25066, and the narrower one on the LM5064,
LM5066 and LM5066i. Only its mapping onto the PSC_CURRENT_IN_L and
PSC_POWER_L slots is common to all of them, which is all the _L suffix
really means.

Fixes: a86e9ca4eda2 ("hwmon: (pmbus/lm25066) add current limit configuration support")
Assisted-by: LLM
Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
---
 drivers/hwmon/pmbus/lm25066.c | 35 ++++++++++++++++++++++++++++++++++-
 1 file changed, 34 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/pmbus/lm25066.c b/drivers/hwmon/pmbus/lm25066.c
index 742244b86570..89c4b6e39e80 100644
--- a/drivers/hwmon/pmbus/lm25066.c
+++ b/drivers/hwmon/pmbus/lm25066.c
@@ -51,6 +51,11 @@ struct __coeff {
 	short m, b, R;
 };
 
+/*
+ * Alternate coefficient slots, selected by bit 4 of DEVICE_SETUP. The _L
+ * suffix is historical and does not stand for a low range, see the comment
+ * on lm25066_alt_coeff().
+ */
 #define PSC_CURRENT_IN_L	(PSC_NUM_CLASSES)
 #define PSC_POWER_L		(PSC_NUM_CLASSES + 1)
 
@@ -463,6 +468,34 @@ static const struct of_device_id __maybe_unused lm25066_of_match[] = {
 };
 MODULE_DEVICE_TABLE(of, lm25066_of_match);
 
+/*
+ * Returns true if the alternate current and power coefficients, the ones in
+ * the PSC_CURRENT_IN_L and PSC_POWER_L slots, are in effect. That is the case
+ * whenever bit 4 of DEVICE_SETUP applies.
+ *
+ * Beware that bit 4 does not describe the same thing on every chip: it selects
+ * the wider sense voltage range on the LM25056 and the LM25066, and the
+ * narrower one on the LM5064, LM5066, LM5066i and LM5066Hx. Only the mapping
+ * onto the coefficient slots is common to all of them, so key off the bit and
+ * not off the range it stands for.
+ *
+ * On the LM25056 bit 4 is a plain current sense gain select which always
+ * applies. On all other chips it only applies if the current limit
+ * configuration bit (bit 2) puts DEVICE_SETUP in charge of the current limit.
+ * Otherwise the CL pin selects the current limit and bit 4 is a don't care
+ * that reads back whatever it was last programmed with, so assume the default
+ * state of the CL pin, which selects the same setting as a cleared bit 4 on
+ * all affected chips.
+ */
+static bool lm25066_alt_coeff(int id, int config)
+{
+	/* Every chip but the LM25056 needs bit 2 to put bit 4 in effect */
+	if (id != lm25056 && !(config & LM25066_DEV_SETUP_CL_CFG))
+		return false;
+
+	return config & LM25066_DEV_SETUP_CL;
+}
+
 static int lm25066_probe(struct i2c_client *client)
 {
 	int config;
@@ -556,7 +589,7 @@ static int lm25066_probe(struct i2c_client *client)
 	info->m[PSC_VOLTAGE_OUT] = coeff[PSC_VOLTAGE_OUT].m;
 	info->b[PSC_VOLTAGE_OUT] = coeff[PSC_VOLTAGE_OUT].b;
 	info->R[PSC_VOLTAGE_OUT] = coeff[PSC_VOLTAGE_OUT].R;
-	if (config & LM25066_DEV_SETUP_CL) {
+	if (lm25066_alt_coeff(data->id, config)) {
 		info->m[PSC_CURRENT_IN] = coeff[PSC_CURRENT_IN_L].m;
 		info->b[PSC_CURRENT_IN] = coeff[PSC_CURRENT_IN_L].b;
 		info->R[PSC_CURRENT_IN] = coeff[PSC_CURRENT_IN_L].R;

-- 
2.43.0

