Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551419;
	b=hIs5TaJxUc46zWQUS3l2xno9mU7Mk2FxIoyhjfgU17BYnB4LiB1aqeW8bTX6ajF2IdSQ
	 PYI8lxZ8BlYfPe+sjJUiR/HdQzePnwkURQwRjCyDXb1sgEzfLlUIUp8dabNUWjwKI/nkJ
	 GpC/Xnxa8pOO22++Qpn8CAwwEUPD2laCV9fZ0U52/TaDQrwpq4IpEPBqYp/r8NHXlDkD2
	 YtSOr+vEL8z8UhchVtjE80qaNgatsQFBGAbHrOhtp4SrZ1UQyhpYJToaoTO2etiFkytwT
	 LGxClZFoBoQe6A9hZCiBiTFz2OY2X358gxwdimCnvjfVC164zgVVvKoxPmrn37RdAHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=VUn670f7vEIKG2p8uuS9rHj5ise30PKMjarCjYc8P6g=;
	b=r17duc6EanW3gY+2xA/aQoFTkdqL+Gzty2DlmCB+q5cSbM68JYTwtG+r0q0h3E3zX6Dd
	 C4KrCEBLchd0AJqmTu3UvLayzBt0Wq5GOt7EYyYocyXGhKDLIsLPi5x6p4W86nmew5FSe
	 LIM+AQemepPkDgZXXRRTN0hUai9mfWmNogQGIgz+eCECZC70gYjdmsvFieuv3ZkDA3O6i
	 WrpXOZzZvr1O4xPEXTpajZl6Sdyd60WP+kqiKO5fsRzaoezNYjaeOWbH4Z82BjYFh6cSp
	 w93KOpBtLY6Df1kmHTYX4Ygt+Ut7lhG7aYOL1EFOkx3oxRUWhlOG1PJiPr9kv6O0Mcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CKl5iIvQ;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E5A606A324
	for <linux-doc@vger.kernel.org>; Sun,  6 Dec 2026 10:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9E5A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CKl5iIvQ
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c39d7480d3so36210e87.2
        for <linux-doc@vger.kernel.org>; Sun, 06 Dec 2026 02:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551417; x=1797156217; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VUn670f7vEIKG2p8uuS9rHj5ise30PKMjarCjYc8P6g=;
        b=CKl5iIvQvXf90bjfQ52YhJy0QGiRUf/Lasy/95OLB6ddQDt+R22o/+78770omxg9L6
         nRLrnrv17L+EF1A3Eg12QeaiUHQjeExnZNOt9/3WU0AeTP83JMJM+Z10nK4F99rE1U5C
         QGtYrFJd4umqNI7beR3T2CD6nlva6nmUd9zhysPmq+sJFe0yIMUZo9MvNxhwHsyv8LBD
         lSSx519FT066fdWX0IMHTIdFULfp7dCJ30B//YlwbSzI/CMYbZC1K/6jPbfjpxqrN61d
         qJQoj2eJJQqhuLlqBwrpbE+anuGQWIuUicil+MeV+ZllSfeur5TuCZ2bGIdjuycdzXTh
         zc0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551417; x=1797156217;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VUn670f7vEIKG2p8uuS9rHj5ise30PKMjarCjYc8P6g=;
        b=eMJP9XUwQ3EGGBFgvL/85wYbvjK6CawACxNBOH4zDC28d+mmdoVeVmqFOu7KyNBWvW
         56dB9s/PUkvOrWtMigz9zIsaW7RRMhtPB7KUOWIY3OwbDaD1KtSGgtLT5kOufWuhRbHX
         I5Ac0VNy6jaQTiM41b+beXtgVEJoCjDabk2mbwrxpwZ7XylC9mEWXBOm2aGVy9bKo+rK
         55DQJznwK0kJB6vITG2ehMpwmUzrxHAlcRjZ48g8pMcR9tcFk/HfbWGfi/RIWxVSNaLd
         HNlN+UE6RsiQHldlz3ABBiPXAZNP1HGue1JVTA2vh3JstR61Zy7v42ry80bH0r5/gL9R
         A04w==
X-Forwarded-Encrypted: i=1; AL+hErH3AL3iiofpHuB4uvxvN9oGvDqHlG9QhOU1dtEIx4ISJB3NiJEmH2Y5jNuhhD7Zdd8xi4OZfW82I18=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqMXPRh9OerdifCQJ8Zpwi551Rb6xTenlaa1lfED6/tDh8qWrJ
	HB1HqnToXqq9E0hF0rqkDayEcQqNfFXtBc3jlS89uWANzzyu/6o3DM6+
X-Gm-Gg: AZFdTZehVSwsdCo3TxbRs8iTUTKZHX0gj3hId7e8uFvdpgt28CTLRQRd/5OGoj9HX2F
	AV3I1f4QZbugscfjj10tl7FcX9AL7MTM3+bsEyW3G0Gh/uL8Gy51JclbEbxQr5sTUqd4CV0rG3B
	eGQc5ZhmFZloLWvrfIP5sjkitpJURsYKw/eJh55M53gzprfGvZP8M1qfOVRUGK2KqdbKkNAt7OZ
	Blp7VcTBJDgxf/9HBu2YGvGq6HLP1OMY4cJ3lTtG3gnQ0FKym8fpFDeWRAUAVxWrIjmEJujJJGm
	QDwypLPx68r4VumNgI779eGDYltXjEY/xqSRA6NF+wQtIFSiSmfuV3DerFeBSLm+37VHVnbiJoZ
	PhxPCfxNSmMF6xmstu6P/4ggur/pyioh8b0oJknDkInhoWq4VD7n3F6kPV+IiUB+6TNXqWCbS4O
	+F1nZFS17S0nY1NPIDR61J0Trv7Y7TzhlYbjnU61aiDhiwRXepwqj3fbhYc9UeosnjGYf0ABrlS
	m/aclLO9LVtieokZwEG5zgdLF47OpeKxF1OYrvuhNEwwAmP4PIvFyMQ+Z+mRUwOyAfaarLpfb5i
	pEv/bIxplblLmbzzKr9S3WsbEIB4wkagAhsrVbqkreMxbWNi4Ae8qfEBu2U4pfRHlTHydbiMitN
	Q/AZTlMLcQ1zPnbFAJkI=
X-Received: by 2002:ac2:4e12:0:b0:5c3:9e64:6e51 with SMTP id 2adb3069b0e04-5c39e64708dmr1766e87.2.1796551417110;
        Sun, 06 Dec 2026 02:03:37 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3849a69fbsm2223243e87.10.2026.12.06.02.03.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:03:36 -0800 (PST)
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
Subject: [PATCH v4 3/7] iio: accel: adxl313: use iio_access_debugfs_regmap_reg()
Date: Sun,  6 Dec 2026 12:03:22 +0200
Message-ID: <20261206100326.45569-4-zoone.rupert@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206100326.45569-1-zoone.rupert@gmail.com>
References: <20261206100326.45569-1-zoone.rupert@gmail.com>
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

