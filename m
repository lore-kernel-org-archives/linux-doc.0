Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797724861;
	b=HWVVlmPWx5MEQsHJAd0t1QMBwr3jzke5gNr3GxQ1FMHrTfW+R5Sa5Bg6WnxLycrTzFQk
	 CgrzxwsmyMqaLWxDrKPZ7AmhOSMf11vLVXv3VYhTsHA4cTZ1GmBC3GTv3bPTNpt14stTi
	 fcH/ME+rBhWfCSolyWTpd/sqryPMxL4JD5QOwVPNVcAXT8mQzxnEAefGF7il7QmYKrui1
	 lvaZSgu/2UCnmBXwH/V70jFoBiLwctgdFo5/RFOYr+tjsgjLHxDo6Jo+BWXNGzO8lrKaF
	 SPuVsMY7ZgVoQh/beSWZMOZLUJmk+Ib4kr6kRaDLM1ITtKlGa+Kxs0K8vnSK0777vbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797724861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hfzJdCvhNawMb3+Z4E0eQfq8AwJyI07FhoOKGPAgp2E=;
	b=UstOYMINeYNqlixlyQhCUXtWF1C4oBbpHFmkrefmeSfAeoqadxMwiIYAvfMp1/rHedJv
	 3HC11iQP4XRWLNtDH2OqqT5PykoC0cUvcU4Iq+TyhmPd7cyM82Kf0oukvp5LYbCwN9IIL
	 3lzQ7jTCypyaNXo1yrwk6gC5NOybwIvCBZTpyazGMAZT0CFO7aEVb2E08WN1HzE2BDt+Q
	 7qdOCpaGAco68i0IQRZwbkkE6m50hGOtdWD1q5kSv2xcdMEiH/QOmCA4UXsB+Mi1AqQw8
	 kTAzGJycd/kZA205uoPhIA9i6m3bE69yyvWtRfoGwF3UeXJi8IwonVx/RfmmSARXxuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=niPwAaa1;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E52D606A32F
	for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 00:01:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E52D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=niPwAaa1
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c50f64df7fso2556641e87.3
        for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 16:01:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797724859; x=1798329659; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hfzJdCvhNawMb3+Z4E0eQfq8AwJyI07FhoOKGPAgp2E=;
        b=niPwAaa11JpZttuZk1nelKdIi02gLTOw75wzKoAak3Xfixtj4oReo3Epni08VHh7sJ
         y4hdMjxhzwoOBCQBU/GtTqA5frwpadubsqMA2Nf9W34e7/XXBcs63l9UuwW7XLIQ5WHO
         bnY7NDccZ2bVUI/BWdjWU+8QjQRaYcz2y2vUG+yeUoUSSu4UvNVCptfFaMmiEAo2bSRg
         +l0tU6fOonyeuSX4tz5AkLvGJgavghcEhxILs59swM595i5wMEfGpSsOT9wxMXtZEOqb
         Nzai/hD8xeFLjkWJR5jvw7bwT69iFFfts7g15KctywDc/6pYsFsSTwId1wBCvLcFr987
         Y9eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797724859; x=1798329659;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hfzJdCvhNawMb3+Z4E0eQfq8AwJyI07FhoOKGPAgp2E=;
        b=CD6EE1vVoUDiZfdDJ69n4nzBolZr2lz7SVVf0lu+mkrtbGGvnLs4itBb8sUayQThM1
         rcNpQfp6fVXUxx/kzFBv5kUlP1N3gVZGpZdIL+gVqVxPl7KMIOG0PFboKXs/mlefu6WW
         kBdxpqnKUkXX+oIE1tHCl9fr0NtDiG675gsu7ZFRJALdqamRLvTgYzmuD/K/3o19Yqm+
         KWC8DXOTA387ZvF+jrpQwSdrbnUH2eFvxn3BH5RpWNvy78SFznLvm1kgEpTGe7GfE+62
         EctW1buNg9/OJb6QciYisUz8SecdBOD2/4Tp0qSRIlnM5sCFMI3pazv4Q38/qO3b4ATk
         JBXA==
X-Forwarded-Encrypted: i=1; AL+hErHLUEATxPtA8wSLTsl9MVK9KZEV+COi+j60mKFCTvju1xaYpLuL/E41NlDMfrWTW97LshaoX3g8Swg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuHVSymaHK/LL0VxWmweeyeeuPrHCpFCnQnfskmoyR3lo19AJX
	0YnpEutb0xQtcurmQMszZ77sW1I7l/5G4DfFeYQ+kP1kGU5SrqA1xDAJ
