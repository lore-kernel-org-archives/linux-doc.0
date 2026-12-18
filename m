Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620730;
	b=qYWXz8V3/R2k09Js94HJ0J/VHc8HQwl+ko6EQUT8eTBN8XhCtOEOsAF62Pj6VViAqyep
	 hTp6UiRUc8qaRQ80M/wegfR0pjOapnvhs2yz/CQ1kwUoopuqJ+UIftNVF0+JlN2InBIsA
	 Rq4MQERe6E9AO7fSxOXOMpJoQsT9GumUKvjOySBf4qV+VrNnLyazp5tyF84tHbnaHZWFd
	 DECzzQK1o8HU231LCFB5RrQJcRRSUOZV/yBVXTtoBKYZWOm3xFvJCNEOrwvE/7IPV8ev1
	 9dMkDS7WvVAFPqy116Af8Pvde6bixHpUWXfdmCl4pRu/xXS3IarrPbsvWIlJOaIcKpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=bSrE6FJQeQP+GiDh45TgwzLq4HBiElNLUJya9/NzH3k=;
	b=EpEm3pHu4ZLIS3s3KYSUEkW7AIlf4HYBEdZLVdpb/5+UsIt/rfSSam5yZkYO5mEHKMVJ
	 dtg2sBdgK4Sl7ySqXSSVtbMpxudq2FnDpOQJCsn3n7TwazlnI233wpFqahWpzTnPGh0pH
	 mvZ8ckW+EaKN52DLs7flagREDPquxQjAGbU3cux4nKW8LHdWbfSzi94Aq5T/qh93kPdhy
	 9OcdEWGgh7PdyMyfPZKYKghPNa/SxfcUzwzK671SesEuUKQIUnEeU/tIIUT3sT9FelLz5
	 73HE3fN94yQAhr9IwIpavHZBW/4x+c/pRhGUf3NYc80ZJsVH0X6DmKxwohsFczI+VDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pTELD1A7;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81194606A337
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:05:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81194606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pTELD1A7
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so9615305e9.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:05:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797620729; x=1798225529; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bSrE6FJQeQP+GiDh45TgwzLq4HBiElNLUJya9/NzH3k=;
        b=pTELD1A7RzyD5Qlhnr8Q/TnZDZmwMwzoYsUYRDbBczKdvLchwbNCIxmB4c6WZJ/9JA
         hI2H5mzly/TB1Qoe1D0nAc5uazKKdqgrnEzptULF4V2HJXvzewSz2UdELAsHx54Zxjah
         Sr0x5lxixMBNcg8kgbQG4Moa30F806TVVmCOMjb/3Y4HpLr9MQhDGrPEMmiTrx3wHF40
         4RV69CAe5DJMnLMHTxyY3p+owmX1Po7/YIMevEvrxTtijpVJBcgPlnJV+U7cWB+WA4ux
         AeXbkt8PmzkIHG1r43vciqmm5jhHO53JXvzAbFDP6r3m55WVUgwpHo4raQz7y2AY3G2O
         PI8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620729; x=1798225529;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bSrE6FJQeQP+GiDh45TgwzLq4HBiElNLUJya9/NzH3k=;
        b=IgKjY3lovrWpzzUVE3opUtc3lv45fIpIkcrk407TbYb/TVdWV7mMeTsw0hN8JCa8Gd
         VSsxwS78PlhoBDMSBw2gNE0VmyMmPVhIo5hc+1AldnnYrasuWiA4dO2YTpLxESFzH1Vl
         CL2x7IcwcYJ1+lxtiyJJx8nzGjbZOT00Jzs7+pYfUqE3A7jnT3/cR+ZgBIpe1D0abKka
         /ysjfFaLRdXeyQoNRMkSaYIV9Y3uEjlM27p3SPK51DZ6eyC6H+kFt5Fpd6F01Eb1jtl1
         zx6T1quWeT1l17gWYUSWFsvu+LawnNS24JL1CRgt8j1mmcm1Jf6DEGv8qCHGdT6CtAb5
         1Q9Q==
X-Forwarded-Encrypted: i=1; AL+hErE3xbQAsm+gTcdtu6VIfR/oHYve2arslWzf3ykRE5PyRPb39Od1SlGZUa64vfxG+K03KxYZrtifOgg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTdHUr4zL7Qt0BuGnpR4AlxAwdWkeDlOj6FgJFNRUit1OiQFRX
	Re2/cEY69oH8AlGiO42pCcqYBTuOFdTIAfMdMbjod3mA/Wsgi8vQ0vEbletzW3z0KDU=
