Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669864;
	b=mfBVUb2znK7gQpYGFfUMdzlZbvoSjP/T77Aq0xabIr5hNyL7JNbdckWiH+oe/WwElSQ5
	 HUcBe/HbY2h0apMMFNFvm9fp/TmIYbs6x4fGL4FrK1DQJQE/TX9CMElG98W7DBdtOxevE
	 5Bx6qZ7pms/6XbQJNqAyNEAaByXDPaE9y0z/CcbBXwMTXG4zzUAWaNJE2D1AQc+8qrV1r
	 HLs6aP3ef+zuuZA1pPH9DYscm/oVmrePln4E4s3/c/B7n/AmnvdYXYOunJaaFW6aJJdIl
	 ySURqC5ukr4Pm8r6uiNN9fch8qcv8pT2Ly9gs+DQDJkfZ8FZg2BcqdP8rClf/NJutWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=udayHuNaZfkbSunAKT9fQ2PiwqMtDW06/o0u4taPlj0=;
	b=umgYHwwXNbngbInhQX77j/TOGp3GaYIAfR2lIr0FZmQoaYWryCbJeXqR7CQnXmtNjSjP
	 VNo7g9g9e4W8UMzrUyZ6Ku9dl8sf/D9F1j1M6iucdIvAF3e4WFw9gZ/KwrmYgPAs72D81
	 MxXh4vqTF9onMz0skBgBBWVcKDi0cLIpatxc/6iA5PBuhPnxoXXym1URYynT311NShHrN
	 PYYLqwIHJeHjWKRBvpq6XH9C2S/OI9hgTMEk+JFXJ4Z+O0k0j21eNP20tRWPG1K7cVbX2
	 eITvlLCJgKzPcCrnpc68+UcGJYWidPUaaBm1XLSfRNx5j+sWC824JBr0ZVc+bCCph+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=O7togGtS;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4921460A2609
	for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 22:31:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4921460A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=O7togGtS
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bf48982fa0so512485e9.0
        for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 14:31:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669863; x=1799274663; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=udayHuNaZfkbSunAKT9fQ2PiwqMtDW06/o0u4taPlj0=;
        b=O7togGtSXwhDlI2if44ka+nOv/BoY8FnOdxhKIjX3SMc2N4bUh59WpnVspCT8+rcDK
         VYJGSepz94zQJt/isttBmVEvQ1+0XzurHNfXIU7GuqGbTQXYXqhdHopET6YNjADtrGzA
         aIvAxqNK2Mg2qvSGWZFwNDM5U6BIDqJuRPx4yAONU14M4EV3Qvkm5N2OrQck4MpJ1CeG
         xloE08lExAVobrsxbI8kba0KRNyOS7ZVOL8ohra+FBR70pKM+4ctN1+4ZpYmNjLDn3tU
         hJrmdRJXjAs2JailHTuWjuiIGA9JUtmmxCHGOtmCokOj7xzAYZNT5U42+MsbHFXTe3vm
         ze9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669863; x=1799274663;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=udayHuNaZfkbSunAKT9fQ2PiwqMtDW06/o0u4taPlj0=;
        b=luwjgJymvu7X0hxI0U8JoHXfSX/mGPVTqXdFconpPyCFU8kaY6DaP+/G2Wiiy8De1Y
         wQdKzejjG79/NjAYNAGUU35tiN6gPaT6zKZZcN6L5vm0uFYAUoHpyMfe0IITof1XR76O
         2MykosU8o++ZY2OoZkF0J6cj145aDr9NSOZfO0mZrh64u0xppqT1lGQo17VVdXH/0uqr
         6jhtyLh7pkL8lkrXOPBBb1U0RTa9AqHsApI78nXnfnZFLdMNc6ee8E2mvHd1csg0eX+O
         AW0SbYEnjMkmE8EblKFVRF+vzSqwBeM56vfj3adOI7gT2vECKEi0A1vV5ZuBVuxq2FBd
         brBQ==
X-Forwarded-Encrypted: i=1; AL+hErGpby6R/wmOEILybjM3idhF1Ttxa8glRPxnGSHLhObQHKQUe/G5Mf+1WUmJ9BROsxFnn1jnMFVBz30=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfb1W+GJBDnEWf0zT9wsF9YZUUX79oyc6kq6VYcwjU7hhyFhWS
	6UoiZK56Ex2lV0kJAiWqEjDsEQmk2gNB3uYz+0xoy8td6zRYgLd4KuRsQ3V4eXsGwAs=
