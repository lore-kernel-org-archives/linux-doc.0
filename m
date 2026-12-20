Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797724880;
	b=AkHAB6gRvaAV8EGuHz+LLVi8PsB8ReRWYOgn0WSrP0R9ngx6k2YkW8MlAiqjDQeRM8BG
	 YZ3dOTllEW+oo2f1y/rDUxynk0laHPzboRM8K1M/LfjQBGS9zNgtyXKhb4GXqi4mWtmqR
	 vJOzEVG4T3riPcGdzQ1jh2Zway9f7aVFzlE3xLPjK6I/TUY4etj1+cJcDQ/jfFp2zkIQ2
	 nDx3jqXp0vWoVRKZDyIu4qkPmDXQJ2dj/OzBStO+5CW7AuRrJiWfRqrKr2TkPbylkrcz3
	 95p4M1/YVjUcEp/k+VNwhbQ6i38DoHfNNq3ipaRN2zTU7e0oAzzewD7DzmtK1KRJqqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797724880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/qymGwMDcwN4SW+cdpK/5kWTrR0/t7YBGd3a86L+Buc=;
	b=h0YLiQR4XUuASdk3hgOg7AQKQXSLTln01IUnphddK2MafBfoRGa8rc9dC24Mf9Zl4pPD
	 q83FK/DVrjoHeNP1VIjbJYU1V024gGienEKo5cSoYuIU7uB26n1c09bCfaFoEtVzMbBNW
	 CREEwBlNYxBNhI6mLcF24NDPTnQA0+gz/AIjfGrkmU7O07p91ZSNaczqV+nDrHJw1M8xU
	 Wvv3/Hze8pLaczQZOdm79Sz701coyX84unSnVtNzd3Vr8agxcWKy4RF4UHyf4d3c6UUAD
	 Vi/wQ8TcMPqz1cpjEJZD4EWS75MSU8/Vjqe4naeG7upuDZO1i9lN2x/fDENFNvWptRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GWJOyDf1;
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECF8F606A332
	for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 00:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECF8F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GWJOyDf1
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c568849c81so1895184e87.0
        for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 16:01:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797724878; x=1798329678; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/qymGwMDcwN4SW+cdpK/5kWTrR0/t7YBGd3a86L+Buc=;
        b=GWJOyDf1NaXrMghHhUUNbGnX/OusBplvcVzNsfdMGv+2lnRn36bfWK070Lom7LD7Gs
         QZPUOWK9gbuGaL33A3iIxWfmRReD/emBDL5OJO8wZ4xjozXt27FeCtJQkHOq9j4HnQIU
         w0K/EfJf1NvzpHjETHlVO3wSoRBar7Iyb2w7/XYZJjkKIgFBPJKaGbfuXpVL4s9xDz9x
         PniXAP/rGei2rPvi70pYUv3gSqyBbRCYYtEtL6LCcxIN0mQW+4gxz04kaThO73v8CtKs
         NNJA0rKBJnnhVUJUHEw3ITEv2KvPGwIV4yQl6+3bwd2NFvJbjlGAUy9Qh/SuTf1Db4sd
         weIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797724878; x=1798329678;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/qymGwMDcwN4SW+cdpK/5kWTrR0/t7YBGd3a86L+Buc=;
        b=Vp8KDNqLQExNiVUEPirErCiHiTkvI8UPTB5mDGIJ1fCOv+6WZfqltTyG+6m9QvKLuD
         tISeLa3BbfuKnvRK2YQoGw8HgAm0btgY+zQ44H+zsMsg0+0e6XYcFIn4/2ucy5lqouNb
         gpE/vlPecQDqNJ2B/DRRpn0n6N0KZUuYkrCM/9Mid28iUcCavEBelUvJl4Qujp5YJCrf
         WuVTvDWy0arz23vGPzgnARSzdVF3NKGDSwnmdabuW67moJ6x8ZJlbyJuwZl28Co1mfm8
         iu7csl84Yj4NVZEFlvzoOcB0hEvVm4FH4ff/94TgpczG0V4BmF1RBTAxNzAEXjVd+DIp
         4ePg==
