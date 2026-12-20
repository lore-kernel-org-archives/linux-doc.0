Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797724877;
	b=Finsnp1vWb6nEcZODqdFxWkn4P1E7OndOtamgIZYZsjSJcWh1qg1QJHWr4h/Z4lwJvZV
	 +9wFkOcXU85ZUQBme0WJlOKVKM6wJy0viqZWvZ4EpR5b68hV2puKwnoeoJJ67U2oBHnRE
	 l2DeFp+RECed4PT+swHhhTnCdg6pqHWv+3dHPdbp/+Ay4rUh0ZtJck1AYCeOHdTUh5b3/
	 V3im8FXl2Ct2X8or/dHZp9VuUCJbWCq/8U1CXz+d9Ub930yIZZDsASaJ4S3wNU152lqlO
	 aU2NBzNSEgGgwo6Z5YBrh0K6QYHMR0SM+Ob+UgI/BjpGcSHu9p9o40f0oUu+roJ//HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797724877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MnB2a+VsQ+CHDUEHY3wbVTscjLsxJ1pSI0BVWAZYC2o=;
	b=gEZUx5Ob8fdGmFa6sSucNIkxChH2HzqmQUXNwUQl/vLV+0osh4wj47/8DtqkyCCiKncl
	 j1KzuT9P2ePv4GujFSEuS1w6VmFMiHSNemhnwnXbEYonGrK90pniY5mSqNL3ZrKL7qHdL
	 JTxnVbd6EQH9kt2BE4G05pi9+wyc5zMN8bXsqTl11S+ql1kSLZ5BQCCyD7dvQ4OaAM1cn
	 2X11XM3qAaUdSE2cbPa/pcrzTsrBZgzlAc/2ANzd0LlNKxhRA5uGAleUUH81TNpuGp1ty
	 NQ5a2xaPFvCVaPIMYXxhG3bzzKcnt4MhivtdnyOLyCAPs+N9nlbMtqQ6DTwLvzzaaiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=siOgzbhK;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44F21606A332
	for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 00:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44F21606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=siOgzbhK
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c3a0d969c4so2283241e87.0
        for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 16:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797724875; x=1798329675; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MnB2a+VsQ+CHDUEHY3wbVTscjLsxJ1pSI0BVWAZYC2o=;
        b=siOgzbhKHx98FfofePc17Ms3YdZL8AE7qEs6oqmS1PS0SreJ3+WveeSrgrArXJzY89
         ltvmIver4CbzQbdM7CaU74KTbh88l3/uIr0H21qWybdtNseAVCw4acUJ5eXWPiu0e9Vk
         ob2eHDsF0yZ+M2dNySlTBGrPOOwHcCtV5uc44bLi3VDoGzTpHuVfXdT/S8rFGtgUHB4m
         JgkT50eYOEe/sYZnZHD2Yx/bolyK1AMPBk/HyShP7OsoQZD49xRP3yQmmSDRyqUuJ2OC
         QSyaZxerjnVic3FebfnPcRJkwOPnHHgPJwrSY+Hf3JxiurGMSSFGcwcBDxfRl2kcUsaD
         szqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797724875; x=1798329675;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MnB2a+VsQ+CHDUEHY3wbVTscjLsxJ1pSI0BVWAZYC2o=;
        b=xgRzaWyoRBKNqUph3QMSTNsysHQb8roXQKagWmqVXReoC8M+3rqfRHCr9X7ao0inZd
         UXiKQF/M7iuyA2/0maH/c19q18lICF3xyW9Xn2F1i05h9/jJOT9tVYYcA7uK4um2S29/
         spI7De5v1C+gKphE+M18sA/g15G7oj6V27TGcmQxSsdwrwLMIOVNGxrvb5bYW4ivnYiB
         D27HR+vMlJOJgPCwVdnas6QUBUf+gnJiDvrZ1++8n3z0y8ISGfOGhTj9rvgsCXM/Pz4i
         d0eKXqLpWvZvu3swC+pvPszdfqXM0UrBhgv3DmmtKv6UYhyKHb2X2qxalMOamCxP8EuV
         I+HA==
X-Forwarded-Encrypted: i=1; AL+hErH96eOG41E6QXS3o71lcJhZ/sSOWZ/RdRAl85lFgDUqgRErIWbVekaCwVfPz78NuVD+F9SX+QHyj0A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhJtPRbzM8BBcJu41m7Qg92V0KW7Hnpi5MDeLfAcBTc1ysGXwg
	cf15xERbhO1u5XcFINLd/RD9a88vnfCtKgUiTslZp8WCnRWBt5XkofVD