X-Gm-Gg: AZFdTZfJ0GW7wzHJedcG5xJQez34h8rSos6Pf3Q61+toX+Fr2+mg8FRjTR4Sv8hbSQH
	/p2IpqKa954EbiHAjXHKA9k4C1GaJslLx0wH9YZbLexjRSJfJb6B7PJSSUdZD5bJ31MCdnZEvDU
	g30OgBNBClykk53Tr2WnuJHxch8lkJ6i8Nqhu6dIuxA0y4CsLHpAeiakXaFWcR/iUUM+9fvZjOF
	A/DcTwn72QpPhSYBsV0x4R/+JmOa2xCHt6f9kySyfWlqIURNa1JkGq+ndRM/WCHprvg3arxikrH
	niZj+XlKDVub+Ng8o4CoVikjSoualaUhwGw3+peZoBw3mp6MrlU5CrEea9CWwaDZ6MBoMwkU3/w
	7oA6b/OxaiwZIajjcrI4NfxdaAeTsEMFpoZ9O8jm9xl8HgAWipn/wn/J9A7xfmC1XmZsR2ufaqH
	IC5eSOjMH6mkujcP465eiDFfUUBgfh8RPdi+J63xFV9884ucmwnt5+GN8r5qQ+WnpYn2xPo/z+V
	tpeUR7ewTRq3yuOn8GbwAqNlRqVjlFuxO0JPH6MKISBokn7INjK7bCiCwaymRk0yuDXc3LTFrfp
	5UZt4PRlGViFp4xunXi65F3ncJIiuqCAbll4BZ9tE/8fWoQuI0Oqdcy1B8+cssdqDvBOVA==
X-Received: by 2002:a05:600c:620b:b0:4bd:828c:22f3 with SMTP id 5b1f17b1804b1-4bdcf8b0938mr441098455e9.22.1798669862565;
        Wed, 30 Dec 2026 14:31:02 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm902187735e9.5.2026.12.30.14.31.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:02 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:41 +0100
Subject: [PATCH v2 06/15] clk: only record the rate requests of the
 consumers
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
Message-Id: <20261230-clk-ccf-range-fixups-v2-6-bfa55375deb0@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7933; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=s6f64XMwWlzevmehA22bapJototrs0JwqnjnikTwwv4=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbZLbj9xSzjZda8O6/ujixrpDp1ziW+f9NhWqXOPOt
 txWvq6+o5SFQYyLQVZMkaWGu1r8naTWl1nTdW7DzGFlAhnCwMUpABO55sbIsGC+yX+dmWsOfJvx
 KOxkpNK6OatYV1UZl7x6Lzfl/3GLqxcZGW5vEazpnj5TaJcu29mWBPOn/LpLD4QEBDvNvP5/w8S
 yKzwA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

req_rate must be the last rate that a consumer requested. Currently, this
is not always true:

- clk_set_rate_range() records the clamped rate as a request. When the
  range becomes wider again, the clock does not return to the rate that
  the consumer requested.
- clk_set_rate() returns early if the clock already runs at the
  requested rate. It does not record the request, and an older request
  stays in place.

Do not record the request if another consumer protects the clock. The
request can only succeed because the clock already runs at the rounded
rate, and it must not move the clock when the protecting consumer changes
its range.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c      |  23 +++++++++--
 drivers/clk/clk_test.c | 106 +++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 125 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 9438e22f9c70..dd86e078c12e 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2643,13 +2643,28 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 	/* change the rates */
 	clk_change_rate(top);
 
-	core->req_rate = req_rate;
 err:
 	clk_pm_runtime_put(core);
 
 	return ret;
 }
 
+/*
+ * Set the rate a consumer asks for, and remember it. A request that another
+ * consumer's protection keeps from being applied is not remembered.
+ */
+static int clk_core_request_rate_nolock(struct clk_core *core,
+					unsigned long req_rate)
+{
+	int ret;
+
+	ret = clk_core_set_rate_nolock(core, req_rate);
+	if (!ret && !clk_core_rate_is_protected(core))
+		core->req_rate = req_rate;
+
+	return ret;
+}
+
 /**
  * clk_set_rate - specify a new rate for clk
  * @clk: the clk whose rate is being changed
@@ -2685,7 +2700,7 @@ int clk_set_rate(struct clk *clk, unsigned long rate)
 	if (clk->exclusive_count)
 		clk_core_rate_unprotect(clk->core);
 
-	ret = clk_core_set_rate_nolock(clk->core, rate);
+	ret = clk_core_request_rate_nolock(clk->core, rate);
 
 	if (clk->exclusive_count)
 		clk_core_rate_protect(clk->core);
@@ -2731,7 +2746,7 @@ int clk_set_rate_exclusive(struct clk *clk, unsigned long rate)
 	 * so before the consumer code path protect the clock provider
 	 */
 
-	ret = clk_core_set_rate_nolock(clk->core, rate);
+	ret = clk_core_request_rate_nolock(clk->core, rate);
 	if (!ret) {
 		clk_core_rate_protect(clk->core);
 		clk->exclusive_count++;
@@ -3572,7 +3587,7 @@ static int clk_rate_set(void *data, u64 val)
 	int ret;
 
 	clk_prepare_lock();
-	ret = clk_core_set_rate_nolock(core, val);
+	ret = clk_core_request_rate_nolock(core, val);
 	clk_prepare_unlock();
 
 	return ret;
diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
index fb474142599b..428694a9868b 100644
--- a/drivers/clk/clk_test.c
+++ b/drivers/clk/clk_test.c
@@ -1231,12 +1231,50 @@ clk_test_single_parent_mux_set_range_no_request(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_RATE_2);
 }
 
