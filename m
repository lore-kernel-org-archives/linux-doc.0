Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911505;
	b=C3ugl9R0/o4o7+hs+L13FMq8bGwRUxfdIcQdH4IbaZZW9TVqH+vOcG/5tFNlU5d6MNDS
	 o62jb+ZgBO/bN3/3Wr+074Et96ayzYEgXPQetdJhE2VgM5xwkgj5k2J7QI6sYschbyInT
	 XGMc79PU6PxfM2805BD7/rd3CLpdjKP9wgQ3Vi8xW01Ut79gPhnVXTb6GieaK139aIEqx
	 JVi/YJMz5PiQCOkPGnbJh9vB/3uOR9do67xNaS4KRtCnteMC14abDotTNiXKVGpkilXSU
	 +XzrY2wbySIAKgCsn1nTKJ7OMPGf4ShcfYoJk3hBu194/EzHkQEwNfB4kYuF+nrchgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=AUobdPy4XrgbS/8EeuPapNJF9JTU66DupXXAYhG/N24=;
	b=w2kjKRt45YbCeSKZk3bVBMGOKpsCo3Wr47P2Qwda0RO136AXo88+gbAsPpJUHkhWMP0Y
	 3bCCTtlwJd1ldpTgh2F2PyPhacmHWywtp7j49gaaxWS0EiVPjEL0DsaWsx6zSS3HyINbX
	 UHhTlJttzG0ZxZwnIZJpA2uln14QG7LyH9JxUsvCRN6uLaScwhYa4uv6X1wModZZkD/Pc
	 fx2eJhvTrM5aEvtQob4ql1YJ57sMebTTrYM6oT8eUC4btVTIHMhgX5K1ZloUZbsOgPSdY
	 DAbVY3mf5gbmc00zrD8RJGHJwU/5z/z+BFt8aiXkWZgTjHBIcoF6RXaq2iyPxDgNCFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zUdALuXJ;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5611D606C2B6
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 14:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5611D606C2B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zUdALuXJ
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so6670305e9.1
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 06:05:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796911504; x=1797516304; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AUobdPy4XrgbS/8EeuPapNJF9JTU66DupXXAYhG/N24=;
        b=zUdALuXJ3w4ds6MqsieeCetQTgX7OAmHMrD0yQIzXCMCREG0OE3bJt25VLEA5Mb5rI
         brXkyMqGsNwSBBRc9ao41GXkWhap1DwfOcPPrNR/bFx4qUVU0erGrjSPpMiYZeFISOKV
         iaS8CXQe0sWMiXXT5Uy4v7PN8EcnVH3oFw/gisx7Zi/dXblbj7iM5KSQ6or5shq79Tjt
         7edKYtmVasWaeiB+e+QSzuTT9p18oAP6sO+tRT3MOHbqkUOZxDS5PAnF2k8P9YlcFUN+
         9cEugCBh2BxVe/QF1eHqrvXqYMSpcO4H0koTSncBZAY9X0sOB0tRFgNSa7iU0IDzcP/R
         B/0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911504; x=1797516304;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AUobdPy4XrgbS/8EeuPapNJF9JTU66DupXXAYhG/N24=;
        b=Fhw0cRjmOi7Xkn7ayiIjH2y9qUyi3bea/Si3R9xSaz2vw6HdPSRPexg2BRwMbEsi+Q
         7zabKXlQ0sGvTCzlpxBVBkDOva80PwJBAtdeHBp8300QCblfML1wmH46EX9oVWIdjMPr
         PUyBEQ5nsMJDwWhr/xFLuLljjhn4oQGbF+dSW03iUETU7LdHfKZi5qiRGnAL8ek6X9PO
         BBD0IcyRsq7v0ebfX2kpOHLCgyaGAYXihalY+ESumz1hvDSK/pdZ3HdG1SnAzI1ZXEVC
         lJEUz9E7EVBJPyVv7Ii1tS55EnY3UK9qnpmjx3VpFngoukuVtitChPScdTzLy9Yrfht2
         PjDg==
