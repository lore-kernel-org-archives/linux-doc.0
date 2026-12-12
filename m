Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069259;
	b=WGGFwxxtgdiU2KT0dSlUThW0uSlb4TwpWucAbgIGS6qiR9G+XK0H92d9tz+lDcrJWy0K
	 1aSOZH5UA3LVHInNd6k3GV2uZhd441c1Hrs7fdF2mZYBESt5NI5GLs2QE1X2kr14nBbUS
	 qfWSBe4haUd1hNHHLNUw8WRGNWwrjB5RyL3ywKzW52Tf8+pYR/eqNLJ+qFfrrWdakbEPH
	 B/nLj1M+d3tHRV71x0pmUvKCIP6pg1XD82UE7BL1gdUEVhoMCHbrJjb7YRrmGFys/5vzu
	 CB5nwmPrXupvC993OsigMSppOrUCiAi3wm5etkKhhg2gM0RhkIXHgRGiuwfDVC5kUaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Diz3ubVfJEV/3iJ3hbNfKVPErFkX+devBLZa6Lz+2eA=;
	b=UhE+USHbiVQRhVg+enpDkXedLFaincrt5iDgIsb/TB03J8sWIMV6whNGvuE6mZGk3wcf
	 uMKo8/KlL75Zvjxo7DxBdvU6YAJfEnYLqIOcyAlvbNsX7Pdx7gZDhcd0VXFa8olAzPZfF
	 +zMCGN+Qzx2EkYH8bIkOYVRvnyJOUnXKsad4RV/iBn0HCkamVBOOWMIH1yd8V9RPXZ3PL
	 Vbrp50zG2elJRHyJZHQlzR2bSuf0kSQMmHWM0FdZf0l8SmxP8/0dw3t0w+4zG5RWCc7kM
	 egWSGeQsRJdN9c9CT2sH0ucjBrJuOBKJN5CkMMA+lxBdw/jsE9OyuvUSy3yxwvS82jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YZLEDOC3;
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A80AB606A334
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 09:54:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A80AB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YZLEDOC3
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c3a5476ed9so1423843e87.1
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 01:54:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069257; x=1797674057; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Diz3ubVfJEV/3iJ3hbNfKVPErFkX+devBLZa6Lz+2eA=;
        b=YZLEDOC3ca2HZa6s9iiRPeE5QN3sN3IrkWQ8nOo1SzQfVoen0DT+GHYuz3dNv83Xp3
         t0sk+3KESEXpluVXazOoaqpHau3MHQ37HFSNDBoLIff5vHC7sV2sCMW+lFo9zCnI3/bg
         n3zUPhV6q6kLJvbiqnkhe0wBKBVDoc0eya6Hr5CIrmMp0RHbamlLUdsimdOtsV4m//3L
         lU+EAQMf4wwVn9U6GFwNNFpEh0UO2YSY8ScF46heyVCP4l1Fn6ftSwkSITuKv1IFBkm5
         jTuGSl2ed9idq7f4hTrFspsVlkhMq10cr0wN8zMtZOWjABiFqJRbKFNe8qGFMHuvlZ2T
         81AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069257; x=1797674057;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Diz3ubVfJEV/3iJ3hbNfKVPErFkX+devBLZa6Lz+2eA=;
        b=MHlbTRQ8B5sfOGsJsMojWUJlWzEE/nbNFyrm9Unk5Tq4vrLeWRK0lJjiU04VkKD9X0
         9JzEap6DEbfsYl7a6QrVPxuZC4jnvX4YHk/XpYluUURgpEpMva/Hzj94UFJLlCYicXZT
         4DpkRyY6CiCYN4ubnxACexEEkAZHZzRiyvwaSSmhCUdskZIVwbPtBrO6/jRKWLqZ2yUA
         x7/bnxO5R3mr6IK73LqPFgaCJ1McEGBkInsJ1TbjZZg2WiokefA6yxpihcH2MKEi2Qfz
         /EaebQMIXpvYh+I7qd9Pkba0i/wp1TDHEFF0+3CTMQ0cHiZz1b5QiJTCHjWEQy+Uu9k/
         csFg==
X-Forwarded-Encrypted: i=1; AL+hErEAX7EinZyh9Gmcr5fnWhcvK9fxOJ8bRmTlbcubIrMXbX5/G4xvDUlKC+evyiPoGwhEQCIlIFXddek=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+aYcxv0X2B67smdY8btJz7NChDgzyoslZJA7oMkfPjC21Tt+X
	kN5CyH5CbR75DfKEBZF9U4+6OKb6TR9kCjVoAJJTVPmUXuF/nZvgfhRh
