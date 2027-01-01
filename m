Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798805766;
	b=ZF1zcPb1IfIpOEHrsMtmN6ZugHv2ZwYIRfwsOO0i+AtbzBYc8sIVcTZAqrVm75udly/G
	 55rRBA8D/Hkh7Ka0d3hAMB1R5a+vajUVsEl/y6qWMdLaS8+03QNETAKYmht8cmOakYL7B
	 2Xx+qGx8iB8ZW/GRavhir3fMM6mg6Ih5uMBUJu+0XYJ9fSH2kJID3XfhJpLSFug0Ivve+
	 2vcSEvnLCNPVtdf8CuMZTZp0XjRzNhCORhmDeBxeg3bbq6FwGTy19SBoidTQEb+Dg00BV
	 7N7bC75/BRPCyvIkPYMzJ3npFK21NmBfZYRXqHnvWO29McQoIo4I8ZOMuqZv42sG8vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798805766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+cyg+0AXG/PmwOrMn/f2WIt4cOBlay13ne0rTbVeICE=;
	b=bLymgcVitstdnpQAMMAFpK9+ffpWze63KjNxxXklZyu8u+Nx399oB8DSL0ZAJ2gEsYqX
	 28Ztub7GOLVakWxKEMHoKPVU2KDbSsCsXka1Oi328nBO0YGnjagQ7bh30J0eUx+/YZZod
	 OAcFHF0p9nbRM14KH8dJskQSTDkqeHnBRmKXM8ILVOwwJUl420lHMq1YinCStGByYY9Ee
	 9ItLBQUBFcZQrInDdHaT6APhN9deIPi8S/SSXw0+gRlieDYxEXlpOGbvMeOcQUeqPvOeP
	 r2DERZ597xRXAaBB+WRL7jcVe4SFmUjpihSVnJgEhZ3FEWAUG5qwzZaJIGY1h1hyhsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K3OQdaKk;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57D78606A684
	for <linux-doc@vger.kernel.org>; Fri,  1 Jan 2027 12:16:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57D78606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K3OQdaKk
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so4545426a12.3
        for <linux-doc@vger.kernel.org>; Fri, 01 Jan 2027 04:16:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798805766; x=1799410566; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+cyg+0AXG/PmwOrMn/f2WIt4cOBlay13ne0rTbVeICE=;
        b=K3OQdaKkXnUPgQ7PgguHGWCp0UfDRCUOaNfwzqa6TnRkx2gtCSxVU+FmmZslCCeQrp
         nODF4+v/9HDdUbpY1sIuCXhC0+KCJLQRmMZ1AtmzdnV41X0KHMvv0XsdfGlyBcm7/fUe
         GxhVCoBT3qXe1s6K1obpY7Srq1tzT98PeqdJ9eRDDUCMC6wX/KK0Y1aecJdwz9dOjHj1
         kag22sECWpdk6wpT/w3mPV14KbC7WUEoN8W1R5gG3qDMAmAvjI5KdYutiQf8zJBmIqbp
         pIaqLZwIT1sogS5shEMUiUvDkOSBgNPJCP0sRk3RRWrBJQ3AqlkwJaQ9d3MDWt8nnBkA
         e6tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798805766; x=1799410566;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+cyg+0AXG/PmwOrMn/f2WIt4cOBlay13ne0rTbVeICE=;
        b=EUdrALo07neXBjkxVnsgmNp8oU2Ri8Aqu9DaILSRWes2TpAMVby0wdhkQSCeLsvOi+
         FG9KffZDL0cslEhukZYFQZxBjC6zZo9pPgwEAmbi7yAqcucTTjeYlx84i3xnCGOnZV3S
         7jOyD6MZ5W8xuR6fBNg5EOyNPARhbLvKxFWkZV6eFZx8o9kqUOP1Vr2mbbwaW+y+9Dtd
         lo3uHIzF4aRNzoHcKrk+Y2mujOm1IZlRJ1WqulkqFY8p91ATs8y8VJovw/gh1v807qAn
         c1FmfK/8XUDzKOrcwHfwgxGdPwqmOGO4CASiRd3TPyb4N4uTlZvpcH7/jR1sjciFwuFF
         3cgw==
X-Forwarded-Encrypted: i=1; AL+hErGHGeCyISx372nSwqHkzN59uughcCqnjOVhG0DJtBCL4rIiAg+5m+AJ5EwsXSb0Wc8J4Zxa5NXqYhY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFx7tXl3bgVNyeA7+CdoXSN/i1cKr5lG1OhwmzzRdByHiSiRjR6
	kUIP77ok5Q12r7Y1aCsbxa4tmXj/3+fNVwNbEOe5+YC+xhdFwrFi6BRS
X-Gm-Gg: AZFdTZdLFvH56eE9XHAMXNMomqjJ45sY6xbD0SXMuFSrD95CDns6f8t1AwliYz4DEGO
	+WlwgdcXZXI79bsTYufKCJR1bQd9CJLi2IGmbj8f94kGzUpHB+OrJch+4/uFc7A7bI0eKR9FrkC
	jm0Og9W+nw86v66bXcVcpWit7nVqIIrDX5SFwToKcaxeT+5VTrnIe/RlDzGzin7JmK8X4RfwJLK
	TVq5B7xNLiP0CM32OPlngf6A8M7vhN2Ml6eItVCc3O8qMsg9e3jsUEvgq/RGaYm2nlhjXtiinq+
	fE+dgNz5gVVcfXQljg0ZRfNEcJLAI5eAwrU8jeV1wQhLFGXTzjrxKnf+CCfmA0Vp5QNuia3WlZF
	v9N4sTJccX/NFZNQs3hQmUtoUwjHqO6m29X1V//i6zN1c53hvz0XYjNA+RpVsVZWGvYGJew66yz
	JOrbTNLhG3W0QZw0UOKm3IacN7jioVYlbfzVffXqXPFBLBJktjN5KZGgFEB5armKr8FTysMyy16
	pfsFPKh6wXWm472KlCmJ82SwUOBVVYzVFxuQ+YdiMu8U9QFvKce705DzDIKvrkk1dOcXu80IWnt
	GX3dqyK+Azrj2HYETjXjxweUQr4tlGVwTS7BuWHPCXQ2VIT4Q5tIk8Qj3Dw1eOWt