X-Forwarded-Encrypted: i=1; AL+hErG24JS6N96jvhMwrkHfCmjz+LiZZBuZhlh7M1igN6BEvaZ1vOI30BwO+lGolJVg2Z1/AJOB2jmU8dY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4dP49jUH4ap3PrWffhTeDrRsLcAd4U+eRx3aZFc762GmnpcN8
	7z6NNgXJw5gbkpfNsk1jZE5SXTzFz9Guj0KQTYdsv+/xYuRia1z8jGeV
X-Gm-Gg: AZFdTZdkYq4S0r3eETiZULObmSgT3CFTQTh2J30FXU87HyhHccKAz7UDOX8orylYLN+
	UlCirfBsbkUHMLeO1pm72l7bcnMuXYrF6GTwAvZ17+yqlQh5srqhKOkSSIbrVRQCuIYb26+0rmH
	kbvz6OhbeHp5aOIUc7yiq1lQooRVUmU5Dl3sweQQCJzYXk/Oae32i69BGgFAjHZjIwWnDn1Nvma
	o71F88hxs5Ya1Z7zQY3tsfR8wRRpPgYRSIPiqNSq3Mu53Ymi6p/l5DDW1Gjb2H26XG3IbvyH4In
	UbMoN1jflhRY4hgJIfp9w1CJm/1OSBPS0WzeES0dOaKPTy6KjjPEpdtgUEQlh6R66MCeq0sKaEm
	4C+VET58xCD4Rfszmii3IYk/vBuuLMjGDiSdjwa/DRzK00BElo9JniYAOaynju45zzqenEHRuy8
	5nRAHe+CsGTuLcVmPydnBQtne4l2TgaTD6OZpU4kOxu2WtbLpbDr1a3FBUPu5S99EO6E/Hw/cfw
	0JtbhSDEtb25bEnaPRnQIEb8wGpT8Yq0Es/DB/Fce2tTkviFNLd7BuJDUh2+12rskvyq3aIRLaQ
	/kEYh/jKAzXNhNbCs8N6J37B+QJ2M/ia4pC8dGsFygwBLSFcPk8Dxyzo57HF0lAOsp/Cnao0e9h
	01+VVhHT4yBB0IIHWunAF4xfbcsQwn7vstes=
X-Received: by 2002:a05:600c:c0d6:b0:4bc:78e:3a81 with SMTP id 5b1f17b1804b1-4bc19d5a37emr45779695e9.3.1796911503173;
        Thu, 10 Dec 2026 06:05:03 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c75sm54045965e9.3.2026.12.10.06.05.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:05:02 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Thu, 10 Dec 2026 15:04:30 +0100
Subject: [PATCH net-next v26 13/15] dt-bindings: net: pcs: Document support
 for Airoha Ethernet PCS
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
Message-Id: <20261210-phylink-generic-pcs-v26-13-5d6de3c16e33@gmail.com>
References: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
In-Reply-To: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
To: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Christian Marangi <ansuelsmth@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=8261; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=RgLIOfdpSDEhD1be2bqm+AqxWiU4zww5geBM9xgIDRM=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrGrFx8pfSbPy7BJVV8c5BdbI9RlzgJHFp+AP50
 cpU46o2yq2JATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCaxqxcQAKCRCsAB0Jrb/q
 15syB/0Yhj/ueJpkTVx4ElAnlKUweUQwMmcemxkciwSf6iHRD6JOwIypq21XG4TrKYWQof3L1f6
 mtZGRWz3HdfexVoU/jNuZcma1zgMJ724+cHtqCJyjKlvwpZ1FkHRdGZMv1Qhp9OnKlb/Q24/0fn
 b3PefS5K5dJa3ZEd6BcYYpz9jtBikgnfMlsZ/wjBG+Boz3zy0O7C1vcOjzApZLjDizwgL+1dapY
 kGj0B33tYHrDF8foKtdMqEj6NVVFBRmu5mBjY22/ZgQYAHYLZVapqMJtBuAXYYvn2+KcgD3Xcqw
 Z7ntvml9VLE30VHGpS7X70DOPowFA7xA/5vZBLpqsLx2ejud
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7

Document support for Airoha Ethernet PCS for AN7581 SoC.

Airoha AN7581 SoC expose multiple Physical Coding Sublayer (PCS) for
the various Serdes port supporting different Media Independent Interface
(10BASE-R, USXGMII, 2500BASE-X, 1000BASE-X, SGMII).

