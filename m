Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798024865;
	b=GK+Kd1X2CXHTsTStTu63lH9d5Mf+orXT6UiAE7fEO4GTYCfcNDKhD4Wi9Hdev91SFN0Y
	 nSfSO4hJ6cEjpr9KqHzDHRmPrbV1CMAQZUn0PyPqcJjHIt4kTfMFQ9CxF43FRn5i9rlvr
	 MszOO+GqnhZfl2BGktktu5bbIdbyxJ02LxqbQI3Vkx9Jde5dYtdr/Y+t6Z3fhc8U2yV0Y
	 7aX6J/uahLsxJJwcoqZ5/SCltjfQHkSDvW1CXD1MvCcKGcVHhUWk+RGTxAl+mw8zSBS03
	 Sky8Qi1udXJq/YVs4tpxp208atkrD7XQZPe72tuHyQUY3DrvcsEf7J04ctWerjk9D8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Xt9KBkQw/hFvQwNQzB9HwBzS4oaQwIVLiCaMc6olx/Q=;
	b=SdAT/etRnTX+PufpH50oZ2O2hkYzvgJlQKXM5yBCq8wxF4A+cs+SQ5xOAGG2UredLIO/
	 n5cy/LpjAzJajlFBmRhhUZc5s3f4TYz0USlGrbuujgCvL26uWchJgwWlq3VRV6oYtA3i/
	 uPlj4kR0v4H8WYdHT6cfwPDj4hQc7MS0gQj/lcNECm6WS/ZT7KNOJPOChzAd4yn0dqBZF
	 zrPSvO7Q5yKCCRaZqHEiKQsQ6jVw8rlt1WzHd8lLqX6XwzZ69vx/ffrtFXQHa7J5JYDeA
	 jbPwwLgg7jXmbnBRO3H8wet6DPvPdyRV3u7D9g78sApAIFtBrAkAluyUmyMAZLzbzxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yjK2Txf3;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA5BB606A333
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 11:21:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA5BB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yjK2Txf3
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ef23c94113so1405636f8f.1
        for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 03:21:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798024863; x=1798629663; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xt9KBkQw/hFvQwNQzB9HwBzS4oaQwIVLiCaMc6olx/Q=;
        b=yjK2Txf35dsc541G5OIii7pzynEewCpt97RWPT4m0jaAA03n63BZB/ze4e+6ftVr/i
         JPSj330BFPQw8m+VieeO3a0Q+e0Lr9hWEYiFtOpKS0fpYBvdWGT4TSq1nqng3d9Lq3UA
         cpX+Baj5wTQSEKJSBaaYmsSVA4rEJYVX3WnnlPd5Qm2xV8kYD2t3skJSON6EAG0k+ucj
         WV4/fEyKPnU5QfOz214dUflzr+wLDxsrtQeA/JEmjQ46HJIKs2qIDETMQADmrOlq2u8u
         Q81g8VM25lwxevKBjM3R9IRtgGKQ+Z2QUxPjU/oaB1LApAbOXUlib0QprxG42Rk53CMJ
         g2QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798024863; x=1798629663;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xt9KBkQw/hFvQwNQzB9HwBzS4oaQwIVLiCaMc6olx/Q=;
        b=IRix/RJv/E4phE0PuqMMCARuo6CxLYBjc0NLIdKfrqKD24P37nMTs29v/5tNA/NDmA
         DWN8znNauU5JsUs7s/apU3P6OeBK4gfuKgqKwhOiZjkUDhKyv3i51KYnHdpmObkxLdQf
         HW9DHxB+NrGhdlzAHoeylv4HKTgzTgsyGAHnClaFOdpmQ1tBtOB8IDY/h1z3zt7Irbf0
         pqRw/p3TGHy6aOdS+DyFIlbrzyzFs1IPvRgdjZfOFqyq0Yd2p1WxNr4wIETTH9tmBlSZ
         UMXcIneqqU8YfHsd1GVkgFw8EViSweJ9dofzEUER4oPKCx+mpmI7DVhU5xwXn5jQzjwy
         Xi0A==
X-Forwarded-Encrypted: i=1; AL+hErHxKE3XFsXOrUyumwUdEjnL296dQ7Nar8dGTnXjHeMUy/eoErIwY8xaVo7qflD27fQuGnkLQUkJcS8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEceHoqvlC5GTpPJeyfcsRxBKMOwzmUNcDegPzbx+aKJj+jEoqr
	vS9A19CVPngcm8X1qAWiW310LvM5Xg2wXjor4KpMOdhBeehOYyZeQjwu
