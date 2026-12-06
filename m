Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551421;
	b=sHrZ2fyChFuTHduIiEEKmYr0EloEximyGlvcr9AIyTE/seSMKG3dNAhWdQ90p1DF2zE4
	 ptJ8TQ3IOcYEwqQkOIqslKTqD9T+jgIqTCqEFRcpORQhGVe0qZ6B38Bg1eP9PzBuTc5LA
	 NSjcB2Nd8b6CcvEky5qInm8CvcaKNNid3lwsqSWewD04ZDmrrRNoxHl8YDvv0ciAuMFXZ
	 jj6+xXMyXsIvWwa0Q9ET9Isbqz4e1nVl8CvNYzyhrJ3pHjkMp6hgP8t/K/gsZZongUdag
	 yOaeneTSXWmMvvXAAO6guHOgFCZ6mRc3FCBcPKFKHrm0VueJVx0M4Xgz4L6H9DtjtPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=M4+ucG24lhoidgNa1k5SiKa+GjiZFncT7qqFpQeczpA=;
	b=bKlMCCO3fyK7BM6rtGnZB/lshDWadV47atW4ucSKgA3uILO9OZNQkXtFcliwsI1vfqxl
	 0T56jyBVrf/Fk4i5/1wRN47Daw8wpRdKsD+1ar4JGnW+gprrSMIBYpJoiFiqNNjcrGQLR
	 HDPThvG7mDmuwo4M+flRtKyRNvuEwUnjqEqsQGMj0W+SfFbJDAuS9McQ5wc2uUU/tPhIt
	 eMEXBK2kW3E8tORxPAZqSysQiY3IcL6M/o5VX98vuOc9yA/hs8/T1WeaI0DlBje6uY/98
	 CHIZG03hV1ZNqqaGXI7MdBTh7GZBkbgas5tvgi+u/m+sKVHJPHpdE29Lg5hJLgmNCNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yHwAEcHM;
	arc=none smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A25FB606A31F
	for <linux-doc@vger.kernel.org>; Sun,  6 Dec 2026 10:03:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A25FB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yHwAEcHM
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3b00dbb47d0so11824221fa.3
        for <linux-doc@vger.kernel.org>; Sun, 06 Dec 2026 02:03:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551419; x=1797156219; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M4+ucG24lhoidgNa1k5SiKa+GjiZFncT7qqFpQeczpA=;
        b=yHwAEcHMPgbagcXA8Pf/XFruMhi5kB59uZa6N/wnpatpgoyku0zesrsO2/ljLMRcom
         VpU45smra0xWQ3+h6aBMkFFnZb5aAKx8AIcRFp0lfz8Gjhuq0qmK3AA700sdjV3R/Q7W
         p4+rARKkmibp4BVuTboiaMjST8cTG5kelKONukNFKbuIfVhOCH3SEwIJ4YWrq00MkXEU
         Z1HSYCibe5ydc/hyQG2xRZbMxjhDVZef9s9Dl7NBMx4fQVgtKSJVTJBWsRoJQEDorWgw
         BCAB9sdpnW14gLtTaW7Rn9eLC1zfaYGW18kMSz7vA+mAsMsLAqH13+Qa6oLqdZ3iqOLD
         zjzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551419; x=1797156219;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M4+ucG24lhoidgNa1k5SiKa+GjiZFncT7qqFpQeczpA=;
        b=SC+IYNxbiLt251S2kFdfglid+qFt7pF2Rb6o+Yt7cobqP3ycmkC//hHuCG96fBy657
         VP3WSIjuAyZ3VlLnbZlV14wXs4J+xY3HjrVn4aXLQYk0ZPXD8MchO8iQkO1Qcq1Kjf4l
         JaW287+6psprVE7ayFERvCCxn3uVG731To4NQccNy79lza/hM1+h715YNZGar7B3k/e+
         RCj/hsK4jufJ/8Vqvj0X6417ManMhXwNuaE022DtELNjdphrczgD6c9CSnC1JZtB5PiR
         I9NcVz2f3h3ZPPj/XmoPs9vKArqeJg8gaFs9q72nGhoNCe52r3/g8iMAKucffw6nTVmD
         K6wQ==
X-Forwarded-Encrypted: i=1; AL+hErG1p+lxOTcJoZmwepEG7obQWLrqexOVAgwLD3WeNjOhZH2skPiHtK2Tc23U358z8ht7BpCPED/NlLo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfPwFgt1tQMUztQkz3IEf5W8Js1+LB9ae6Ek/8lNTDiYNy0m20
	PjW39J0SJlyG9IGgqUQa4CIRYV6VJ7RqqNou8Sfwp4txfWw16qLKds5y
X-Gm-Gg: AZFdTZd3EAXTITbkTURadAoeGwZ7wSPjCyxABRxFcIw3fAt0vggT5KCc1CoNeIeatb+
	T3XTeTBTLAvQkrF2eCuRax90KxT7OvgkVVpE8boj6P1ZPkHPCGNLCApsZmswuzr4cogfXn52nTr
	DoXidpyv9r8x+Qv2L5WHWUlReo7jb+C4wJiT8MZZM7xlMohRwO9KCRKQN5hYVqUErE8Bhc2Xnd6
	qUHWpmFJfFFcZHarfy2VYAG7X2jl0m8yG4GA60onzZBUd+rL4HglnN6pi1NkxOdB69NnszVbVRK
	rQhylwkBT/lmmF4vyXSMc+MPuE/U8C9Ckh4G0Ewr0TiqDLNwv+OtrmZkyyVewBl9M0uhgAB3KK3
	+x9R1dgkYPjpzwyDPezvemGA+kBvPWikjIG1i4xNzsR789UZW8g3xQ0/3ckQoBUJPjbZi0NgdrL
	4dMSfbaa/4oUy1H1m0tqGqhMbKtgMVJjsAJOJJZtkdSvfsYTZvURV2EtHee4AGGN6zMGGbDTVf5
	rV0Esf3QOJ7U5XpOsHQ4urUaTywkAlwUJo4i7877ljKmfjCWjkzqXyIGELrUxtKUhZaGtR1k/OB
	yXkDbcLBdON8oNxI4+Q2I2JAEmzvlyF/HusRu+hR5EmI56QirZ17yCyELed+IeWpWbWIlCphMq3
	XyToejqv9kpJPg/C45w==
X-Received: by 2002:a05:6512:2588:b0:5c3:9bcb:7f58 with SMTP id 2adb3069b0e04-5c39bcb81d4mr198592e87.17.1796551418745;
        Sun, 06 Dec 2026 02:03:38 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3849a69fbsm2223243e87.10.2026.12.06.02.03.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:03:37 -0800 (PST)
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
Subject: [PATCH v4 4/7] iio: accel: adxl372: use iio_access_debugfs_regmap_reg()
Date: Sun,  6 Dec 2026 12:03:23 +0200
Message-ID: <20261206100326.45569-5-zoone.rupert@gmail.com>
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

