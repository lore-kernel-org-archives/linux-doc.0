Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669858;
	b=g6BelX9Xlm3VyKcCXJPyXMvGblQuNXQV7uC5cCARqTpv91034fLJGWmCUNZ9IPT6zfeC
	 GJLZlgZyYMevac61BVhHOcEH2/sxmdU7rqcboVmySYI8KeqzcsOG916V7BN7d30cUHR00
	 g7hvaI6b/SoL69osDunKw9SSWGpbXKpNC3aS+xtEhOWljz+Fkj8dgGMPBfs+ZVFec3t0q
	 fsHujiyd+jrBgjc0TvNmkqo6yL3F20F61AZauLJ2Q7sN1imH/N9nNsoc4nLGfhXv+iG7y
	 ORlJh0wlZp/+wzLZ4BrJoIbIPefiUWSz8w2wjfUwEqjRYw0VeOP7GACqTBB8TulxjEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ixcC+DLp8m9X14N1YakIo2QzVbpWeTsqnN3tMb2axVM=;
	b=m8TCZoUyHrgOfdkwSPkt63vXdZgDpc+6EswZfEQG37ZNacPm3y24RX+pnCHWd0pWDPY0
	 azXgdCQLNDVqUfN/s8bA+IL7qkVQLKD7P6WuyZ4MoCgh355pQynD4agzDQTX7TR9+Vax8
	 8wE9F0CfaIVUe2p5t70dAUIT6PGol/vIjM35Qvf9FfKcMNYjum7UhmJTD06IMJ9JFJmrx
	 ePHIlYksvDQN3yORV/oxSJXvNxJF3xalxk18P/YbDjuqXCxcMQaf5ZwjuVvPlu6br07/g
	 +j30jCDhESMPEKxc45r/NQxddvPxNluJEcr4/Itmydmv9Qob+qxUBd8b5epkm59Rs/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TDkwD4yG;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B18C9606A6A4
	for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 22:30:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B18C9606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TDkwD4yG
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efb90d8790so4870179f8f.0
        for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 14:30:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669856; x=1799274656; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ixcC+DLp8m9X14N1YakIo2QzVbpWeTsqnN3tMb2axVM=;
        b=TDkwD4yGV3vCij/HmZDnaQ/v1xJFppewUJ0EifaTtCoOliuspmFekV5CdzGpeBYb76
         JSXnNRW9l1zB9DYc0C50CxmHG1Q3iY2yGtAbpFRcS4x/BJDRJY1HNopZAFOgqeBcsiE0
         CQ9je8+4vadjRl51mrmsPU1ly6CquPIPY0w4zsmvg5vAkQLMNTwA02E816jFa+jc6fu1
         dZod/Ed5lbrqtVm3FhEX3HHnsKr4g/HxfYPrFP4+3FpKeMQUs1cnh3OdnrIC6SLNvgYg
         A4C6CbcLRMOa8r92m0Q4XPA9R7/IbYSHh2W9vG0FyOO3UFg/6uQx6XcPfrgQ5pIjfcdW
         9fkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669856; x=1799274656;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ixcC+DLp8m9X14N1YakIo2QzVbpWeTsqnN3tMb2axVM=;
        b=dDCPRFU9mIn5KTqop9qWLLk1r6yC48Up6g766zgH+b84zZ+92koc6Fkb8UoPYMY39e
         fe8I79pjTr3nVnQ6cJVe2T7naZHCjho1iYMYG/RRn/vHVVY1DammejcsjDlltwxXNVQp
         nCpWh3Yivgm7dvxdZ9vIDk69jckFVTQgImYVw8lgK0CBbBRh9UrxB/WITxC19HaF8FNb
         KTD5cZM/v1TZTXGF3xx5NFy45FkbcQlC4NDmfuJrTf0Hj7pWAhZ1RSArUDSVqFytMs8c
         cJr1tZ47d9rDjDhLrXbI3DDRWUJi+2JXxjcobD+oz/Lzg3Fwr3AjADxHGz4fHsKqDrhE
         q37g==
X-Forwarded-Encrypted: i=1; AL+hErF3jywc7/ri/Et3JGvAsza+yJhDSKGkkZfyJreBptBK7dmtxSU3418/hi4alPlD3eYg668uHnqH+Jc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2XvW/t2x9HJ3qIwii6dDN1hy9RL+AYTRRu0s2G2CwIyhKHEo3
	KyJN7+BEo3VS2nC34inSON6SvKGjxT+ebdRBGPMGRsKdpSHOobrhfDMa8U2UJGHqNz4=