X-Received: by 2002:a05:6a20:a124:b0:400:b04a:1798 with SMTP id adf61e73a8af0-430ddd05893mr29292865637.64.1798805765411;
        Fri, 01 Jan 2027 04:16:05 -0800 (PST)
Received: from localhost.localdomain ([112.10.199.210])
        by smtp.googlemail.com with ESMTPSA id 41be03b00d2f7-ce41d156767sm27545810a12.21.2027.01.01.04.16.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 04:16:05 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: linux@roeck-us.net
Cc: linux-hwmon@vger.kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org,
	nmalwade@nvidia.com,
	thierry.reding@kernel.org,
	nicoleotsuka@gmail.com
Subject: [PATCH] hwmon: (ina3221) Fix update_interval writes with averaging enabled
Date: Fri,  1 Jan 2027 12:15:58 +0000
Message-ID: <20270101121558.953968-1-xqjun0315@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

With three channels enabled and samples set to 4, writing 2 to
update_interval selects 140 us each for the bus and shunt conversions.
The resulting interval is 840 us and reads back as 1 ms. The same
request with samples set to 1 selects 332 us, giving 1992 us as
expected.

The INA3221 updates its output after each measurement. The averaging
factor scales the difference between the new measurement and the
previous output, not the time between updates (TI SBOS576C, sections
7.4.1 and 7.4.2.2).

Stop dividing by the averaging factor when programming the conversion
times, matching the existing readback calculation. Keep the conversion
from milliseconds to microseconds and correct the documented formula.

Made with an AI coding assistant, reviewed by the submitter.

Fixes: 023912dbb80f ("hwmon: (ina3221) Add voltage conversion time settings")
Link: https://lore.kernel.org/r/20221108050029.24576-1-nmalwade@nvidia.com
Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Ninad Malwade previously pointed out the extra divisor in the linked
thread. This version retains the factor of 1000 that Thierry and
Guenter asked about.

TI SBOS576C, section 7.3.2.2, describes when the averaged shunt value
is updated. Section 7.4.2.1 gives the duration of a three-channel scan.

With three channels enabled, setting update_interval to 2 and then
samples to 4 gave CONFIG 0x7297 (2 ms). Reversing the writes gave
0x7207 (1 ms). With this change both orders give 0x7297.

Tested in x86-64 QEMU with an emulated SMBus adapter, not on physical
hardware. For all seven nonempty channel masks, eight averaging settings
and requests from 0 to 50 ms, checked the CONFIG word and sysfs readback.
The number of cases selecting different conversion times from samples=1
for the same mask and request fell from 2440 to 0 out of 2856.
Also built the driver with W=1 on i386 and arm64.

 Documentation/hwmon/ina3221.rst | 6 +++---
 drivers/hwmon/ina3221.c         | 4 +---
 2 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/Documentation/hwmon/ina3221.rst b/Documentation/hwmon/ina3221.rst
index 8c12c54d2c..b47843f989 100644
--- a/Documentation/hwmon/ina3221.rst
+++ b/Documentation/hwmon/ina3221.rst
@@ -53,7 +53,8 @@ curr4_crit              Critical alert current(mA) setting for sum of current
                         value for their shunt resistors)
 curr4_crit_alarm        Critical alert current limit exceeded for sum of
                         current measurements.
-samples                 Number of samples using in the averaging mode.
+samples                 Averaging factor. This controls the weight of each new
+                        measurement without changing the update interval.
 
                         Supports the list of number of samples:
 
@@ -61,10 +62,9 @@ samples                 Number of samples using in the averaging mode.
 
 update_interval         Data conversion time in millisecond, following:
 
-                          update_interval = C x S x (BC + SC)
+                          update_interval = C x (BC + SC)
 
                           * C:	number of enabled channels
-                          * S:	number of samples
                           * BC:	bus-voltage conversion time in millisecond
                           * SC:	shunt-voltage conversion time in millisecond
 
diff --git a/drivers/hwmon/ina3221.c b/drivers/hwmon/ina3221.c
index 35aa255b8c..6a890d740c 100644
--- a/drivers/hwmon/ina3221.c
+++ b/drivers/hwmon/ina3221.c
@@ -186,11 +186,9 @@ static const int ina3221_avg_samples[] = {
 static inline u32 ina3221_interval_ms_to_conv_time(u16 config, int interval)
 {
 	u32 channels = hweight16(config & INA3221_CONFIG_CHs_EN_MASK);
-	u32 samples_idx = INA3221_CONFIG_AVG(config);
-	u32 samples = ina3221_avg_samples[samples_idx];
 
 	/* Bisect the result to Bus and Shunt conversion times */
-	return DIV_ROUND_CLOSEST(interval * 1000 / 2, channels * samples);
+	return DIV_ROUND_CLOSEST(interval * 1000 / 2, channels);
 }
 
 /* Converting CONFIG register value to update_interval in usec */
-- 
2.47.3

