Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620730;
	b=A5peDISGJxliZLNx1kfCTB2e9061WZ3OTw6UgsVlkfGGjTQolSYV/nnT3khewuW1iIjs
	 sOnPE+bFGop7ChWXKIcmEZlzB1eHzRRE6MCsE4qLeia93Oytv3CpbbagYINUW0p41bfyv
	 MJjaBsR0bIJflNmJtJHG+3rsWYqguomxn0WX0Rg5qGzQzc2905f8F1kZixMEYprVJy4eV
	 Gb/uqYODF2RXOuY9aLHqL9I90nG+DQxt26EgZy8X3QzupteubKm7oi8elKs6SHj+zW8V9
	 8WSlZic1RaOe1HciY9Nb+6t53Cr+WuBhDI6g2FStpG2B1Q52U548luUatgUIQByxs4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=w2Y3doJVfmhFPS5/zOhj2J57zdUMDsmGDkXdFSjrgpE=;
	b=xHaAA10vWMH7fGKIKBon4HclOrMwTJgSxQYxD9AUL7VwT+glAZrLp3jyTpkEITg4Peuu
	 jiNlA8vpjU3JzZBI7M/MK6sOO0BSSoP7abZuyrR3ln1jmR4lznG+Kk3UH3LJUw0eimQKc
	 7Efxz8wIIZRh4E8qoIcwfVt1sLoxtpXS+XTGb7mRjB+OXIDvn9dl70NFM5DiNscdzwBkM
	 nB+I8LarUj1D4JzpdVriAVSWPNpFJOlCTrD/fwiF7vYoFLlKAIwYk+WzIuGsVDw2ELyRQ
	 nrqmba7KEpi31e/gGR+pXvVLOCFz6stW+BQAdYHzioByv8QS0vewhmeQdBsIcUeyNnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pOIzcqHZ;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE07606A68A
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CE07606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pOIzcqHZ
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so618473f8f.0
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797620727; x=1798225527; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w2Y3doJVfmhFPS5/zOhj2J57zdUMDsmGDkXdFSjrgpE=;
        b=pOIzcqHZo5e0I3uvQh3LEuEDpxZI7cucM83/AHQP7PE5gnr/qxij00mMQJxasTVS8C
         n9dEJPQyoW/7mmAbd6/BOwn3AECnP+cnU4L6Nvz0zDMeSRr5pg7tl5g9oMXgXY9Ktt9n
         FzkZ0rC73XZUIAFJC6uOXiCJBkc3qHCtziSb1lxtTg8gVrcsVFkcwhOEDbn+fgmu1Det
         KSDO8VPMqCbwgL9lTVGk4GwsJzJQnUjyziUq37qn+LluuwIiNPXsltdPw8D2tYS+qXdz
         vCp5vqjy1tkSMMDPJgIi7kfuNLOP9TG9FgZrIJv8UUCuWjV/b3bh0CNCcsO1j9FxCrjf
         VrlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620727; x=1798225527;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w2Y3doJVfmhFPS5/zOhj2J57zdUMDsmGDkXdFSjrgpE=;
        b=S2eVYWxOxkELmI0MRDcgUbvfLhogASiVzXzJSUjnviRMPbLYddN0QOFo8X7vaT8RKB
         SWE4vov6s/erljyfK8j9VXtAMhHds77zKODKg9m+cPNmQ4VSYdE7U10Zhi1pIcH2lQ2W
         HrAM2IcmLpNpmvke7q1bhNPe9QuAktHlzUE0Z7lySOzU3KNixMsQmlzS+mPUriWcdzNR
         F9jMqUZtvpoCMTCnJ1eP/n/HyE2wZLD3JrQvrHeMphdzoNdYyY6TvG3umu+PjZBIiHBU
         K/RLkjhTaTdjnbHYki+uxga8e4Luvi/LiA8gH0aH95Uk1tP+e3POrIkM8KZwsr6HILG1
         9kpA==
X-Forwarded-Encrypted: i=1; AL+hErGTOMI86R2OLjfW1wjUKn1i+/xA9DZOjPyON5yVOnJfj+QgkpfPAFcZ/w48e7HmF9y6XaJFY359r1s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGE94WUJv6Gv1Ej6IYcj9N5e20uNc7X16Xnnm3cb1ZZdBEHmYKT
	z7oBxcYHYE+PAUtiA7cyVUqvexLZQKCSbT21W0Bb/uNpoDer+0NZ66WkXoEfKyLeLOA=
X-Gm-Gg: AZFdTZfebjM7hg0ZvR49b+/PlFZg4kZBkq38pLyOR0aJfMqPYlBxads2bKkRIipPdM3
	gY/oBlhGVr6UBjmc9la56C44PBOp+jP9CHT5dZb/nHh5cadQlyune09yxfXF2eVgnNbi0sgdr3I
	i0qPS0v5W6Isu67tcXBHN+6AN4F1Iwb3lnrP+rLvfqMhmkqqNMbLvYa/S1Wtxz/bNjJ9VmSBDM4
	DgENYKuQ7BtHAZThDMHZroZaI1btuNUQ4wSjBMyRuuBZdUXUz3E5HeN0dNLJL7WUcNMX+f73v2S
	WT3rLAYQYT6S2N4lWRjs/9tTAJjml2ugjKpSa6tNKh0NlVD2YVGdmfjOvlMkD3Nc9VhzOxRnZSR
	R120SzcXIQWy/s4tdVcdHxLGpmFG4bm5eNoLR+acOAJbm6QXZWkXg0NiJ8Gy6cBF42sZxDxgQAg
	rwmbeZbQyq2Ar3UStMy3WaT3pjpwoO4xPOokor+D5+XCisROiDTxwP92SmdtpKdDsADa/bsrCrD
	PyQTtTGvf1f25s/uZ1wUagf61nM7N7vLbijbfohRbk/e2WDJJc3RT9dFVnFPgGM4pntGgC7I7gq
	dhZKMLdlDWL4K+5m6ZJ3hEQAgvvdeshNSfWBsTQWN3Smqzo2OW/vQcuxY2rkH0+DoZ5q5A==
X-Received: by 2002:a05:6000:1841:b0:4b5:7aed:6812 with SMTP id ffacd0b85a97d-4ee5041dc40mr1801336f8f.4.1797620727500;
        Fri, 18 Dec 2026 11:05:27 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e60bsm20254818f8f.11.2026.12.18.11.05.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:05:27 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Fri, 18 Dec 2026 20:05:12 +0100
Subject: [PATCH 6/9] clk: ralink: mtmips: drop the recalc_rate() of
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
Message-Id: <20261218-clk-ccf-range-fixups-v1-6-3c515a04a7f4@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1230; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=Kr7H2H0WQ3BIo5cYWOBUFJUMzEfW6d+1eWrpPHFVNrw=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmqza8aUl5dDeztef3n06eVDaILXyfFbba/ZLl+d03Wu
 sdaUsrlHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZiImwAjw82DexTvm2mH/Knz
 ZJjmYMeUlyjA09oaZvkp7IB8VYXmV0aGe3ziKerZkTkMmx5/eptSkrrlwlKj7V6SE0RuzggJEdF
 mBgA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

The peripheral clocks have CLK_SET_RATE_PARENT and no determine_rate().
The framework handles such clocks as pass-through clocks. This is
correct only if they run at the rate of their parent.

The recalc_rate() of these clocks returns the parent rate, but the
framework cannot know this. A clock without recalc_rate() runs at the
rate of its parent. Thus, remove the callback.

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

