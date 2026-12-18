Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620727;
	b=xoUzOt0hjGmNpmxpA5JCtQn5rdtm7XdCEfaBnXZ5YTfzmb5+15+OU9EPha2DDpa0uBYd
	 O+oe2Hq5eIamMWuZAU3ps41QGJTMTaz7BNh4asw/lDAhqKwnVWLv457u3/IsPNkcGV5tj
	 cvXlj56JgtIq+1ogQVjrvF96yxVO/pt4hktsqmCM7KBRnk+pVTwlAN+0yGSgoAN8G/aie
	 R2yiNfsZ/87ar3iuEhMihu2RDyCGqoKTor7k3Ed09U86UCyg5V6+Q031NswCUWSnFfIZ3
	 /aYZyYKo7RY+TtZbf36hRMBNT9k7uPizbrAZmzzM/pN51cXceySLcn37IUdxLhzJjNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=uYxXPRfyoe9HTMaOeeTs8QqbxOcgpJa1ttFaFMM0L6E=;
	b=tBYWNgeFqHDXaFaqvOwGt9EZhJ27tHRzLltYXlqV191MKsEszlNuMIWxPr3RLwWEJQxF
	 HNDcDUaOEgp9pksZqtKPF9rd0LTVxejewnuCchzQd/hz3pJvsSMrFXOkYJkOlAgqLJxdF
	 2vHOl+DlMI7nAMQw3Aabp0eemk9JWzJh+6FklVNfpxwJOHOLMCuBtGXn3cJHKyC8+ffDg
	 di6h+L9Im3hgjyK394eTkPb7NByJeCeSYZNkhlc/cUV+P5CQMVEASOO0M4fJvVf2+gbLm
	 GXjdb3Z6y4/MzMWrabJ5c94alDoE25nSAXmek335klUcoLbh48FG+8JQ6vWq+jVMOcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=C7Hqxi5V;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E3D3606A693
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 19:05:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E3D3606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=C7Hqxi5V
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so18212875e9.0
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 11:05:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797620725; x=1798225525; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uYxXPRfyoe9HTMaOeeTs8QqbxOcgpJa1ttFaFMM0L6E=;
        b=C7Hqxi5VYl32JQNDgB6XZrxs27KCBPEX/uUQ+0gFDZCxnNVZ6aEDLK1zIMu6NDj4rZ
         aQpvgsQNn9wbDO+/TOri0NMH0E2w2vvHgw5vjpHRmExOOzDIA8Y/DL8WjMGGSGMxmr6T
         eupOY2mh2fLsDnMTN2ACvdk1TVftNB4cyu7q8N0mSV9RQQtUJujXsBkzmg0GskozcW+m
         Tz8Y2mpAQSNdJElT3RMfQR6BCt46/WyUTFpDqm8X2UklDHy0JgG2MpVMJ5Pacxfo6s+O
         BH5iyt+YX2kBupWZawwxyJ56Jz0qhRd+kQjfKbp5sMlg3dMcbuY7mdCVNdWerpLGJvnG
         sR6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620725; x=1798225525;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uYxXPRfyoe9HTMaOeeTs8QqbxOcgpJa1ttFaFMM0L6E=;
        b=nTzbGt2KrlikJAw4K1fY1GktglE7CLEvg7Pesu/m54m4Ea0wHxouRf6hONR8Sf+5yO
         +Co4qkUxN36FEgKuMVXfCbHaDmJjNJqqrBlcmh9c7CmaCDdR53S6TEGLMEUE7bMpw834
         jUEI/oDaLUH2J/l1ZtzBkp3ANovRryBVXr3wA5H5ngTAI8zIaJU3ud+usKIoHkdNwazy
         Liy58xzRjagSoUt9W9VYl2/JVmhKmz1JhdqQ/JHuWylgCQ0QUhdW9j4MMvmEtL5DRzj2
         PNGlT82hHPdxQ2l9Gwkw1SXDOFEmxRQlmO8lejUhHB5KuLFNnh/kKJ0p0sIhF3eNKGcB
         J3+g==
X-Forwarded-Encrypted: i=1; AL+hErGCkiiE4v7JAEOSlGf50yFDroiHPc9boSFewwE5YStGU6klVPJU0UlKJ5DDFf1m8AhScXpnxFuCQRo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGHwn6NbIPcMOpaLWo0yv80vnI7MGaAu9yTtY+3aEyC4QGdA1I
	UiYqXQBIKvR/Jh+y2KphplMfpHzejTIwzPz5Om0JjLNIYRv2VOLinG8Evwfd25gnT/g=