X-Gm-Gg: AZFdTZdi2yTXMzr5FqQVilhrbqyq4m3w1r8YlkQ9cjguWofEiCuuvr35IIl29uPW5mk
	d5lF9gF6a+vBiSTpteFbtec3aiH1gzqNPtCD/2LyRh07Q5ulfNK611tKhR8cQi6JB5uIVp0cQcR
	W4tdwUO8WGTsoY67rcnpZZNjoyffIt31+b6wG4/+4FfWEQrNPpwu4fBpnSJEw3E8PB5Q7R93wVj
	UqwCI9b0wx7glXVbmEbE7/fGaRv8tfWjar/dHzCd1WRQZjdn1tNrfUWBY2Zk7DQkB1A44Heq4V4
	dO23cqB2742W81b2zAjqLmvRAqpD4VWwlKRwhUDKf9mzI2UqK2HtXwJRwATQ80aiYFl9l74qVU6
	1Q3FnOSyhfqbs1ah4zis3RbDWQvGu7d9cmQW9GgGNdROXkuC3cyZfLSUdTj2h5PTkATRvISERfg
	72164Jv1zr+XtSQc+sd/ooGd30DTt5pcHMgl+1LGITT6sHUs8O1boWZMehi6R0CWN/R1VUqouA1
	PF8PUw1ZM0VtlzJ0qMB4uSjGj+DdoJGYdeJ1ftStLPQ/b3gfRqr7lOqeqBlXsgy4rUZYaC3mSZo
	5w/tdt5FnDoe+iDkYaUlgSQ30X8Apxv3EWZfrSBKHTBLgc7Fs2fIxWwlmXH8i7lbw3h4YGmpEy6
	Mo0ju0zTkf/KTQbvkl2O/0AYOddUWaoVhcLSVeD2CHfUsvt9+0XRRJhuL0wZX
X-Received: by 2002:a05:6512:3e29:b0:5c5:4ed4:20c4 with SMTP id 2adb3069b0e04-5c5808bafabmr470941e87.8.1797724875303;
        Sat, 19 Dec 2026 16:01:15 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a27asm594242e87.69.2026.12.19.16.01.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 16:01:14 -0800 (PST)
From: Rupesh Majhi <zoone.rupert@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Eddie James <eajames@linux.ibm.com>,
	Joel Stanley <joel@jms.id.au>,
	Jonathan Cameron <jic23@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Lucas Stankus <lucas.p.stankus@gmail.com>,
	Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Petre Rodan <petre.rodan@subdimension.ro>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>
Cc: linux@analog.com,
	linux-doc@vger.kernel.org,
	linux-iio@vger.kernel.org,
	Rupesh Majhi <zoone.rupert@gmail.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v6 7/8] iio: pressure: dps310: mark FIFO_STS and RESET volatile
Date: Sun, 20 Dec 2026 02:00:54 +0200
Message-ID: <20261220000055.301209-8-zoone.rupert@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220000055.301209-1-zoone.rupert@gmail.com>
References: <20261220000055.301209-1-zoone.rupert@gmail.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

FIFO_STS follows the FIFO fill level and RESET is write-only, but
neither is in the volatile list, so regmap answers reads of them from
its cache: FIFO_STS with the first value read, RESET with the last
value written.

The driver reads neither register, so this only shows in debugfs. Mark
both volatile.

Fixes: ba6ec48e76bc ("iio: Add driver for Infineon DPS310")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261206100326.45569-1-zoone.rupert%40gmail.com
Signed-off-by: Rupesh Majhi <zoone.rupert@gmail.com>
---
v6:
- add Fixes tag (Jonathan)

readable_reg would not help with RESET: regmap answers a read from the
cache before it checks readable_reg, and the driver's writes put RESET
in the cache.

Tested on a BeagleBone Black with patch 8, direct_reg_access against
i2cget during a FIFO capture at 1 Hz. Before: FIFO_STS read 0x0 in all
40 reads while the bus showed 0x01 in 17, RESET read 0x9 or 0x80.
After: FIFO_STS matched the bus in 39 of 40, RESET read 0x00 as on the
bus.

 drivers/iio/pressure/dps310.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/iio/pressure/dps310.c b/drivers/iio/pressure/dps310.c
index 74d4111b5e29..52d26413b3f3 100644
--- a/drivers/iio/pressure/dps310.c
+++ b/drivers/iio/pressure/dps310.c
@@ -90,6 +90,7 @@
 #define DPS310_INT_STS		0x0a
 #define  DPS310_INT_STS_TMP	BIT(1)
 #define  DPS310_INT_STS_PRS	BIT(0)
+#define DPS310_FIFO_STS		0x0b
 #define DPS310_RESET		0x0c
 #define  DPS310_FIFO_FLUSH	BIT(7)
 #define  DPS310_RESET_MAGIC	0x09
@@ -734,6 +735,8 @@ static bool dps310_is_volatile_reg(struct device *dev, unsigned int reg)
 	case DPS310_TMP_B2:
 	case DPS310_MEAS_CFG:
 	case DPS310_INT_STS:
+	case DPS310_FIFO_STS:
+	case DPS310_RESET:
 	case 0x32:	/* No documentation available on this register */
 		return true;
 	default:
-- 
2.43.0

