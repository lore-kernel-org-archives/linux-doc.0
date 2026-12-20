Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797724869;
	b=3p3/TMZ2H6eBwt8mv/ET8egqA/xFJdqBgdnu7eXlJs0yQJZb0zORLEJFX7LiDbmtK7H3
	 flSj6tuj8RJOp22C/LltWBpmehaUCzQsNtpuVExhrDbqZXMK+FKJZIqDFVyr9jGlvEvJ6
	 6YB006t+Zn6SGS2xVKNCrgV4vqq1lgXjWdUVC6ZJwDniyrC/Ri5amecEFU0RoTPG3Zd9o
	 +Cg3rOIvDH933cssvtTMEfp5/cZRh3fDx/qxI+xlYCDQ6X7B8SRlXCA5OtYUdFVSGeX2k
	 yPPnWXDEXMa6HD/TCsGYDHGOeQonZo4/JO6CwIzZv8ouPMFU1VsHaYvBIX9om5b2c5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797724869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=VUn670f7vEIKG2p8uuS9rHj5ise30PKMjarCjYc8P6g=;
	b=IKari8zZAAS4TljWfh5F3pZtpBAlQhmvrbLlCtk+5ymI0h4TycCoi49yr+cYhsjWtShS
	 EFOBmrrGkva7Rzpd9+dATTXx2HKnw3FaADQOPpKiG/u1vXZkT+fQgXYkEmTixhsNgKSb8
	 mmxXZ0WU/9Wc0CcB7woX2Jyylo0pw7QEfNf5YccbEjOrXpzjt0BvwVOC0utOIXhHFlT3M
	 7bu3zrS+ucaMcK/sx29BWHkU5DC+XV8h1i6uyp3NeFDMQfPKIRWI1yiBpdrApGUZRX4ph
	 5tTeebInDDHyv0Rok509yk4/0Da4imF0aJRFWi+bGPTXCSU9hsmPT9TOTAx+NY/xAeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cIIKRydG;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F52606A32F
	for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 00:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0F52606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cIIKRydG
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3a2d841cdso3067351e87.2
        for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 16:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797724867; x=1798329667; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VUn670f7vEIKG2p8uuS9rHj5ise30PKMjarCjYc8P6g=;
        b=cIIKRydGhMKGFpehpaQuv8lw47uG5HjYGXyjhQAv7dSFf7Q7hDjmhz8LidWl8XJm8T
         EC/9TSdMzYQuEjwtBZxwZDTVHprpg80rX/JD5SDJxzOBaAExzwI7wJYZ7kqw8kD+LMIj
         5IIE/AQc4KN9cQI5VZG52R5njtemq1OBbRwWOISlk4mBcKIy0Dz0KjAxYHo4g9kRUJvp
         0ceHhWl8Eo28b3Wk66jKWzu2ZYGST7PGlp/IyGCUTsSPNacQecJmtOsDejZzET4vsSdG
         WuZZ+b3jIkksbUryj6HdrUcvHpEB22NKdxBLr7DZ/ySAgxhzSpqwLaAAnVTnQ6Ve43rV
         A/EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797724867; x=1798329667;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VUn670f7vEIKG2p8uuS9rHj5ise30PKMjarCjYc8P6g=;
        b=nsnQbTAV6bklUoqBYvdXpmZgqSXYsW+OXvo39qQK052Wf06FMIF5Vl9O4ugPCr5ZNO
         u0wxKDruAOYzmUbTfCaA7K9FNSkx6VP5bi2NVQxkdVQG7kaQ3w5MxvrK3OzL+CSgw0vJ
         sR/KRxprOJiAw2TLSNQaFw9QcUnZLBs21Zyn0qsAGWm9AC9vLOZ+d4LIINLjzT0oE+wV
         Xp7gwcn4VgbMcq48SVwIGkDxKKVYhaftzcglATd3M/LRF2OwXnnTKpDjNiuiTggYZf4q
         Ab7758mEp/CmIH09sjwmpMk8DTeWzbcuzTW21pBN8e/yhWV0dWo30htKKmJ74dZQB3lz
         tGtw==
X-Forwarded-Encrypted: i=1; AL+hErHW7yDI5yKhjkpVnKbOdoEbjO7k8FCAXZTsy4ium7OmFPaax3rgIkPciE6H+jG73Tm4pxNljpuRN+s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFOf83zg2ilRc4DCwUkaHKoi+G/XXZZq6v48oZBfx+uv1zM398
	hQ/uMd3LPV13yflDxpxZEjONuVcK+Mo3neB8EjDTLooU4fTLkFKCemtx
