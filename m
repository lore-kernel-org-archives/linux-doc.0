Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069254;
	b=EBJSK8mvJ8jddM/+zsHG8k5x7S/sZWiWjFksyOGfN2rf5jQGZPecl0En0LUBVOQhohQ0
	 2zY6yDhdFspHnMUuG9gyDO/X/ydE6tNK0+0/4jbPYFOL6t5Htlwuru/bGnV5O6D7PeRdc
	 nllHOzmf0B+Dgg1bCmKgsfx+SzKhil+ChonNo7CI5zsEbQw+n6jurCjmhWBgEz/V9OZ/e
	 MTQfWTn5WlCxt9Jz7FaelyW+Lj20OBEkp5YTRcrUotVBrVEr33oxD5RaqgUIlMYFgbWaR
	 DnrZb1K8yd3D2SRBa901DpCduwrBfW+0lNyiZP1Is6N0mPuwLyDGm394XSX5QeJi66g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0/UIrMXPTUO2Ww2v/6YcO4NvWeO+HYfpkeQPy9fXN9k=;
	b=t01p2CwJsDSx0uTwD2TmlUbieOrZHTvzUIbmDTzZyZCd3IKeibP+u7JM28vq3Ee0lRGp
	 9TUMVt6Olo6QQ2xzw7rvLPkaBDE7IjNivKfRoF/aHPnVq1bnhfhFmlfqjBNBU6EfRHWQA
	 fTnK6XdpqzrL2D0j6UFgmkiQuz39OLuCpKcPE7hxln7y1Pc87CUOlf3DLRg2S2pjrBFX7
	 vmuRPdhSCigjAHm8p5jr1rZv5gEqvNK7Oud0ZUkJ/TFkLE0FYQ+JaRRv5vNl8kv6jiO5v
	 eYO1Jm5MeuEku3oLoP1Cd3EKAEfZ8MaBv0XMd3qGG2X2lAVPqye2knl1xZ8ntu9/HvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cjCazis8;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D19B606A31A
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 09:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D19B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cjCazis8
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c3a4128725so1293660e87.3
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 01:54:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069253; x=1797674053; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0/UIrMXPTUO2Ww2v/6YcO4NvWeO+HYfpkeQPy9fXN9k=;
        b=cjCazis8cox7TgC5k3Nt1YW8VmG7DhCfBsoGYfjg0olWmvZpej5MvnXViuZTxRc36I
         9nlYaVsnLvKamzNoiWVplaOKZaqraAtfyky1o514MaDRDWtx8gMXkK8iuzBqGLZXlVgt
         W+Wzt7GSnH1MwYB+gwDdv2zVuIN4KnXksHjrAXHPMZH/BJnh3xekfyKkdtiDXiS3T3g1
         K+abB+ivDiisOcXUPtnt36MdciDrcPX1+TNe9L4UyDpMj6kbOot1LvmKae+TMdXAHFJB
         MfuG4JXw8ErfEodoRBiCTOaJbQJDH+E+3h1G4EdKG6iSHrwRT3/dzAtoU9eTtcugSZS2
         M1GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069253; x=1797674053;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0/UIrMXPTUO2Ww2v/6YcO4NvWeO+HYfpkeQPy9fXN9k=;
        b=jmF/gWat0RBjiyB+IcMxUnWIThxu5fCg1l5I+blNrksamel/J6FKY1JJozBXs3ZD4A
         U2HrBDpw3oNSfDOusCAZ00nIfgSupj4nYew3yuvIGo1JidBK/BS6gaZ+dUoniEaXXY4n
         25D/SjB2SWVaLh45aaDD0RnxR0nWFwl271aKHKkHyysh0kzwFf1+sLZcOejd4jUArg2b
         /mLL0CSprt22u1zWpBVLxbBXLRGz71C6zAh4FWAuCimquO7zQybOkxxRms00bKXi+fDx
         TH3VQHpkY4BhTeM6sFiDPq1V87WMzdUXDUoZr2WL6wcmOo4/UBm+glWr6JgBFZkZgpvR
         edKQ==
X-Forwarded-Encrypted: i=1; AL+hErEyK5BcCn8UB3msl1L+hVExt3v9JJd+0fd1pecpJmnFUQgYR+sszvQiCLT+yoEhnwlBADPvQEmF720=@vger.kernel.org
X-Gm-Message-State: AB4q+uGykAcfkWJLUAZqIav+paKillDpRSGghZlbBWg+m9H1e2OX7xia
	2KygGIjGuPE4xxRLKv/DSAJM2Ih4CNvquGtG48X8zMSm0hdkx6SbXYfeRgsKqdaL
