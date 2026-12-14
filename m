Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259284;
	b=ykqUBE/rIaNqzPTipecze3wHc3mZf/5QYm0gMB01Ow2G+v0t7rli1Fzel+6iChgpakOt
	 BGtXTdHbXmOgca4y0+W8Qi7e2lYZzWKkXf1kMj0vQmb7SlMxyLpRiYWuGMf6jUtotOIYg
	 0ilWl5UMhlTOgvwFwt8lpmRllVIGJf3utuWaPSggvEcVI1xIUTuA7/UMGcUoq6AoqTpBg
	 +hxgbopcENDNE/Ka+H90gxyw2H3X63YAujmcnAMTEFKjivAk2lJ1fs1hWNX7fbILQdnud
	 d/gidECIf348HAhwQAdmTnKKIgmr6a7VX/TW1wsW7seHTUZwLiOe+x7ul1OCd4k5+vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=U5rREZM6k8gcsuabsIGIFNXogkBvTnfBOMvxf9IL7X4=;
	b=h1wZIs0tqhQ9HFxV4f/2I1JsnP8dYM9maASVxV4KR4eQiUwqe8esjPBJzw14cAnO1gd1
	 bBbrOu1Y37UoS6ROZNnkLSQZDRT+L8Ur/9gaXQRuLzhGw9/CXaEA4PgZe0cEEsZzGuPEy
	 kWwEMqYUbYdOuJUw3KELgrre/Tm4x2aJLvOhvLUueg7MQtlcYpeEOv3Suf/PBPtGPAdBt
	 jIDx9SwxuT29pBnvjG+HNajPhCUUrfI8dHNc7NwWIWIyZ+YAQulJ2fLu9ZlzB3DCR6STX
	 ZY8JS44mLhPYjEd54DWpTFxVdij8o6LpVmO4Olta1akb4M3P1Qa3sjLzuinRfXO33jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fWFocWja;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01684606A331
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 14:41:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01684606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fWFocWja
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso31429695e9.2
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 06:41:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797259282; x=1797864082; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U5rREZM6k8gcsuabsIGIFNXogkBvTnfBOMvxf9IL7X4=;
        b=fWFocWjaNWUyI2cdNF0GNiPbRrtowtu0apCJ7X1UK6LAPE3D4S+Tvd+pcu9CfX8CBs
         32NVsiV990Uww17Lgd+hi1hqhQXUDxxa+qe3RcU1pNqPkMQc6Y8HEPGwNO1VrPdiTJXQ
         x5CAJ7RIZaR/5pn5v+BspOiYcyZX4Bv7cU2u3RsTqF6BeMNbTqpbhjdLtE2+jAzvvvoH
         wGd+iXhuQxQySYcT1wVeDVi+nrF40wfFWY/prbd0yQmssknDF9aojMNWOOU8iyulnaM9
         UQ0mAdCTtTmjpynmmqtqeLvwoprVVmLHlSzJVbYBSxKRMtrN0Cu7ZBNg7eSSJIxINCC3
         6ivg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259282; x=1797864082;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U5rREZM6k8gcsuabsIGIFNXogkBvTnfBOMvxf9IL7X4=;
        b=WMcVqBZilBseiklHXIZ/aPzB1r0MQAPl5DXEQl5rYMrCfE5vlEWDaJiu1B6Pi2Di92
         leadNuQVrDnzMZ2ppeibxa9QATxE62EtBhdQ7hxmvZ0gphbPmAmbRRw95wl0whYcrpCT
         Smsc+waTQQETcHztrEiCnOfx1JAGd/JOzU6NSE+QFwykkpvggtSus0MnoigA3Wc1Z1xa
         8IPIEMeqpbbnIWMFgom0Vc3Xsx8628pThZgWKka1bjm/QMcLDl6rsIANbJTsAfFAGF03
         x+3FndGEUw+EaSSYUkliPkbry8q2iyF11NysKkhQOc/4t63pinC9WMkJwJ2GaXfBGVq7
         c4+A==
X-Forwarded-Encrypted: i=1; AL+hErEm/bJe3bZ4Bp1VOhl8dSwWtCuxyaPfOSxMTUZBPDXyUPs0jEFdDU58LVCoyL9N7Gn9ygMgQAdG+no=@vger.kernel.org
X-Gm-Message-State: APuU4Z+muYiX8Kh4Qyry+191edZEqD3dxr4SZYB+lffD+qcO0XYAOzW+
	2qZVfKzVbAt0JqvQfFWFesfAwK9stTyQdhe8E/WB7Q6VnbGHxwgdHRuYDIqyzp6jrcc=
