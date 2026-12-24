Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097650;
	b=IilhnECHReNSm0GUmBod/0RSklm3ybHtOoVOOoYjx3Fvs4X2l3G5ej/TBTJ8/EGtt2/u
	 68PnZRbePf4M1nrDZEx0VxDFcrDrNsbb7SMhiZY8mEqWcbG2sjckd4P0PM9QGSvv98MqW
	 IGHD2xKeMJthqtzpbIlT4UTbYFWv5rVFpIWlIPoJsxmvSCXDn3opuSK3gZEvDtqet+xmB
	 IfJEdQFzIf9LRpGsSQJ4wdju8SFuMqyFdJ1igSWmrelBQo8/J8/dJSVSTzo8OdYM4psdu
	 Ou6gd7sOBOIVWsd+CUZJVmXa2B6fE+ybTGDNW/7xe2hJWNvt/nvP9NwRKxs2YJ6xxJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jm8Xsm5aaejMVQIm/GDiEuBEx6jZ5ISs8mzlBB911w4=;
	b=H9qK2oFnrR3yhOsFKyG8mUK5ZNves4H+8XP6Z3i/UCU2RTAk5iCZoQPNx+lhV+U8HMy5
	 453CXzlRRRKKSq7UvZwL8nOIRxev018sU8tKW44iyDtVpBaX/PWb9JPz9EjqCDkVd51zb
	 pKJ6RPKvLifExMvTC6rqCLmVLA59sFQyq8cSNdQcy9E66McvtO/Ndp0p/jl7bQAJYttyh
	 lQfR8pVMQii22iO/hi/rwromqRt0ttVdCZxroQTnyhHf+Bya0HvQxmO9o0IqH3wpZHynG
	 XTNdX8fhK9itu1Lg2QJL8Ew/r9JtXLMsmFi6yIdii6ckL50eERsAFkxfVOStFGN839A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kf6VjN0e;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D52C9606A320
	for <linux-doc@vger.kernel.org>; Thu, 24 Dec 2026 07:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D52C9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kf6VjN0e
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a456f1491so30549eec.1
        for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 23:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097649; x=1798702449; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jm8Xsm5aaejMVQIm/GDiEuBEx6jZ5ISs8mzlBB911w4=;
        b=Kf6VjN0eXa11n+P2WOLx400y0qlU1wbHvo/ZMkZe66jfqRXOJbqC5xBOfh//PVgu4s
         CO7WMUT+RZZfxG2zHFZ1weHVCDGFO10+ZjuBgJmHv9knW6bX9Hi/eN5gX+Oe4p46bFbb
         KcotzJ4tLpCFAtXuSZpV1lJflKGSIqsXwBpudo8moJFAy6Xa1TGlrEsy99uGcct1SRuL
         dVKjIlZ0Su3sbtHmanFCqPpklhIhAnpjhg24XY8oi0gd3Om5PLhomxZg4k0sEqtlwTO0
         yLDil6q1eMzF7FJg//j55TXMJYhPJDdskK222q9HbkGTGd9dH6pWm4eJTWQHx9Nci+2E
         tbsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097649; x=1798702449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jm8Xsm5aaejMVQIm/GDiEuBEx6jZ5ISs8mzlBB911w4=;
        b=V6CNlBbE4v8/u0sdwZu81ql8S+D94eAfnL5KHunIlQakjDtyByYOOGV+YefaW3lEEc
         O7356ridNBrSbJsu9cHPYvDTxvb0HwQ5vKscUxWpGmTyza1cLCJzj2OQ6eiuHKp04Pm8
         175m2sWz+sCOFFLYmAPbhso87OhcHTSAXBP5k0aL7tyoH3rVhSsrWp/IS80wXEC2Qgcn
         +KJ6NpsKFNAj5Cm1Biw48VXewak9dkB61edGZlreTSQ+xG94jvQE3PUpFiGRPLQx93r0
         ROflx5ugd0NcdYK6tEnUmRrvdUvEMbYDBRXGmGvnQuCzgkVaOdcEze+iyp4/N88blAUH
         sgsg==
X-Forwarded-Encrypted: i=1; AL+hErGXVoW71Rk0vYNBVGftOBL+wN1KaTxxR7rG8PEk31yJEj3UJO+s3RAScbN2fugbWkvkuysscM93z0E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXlV5ON/P9xfCo/HpWmVjHXDJAj211jiHEBJQaWXcM1lZKTFS3
	NIEJ+5NN9bGUr20BkFw5ToP/UuAfnbCF9AiR5WqrA4NxpDBvY/AJgwIv
