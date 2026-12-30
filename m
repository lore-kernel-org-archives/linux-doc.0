Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669868;
	b=pe3DskFCNfN7/in0A/Mi9tSWw0r6EX64QHNm2EjmXEf7x+3RAlzo3DqqRRSKzB784wF0
	 anNyzdPIa5flrXqMn7TtJbiB395ye6crQlZkicsTFOB8Vkux+zKy8kTFIcG88M25bPN5l
	 Cj6b3GN/GFo6z8KfYxIZS/bPVwYi66uZctxYOzSpapZrB7LC43t1qJ+iTiXULaj8/Zgj0
	 HeJw0Rt2Fv8vPZ0lWKNIYIFS5iz3SZ8fbt5AFS2qG56UbU7t5ZXVANzhJ4+Kz5dsZFG0e
	 Rs3woQ5s1fwzNDx0j4fN8yAQjx/NcXi7/gqpGCw1oyg2kfc+GJq2AHnSS8NL7KlTDDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Ib6/dh/iPq52dFV4QxqlEY+6Yc08eQQ8eU6kq4P9FPA=;
	b=HJ7sEqp1xkbe/9CKwbMIhXKzjJJlfHqziZgl7WeDxWL3ccpDH2yBlzP/INk49UxeA6mv
	 WohfGUG8u1PZr+9OedqsXg3KkpP9eI646aJyf9ZGOo3CenZb5ct8RdzAaRa/ZSbF8eHyN
	 y5BQgb0oKnrQ4hhnHvE73u+VEnybkHsVEg+7Vk4zAhfCabSDrCh0vwyrHwl3+eISC0Q32
	 lApvvxJXb7rbjGnRxvyInVs4x7fhkqFir+menhZT+skRjon22IUqOGDUw4OvXK1Q9mL1e
	 OYWsW92/E2xIR/1c4qi74wlQpvmUOxA4Meuda0uRq3oXtoDRgCJV5suDDK/7Zcl36Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Qez8Gu8L;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D40C606A68F
	for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 22:31:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D40C606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Qez8Gu8L
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so2477944f8f.0
        for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 14:31:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669867; x=1799274667; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ib6/dh/iPq52dFV4QxqlEY+6Yc08eQQ8eU6kq4P9FPA=;
        b=Qez8Gu8LCcBnNTYH3N3KpE6Jcfdg6XBEyD3S/mXodvGuD6xUuVbiKoQptbKA3yMnEJ
         vDAUUsb7AS1Eh81CkujqaF28DV4FT3r2+P62RkMCOfwmY4t3nnmKdV/1iS3DlRf8ejfZ
         Dz8JLtWaum4Vl9h1x7s/EZex2Ga6cyb6uuMuKGpas1ykZBn6pXE/8Kd33n2Dzr1e75AQ
         kcKadIx/XkXPoN6zf6d6lecysWna8n6vrxXvDDx0ne/VPAXFOH/XQ8FlJxIYV91iHAz1
         XcwacwySOpKiDK6FE9+UIrGqg0qsRj3BMutV9Ac0fLZZjV6KRptRZ1ztRnsRPJRbmlsU
         4vpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669867; x=1799274667;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ib6/dh/iPq52dFV4QxqlEY+6Yc08eQQ8eU6kq4P9FPA=;
        b=iVLf+OLMGf06lAGqugrcX7py+kUGQ7b0Hipg/T3lHE7VYtWq/es5+YVZKJL3p3kwrO
         bsP2iUdet644bRRWNDWmgThHrcnX3VKLN8q4JIj0JDG8FBAae2HfAKJYrmRV7sdZQlOG
         mWNfnsc69Nft6V1WoTnCzHgA+wdCLJgfarYBm+YmNM1FNBNyltOaZgDW0cDAc6HZxT7h
         JFFAy7JnEZReALozhoM7VRC+0++tvLf98XAN8On5wRPDHnIynaMouqcsvOYAebOtpj35
         wh2tudP/gliSoI2zG+hTfOMfiiBRPsS5px+hGQl/Doj1nHbi3wao86sKKmbwZVYJzdTs
         xSLg==
X-Forwarded-Encrypted: i=1; AL+hErETsrXhPOFnPV+bFU+CqYLaLvwWJdkL9oZhy56NXNEv9iOaBTxMVuBTe/V39l/H8Hz9Gunco2AEb8M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEn7A3Ia0t86XDfcbBA3dxLEpQ9JuN8Mcjye2ZlXNj4spBEx+7
	vqAJ6e3BjK2Vo0E41mu/VlCPWJ3LSfCTtqMe8XfNlNBBRYa9OY3jhyFvO7IAAnJPp0k=
X-Gm-Gg: AZFdTZcO3EWr0qDTgGOMgru9SyPiJXjKbO6a8v+wIVWi+ZscwGLO4HQ8bhCUQhBW+yk
	sd6/Pw1Fa5pqpZez4NeJM0gdvtS70gV2Qi7kMLIGbady8Tw1bR8DehrC59c8/kMyYTavMpmudW+
	APHvVfXwTj2HRdT1e6c6j6+DXpJy6jfHuV7pQ/1cHcsY5X8sKLUQfPeIKoHVB1VaE30hADriPLe
	xtGnXwvlHjReTIi8xMH44optlBmLHfG1OvhamnI1wSQGx2TMy6fj/OUhecA6PmFcp+MuHtvHoIb
	46F7lmzkxl3eL/iWA5ODbGUFT6G3oVOoQZZX2uHw/P0755l7V1Gi2+qktFdh8EcvsXclbQen/z+
	WNxLeOLU5dagkn97DviFpFh2DBefgu9UFtigAfvgu55w2Bz5CV5tI9zIT3syUjlb7+ePywGR261
	sDdiS2dtE4XSHh8n/xlgs7LVnt7IXiBNYf+zPYdWN1vh7PrGNDcULzZNh4X+QNcVXf/AMy28d7c
	DNd48F7LyGJ/tHyJS/yeO+tBEFDt0J35faxdSOSdbjKqtUPDFsDfAbOCx6I3CA9x+f2uAsDGQE8
	AwaOA3BRDhaajqjXrM19WwMrrGuG/hDPJNEiHk6kPZiBj2qQZsco1nx1M93MJGEdz6hUwA==