X-Gm-Gg: AZFdTZeCwiVa9VlxyFWyz2xcpgUu04Ya854aXvUfR03aiF/427kEphBm6hqi/GkvPLe
	cRxcE5oOgm+ukJmUaMgZbmR0oYw7ZzpSxHGLGXZM/tv6V8G5SEWo82zj+njXLmFEstymkfcuWtt
	ZoCN/hL3ht30DLeBFpad/CXlFpCrWDHOQSsYB0joN4J1kx9GugKo2kVDuCY1YJCaA5SLhvdkaKW
	yB0dvGrBEbfnvfa4Pcl3n08phl0MB0kLdYSBcrxK+b4t2YQtAN1Hw37ydL/2zBSmiZLRXBVVa2R
	A2eXDQnYMEX+/H2EUJgsPfSTX36ZOti9XdSlph75xWiV3hAy62IkohYdPHhE2Ib1Ebw7tgwGmlT
	6fAeHmcD45AgCLQaC7yShVIoknxWw5QXCrKJrM+qMBWF+pabJPs2R7Pa+os6ItA5IkZou1Sz41n
	LAjx8QF0bMc3xaBxhGFTtAKyhMDfrIMg31+jaP/hF3Z3w75+H/xIuQpSK/hte4iyFiqKxoA0W8J
	lQbgg/axAZcKMw+CyEJiSj/Ivi5Axp6SmkZGjMgTlacoloY6KU1YAHP9ZbMx4tmdEc5Zlg3rx3F
	a+s0f57qcl2nlagj3WfXXRRgV9VAfzEpT4kHMZuQC4Tn8ZhGpTtJErG0R77QhyN0IBSkOQ==
X-Received: by 2002:a05:600c:3f1a:b0:4bd:a1a5:451e with SMTP id 5b1f17b1804b1-4bda1a54939mr95661455e9.0.1797620724948;
        Fri, 18 Dec 2026 11:05:24 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm15298925e9.5.2026.12.18.11.05.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:05:24 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Fri, 18 Dec 2026 20:05:10 +0100
Subject: [PATCH 4/9] clk: report a refused parent switch from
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
Message-Id: <20261218-clk-ccf-range-fixups-v1-4-3c515a04a7f4@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8808; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=BEpJhxYmRVvQWr7gSHVSTYYtLuYzsusUJRJmQYfCfDk=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmqza/iZB9vebFMgt0kL+VYbqf6eznZCen/GLv+OIi7H
 F+il87fUcrCIMbFICumyFLDXS3+TlLry6zpOrdh5rAygQxh4OIUgIl0ajH8zza4I9zC7PLiffgX
 29s3a19vNZt6/ud8/oAHSbvSFqatNmP4X8RRHDbzAP+14Dir8OdK4RdmHGq+MttzA3dIkNmFb2L
 zOQE=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

The hardware can refuse a parent switch during a rate change. In this
case, clk_change_rate() continues as if the clock has the new parent,
and clk_set_rate() returns 0. A failure of clk_pm_runtime_get() is also
silent. In the two cases, the notifiers that got PRE_RATE_CHANGE get
POST_RATE_CHANGE for a change that did not occur, or get no other event.

Return the first error from clk_change_rate(). The clock that cannot
change and the clocks below it get ABORT_RATE_CHANGE. The remaining part
of the plan is still applied, and the rates are then recalculated.

The parent that CLK_OPS_PARENT_ENABLE enables is now released before the
clock is gated again. This has no effect on the hardware, because an
enabled clock keeps its parent enabled.

Fixes: 71472c0c06cf ("clk: add support for clock reparent on set_rate")
Fixes: 9a34b45397e5 ("clk: Add support for runtime PM")
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c      | 109 +++++++++++++++++++++++++++++++++++--------------
 drivers/clk/clk_test.c |  36 ++++++++++++++++
 2 files changed, 115 insertions(+), 30 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 16ca51eae750..816a1d4dac6f 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2477,18 +2477,57 @@ static struct clk_core *clk_propagate_rate_change(struct clk_core *core,
 	return fail_clk;
 }
 
