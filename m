Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797724873;
	b=oEJDEHZqyQlF90d0RvwnNa6qGBTvjiU7n/mFU2S7RWoh2RKg8k2YDpCSXEK+JC5Cppn6
	 kRIf+8BShM9hL45hYOZJkfxrwcnvFVmXQUjGXW+VJp8N/Em436Lzd+uHxyCfZdHEOKRlT
	 U/HHW+Uv9dI35SCdbOzDkcif5ioDUFGD6XKqmeCKeftB4E2ZYx2t6lLOVzHbRFoNnDzCz
	 IgKlcJWVMN4d1K5Ww2RNcnkZviYPVat/ekyfjpAH+14rClENZCLd81byZQ1gK6JH9pCNh
	 ZCReo6S+I63rT1dZVRSPSPFOLI0HXbP/ZzAn+OZOUTtEsChSxgfcdXuDCaO247roO0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797724873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EiQpDNwtBjdPgJjaGLokavD7iH18VJX40LJFkF9A6NY=;
	b=HppXeswX8XrQ5PprkEhalyCj8Y4MjF9s/KET8BrFRi6S38gfmYMh0OQTU3Ov9qodOjuK
	 krVr0YUyzth55aR6lLqtegokgr43LBZ1/ZNqgDC1LrLvmhhWsqNB82eBk1LWoHQbuiI1q
	 OjSN5OkR9oJm+foqVvSqmwDZoLQVSijdv5xCA+1fGHKAzespmpZpoZy+v+qxTbeT4KPyr
	 Q4MLmI3W3QK8J+KG/9HqSauq/3U3J/CNy7yghJtDiObHvptGtGnO4oBaBPjSVFEvRztGn
	 Z3DxqxlrTviiB1JF1xslx4sGUpk8zt+nksvB+LnNA/eKwLY/WGD2zulA8HzhTIxp3aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QEeMGmGR;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22254606A339
	for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 00:01:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22254606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QEeMGmGR
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c56dc85115so1576487e87.0
        for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 16:01:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797724871; x=1798329671; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EiQpDNwtBjdPgJjaGLokavD7iH18VJX40LJFkF9A6NY=;
        b=QEeMGmGRgNzygx0BNSbmhr7W1R4h5N64dRb6tUFDCBerW5KnOwFCixSvY2hj7XO9uu
         aPlUvc0icLAd1iuGHCW+tcBt8geQNd0HoXquMHzegsNkK8HjoXECFTryghvaCOsdajXm
         yqHKIidasj80pWUsySjoFJfqPWSp/UmScSp3rAHGmMYKRg51vG8NfSmwLT9NEkphhREe
         vryN+D7YIMsIdJhiQzJO+oteDwx1zLC8ecVimBFMXbufRZ6YdJsGfjIHLPTaEtCIHdwi
         VF8Zbm7QO5h8k2G8dWTXnoIwpzkpBP6kBbC9Sd4rwbis9APAfVE/H2MVokXeTHeKXZti
         UYBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797724871; x=1798329671;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EiQpDNwtBjdPgJjaGLokavD7iH18VJX40LJFkF9A6NY=;
        b=nxxt5DrIex9IXFzKTCecfZj1AXkXABqoXwbBw3FFCubaZ6qG2kks0ijeGL0tbk6Vmg
         mkplrSUSaUcz1EjKFG9DhLuQBA+vLtMrbfKkT+UnSCWAggNDKq3bue7JEsws39JKlsKE
         ShGF9xoG5dZMwPwfz3gBihHyOEek4PQxXNSeWRbEZ7jL1uhtW4kvfRtVX+eUCXEDAtyF
         8NLzRKzCSGwl6aQcUgh7KrmvoYlhLJvzz2529KcQ79pJdz5+tJM59R/mdxed2KJN1XlH
         i8RVwOmuJ+dMQBYek64JZPv3ji9UsIa6S0sVXkiuGLhdYRAlqcDdg9zRajzWlSTeHORE
         81XQ==
X-Forwarded-Encrypted: i=1; AL+hErEp17kW+zxVa4g36SiX8uoN+3KqonEB/W2JQLBqtnMDbYrlP1u+4ZTlUe2v7KNHcCQ5AN54ERTY/1c=@vger.kernel.org
X-Gm-Message-State: AB4q+uG54IFTvp3EKVT+8wQYsThr/gNMcV8+KtowP9F45pyaEZRG09Xy
	/dtSa7vdA+PiOc7G1bRDEIJn1TtEifpHllowEIxcEy2UVXtnlzTcKGsF
X-Gm-Gg: AZFdTZfFKV2DtNpIHDDw+l52s9bWCTVFFFUCsJ88pX2pXW2R8WGtrXfou/Y26uPapQU
	YZsIkvVcHCGRopqa+bnS6SrQG8pwXAto9NNq/0jVw906nyOdpIMIHjQoBOTszthVjI5mXS7N9gY
	2mV2ujIlbUg3NajVsXFiw+H4tY+wa/7hjezRrdmwRJ/EgpoHm7Tiqdtv22/4ySsYGQi03CcSz9K
	XiTdU/TBi+GwE9nk9gyvoDq9yHug8bIfM6xckYHvfHqPy8HMFL46FU5CFRG+HQI5RjrBhOAbarb
	/cEWCUiT7RxO3iaPSEMhkbLHwQ+gFlGJu3zaaWrVyNa9tuPR5jhZb7sdwHZgMNPhRBTja6iILrw
	wLl9Lq9wK32h/7SZIjaa8mlQrmSEIxBfJ+zCeuO/NMn4phufWcpACYOqECwYOmvMctODPS/mt9m
	YBiOFbnXWEZM+rXJFteWWLJL6svTJWZudRr9g+9Q2K2UuRg1ZaaKNBjAqMQRy14jpz/tvQm5vc5
	ZncZ08Wr827xY6GClACj/wonUNI292f9+b8BoflkaabsCSLqKp5YfhBsSRgfWqHkRZaibazLU8g
	564tqhZRz4/uLqbYVNWoXYHQKgtMHulEM8ywj4MsTbuU/+F65mjEVzRANRKFq/vll/uenC22lXN
	FClCmuZGwPl+5GLqK6XgytGMobsOlov17WSsNoBM=
X-Received: by 2002:a05:6512:104f:b0:5c5:6c81:fa92 with SMTP id 2adb3069b0e04-5c57973d8cemr721511e87.5.1797724870985;
        Sat, 19 Dec 2026 16:01:10 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a27asm594242e87.69.2026.12.19.16.01.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 16:01:09 -0800 (PST)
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
	Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: [PATCH v6 5/8] iio: accel: bma220: use iio_access_debugfs_regmap_reg()
Date: Sun, 20 Dec 2026 02:00:52 +0200
Message-ID: <20261220000055.301209-6-zoone.rupert@gmail.com>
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