X-Gm-Gg: AZFdTZeMmrUmx467hdjvE+8dHUwjDh97OdWyPvxABSbaGUXBY69J9ciPF1Pn4xamPJk
	wahRsmFsSSqnmMcKeKVLO5Xa4IxXTQ43wTEM/imNFNHlIN6UIs4QvSqvqivoktq+RGulbBE1JqJ
	cybmz2zBaDiIKwzEL75PoCqQZE1GnUlnu+FqdxrEpTz6oQ3R884zWqLvxcjm3e+fRY0wkHzgU4Q
	hQ1vmR5F1lVlgKrQs1Un7skuPrVBZTs+KyaJhx6u0Vk8Jzp45XTQr2M0BzC8quOhMm1vt2A662m
	Jk5g1uR88O/kOSgXDk7fFWH/e9LJCXSbBmhH2/1Y7z3uxIhP41N8m6oux2gAyqetiPl5BvBxknK
	s315U4EwyF6nQlE7IwzOcvW1YXGoLB+efxoyCrC8/omEbmA6WKYxltOWt6NfhYjV8d8JjA0x8ZJ
	2fCK9UqvGsovr9JQ+mnuj6/PBqmESPewYNtbOxE7UixiQMaAIxXB5jiyOBr8IFVBiFQVAfmjzpx
	0wLdNrRhJpSPm/WwYB7xBwkhiFwL6aFX2p7FGQJbFtyGVfB9AIb/8xucywEvS0sl9Ekrb/fV6d0
	6XkIKPI1ifupcMpD7iwCk5p2NkAVlDY1/tIgPQUmDaHyDIZ1QLE0gVmP6l7PJWmCrCjlWA==
X-Received: by 2002:a05:600c:502c:b0:4bd:895e:519d with SMTP id 5b1f17b1804b1-4bdaddfe684mr16931615e9.17.1797620728737;
        Fri, 18 Dec 2026 11:05:28 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2b7314sm14030015e9.7.2026.12.18.11.05.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:05:28 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Fri, 18 Dec 2026 20:05:13 +0100
Subject: [PATCH 7/9] clk: rockchip: cpu: add determine_rate() to the cpu
 clock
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
Message-Id: <20261218-clk-ccf-range-fixups-v1-7-3c515a04a7f4@baylibre.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, James Hogan <jhogan@kernel.org>, 
 Mike Turquette <mturquette@linaro.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Stephen Boyd <sboyd@codeaurora.org>, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-doc@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1539; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=WWSmcLDESHGyjm1rpQAuJqXiymdnRFO0zy7bPPGMyTI=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmqza+eHXqrIrPzl03q3wCduoepq4vy1dljOWemFMVrc
 5wp1hPrKGVhEONikBVTZKnhrhZ/J6n1ZdZ0ndswc1iZQIYwcHEKwEQUZzD8r9u0+3igyqrPdu45
 C8N4L/imnNvUnfL08rqfs4quFL7I3cfIsGv/9CrO/pqFAre0jhyy6E9wuF4olnhp9bSnlTqH8qr
 4WAE=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

The cpu clock has recalc_rate() and, with a rate table,
CLK_SET_RATE_PARENT, but no determine_rate(). The framework handles such
a clock as a pass-through clock and sends rate requests to the parent
without change. This is correct only if the clock runs at the rate of
its parent, and the framework cannot know this from recalc_rate().

The clock uses the core divider only while it runs from the alternate
parent, and the rate notifier sets it back to 1 after the PLL rate
change. Thus the rate to request from the PLL is the rate requested from
the clock. Use clk_hw_determine_rate_no_reparent().

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/rockchip/clk-cpu.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/clk/rockchip/clk-cpu.c b/drivers/clk/rockchip/clk-cpu.c
index 8abefb17e853..1ae1a129ed6c 100644
--- a/drivers/clk/rockchip/clk-cpu.c
+++ b/drivers/clk/rockchip/clk-cpu.c
@@ -91,8 +91,14 @@ static unsigned long rockchip_cpuclk_recalc_rate(struct clk_hw *hw,
 	return parent_rate / (clksel0 + 1);
 }
 
+/*
+ * The core divider only slows the clock down while it runs from the alternate
+ * parent: a rate change leaves it at 1, so the rate to ask of the parent is
+ * the rate asked of this clock.
+ */
 static const struct clk_ops rockchip_cpuclk_ops = {
 	.recalc_rate = rockchip_cpuclk_recalc_rate,
+	.determine_rate = clk_hw_determine_rate_no_reparent,
 };
 
 static void rockchip_cpuclk_set_dividers(struct rockchip_cpuclk *cpuclk,

-- 
2.53.0

