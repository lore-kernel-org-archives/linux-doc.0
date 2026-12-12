Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069256;
	b=WA5tL1nyW7f4Rj+edtY42EvafBaWLUdgu7uWJZuOspQiPaRrGAwIegzMajcLACUv6sHV
	 8B1luwTL5C9cIVw15pG6E0iT2YmoL1M+VEfSl3BlK6MJY3EgCoDnS1Wzi6Zl2J54b7gEf
	 O5VnR3cyJUx1MV3UAlGwmz1F/HYjBOKaJ36G6FXO1LAQdRM1vVwO9zYHbdW8+ozUFvKHV
	 kBakhZQDfixzEAreZL2CCY3EVevQk77vknQ6/BWkT3gXyyZdsJw54LbLYFJmUUR/dbk2e
	 SW3DGULTJ8ZXQqhwoq8W5yZIEItifSVUxieSqrw/Gl91X67zB3ZM4RpqTrIX7ITUDYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=VUn670f7vEIKG2p8uuS9rHj5ise30PKMjarCjYc8P6g=;
	b=pB81ps5fvTOEpu72v7cfb1+yGgz5Z0Sik2hzgN3l3NzXyUdk8aa4SdrYr+QD2tXzWczq
	 +aHHdGEc6vKWiHXSIUrvZwcu7T98QpUfsnGZWjTsQ8vavO8UZHzFYM2fUh3o2UxN0dCOv
	 rnyGCqyI6CuEvhWlcbn2bXR7netDEC9SWL7JMl2j+Udc+wFB9th7Bz63YMI0BAo1yrcq/
	 Iw35TdZCUQPpTu5jQCCT17kHfEZyxQjti05H6XIq4mwER4BAZZUn2B6bDAlq6RaGq0zWU
	 RcWIw5a4Qi7rJBIE2BA9XVI6EEAFNa2pwQwyH2gh4qTGWgyHslqn33Lc9KYLeChf86g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ORDYN0vt;
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4427B606A33A
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 09:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4427B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ORDYN0vt
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c39bb7bfc0so1327614e87.3
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 01:54:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069254; x=1797674054; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VUn670f7vEIKG2p8uuS9rHj5ise30PKMjarCjYc8P6g=;
        b=ORDYN0vtdOd36GxR8LjZ/tGpq7XzSWfoIA47Ef031vzX28Y4gK3uzjR6N4rf6jXbVm
         7BUZ95+8/E9l0XkuxXR9B3wUQom3Sggml1SpQQ7jgKI7BLCPclpOd2+sljWteP8utfsx
         2+4z3QM0QsWcWHr9KcAgX51/Awjxi+JW5FMc4j4Cp61jYTspZ4zCosaR43r2MDfqVJxt
         LQ8oZ/1HKtggY4diPwWuFanKNRwALK+kGlA3AAAtAMUzAc+dBgaNONoArH8krDXrwHVF
         gHEUHEaaCqDeMulpX1Nh8LibnA8ulM4jTP+zzMrXdLxsKs6LKCubiSyeSrOWMyHXhBSY
         FNpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069254; x=1797674054;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VUn670f7vEIKG2p8uuS9rHj5ise30PKMjarCjYc8P6g=;
        b=xUbG8R6+H7mI/baSBacZ/okxX8DbKlpfFHK1q8wnDq8jUxfsUByG/r2TCbLN6DlSRE
         OKkYch9xA9Tpxih9m/vBaniS6Ixrl/NRANoX2DClzmneOTyABdeOJx3DPQYgXkJEWIuu
         nvuK8FcN0nHrnU2iteTpT4lE159/aiWXVoXeElwhqJzR480WLVCIG1hmfoaD/Gp6r5vU
         CfDIw5fIM/n7q+YAMf0VUSucGozHggFE5ECJdju+6bXrMx/612WK2bP1zhnDHyfaYFCx
         RLPM8bptp4IXmwN7NHvFthuHduJgtmoFkcSn1YzXQCxq162/6qiMO1hycJRNDUlEo3Rz
         vGTw==
X-Forwarded-Encrypted: i=1; AL+hErHELS5rVAwvpIP/GvvTpTZwSSphAyr7csVivlC1wKs51D7f7WViMOLNFV3vLIgMsCXywyJ1vKt3gW8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNnsvysvSszCIjfN4D090YaXMtrJMAFj+rF4DahXtPrBEk1STw
	CySSIOF5G+oIpbvaJc8jnSWxipbKU6XHH+OCoDYmHr4KIcqXiQl/zg++
X-Gm-Gg: AZFdTZd2/Yks1diQfYCth07qBpNtlhckAuNknsyfLK8pH5hAH/HeR3Xhl4Zhl0aaVSh
	UD0/cygtzTEiWsfBdMB5y9HCvSnQv3/SR8//FFUkNYwNI0mQVVrbuCXQK8nvjPxVibd+0+L4Oxm
	bL1gMgOQVOqF2lGoIIY8wf5+8JPRfDPpTsh97WFw76DlSvid40o1OZQp4hWYwJlahKl0486RFQU
	makx0oaU+NGdHs8dj8brh2pmoDN0ldIQDILkzy/ika9/7ue0aH4LEDK7ogXxRhIOTHvhQBl+CsJ
	9h0pNNhkBQArYDcXcTKUPaurDB780WHoqC5REyN1bZWqHcwoY0z9ztw30OYHHsA4V+/Wyb2ZhAu
	8zk3p7NI6DRNhPBenkwcg9vbK0w8WvHym708gJTJGgTIZdXL59og1+YxqqDX0gS8Sm1al7iFfgK
	MqwheinXn+26q7rcgIESXa2FnZXA2hI2b7DFg/QwJlQAl16KYF+gsLtcQ3urkwKSQ7jb7azFsI0
	C6pWuESihBB2q5poao/zDWmjfZ/6iiwZD8ZKf4kDzMVtLOnPWnOOhqL+NsDYqnv6T6gub2QQmwQ
	XUyQ4eCvoTZ4E6IWrrbTR7adiyJjSaGZtwbGozPOXxBYf0rAAGUKU+2DWGgyQ9B1OFWmIPPQVi5
	zhgohAxIdNfRaTXOajhHXsva/N/q3b7uMDrBil8o=
X-Received: by 2002:a05:6512:2252:b0:5c3:3a1b:68f9 with SMTP id 2adb3069b0e04-5c5189b21f8mr116591e87.64.1797069254363;
        Sat, 12 Dec 2026 01:54:14 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51b010f03sm1500e87.81.2026.12.12.01.54.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:54:14 -0800 (PST)
From: Rupesh Majhi <zoone.rupert@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Eddie James <eajames@linux.ibm.com>,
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
Subject: [PATCH v5 3/8] iio: accel: adxl313: use iio_access_debugfs_regmap_reg()
Date: Sat, 12 Dec 2026 11:54:03 +0200
Message-ID: <20261212095408.134360-4-zoone.rupert@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212095408.134360-1-zoone.rupert@gmail.com>
References: <20261212095408.134360-1-zoone.rupert@gmail.com>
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