X-Gm-Gg: AZFdTZf0tWR6G4PE77lDNOF8AYLp+OJ0HxuWQhCln3/hYpLoioP7skPE/180VnHQ4PQ
	dIQyh9wSMjsAjPoKcdRbRIPh0anS4bwaPcuiSQsgHBeHYC/knlpMSF+YlrJ3txVioLGE3dCD66k
	DW6RSFcgt2b+bkRqW5LVe4RDU47QviRq8qHGUIk/ZrVDBzEgxVy49wAytssdbzPAoLcKnIyXNAU
	MJn1Nwb3GScJcirhH2doF4/23DdgbnwP9+by0wFa31PcJcQuTucJojSZt2EriHT4ZOPzy2eSaZ3
	EIme+YfP5iAR6gTH5Z5nh6B7/J9y+WbTMkE0efxLOCcmjoqFKXb2WoK6p5ljJ0ZaYOju6wIuC3A
	9dgnRSQB+FQIOJC2HdcGqbhnHoMdWQuFUpcykIiLlq88P9oOfsizMInoTKUqqcQ/EhMQtngFu+M
	uTHfM/3/x7az7X06nflILq9otkyk/nn8MOQrD6MOF2y09sAw3TPn9DWnkKTJfYFlNTwuAZujjuG
	g77euPI3xswJTC2n9q5T0s+BOvr09r3IdVicgDDNY30ZsCk/O4xTyK4PUJPWbFehNaORFFK806Z
	u8daM7/6U0RNNSIlftRZo93cpYDIrlfVc+rhpPEiXI3rcm7m2A5OilDYFShvlFoWiUXpCXC+w9J
	aMEw8Cv17tF/rcu+MT8FqqWZMN/1XFIYFucrPATE=
X-Received: by 2002:a05:6512:1047:b0:5c3:a76e:cbd with SMTP id 2adb3069b0e04-5c580a5bab8mr591824e87.61.1797724866903;
        Sat, 19 Dec 2026 16:01:06 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a27asm594242e87.69.2026.12.19.16.01.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 16:01:05 -0800 (PST)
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
	Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: [PATCH v6 3/8] iio: accel: adxl313: use iio_access_debugfs_regmap_reg()
Date: Sun, 20 Dec 2026 02:00:50 +0200
Message-ID: <20261220000055.301209-4-zoone.rupert@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The debugfs callback only reads or writes the regmap of the parent
device, which is what the core helper does.

Reviewed-by: Nuno Sá <nuno.sa@analog.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Rupesh Majhi <zoone.rupert@gmail.com>
---
 drivers/iio/accel/adxl313_core.c | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/drivers/iio/accel/adxl313_core.c b/drivers/iio/accel/adxl313_core.c
index 6dc918c4ae17..4f4336a9dc11 100644
--- a/drivers/iio/accel/adxl313_core.c
+++ b/drivers/iio/accel/adxl313_core.c
@@ -1131,16 +1131,6 @@ static irqreturn_t adxl313_irq_handler(int irq, void *p)
 	return IRQ_HANDLED;
 }
 
-static int adxl313_reg_access(struct iio_dev *indio_dev, unsigned int reg,
-			      unsigned int writeval, unsigned int *readval)
-{
-	struct adxl313_data *data = iio_priv(indio_dev);
-
-	if (readval)
-		return regmap_read(data->regmap, reg, readval);
-	return regmap_write(data->regmap, reg, writeval);
-}
-
 static const struct iio_info adxl313_info = {
 	.read_raw	= adxl313_read_raw,
 	.write_raw	= adxl313_write_raw,
@@ -1150,7 +1140,7 @@ static const struct iio_info adxl313_info = {
 	.write_event_value = adxl313_write_event_value,
 	.read_avail	= adxl313_read_freq_avail,
 	.hwfifo_set_watermark = adxl313_set_watermark,
-	.debugfs_reg_access = &adxl313_reg_access,
+	.debugfs_reg_access = iio_access_debugfs_regmap_reg,
 };
 
 static int adxl313_setup(struct device *dev, struct adxl313_data *data,
-- 
2.43.0

