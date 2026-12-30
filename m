Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669876;
	b=kIaTkI8KP0PG9gSFuZs4oy03mr5KUFOkylwcd4OPpVtwvizrZiT8Xl0JcLCn2QCESV8q
	 b2LReijiXspy3gvJeKH2xmizxY47YMHhHiNACED8YvRF1lb62etzj4Aa4jET36YCqwq4h
	 ikWfawAvTesx4yzo1oU3piucO5PiwDHbaCji9JB9PNL8aVVnaEzVXk00JIc2ZVx3Qyts4
	 uleAJw6NCYfdPIWBFZyzf9NJMKUUcnLJXOOa0gmFp4WLzahfzpNM6gGS2oxQpBGQFweTb
	 gslgJ3WYqFIkuxk3Q1Gk0wvjtv7cKPBECteFKeVnoKY5hYEiqwe5grKAVPGZsoOCLBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=OuIBKxHP0uqZbEWnYShXtbqAhrmQZJ2fohpqudk5/jA=;
	b=ClvOH311M/7ighormw5mP9ai+qy7Y9jdmGqLWZ1cyNiXLiOJO1irWxK3/gAoOiLyLCNs
	 C9YcPAYoAH/LH3TpjtK40o0taomSSmDkbzduX9UfUiz4/PzmA2zjK/tgDH3emS04NHcZh
	 ubnN106UE6hwN4TOSbb2LL+47Lu/8cFw0hJIQlMcg6vtoqLG2HGyNr53Z+ln7tLW27CU8
	 flFk07YH4SWr0jmxEYK1U9eMjJPdLVOMDAViBHTKDNEBHj/UEVb+mOX76Pd212yvn9mjC
	 I43gJ3jNWrCRe+sWRvQdJByYm9MfdQttbw0FXF9uSod3tgDrZ3NaW33SFbwnxdi07IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nsQILyA8;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E82260A3816
	for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 22:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E82260A3816
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nsQILyA8
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f13c94e364so3446081f8f.0
        for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 14:31:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669875; x=1799274675; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OuIBKxHP0uqZbEWnYShXtbqAhrmQZJ2fohpqudk5/jA=;
        b=nsQILyA8FdKiDf8Vkdmdgkm6YvwkXU+fVpmdS8SKzs1dNYlcAsM8MBR6iBWVdpgIrp
         AUXEb87JfIvDM6jjBG8OR6XUar+UKBCwzrHB8C9WXbRn7mtqoDWyDfs7UNKdjk/s/Bb5
         4onQmhAngMVTVlh0glmlvq48tQt1F6wHuvXYFkPr5wA7I6YQyDj16mhbojlAhTUmpJb1
         7OcpcBLBRZdvy303znL5K0/zeWaeEX3mZobKDhjkxHciDIILOrUfc1Age1ZsrwFrdiRe
         3S9lEsSb73+amLoMZIQFianU6N3IOBOyyhF7qe8rRENz37tRJ3yc8+quW3ooWsX0dsMf
         3OaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669875; x=1799274675;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OuIBKxHP0uqZbEWnYShXtbqAhrmQZJ2fohpqudk5/jA=;
        b=FRWv1UCNlnORyyIm/ud7At4IgjHOUXA+jaAr5fEtOh4XVCzzXH4dclUN6VA0DuTFro
         UKJYYtT/RfN7a4CCy5VQ/yKuejI/hMZ1El8P6eyaOTusZlF2BzxwVR4jvr9cJy7kNImT
         7HSaoPPezLsyIJfJmfAU5W6YzAlqrp7ajrt50uQHTGLAW72rpKnDOocslc44CFmWVrVE
         VsktMaVvv5R2bdvdadbtZ7AnGmfmSMzvvhY918zFSBGTtYuM7kuelgOMQeNNMNM9B1qS
         QI/a6grd0WQg0gWFnStkk0liOluSN2DahTv/8RZ/dFDeOGtTn0fe8CY5nPTs7jj/7FCF
         R7yA==
X-Forwarded-Encrypted: i=1; AL+hErHU/R4RDMvPjtr0yevp/iHEzAm+ABzjuriHUUCP73THsZHyy2wqqoPaBgt4xq+z2H2V5jrTc+wNbuk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKwwSskPwPrhaXe5uABAYJ985aeI/25ztTwtvgZfv+vsAzJrAa
	EfhsoXePV0hqhwajK4TkqG9PsfabJpLnZGv7v3V+hupiVBR1VwW+WIJJmSy0jeqNbfY=
