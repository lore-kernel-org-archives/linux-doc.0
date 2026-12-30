Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669877;
	b=fNxo65hWIv6xLYixMV7Imkmc+T0Fdzd+L19RBBee1ypp7KEyWYZ3d5EyDaaqcktboRyV
	 GNz0vdfKddGKrD45dA7paYB9+LY/fLHrhKFWE525QG+4z9lVpLwFc5V4dOPpRH8R5Hb4a
	 rEcWXPwzR/wk9iuAIx6bJSAMzgKTUczt03zmsHX/nvZc0XOcbGxQxvCV3Mq0SuvavzpJu
	 WjPAuMzOOiq4CphAO74p0T0yXlmw+UT9l2mJgOhkQAfKr32p63ZL64jX6yhpVPksomq/6
	 G1QqH4qXCjzsiOpdBJWNGTImyq7xcbNr6iaL8et9dR49s9XaKWpUbR6TcMbywKo5RNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=lpZrtEdFKSum5RzT+1nPBHEsUFRTcFBSqtpTYH61z70=;
	b=jL1Ye9vKNz936tJDjUYBGU6JAfd6SFQTm7vfCxwUjiW0EHpEHSD7A7X8Lgm1taQV0TH3
	 pu6eWz10BDAytTN50zGnHLhYc+UVfGwkPGL2sZfiDXuZML8NFVny76IB7vsLJqgyaiPP/
	 NOwS1F4pajUItrNGKYHCBBX8rvFojQonApwYmwBcO1M7nt149n6gu1VhfJ2BcuMqBYiUV
	 7n4KMRqJ6LDEUkqmaV2zqhByHLOF3Ogjtw+2YksW97777uk82vf4VAcVBxiRC/ODJJA02
	 744yjxHhIQy339T0oBjtJKfAHxdXMJUYb54yvczr6N8Kk+3V4hcr6JZDceXrO8Ge8rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=VoQicJxa;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 872D660A382C
	for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 22:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 872D660A382C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=VoQicJxa
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bf379eea15so21210255e9.2
        for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 14:31:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669876; x=1799274676; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lpZrtEdFKSum5RzT+1nPBHEsUFRTcFBSqtpTYH61z70=;
        b=VoQicJxaoCkYqxB7Pne7fYDBC2bhPfMx4daPjd2WkRKOCQB+3LAuMysawF/+jMxOAk
         cNEvv3ivZTi4/IpySXzX5kE4z50ebbqhG4/Z4ysNRZ6uV8VIXHU0+JP2Cc6Kaje6fun2
         6RHkfSzKfob3VQE3je6elVwe3DSemlwaXI52ywqK58cxgmY+xAhjPsvCLQMZS4NBLcDC
         WJIpOsCRJ/APB3OIsG+jihLHsJiYjwwYxNoufhLEVLpBo3LpABkBMZ1hV3a8xjjxPaUK
         SzPElWxdKnIDI+y2rono96yd2LwD9exsHJZrnG9HGKMe42T8ApiXObc1F4z0nCuo+oYF
         zFYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669876; x=1799274676;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lpZrtEdFKSum5RzT+1nPBHEsUFRTcFBSqtpTYH61z70=;
        b=Tp5/7J6qkufeGK3hjLrjKHNThPT6/IdFfWGpnUnmCCQ6rOOXw5OfX2PTpfTM5oetTT
         rKAoHz+b7gR51EOk9ukORqnVnvx4nt0kNgkBgCVbr0G/QVZVOOtfGKEiRBQB63p/lnQR
         lWWs+g7h1KFW/WuWw9ujessbvgrZnX2dotHfiJbW+7Hg/aQW4xqlAEjw3VMeE8c7uosb
         I7trMF7QZhspgVwEWSg/RttotS4MmGatvJhxj5+XEWE83/5oaRr/TVSLq4XbWFOM7uy5
         IXVWTEjT65eSNHhEtszvPG4BgnrRMSEm5XdH2HzrUrtihvD9SKXpdzW2TxUun+LbyQIJ
         i0ZQ==
X-Forwarded-Encrypted: i=1; AL+hErFRveVxkfKv1tcxwcvkbMYAh9/I7F7bSBJzBxl9RPfMFt45NkbXm8Psa1duk5ydnSlP1LLP9HTKlIg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZhyGCt/MKVD7sHD/cehgWNyw0Hd9yBhYWtKFmUDGxvvB4j2f8
	pGaLWrxutQgttgUfpTPrdbqaWTPFBudGuNoH6dknc7mL5dDpYpbnbLZXwi/5bGrKHKc=