X-Gm-Gg: AZFdTZdYVMvH6b1usbMQCpQ4czbkA8HbwCwmNqevNjmS65bCFqrV4VeS701qSZVtI7u
	mXmv+9KtI6TwM7n9mYJfiamgVyaTEYQBSgDIiRed3XcZsHR2nBzCQBM5iueB1DdhK0+PZgHE/Sf
	IsvMt2DLnJntlR/zjXPFYSKjSjJuj1Owz9L19+WbqluwDulaD0eWInMSLDYx1XkGDO4RmMvxEwM
	N+f2olXupdTMorWHfSkttk7CA0v1+hl+raSnggR2wPjugFJHRNYz/SET3S89TTqFrH1Wj3V9A+e
	oZbuIOu9e6sYBbbwRZ0ouBSucOJLxKls1YUTrg6bC0+H1xqu8OMijEwHbStQ1LJKWAY9yJ9kapg
	KbYM2fbCooqoiKPt6cwsH2SwZSM+LFZocMoK4PG5wACjtkscE2JZOn7orgcaqPBZXivmQShaM0u
	iqTdbUkPmiFVEWttda3fTDyb/0hbWxR6JsOYy+mFp+6pd5/yer/f4JuI4gDRVMVxPmil6MnYP46
	/wvthYHnfLtY2ZY8BPpN97uKeN9nkQgG/dpInJ8NUmZzlX2dsoxFVW5+kHBSk47wAA9/ny7+3MV
	oayxLF+lB9LZGZQV5tdoEmi6w23eGYad2IZ/2Xl+JDRhGjnCgZDmbIil3vyG0FX+r/YdrvbJWlT
	fXmpOHBvUMQYbdh8iVl/zddSEjkMsGBFMc/J9cFFNJ/yrSHNMIN4NkX5uupBn/6bdLQ==
X-Received: by 2002:a05:7300:7241:b0:38a:cc6b:bb94 with SMTP id 5a478bee46e88-38b18205e4emr10537789eec.6.1798097648923;
        Wed, 23 Dec 2026 23:34:08 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.34.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:34:08 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH 4/7] reset: bcmbca-pmb: Add BCM47622 support
Date: Thu, 24 Dec 2026 15:32:56 +0800
Message-ID: <20261224073316.285601-5-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224073316.285601-1-hjf3108@gmail.com>
References: <20261224073316.285601-1-hjf3108@gmail.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add the PVTMON acquisition reset of the BCM47622.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/reset/reset-bcmbca-pmb.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/reset/reset-bcmbca-pmb.c b/drivers/reset/reset-bcmbca-pmb.c
index 80159b92de88..c5f64d88e03b 100644
--- a/drivers/reset/reset-bcmbca-pmb.c
+++ b/drivers/reset/reset-bcmbca-pmb.c
@@ -16,6 +16,7 @@
 #include <linux/reset-controller.h>
 #include <linux/string_choices.h>
 
+#include <dt-bindings/reset/brcm,bcm47622-pmb.h>
 #include <dt-bindings/reset/brcm,bcm6846-pmb.h>
 
 struct bcmbca_pmb_reset_block {
@@ -110,6 +111,28 @@ static const struct bcmbca_pmb_reset_variant bcm6846_pmb_variant = {
 	.num_groups = ARRAY_SIZE(bcm6846_pmb_reset_groups),
 };
 
+static const struct bcmbca_pmb_reset_block bcm47622_pvtmon_reset = {
+	.bus = 0,
+	.device = 2,
+	.offset = 17,
+	.mask = BIT(0),
+	.deassert_value = BIT(0),
+};
+
+static const struct bcmbca_pmb_reset_group bcm47622_pmb_reset_groups[] = {
+	[BCM47622_RESET_PVTMON] = {
+		.name = "PVTMON",
+		.blocks = &bcm47622_pvtmon_reset,
+		.num_blocks = 1,
+		.assert_hold_us = 1000,
+	},
+};
+
+static const struct bcmbca_pmb_reset_variant bcm47622_pmb_variant = {
+	.groups = bcm47622_pmb_reset_groups,
+	.num_groups = ARRAY_SIZE(bcm47622_pmb_reset_groups),
+};
+
 /* Best effort: never restart a partially reset group. */
 static void bcmbca_pmb_reset_cleanup(struct bcmbca_pmb_reset *rst,
 				     const struct bcmbca_pmb_reset_group *group)
@@ -208,6 +231,7 @@ static int bcmbca_pmb_reset_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id bcmbca_pmb_reset_of_match[] = {
+	{ .compatible = "brcm,bcm47622-pmb-reset", .data = &bcm47622_pmb_variant },
 	{ .compatible = "brcm,bcm6846-pmb-reset", .data = &bcm6846_pmb_variant },
 	{ }
 };
-- 
2.53.0

