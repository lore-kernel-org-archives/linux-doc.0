Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697299;
	b=ZXQ70Y0CCu6/CcD9q6oEKDqs0tgJGA1JI/7T/WRQZp/YgY9bfDjpGMG2pW3pqxMAnG9c
	 oK4U1Xh7VEA63kSlCS0AQxZBUv+n9hXAf0fU86dEBVOIVF1PIBywGBeQ69mBUAj3xuwTt
	 TFf5nkcXPRjXuQ3jTepRpaDWvgSsZ3ExT3kq53IA156mOPt2IZQli1YA8QV0pyaIsLGQ5
	 EmaNv3leKpsgYfS9zPhivy45FbK6ukf0+zkbokhICo8qjWFyF3Cu1YXTJg/uGmDJXLPs+
	 LiOE4h3qd+KTgENny/dp7L9drtExt7Xo5dVi6dbKUJtbDafe3pHBk9mB7q77vEuG1EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QegVW42k+680LZjPueREg95aK8x5qcaD/TmMY+/OVq0=;
	b=IdguY+kV4R8wLCTw64afNyiuDjn4coiNZIc8AOdyiDuDFL0ZrzDNx8DZAhe0poJqq+jC
	 0m5LN+WvT4ZEcR9htOp3qwGz6ea8inUlxAvUVkvWxQumVV/R0ZLOogBR/d828qYcYO91+
	 /RQ/w72MUjRU0tXwMjAHAXidcMsaTiv9s3NJAjte1J/tWrTzcdNOF96F4tJn64QfrjKU6
	 q/shPH32Hx7/Va7mv+BsMlNV4vyNV6YXsafbCopfn63AM4BR/rRa2ug8P7KwoFDgnaKS2
	 tibg2X56eae4VtYc1UHD6lvQcuQiQ8Om2hKO4CHI6QlzoPVUcQA+wtHGcKGF1aGpijQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QbEHSWRQ;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81338606A33F
	for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 16:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81338606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QbEHSWRQ
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-95284f2cf2aso24972285a.1
        for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 08:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797697297; x=1798302097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QegVW42k+680LZjPueREg95aK8x5qcaD/TmMY+/OVq0=;
        b=QbEHSWRQjIioKTWMOThgH7qIhCyEpBcrm5xWwNT9iO2QFEu/lZN5y/yYP/jnYxt4oD
         eWyW6Oej9I3guofwCwlBK3HFGIWWu4LxQnvtuq2fyECABDBZoRoUBn6TaDb2DZ9WoYPa
         hUAMKxN/GPnIKn0941tjZOc6MpUZ+pypNYEk1wrs+1kg/DFJkl9S403oz2Q+0KME8uPy
         fBut1dU7Wt1Q4CPE2C8CaxQ2A6VB8IW0mvSA90SVwweepksboWdqSVvU2LKB1LiL7ihY
         nGy9E0MkTxFr8T4Obw3719iyOL3JvtR3ZwB7xEv90MDbcA6Hl1o89jnYQ9OKoulI/C73
         A1xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697297; x=1798302097;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QegVW42k+680LZjPueREg95aK8x5qcaD/TmMY+/OVq0=;
        b=1tTsR9whArE/Gq1KpU1hkYW9xQnXvKbM75XE+UjA85vgyE/6FGUegyqkYkw1/qo2iE
         2JFoO9rjEX/izN+YR5AeFWArmZ5AVqhnU9orvd6W2YV28faiNBPmlNkHMR8fksiqpmz8
         d/xSJzbQZyRi8QbJ6RM90CBGu8vrUSWkcqUAG/N5T2k/X6Ba7JT8Ht2KQn9lM0u3V9xu
         GCCBEOYZzFjoGd02cp8L4OZkhh029cWQMUMwYZ1kRQnrH7A68TzcrXfA0CJ1nIOu60+0
         2pc/9O0CqBzfOIcMzCM5c6InpyzdkVds5tjISfObKiyULNNGtzLRrlFdOR8LCVUSNeNE
         oWrg==
