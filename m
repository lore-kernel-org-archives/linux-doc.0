Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620728;
	b=132Wf3bZQw3tqNzgHCNmLrDB5e5c+9y5TiaXFeqirzWRlW1nnR9bcpjOFXrZvlsMQANI
	 khxCJ0tQTjvT1d2RTp1CttocD5iIs/v8BlwufMYPHCgAsdpdqgW0wfUjeQG6vjVEFEuRE
	 ACI99FDNlYOFXEVjjN0yLr4xmtUoAIDcj8DX4UXMj2Wel1zSNGqg4z8yV8stPAt1JY2cY
	 wwOGRMDzrMob8N9hxkQCVXuvLayCmSuOaU+dlQmua0A8h6zvanHAGsEpIMbxDn9pj7fB6
	 nrvCmZKO3QMNRwFGj89voKY+vFA9tSVirOR0Sq5jTCllzAmPF4JFk3xvCEe0gkVDhsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ffHpL/UP2GG5abwcoh3GdadGsfmMAcNmRDJAw5W6Lmo=;
	b=kPoy6xoivVmf7YpXjiwo/LYtLxrA0vVi9yAJM1oiEuy29KiADdeuu2psRqIi3gQCrbTQ
	 WrY+whIyiCcX/yCqYPVItKRExwtasuRJ2+GIWydaPUudmsVTMRMMXCRbzVxIzyay35zhm
	 jaE68FqIc5EQ3OL5zkCqbn6MjgejpmcmbpV0zFNO9ErosYTkMfaHSvsW0ykZi/NzcUEXG
	 N8z9BfiVpkUy/W0/ccqPdSJwuEGp0vo0+1rTLDl5ij7DVHFYpEQizLwPp/9cE0beLXKbx
	 M6CGeod2MgXz4sQ+/hrMjCLwv0SWbGNWVgWEU1EBdXGG2iwcGrIZEbs2h0X58+1YPZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MQNXsBzk;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6845606A69C
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6845606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MQNXsBzk
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so22587145e9.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:05:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797620726; x=1798225526; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ffHpL/UP2GG5abwcoh3GdadGsfmMAcNmRDJAw5W6Lmo=;
        b=MQNXsBzkMWWVP2JQ5CuHn9hVkEyYXBlI3wiZIDmU8vzuIqGNEHHFIIYaF5d1Hpz+v/
         n6QgTR9BE4UjMGxxlPfDkUkCqxFH6AGpbuRHo0CeyX078dvndRn1OxyRskdfl5CCD/Vd
         cGAMlpHNj6TjO4sWryPtSFqSb0wATJdajcTfVB7UCvVPwtDoQ1MVMP0Q+qknihipsopv
         ozRiAcdtc+TLJRC7O0T58M18Q7LCF1zBNb21m2JFVhKU/ep/VvhVw7gWbMuhi1rg+W9a
         aSOszi3KKNBBbfy15P3KDx87lXO5KAYr09Oe2B3BR0yKEY2kpy8xRR1pg3C+sMrqjROl
         miyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620726; x=1798225526;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ffHpL/UP2GG5abwcoh3GdadGsfmMAcNmRDJAw5W6Lmo=;
        b=dbrPUZkXnOF4Lo3q0C6FFkfMKlWh+nDcbKbuVxk5PGSnNHdAtiVZaOkyNJWeB29YDE
         t+VKUc/GCRW+oChSseDH01ctWgEnIlcI/C3IeZjOl4s1JD+33V57oY4GmfEEw2+bM7EE
         nlK2tzw5IKjUv29VnIS8ie4qmILj0/yh1wEys8ju6ZyCzu15hOOTq8NmRSO6OwtzCfmD
         pc4s3AhRU0IJtpM9ikJIKzPTrDa1uTnAi8zH6r3IXGVNcfHitzJtqZSkw6QsOHLGdt1w
         C2HNMNsmV+Bkdn3F4SzEkwEt2lX398ekEKubrNDcEeyTZhYmwUlNZvFqJZ5ZBS+cbYzp
         qOsQ==