X-Gm-Gg: AZFdTZfmr73ImjbLSUOe2ojc/ffZ0eT0tvUHLv5iUZIHXvqa0ubhBBq6QCHaUZY1MrB
	ERRcU2WWh/2Zw3Zt52XA9AT9N4Vzq60Fq1m9XCk0Iy+hMLuv3RD36s24Dtli7YkjBRcc/JvgSrG
	HQnw68uBwi2xEATyyhAn7lVIceUQHQhmC4lW4hMwYtO9Dz6WSBwxrTKss120+UowECikbxVkAch
	X2/rHT3dxbp0LEO0If8dluMNp0Fz4nAFQlhxrv1aS/xLo8vZ55BOyIqt9+8Vjv/k/Q8/U7Ks1Q6
	zZy4yVudUzeO6gfDSWUZ0tKNEC+Z7ekWkyoZF0ASXXPmApzoajfUCpm7uXoV8MhjH2vJGGdCFPQ
	5Je4Lve9S1wp4qGoIyqAVbyMfWYn/jAZrdi2lPczBD7ujizb5mzpAw1ahTs/X5BXnkltcuQEBVZ
	B0E5PyUoaGRZ4HZucPVjTSJT4y7dnK4JaijgZvVRVTieCDyfM6WiNzW36gfa9YPOm6lVVdP1ZkD
	brauQB+DpMZxLe2uEQjEPF3N4eUTQwA7isQeutm+jCl/Kss4Y9nd8MJCSkM7VXp73dEBCSJOeIA
	8bESBdeLpAmHMnMw+v3x1/+qPurzVHSqlQieAqAPKxDo+o5V5S1r5GWUqd98ALgta0tG8k0w6Yo
	0d5K5qWoip7P7sdg=
X-Received: by 2002:a5d:5d09:0:b0:4f1:4ed1:2626 with SMTP id ffacd0b85a97d-4f14ed127b2mr32328429f8f.55.1798669856185;
        Wed, 30 Dec 2026 14:30:56 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm63163757f8f.31.2026.12.30.14.30.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:30:55 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:37 +0100
Subject: [PATCH v2 02/15] clk: report a rate of 0 when a clock cannot be
 resumed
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
Message-Id: <20261230-clk-ccf-range-fixups-v2-2-bfa55375deb0@baylibre.com>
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
 Sashiko <sashiko-bot@kernel.org>, stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1607; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=cWnp36sdgoBK+X0ImJMFPXbUX7CUrS8VXpnW3k/M6hg=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbZJ37WZdDl72jIOB+5XpZMma5y+E5zVcDtlkxTm3p
 TKf+YtfRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACbyoJHhr3hinf06r/nrVnMv
 5QpsV72r6tU3/UYd7wobnqsbXnV8EWRkOOS4buXNFTd8rBbGWbyZMvv0rm+HBE7dOP787+/ZMez
 XctkA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

If clk_recalc() cannot resume the device of a clock, it returns the rate of
the parent. This is just a guess, likely to be wrong, and it silently
ignores the problem.

Return 0 instead, to report that the rate is unknown. recalc_rate() already
has to do so when a driver cannot figure out the rate, and the clk core
does the same for a clock whose parent is not known yet.

Fixes: 9a34b45397e5 ("clk: Add support for runtime PM")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-278496@kernel.org
Cc: <stable+noautosel@kernel.org> # unlikely error path, clk_get_rate() behaviour change
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 9ed58c088d02..6f6ef93a6339 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -1979,12 +1979,18 @@ EXPORT_SYMBOL_GPL(clk_get_accuracy);
 static unsigned long clk_recalc(struct clk_core *core,
 				unsigned long parent_rate)
 {
-	unsigned long rate = parent_rate;
+	unsigned long rate;
+
+	if (!core->ops->recalc_rate)
+		return parent_rate;
+
+	/* The rate is unknown if the clock cannot be read */
+	if (clk_pm_runtime_get(core))
+		return 0;
+
+	rate = core->ops->recalc_rate(core->hw, parent_rate);
+	clk_pm_runtime_put(core);
 
-	if (core->ops->recalc_rate && !clk_pm_runtime_get(core)) {
-		rate = core->ops->recalc_rate(core->hw, parent_rate);
-		clk_pm_runtime_put(core);
-	}
 	return rate;
 }
 

-- 
2.53.0