X-Forwarded-Encrypted: i=1; AL+hErFUROPMshbdempLtxfO4YyLXrrCZJLzdZlnxa7gb4+gnvx3YwtAf1f+xx09kDV2R4LXKZwx18YPDCU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcnHXe2qHGOefC0WkohpI16k9aGPFJPbSas17K+moQVBFh2gYy
	dlsRT8uTKOQftQG35gPXXQGkyy5vSE9bfBuZlQqT8MgYEuLm4ftQYskJ
X-Gm-Gg: AZFdTZd/J9U5JDzQcJgjuAFvDBmor/XirkRKwvEb9BnOFH/9FTjpPa69RMaL6GvCGOx
	m4nbHk5dxx4QVIgJeBf+HKnylrWVPsuBiwvDug/+kGAgQ3h5MltQk9uJO/iv69b+Wb+y8yFLNtm
	M1OPsI/IOIlmdH2YifVk5OKw5/9zR6pgRTfTZNZb9yq5gthHY7aHjesh4mhil6mZq1bv77GcD29
	5fuSrmWuL4wQz69ZiMqcVNyXZp2AL/7/gxbswqdrqAgLee6zrhRlnXsrIyXg/0/XOmeMnc/pNdL
	ZY1ca0y+eCrRRDKg9GpAX7c9LgCQ40PddkJXr9+3vNJVJaUfb1X+Da0wIB22pl1+AY7PlHCzezI
	chFrM8LyaHgG1zP1V2wdn0JB7mKSGz1WACeJEPfftc4XTLvXWkhLcaeCKSRzFlFfXjQFt76IQHh
	ltCVUVQjxdddcPyfmrxCa6XCSgKTvWGJax8LnsQLPs9AhxdVHaJR67SqJWthJgU4yHGr+uPPsnV
	9y4zsuMrHEJirHMnuOBCFl5ewWXlPBIJ/8UZaCGDK6bW6YMnyTUIizzTj+o4J/1IUlwcinsVh52
	e5AZBv0W4ycsh4pM8O58cfYueb03bFqkqYbQzyojzf5a4t5QC1S3epGcEfZEkgFzIZ77JYRnkNb
	A
X-Received: by 2002:a05:620a:7001:b0:949:7dcb:c7af with SMTP id af79cd13be357-951dea60d44mr368850685a.64.1797697297306;
        Sat, 19 Dec 2026 08:21:37 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c091:400::4:1ffe])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350e64sm156636885a.5.2026.12.19.08.21.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:21:36 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>,
	Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	Alistair Francis <alistair@alistair23.me>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 0/3] hwmon: register inputs as IIO channels
Date: Sat, 19 Dec 2026 16:20:59 +0000
Message-ID: <20261219162102.25791-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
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

As Guenter asked in the HWMON_C_REGISTER_IIO RFC thread, this is a
simpler starting point.

There is no API for kernel drivers to read hwmon sensors, so e-paper
display drivers, which need the panel temperature from their PMIC, look
up a thermal zone by name.

Register the voltage, current, temperature and humidity inputs of a
hwmon device as processed IIO channels when its devicetree node has
#io-channel-cells, so that consumers can use io-channels without driver
changes. Only polled reads are supported: no events, buffers or other
attributes. Then add #io-channel-cells to the SY7636A binding, after
moving it to regulator, where the TPS65185 and FP9931 ones are.

An earlier version, using a driver flag instead of the property, was
tested on a PocketBook Verse (B288), where the e-ink driver reads the
SY7636A temperature through io-channels.

Patches 1 and 3 are for the regulator tree, patch 2 for hwmon. This is
based on regulator for-7.5.

Pablo Mazzini (3):
  dt-bindings: regulator: move silergy,sy7636a from mfd
  hwmon: register inputs as IIO channels
  dt-bindings: regulator: silergy,sy7636a: add #io-channel-cells

 .../{mfd => regulator}/silergy,sy7636a.yaml   |   6 +-
 Documentation/hwmon/hwmon-kernel-api.rst      |   7 +
 drivers/hwmon/Kconfig                         |   9 ++
 drivers/hwmon/hwmon.c                         | 138 ++++++++++++++++++
 4 files changed, 159 insertions(+), 1 deletion(-)
 rename Documentation/devicetree/bindings/{mfd => regulator}/silergy,sy7636a.yaml (92%)


base-commit: e6581ea5f055e3bdbe2d8333c477f8c4f939e49f
-- 
2.53.1