X-Gm-Gg: AZFdTZexm18eeJiMBibh5SpolHcLI1w/2Mc6hEZJyqCNaPEEK7/KxIdlsg2m5+lkRPG
	OpTDRuEntKVWwPFfYboyPtA8pzlgOzvLyrYfQgMPpS8Cj9KDlMwgfAUdw9R/eZ4DeQGh60icDT7
	/b0WXuq37GoLYCgaPN0RWELR1Apkt5A8p4LVAiHMhonmAot27VKR2LxmEy5xXEVv/AhPQz0dPoP
	0bA5mpDnWIgVgWQMy3U+RE1DrNps6/+7F947kTuVwPMWSxSlrYn8xWOzt80UoUcMT3dKXMPgNmK
	jXmY1yhZA5C8FF2MU1Tl9YPwK3iURK8qz7LpraVf4hskG39N5NO4W3iJsdeE8YVQ+ApeBSREGOF
	WHqtl7+ZBES1p59QshoY3rMPWDejuxtDpdYCKlaAiU/iRE9UWOX0ZjK3/e2pSV3511luaPUIE/h
	oIASelJ09mklfGIhdXdO54L0kRbHed7QECnXw5atTUZuKqYzotYF0byQ+ULVS46f0MEczwbkbGW
	24vzvOSpmFcgt/ev3ygwc7eQ19GY2H+/7hWisTNNBRfvs84+vmMXvajIM8DHNKVncsIt6pF+XK1
	xvT7+P82qlCO94Q40q4cK7+B/Xabwzu7wFA62xvIRYaBzL7VsWXA733JL5labmjSu340jTw=
X-Received: by 2002:a05:600c:8715:b0:4bd:84ee:f6c7 with SMTP id 5b1f17b1804b1-4bdcf8be67fmr415994015e9.29.1798669875963;
        Wed, 30 Dec 2026 14:31:15 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm516902865e9.0.2026.12.30.14.31.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:15 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:48 +0100
Subject: [PATCH v2 13/15] clk: meson: drop CLK_SET_RATE_PARENT from the
 read-only vid_pll_div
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
Message-Id: <20261230-clk-ccf-range-fixups-v2-13-bfa55375deb0@baylibre.com>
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
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>, 
 stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2313; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=za/aexUIFQQ4nfaZYOjwLW+HKJyT40GLI/XjpTJkyyM=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbVJW/OY1784//Pnr2mqD7dfEzjP0vma6ffiuq7GGA
 R+vRKdmRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACYix87wP9SmOrOtYf7BtvQ5
 LGtFDK77LGnJmHxhhYyC/L+vDq8M1jH8r1txf1Z258pnGQrTsz4ybF62dV6T836tt1nXnr/dayS
 5iBUA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On GXBB, GXL, G12A and S4, vid_pll_div uses the read-only ops and has
CLK_SET_RATE_PARENT. These ops have recalc_rate() and no
determine_rate(). The framework handles such a clock as a pass-through
clock and sends rate requests to hdmi_pll without change, but this clock
divides the rate of its parent.

Remove the flag. A rate request no longer goes to hdmi_pll through this
divider.

When read-write ops are added for this divider, they will need
determine_rate() to use CLK_SET_RATE_PARENT.

Fixes: a8080f247bcd ("clk: meson-gxbb: Add video clocks")
Fixes: 085a4ea93d54 ("clk: meson: g12a: add peripheral clock controller")
Fixes: 57b55c76aaf1 ("clk: meson: S4: add support for Amlogic S4 SoC peripheral clock controller")
Cc: <stable+noautosel@kernel.org> # not a problem in real life
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/meson/g12a.c           | 2 +-
 drivers/clk/meson/gxbb.c           | 2 +-
 drivers/clk/meson/s4-peripherals.c | 1 -
 3 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/meson/g12a.c b/drivers/clk/meson/g12a.c
index beed610e4a82..9f872f5ce392 100644
--- a/drivers/clk/meson/g12a.c
+++ b/drivers/clk/meson/g12a.c
@@ -2760,7 +2760,7 @@ static struct clk_regmap g12a_vid_pll_div = {
 		.ops = &meson_vid_pll_div_ro_ops,
 		.parent_hws = (const struct clk_hw *[]) { &g12a_hdmi_pll.hw },
 		.num_parents = 1,
-		.flags = CLK_SET_RATE_PARENT | CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 
diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
index 2d5128c0bf9e..fb172afdb122 100644
--- a/drivers/clk/meson/gxbb.c
+++ b/drivers/clk/meson/gxbb.c
@@ -1902,7 +1902,7 @@ static struct clk_regmap gxbb_vid_pll_div = {
 			.index = -1,
 		},
 		.num_parents = 1,
-		.flags = CLK_SET_RATE_PARENT | CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 
diff --git a/drivers/clk/meson/s4-peripherals.c b/drivers/clk/meson/s4-peripherals.c
index 0d275628e78f..be0a5b368938 100644
--- a/drivers/clk/meson/s4-peripherals.c
+++ b/drivers/clk/meson/s4-peripherals.c
@@ -659,7 +659,6 @@ static struct clk_regmap s4_vid_pll_div = {
 			{ .fw_name = "hdmi_pll", }
 		},
 		.num_parents = 1,
-		.flags = CLK_SET_RATE_PARENT,
 	},
 };
 

-- 
2.53.0

