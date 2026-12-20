Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797724866;
	b=pqLAAUMyYBkuciZRxaF5XhPCIFvIgL/sLe4xcrzvNvPYMEsbrDZuAhtsKln5HY+Fg1X5
	 RQaL2pfUG7p4YJL8B1rReDI0cJKI4mluM1LDRWcvhsos9zM+lmjdIyP7yxU1GBYu7ZuOi
	 x9HczWBWF2peIyj4pQ/J5vPyO3n6qktrfcysPbljMaqthz56KY7gZW++Giy6Y/S+9/7o9
	 2csMrShxWAmKiTOWpUxNSvkTM87Gikz32DJpzLCWvtUId63VM0Q1OiuWfPFX/tYD/cx7U
	 a23vcdoPiwkbxPhL7/td+7ZBzr/+Is2VsgUQqOFYHTundHWR0ADT40gbHV5I+viPeyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797724866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=l5RisTB4OlJGXy+nEGCT1+Kf6rdoUbGl/5uO9KPzpPU=;
	b=DWOwyRPdzPuMHD/zxA330im5XLofaSDHX3agfcEfKJwq8HujjDu8zvFaB89+ugcaK2dE
	 E8ApxqmdbIfxaaG9tMMZj6lAv57bmng0WmjHjv7JW6KvLn/hiKEk0jlW/dZHSqTXe3Ff8
	 uKdkXBN9Nq1hf3VErCrhG75ULqn1ixyFaKoOBdoGYcTp4bCCI66zI4F8QUb4B1EQDR6G0
	 olxOE2640P8d/l3YyQ+EwFcj5QtihrFpPi3cyBdofgPgRDMtb+4bttG5cSz8L/T09M26p
	 C6drh7Q8PSGqdhbo2LYk62LW0rYCxede3jiF7To3VLtaFan+FgkISIjxfUdA/Pm/CXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oPbXvUL9;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F94606A32F
	for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 00:01:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65F94606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oPbXvUL9
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c3a5476ed9so2376146e87.1
        for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 16:01:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797724864; x=1798329664; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l5RisTB4OlJGXy+nEGCT1+Kf6rdoUbGl/5uO9KPzpPU=;
        b=oPbXvUL9Rua1gzqD8Mk4rzUkciE2MAgrvdYlCBnr0xQDbwZicX97038HB4SvcwDERq
         Zpcu1f192HuYOVC5oG1QYDg+3jSjYc6r18ZF19Niuqt8ha6bTUpEt9Mf/DAmQf9ngetK
         JuEytz/cKPXYZBUSBWvnn7VQL8cFJl35EmqHZJnRugNqjimcTSCLN5POSDs0MA5vgJlQ
         RZBdhrPEq8UhbMbTHZW2lAgMEZtKtzXfsLcvbxlDmlO29xCHEcRmOXFyaBWtIN1huvgd
         JIHHq5VUIEfdsVSn/W2oedoPPECagWJ6WD6KNJq/kIqm1nzE5whGzK/NKGqbdIGdlzMw
         M76w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797724864; x=1798329664;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l5RisTB4OlJGXy+nEGCT1+Kf6rdoUbGl/5uO9KPzpPU=;
        b=rDyYSO0Z1i3EoRI/lvPYpGdoOcE80YCXyCm5oBtatXDrWO8mys+D5kcIo9PGwJWFXZ
         20ZEEhpA52+Dmg7regmjy2/sNm2YDmAsdUlQC0MKq6+mJto2fLQ0mIlK9u4ER1OUMz0X
         tPQjYkgHS4YLIYSh1y/RL9CNimYV6fWmMemmzXs1DX2aOHQGkH1OILdx9ghqc09ZcjpN
         rik9ZRbr11jVeac+m9hdcFFpfEk8qVYuvRsoB+krr6bRTQdX/SYqA4PbfP1vNUz0IS8k
         uRXuGPBFolQIHENRen2LI200yGX+ZAgfiMihcaWUIa94oBA3tkAXkAAYHv3rVwUa7m9g
         7ysA==
X-Forwarded-Encrypted: i=1; AL+hErHPeGWXKklLznTZb7pBpYd9AokeB9IHIQYzD6PMERojIZA5dmUldSzQDh7jhCf1IGR0gk0ieVZXuHs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEI1UGfdPWK+KpKynMrqIHzePQB5VvnfO0Voq+Z41Js0mtK5aIp
	xykTvi3RB4fNLMIfY38WKuQG1HJJshcPndAKon8H87nECXKQbF+dU1/8
X-Gm-Gg: AZFdTZfreIepQs+GQz6HMPnlpVPRPmgbOX7SMer6LWn5jG3+1l+02FKdtDupCjEprhW
	9LDE1VzAdLEBR6IE54V1tNoVCSDkfw7mZjNhdZ9GbIOQpAs8uiKIbtPjlgWswxrgTHGozmQfapw
	TlZNzeCQMGGbSnUoW39YYsyE/wdIua4JNv02CYe6QWg5e8iilpFPlyuhzrwcxqGolChdCOokeWw
	9A/q6njEeZx1ppTMUwK7CaLLajBPEOYjgpRck2dJvc117jBH5tDCO8GIMzAH/AqW8TX55j2/kwU
	gZBpArrSUhTd9dy80oDlXgHihRNm0kkiM4OH8DzFJfAfU4wy19BVp/imD+36I7HsM2e5og1iIVL
	kr4m2W2SkLmcbGfLpfFRgxgXajQabsxXkLoYggpE8pYkCnW8Jt7OedWyzd0tkIihrnb+q9TO9jc
	IX51JmlErgRQM2u6ZElr7ItpfcWuLZGaLi91rkDmaLXSfwTlyKOMmxVTORGlRcw29VUTmqeEHp4
	TuRjOshbpdNSjKG2Zk3nWJCZnjd8fq2wFedOehOVxo2TReNe80lJsWLTPPQ2a4M56ESQg+oGOJW
	rLX76z5Z/JHN1m0X7MS3TGNc4t+0vWH25qc752jAeZY0QFs35kjwl14bYJ/JJfTsIBLu+OXW4sX
	OT4z+UYMq30lO3xEaIT7lQLuxpXcOwsb5xAmP/vM=