X-Gm-Gg: AZFdTZdh2d2OMGdbeKUiTOCSVkIEuhyucwJ/oYjYhs5zqrXtP5cMYFLx+Y7HgHamN8y
	fi5uMZa52qJhb+B6N573iTK/3jN4Fe/c/E2dvvELnNyMXTwFAG7B+QQDY6RTxO8zkmatWPE4A73
	UR/Ktoed4GFnTXr3dw2X3zFXKUbK42ygEH/e64Vvues+5k2NwmpW7fACWfjddfmM2X49lWPB7UV
	RtlKVMxsoXKN7Eq8KcXG+4MF9Ou4NAADsNKe5K1F8iOmlBL0mdn4/0omviwrZPbg7HK7OR2mKl5
	vT7Vi487PruJdoK2H1THvWf2AJxQHNNj8zrduGKIxg7Ee/sa8rbDBJg7RTnxtEl39q5Uq/gQLLN
	2kWYIIJ63bTynye3SrQMeq4ZvJkeNnRtdE5zbZnGZDWRCAlfVM7VP7k7Ht0Nv885lD5ZuH/1eNI
	BOgUvUYlplxnh+l8689wnIoH0fmlViCDJGhgJ13Is2njPaOb2QKNZKtL1bscQuSAmhFZ8Rzvf4T
	dUSdx/h6IlGs4pFlQFdLHAd61qFtZsnh7jq/nF9VpKMmFyIHxiyP9ZOJmVPFliX5BdyLUgKYgqz
	FIlB67QBMnKXqgPzGtZbjLEDeSgeN3YBO5MVIwKvaJsR+L0TbaiWY4iD4U878q0CfPndYRF+jgK
	ARDUbOtZTHMlFGKUvhKY9y4mnN4RPMw1k/lyaf2YOHBoaSlna/8c+knPa8yY=
X-Received: by 2002:a05:600d:110:b0:4bc:39f8:eaf4 with SMTP id 5b1f17b1804b1-4bc39f8ec8fmr73019255e9.4.1797259282144;
        Mon, 14 Dec 2026 06:41:22 -0800 (PST)
Received: from [127.0.1.1] (2a02-842a-aa82-f701-f108-e3a8-38fb-79a8.rev.sfr.net. [2a02:842a:aa82:f701:f108:e3a8:38fb:79a8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm10951910f8f.51.2026.12.14.06.41.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:41:21 -0800 (PST)
From: "Julien Panis (TI)" <jpanis@baylibre.com>
Date: Mon, 14 Dec 2026 15:40:59 +0100
Subject: [PATCH 04/10] hwmon: (pmbus) Add virtual register for the VMON
 average value
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-lm5066h-support-v1-4-d8d49ec150d3@baylibre.com>
References: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
In-Reply-To: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Zev Weiss <zev@bewilderbeest.net>, 
 Potin Lai <potin.lai.pt@gmail.com>, 
 Robert Coulson <robert.coulson@ericsson.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Guenter Roeck <guenter.roeck@ericsson.com>, linux-doc@vger.kernel.org, 
 linux-omap@vger.kernel.org, "Julien Panis (TI)" <jpanis@baylibre.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259274; l=1603;
 i=jpanis@baylibre.com; s=20230526; h=from:subject:message-id;
 bh=F7UCYUU/YbmL9fuSulx9cfAETnuolAxaRFQ2BQg0DRA=;
 b=6ilNwJzRly5PeTgR94D8sP/5LCePOojKVuky4pc5RvT7Sqec59BJGcjSCeKsPji27jogN6oWC
 XW/g/Z/gtxfD/XaNQ6RKEeq7SgVOfZESptg2IPfZUek7PuDIcfEeTGZ
X-Developer-Key: i=jpanis@baylibre.com; a=ed25519;
 pk=8eSM4/xkiHWz2M1Cw1U3m2/YfPbsUdEJPCWY3Mh9ekQ=

The vmon channel is the only voltage channel without an average
attribute, even though chips that provide an auxiliary voltage input
commonly average it the same way they average VIN and VOUT.

Add PMBUS_VIRT_READ_VMON_AVG and the matching in*_average attribute so
chip drivers can map it to their manufacturer specific register. Chips
which do not implement the virtual register are unaffected, the
attribute is only created if the chip driver returns a value for it.

Assisted-by: LLM
Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
---
 drivers/hwmon/pmbus/pmbus.h      | 1 +
 drivers/hwmon/pmbus/pmbus_core.c | 5 +++++
 2 files changed, 6 insertions(+)

diff --git a/drivers/hwmon/pmbus/pmbus.h b/drivers/hwmon/pmbus/pmbus.h
index 5525c048a810..120d324809d4 100644
--- a/drivers/hwmon/pmbus/pmbus.h
+++ b/drivers/hwmon/pmbus/pmbus.h
@@ -191,6 +191,7 @@ enum pmbus_regs {
 	PMBUS_VIRT_RESET_TEMP2_HISTORY,
 
 	PMBUS_VIRT_READ_VMON,
+	PMBUS_VIRT_READ_VMON_AVG,
 	PMBUS_VIRT_VMON_UV_WARN_LIMIT,
 	PMBUS_VIRT_VMON_OV_WARN_LIMIT,
 	PMBUS_VIRT_VMON_UV_FAULT_LIMIT,
diff --git a/drivers/hwmon/pmbus/pmbus_core.c b/drivers/hwmon/pmbus/pmbus_core.c
index 82dac2c6c579..34c65132aa46 100644
--- a/drivers/hwmon/pmbus/pmbus_core.c
+++ b/drivers/hwmon/pmbus/pmbus_core.c
@@ -1904,6 +1904,11 @@ static const struct pmbus_limit_attr vmon_limit_attrs[] = {
 		.attr = "crit",
 		.alarm = "crit_alarm",
 		.sbit = PB_VOLTAGE_OV_FAULT,
+	}, {
+		.reg = PMBUS_VIRT_READ_VMON_AVG,
+		.update = true,
+		.readonly = true,
+		.attr = "average",
 	}
 };
 

-- 
2.43.0