X-Gm-Gg: AZFdTZfxCSdFPASd28NHuQx6sl86VRoRhgtH8U6IPh5bvI622bclsUFnO58UGLuJveS
	5lKJi1iv2DWx25+ynWtcx0MXyYUaJb5jYwHbfzXsSXV0+Jnj3cyg9kna6MjJvRadNxrXGnZElg7
	rTTZ20y4RNEYM0hEfhSZRaYE3FlEdAaBIbsCy7KfeZmJcbSzJbh848oIz9I2wQzVjvwHaWSPzTJ
	N9YCH7092X+6VFoxbzfd1aRm1NToA5kx3PTuTLtFms1AhkmFPbBXkVDrQ7AXQf1aQrJUdgGZ/rK
	30iTI2CeHzWKlWm02+nN2u6ZshOAUEsCuDsN6jKdB2sDTjeZLOyv5aAJ2PMC2OYM/PcBWO9KKd4
	ePf6plCP0pMTM4aO8bD2vAxICs7CtLWk+7ci91PXlU3oYYG5LAgs5GtaV6K8+R9uAVcqja9OkAY
	x8CintoiPwgHNxa4I+NCp8qt4QoEI4xYl7UHiP80e58M2CaEeFbLBqxHECH2WLGSgocpWwnPNiD
	kzkgAYrGjwZRf2wg0I4l4evg5xXfRUG4PEosOec1XQWDyq4IscjGWLPJYAJXLZBs2YNqfGybr8d
	6S1iMYyaVcbzqkvn60lhzpmqpTU2SZP+iOwQLEpzWlRfA4E5XQ==
X-Received: by 2002:a05:6000:288f:b0:4f1:3e1b:1d67 with SMTP id ffacd0b85a97d-4f13e1b1ed5mr5181361f8f.21.1798024862984;
        Wed, 23 Dec 2026 03:21:02 -0800 (PST)
Received: from localhost ([2a01:599:10c:ecfb:f84:9f08:f260:ccfa])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4f134464036sm8873044f8f.10.2026.12.23.03.21.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 03:21:02 -0800 (PST)
From: Jared Frazier <cscidev001@gmail.com>
To: jic23@kernel.org
Cc: Jared Frazier <cscidev001@gmail.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-iio@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] docs: iio: Link to the hwmon documentation
Date: Wed, 23 Dec 2026 12:20:12 +0100
Message-ID: <20261223112013.46640-1-cscidev001@gmail.com>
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

Link both mentions of hwmon in the IIO introduction to the hardware
monitoring documentation. Rewrap the paragraph to keep the source lines
within 80 columns.

I proposed the links and chose the final line breaks. I used an LLM to
interpret the kernel's submission guidelines, suggest the Sphinx link
syntax, and draft the commit message.

Assisted-by: LLM
Signed-off-by: Jared Frazier <cscidev001@gmail.com>
---
 Documentation/driver-api/iio/intro.rst | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/Documentation/driver-api/iio/intro.rst b/Documentation/driver-api/iio/intro.rst
index 3653fbd57069..6787c3706e4e 100644
--- a/Documentation/driver-api/iio/intro.rst
+++ b/Documentation/driver-api/iio/intro.rst
@@ -7,10 +7,11 @@ Introduction
 The main purpose of the Industrial I/O subsystem (IIO) is to provide support
 for devices that in some sense perform either
 analog-to-digital conversion (ADC) or digital-to-analog conversion (DAC)
-or both. The aim is to fill the gap between the somewhat similar hwmon and
-:doc:`input <../input>` subsystems. Hwmon is directed at low sample rate
-sensors used to monitor and control the system itself, like fan speed control
-or temperature measurement. :doc:`Input <../input>` is, as its name suggests,
+or both. The aim is to fill the gap between the somewhat similar
+:doc:`hwmon <../../hwmon/index>` and :doc:`input <../input>` subsystems.
+:doc:`Hwmon <../../hwmon/index>` is directed at low sample rate sensors used to
+monitor and control the system itself, like fan speed control or temperature
+measurement. :doc:`Input <../input>` is, as its name suggests,
 focused on human interaction input devices (keyboard, mouse, touchscreen).
 In some cases there is considerable overlap between these and IIO.
 
-- 
2.53.0

