Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069258;
	b=Y+uCcMavE8djo6pzr07OEypfwHyYPUKBOgdC+JK13U0nU4aUzO4TpB9fStDvuNbfhLcB
	 YDyfaOeri99HoHZ1OsYnxVx5wweOVXdGbrQcQUIrxSXA5YEBNkB4sUy9vcCzCxkVfcPGy
	 IvEAzfvVYCJKWWnmtvzHUyZs5mPFn4Fwe1Az6/XpVdYNMdCD5qu8z6s2Ul3NMRGHXKMuM
	 td3NizfPfwnqC3BAOG5F1u1fSiY0yTxm8oVXSjMJweRFotFVfDbfC2+x9Pj5ixZx0oAmK
	 LatXGF+4DMH4pEdhyXIbmKakUQ1N184UcL+CQA8yPOu4ySOUe44MQITsAYhdAcJ5bcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EiQpDNwtBjdPgJjaGLokavD7iH18VJX40LJFkF9A6NY=;
	b=yyDUcjdbfmvLZfz7fIJeQI0f6HELSup4tfONdXyp+FVUUWCpOA3tFEa7Itlj1KaXD5e2
	 MAoAPJzQkUNxlOOPK96iiVAQahcTJ4h4JuSurSWH/LUE4d2ib8BQdPX0Q6+QWoBZ8xG4R
	 lKrDSnKe6mfdLrXy9WjrAhljEDrr7JMN9bXADNuz06aAz01CjXgKg+6fiAF5BR8Bu3iUI
	 W+HiIeI5dmXQvoBIOOFiupiemzDlE2VN763RQjklwnzD07IdpIVY861T+eZ1ANlOdni6E
	 OrfYiLvOTd9X6rhXMig7iTGxMve4qAZONTKvLJM2ESsu5sxbO4XE2222tQV9CVlFODA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JTeTRY15;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB997606A32E
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 09:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB997606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JTeTRY15
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c39dfe8f97so1227348e87.0
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 01:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069256; x=1797674056; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EiQpDNwtBjdPgJjaGLokavD7iH18VJX40LJFkF9A6NY=;
        b=JTeTRY15ZtFzhSCDkfKyiq7sme1IQeVuGZCPfyCwIAgTBSEAQ/TSjCSsJy1JVhHi42
         pNb/n1T0uN7uiaDoC92DaIQfhc1083LrtvJ89KKyknudKH6BulRhMBr0Dtr1tgcxhOkc
         jmRkMPANEAdgR0V+7zlC8ZLe46+4521xI6cLxoBxIbt7ZW2nRqai09xPSYVnOhbDR20z
         iCKdRrUY/NO6ixJ1bjU2hH0IcFo0aCU8wtoWXvSDcvxQmY262K550GIMJPR4XJ3joOUZ
         r0JjY4e6RTSu/88Wbq7DogPXxzz/SRjgNyz2U2IIdEYlJl4P3ULnGzXbSflN6lPAZiPz
         irbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069256; x=1797674056;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EiQpDNwtBjdPgJjaGLokavD7iH18VJX40LJFkF9A6NY=;
        b=0hSLzZVvvq2eFgTqz9tJJ7qdWuEBOymHYcEeVwecS54XY3f0WzhB2ucdnPy57f9xjn
         nA52+4OFgZnI32f2Ggtt7zAG7UrwxvQqTxxqla+60f3adKueb7sbiMDTKckS8DWh/0Wh
         7bfI3+HlKagJcBazi71EQvuTpYOGzKb8iKu6FhwHsnI5loS8fRvhtT6uVfj6SG6wyqWw
         hKqwuKU3KD6Op7dCt2xQh9nkNNqQEvBO6DQO8aONmN2W7HnwdGvvm/3RbFe5jVxV4f6q
         sfTewiQTlCwmveh8HGcjllYxot1icHQhq/ap3sY2jy6SrL5/xvrEbCtG1ouFe/Wf9dQg
         YyOg==
