Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097684;
	b=u7ka+IHXBF7mhkcOHbQEF0MeTgVGFWEI93cPxe2kUV83h/uGPxCNup9Y5cjNxAvIfypt
	 m7XWHRlMr15ChP5cK2u2se5ATpdIysRYFfsTzEgVFQOCRVe/ytg8QwgWje4zCjjoVjTE+
	 mTUOMOSM4ICzoVuVRZKLp6PahRUx1L0EcAXyKaj+fI675eXfedletr4UowCXvZfRoHbRV
	 iZXr1Y6qmrKJQQ/vYkSmMP4PtgS+5F7ITblwhhD+uRsVYts5DLphrzFtrtCBVI/JSO5pG
	 CIS38Rz6KyueDIfzWZd+hexr9zqQwpi0g90vWmIC0MghHOuOzJMcofp4L/McmLR7prg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+pkQ5AfF/fP3fYkAFe6JLe4BdL13159U/qLhThBMMCE=;
	b=nbYfEvoBoMlkPfRzJ5nEdBfuHz9g7xs+0s1IqvaMM/Pse/2XxciSmZSV1aYHFmHp40UQ
	 WMqA1joHG+z34Mo0kJ11rFUg8dljYUzZxONlZdZExUR8JK4bp5vn7MD4oPlKx3zh6vlG9
	 7KUJtuYZg7LqsEFvJFW3kIZMp0w/UVroekdDVlyxOexloc462ro2fEXcEDDpe+1Kp8xcZ
	 +/ztuU89QEJF8MWemZTQ4AZkmATK1EIkyICr+fhulnfEdyW2mpTbKMXHtUFEtFAlbkAzY
	 E3vc9RZ1j4EZXxcfe2ZyvCVMEXrc6ErT1Vk8Yoe0vh/YaoYV4A2un9jb4e3kT2WaQkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMY8xOhQ;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEAF0606A322
	for <linux-doc@vger.kernel.org>; Thu, 24 Dec 2026 07:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEAF0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMY8xOhQ
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38af265f23cso5176674eec.1
        for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 23:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097683; x=1798702483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+pkQ5AfF/fP3fYkAFe6JLe4BdL13159U/qLhThBMMCE=;
        b=DMY8xOhQY1AnztBtLBzU4t92Jit2qSnNBCMPsmRxB3qjiYuK6wKdtICIxu0GmAkTlu
         +YZmAbbTOtDWHTULe8wwF/TjZJ3tukzQSRc1YhuQACYPbWiDIzgloikK2IJmaZABhSvt
         ih2ppGzUg2FVBm8+mXOc7f6cBUXu/LGV8PTxjApoeJdOlXjfUr7Kt4p2F8utdE+KxIjF
         HqNX/q6HMx/Igh4AVRew+6FnpBvUK/oVpplzWtKwlE3OaFch/ezVS/ILXtcFI1Rw1q7f
         EP54BqhIv1id9DbB69My3eO4fShow2Wb79CQErajcZYzh97NDObhvQT89Fpg5H5YN+Bk
         NwAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097683; x=1798702483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+pkQ5AfF/fP3fYkAFe6JLe4BdL13159U/qLhThBMMCE=;
        b=iwWauPR4sFnDYugQA7ASYVldMNzGYUUZCfTI59AlyT+fBE3rYj0zP6IYjQ6EtMXrRh
         d5adUPItY0jl7EQc/6dJAFzDbSjzQ8Lldv9GDVg18pIoEFLzqU5AZ/7p4ov+IQ33wMqL
         KVw439wi+pCD7uyDpUVydZKoZBpwtvdDG29AlivHMWPOHWQaCak92eTANflZ5ylGbK3a
         2rDK3YhLBESfSruBhB7x5DHjoWEYdPpZ54TbsC5+GISNG+JS/JbI/WhMWjOF6cfQGfIU
         ffXkBSJQVUD7IKG7a+g7rGa0YCnEpCTjrznHeTaHtpZklHCx8DpiVBZQtptBCEbj4Jwk
         u/GQ==
X-Forwarded-Encrypted: i=1; AL+hErGaVROyUJcKis+cgPc1UEq23OwZaXCKd1PvRJ8BhNA8aAFQx+ns9BV+wFkJL4ScMiFjz0hzaepqn7U=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9GzMlITe1WZ6WlwwIuz+3O8sIAWGOPS7qxmYyvSnGQ6l+aCHb
	qgE/Ox8E1FlWuoJKsTfKbtR14JE2dkSQBcQXhfbteBsMfALU5i7bspRm
