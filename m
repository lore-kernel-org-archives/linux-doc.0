Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620723;
	b=ID7Nhg2UhaUEKlKSyw5Wj4Y04EWOFECfAWHgKyZHKtGBcxKkY7d0+noQQlwYuNtgjewu
	 /XP74V19mpvy1X/KOeaKlnfCovfic7GfFIEUoTJYFGERwAUtV8YHoo3k7cwT2YJGURrg3
	 da0haTCr+sgPLgLXMU6uWBfFpCtaSSliR3NPM64VSOXtun0qk16TrvJA97ZPucNyhNg5t
	 BFjcJqxcHxW9dwXvsyWXzkIXQupyxJutwjWBcYZckFZ/EWZmllWGuFcsLuS1ucfzMqjFO
	 5Z7BLxbzingjd4icLAzUVMaD0XReTYHVlXG/zNgndIDXONwfDUTTIrfJyjg3z2q98cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=N1YJQClLXbdDjXqYRiCw/9dNbVvojkdFPI3Ohv2XkDg=;
	b=2hYdeA7EZ645Fz95uincLyO2fHrL75sYc+q83UDYTMHBnFX1xq2iQpnC679p76RN7at4
	 Y6XtRPLwqwmtfka/oNrf1gX3l2BXE/IcnLiL0uu34tV/4fNnloFdfz3fM2es1ho2MhB1a
	 fB0y8iV2pe+2GRoupQ0ZYyCjTc49ywhB2IrIYSUqiFQqoER58dBAA2Dj9EezFJMINMoLM
	 8JTmjc5Hht++fTkZeo6i//oSIjOb/WzVDrhnmA27rV0b1zxKVOw9QXo+6fm6y3Jxaw4e5
	 zdXjvK1Ic93jyybdowxHWz4tz0yEY/yrJ3R/CHSXrJb3za/cUOLG71qAL45jePk/tGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lgsyAkDc;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B85A7606A333
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:05:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B85A7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lgsyAkDc
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so21229005e9.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:05:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797620721; x=1798225521; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N1YJQClLXbdDjXqYRiCw/9dNbVvojkdFPI3Ohv2XkDg=;
        b=lgsyAkDc52tJZfr+yr1Mc0p/T7v/DJ+nrWklR6z+4eWdqyGYztRA107uX0SQCSAfrO
         1NbAXx5RhSKUgZHwmPGi09q9X8Lh2Gavy1xUkemrDaiuDppwkqlGHuCyxbB6T/PkS28h
         gS1OCYKVJs7r+1IZGORJUZguurz5I4YJ0ehkMeczeK3zrGY6J3Q0iGSo/hnwQeB7zPyg
         tP9wAr/kQZ0PJ0GZFkHQNH9GA+dOLEEHoXkM6DUr69u+Lam5QztNGPNG8ukYAPP8/5uH
         qyA1M4U6uNMFopME8fQb6XtZaCC0s0T4ownNOeZJhJBLB908jBIZupmabEyK386m9XEy
         dfEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620721; x=1798225521;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N1YJQClLXbdDjXqYRiCw/9dNbVvojkdFPI3Ohv2XkDg=;
        b=Szo0hNjie/1iObtlaXaPz6BLsQWxmNADZbnbKNed4DXE8+oDPIC00Cn4A9SGoND/EP
         v7s7BCL7nKZCDAR5YtTgNQ3i9PbWq7SLEKPZA1w2lfjjKjJPQHu0EqE5dgUxS74u2pZS
         pHDKFIh7MzUY+CNV5R9mO5qcnunu/0C3BuEJv7MEa+zUYRvCCAUJa4vyna7MI/YPVIsD
         i4Y8Udc/fNnRvf8B0hGNW/iMNgUDF4PsJboWZC0jOnNB1kUxh+yi9hcaObs3fufDJUPU
         gXbgENfx+yRhCxAlLD6hB9dbGZHWGZYECMKV4gZkK1UZO/7gNuUEfFkZTXdklzM6B9Bo
         +UjA==
X-Forwarded-Encrypted: i=1; AL+hErEgfacP16sgPuG2cuAcHmyQSHl2pME+fy/D/KXMsrOsWGqRrZ0cRHOMeFvgzH1Tf7PLQIsvn/tDhU8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHc+kV268Q6D8KSqfLyTSSMfhKzIO2Gnsrj3ehBTm/XkaiwnYLk
	jpy3VZHv14DTM0LEHzZVRRtqP6OnOwKK3F9AQ88dU7h50nwas3PHb4RETamjNsvJghZ6KAz0c2j
	QZ2VN