X-Gm-Gg: AZFdTZdRtIgg/c48I2ucWt3ic+mNbp5Mb3065aJhPuhArEh7LOlf+B5w539uXLuqbqm
	6g1NnR+OuvMtMhiLrlKdHNHwZai26Rx8ss9nKEobA3SbqqIz1LDEyXCjR3+mR8U1fPW4Zk/frQM
	7msgoif3qMGppNGSvzgt1pQTBhCJMtjzKZLHerPez3UhaMS/yPJxJYkRaAJKDKkYpcZP0BJOruE
	zVxOTxdA4G77CAD2h+pr9sP3VHQMXBOPsj0pwZYJPArLu0EBcigxYN7wPN5p+EOKGkBnanlvTy6
	NO1e/RwlyAZ9lNaE0F1y6yhlp7v74EUfCmcugktdz7XdsYTi3Rv1YGcdvfQWTRmhTrz/gxdbF19
	NnrTBBNJ25Ico4NqzVAvesL3j5BTlsQdrKsRdFLuzS5G66uLsbCkPyULqyUeqRFtwT//9jtr+Up
	ILZeKK+VO/0R+FrwsLuHLpiBib+z8LdJ2qdfi5oTkvGgzuRplfFhQD513fep/SpfvHowQIOpfB7
	xoJn0b/BztRT44p7Pwasd0JaZknRHlFCaQuuV2ddzXj5cvcYgpjbDVPsD1n+IersrEa6KDWl0gt
	fZDqCXjPVaD8QIibSVwZpX1Q/iKS14LcvrDVzK45HkA8dyh0uuv1PTnkRtOdnEo4//o3GjXtRTC
	iURYMU72AcgSyOkdnAmx3VoXAjkyaGcywn5TMsEBfiaEwoiGQ2nEUtNUjlxMc
X-Received: by 2002:ac2:4e06:0:b0:5c3:3b2f:dc6c with SMTP id 2adb3069b0e04-5c515f51863mr290321e87.16.1797069252549;
        Sat, 12 Dec 2026 01:54:12 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51b010f03sm1500e87.81.2026.12.12.01.54.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:54:12 -0800 (PST)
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
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	crofts@kernel.org
Subject: [PATCH v5 1/8] iio: core: move iio_get_debugfs_dentry() kernel-doc to the C file
Date: Sat, 12 Dec 2026 11:54:01 +0200
Message-ID: <20261212095408.134360-2-zoone.rupert@gmail.com>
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
Content-Transfer-Encoding: 8bit

The kernel-doc of iio_get_debugfs_dentry() is in iio.h, above the
CONFIG_DEBUG_FS ifdef. Move it next to the function in
industrialio-debugfs.c and add the Return section it was missing.

That file is not in the generated documentation, so add it to core.rst
to keep the function there.

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Rupesh Majhi <zoone.rupert@gmail.com>
---
v5:
- add the Return section (Andy, Jonathan)

htmldocs: the function is in driver-api/iio/core.html before and after,
now with the Return section. The page does not depend on
CONFIG_DEBUG_FS.

Cc: crofts@kernel.org

 Documentation/driver-api/iio/core.rst | 2 ++
 drivers/iio/industrialio-debugfs.c    | 8 ++++++++
 include/linux/iio/iio.h               | 4 ----
 3 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/Documentation/driver-api/iio/core.rst b/Documentation/driver-api/iio/core.rst
index 42b580fb2989..02229605531f 100644
--- a/Documentation/driver-api/iio/core.rst
+++ b/Documentation/driver-api/iio/core.rst
@@ -180,3 +180,5 @@ More details
 .. kernel-doc:: include/linux/iio/iio.h
 .. kernel-doc:: drivers/iio/industrialio-core.c
    :export:
+.. kernel-doc:: drivers/iio/industrialio-debugfs.c
+   :export:
diff --git a/drivers/iio/industrialio-debugfs.c b/drivers/iio/industrialio-debugfs.c
index a8a3c7a3e85d..b3de1025ee91 100644
--- a/drivers/iio/industrialio-debugfs.c
+++ b/drivers/iio/industrialio-debugfs.c
@@ -25,6 +25,14 @@ static struct dentry *iio_debugfs_dentry;
  * There's also a CONFIG_DEBUG_FS guard in include/linux/iio/iio.h for
  * iio_get_debugfs_dentry() to make it inline if CONFIG_DEBUG_FS is undefined
  */
+
+/**
+ * iio_get_debugfs_dentry() - helper function to get the debugfs_dentry
+ * @indio_dev:		IIO device structure for device
+ *
+ * Returns: The debugfs directory of the device, NULL if it has none, or an
+ * error pointer if debugfs is not available.
+ */
 struct dentry *iio_get_debugfs_dentry(struct iio_dev *indio_dev)
 {
 	struct iio_dev_opaque *iio_dev_opaque = to_iio_dev_opaque(indio_dev);
diff --git a/include/linux/iio/iio.h b/include/linux/iio/iio.h
index 8b3fd7673293..5104392cce38 100644
--- a/include/linux/iio/iio.h
+++ b/include/linux/iio/iio.h
@@ -1000,10 +1000,6 @@ __printf(3, 4)
 struct iio_trigger *__devm_iio_trigger_alloc(struct device *parent,
 					     struct module *this_mod,
 					     const char *fmt, ...);
-/**
- * iio_get_debugfs_dentry() - helper function to get the debugfs_dentry
- * @indio_dev:		IIO device structure for device
- **/
 #if defined(CONFIG_DEBUG_FS)
 struct dentry *iio_get_debugfs_dentry(struct iio_dev *indio_dev);
 #else
-- 
2.43.0