X-Gm-Gg: AZFdTZd7FqUTrnVT2LoLXawJ9ZI/VpckPX92Xwg/lQBc6GSjMlR4ZHSiPN8P2BBChmq
	XQ7IKz++H/DQAvt7W0XC2PbFN+sP4nx8JdlDSGK2ayXcDtcW0043kQj7twzaqObPldWjRYIqgKF
	Cq2SX+kmwg946rSwuwetJKlrWFRz2Fsn3yIuvnzb7jfhISeaJT7P+ayHDpz2dXXt7P3Kbseu7sM
	5ToOxMkNfjawMCIRJ1Mu3dDg5sVQHr96fPEG2Tam1C4Gn0EWacrh82nWH8rsRN/KjZmKijldxtc
	wdQzEFVwvrebvKF0Ngg71oqfOs6faS7507m01GQZil8gTwPqtUBBrJVbkA7qUFBhGpRxbLtVNmK
	gAXVvwfPdaGB1sTuFhmg29d/kBY3z1jgFMYxMlnsziaQpf7/VyBwKcSH46CfKtAhsiKSxqsB9V5
	3SJKaapZ4PA0Zj4j4XlRqajy0+OwGLHRX9VVY3XlaGP4Z7Xo1oyqQaljTcvbriPQqXXztZP/RIg
	e0sL/ZPGI2MT6qi8S6mJetY2nW7YkUpLa7NCfyr5x3vrTCUw2t54DfgRmKnM5LrH4TjLS9s+jjc
	yJsNqmYc78msaMOKQ/EIUjJWPo3zUiqiKleBrik1A4GCrbSWeML8JjNqP7qF9tpwbaXh90o=
X-Received: by 2002:a5d:588d:0:b0:4ed:e0f1:11d8 with SMTP id ffacd0b85a97d-4effbcc1aabmr43612155f8f.27.1798669874721;
        Wed, 30 Dec 2026 14:31:14 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ddb8cb2sm48862307f8f.28.2026.12.30.14.31.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:14 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:47 +0100
Subject: [PATCH v2 12/15] clk: rockchip: cpu: add determine_rate() to the
 cpu clock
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
Message-Id: <20261230-clk-ccf-range-fixups-v2-12-bfa55375deb0@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1820; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=M3jvfqL5tY1POdq3EG8RIwf0KVwB4QBBG6OfBCFN7DQ=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbVL2Betv+yXOL71a2bZAwXIjz9x49r5/dhqqH2pU5
 Z58zN7UUcrCIMbFICumyFLDXS3+TlLry6zpOrdh5rAygQxh4OIUgIloajD8D72m2rh/Z89kgZrT
 4bd33alYt66k6ofFhpURCw7/OP5CqIbhn1G5oLL4lP7wK0fdeXPTuO82fljlIrNtDVvcmkftc9u
 7uAE=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

The cpu clock has a divider, but it is only used while the PLL changes
rate. After the change, the divider is set back to 1 and the clock runs at
the rate of the PLL. The framework cannot know this. Add determine_rate()
to request the same rate from the PLL.

If the PLL already runs at the requested rate, it does not change and the
divider is not set back to 1. The bootloader may have left another value.
In this case, return the rate that the clock really has.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/rockchip/clk-cpu.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/clk/rockchip/clk-cpu.c b/drivers/clk/rockchip/clk-cpu.c
index 8abefb17e853..22513aa00a96 100644
--- a/drivers/clk/rockchip/clk-cpu.c
+++ b/drivers/clk/rockchip/clk-cpu.c
@@ -91,8 +91,29 @@ static unsigned long rockchip_cpuclk_recalc_rate(struct clk_hw *hw,
 	return parent_rate / (clksel0 + 1);
 }
 
+/*
+ * A rate change of the parent leaves the core divider at 1, so the rate to ask
+ * of the parent is the rate asked of this clock. Without one, nothing changes
+ * the divider: it still applies if the bootloader left one.
+ */
+static int rockchip_cpuclk_determine_rate(struct clk_hw *hw,
+					  struct clk_rate_request *req)
+{
+	int ret;
+
+	ret = clk_hw_determine_rate_no_reparent(hw, req);
+	if (ret)
+		return ret;
+
+	if (req->best_parent_rate == clk_hw_get_rate(clk_hw_get_parent(hw)))
+		req->rate = rockchip_cpuclk_recalc_rate(hw, req->best_parent_rate);
+
+	return 0;
+}
+
 static const struct clk_ops rockchip_cpuclk_ops = {
 	.recalc_rate = rockchip_cpuclk_recalc_rate,
+	.determine_rate = rockchip_cpuclk_determine_rate,
 };
 
 static void rockchip_cpuclk_set_dividers(struct rockchip_cpuclk *cpuclk,

-- 
2.53.0

