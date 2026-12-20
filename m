Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797724871;
	b=F4R7i/BmV52pt6nxIZSo11pfn3vWQ7NFI9d06y6++NgttsqpbEFm4adTt6KG6NB1m0pG
	 /59Nxy0BXNDXMKZ12N9axzutzlFC3FaIXWAAO5Fav1uSaHdKqFLah7HYJNdeYSgEMv3oR
	 OL+q9RFfvbmacrhkm+6ZkoLwfbkF410ghT9bxlPDKMx7iMtXODCJT9FGhvMDFYWkvNzuE
	 6eukMfpj2MVwg9qM7OLLsCE5YL1LS6hpEV/W1gcl3ZuJiPheIuYVNQEy1LS+K9HnY9YIv
	 biM/s2cvwoSybePX1ArQZdWK3SapkoajBuxHw+St2jGGV86Yip0kepHWBfAvfwm9sUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797724871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=M4+ucG24lhoidgNa1k5SiKa+GjiZFncT7qqFpQeczpA=;
	b=YhRX6APHgDqEyPOajcq6gTrehgb/QhftUIWnkmcqpbP/C5KCLnddIlO0XhXXy68xpARD
	 Va+Jn7OH96N6wZ9d5OYyEMAGUcrMnbgJdCzJMXmqJbTZoQtuzrsPCMX/A5Tz9vhoENlnh
	 yHmkc1dDG2FoviMMEnCIctjbdQsRK+Xvxh0UWiGuo+LKEIcJbscA+Y4ErxkVnTBn7o5K6
	 3WXxa+64u6rfNrvWNAtW0FFx+w1lbXh6IED73poN7LPH6ilHBrvr65e9fWvBaeRXneSzQ
	 NBtsHvoree6HxL+eWNWJ5wSu7yr+1bdL0ElVJd+cC4cp238bgUo70EKo/DKpl87+Rpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FGsSXHMe;
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 679DA606A332
	for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 00:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 679DA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FGsSXHMe
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c3a2476ee5so2108623e87.1
        for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 16:01:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797724869; x=1798329669; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M4+ucG24lhoidgNa1k5SiKa+GjiZFncT7qqFpQeczpA=;
        b=FGsSXHMeUBFO9SJRxAPT7hnHJih85J75H6BJvBTKQM/n3KeBqnlnvl0ySk2i3uGzCb
         xQDJRxKuDQIuok8r9vR0lSe+LjSYVy2MME2mfY0NPwmrYNCyK08fC3+POf7n2rO6umOG
         ukmJfpt6v5KCFb47nJqMO5PAaP+9O87x2jx4EcDThoE6lLI2MdF6cTdKxMTH6rii4nNM
         BXtMZ5UVk1iYURareeuIXkoTvORAa+eytvCmcReYRoHHgvJE5xuGoIgwXdP0K3jW95Sx
         Awp3G4DIlFfT9/g2PYYNRBSIKbURroeN13xXs2maB7H4iEVUaVKjJ5B1db36T7z4v4Pr
         Uueg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797724869; x=1798329669;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M4+ucG24lhoidgNa1k5SiKa+GjiZFncT7qqFpQeczpA=;
        b=nG2JR6m6S3ZlloLCW/bgm1lioqDq89X7TToLO5enW+hLb5Zv3RMPPPEW1RMv6mnbV2
         Z5y+6eoJ0/h0r01YreFnUZEl/ZfjdfTWNvItwVtd/XP3Z66FukXyuU4Dg6qj8yTmgnMh
         7WUs2e3orzYriWpFbNo39LwriexNI5Tzjf3i0k8ThIyaj6OZWNFcyMeTlG7yW1HGtgHx
         hZzLKqglMcO0Db+bze9SpC2aUwR08cRW1SGYJK3FYdhmlNf2Ls2TTxLExs0jWG9rXidC
         uiC4Pc1SReFbeudlntBM0ulemTji1R/uEsLgVj3c+deBRJhk9HlTByo0X9AIC3oPqtbW
         gx7g==
X-Forwarded-Encrypted: i=1; AL+hErH/vMlqbCK9EzzDlL0fO8TXnRrDEYRwChdjaejptGt9n6yMQit4xUJmBiB6OAGP+W40unkw0hGHmR0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGR30yLDUs16V0xVlYR4Dxua/wbOdmU6hfz+fQ0y3uB1Xh0XlSK
	HGjmWBynatXRdGZL0f8J6X/WBN5rz6QyEpTnajUfl2YSJTlO9der6rqC
