Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669879;
	b=j8q9sDTeWl4tjqp1KfYnht2/uf5KRwY+TUilCH51i0YrDgvpF1b5uk139ayERlpe84oF
	 xjooepQ+qRGmMmMk2WuWCjwKVLxbDgu4r57UG7Ph3Pge8wkQGC3Li/qUUsF2pXO1auS3Z
	 /DnevZz8xaI06vGRYPtCoIG/heN6tYgebMwT9VNFrYIBUxRrB+2AmjiXlBse3Nvk4X0IJ
	 B85fZYBRQ2hL4zBSez/y9e2od7j0GYfPepYP6zphLhLFjCC/m0fuwXsYFA2L6QijbGhdz
	 cO0376/xG3iVkYuUrLf6whDvBG0rumc/MxpdlvfHalLP+VZPK8o+BjjmGZRdofbYXDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=7ZPuScy4nfZJ1R/r/S7wBXceBgQIUvKBXMTM2hRmJUg=;
	b=TkPtOsQppBAVKqj4q2iiZzQjkmWWaOYhhvDCc01rc1emqCspdQyriQCvsfs/Otj8o/hI
	 BQ8sjx2t+RrrJNX+PzzuPL7+FbwW95VmdMzazSJ1zpNwfT1HoR+hC09Z/VyMN4dcbV0C3
	 YwwuLCcNFjxBj5wc6VwOa0TKbj67aHZyW3ZbKvwnL288/OerbKxUvpOd2c2yApZ+QQeDO
	 OogVnZ+HJcuWLVUOb2XqKn+pUd2qrQhtkL6hYzDDezoMWtWeb/b9nECnVSFy569AH04WU
	 8svDEB466Y7LL+JA8SWgWm7RzkgdXnZl/qap2jvIw0LoRslT9023tTyjdvSCMgkMs8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=SYTcH2Jt;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49AF260A383B
	for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 22:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49AF260A383B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=SYTcH2Jt
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso53976525e9.0
        for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 14:31:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669878; x=1799274678; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7ZPuScy4nfZJ1R/r/S7wBXceBgQIUvKBXMTM2hRmJUg=;
        b=SYTcH2Jtcc/2FwmruNYdlcUSSQZYMB2ux5fuUPdw0iMKUcLUTqX20T4ChP7K7nfTkN
         yNnw16piCCS864HHkgDVP/eQoBvBQRPMwYYNNmqq22wdxIdOZ/KhPQAPIkxLY6ge/pbp
         fDCm4xjQ0MY5IA7Q3QYrpLdRLY9NGWp/wAMqaGcunm6BwWeNcSSDnhR5Wjv4nUXjoY+C
         +49XQYGLw+sPJQx+Wj8CEsp/PCwPWR6upIWKl3Rv27n4kl3gAhgdhrMnWKoE/46UI1Xr
         tr50UrrzDe1ZQN6/ldHK9WgEkVct0uN9E+cUechN7EfZML9I//tusEcFSbEn9AmF+1+g
         yj8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669878; x=1799274678;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7ZPuScy4nfZJ1R/r/S7wBXceBgQIUvKBXMTM2hRmJUg=;
        b=Eduup81VtlL/yrOMfNl/d2UET1AOVzbp6/tLko9H1JXoc+8sJ4AZJ+jvAT49lp1iYk
         Av7c1e4PdwB8yampnm0zw+o2xWn75yd/ocE1WhaVG6+ibK+gcdNOMDOUcvAHNChQFoSX
         OJuTG3Po4N2qMJjpQw3wcZI7lT4u2rd21gs+4PNuWFDltlpbcxUsajsnWOeN2riVmsAq
         sFHk9PJYpcatyOvYjgJlS4PieAbwXY7DB24o2YwaElmvKrDFCENimKxybFtXw1/T4k54
         x3Uy4+zdqtULTqcWasmkGTGVAb57e3sfwVy9dur+UL8z6+V7GNPuLmnT4YuU0QJbp0N+
         TWEw==
X-Forwarded-Encrypted: i=1; AL+hErGRsDKq2BazpW73303zTnoWYjG4Hg7ofMEINIHcfaGY0qGyj5lD+A7WHx036h8gqOm6d7HRYfjlLoQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsLKUu+sjeLMCaHDRDVjlRDMbXHBywfZ+/sx8srah1b0JZzz/o
	F4pDaIbeexphqdWlLrpEFWjJCkfvUmbX0z5hVnnDmbauh4eoG/ulCh0d16ByfeECuCc=
X-Gm-Gg: AZFdTZd7Dj8Rb8xO8qt5NebLteIYNzwRFhKf2xJgtUZJwI6ShuHdoUlywVHrhTY1R64
	thKK11c94yGd4dS4a14OEENZ2grrylMGIsZaFaPtHx7JStlQnElg3wJZwY24Z0siX+oULIv0m0q
	0n9eUMwrvLeAw9tUSrisIr/zR6rFTn3I2AeRggay8dk9sLboJnGwkkYSpRRVAlTWKkMLjBTcp4I
	bdwlcn0ZTbf9IOM+lGFZreS6XCsGdiGm32pO/T0UGhYNgaf/DpfqQCmC1Vp3WkS2jpH3EeDbo5K
	EGay/MgIvrM7sscRg9FTtvlhBC2Q0r3DxMrU9jwz56exKpLkXmj1FEFE/wjKBjcPWPH+83HhE/q
	T/CHQNvL/DDZEOT115VyAsv+ae6df2ZbSLPO8ZH35GaFgWsZqaivcaesynZZqyFTKsk9PEMkhao
	zdZfrEaWF+lrUC4SBB1JPxSRxauFDA5urSk+xw7EgpkeSvMRza2bvDsXQBY4fdpfn9GJkCVfs4Y
	sM+KC22mNNM9aiWLBDRLOmqmDBMSroDcGwP1gDFymV+kp+eY7itkWBf+GriSgN3BVHdEkLNx2dw
	mrZHDt2vHZHh6u9xJSunw0oyp9mqj/rXTIaOkFmHzL0k5BGSPWYV8lZGM91Bkrc1VQaqYg==