+/*
+ * Test that a rate request is not ignored if the clock already runs at the
+ * requested rate.
+ */
+static void
+clk_test_single_parent_mux_set_range_request_current_rate(struct kunit *test)
+{
+	struct clk_single_parent_ctx *ctx = test->priv;
+	struct clk *clk = clk_hw_get_clk_kunit(test, &ctx->hw, NULL);
+	struct clk *parent = clk_hw_get_clk_kunit(test, &ctx->parent_ctx.hw,
+						  NULL);
+	int ret;
+
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, clk);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+
+	/* First request */
+	ret = clk_set_rate(clk, DUMMY_CLOCK_RATE_1);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* The parent moves the clock away from the requested rate */
+	ret = clk_set_rate(parent, DUMMY_CLOCK_RATE_2);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_ASSERT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_RATE_2);
+
+	/* Second request, for the rate that the clock already has */
+	ret = clk_set_rate(clk, DUMMY_CLOCK_RATE_2);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* Both requests are in the new range */
+	ret = clk_set_rate_range(clk, DUMMY_CLOCK_INIT_RATE, ULONG_MAX);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* The clock must have the rate of the second request */
+	KUNIT_EXPECT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_RATE_2);
+}
+
 static struct kunit_case clk_single_parent_mux_test_cases[] = {
 	KUNIT_CASE(clk_test_single_parent_mux_get_parent),
 	KUNIT_CASE(clk_test_single_parent_mux_has_parent),
 	KUNIT_CASE(clk_test_single_parent_mux_set_range_disjoint_child_last),
 	KUNIT_CASE(clk_test_single_parent_mux_set_range_disjoint_parent_last),
 	KUNIT_CASE(clk_test_single_parent_mux_set_range_no_request),
+	KUNIT_CASE(clk_test_single_parent_mux_set_range_request_current_rate),
 	KUNIT_CASE(clk_test_single_parent_mux_set_range_round_rate_child_smaller),
 	KUNIT_CASE(clk_test_single_parent_mux_set_range_round_rate_parent_only),
 	KUNIT_CASE(clk_test_single_parent_mux_set_range_round_rate_parent_smaller),
@@ -1889,6 +1927,72 @@ static void clk_range_test_set_range_get_rate_lowered(struct kunit *test)
 	clk_put(clk);
 }
 
+/*
+ * Test that bringing a clock inside a new range is not taken as a request, so
+ * that widening the range again gives the clock back the rate asked of it.
+ */
+static void clk_range_test_set_range_keeps_request(struct kunit *test)
+{
+	struct clk_dummy_context *ctx = test->priv;
+	struct clk *clk = clk_hw_get_clk(&ctx->hw, NULL);
+	int ret;
+
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, clk);
+
+	/* The consumer requests a rate */
+	ret = clk_set_rate(clk, DUMMY_CLOCK_RATE_1);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* The new minimum is above the request. The clock moves up to it. */
+	ret = clk_set_rate_range(clk, DUMMY_CLOCK_RATE_2, ULONG_MAX);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_ASSERT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_RATE_2);
+
+	/* The request is in the range again */
+	ret = clk_set_rate_range(clk, 0, ULONG_MAX);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* The clock must return to the requested rate */
+	KUNIT_EXPECT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_RATE_1);
+
+	clk_put(clk);
+}
+
+/*
+ * Test that a request made while another consumer protects the clock is not
+ * remembered: when that consumer widens its range, the clock keeps its rate.
+ */
+static void clk_range_test_set_range_protected_request(struct kunit *test)
+{
+	struct clk_dummy_context *ctx = test->priv;
+	struct clk *owner, *other;
+	int ret;
+
+	owner = clk_hw_get_clk(&ctx->hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, owner);
+
+	other = clk_hw_get_clk(&ctx->hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, other);
+
+	ret = clk_set_rate_range(owner, DUMMY_CLOCK_RATE_1, DUMMY_CLOCK_RATE_2);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	ret = clk_set_rate_exclusive(owner, DUMMY_CLOCK_RATE_1);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* The range turns this request into the current rate: no error */
+	ret = clk_set_rate(other, DUMMY_CLOCK_INIT_RATE);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+
+	/* The request of the other consumer is now in the range */
+	ret = clk_set_rate_range(owner, 0, ULONG_MAX);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(owner), DUMMY_CLOCK_RATE_1);
+
+	clk_rate_exclusive_put(owner);
+	clk_put(other);
+	clk_put(owner);
+}
+
 static struct kunit_case clk_range_test_cases[] = {
 	KUNIT_CASE(clk_range_test_set_range),
 	KUNIT_CASE(clk_range_test_set_range_invalid),
@@ -1901,6 +2005,8 @@ static struct kunit_case clk_range_test_cases[] = {
 	KUNIT_CASE(clk_range_test_set_range_set_round_rate_consistent_higher),
 	KUNIT_CASE(clk_range_test_set_range_get_rate_raised),
 	KUNIT_CASE(clk_range_test_set_range_get_rate_lowered),
+	KUNIT_CASE(clk_range_test_set_range_keeps_request),
+	KUNIT_CASE(clk_range_test_set_range_protected_request),
 	{}
 };
 

-- 
2.53.0

