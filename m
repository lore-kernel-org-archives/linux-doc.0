Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069257;
	b=4Et4nqrtmqNx4TBuW84em9FyC4Ipr2DFPRQ4zu07VBjbyKys0miuFEkq+c2SfjtoQvJL
	 98+xFouVxoQtGA4z/6OQi/2frVh4C5A8RGU2ZTl15qap9a0LDDYUiSz3vqldkIEx4Y28Y
	 rqaDej7ARSlHy2DuwzLvSrY8WO2ZcZlvSnw5CXxseWDTI/0GwEM7ECbyv+0gGsTvu0Hyi
	 juC8bnNdGZYTtx1PT02Xn3fKrqZoLjwXwKK9nbsD2wmi8RF4RiUdLoRj7mjwMvdC9K1D0
	 wYtVf6RV+iRNfCEG9oBig6hGgZ0WkUtC4n2AC5NqoIjXwKdj2nMlQAWqli9g1285nZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=M4+ucG24lhoidgNa1k5SiKa+GjiZFncT7qqFpQeczpA=;
	b=uVG3FlavOBJJmmCmlhL9VH5lIbPmeFXuBwQgcFJihrEu12rtLD734X5mdsm7zdzoeyAd
	 kIJ23pxBppiL0Z0SPHxcurm4SxCy5j3lUC39k5lVFzUYEm4bIGmsHfWtk4exujwn8RCSJ
	 lVVxZqA+FEUWJtpvgvDs2ymu3/OIEkk+qHkVJx6m7GxDF3knWt3ERYzBTjX3sKj05o7oQ
	 XfTYIqNSM9Pk4M0+pUxjzFH49kDdr+DiCJP8PTk70tNOWkejcX+0UjF61D5oewweSCV5h
	 xfRT8YF2LSe8IArI0i3cH0OuG5BKCNOfDqeFvTN0jI98z+IFI2F4G9dzbXeaCY2Ko3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=owoArjbP;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C4CE606A327
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 09:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C4CE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=owoArjbP
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3aff917a861so14051601fa.2
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 01:54:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069255; x=1797674055; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M4+ucG24lhoidgNa1k5SiKa+GjiZFncT7qqFpQeczpA=;
        b=owoArjbPhA/1x2IZX+OdQ9ZTdFRBh5Mt6CeTUiWn0yv0+pHGCVIVVEMcGg/SmJa/dH
         jWk4JF+wvHaTr75C2MGmw1y8KmAmZAsYNl/l4OL1mHI0gcQwJv1TIFkyqbP0wcdXl0pL
         AgFjuhF8SgA44NmDJNY9ax309TKaw7EZfn5iWopHZP0tJd+qLZu12vgHpFRIJOYU6BWA
         SXEmFhQc1R9/YYSAeLoIiSnMoxJxxopiD2DuG2uBEScSyobtSlc3Cr1gFFfU+GgZzblS
         AoBtRJwX1U2l7eoHbKTpseN2C/zK1euCE86/EygqkeKo6zRwUsP6Sk4oD5VCzeP79YqV
         UK7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069255; x=1797674055;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M4+ucG24lhoidgNa1k5SiKa+GjiZFncT7qqFpQeczpA=;
        b=twRDXJe68W5669vqXgRYCCwz8rN2gI3R0IRNBBJFi5/R9CjIKnQM3kUupWL7LgAMrp
         vL+4qFkr1ctlJyDHKLYoSD7Nlu1pFVFpyeLjEkwC3MCQHXR80fA8x927U3CLzWvxaEDu
         gjufAH8vfLLdnu5zJxswQeOTTohNVQtDNh8+Q2nGkS7zQogOSjtNWLCXOqzDJbVmdjFQ
         ZkKLOB5aB1HtJNlq/cJTnt1NskczfD9uBYO64MR4iwBuWBhxnQl8GO1tC42DZAORTY9O
         oZ7YDyXNHZcdUH69kmog7bSf74rS++ePZwHJNK6SiUpemlNJkoKRHEatlx5piW/g/c05
         rLjw==
X-Forwarded-Encrypted: i=1; AL+hErE3OGRXglhKAkjxe6y1u2dpLkACpdAeO7nsriCSxkGYWjOFMTLJ/mKFj1iiNmunglY6ZyrdMSz1x58=@vger.kernel.org
X-Gm-Message-State: AB4q+uEs29MQnfo9rtQ9nyYljPfPjj9OePXO/Hl5D98WMOqlZqnrhOqG
	7Nbydnyi1w+NAbWOx8ZrZ2q5YyaoVookV9gY7c2NC8yu/iSuw9PnyqJ9
X-Gm-Gg: AZFdTZc6+xCIavyRzS5FcbMaqHN/cFbD71f5EWpCI9JnaedFSqIDvA3S6ESVoJGLBmq
	buhoGrlKvJfJ3kmj651KuEumqtgkY9dBuMmmPDzB/5uzW2Trk9rPPG9PU5TVU66KEc9jAPMBVUx
	imGU6ZgWxuKNoP495N/QV1F/ITpOBJH80UBzQ/r6bBSAvvYjlBKWFczLrKC4WF0MKCOXXi5ejGo
	H6SQLywOyNZTxx16xC2NSObcOxLyzIWBUJMec5XiYu/9giGQ64BvVEwC1/t+21YsImpkMxeoCQl
	Ep67Cn+4U7UfS+NML5DgSHIDs6PGMdONheH3cyYHksVeJFTEZeBh+y+R+AtGOiliNWM6UPslCEE
	oR32fC44PI2poI1kS+zOJ2ogGPc0Ko8U2ai83bT6Q3CZjIvO6tcf3aZjGg0tIk0mWZqxLQ0UPYQ
	BTKe75nU+PNUHbH8ITlmwKURTeFak6cjG/Yk/74aWGZvslM73hKaZk9e0Tjh1R7Pxp+U/dDgFcE
	WFVtvudrWzUAQNz/k5olUfHIwSxKnFiy4OuNhCuA4QHO/vWUM6D75+oWoBcKwuzYJKM6n0SVROo
	2JOaGB5BIB3G4mHwcPEaVkrpEoxZXv0yz8aWgWklkwnQO3XfmMO5umDLty1Cn0/DW3DOGF3RWZp
	bjhlh2cUN8fb9CZtO9mPM6YnCTeX3oBG++1CNEOc=
X-Received: by 2002:a05:6512:2214:b0:5bf:ce24:b1a with SMTP id 2adb3069b0e04-5c515f571fbmr237170e87.12.1797069255251;
        Sat, 12 Dec 2026 01:54:15 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51b010f03sm1500e87.81.2026.12.12.01.54.14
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
Subject: [PATCH v5 4/8] iio: accel: adxl372: use iio_access_debugfs_regmap_reg()
Date: Sat, 12 Dec 2026 11:54:04 +0200
Message-ID: <20261212095408.134360-5-zoone.rupert@gmail.com>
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