X-Gm-Gg: AZFdTZeIYhlpMFtZI0wD7EH9BLG+G0rqAH+PZcXPSatogA+7839jVp336zoRJxwqWqo
	5bUnZ0bEVSuscFNwMfLvvU9/65/VKGxXmyUKYnTdaCIeHJ0CD3cv8mjck434c4Q3qNTJWcnxhn9
	cKMXjLz6N8gdIobuB2f+Ihmgwqg4QJyMjXwuAw03jsaVaB6CV8U+4mUYdWvKVPUMiGPVytRZ6bN
	7A4ZApva7KYNT0T2w4H+VJOqB/G1CxNhbmeKiPO0NKYXehsYQ8siVhFAXgPAy++Xv3PhDe6SVkN
	3P0K23ILLSwSaxxhjxiww1JTRz0Ghg5byDJiNRJl3+TtYBm5r5BvwVpfEH6CQu4qBLSypIv6dsG
	SGzNPAGcWooTm+JGmsDesY28Cu3XHL6Fe5jcLVLcAHFD0VwRtTLmNirrMoiHB06VM0RINPnDXob
	lN0y6FRm8hRoZ5jUxtMDGC/PH7E6PUAYKwCIVm9EwUFV4H7u7IzEID0GcaYMdXIfuAmbECMtYa+
	8uGMeK6F325RDEqV7uj9yalwb7UKZ325VIB92JFOr7F4bh0phAjmgN/+I5ZVVKtH9IF9OPLurO8
	e4WktQfrS6dn2VfDAv/oj6UeZv+uSq0e5CtAjj/Z9QClj4jAcJu2AC+SSS3o/e3Z3+DjXPs1K5w
	n1TVY7HqtCe/qyUw=
X-Received: by 2002:a05:600c:8b09:b0:4a6:eca1:7d5c with SMTP id 5b1f17b1804b1-4bd9e0dc0cdmr115605015e9.32.1797620721026;
        Fri, 18 Dec 2026 11:05:21 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm50803475e9.0.2026.12.18.11.05.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:05:20 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Fri, 18 Dec 2026 20:05:07 +0100
Subject: [PATCH 1/9] clk: apply the range of pass-through clocks in
 clk_set_rate()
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
Message-Id: <20261218-clk-ccf-range-fixups-v1-1-3c515a04a7f4@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=9165; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=bbEN0oiac83Yxi/g8yOzBrrBmvUaC7FEa/bW+SVckDs=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmqza92a+ky8DH+vMrPcfiMjqheGcfz2t1Ft33uKj1I/
 Trjr+zujlIWBjEuBlkxRZYa7mrxd5JaX2ZN17kNM4eVCWQIAxenAEzkVhcjw/H2FZ2/nkitrdQI
 9jlz92Tzyvm/8k60Ksv3sRz5+0PtwEpGhqkKu35ly5wQjso4JfxTRfEtr+UKO9/2Ov/ZhvFqK56
 ycQEA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

A pass-through clock has no determine_rate() and propagates rate
requests to its parent. The framework expects such a clock to run at the
rate of its parent. Thus the rate range of the clock also applies to the
parent.

clk_round_rate() sends this range to the parent with
clk_core_forward_rate_req(). clk_calc_new_rates() sends only the rate.
As a result, clk_set_rate() can set a rate that is not in the range of
the pass-through clock. clk_round_rate() never returns such a rate.

Forward the rate request through pass-through clocks in clk_set_rate(),
as clk_round_rate() does. The first clock that can round the rate then
gets the accumulated range.

clk_set_rate() now returns -EINVAL if that clock cannot round to a rate
in this range.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c      |  53 ++++++++++++++++---------
 drivers/clk/clk_test.c | 105 +++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 140 insertions(+), 18 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 4f6396725057..4feffd45244c 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2325,14 +2325,18 @@ static void clk_calc_subtree(struct clk_core *core, unsigned long new_rate,
 }
 
 /*
- * calculate the new rates returning the topmost clock that has to be
- * changed.
+ * Calculate the new rates returning the topmost clock that has to be changed.
+ *
+ * The range of the request is the one of the clock, narrowed by the
+ * pass-through clocks the request came up through: they run at the rate of
+ * the clock, so their consumers constrain it as much as its own do.
  */