X-Gm-Gg: AZFdTZfT071Kxw8qeTNIVMRx9QnsP3vlrh2zhUslCNWO10twb3WeCAKe7o83/Rli+uF
	7I7rC0FbKKiKf4qbsaFmvKXTCj/LU8gxMFbyTPZghQUJWDf4grRdGUz8/5rAEzyuzH97WBTtxoX
	wyvcgOKNYIpQQKyqZN/pRHU9NpbJoz68xM/qFga7xJCImZaR+G3PJjY7qG5o5PMj7xWcNRXg0gk
	HQT2lNTUujAE+zusqWHq2EHnavM3Y7rHRKpIOLCtjC7jglHVZmyeYz62OJdifocSeo+e0nO6nr7
	4e0TIsA1xvKvaN1duPY8GaoTsRyFlCdo99s2p+RrgR7QcBZmiOqKcBG3Gq06cJ/dUd7CIYzn8Ua
	d+2GOwRho/IClha7GRedNRCxAUn8nIJ2y4x4z0yT4bITCbhbQbb5rccV1L0/PPRLBg8QT611/RJ
	GVz2Qaid7LJTJ8Kshyi+dwP6U7W6q5ElWMwzXKGCiznxjU6lqZa7ZePaQUFYHoMJ9Qtc55NEif+
	soBRBpgEosDJlNPVXeFGdepcV8w3oKV1SRqRygUFbzm+nCod9J7Dzzj2YvKblW+Bn2ERkNENzm1
	hWNtqluyjPilwHtfMWyrORSzO70TR4QBmhUf30u6NLIIpsmn2oVOpL35VLc9d9dNlfQD1+AQFM2
	Pm4qg6M6d+KVwuM/IhPXhM58OZgTXP3+EtBNyo8w7uFQS2DhF6KKqJC1HWREzeGeGRSQfnlhwvA
	pw7OKzmINk8Yk=
X-Received: by 2002:a05:7300:dc05:b0:38a:45de:f6d5 with SMTP id 5a478bee46e88-38b182d2085mr10542063eec.7.1798097682859;
        Wed, 23 Dec 2026 23:34:42 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:34:42 -0800 (PST)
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
Subject: [PATCH 7/7] ARM: dts: broadcom: bcm47622: Add PMC
Date: Thu, 24 Dec 2026 15:32:59 +0800
Message-ID: <20261224073316.285601-8-hjf3108@gmail.com>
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

The BCM47622 has a PMC3 complex with the Power Management Bus.

Add it with its own specific data.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 46 ++++++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 485863f9c420..91e06d9ac6e2 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -3,8 +3,10 @@
  * Copyright 2022 Broadcom Ltd.
  */
 
+#include <dt-bindings/clock/brcm,bcm47622-pmb.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/interrupt-controller/irq.h>
+#include <dt-bindings/reset/brcm,bcm47622-pmb.h>
 
 / {
 	compatible = "brcm,bcm47622", "brcm,bcmbca";
@@ -95,6 +97,13 @@ hsspi_pll: hsspi-pll {
 			#clock-cells = <0>;
 			clock-frequency = <200000000>;
 		};
+
+		/* Crystal on the board */
+		refclk: clock-ref {
+			compatible = "fixed-clock";
+			#clock-cells = <0>;
+			clock-frequency = <50000000>;
+		};
 	};
 
 	psci {
@@ -120,6 +129,43 @@ gic: interrupt-controller@1000 {
 		};
 	};
 
+	/* PMC3 complex; the Power Management Bus is in Procmon */
+	system-controller@80300000 {
+		compatible = "brcm,bcm47622-pmc", "simple-mfd";
+		ranges = <0x0 0x80300000 0x21000>;
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		bus@20100 {
+			compatible = "brcm,bcm47622-pmb";
+			reg = <0x20100 0x200>;
+
+			pmb_clk: clock-controller {
+				compatible = "brcm,bcm47622-pmb-clock";
+				clocks = <&refclk>;
+				clock-names = "ref";
+				#clock-cells = <1>;
+			};
+
+			pvtmon: hwmon {
+				compatible = "brcm,bcm47622-pmb-pvtmon";
+				clocks = <&pmb_clk BCM47622_CLK_PVTMON>;
+				resets = <&pmb_reset BCM47622_RESET_PVTMON>;
+				#thermal-sensor-cells = <0>;
+			};
+
+			pmb_power: power-controller {
+				compatible = "brcm,bcm47622-pmb-power";
+				#power-domain-cells = <1>;
+			};
+
+			pmb_reset: reset-controller {
+				compatible = "brcm,bcm47622-pmb-reset";
+				#reset-cells = <1>;
+			};
+		};
+	};
+
 	bus@ff800000 {
 		compatible = "simple-bus";
 		#address-cells = <1>;
-- 
2.53.0

