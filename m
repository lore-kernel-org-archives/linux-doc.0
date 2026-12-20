Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797724875;
	b=nDsjbKPE+tCpdFDmolRNtWVElA1lpYIudAOGZw2QbQm2LMF2/iPIWf0LflD3p30OxGDH
	 OegUAD/XhazPDaqr+7O2P31T7mkjjITVSwPj25XgtlooqNqQv1xbbBiHlgnYIoe3t290H
	 wF4fGFcilSfjq/ntUgw6sZIznYIoidH/C7ZzbNLQaNKGyw2sng4KJFJ/UntXK3yBRWvjf
	 AE/+iRleBaCuXHHCgbbweCtgz1zvlMg3ySoEBAoZSdsMlnb/+obgdYuwVE5m74YkjAMg3
	 vHL9jHLZ64BGDZBi2Pb63SJmrxJiTUZMAySne0aokwpnJxMynFKys+p8nnE3rzmfz1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797724875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Diz3ubVfJEV/3iJ3hbNfKVPErFkX+devBLZa6Lz+2eA=;
	b=4kTZw+aYiFcmwOl6gebc0qOkZxSch1b6IN90rV6YG9L1tYRGrYgIEqt6jAK7haOcZUH+
	 0mSEM9hr8CoFDCQCvRlat6EHlsws5Mul6WPgMb8Q8rll4pQNubeuYOH81CcWyxLO58AsC
	 wGRxxSINFpvjdWt2s9MdE2qsphO0jaSqMZzx3oEVtXFVT7KmC+kOKqDMxsf2/NOaXCEvg
	 GttPTo5fFgass22KOQ9E0YKpF9LKmPZylOJbxk68R10Gd4aIx6tXQMLl5oBRTU7Pqw8am
	 5oCcEtvQ6h0wD/O4yq+LEZWORJvZnl4WtaHTitKr2RwWkQBkpIrG4heh5hxhcP1b6Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OfgIiuPU;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB6D6606A32F
	for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 00:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB6D6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OfgIiuPU
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c39f43238fso1750412e87.3
        for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 16:01:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797724873; x=1798329673; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Diz3ubVfJEV/3iJ3hbNfKVPErFkX+devBLZa6Lz+2eA=;
        b=OfgIiuPUGedaHNSQHJ/D73Gd34SS6aoBzuxcgKQ3QfDX74MF1xc7+stWtsSUZv4gWI
         +D+DLRhH76lKh251GandpqfzNf1SXCgbsywyPn0V0ulMmIk3Wz3L+qaWRYZJpOPMYb2J
         i6sheqNKVbI4detWAXTucCFesNTS5FMfujLrVjjcYfp90zxHPm7JawPEe7jHteZEh0HB
         1ecKWY3z1YkLeOO+BisNHH2GdNF2IjizJrjokv7RcYcEHcuFQ90izd7pVk4kSugOLCRR
         K17lqjW0Nf1xSFX3f7HEzLrwBDYSee9/UQXEiq0IHqJRlN+ttpKGYvsIMXPBhKKS2beP
         RdmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797724873; x=1798329673;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Diz3ubVfJEV/3iJ3hbNfKVPErFkX+devBLZa6Lz+2eA=;
        b=AUvFcJCaqTqe/Cpv8ctcT5lJxaWT25fUGcWCDJhKU/Wr9ktQqbhYIYdg02dssyVV4Y
         qsN3iRPCjDOonbgg87uXNh8DlSqhDBQn1LCDDHBZVhP+KkPR0XGak86qo6uCGV44jo+v
         wp6uGl8S/Zz1zAa36qXXmKJVHPoiQcLW/IayYnA1oU71KdEz04rNFpfHM1bMibSuFhrE
         1f/mmHSVGnzbZoCPXXgwifKFzsn3w/Pu4hfKdp6m0V/Eb8mvd5TVOq8UOCWPRdSFOBz5
         MCYDSVBPN8HOTM3dlIj08HP/7DFQWbN/vNoU31SzDS8pn4ndxDN6yVXsJhNlV5MBt4LF
         kwJQ==
X-Forwarded-Encrypted: i=1; AL+hErFmHaK5cGhjCSr89+8vplAF6X0NUZWGV4BvwPwk50eW+WZXRBjNk4t4DitQOsXK4g6qDjktEdcNFUQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG346+4yT8Rm+RC8s+79ZmWSVc05Or82/js1XV/F59hfMVFmW0U
	xOTY9/hQbEocfv4l7/Fa5PdWfVW6VonhB1E1ONNCNdSz1ul5p+W7agae
X-Gm-Gg: AZFdTZe9NwfFrSIFIE6I6gyGJ56expZYsCUkwFdC5Mr/GJx4Nt75obWPpiT2woWdVQn
	q2ha2/EyvP2BbNVngPYG8iZuVAbS79rrq+4bYfgHG5DCeAuZ+w+seSzH4DkFY2Wx1I+esxlb7pp
	yQRzNk6YPb8hpomXJ4T51RqAXhVHmHQ37DpUhshCPSg+bnE8joAIgCAwO1TKUF+dVNBcx0POEp8
	S3lbzvs9gl8hah56352W6FqKKOLQvScEuVt8NGOfFJEROvqcl8cnE9fc8bQRBTrxYR4o4+iLICv
	QSXOL0b+lxfVozVfv1Ch3LwbHQ2PdeChakYqK/zGdRtGsKoeBAumAppQiDZiIcYTbXPV0LKEHSx
	5UewkKG8fCiLsmbtRHZ8mSHo1GrQ4/rtQOu12d2beqNJsbSqn6xD5EyUI9qEsWyy4hEZyU7FXYp
	AeywD/4fLl2lZIfA4FguqBHjZUign+HPpYsmyyMLGShF09CSTt0kbGSj5THqb31UoLPizf8Akik
	3cucT6va7RigkwW1Yly06yfZwLtyHRpfR+MyLl5QtGwQBSaWK90zaHMBDa6Z065vzlXFz2omE3n
	M/2VUs/g9dnxvRexwZy5pVAWztYrydHx+Klt/xFgRAO+EuZZwv6mJ/oRNza3/Uo4sIXoaiX8zJd
	lR7n/8L9AokhjvyS7G3bdVWpuv/2RmGSG9DBk+zNS
X-Received: by 2002:a05:6512:3d91:b0:5c1:acda:6dc3 with SMTP id 2adb3069b0e04-5c5808b07a7mr546850e87.3.1797724872697;
        Sat, 19 Dec 2026 16:01:12 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a27asm594242e87.69.2026.12.19.16.01.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 16:01:12 -0800 (PST)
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
Subject: [PATCH v6 6/8] iio: adc: ina2xx-adc: use iio_access_debugfs_regmap_reg()
Date: Sun, 20 Dec 2026 02:00:53 +0200
Message-ID: <20261220000055.301209-7-zoone.rupert@gmail.com>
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