X-Gm-Gg: AZFdTZeJgKMTywVd/jg3tUWLiMnoMIkQBpemTwzF/jjFk7C2r8AtQxeZ1GYQDvCPcSZ
	k7OvAOQgdKwHxS5qHKAdVceziwIwt7hJIdOxXlG29YOluFO1a2PsdzqlUWmxtj5clZ355xvb2uW
	H/ge7aPyKVOhbKF/raAS/RrtYrHPO+waJhgI7hkEOggqvYFKfQkO/ll8/zg3NNmuMNjUQ9iIIOw
	+NxA0PF7tOtxq7dV1ddXUpJs5vLuGw6KrAkUN1Bx6fLbXvWsUed+zCYbfFMx/3LWOFFuifQDe4W
	2yetiy7TVi0EQeqrX8yVn5/sdp/vcL7uR40rIxCZUtbbf1PAklFuWTYHR5U2EPPEvhQ0MKLUgCa
	Ax4M3xLPh9L87skXo9RqVIyZPGZ/4w0721YP22hNsQv7B4UdGSe5UG1TReNW9p04lNa1JH7oXlS
	U7QUy0/wS1X/oTZK/4sWuh7Uui2RI35DUrFlJiPREQ3OiQDHehJOvdngvdqNnyk/+MSfnuwSsk1
	KrxqwvGXoiV+dDtnBm3OzYK6WOpf+/8uUHH8+tlOi7OZMAtTerCrQFouJOrNElTC+ydXdowfjlI
	swoID856+4Ydq5RZtBkOFnweuZqDlRlzIzk9l6oq7UuHaFymcDudMkUlJFMPnfgzzKaQEYEy31d
	dbrn9b8Lwzgswp0UySLkkWdttXtfbay+5wp1qSvo=
X-Received: by 2002:a05:6512:2306:b0:5c3:bbf6:48bb with SMTP id 2adb3069b0e04-5c580a1add9mr563174e87.11.1797724869335;
        Sat, 19 Dec 2026 16:01:09 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a27asm594242e87.69.2026.12.19.16.01.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 16:01:08 -0800 (PST)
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
Subject: [PATCH v6 4/8] iio: accel: adxl372: use iio_access_debugfs_regmap_reg()
Date: Sun, 20 Dec 2026 02:00:51 +0200
Message-ID: <20261220000055.301209-5-zoone.rupert@gmail.com>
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
 drivers/iio/accel/adxl372.c | 15 +--------------
 1 file changed, 1 insertion(+), 14 deletions(-)

diff --git a/drivers/iio/accel/adxl372.c b/drivers/iio/accel/adxl372.c
index a880ff4bfce1..cb9c424d3298 100644
--- a/drivers/iio/accel/adxl372.c
+++ b/drivers/iio/accel/adxl372.c
@@ -806,19 +806,6 @@ static int adxl372_setup(struct adxl372_state *st)
 	return adxl372_set_op_mode(st, ADXL372_FULL_BW_MEASUREMENT);
 }
 
-static int adxl372_reg_access(struct iio_dev *indio_dev,
-			      unsigned int reg,
-			      unsigned int writeval,
-			      unsigned int *readval)
-{
-	struct adxl372_state *st = iio_priv(indio_dev);
-
-	if (readval)
-		return regmap_read(st->regmap, reg, readval);
-	else
-		return regmap_write(st->regmap, reg, writeval);
-}
-
 static int adxl372_read_raw(struct iio_dev *indio_dev,
 			    struct iio_chan_spec const *chan,
 			    int *val, int *val2, long info)
@@ -1221,7 +1208,7 @@ static const struct iio_info adxl372_info = {
 	.write_event_config = adxl372_write_event_config,
 	.read_event_value = adxl372_read_event_value,
 	.write_event_value = adxl372_write_event_value,
-	.debugfs_reg_access = &adxl372_reg_access,
+	.debugfs_reg_access = iio_access_debugfs_regmap_reg,
 	.hwfifo_set_watermark = adxl372_set_watermark,
 };
 
-- 
2.43.0