X-Forwarded-Encrypted: i=1; AL+hErEM/Osbb+l7jnxk5rKFycsApWn4FV7/zrvTfxDdEk1vx/97ujuWZioIdRlzHJpiLMVFQrNHB2RTxEI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGVHGolG+q8DGM2GlhmqgyHGRVLy103JNMFjJfxQFXFvKqvbTB
	2twNOzaeCXW1M6q52vXa8CwouW3oR4vcCVtbK+Xw0ojUZJwqsdDHeQ2x+ZRuRK71Hg4=
X-Gm-Gg: AZFdTZdHBIFSJjFzLB5bsFa3tfuvMERy6gRGlSryOfDu7eW2cGxcgRO77Ka4tHvMZiO
	pkxt5VORQM03mb5J3lHvLwGiH/Zg+WD1pko3JaZUWQV5SlDaeBNiCSwtHFT4OL09Pq+uqr2a5aP
	C+ekxf6Tnph0/W9+L0xseAQFFm7jiWSXiIZ8+mEf6SNmU9UU2bTEpzI2xCK6xnRFuWhCtCEr9Kx
	7ifrxvUISlWFtW1GaVy2XIO9FwP3ONgudhF2228Zk11nGt5Q+EAey+tfW0tBP2AthTk7nLNa2ST
	XO0amPgn+nPX9lrLwb5L+HyZEWBHuswtJFZ10DQOSTyX1id9s9/IBSQeFhw8u6LbQ2G/YY5kGNu
	FRCelHHuUtHzv849FFQzpiKOiCrEQiMq/Aj+C43o6NXDy5owymHLTkJe8+JYICHRfnHiJtKnstc
	v9BVyUmtCVQhCRLpd7E+tdGhJ2RCjfchzjWagyVzFuDYKwt7MiwMmoa3fPsKCoOmdQRv/m27Z7e
	B7UAiNA1qeHEO3i725/U4gvr/IzILS+wwewqKt2GVrpgtV/x2i2InNWOpQ/213rkKuxJrxyWa8M
	s4aX9Nl1YczGmfh/o+g0n72Cy5+VK/U+8tiHv9m2IcRLux1QsXVDOXnh3vTOhQ1m6H1SIg==
X-Received: by 2002:a05:600c:848a:b0:4bd:98bf:d9b3 with SMTP id 5b1f17b1804b1-4bd9e0de1f4mr130433015e9.26.1797620726220;
        Fri, 18 Dec 2026 11:05:26 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm23333705f8f.4.2026.12.18.11.05.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:05:25 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Fri, 18 Dec 2026 20:05:11 +0100
Subject: [PATCH 5/9] clk: move the protection a clock carries when it is
 reparented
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
Message-Id: <20261218-clk-ccf-range-fixups-v1-5-3c515a04a7f4@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4382; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=GLfAZTb38Fl03kH0HBPXL6fISfuH/aol06PY7SXsDqE=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmqza/SeBjaJH6tlue23zy7t7Xu6ZmV68o9vu8OUgu5I
 PFVNHRTRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACYS/oGR4eg7ucSvc9RVyq74
 dCxf/zLdSOh6qdDbmVff/r6jG7WhNpGR4contg1TAuo0GArStZ0+HSttmt98Z89hY95NnXyLAkV
 +cgEA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

The protection of a clock also applies to all the clocks above it.
clk_hw_reparent() and orphan adoption can move a protected clock. When
this occurs, the protection stays on the old parents and the new parents
do not get it:

- The new parent can change its rate while the clock is protected.
- The old parents stay locked.
- When the clock releases the protection, the framework gives the
  warning "already unprotected" for the new parent, or removes a
  protection that another clock has on it.

clk_set_parent() and clk_set_rate() do not move a protected clock.

Move the protection in clk_reparent(): take it on the new parent and
release it on the old parent.

