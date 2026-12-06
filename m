Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551423;
	b=J8k8jg2Tnp9fD5Zi4VwagxKJM4/qdxg+VOBdPC/OqSOIEleBWoIVmOWXBxDjCOfh64le
	 CVZwkKeAp3sG1azGG3qwLFGRNNIrYZk2OQZbnfsv615jJLd7Dwm0QQ9Ps5SfAB9cTsZv+
	 jczblHIys5Y4YLZ8XBkEx11UBTs/aEuhfWvBMqx3xO+rS4+3RUvRez4ONvLr+2b0Dt9xd
	 cRF9TJRR4sxQgXOIadv/fhyn7kJotBXOfcbpta8WpF/2hPiKRrVjumZVC3KcjKKY0418b
	 naOCI8KvSdj045r3o1D7z0DC4RbC6mMzoxMt28rfstJ16663+gWJUbEljmDiaG3k7LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EiQpDNwtBjdPgJjaGLokavD7iH18VJX40LJFkF9A6NY=;
	b=tr18fJ2dN/d5t3moJZnzQz1GBiaBkj+pvRrXvJPkZvn1DFhyqdaCR0SEo7hv/UY8WJWr
	 e6kiTh6juBD+QtAv7Oq3nwyEykKyV/6K8mGoIxLQUisV4JlPDp3NEiJuSy2xe3XvgYCTt
	 moCCx9vpSOnVeOZ4lDG25QJiEoj+kx9B8dO6i09vvR/CoWAGFsg89O5+eUTM2VtmQk/Xu
	 e6JIi66jaQ2rdIq0fSyJHhNjakDHLl5u8mol6I4TNsZlG7VCTS/Nt24VsMUquCdmVgwJz
	 dZA9Nbf7Bp52xqoPfR33yj770JLk8L0mhXrmqjpQuxcj5L6Kal1+H070rmNhTOe7Owg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHxWYHwz;
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D473606A330
	for <linux-doc@vger.kernel.org>; Sun,  6 Dec 2026 10:03:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D473606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHxWYHwz
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3adfcafaabbso17597191fa.3
        for <linux-doc@vger.kernel.org>; Sun, 06 Dec 2026 02:03:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551420; x=1797156220; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EiQpDNwtBjdPgJjaGLokavD7iH18VJX40LJFkF9A6NY=;
        b=GHxWYHwzC4kmP/DyXDP5wlfYsTf5FKEhVGsqP5YGpkx6dL4C8FGo7JjgSxSitTKjVY
         EkrOs+xFyMcDPsmZ/cT92TJsWChQTZOCX0MgxHeNewfwcOmRIEJJTBz4FdOu0VYxnlW1
         ZvL/GZdmiv26OPpk4sx5HsNXz8nj5iSeGqYyn+Lg/22La99SNh23O3a0VpJGrUBbnciT
         KxBv1t6Dz7JywGZf5hjCOJ5ydr+9y/uMy1o8NN8tYqF2mjmPgK+gGWxkYw5JwboYG4gH
         yPXrMmfqQkXyztInFuffqSuBHkRgaXDimFr1q8TFlt5+0o7eSELgyjtJE/zwAqXUpTFm
         H2LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551420; x=1797156220;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EiQpDNwtBjdPgJjaGLokavD7iH18VJX40LJFkF9A6NY=;
        b=CIx+y8e1lfGI0Zd3+EjuX13G25AMSCTCPD9gfcF+m/6OhQ2NBqGCIfdg96t0OBYkam
         JYrg7D4uXldvURJMPjMwuI+IiH+f714AfnMX1vdv3VjV56AhHQ924N27UNWNoVmvAmIF
         w1tEqLoymP0hpRsSB99DwRNePianYgLC2EXJyyDjQj7L9AV78x72ZMXGRa5Zk/qc2f4z
         x9Lh12WXaU/2Y4T8Io2EvUSsHpocF+CnLxGAHiiHwFQJZ3x01sZqeI6xtxvdXVfmjhKR
         hYR6BzNCikXsFu0tu/BOwBd5AgUC7H9j8uHgr8lgUHpRtAuoQKBYnwByoiquYIwMWPHJ
         x5uw==
X-Forwarded-Encrypted: i=1; AL+hErHO5+mskAJvwZWVtLcvL/1Lg2gDfaMgOT+VGreHX1Y793+YZscC8YVW0/fpEvlQmGNlxYPALBYulzs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0B+yYmAKht1/QE9sdg7BOGC8JwfarZqD5SK83x0OtL6RFrzvB
	+w37xeQ7Q2ba4g43Udko+zqvJMDmKrtZSjSu/2ErCZclUq/Zk/5ZaahE
X-Gm-Gg: AZFdTZdIXzte8mYjNG2YkEMvMx6TlWxsTBlpANKJ84Wr6M43XLzIMgkX6A/89PalKrY
	HEDVDCjlsgGie/faSdgGfMxH5o+BH01JuB8spITng/ZOpzA5BqQVciqBXBTaXqmN7B9fca7gwg4
	qK2QiLyqbTZMv9ukF1mWjZxtk7LMtfDYBwErNsuveVTy+u2XOmpfbdTily1iGFQ/yIBwM4/vTJF
	xR1QWAtfgfee1rquQCHlKUffarJPgmZia0gfLxUe+RdBVsoB3HXXT0lnq+LHjv0PrIeLwhiFO5Z
	FBfGFMf//WYG/WSNWZUcRRbEwJZjNPswXKkLGY8Dcv3NcppUf8Ks5VYNKJJ/HkSgJcPdzwSmPrL
	DptBb8jGuO2pxgQhPPiQmCjAZBeFooNlkmN+cWaDTfcNP2SAxzxC9JT4vtexZhA863BTX300T08
	0sLnQdZLlMr8lNclWtP8hJ8PiXDAtxyEGeeL8tK5k5S3Mt0KnlYUm/6PPr+BMBH4sqFr9dRvs2s
	KcUyo0HxjEeqFpTup/SHNQCLOV6hXY9TeuPxxl26O1sEhb8hl2fsGIkf2HYMLombZMzEUTZ3XdI
	iC0gaceJgFRGD/paMG5kJKYiEwqIVz5ZBbqnT+G8jjg+F/NDjqSfzUEpB9TocoFlJ61n3IsWrtt
	jAjHyktYX+GFpCfB3IA==
X-Received: by 2002:a05:6512:1045:b0:5c3:7a30:ae30 with SMTP id 2adb3069b0e04-5c38616de8emr2004956e87.15.1796551420340;
        Sun, 06 Dec 2026 02:03:40 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3849a69fbsm2223243e87.10.2026.12.06.02.03.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:03:40 -0800 (PST)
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
Subject: [PATCH v4 5/7] iio: accel: bma220: use iio_access_debugfs_regmap_reg()
Date: Sun,  6 Dec 2026 12:03:24 +0200
Message-ID: <20261206100326.45569-6-zoone.rupert@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206100326.45569-1-zoone.rupert@gmail.com>
References: <20261206100326.45569-1-zoone.rupert@gmail.com>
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