+/* Program the new parent and the new rate of one clock */
+static int __clk_change_rate(struct clk_core *core, struct clk_core *parent,
+			     unsigned long best_parent_rate)
+{
+	bool skip_set_rate = false;
+	int ret;
+
+	if (core->new_parent && core->new_parent != core->parent) {
+		ret = __clk_set_parent(core, core->new_parent,
+				       core->new_parent_index, true);
+		if (ret)
+			return ret;
+
+		if (core->ops->set_rate_and_parent)
+			skip_set_rate = true;
+	}
+
+	if (core->flags & CLK_OPS_PARENT_ENABLE)
+		clk_core_prepare_enable(parent);
+
+	trace_clk_set_rate(core, core->new_rate);
+
+	if (!skip_set_rate && core->ops->set_rate)
+		core->ops->set_rate(core->hw, core->new_rate, best_parent_rate);
+
+	trace_clk_set_rate_complete(core, core->new_rate);
+
+	core->rate = clk_recalc(core, best_parent_rate);
+
+	if (core->flags & CLK_OPS_PARENT_ENABLE)
+		clk_core_disable_unprepare(parent);
+
+	return 0;
+}
+
 /*
- * walk down a subtree and set the new rates notifying the rate
- * change on the way
+ * Walk down a subtree and set the new rates, notifying the rate change on the
+ * way.
+ *
+ * A clock that cannot be changed stays as it is, and it and the clocks below
+ * it are told the change is aborted. The rest of the subtree is still
+ * programmed. The first error met is returned.
  */
-static void clk_change_rate(struct clk_core *core)
+static int clk_change_rate(struct clk_core *core)
 {
 	struct clk_core *child;
 	struct hlist_node *tmp;
 	unsigned long old_rate;
 	unsigned long best_parent_rate = 0;
-	bool skip_set_rate = false;
 	struct clk_core *parent = NULL;
+	int ret, err;
 
 	old_rate = core->rate;
 
@@ -2500,40 +2539,26 @@ static void clk_change_rate(struct clk_core *core)
 		best_parent_rate = core->parent->rate;
 	}
 
-	if (clk_pm_runtime_get(core))
-		return;
+	ret = clk_pm_runtime_get(core);
+	if (ret)
+		goto abort;
 
 	if (core->flags & CLK_SET_RATE_UNGATE) {
 		clk_core_prepare(core);
 		clk_core_enable_lock(core);
 	}
 
-	if (core->new_parent && core->new_parent != core->parent) {
-		__clk_set_parent(core, core->new_parent, core->new_parent_index,
-				 true);
-		if (core->ops->set_rate_and_parent)
-			skip_set_rate = true;
-	}
-
-	if (core->flags & CLK_OPS_PARENT_ENABLE)
-		clk_core_prepare_enable(parent);
-
-	trace_clk_set_rate(core, core->new_rate);
-
-	if (!skip_set_rate && core->ops->set_rate)
-		core->ops->set_rate(core->hw, core->new_rate, best_parent_rate);
-
-	trace_clk_set_rate_complete(core, core->new_rate);
-
-	core->rate = clk_recalc(core, best_parent_rate);
+	ret = __clk_change_rate(core, parent, best_parent_rate);
 
 	if (core->flags & CLK_SET_RATE_UNGATE) {
 		clk_core_disable_lock(core);
 		clk_core_unprepare(core);
 	}
 
-	if (core->flags & CLK_OPS_PARENT_ENABLE)
-		clk_core_disable_unprepare(parent);
+	if (ret) {
+		clk_pm_runtime_put(core);
+		goto abort;
+	}
 
 	if (core->notifier_count && old_rate != core->rate)
 		__clk_notify(core, POST_RATE_CHANGE, old_rate, core->rate);
@@ -2549,14 +2574,27 @@ static void clk_change_rate(struct clk_core *core)
 		/* Skip children who will be reparented to another clock */
 		if (child->new_parent && child->new_parent != core)
 			continue;
-		clk_change_rate(child);
+
+		err = clk_change_rate(child);
+		if (!ret)
+			ret = err;
 	}
 
 	/* handle the new child who might not be in core->children yet */
-	if (core->new_child)
-		clk_change_rate(core->new_child);
+	if (core->new_child) {
+		err = clk_change_rate(core->new_child);
+		if (!ret)
+			ret = err;
+	}
 
 	clk_pm_runtime_put(core);
+
+	return ret;
+
+abort:
+	clk_propagate_rate_change(core, ABORT_RATE_CHANGE);
+
+	return ret;
 }
 
 static unsigned long clk_core_req_round_rate_nolock(struct clk_core *core,
@@ -2629,7 +2667,14 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 	}
 
 	/* change the rates */