Fixes: e55a839a7a1c ("clk: add clock protection mechanism to clk core")
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c      |  6 ++++++
 drivers/clk/clk_test.c | 58 ++++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 64 insertions(+)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 816a1d4dac6f..e33f99c29f9b 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2140,6 +2140,12 @@ static void clk_reparent(struct clk_core *core, struct clk_core *new_parent)
 {
 	bool was_orphan = core->orphan;
 
+	/* The protection on the clock moves with it to the new parent */
+	if (clk_core_rate_is_protected(core)) {
+		clk_core_rate_protect(new_parent);
+		clk_core_rate_unprotect(core->parent);
+	}
+
 	hlist_del(&core->child_node);
 
 	if (new_parent) {
diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
index 26fe5ab4a876..d31ab87a5147 100644
--- a/drivers/clk/clk_test.c
+++ b/drivers/clk/clk_test.c
@@ -1613,6 +1613,63 @@ static struct kunit_suite clk_pass_through_test_suite = {
 	.test_cases = clk_pass_through_test_cases,
 };
 
+/*
+ * Test that the protection of an orphan follows it to the parent it finds:
+ * once registered, that parent cannot change rate, and releasing the
+ * protection releases it on the parent too.
+ */
+static void clk_protect_reparent_test_orphan_adopted(struct kunit *test)
+{
+	struct clk_single_parent_ctx *ctx;
+	struct clk *clk, *parent;
+	int ret;
+
+	ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ctx);
+
+	/* The clock is an orphan: its parent is not registered */
+	ctx->hw.init = CLK_HW_INIT("test-clk", "parent-clk", &empty_clk_ops, 0);
+	ret = clk_hw_register_kunit(test, NULL, &ctx->hw);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* Protect the rate of the orphan */
+	clk = clk_hw_get_clk_kunit(test, &ctx->hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, clk);
+	ret = clk_rate_exclusive_get(clk);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* Register the parent. The orphan moves below it. */
+	ctx->parent_ctx.rate = DUMMY_CLOCK_RATE_1;
+	ctx->parent_ctx.hw.init =
+		CLK_HW_INIT_NO_PARENT("parent-clk", &clk_dummy_rate_ops, 0);
+	ret = clk_hw_register_kunit(test, NULL, &ctx->parent_ctx.hw);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* The protection applies to the parent: its rate cannot change */
+	parent = clk_hw_get_clk_kunit(test, &ctx->parent_ctx.hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+	KUNIT_EXPECT_EQ(test, clk_set_rate(parent, DUMMY_CLOCK_RATE_2), -EBUSY);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(parent), DUMMY_CLOCK_RATE_1);
+
+	/* Without the protection, the rate of the parent can change */
+	clk_rate_exclusive_put(clk);
+
+	KUNIT_EXPECT_EQ(test, clk_set_rate(parent, DUMMY_CLOCK_RATE_2), 0);
+}
+
+static struct kunit_case clk_protect_reparent_test_cases[] = {
+	KUNIT_CASE(clk_protect_reparent_test_orphan_adopted),
+	{}
+};
+
+/*
+ * Test suite for the protection of a clock moving to another parent.
+ */
+static struct kunit_suite clk_protect_reparent_test_suite = {
+	.name = "clk-protect-reparent-test",
+	.test_cases = clk_protect_reparent_test_cases,
+};
+
 /*
  * Test that clk_set_rate_range won't return an error for a valid range
  * and that it will make sure the rate of the clock is within the
@@ -4120,6 +4177,7 @@ kunit_test_suites(
 	&clk_orphan_transparent_single_parent_test_suite,
 	&clk_orphan_two_level_root_last_test_suite,
 	&clk_pass_through_test_suite,
+	&clk_protect_reparent_test_suite,
 	&clk_range_test_suite,
 	&clk_range_maximize_test_suite,
 	&clk_range_minimize_test_suite,

-- 
2.53.0

