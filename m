Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069254;
	b=s9axE6pQyijxui4z2IZ6L2/8hhYR09NUDvF9HzZ0gJSrUvM1yFNKLFTbrZOrNhDvWrdd
	 laUFrxO1g+4S9Lv6bmm///6WJgr0ee2/Mreqr1EUtsqm4JQ4+ipqLvkIj3KnLgdV4z1jC
	 mWiwqKtpuYWe8sXG4g9Po4/9YhywQ8j3FXR2etvpwUanLTF0OCWuMIGJWkkJY0GHGo70C
	 A4yw55LahGO95+707eQ0z6K5KygmDfyNkGKjJ+5Bd8yPEoZtl7loB/AnOxG0ZMUowRT5F
	 qC75en/5aOYLGemT2JQ/MOGmIFDsAIX+Zyt/OGd2ne7c3W8NiuZPUw+TmuvfjRvDRug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZwSJow7v4f6Sos+anTQQTImacX/ic1+sBC4oSHnsjuo=;
	b=VVQ7gWHDpZP4hZEAJiVpEdYDsaA50HsY8SV9YxfY5nasjBVhl9S5uiieBw+3LblhU81a
	 3V3RDibSAn+iTdhLpO/RD0rXFp1vqN0FV+/RVGVzDnHy0GEA5/62N9bV38M8JcAMfkeRb
	 k+u5hEOzPpzSIazcIZlXWHW9j1+5Tpl4lhbcUwsP8OCy8P/9rpUjTuXu2npinca1bdsGl
	 eklkl0BWMObOcrW0YMwt/73+8mzMOV/CFotrrN7CE4SBA1Nnb9qmh28vUA0yq0B2IRuHS
	 XAbizPDSQu4x1xcgOP8WkPghBuxIlfCfsh/7YbOOTJ/3bRJIeXz6xCXibpAEW6I23/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="G8y38JK/";
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A960F606A31A
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 09:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A960F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G8y38JK/
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c3b24a1eafso1343963e87.2
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 01:54:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069252; x=1797674052; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZwSJow7v4f6Sos+anTQQTImacX/ic1+sBC4oSHnsjuo=;
        b=G8y38JK/PtXbhWSR8CREuIdw8PGtOIYvj8U1qv06Vf3ij23SCEagl++YZD4smrjFq8
         VZ082efV1HRZh1hk+g7QrwYKMKYYN/WCh3TkuvosqdumUBuadnlIohxl5l47PbCbPW5x
         OnYHPixGnB8h1Vxduuv8cUq60M7Ng0u98IEGfFnJe5fGz5hiTSSxfg5e777xNU+jMQEB
         fh8ECCGyNxUHHw+J+zrgYnYIR78GH2VgMnpWHWUO27K6f94fpk8Pbs1YjZ9aqct9JJjS
         cia+j4zd2Ql/+SBLAQu9jUly6i9HHWebprDcqQbZoQnrkc4sZ2cEzSJZbToY2rETnlFN
         IxSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069252; x=1797674052;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZwSJow7v4f6Sos+anTQQTImacX/ic1+sBC4oSHnsjuo=;
        b=0ONPPsHK6U7IXQR2g7zESbLmnvhqKAyMzv0IBKRjt3fVT9+32aUii7+VMeY0lB99wq
         XozjtFOkC7xE2adsffwpbm8e+ATlNkV0xuR+U2Se4+xCcdQkz7uqoWH2O2iWLWGwYluO
         vOoWNOxYq/K59jryl0gBAfvWj4gEXlCp/WWzA0Dl6srWGwikqzKdJggzdFOXe1JXxLjF
         eCXrRpiVa/NU5sJN+MJor5M+iVSxn3cqYhoOudayVFWwQAPgAB2diDn4zAWoMmcgKOTY
         TFpuIFvFUNW4sr7xc0E2l0UFX5ckYzOS4QEXN4f7kba492FWZvisgeiruZf7tJDLDyC5
         CH9A==
X-Forwarded-Encrypted: i=1; AL+hErFM1ij3Wwmi++oCmJlRc3Fzp/9gmPAPccA2Yafwe/57cSnMEFtREr34zzXWpUjCSvw9VORLVctl62g=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0wGL7k1pxD9Vus8p0HHDN1yrCaMYl+Je7Qu3OEhiA8yO4ebPY
	+zqSBujaQXjSU+ZV8jOHPLhFgDxrmjGzwW6aAGHZh12NJLCNxmImLt1f
X-Gm-Gg: AZFdTZdIg9myhJkUctAkgJ1bduHfBnKtcsrpfxfrhj3tnufNph/4iR67wC1YUhIJXQ0
	xM28l1P5vg/LembwHqeiojDqgKDsf7ftek3Y4BRlFHGyar7T14dDcWAiIZOGIFcZF98DX0Z1Ic1
	jeGOaX/V1LX1MOuXoVqIl3lwundJMT4tuMWc4pTMrB+c6CGW1hOMo9RMarTAYGGR8GfX9L5Qnhv
	glcWLT+SOkmpnQrPYu3H7/TGdNuf+YyKe9PZ+2+dnm9OxK6MhdX/JnYaR7zQmHbs86JZB+Hd441
	z9RpmhoMli4zMcsWLetGW/Ib5NdL0mMYPCSa45JgUX2ydktuDWIJgjxkPmy+pUoEN9uSabrizO4
	hbmPsTcSB1Mn0K7lc2jtlorOyZ9m5q7iHKUjCM4TC9t3H17XipBr3Bx2mVy8VT2MhkGzN+0R08m
	0XMN2Eba+CQu2aglMCv3/zUoEJ402LgJBBoaQSVcEY4rsDtu7slz2hVs3mSDmDxerXnP6xN4ni3
	e0IuZQK7mng5423lYquW2dTweaw3/QcdKl5XgZ0Yzl0jwXUhx4RsR+3mlC8tmChCj5zD6ijqwSP
	yCOvb0/dAaTApow8GT7Pn6svCoMu+BCQOLD2gpq5/vl97u7dQ8VHbxNrNNjcLlRi0h0pk9fV8Lv
	wlsENXTeKEvPBDjjVEwZ+U3A+jOtDrE/JAis6U/w=
X-Received: by 2002:a05:6512:340a:b0:5c5:977:a11 with SMTP id 2adb3069b0e04-5c51891ed14mr146355e87.12.1797069251661;
        Sat, 12 Dec 2026 01:54:11 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51b010f03sm1500e87.81.2026.12.12.01.54.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:54:11 -0800 (PST)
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
	crofts@kernel.org
Subject: [PATCH v5 0/8] iio: debugfs register access through regmap in the core
Date: Sat, 12 Dec 2026 11:54:00 +0200
Message-ID: <20261212095408.134360-1-zoone.rupert@gmail.com>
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

v5:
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

