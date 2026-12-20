Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797724864;
	b=mITKunvoxrOaZVIE8dNgY8kJ8vuJ8UEGSRy2f5nqOlNProfkiFCTUbYAwkKb+M2JAv2S
	 axq8+8FUQnmZMomgjP/sZcjZT07VpBd3Y/1h5f5IJ16VntA0ffplgFrXr4F25vM6kerv/
	 inf03E8qIA4VvPwK4XZf1ObkQJW4f+AylLeNniB2nExMoTAbpFoduXGYsz9NfLRFEdfWD
	 7xG5XCC4fiQjdt1t/TDfnvG0wMplvaeybwrc92YCvTu/re2RDIl8NU4xkA0sBg/EdayPm
	 EiHLmuPpbAguRfZdOK7Fymj69B2Ot2hSSXxbenZCScxxBiaJjcvSOflp7u9FQVXpohw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797724864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y1snbY/2RrFDqdmGJJMyKLInG3hPauv7kJhArOS9+3k=;
	b=2tJWZMzfzDsIBa0MGaWI7bAkNcdsaEvhtmQ21m+0ixYmoCSzIjZa1z3ScydGPQrX1wDr
	 EOdJyuJHNf7Acyk17Hej1jtFiYtKRPTDIag1BHYbZsTE7bJhgwh9QWs7pySzOHP5Img/W
	 Rh20VMXf+4W/aQL2swV4bJB4ZXdx8eJUBTjLVw4rFranD2CDsog3Y2/cVD/RZDND/E03s
	 oTfDwdq+zx2yCFNfWe4l8Jl8sKOs2owPMeQsnbjVUJnjLQAlq2sJVQbeOxwnvu1JXUXfC
	 bTpr4+Hoo/X1NaQlWCrnW3Udb7MuByQMgxrYYVljtFBpQxYOUirSISy7XQGwgOuD5yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zo3jGops;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6AA9606A32F
	for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 00:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6AA9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zo3jGops
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3a2d1c96dso2998154e87.2
        for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 16:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797724862; x=1798329662; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y1snbY/2RrFDqdmGJJMyKLInG3hPauv7kJhArOS9+3k=;
        b=Zo3jGopsNI0EzxSUgo/IT3PqD3y7Y5G/uDu4wcobvsEIUUEzxafg7fRbedcPBPdaos
         IgxqvR4/D0ADmri7NdIAxFsKLU/dmonyva751eCkIlbmoPon7HWsm1bc/6ZQDFkHnS4T
         UMksXT4ikktz9Fw4P6lacVslzCW3zf/5xUWWROtg2TuFcVCSTAWXxZKEaz0BIyHzH7qe
         RL86XptY/TRZKbeS0xSh8Gb0NLmFmfixjO7j0TqC8ZwI05mLNmINin7j84HI8UMyccT6
         guZ6WktDbwj5ijyvho5wrW5ex5ZVb9y/dUSvBXTzOtOtyo6/C0IhLyxaJnwgnXB63CwG
         J9QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797724862; x=1798329662;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y1snbY/2RrFDqdmGJJMyKLInG3hPauv7kJhArOS9+3k=;
        b=pZmDbUdaX+GuvjqlNRB1Vkns7zbk8yPfTqTG0XccTe5xXtijPMQNNxxtj5bxQ6NAs9
         UufPO+HzRrDlLvRIEuG/CUtadMHC7gOmLwFOdNDtrtBth+HwpIvlg6pfYEUWYoknn/dk
         bMug7Cn/l3K+7QSWe8Kt/1bd0QbQz2vKYPzIQTaFxSlqCJ7brhQnMTL47kJLLqhtRExF
         itWc+SGHrc63lLSu4uYWXP4w0jCuqqOCN4aoHDnMwFgCoJGboqNx3SCgJPHTgZ6HRHki
         5ElZi4/VzMim0d5SBf5XXfalvWhCpwM1yJlD6AhkNuxw3Npe9fjFwQSgyqYfuCYiVd6T
         0etA==
X-Forwarded-Encrypted: i=1; AL+hErHkabSzpWVSZ3DfRW8sOUTLTtYOh+IkdqRWSkJWnDEQZuwccSdkT0l0wVkzrEEvJ12TvOoOatb3azs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIYP2LjC/RIqedOa22ARvds6WjIoUWqtgmQy2pNWoeE8T4QjMv
	m+uBFtktARYje15Bym40X58wNQXfNdwI4hub5tx0SoBW9fLw4KfO+X6j
X-Gm-Gg: AZFdTZeZS4gtm/iWQMso01d6+n3cuO4IIyW4Bec/1U8nLjx5hhpSXO08neKbVE2F8lu
	pbpcPuYk5ppBaqjygMusrxofRqwYvaOaVgv1spks4Br6sm5kMtKRFZDvU1rPzbqK9l43uf5Y1vc
	mczAEmWcNj1nFu2mlMDjSdjHL7aKxFeRwVrRmCeiF11PG9vLUq3abJAHsHvguwzLNIHJnWWWqhn
	drKNJncxI/+vq4gfoFKHOXcU3U+8k0i7nCmzClMJg2jde/cExuLIfKUCxP/INdtnwy7d+pHC9s2
	7zC9nZ5qqG2h+/hNrM0yYn4c+hLHin1S3GOvNeuvu8gxZfv6Z/9UVUApeblY7WNXmQ/qXAaYwQh
	psD9KieR1Ra6Zs5qKNTlyaWCMKlDfB3SwSPxTOdGReV8JWEb1wsaPjq5MTwPQFMskiYHutBjIzL
	wZ8/fuybM0IK2ulIEzJPYpbrKa2OKrWfwYdcvasiv86ias1u+164Tzha8e1V7lhOuTRwETSG9WN
	kZNYjHKAXgyG/XfjKfzgZ8LHqGIYJ5K2GTZDPR+t2YJ+ry6ITO8v/iL55f0FTe1TvGYYS5p4SvH
	F96fvL9oz9t5slRVUfi6fSDRHf36wGxqMPuG78myYP5gLWhxK58obPS+alCuDOZKU1bJfTXNlmC
	D17pWxxN5810yN/ABpSKBUnJQ3Ctc4D2109zHNNK7
X-Received: by 2002:a05:6512:1384:b0:5c5:696b:7351 with SMTP id 2adb3069b0e04-5c580a6b8bfmr563565e87.51.1797724861784;
        Sat, 19 Dec 2026 16:01:01 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a27asm594242e87.69.2026.12.19.16.00.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 16:01:00 -0800 (PST)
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
Subject: [PATCH v6 1/8] iio: core: move iio_get_debugfs_dentry() kernel-doc to the C file
Date: Sun, 20 Dec 2026 02:00:48 +0200
Message-ID: <20261220000055.301209-2-zoone.rupert@gmail.com>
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
v6:
- Return wording "or an error pointer if it could not be created" (Andy)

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
index a8a3c7a3e85d..a7dc0a0d0143 100644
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
+ * error pointer if it could not be created.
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

