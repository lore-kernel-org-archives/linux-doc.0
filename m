Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069261;
	b=yIbPeZLrJDbKNju14Oy+/ET3aDNmGzhd3+UexVnBwFAX0bUtRPfR/3XHWpNHrtinvNHW
	 n5qX1RKP+CfMd2dpENFuF+MBt71E4diOw4WZco3t9feI8jRKK3o6fhlb3Blx/IpvXfjJp
	 xBMtihXufhM1uskWcKJytXGwjaNQgNHpaGm/DGVUQMNPA6tnm2o3SLqlaimDeTUTjF5aa
	 EFe35UCDec4/yEfMgHkNWzUYgq7jI4ISxLnjUAy6wW2BuxrHBPVil1I64nAP/derRD7RG
	 qWbWO0D2ffWPzPU1pMhfTMKgjqXQkENGPldGIY0M4KT8BFKKd1qNBKl96ZnseZclgJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/qymGwMDcwN4SW+cdpK/5kWTrR0/t7YBGd3a86L+Buc=;
	b=RvF6sTgeeZJj0exaLzdTnOctJo/0+K6lWsLSHWOLz8GG7uz3xB7B9UBiVX2vFQ6WdMQH
	 8jLZL20OaCWOZwpFTAltbjJQ0nOZIDsU7fjIbFsrekhoiLLT6gC6NWvk8pcdOM1X85mVA
	 bkPWXDhcFCdP5JA2MIDnfjOhXKWF0omfb99OV1rVJy/O8H+abxE+imC2G0mj5iJIqf9tW
	 x3RUg5u3SlVJ1xRNdqNVLbTARYrT3fi5R8/bAkul27zUKJ9j9Wq8VxaZw57C50411zlBa
	 GWGINkWURWfqIbcwysDn1sxg9nPSc4NLcKonzScmSV02aEVyboWVcBB5jgwWWuP0LLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MI4I9SwN;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E395606A32D
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 09:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E395606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MI4I9SwN
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c3a381c84eso1231529e87.3
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 01:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069259; x=1797674059; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/qymGwMDcwN4SW+cdpK/5kWTrR0/t7YBGd3a86L+Buc=;
        b=MI4I9SwNTa9om4KumDknikTRDrNpCiBqlDuuYNRLF6djyBpOqN9sNOFAVsv6oA54jy
         ydKT84B4I6xck0z4JhAoDA49mPCYoEZECxhX+e1zR6i80mLHiKDBUeBxg3L2j2WGbyvl
         0U0w4TT71PB4XeCU0e8ioZG5K+ACA+e5Yd5soc1hd/gxPknFMSsXCL7SlQOIZxF95gRE
         UKWMhNcOlO+uSILbBSMnUlF83/dpNJSIB/TAw6dM2hPSsHj7UccPVU/aI3poWg7lEtku
         6jSpwowS22l8kt7OPhkP1skgCHEVpzXrQvuym2iwCep9jnlCS3uNEdrtH0sIeCZqjYu8
         /GWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069259; x=1797674059;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/qymGwMDcwN4SW+cdpK/5kWTrR0/t7YBGd3a86L+Buc=;
        b=Rr0Nc/bGURtoi4jYJ6NkUccU8rSgnB3Jg1OVpVVb2S/tLRRNxdPn0waoeu+o0p4IyL
         g1HwxxUjbOYRilDB7sJk2hxpar62w+olOkCAFOXukVitESsh9aTjQs+EevlpZWwjVfUU
         qgdfzLfnMM+u3ySUiWoWp83NCcwtapCyCxaf0Mm4R7wqlQqQ7xiSn1RtposBgudDR9nW
         n91L362NrpBtpq2UO+qe6o3yGZdZ2JLV2EapPXJL0XlCspRpauSdDFEzFQ1bXAJqOp05
         NghEijy3/Qnlo+TZCauOUpRmxRLBo/m4pmY7ULmXVH8ejJzRr/bAlXD67aQ9RHUy4TSz
         grAg==
X-Forwarded-Encrypted: i=1; AL+hErFoShGOz2/tfK7OZDa9FEVDOX0QblN7mGLJU7ayz8Rtc+V62rQolxhqQNvEe+OiCR2ArdF2GnIbBsc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHn5Yb9KwDRn1NaDaRt+lbAW2QMV+biccXt04bbPz+N5rZLtIHb
	h3Ipp/RlKLV1JKB8n6Xj9w0n5UmeHzoTvMruR5OI1Gp/2bsjMglGc1bt
X-Gm-Gg: AZFdTZc1WEczjlh9yTo5t9i4XWraCi3CUHP37zl9Ors2j3xYb0MNWEFl/yOqA+zd4Zr
	QQXETy5qH/782MiS5KwXM41qNLWI7/qwwqKiVp1SAYKMVClmPdrpi26HY3bXSu6cw3ahE7yc98v
	qev0ZbSx88J0+GiL6e1v10qu71JpqYH2VHXnuJpGKDQ2/SxQfPz5rTgi9iY29mC6Aha/ZfqtjzY
	MY9rbd09xKlIrv4QniLviaksegNAApYehqz7oUD59IqaMKcfJoUoBGKdlJbJ89EYNeaGPf766FO
	m8P1niCSE6dnnFt183qgTww1PQnWth9k+ZtQLFWj6mj2D2Gm540g7uOcxHZmYIivkIea56Pv0X+
	ImcqSA4Cs5vdLPde3mZr3ImCPUMr3hCtnK94uOj4hV1lZQXoMdUiZwS/CMGjaboGCBZOc4gHQ1D
	gJ4dLAwDUMmNpsf+pN8j2XGxVqX05+BSM+y43N3oR4rE/WWhER9ehIkLqtEioWeMPpoeikl+ecM
	gERu2JvmJ1q3bYygDfPhjA7IZXSluXmjQGR0urDCnJWF85wTJZdmmVq+3g1T5b+TFNwz+MLfRFI
	AIk7T1v4QAonypyzMZUjPy/oUbWkkd0I6ReU2LcmJqWH3J3WxeYzTfnbETsksX2DPTM8EeHsisR
	lLL6Ren5RmirL/gOPTLwD6f6NqCNvQSjsLKmCw6E=
X-Received: by 2002:a05:6512:3d1d:b0:5c3:abc3:305f with SMTP id 2adb3069b0e04-5c5183601b1mr142888e87.9.1797069258635;
        Sat, 12 Dec 2026 01:54:18 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51b010f03sm1500e87.81.2026.12.12.01.54.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:54:18 -0800 (PST)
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
Subject: [PATCH v5 8/8] iio: pressure: dps310: add debugfs register access
Date: Sat, 12 Dec 2026 11:54:08 +0200
Message-ID: <20261212095408.134360-9-zoone.rupert@gmail.com>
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