X-Forwarded-Encrypted: i=1; AL+hErGU3bnQHuejiofqV9tlR//MYYqgDrO5Bno+Rtw96Njlv65viwPzsxsXXBqCwC+xcdqTScDJfgqkrZk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDEuC/VD8QpEnELQQAIFkRa5O5iEzpI+X9iHNnEasxcIVDeg8q
	YHXs9ICKh5g3Gpt7Ct8ppBSzQo3UWFVAC4OPVyeiG+1wIQoKL1fdjk3J
X-Gm-Gg: AZFdTZfdsniH/aqBHNUQlA/KvfRPV8v4SKBc0S6WghJNNz0dCpGhVuIWIeGrhwsi4hz
	aOIgDlXzRmGi+OohPU2lF9w5+KLfPHx0qirDKf2kcJU6cUgrl/8xfNDg9ZB+6HnXnT7lss8YUW7
	mfgY0NcZS7nnAUEJXr1NgWfVkdeW91DPFFM9Zwwl3jlcjM6chJJYa9G+pQiRQZCIkNceclhKP1T
	H+K7kITulQ5PT6ujBCsonFJcejtOjYysSQSx1icELJyEoSd01KZ+73Qs1UoWtyU1q8ZtpAlL7Ns
	T/sPLosKZv9WHauLRHNFrT/hg1fxTGv9lkBdCHzHFHqDUOf1JYbIPY/SmuJ2I7C8EpFq5ux13H4
	98WMm9Oi/bNIs683Nx7m5ZX2kMpS/yX+9v/8MCZ7aXI+kkL4OiC9Ki+Nsuwoud9P0IEj80OUFd9
	g1zpt3uXzZk81LrxCGc+wkAxbA1sHlvkylLZoCjdg13ft0ybbq8cglzmc5F9iMy6Xp7fHL5XpB3
	GHKxOduItNQrM//GK3CgM8PE+SwdV0u/5jk1CjZfnaPNy/unJXTvWB3dQHm3rXIYFtj3Okm/Pdw
	SxTYHsYt0w0b/DqXF8mrC1PyzBw5kzuh9fJbjaJsCdXfuNzeAn6KFYoYvvIMetY/ODv57B/vPb6
	x9AebQFIaiyg6L3VzZ4xlO1GCYevyxvOflXHwFp3a
X-Received: by 2002:a05:6512:3988:b0:5c1:4ef7:d9d with SMTP id 2adb3069b0e04-5c51897dafbmr107488e87.53.1797069256030;
        Sat, 12 Dec 2026 01:54:16 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51b010f03sm1500e87.81.2026.12.12.01.54.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:54:15 -0800 (PST)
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
Subject: [PATCH v5 5/8] iio: accel: bma220: use iio_access_debugfs_regmap_reg()
Date: Sat, 12 Dec 2026 11:54:05 +0200
Message-ID: <20261212095408.134360-6-zoone.rupert@gmail.com>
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

The debugfs callback only reads or writes the regmap of the parent
device, which is what the core helper does.

Reviewed-by: Nuno Sá <nuno.sa@analog.com>
Tested-by: Petre Rodan <petre.rodan@subdimension.ro>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Rupesh Majhi <zoone.rupert@gmail.com>
---
 drivers/iio/accel/bma220_core.c | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/drivers/iio/accel/bma220_core.c b/drivers/iio/accel/bma220_core.c
index 23eff578158c..4c595177688a 100644
--- a/drivers/iio/accel/bma220_core.c
+++ b/drivers/iio/accel/bma220_core.c
@@ -369,21 +369,11 @@ static int bma220_read_avail(struct iio_dev *indio_dev,
 	}
 }
 
-static int bma220_reg_access(struct iio_dev *indio_dev, unsigned int reg,
-			     unsigned int writeval, unsigned int *readval)
-{
-	struct bma220_data *data = iio_priv(indio_dev);
-
-	if (readval)
-		return regmap_read(data->regmap, reg, readval);
-	return regmap_write(data->regmap, reg, writeval);
-}
-
 static const struct iio_info bma220_info = {
 	.read_raw		= bma220_read_raw,
 	.write_raw		= bma220_write_raw,
 	.read_avail		= bma220_read_avail,
-	.debugfs_reg_access	= &bma220_reg_access,
+	.debugfs_reg_access	= iio_access_debugfs_regmap_reg,
 };
 
 static int bma220_reset(struct bma220_data *data, bool up)
-- 
2.43.0

