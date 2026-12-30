Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669875;
	b=lSnY8+98EwnkvWLfAObd0ZjQl/fARAH9atXXuTRxALTjz+8NQjBTu42qFSKWIvvJtoHr
	 k4xMZDqZGkpVEGhgRLqSKZmM45bNhhCjxkjo4gz/Wq0vkqJmBlW5qyapJAZh0rnp6Rmx9
	 8pRfPE7Fx2N7sZM0cJW2IS2bUozXc60pSn3MnNDZMc5u+C3dY2wVrK0odbSffwA3TEWQp
	 RIyc9hkUlHJlPmeXX4ZLGiqRqveCIqERMyPS1YrmVkfshmTWqSQg8i0XSeDxpKpznYWgB
	 85RJXxAAMGfPz7PPrtD5pU7ijCdA5vZ0gzktWnp9sE0hmx6AI2PQswXCVCY5iDh6+KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=yL/Jj7Dpc4v6+BkUgV/oCEOmcare/2H5j2Ck5FyFeFI=;
	b=ERfZFjZ9sAkX+ouqXy1icLMcCxKYVBBUnHlckNo9fI36RSEpqLR18Rojp0U0JgXoG5eK
	 XZooFbP7YTGiw5iiWa1BocDcuuU5HwVSnGCuqE32A0/NKNwxoDZciL6GRVR5iaziDSU4b
	 cmdDiXGvugj1CE/6E+/UbrWOO5dfTxPYOu6EGs1XWVSVenktQRgFoFEATMPj2UMPKCd6F
	 3IRawyLl/f3B5RtjP8aMz4aO9E5jauWIOWY0AhRz43yJINXP+NoKAPg0OcolDxulxQupO
	 ETtotYnE5vZ55bFLTtwELo52faTW2V5qIeaUN9crqSPn+tI+UzYgcXod/k63ChUtCag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=IU+795Ai;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C5D60A380D
	for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 22:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3C5D60A380D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=IU+795Ai
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so51190845e9.3
        for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 14:31:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669873; x=1799274673; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yL/Jj7Dpc4v6+BkUgV/oCEOmcare/2H5j2Ck5FyFeFI=;
        b=IU+795AiO4T8j3aK9hTT99B+8dOHvKUwXd6x+ep1R4L+zIzIdwDpAmqYyDpx/NqeIP
         kgJnRBgkmTqXE2XXl2z2L5ShL3AlL9ikNtC0pGXLQAEfMo8MJadI1PLW6t2tMfY4lmcX
         Uc3O7OsHymYoA8xxPgWHNRdlelZZa0YMrBfbKlkaNyT4Vo0/icgMl7CciT0LhLyd5mA0
         9UdtEMd556Ogn3frWz/uzu9bFxqYGHJ3vu8p6gD6abz8x1sRmMEj/T346OmHXFJaaPLM
         xxZRYJx/AJG1Z1BP45rMGZS+W1xSJmTWHRpeziKca/xWv+RQGW+HuPri+WBSIXNTvlWv
         LIRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669873; x=1799274673;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yL/Jj7Dpc4v6+BkUgV/oCEOmcare/2H5j2Ck5FyFeFI=;
        b=J9VDNQVWD3NFpFm9NcBLo2C3HtbAroYchXWTqKkI2dDo7isjT8CjG6zDi3D68h4sIn
         6tq5wo2k0ywcA80+O2fsFvfQR9vhKQ/43T/cXR3EGXD9BiQ7C3+I7buDgbDQXEpF+ZhV
         TYx4rQxR0MkQZa8EoNwvhWgNkj3OWQ34G3UaUy28OBHW3WYwPAwaiGzkuyDia9YVH3F5
         xUYs9bRc4Sw4PYAiHcan3ZCpPzM2bO486ckwWsHYCfCQAX8xHWh2tM1nYKYg4v3bM2FC
         YmOxPM0+VXmGmo/j4epjl6gxX2Hn9+xbTbX/1V7bgaymtMw8ROHvdVvWg1IfaXifJSox
         iEaw==