X-Gm-Gg: AZFdTZd0gTcpJWYIu+FCS9VwjcFRaKXlNpISDeUw2bLD4c4An9Fz4IKhdYlM9cc8wlr
	Vub6/hWx7aCT1lomkcqZzUjtr5ycmkP7W3cK7bkhjGQoKJ/vYXd/ezGvInpw00NkuT0vKV4eYFz
	VOM9ZLv6AYcZfyCICnN53HmxbWOMA9qPrKg8myFZ4LoDpi04+eY9HRccnBxx95gBuAFXE2jSy7n
	Fg1s0qmFN5H0J9vT192Egadu/W1qICMzHIBOjP2zdRNHRR5XlPtCkt1KzmpyYrTyJp7/seqq+dZ
	q5GlirUA5AWq21IuzNTnJDN6t5gedBKcFV8TTzPFJ5I8oxyW2/ThQw/SakFlSRRaqOcepZMBb3O
	mHngdMqS5Xl51sAJwxnBnbmVESZ2oYAEUGpVn/HyCbV3kVVdqEkvqFXuLaPkOOez8wapi81jKb2
	Rbj+IbpZ5dM3w0Bp/9Nk+wIocU5T4NPO9Qkn2RzyURRUiLXmdJCZorwHKXKuzbYcD5lQ+0R5HaR
	1dj+zE9c+/PCTu5xT3+IdMvhIsmL323M5zPLT8zHvVKvh42geemQJd0Cx04tYXW+P8+6/jteuhb
	KfY9S2a10GtA/0yoa9KH9a14bnh5a0ilBZprbClhLFGLkFAgHXWRTdKkBc0MNrJcsCKqehUq3EB
	s5Qlv3dxZev6CmrR4WAaa1Jnn4K5eV9/X7NFx4Sg=
X-Received: by 2002:a05:6512:15a5:b0:5c3:bbf6:48a9 with SMTP id 2adb3069b0e04-5c5189b1914mr142743e87.61.1797069256907;
        Sat, 12 Dec 2026 01:54:16 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51b010f03sm1500e87.81.2026.12.12.01.54.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:54:16 -0800 (PST)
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
Subject: [PATCH v5 6/8] iio: adc: ina2xx-adc: use iio_access_debugfs_regmap_reg()
Date: Sat, 12 Dec 2026 11:54:06 +0200
Message-ID: <20261212095408.134360-7-zoone.rupert@gmail.com>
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
 drivers/iio/adc/ina2xx-adc.c | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/drivers/iio/adc/ina2xx-adc.c b/drivers/iio/adc/ina2xx-adc.c
index cfb19e755ca0..d4b2dc25df54 100644
--- a/drivers/iio/adc/ina2xx-adc.c
+++ b/drivers/iio/adc/ina2xx-adc.c
@@ -904,17 +904,6 @@ static const struct iio_buffer_setup_ops ina2xx_setup_ops = {
 	.predisable = &ina2xx_buffer_disable,
 };
 
-static int ina2xx_debug_reg(struct iio_dev *indio_dev,
-			    unsigned reg, unsigned writeval, unsigned *readval)
-{
-	struct ina2xx_chip_info *chip = iio_priv(indio_dev);
-
-	if (!readval)
-		return regmap_write(chip->regmap, reg, writeval);
-
-	return regmap_read(chip->regmap, reg, readval);
-}
-
 /* Possible integration times for vshunt and vbus */
 static IIO_CONST_ATTR_NAMED(ina219_integration_time_available,
 			    integration_time_available,
@@ -959,14 +948,14 @@ static const struct iio_info ina219_info = {
 	.read_raw = ina2xx_read_raw,
 	.read_avail = ina2xx_read_avail,
 	.write_raw = ina2xx_write_raw,
-	.debugfs_reg_access = ina2xx_debug_reg,
+	.debugfs_reg_access = iio_access_debugfs_regmap_reg,
 };
 
 static const struct iio_info ina226_info = {
 	.attrs = &ina226_attribute_group,
 	.read_raw = ina2xx_read_raw,
 	.write_raw = ina2xx_write_raw,
-	.debugfs_reg_access = ina2xx_debug_reg,
+	.debugfs_reg_access = iio_access_debugfs_regmap_reg,
 };
 
 /* Initialize the configuration and calibration registers. */
-- 
2.43.0