X-Gm-Gg: AZFdTZeCjxJuEupQrXbw36quHddO8Uf5b/dXlkYCavUmglHBsb/AAZJxOTaqgx6+NVv
	XSB9nYjbQmOhoaHLpX6POPsUgVdTd480EQi+HVzBgz3dMvVYY5N83DHlgoZhL3fm4903eP+/+14
	aTdmpdrHimmgLcAuaqm+Nzm53cZCfuNhIaP30ncTntnSz7wDTGstCRB9UO11UL1289X1EvXo7SA
	6L/YXewN9CIhjMf6LZu9CqroKDWoCNAoC489KsFVUdQUP66yh8LL3H1wGfkYfvFQBMDxrEoFZWS
	+NopRPoasCC7dyQoQ+zOwbnxxshk22VXnHT0hdUVxEFjDGQIhB/Ptuto6PoyO6inPMtD8hZGEip
	Smb4dn+ogjuw49LKI8+OtVX8oUAs1lqxQEzDcUcfWoepfn7E3kAAeQ933Dcpvwwbl8vaxEpGUXL
	eVcHwbKwWwC6uTkhJnDWUmIpEU5Iqr8r4mVhZ+YKUaiZq2gQZj5gFQzdMI5DL8G9qT9NS7CtiPN
	m9T+8mrX61zg6GYAHnllWz7WiiJRvyp9MU1Mi71DnGJ75pHxjt4cIG6/4KJQ4EgX0U0p09HEsMa
	ekOs4soRID9qkW70FavIr1BYF2tgUXR9V8/vEBapSZZqgp5mPxRnI/y108rfZHG2fmrt+dHuXfK
	S+NXdJzza4Lm9I/ehsOuBUlwrTxXKEhM56wUo1TU=
X-Received: by 2002:a05:6512:2522:b0:5c5:671f:53d4 with SMTP id 2adb3069b0e04-5c5808aee8bmr610276e87.3.1797724859095;
        Sat, 19 Dec 2026 16:00:59 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a27asm594242e87.69.2026.12.19.16.00.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 16:00:58 -0800 (PST)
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
	crofts@kernel.org
Subject: [PATCH v6 0/8] iio: debugfs register access through regmap in the core
Date: Sun, 20 Dec 2026 02:00:47 +0200
Message-ID: <20261220000055.301209-1-zoone.rupert@gmail.com>
X-Mailer: git-send-email 2.43.0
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

More than 25 IIO drivers implement .debugfs_reg_access() with only a
regmap_read() or regmap_write() on the regmap of the parent device.
Patch 2 adds a core helper for that, patches 3 to 6 use it in four
drivers and patch 8 adds register access to dps310 with it. The other
drivers can follow in batches. Callbacks that take a lock or claim
direct mode around the access are left alone.

Patch 1 moves the kernel-doc of iio_get_debugfs_dentry() to the C file,
as asked on v3. Patch 7 is new: Sashiko found on v4 that two dps310
registers are read from the regmap cache, which shows in debugfs.

Patches 7 and 8 are tested on a DPS310 on a BeagleBone Black. I don't
have the other parts, so adxl313, adxl372, bma220 and ina226 were run
on i2c-stub under QEMU: direct_reg_access gives the same results before
and after.

Based on iio togreg.

v6:
- 1: Return section says "or an error pointer if it could not be
  created" rather than "if debugfs is not available" (Andy)
- 7: add the Fixes tag for the driver that introduced the volatile list
  (Jonathan)

v5: https://lore.kernel.org/linux-iio/20261212095408.134360-1-zoone.rupert@gmail.com/
- 1: add the Return section (Andy, Jonathan)
- new patch 7: dps310 FIFO_STS and RESET volatile (Jonathan)
- Reviewed-by from Andy on 1 and 2

v4: https://lore.kernel.org/linux-iio/20261206100326.45569-1-zoone.rupert@gmail.com/
- new patch 1: kernel-doc of iio_get_debugfs_dentry() moves to
  industrialio-debugfs.c (Andy, Jonathan)
- 2: no change to that kernel-doc any more
- 2: regmap lookup split from the declaration (Andy)

v3: https://lore.kernel.org/linux-iio/20261204181105.150419-1-zoone.rupert@gmail.com/
- rename to iio_access_debugfs_regmap_reg() (Andy)
- 1: kernel-doc of iio_get_debugfs_dentry() moves inside the #if (Andy)
- Reviewed-by from Andy on 2 to 6

v2: https://lore.kernel.org/linux-iio/20261128184025.87548-1-zoone.rupert@gmail.com/
- 1: the helper moves to industrialio-debugfs.c and is NULL without
  CONFIG_DEBUG_FS (Andy)
- Reviewed-by from Nuno on all, Tested-by from Petre on 4

v1: https://lore.kernel.org/linux-iio/20261124065016.185124-1-zoone.rupert@gmail.com/

Cc: crofts@kernel.org

Rupesh Majhi (8):
  iio: core: move iio_get_debugfs_dentry() kernel-doc to the C file
  iio: core: add iio_access_debugfs_regmap_reg()
  iio: accel: adxl313: use iio_access_debugfs_regmap_reg()
  iio: accel: adxl372: use iio_access_debugfs_regmap_reg()
  iio: accel: bma220: use iio_access_debugfs_regmap_reg()
  iio: adc: ina2xx-adc: use iio_access_debugfs_regmap_reg()
  iio: pressure: dps310: mark FIFO_STS and RESET volatile
  iio: pressure: dps310: add debugfs register access

 Documentation/driver-api/iio/core.rst |  2 ++
 drivers/iio/accel/adxl313_core.c      | 12 +--------
 drivers/iio/accel/adxl372.c           | 15 +----------
 drivers/iio/accel/bma220_core.c       | 12 +--------
 drivers/iio/adc/ina2xx-adc.c          | 15 ++---------
 drivers/iio/industrialio-debugfs.c    | 37 +++++++++++++++++++++++++++
 drivers/iio/pressure/dps310.c         |  4 +++
 include/linux/iio/iio.h               |  8 +++---
 8 files changed, 52 insertions(+), 53 deletions(-)


base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9
-- 
2.43.0