X-Received: by 2002:a05:6512:3a8e:b0:5c3:bbf6:48a9 with SMTP id 2adb3069b0e04-5c580a6d4admr853635e87.61.1797724864371;
        Sat, 19 Dec 2026 16:01:04 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a27asm594242e87.69.2026.12.19.16.01.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 16:01:03 -0800 (PST)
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
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	crofts@kernel.org
Subject: [PATCH v6 2/8] iio: core: add iio_access_debugfs_regmap_reg()
Date: Sun, 20 Dec 2026 02:00:49 +0200
Message-ID: <20261220000055.301209-3-zoone.rupert@gmail.com>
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

More than 25 drivers implement .debugfs_reg_access() with only a
regmap_read() or regmap_write() on the regmap of the parent device.
Add a helper that looks that regmap up with dev_get_regmap(), so these
drivers can drop their own copy.

Without CONFIG_DEBUG_FS the helper is defined as NULL, like
adis_debugfs_reg_access(), so drivers can use it without ifdefs.

Reviewed-by: Nuno Sá <nuno.sa@analog.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Rupesh Majhi <zoone.rupert@gmail.com>
---
v4:
- regmap lookup split from the declaration (Andy)
- kernel-doc of iio_get_debugfs_dentry() left alone, patch 1 moves it
- htmldocs: the helper is in driver-api/iio/core.html

v3:
- rename to iio_access_debugfs_regmap_reg() (Andy)
- kernel-doc of iio_get_debugfs_dentry() moves inside the #if, so the
  new prototype can share the block; kernel-doc output is unchanged (Andy)
- callback written as .debugfs_reg_access() (Andy)

v2:
- move the helper to industrialio-debugfs.c (Andy)
- NULL without CONFIG_DEBUG_FS, that file is not built then
- Nuno's tag kept, given "With Andy split"

Cc: crofts@kernel.org

 drivers/iio/industrialio-debugfs.c | 29 +++++++++++++++++++++++++++++
 include/linux/iio/iio.h            |  4 ++++
 2 files changed, 33 insertions(+)

diff --git a/drivers/iio/industrialio-debugfs.c b/drivers/iio/industrialio-debugfs.c
index a7dc0a0d0143..7ac46824a9ad 100644
--- a/drivers/iio/industrialio-debugfs.c
+++ b/drivers/iio/industrialio-debugfs.c
@@ -10,6 +10,7 @@
 #include <linux/export.h>
 #include <linux/fs.h>
 #include <linux/init.h>
+#include <linux/regmap.h>
 #include <linux/sprintf.h>
 #include <linux/sysfs.h>
 #include <linux/types.h>
@@ -51,6 +52,34 @@ void __exit iio_debugfs_remove(void)
 	debugfs_remove(iio_debugfs_dentry);
 }
 
+/**
+ * iio_access_debugfs_regmap_reg() - debugfs register access through regmap
+ * @indio_dev: IIO device
+ * @reg: register address
+ * @writeval: value to write when @readval is NULL
+ * @readval: where to store the value read, or NULL for a write
+ *
+ * For &iio_info.debugfs_reg_access when the parent device has one regmap.
+ *
+ * Returns: 0 on success, -ENODEV if the parent has no regmap, or the error
+ * from regmap.
+ */
+int iio_access_debugfs_regmap_reg(struct iio_dev *indio_dev, unsigned int reg,
+				  unsigned int writeval, unsigned int *readval)
+{
+	struct regmap *map;
+
+	map = dev_get_regmap(indio_dev->dev.parent, NULL);
+	if (!map)
+		return -ENODEV;
+
+	if (readval)
+		return regmap_read(map, reg, readval);
+
+	return regmap_write(map, reg, writeval);
+}
+EXPORT_SYMBOL_GPL(iio_access_debugfs_regmap_reg);
+
 static ssize_t iio_debugfs_read_reg(struct file *file, char __user *userbuf,
 			      size_t count, loff_t *ppos)
 {
diff --git a/include/linux/iio/iio.h b/include/linux/iio/iio.h
index 5104392cce38..d82db4c768bc 100644
--- a/include/linux/iio/iio.h
+++ b/include/linux/iio/iio.h
@@ -1002,11 +1002,15 @@ struct iio_trigger *__devm_iio_trigger_alloc(struct device *parent,
 					     const char *fmt, ...);
 #if defined(CONFIG_DEBUG_FS)
 struct dentry *iio_get_debugfs_dentry(struct iio_dev *indio_dev);
+int iio_access_debugfs_regmap_reg(struct iio_dev *indio_dev, unsigned int reg,
+				  unsigned int writeval, unsigned int *readval);
 #else
 static inline struct dentry *iio_get_debugfs_dentry(struct iio_dev *indio_dev)
 {
 	return NULL;
 }
+
+#define iio_access_debugfs_regmap_reg NULL
 #endif
 
 /**
-- 
2.43.0