X-Received: by 2002:a05:600c:3e19:b0:4bd:b783:56d8 with SMTP id 5b1f17b1804b1-4bdcf8b913bmr427026955e9.26.1798669877807;
        Wed, 30 Dec 2026 14:31:17 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm765523565e9.11.2026.12.30.14.31.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:16 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:49 +0100
Subject: [PATCH v2 14/15] clk: warn about pass-through clocks with
 recalc_rate()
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
Message-Id: <20261230-clk-ccf-range-fixups-v2-14-bfa55375deb0@baylibre.com>
References: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
In-Reply-To: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 James Hogan <jhogan@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 Tero Kristo <t-kristo@ti.com>, Russell King <linux@armlinux.org.uk>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Jian Hu <jian.hu@amlogic.com>, 
 Yu Tu <yu.tu@amlogic.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3417; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=rIsx5QHF2JcJje60utge/g2fcBogSUfuUhoIyLBiHhE=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbVJeNX+LD0a9DL2WvvJY0BXRJ+3pDAdWsXTvT2A5s
 jCvtWhZRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACZytp2R4XavyEV+Xcu/DE3X
 z5+ZtduxXskgy+vXu4ntG6tip9xR/sjIsO9KrUh1kZroB/3Iw59yuBfK734Tef9iIxubQAxbYkQ
 2GwA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

The framework handles a clock that has CLK_SET_RATE_PARENT and no
determine_rate() as a pass-through clock: it sends rate requests to the
parent without change. This is correct only if the clock runs at the
rate of its parent. A clock with recalc_rate() does not guarantee this.

Give a warning when such a clock is registered, and add the rule to the
documentation. The framework still registers the clock for now.

The description of recalc_rate() says that a clock without it is
initialized to 0. This is only true for a clock without a parent. Correct
it.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 Documentation/driver-api/clk.rst | 7 +++++++
 drivers/clk/clk.c                | 5 +++++
 include/linux/clk-provider.h     | 5 +++--
 3 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/Documentation/driver-api/clk.rst b/Documentation/driver-api/clk.rst
index 294ead519bbf..f7d21b1296da 100644
--- a/Documentation/driver-api/clk.rst
+++ b/Documentation/driver-api/clk.rst
@@ -199,6 +199,13 @@ optional or must be evaluated on a case-by-case basis.
    |.init           |      |             |               |             |      |
    +----------------+------+-------------+---------------+-------------+------+
 
+A clock without ``.recalc_rate`` runs at the rate of its parent, and a
+rate request made to it is passed unchanged to the parent if the clock
+has ``CLK_SET_RATE_PARENT``.  A clock that implements ``.recalc_rate``
+may run at another rate, so it must also implement ``.determine_rate``
+to use ``CLK_SET_RATE_PARENT``: only that callback can tell which parent
+rate gives the rate asked for.
+
 Finally, register your clock at run-time with a hardware-specific
 registration function.  This function simply populates struct clk_foo's
 data and then passes the common struct clk parameters to the framework
diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 5751e9b6d1d2..032de2731408 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -4115,6 +4115,11 @@ static int __clk_core_init(struct clk_core *core)
 		goto out;
 	}
 
+	if (core->ops->recalc_rate && !core->ops->determine_rate &&
+	    (core->flags & CLK_SET_RATE_PARENT))
+		pr_warn("%s: %s must implement .determine_rate to use CLK_SET_RATE_PARENT with .recalc_rate\n",
+			__func__, core->name);
+
 	if (core->ops->set_parent && !core->ops->get_parent) {
 		pr_err("%s: %s must implement .get_parent & .set_parent\n",
 		       __func__, core->name);
diff --git a/include/linux/clk-provider.h b/include/linux/clk-provider.h
index f2c1456419b9..c2e77d04e72b 100644
--- a/include/linux/clk-provider.h
+++ b/include/linux/clk-provider.h
@@ -168,8 +168,9 @@ struct clk_spread_spectrum {
  *		parent rate is an input parameter.  It is up to the caller to
  *		ensure that the prepare_mutex is held across this call. If the
  *		driver cannot figure out a rate for this clock, it must return
- *		0. Returns the calculated rate. Optional, but recommended - if
- *		this op is not set then clock rate will be initialized to 0.
+ *		0. Returns the calculated rate. Optional - if this op is not
+ *		set, the clock runs at the rate of its parent, or at 0 if it
+ *		has none.
  *
  * @determine_rate: Given a target rate as input, returns the closest rate
  *		actually supported by the clock, and optionally the parent clock

-- 
2.53.0

