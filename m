Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069256;
	b=SrFJZy43lN+fLcU/fBpEKCJQG1xHGBBnZqoUanWVwBujMBiwc44oWm2klRl/lcScEtZP
	 ug6jIHxcR7Y8vsQEWwPL55rJ2sjezONMSw+XqAJfeUXQz0qP5RaRejF2vjJxDqVjdQbnp
	 Ds9nvVqS44m1dfwuR1Qflt9xveZWj+etZ4g15DRC3RJA/JYx1wKBDorfgaCaY7HSkaWGw
	 kNwLlUYt0Ch4KwOoRnpOf+iI0kd5fuZEeJjeqsr6kIzJXKq4vTrpwin/99W1J1lk/mobf
	 p4yw9yuMwkQCFRN2KO2uqm26cXXOYKGsQ5Fhe56GbyH7/kK0S9XCI08YyTObQV43cKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=53teCMfpGTORTwyxdFxshmd8GU0pGt1QomD+4/oLTuY=;
	b=3rEkxNhgq5Q9gWO3xexo77Szei0XzRQ4q0EQ+GTJQ2PKgg0gb72dyly/m/ggapwFK/ZU
	 s+IdxDCBZv89i55C5v1XoIq+xgx1kFHvhWxLjhgTJsONP7XszJ3MQ83tKiB8d82jpumj5
	 uTa/6tdUu9rdjsZT0gKkZAmgzxA1MDjWjAiZryRBqeh3TWoZlXDS5D50TWtEk7YF9nPIT
	 C55zGIXS+IpbheRLnijtIGJWkVek/6O80c98Zr8QMZ0pi80tWl9D1mW22cVEBoSpNTDjQ
	 8/GjUA98BRRzN0QobClHPLT1qBEQHkIyA5aQYV9eV6BW6pD1gjVhZiU6WAsXF7MiVWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VQo4fH12;
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC78606A335
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 09:54:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DC78606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VQo4fH12
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b03b687cbcso14780831fa.2
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 01:54:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069254; x=1797674054; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=53teCMfpGTORTwyxdFxshmd8GU0pGt1QomD+4/oLTuY=;
        b=VQo4fH12PBQkmOtaCeYep62YVtvtDJFZszOpGp+AtEJ8Ropku4ba176kFVop7GnptX
         rp8cxm0lGwBT5suVAhwFsjhBfkh6bthefl0F1l0aoWzmosaufgjqRPx7TQkEwiullh2L
         Je99dEIgrZ9bt9JWz36FVuZP4hEWX9znSr1Q6dhGvB7zcFGwSG7zPVFrNJ8diOHRvYLT
         jgsrY8k7k/lNI5pJr0QI6DOL/s4Z8hzq2goMyaFxYMAjWMxKeN889WOZ3socpWD087dS
         EwdSUv3it9c/k+Ak/zNhetH+x63WxNHO3VyKXcs6WdQDe9dEGhMZvpJeVZv6IKebVsOI
         glPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069254; x=1797674054;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=53teCMfpGTORTwyxdFxshmd8GU0pGt1QomD+4/oLTuY=;
        b=jy/daPQD9Cp0b24OlN8dRWmCMwEwdhJYl48M80X9CMCXMGALVGjG6I+scwyyHv6iR1
         1x3yfeRabYEEPTfdbpqdKxan1MO6DGgfvSHwVOgBwK9D0GvonTAB19Tptio6U3+YvqV1
         uQmYRPRC/7pgVB9HG7G5pDLrAW2sJcPgstoXPNdAb6Sf2WFFc27Wt7Ph/mWMuNiMIN7c
         9feobPmA5eZjNIIatdnmOYi7xbc8vamHv0dcL9b0OjWzHffPZ2FTTevBY19mIr+gEW7z
         Nx1m+008h44LROjeITEC+Dxs7pbuaMaaLCI3SE7bXVbwR8haV9typRmsgzalJIysaq0Z
         XgGQ==
X-Forwarded-Encrypted: i=1; AL+hErERLKuzwm0XsUimbFAIFoMUnfkTiL7GjWspi+KK4a8lAQ2tLpRSzT/gV+X/e8tPbh2jY0GDEfsnsMY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIK9my4hmxqz15Ap8Zh0bqt2YhlCWPdRugyfau188oORZoE3xj
	auUOW8XN+MM8bOZoo8/baOf8++E8yv6XJHiJf7YB3JQIHVdWrPhXJwl7
X-Gm-Gg: AZFdTZcENwr65iAzn6UKf3JTZXIy2nEToVxyf/ZkO0xjv00PO9BgGeayyjSWxWjzZq0
	paf/Q0OPlGlmuCptWeRC0CO+HINFDafdi1lQPZZ6eDO/wyVSmGQImAsHBinoTs0fQxkGXzb4ChP
	A286IQ5RdWPuDNmZ7pd4qukzj8sV0Ba485zb5ddvfY+8S0/IEf08xCW//DYJ7+AZAdv2jobzzny
	88LG1rmRpFz9OIdR8HNzLBuP9pzTTHQusOeO19IF5r5Yy8695iGOg04IhOwfSeDt416QRmeZK1z
	Wpi+vQLDZOCbu//rcp3Y3VCNWhG7JNVs9GZ3o8d0s1+qDgNsn3bOntOWF02Ipwt/lDTJYfj+MI7
	Q1u+hYCjDkznMKI7Mj2ATWGr+Tv9QIQsb7m8AK0TCni7ioV5F9PdDjc50i3c5xNOHREh2opYrcw
	vFJF0AJOfFYRaDqENb1n9FCUKT8AqBvu4Sxn+kK5bvWUZZ1hrR8zonFwubQdAmZo7zbDNpTM/m2
	mCj+Ukfv0pZzieynWzsXnsweHXwIVIzHQDmpD86qN5iVecrihnvGPdQwConfukZwG0b78k8Sx6q
	2tJC9TyNgKT+8xSVBctxFLhc3hOvAShajfOIl7WxPMam7nCX4/ykmkk78WiYpomlqibo2r6b4CM
	2cuqTbc3p5aPMje2cmCOfK3l4Y8ryV3rahwHoiwo=
X-Received: by 2002:a05:6512:1105:b0:5c3:9d54:65a9 with SMTP id 2adb3069b0e04-5c518815f76mr131746e87.13.1797069253446;
        Sat, 12 Dec 2026 01:54:13 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51b010f03sm1500e87.81.2026.12.12.01.54.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:54:13 -0800 (PST)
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
Subject: [PATCH v5 2/8] iio: core: add iio_access_debugfs_regmap_reg()
Date: Sat, 12 Dec 2026 11:54:02 +0200
Message-ID: <20261212095408.134360-3-zoone.rupert@gmail.com>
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
index b3de1025ee91..25e4e7545b6a 100644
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