X-Received: by 2002:a05:6000:4283:b0:4ef:dfb5:d641 with SMTP id ffacd0b85a97d-4effb79715emr41995439f8f.4.1798669867143;
        Wed, 30 Dec 2026 14:31:07 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16cdb738dsm20249956f8f.22.2026.12.30.14.31.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:06 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:43 +0100
Subject: [PATCH v2 08/15] clk: use __clk_set_parent() to switch parents in
 clk_change_rate()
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
Message-Id: <20261230-clk-ccf-range-fixups-v2-8-bfa55375deb0@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3650; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=V9IUkH7bJBReHThLFG8aWrzrzlh4mQ32kpY4ZzDErBE=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbZIxh++ETjy568gMG8lT716kecjkbdpYpSNp/lcre
 2WxfXZIRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACayeAXD/7BLh3/f4Zddd4BJ
 eP733DpBBn05bYMk7xd9N6YFvijYkszI8NC/YF7QwlBz0ZRpE+pi3y7W7ngUnLOtUesbvxBDp2I
 DMwA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

clk_change_rate() has its own copy of the parent switch sequence of
__clk_set_parent(). This copy has no error handling. If the hardware
refuses the switch, the framework continues as if the clock has the new
parent.

Use __clk_set_parent() in clk_change_rate(). When the clock has
set_rate_and_parent(), __clk_set_parent() can now program the rate
together with the parent.

If the hardware refuses the switch, the clock tree now keeps the old
parent, as the hardware does. clk_change_rate() still does not report
the error.

Fixes: 3fa2252b7a78 ("clk: Add set_rate_and_parent() op")
Cc: <stable+noautosel@kernel.org> # incomplete without the error report that follows
Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c | 34 +++++++++++++++++-----------------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 5f1c2a8ca3dd..4a854d00e8c4 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2235,8 +2235,16 @@ static void __clk_set_parent_after(struct clk_core *core,
 	}
 }
 
+/*
+ * Switch a clock to a new parent. If the hardware refuses, put the tree
+ * back on the old parent.
+ *
+ * If rate_change is true, the switch is part of a rate change and
+ * core->new_rate is valid. The clock then gets its new rate together with
+ * its new parent if it has set_rate_and_parent().
+ */
 static int __clk_set_parent(struct clk_core *core, struct clk_core *parent,
-			    u8 p_index)
+			    u8 p_index, bool rate_change)
 {
 	unsigned long flags;
 	int ret = 0;
@@ -2247,7 +2255,10 @@ static int __clk_set_parent(struct clk_core *core, struct clk_core *parent,
 	trace_clk_set_parent(core, parent);
 
 	/* change clock input source */
-	if (parent && core->ops->set_parent)
+	if (parent && rate_change && core->ops->set_rate_and_parent)
+		ret = core->ops->set_rate_and_parent(core->hw, core->new_rate,
+						     parent->rate, p_index);
+	else if (parent && core->ops->set_parent)
 		ret = core->ops->set_parent(core->hw, p_index);
 
 	trace_clk_set_parent_complete(core, parent);
@@ -2484,7 +2495,6 @@ static void clk_change_rate(struct clk_core *core)
 	unsigned long old_rate;
 	unsigned long best_parent_rate = 0;
 	bool skip_set_rate = false;
-	struct clk_core *old_parent;
 	struct clk_core *parent = NULL;
 
 	old_rate = core->rate;
@@ -2506,20 +2516,10 @@ static void clk_change_rate(struct clk_core *core)
 	}
 
 	if (core->new_parent && core->new_parent != core->parent) {
-		old_parent = __clk_set_parent_before(core, core->new_parent);
-		trace_clk_set_parent(core, core->new_parent);
-
-		if (core->ops->set_rate_and_parent) {
+		__clk_set_parent(core, core->new_parent, core->new_parent_index,
+				 true);
+		if (core->ops->set_rate_and_parent)
 			skip_set_rate = true;
-			core->ops->set_rate_and_parent(core->hw, core->new_rate,
-					best_parent_rate,
-					core->new_parent_index);
-		} else if (core->ops->set_parent) {
-			core->ops->set_parent(core->hw, core->new_parent_index);
-		}
-
-		trace_clk_set_parent_complete(core, core->new_parent);
-		__clk_set_parent_after(core, core->new_parent, old_parent);
 	}
 
 	if (core->flags & CLK_OPS_PARENT_ENABLE)
@@ -3053,7 +3053,7 @@ static int clk_core_set_parent_nolock(struct clk_core *core,
 		goto runtime_put;
 
 	/* do the re-parent */
-	ret = __clk_set_parent(core, parent, p_index);
+	ret = __clk_set_parent(core, parent, p_index, false);
 
 	/* propagate rate an accuracy recalculation accordingly */
 	if (ret) {

-- 
2.53.0