-static struct clk_core *clk_calc_new_rates(struct clk_core *core,
-					   unsigned long rate)
+static struct clk_core *clk_calc_new_rates_req(struct clk_core *core,
+					       struct clk_rate_request *req)
 {
 	struct clk_core *top = core;
 	struct clk_core *old_parent, *parent;
+	struct clk_rate_request parent_req;
 	unsigned long best_parent_rate = 0;
 	unsigned long new_rate;
 	unsigned long min_rate;
@@ -2349,25 +2353,23 @@ static struct clk_core *clk_calc_new_rates(struct clk_core *core,
 	if (parent)
 		best_parent_rate = parent->rate;
 
-	clk_core_get_boundaries(core, &min_rate, &max_rate);
+	/* determine_rate() is free to modify the request */
+	min_rate = req->min_rate;
+	max_rate = req->max_rate;
 
 	/* find the closest rate and parent clk/rate */
 	if (clk_core_can_round(core)) {
-		struct clk_rate_request req;
-
-		clk_core_init_rate_req(core, &req, rate);
+		trace_clk_rate_request_start(req);
 
-		trace_clk_rate_request_start(&req);
-
-		ret = clk_core_determine_round_nolock(core, &req);
+		ret = clk_core_determine_round_nolock(core, req);
 		if (ret < 0)
 			return NULL;
 
-		trace_clk_rate_request_done(&req);
+		trace_clk_rate_request_done(req);
 
-		best_parent_rate = req.best_parent_rate;
-		new_rate = req.rate;
-		parent = req.best_parent_hw ? req.best_parent_hw->core : NULL;
+		best_parent_rate = req->best_parent_rate;
+		new_rate = req->rate;
+		parent = req->best_parent_hw ? req->best_parent_hw->core : NULL;
 
 		if (new_rate < min_rate || new_rate > max_rate)
 			return NULL;
@@ -2377,7 +2379,9 @@ static struct clk_core *clk_calc_new_rates(struct clk_core *core,
 		return NULL;
 	} else {
 		/* pass-through clock with adjustable parent */
-		top = clk_calc_new_rates(parent, rate);
+		clk_core_forward_rate_req(core, req, parent, &parent_req,
+					  req->rate);
+		top = clk_calc_new_rates_req(parent, &parent_req);
 		new_rate = parent->new_rate;
 		goto out;
 	}
@@ -2401,8 +2405,10 @@ static struct clk_core *clk_calc_new_rates(struct clk_core *core,
 	}
 
 	if ((core->flags & CLK_SET_RATE_PARENT) && parent &&
-	    best_parent_rate != parent->rate)
-		top = clk_calc_new_rates(parent, best_parent_rate);
+	    best_parent_rate != parent->rate) {
+		clk_core_init_rate_req(parent, &parent_req, best_parent_rate);
+		top = clk_calc_new_rates_req(parent, &parent_req);
+	}
 
 out:
 	clk_calc_subtree(core, new_rate, parent, p_index);
@@ -2410,6 +2416,17 @@ static struct clk_core *clk_calc_new_rates(struct clk_core *core,
 	return top;
 }
 
+/* Calculate the new rates for a rate, within the range of the clock alone */
+static struct clk_core *clk_calc_new_rates(struct clk_core *core,
+					   unsigned long rate)
+{
+	struct clk_rate_request req;
+
+	clk_core_init_rate_req(core, &req, rate);
+
+	return clk_calc_new_rates_req(core, &req);
+}
+
 /*
  * Notify about rate changes in a subtree. Always walk down the whole tree
  * so that in case of an error we can walk down the whole tree again and
diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
index 0505ed357b20..69e0b38aa8f0 100644
--- a/drivers/clk/clk_test.c
+++ b/drivers/clk/clk_test.c
@@ -1443,6 +1443,110 @@ clk_orphan_two_level_root_last_test_suite = {
 	.test_cases = clk_orphan_two_level_root_last_test_cases,
 };
 
+static int clk_pass_through_test_init(struct kunit *test)
+{
+	struct clk_single_parent_two_lvl_ctx *ctx;
+	int ret;
+
+	ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
+	if (!ctx)
+		return -ENOMEM;
+	test->priv = ctx;
+
+	/* The root rounds, and accepts any rate it is asked for */
+	ctx->parent_parent_ctx.rate = DUMMY_CLOCK_INIT_RATE;
+	ctx->parent_parent_ctx.hw.init =
+		CLK_HW_INIT_NO_PARENT("root-parent", &clk_dummy_rate_ops, 0);
+	ret = clk_hw_register_kunit(test, NULL, &ctx->parent_parent_ctx.hw);
+	if (ret)
+		return ret;
+
+	/* No ops and CLK_SET_RATE_PARENT: both clocks below are pass-through */
+	ctx->parent_ctx.hw.init =
+		CLK_HW_INIT_HW("intermediate-parent",
+			       &ctx->parent_parent_ctx.hw,
+			       &empty_clk_ops, CLK_SET_RATE_PARENT);
+	ret = clk_hw_register_kunit(test, NULL, &ctx->parent_ctx.hw);
+	if (ret)
+		return ret;
+
+	ctx->hw.init = CLK_HW_INIT_HW("test-clk", &ctx->parent_ctx.hw,
+				      &empty_clk_ops, CLK_SET_RATE_PARENT);
+	return clk_hw_register_kunit(test, NULL, &ctx->hw);
+}
+
+/*
+ * Test that a rate asked of a pass-through clock beyond its range moves the
+ * root only as far as the range allows, which is also what rounding says.
+ */
+static void clk_pass_through_test_set_rate_range(struct kunit *test)
+{
+	struct clk_single_parent_two_lvl_ctx *ctx = test->priv;
+	struct clk *clk = clk_hw_get_clk_kunit(test, &ctx->parent_ctx.hw, NULL);
+	long rounded;
+	int ret;
+
+	/* Only the pass-through clock has a range, the root has none */
+	ret = clk_set_rate_range(clk, DUMMY_CLOCK_INIT_RATE, DUMMY_CLOCK_RATE_1);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* Rounding a rate above the range gives the top of the range */
+	rounded = clk_round_rate(clk, DUMMY_CLOCK_RATE_2);
+	KUNIT_ASSERT_EQ(test, rounded, DUMMY_CLOCK_RATE_1);
+
+	/* Setting that rate must give what rounding promised */
+	ret = clk_set_rate(clk, DUMMY_CLOCK_RATE_2);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	KUNIT_EXPECT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_RATE_1);
+}
+
+/*
+ * Test that the range of a pass-through clock is honoured when the rate is
+ * asked of another pass-through clock below it.
+ */
+static void clk_pass_through_test_set_rate_range_below(struct kunit *test)
+{
+	struct clk_single_parent_two_lvl_ctx *ctx = test->priv;
+	struct clk *parent = clk_hw_get_clk_kunit(test, &ctx->parent_ctx.hw, NULL);
+	struct clk *clk = clk_hw_get_clk_kunit(test, &ctx->hw, NULL);
+	int ret;
+
+	/* The range is on the middle clock, between the leaf and the root */
+	ret = clk_set_rate_range(parent, DUMMY_CLOCK_INIT_RATE,
+				 DUMMY_CLOCK_RATE_1);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/*
+	 * The leaf has no range of its own, and asks for a rate above the
+	 * parent range
+	 */
+	ret = clk_set_rate(clk, DUMMY_CLOCK_RATE_2);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* The chain runs at the rate of the root, capped by the middle clock */
+	KUNIT_EXPECT_EQ(test, clk_get_rate(parent), DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_RATE_1);
+}
+
+static struct kunit_case clk_pass_through_test_cases[] = {
+	KUNIT_CASE(clk_pass_through_test_set_rate_range),
+	KUNIT_CASE(clk_pass_through_test_set_rate_range_below),
+	{}
+};
+
+/*
+ * Test suite for the rate range of pass-through clocks.
+ *
+ * A pass-through clock sends each rate request to its parent. The root clock
+ * accepts all rates.
+ */
+static struct kunit_suite clk_pass_through_test_suite = {
+	.name = "clk-pass-through-test",
+	.init = clk_pass_through_test_init,
+	.test_cases = clk_pass_through_test_cases,
+};
+
 /*
  * Test that clk_set_rate_range won't return an error for a valid range
  * and that it will make sure the rate of the clock is within the
@@ -3889,6 +3993,7 @@ kunit_test_suites(
 	&clk_orphan_transparent_multiple_parent_mux_test_suite,
 	&clk_orphan_transparent_single_parent_test_suite,
 	&clk_orphan_two_level_root_last_test_suite,
+	&clk_pass_through_test_suite,
 	&clk_range_test_suite,
 	&clk_range_maximize_test_suite,
 	&clk_range_minimize_test_suite,

-- 
2.53.0