-	clk_change_rate(top);
+	ret = clk_change_rate(top);
+
+	/*
+	 * A clock that refused to move sits below a parent this change may
+	 * have reprogrammed, so its rate is not the one cached anymore.
+	 */
+	if (ret)
+		__clk_recalc_rates(top, false, 0);
 
 err:
 	clk_pm_runtime_put(core);
@@ -2670,6 +2715,10 @@ static int clk_core_request_rate_nolock(struct clk_core *core,
  * Rate changes are accomplished via tree traversal that also recalculates the
  * rates for the clocks and fires off POST_RATE_CHANGE notifiers.
  *
+ * When the hardware refuses part of a rate change, the clocks it refused it
+ * for keep their parent and an error is returned, but the rest of the change
+ * is still applied: clk's parents and siblings may run at a new rate.
+ *
  * Returns 0 on success, -EERROR otherwise.
  */
 int clk_set_rate(struct clk *clk, unsigned long rate)
diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
index 2f0a4b288264..26fe5ab4a876 100644
--- a/drivers/clk/clk_test.c
+++ b/drivers/clk/clk_test.c
@@ -156,6 +156,7 @@ struct clk_multiple_parent_ctx {
 	struct clk_dummy_context parents_ctx[2];
 	struct clk_hw hw;
 	u8 current_parent;
+	bool refuse_set_parent;
 };
 
 static int clk_multiple_parents_mux_set_parent(struct clk_hw *hw, u8 index)
@@ -166,6 +167,9 @@ static int clk_multiple_parents_mux_set_parent(struct clk_hw *hw, u8 index)
 	if (index >= clk_hw_get_num_parents(hw))
 		return -EINVAL;
 
+	if (ctx->refuse_set_parent)
+		return -EIO;
+
 	ctx->current_parent = index;
 
 	return 0;
@@ -2558,6 +2562,7 @@ struct clk_mux_notifier_ctx {
 	struct notifier_block clk_nb;
 	struct clk_mux_notifier_rate_change pre_rate_change;
 	struct clk_mux_notifier_rate_change post_rate_change;
+	bool rate_change_aborted;
 };
 
 #define NOTIFIER_TIMEOUT_MS 100
@@ -2584,6 +2589,9 @@ static int clk_mux_notifier_callback(struct notifier_block *nb,
 		wake_up_interruptible(&ctx->post_rate_change.wq);
 	}
 
+	if (action & ABORT_RATE_CHANGE)
+		ctx->rate_change_aborted = true;
+
 	return 0;
 }
 
@@ -2682,8 +2690,36 @@ static void clk_mux_notifier_set_parent_test(struct kunit *test)
 	clk_put(clk);
 }
 
+/*
+ * Test that clk_set_rate() reports a parent switch that the hardware refuses.
+ * The mux stays on its parent, and the notifier gets ABORT_RATE_CHANGE and no
+ * POST_RATE_CHANGE.
+ */
+static void clk_mux_notifier_set_rate_refused_test(struct kunit *test)
+{
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+	struct clk_hw *hw = &ctx->mux_ctx.hw;
+	int ret;
+
+	/* The mux must move to get this rate, but the hardware refuses */
+	ctx->mux_ctx.refuse_set_parent = true;
+	ret = clk_set_rate(ctx->clk, DUMMY_CLOCK_RATE_2);
+	KUNIT_EXPECT_EQ(test, ret, -EIO);
+
+	/* The framework and the hardware still have the first parent */
+	KUNIT_EXPECT_PTR_EQ(test, clk_hw_get_parent(hw),
+			    &ctx->mux_ctx.parents_ctx[0].hw);
+	KUNIT_EXPECT_EQ(test, ctx->mux_ctx.current_parent, 0);
+
+	/* The notifier gets the abort and no POST_RATE_CHANGE */
+	KUNIT_EXPECT_TRUE(test, ctx->pre_rate_change.done);
+	KUNIT_EXPECT_TRUE(test, ctx->rate_change_aborted);
+	KUNIT_EXPECT_FALSE(test, ctx->post_rate_change.done);
+}
+
 static struct kunit_case clk_mux_notifier_test_cases[] = {
 	KUNIT_CASE(clk_mux_notifier_set_parent_test),
+	KUNIT_CASE(clk_mux_notifier_set_rate_refused_test),
 	{}
 };
 

-- 
2.53.0