This follow the new PCS provider with the use of #pcs-cells property.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
 .../devicetree/bindings/net/pcs/airoha,pcs.yaml    | 261 +++++++++++++++++++++
 1 file changed, 261 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/pcs/airoha,pcs.yaml b/Documentation/devicetree/bindings/net/pcs/airoha,pcs.yaml
new file mode 100644
index 000000000000..9c1d116c1b01
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/pcs/airoha,pcs.yaml
@@ -0,0 +1,261 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/pcs/airoha,pcs.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Airoha Ethernet PCS and Serdes
+
+maintainers:
+  - Christian Marangi <ansuelsmth@gmail.com>
+
+description:
+  Airoha AN7581 SoC expose multiple Physical Coding Sublayer (PCS) for
+  the various Serdes port supporting different Media Independent Interface
+  (10BASE-R, USXGMII, 2500BASE-X, 1000BASE-X, SGMII).
+
+properties:
+  compatible:
+    enum:
+      - airoha,an7581-pcs-eth
+      - airoha,an7581-pcs-pon
+      - airoha,an7581-pcs-pcie
+      - airoha,an7581-pcs-usb
+
+  reg:
+    minItems: 6
+    maxItems: 15
+
+  reg-names:
+    minItems: 6
+    maxItems: 15
+
+  airoha,scu:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: phandle to the SCU node required to configure
+      the serdes line to the correct interface mode.
+
+  phys:
+    maxItems: 1
+
+  "#pcs-cells": true
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - "#pcs-cells"
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - airoha,an7581-pcs-eth
+              - airoha,an7581-pcs-pon
+
+    then:
+      properties:
+        reg:
+          items:
+            - description: PCS MAC reg
+            - description: HSGMII AN reg
+            - description: HSGMII PCS reg
+            - description: MULTI SGMII reg
+            - description: USXGMII reg
+            - description: HSGMII rate adaption reg
+            - description: PCS Analog register
+            - description: PCS PMA (Physical Medium Attachment) register
+
+        reg-names:
+          items:
+            - const: pcs_mac
+            - const: hsgmii_an
+            - const: hsgmii_pcs
+            - const: multi_sgmii
+            - const: usxgmii
+            - const: hsgmii_rate_adp
+            - const: pcs_ana
+            - const: pcs_pma
+
+        phys: false
+
+        "#pcs-cells":
+          const: 0
+
+      required:
+        - airoha,scu
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: airoha,an7581-pcs-pcie
+
+    then:
+      properties:
+        reg:
+          items:
+            - description: PCS MAC 0 reg
+            - description: HSGMII AN 0 reg
+            - description: HSGMII PCS 0 reg
+            - description: MULTI SGMII 0 reg
+            - description: USXGMII 0 reg
+            - description: HSGMII rate adaption 0 reg
+            - description: PCS MAC 1 reg
+            - description: HSGMII AN 1 reg
+            - description: HSGMII PCS 1 reg
+            - description: MULTI SGMII 1 reg
+            - description: USXGMII 1 reg
+            - description: HSGMII rate adaption 1 reg
+            - description: PCS Analog register
+            - description: PCS PMA (Physical Medium Attachment) 0 register
+            - description: PCS PMA (Physical Medium Attachment) 1 register
+
+        reg-names:
+          items:
+            - const: pcs_mac0
+            - const: hsgmii_an0
+            - const: hsgmii_pcs0
+            - const: multi_sgmii0
+            - const: usxgmii0
+            - const: hsgmii_rate_adp0
+            - const: pcs_mac1
+            - const: hsgmii_an1
+            - const: hsgmii_pcs1
+            - const: multi_sgmii1
+            - const: usxgmii1
+            - const: hsgmii_rate_adp1
+            - const: pcs_ana
+            - const: pcs_pma0
+            - const: pcs_pma1
+
+        phys: false
+
+        "#pcs-cells":
+          const: 1
+
+      required:
+        - airoha,scu
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: airoha,an7581-pcs-usb
+
+    then:
+      properties:
+        reg:
+          items:
+            - description: PCS MAC reg
+            - description: HSGMII AN reg
+            - description: HSGMII PCS reg
+            - description: MULTI SGMII reg
+            - description: HSGMII rate adaption reg
+            - description: PCS Analog register
+
+        reg-names:
+          items:
+            - const: pcs_mac
+            - const: hsgmii_an
+            - const: hsgmii_pcs
+            - const: multi_sgmii
+            - const: hsgmii_rate_adp
+            - const: pcs_ana
+
+        airoha,scu: false
+
+        "#pcs-cells":
+          const: 0
+
+      required:
+        - phys
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/phy/phy.h>
+
+    pcs@1fa08000 {
+      compatible = "airoha,an7581-pcs-pon";
+      reg = <0x1fa08000 0x1000>,
+            <0x1fa80000 0x60>,
+            <0x1fa80a00 0x164>,
+            <0x1fa84000 0x450>,
+            <0x1fa85900 0x338>,
+            <0x1fa86000 0x300>,
+            <0x1fa8a000 0x1000>,
+            <0x1fa8b000 0x1000>;
+      reg-names = "pcs_mac", "hsgmii_an", "hsgmii_pcs",
+                  "multi_sgmii", "usxgmii",
+                  "hsgmii_rate_adp", "pcs_ana", "pcs_pma";
+
+      airoha,scu = <&scuclk>;
+      #pcs-cells = <0>;
+    };
+
+    pcs@1fa09000 {
+      compatible = "airoha,an7581-pcs-eth";
+      reg = <0x1fa09000 0x1000>,
+            <0x1fa70000 0x60>,
+            <0x1fa70a00 0x164>,
+            <0x1fa74000 0x450>,
+            <0x1fa75900 0x338>,
+            <0x1fa76000 0x300>,
+            <0x1fa7a000 0x1000>,
+            <0x1fa7b000 0x1000>;
+      reg-names = "pcs_mac", "hsgmii_an", "hsgmii_pcs",
+                  "multi_sgmii", "usxgmii",
+                  "hsgmii_rate_adp", "pcs_ana", "pcs_pma";
+
+      airoha,scu = <&scuclk>;
+      #pcs-cells = <0>;
+    };
+
+    pcs@1fa04000 {
+      compatible = "airoha,an7581-pcs-pcie";
+      reg = <0x1fa04000 0x1000>,
+            <0x1fa50000 0x60>,
+            <0x1fa50a00 0x164>,
+            <0x1fa54000 0x450>,
+            <0x1fa55900 0x338>,
+            <0x1fa56000 0x300>,
+            <0x1fa05000 0x1000>,
+            <0x1fa60000 0x60>,
+            <0x1fa60a00 0x164>,
+            <0x1fa64000 0x450>,
+            <0x1fa65900 0x338>,
+            <0x1fa66000 0x300>,
+            <0x1fa5a000 0x1000>,
+            <0x1fa5b000 0x1000>,
+            <0x1fa5c000 0x1000>;
+      reg-names = "pcs_mac0", "hsgmii_an0", "hsgmii_pcs0",
+                  "multi_sgmii0", "usxgmii0",
+                  "hsgmii_rate_adp0",
+                  "pcs_mac1", "hsgmii_an1", "hsgmii_pcs1",
+                  "multi_sgmii1", "usxgmii1",
+                  "hsgmii_rate_adp1",
+                  "pcs_ana", "pcs_pma0", "pcs_pma1";
+
+      airoha,scu = <&scuclk>;
+      #pcs-cells = <1>;
+    };
+
+    pcs@1fa07000 {
+      compatible = "airoha,an7581-pcs-usb";
+      reg = <0x1fa07000 0x1000>,
+            <0x1fa90000 0x60>,
+            <0x1fa90a00 0x164>,
+            <0x1fa94000 0x450>,
+            <0x1fa96000 0x300>,
+            <0x1fa9a000 0x600>;
+      reg-names = "pcs_mac", "hsgmii_an", "hsgmii_pcs",
+                  "multi_sgmii", "hsgmii_rate_adp","pcs_ana";
+
+      phys = <&usb0_phy PHY_TYPE_USB3>;
+
+      #pcs-cells = <0>;
+    };

-- 
2.55.0