X-Forwarded-Encrypted: i=1; AL+hErERvoVGYw4reALqUbLcvqv1cF80Kz9pcSno5cgdf2oirZYB+SIpVR/Z63PnzymXO7uS3Ex4m2TwdIE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtTZorAmepXadeEP4rUeXKjWX9Z3010syLlH6k5ZCTRtnd1oE1
	43G2tjiKDgQqfJYXQWmGDegojgABDC9GzttMxxSt7sh0ZxWX8WX/SxYJVKDbFUg0XYM=
X-Gm-Gg: AZFdTZfRFQhbmJU7qpqlBBjxcj94rALhZ1fQKT7zGnN0gGvkqomMEZ0Lw5zWljixu/F
	OXchMDH032XxcnYoykowwx8X7saDqECwNaL5elP8vtcuWBwrYhswsxWjYuq8nnP31Esv5Q5B6yC
	AG8EJEHmpEvu6w+nzRFuWXOMLCaO1SanVRmSVxYv53vt/vubyaCBeFwHX07t9kH2JUg7KfTnv1S
	xr1Ua31ilVWje0dIPTTs2/xGYSjqDxtTRDpoGlAxuK632M7FcP83tZ9P1HE1r6pdRQwkB94qLee
	ZJ5iFtT4rakuZjcyD1fG3oViVAu4G3xQzVv01NqqRGElK2Muzi9QaOl6ok5n6Y6yHhbLvkiYSSG
	oEdfIDzj6Semj0Dt9rQqaolEfG0FO+VpgNH1rhjR1fm6GjyeEihYfGHIWrE6WXYkROKNRyjX68H
	W/ndnMGRsZGKqBM6CkkVpMb2hgittjNVtwMZ8tcvoQJlMiVh5RfCG12LxLwhZXe5kzqiU/fySRB
	I4ADFlqG1v0WF9lm9N+jP7XEV5Fdwhv1lXT27XlwYXszByFqZ9P4tgVQoXLC4JTnmwzi26pQy0M
	JNhk79aGlr+QNH3AqIRgzPzQkpNFjMml1uvYZIn1oW3bfrR/cZfHrFUrFmqm3JScz5ww0w==
X-Received: by 2002:a05:600c:4ed3:b0:4bd:b775:74eb with SMTP id 5b1f17b1804b1-4bdcf8b89fdmr454100885e9.29.1798669873540;
        Wed, 30 Dec 2026 14:31:13 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm868592945e9.3.2026.12.30.14.31.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:13 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:46 +0100
Subject: [PATCH v2 11/15] clk: ralink: mtmips: drop the recalc_rate() of
 peripheral clocks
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
Message-Id: <20261230-clk-ccf-range-fixups-v2-11-bfa55375deb0@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1040; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=rGKmy1yr9O1rd6FbCbO7ABbNyoO93hwAj+cPcu/tuRU=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbVIVhguEvr9gU1CJjfNaof5+0bbTKfty1DbdyWBhv
 lX48bBuRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACai8Z6Rof0DK9fMlmn297Xe
 72968qtnl+JFl/CWK97Gb5csf1B96TYjw84HUtqLPqZItx7ZL/V3pphMwcZVHB7eKU9vSN1U636
 eyAkA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

The peripheral clocks are pass-through clocks, but they have a useless
recalc_rate() callback which only returns the parent rate. The framework
already does so without the callback. Drop it.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/ralink/clk-mtmips.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/drivers/clk/ralink/clk-mtmips.c b/drivers/clk/ralink/clk-mtmips.c
index ef0e14f25a32..d5d9fff3a9c6 100644
--- a/drivers/clk/ralink/clk-mtmips.c
+++ b/drivers/clk/ralink/clk-mtmips.c
@@ -132,15 +132,7 @@ struct mtmips_clk_factor {
 	struct clk_hw *hw;
 };
 
-static unsigned long mtmips_pherip_clk_rate(struct clk_hw *hw,
-					    unsigned long parent_rate)
-{
-	return parent_rate;
-}
-
-static const struct clk_ops mtmips_periph_clk_ops = {
-	.recalc_rate = mtmips_pherip_clk_rate,
-};
+static const struct clk_ops mtmips_periph_clk_ops = {};
 
 #define CLK_PERIPH(_name, _parent) {				\
 	.init = &(const struct clk_init_data) {			\

-- 
2.53.0