X-Forwarded-Encrypted: i=1; AL+hErHRdJsjZkV6ItnsPOfBfYsYNta4Xr79xIlcHm3CXID0yFidijb3r8snIk2+QCqHHDI3lBcNIb4JHrI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRvf8YQkh3OvlP+PrfJ38Pt27ksEAR+X6ArxDOxlgLX350ci1z
	LU0RpZrTeHrQaxYrzHlHlcxd2J48BOpdEb2AHdStArT0M98GcmY7JWJX
X-Gm-Gg: AZFdTZcRUzKnSc0nW2ZOapTXLDxWVKykJdE6F3CzzNWbeXH30knkfAtSUBTvumOgD40
	xkXO9m5PVnDypg3CkK0ARlochA111u3rhwwZ4ByQ1nmInwiGzFMG/ko39fQVEvb2vRQ+XNwM9I9
	2WK5E3K7lhJkIPUrEWE7BH9NzRomZFwCs4rfHriq1DckZKS0u3k9SbGGxXZxJkMSjeyLVGOAPWW
	+N8crDBi4r9hZGRl91cIHKd2oZ4Q9/bY70aoOTMU94PZRmMjo0zDXI5HitebpsKf2zcKLxFoF2u
	qUaFkrxroeMg7neeadBtYbJaeGZ+3NLJ4MGHzerkmr6Qj6mqWxNmryczdVJ2n1RkPF6e9aIsXie
	SuuLxczNr8GKOSChOy3OnEImhFe4YBTwBs614/voBgMZC8bVQxbBbZLv3bJcXaX+TzJA0475N9S
	jVi2MxcebbB6CjroveGFpzvJcFZFebK5dNRWy2kWW7YGtdgbIVk51hhCXXQD9lXbtv2RFH5PMt3
	u7haqrMoTHGcS0zDNZaKxAuU494tj5eGiwLcTqQYlgIBy9tEQgIBuDYbs6whegiK/f5J5pjEDnn
	U1nzfCpFaua+OTYxVEs1dnt5plqbjq3Xvb/pRKbsabvxHvLFRbakDnQES0y+G7QjoFwPJGWvAHV
	Ys8mY7TVD0h0tSpiY4kahfeBBIPfcWa8gwU1StJc=
X-Received: by 2002:a05:6512:3d86:b0:5c5:69cd:6920 with SMTP id 2adb3069b0e04-5c5808a1ba6mr581406e87.5.1797724877887;
        Sat, 19 Dec 2026 16:01:17 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a27asm594242e87.69.2026.12.19.16.01.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 16:01:16 -0800 (PST)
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
Subject: [PATCH v6 8/8] iio: pressure: dps310: add debugfs register access
Date: Sun, 20 Dec 2026 02:00:55 +0200
Message-ID: <20261220000055.301209-9-zoone.rupert@gmail.com>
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

Expose the registers through direct_reg_access with the core regmap
helper, so the configuration and status registers can be looked at
through the driver's regmap instead of around it on the bus.

The access is not serialised with the driver beyond the regmap lock.
Reading INT_STS or a result register clears what the driver waits for,
as it would on the bus.

Reviewed-by: Nuno Sá <nuno.sa@analog.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Rupesh Majhi <zoone.rupert@gmail.com>
---
 drivers/iio/pressure/dps310.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/iio/pressure/dps310.c b/drivers/iio/pressure/dps310.c
index 52d26413b3f3..0fb96152e55c 100644
--- a/drivers/iio/pressure/dps310.c
+++ b/drivers/iio/pressure/dps310.c
@@ -1560,6 +1560,7 @@ static const struct iio_info dps310_info = {
 	.write_raw = dps310_write_raw,
 	.hwfifo_set_watermark = dps310_hwfifo_set_watermark,
 	.hwfifo_flush_to_buffer = dps310_hwfifo_flush,
+	.debugfs_reg_access = iio_access_debugfs_regmap_reg,
 };
 
 static int dps310_probe(struct i2c_client *client)
-- 
2.43.0

