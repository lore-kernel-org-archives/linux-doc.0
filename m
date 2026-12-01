Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113044;
	b=0eZKbZyp0ZhQ04G4l3CPi9qVMeYxBCGeiEksKPGI3McWf2MU+drZtObcXoDQJX95/iUd
	 iKDIvozIXgfwNaCgkW+lVzFR8zeYEJfgWAucuQbrg8sIks9tMWVI/iMSpHyNHWuGg8jCv
	 baeSeT8hi7ffgiq9xOOsQnfclwLpTGCb4rQMinv9jrih7QDprXsb83ElgNj6gCqWPQ0Ba
	 X/Wcsy2SCENrzbazXd/Ouh7Tz0FfFgzG3WChhAy5d8IpsgpnDUWx97YSCCo1dZE9ceSQR
	 7449QMeWpyirS9YdRr3Vj7zi5LR4d/vp8XbLrbVdlfn5t8xKyhSfHfwyPuyLhX8iKeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=YBLMt5LOMajnafZwYB7FvgVP6mT9Z3nlPB/Da2++A/o=;
	b=a1EEXF1KtCLAJMuzMvog+u30nYHE7b3r/xGKxHmdPl1Rqf33LCHp2MMDolPb2rAjcd/i
	 9d8Ns8IvGHUuVPG16Km4iOkfaSxqfxs+ye0Dy+CU9ffQQ37vN6BOZNkuuyuWjvIsoNvoY
	 Z74WPeeZcpanZ+mw86YIjtOo5ln9tYAiarF+n6J0QOXnsGrCKHjWLgndXE2QM9/eX31bX
	 7/mj+YsvLc4qByeAQZE7fCSpwEwgh7+iG+zXFW5bFozXEprC1InymMLuaT97xwL1+nGKg
	 H7ojX46pMM5RIdIazX4mYJ/X7k0/QnsfAbirozVZ5sFjwOcrrZdI4wr0K6cbORU/kAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=3DR7AEmq;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 323AE606A339
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 08:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 323AE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=3DR7AEmq
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-498f5fa5103so6794494f8f.2
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 00:17:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796113043; x=1796717843; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YBLMt5LOMajnafZwYB7FvgVP6mT9Z3nlPB/Da2++A/o=;
        b=3DR7AEmqruPhgXwBz4Rl8jwdetFr5vSpbQjUY6+I4dkXo42TTiJhEJaaar73dG9BwM
         QZ1fPucBvAwDdAivDLS6lGVcL8AiySTLZUXUj2SVHq4U8HOYrMj/UF9RFj7L6x5vasLp
         AcWBiHSekW+4tav1MiWUITgOFDi7x/xL0awQ1YQCMVqj4jhGCvusvt4cfnpb03KcPLJd
         dNijPylKDWipcKioIDaZ3IDt3WoJbEYFftyuKfF/cKgvtBtSiUdRcXCfAP2sId+VnHTB
         OZuYjfkPgoljrFuJ1CIr/x+x6eMc4MM1iEi0ZvVzBVS5WLnx07gwvrJOamIRWRSty5+t
         wDfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113043; x=1796717843;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YBLMt5LOMajnafZwYB7FvgVP6mT9Z3nlPB/Da2++A/o=;
        b=VTDLdcT2sWYY0ZcfgzALOMmu/QqIb7UAezIbb8SOSlcI4lF9gnqdhRx6N7YCPENOvp
         yMyJG3PT+2xrPAYdXw0YUI6RJ6XHoBtWOL/ZWVE0R09DEoo4KF9vi/3HUhYQenY3YBH6
         NOVRGCbL/3gIa9Lh+o01cvZ7g8c+KP/n4p9UL/59KYlwkSz2bOKOHVHpHwiclYakzYFa
         1AKQ7Ohagf6efAKC9KT55qd92fUK0NM9SOVqz5SasmS1R+NthmqapiKNo5/PYGYH0DE/
         IvS+HNPB3mgrX5WtU8dHGEtPTNi5a66j1fcvf4+HoO42p4DOpglpOZQNxpTDmvDAYKwf
         BDMA==
X-Forwarded-Encrypted: i=1; AL+hErHnvVADbZW7SMwM1WXaHzd3OrICQ+w0KFetmp+GwW6ptkf36serRtJ91oyuXZh3WywY9xf7XyZ5hlY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9vx6G3WclBP6S5EKhex7PeeKiv4Fx59TnQ3VYeuoAJvlpF0v6R
	kRHH7MJQPRIvSEyWddrAKYRjmcCXPfxZNCcVSHXEAlaYvienWwPM6mKFlP+g3YickKtRH7hDFeE
	5EBoWHUw=
X-Gm-Gg: AZFdTZeVAnsvAXB98WJhzMm/ZijOO0Ybkq049c9xrHOJxdi4lONxlRz8ErRsdrbo6Cw
	6XP5M/DKjg8a76VkVAuAGNZwduGr/ryeCV4TtgwX5g4bmrjn0hyebW6rWR5CBbzxwBEC1a8VYGW
	D76H7yn31hH5q2Zt0ewvuamtgQ4666SvKSxxgftbIpFC8K3Gci444qJtElaMaueDiPcOw/7vQVm
	PbnIYO+fqv9vOWYVdDM23+jHlSS8fckf4V/G5NkhLDru2dgkWhub2rqrTFt7jjXc/mWy5nUSL3q
	RyG6YJtDCucFHNvJdUQf/gfkatWVyhuxbO09pMeRtiUJwmvH5XUJpy4kd2d3uLdYN9tMqb9b03P
	Lj4qyetOFaThHdzaQSOgmYyzg54TeDixUtczniLfBxq7/5CsdunULcwgaHgV0egu3b/cqphU0fk
	7ZijYGl2f2NZc0CP3IX6uK2rJobE+LAC844DwwLtgQdCfQN3e+B1vaw0skQXCk8DOR6dQQtLZ+L
	MKBCJNXmrmJExXuYI7ypuorUf9kx1TpNXmJ9axvVvwuiGcAaVY2iFR1nSTrmNtcFJJ79z2tXnxK
	PtvXwd9pXSSalQPZxtDJ/tS5knxTFd43qF6DymTgEawbLATfhUkXeC+jXJ06mzTr45I1OEMi39V
	PP/OazfNpiQ==
X-Received: by 2002:a05:6000:400b:b0:4a8:dbbd:69ab with SMTP id ffacd0b85a97d-4abb4f58c75mr69350147f8f.27.1796113042538;
        Tue, 01 Dec 2026 00:17:22 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c340df4sm78984722f8f.55.2026.12.01.00.17.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:17:22 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Tue, 01 Dec 2026 12:17:16 +0400
Subject: [PATCH v6 1/2] dt-bindings: hwmon: Add TI INA4230 4-channel I2C
 power monitor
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
Message-Id: <20261201-ina4230-v6-1-6b389e3b48bd@flipper.net>
References: <20261201-ina4230-v6-0-6b389e3b48bd@flipper.net>
In-Reply-To: <20261201-ina4230-v6-0-6b389e3b48bd@flipper.net>
To: Alexey Charkov <alchark@flipper.net>, 
 Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5551; i=alchark@flipper.net;
 h=from:subject:message-id; bh=CKxFKO1vDou3sDETXM/ZNOFj2a+yK6GDY3dog0XLavw=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTzNfXrPoqx9lNKdL2av+HYpHgWgxidyo9K/7h7G+dMY
 Pv1cfbLjoksDGJcDJZiiixzvy2xnWrEN2uXh8dXmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 0EjHWMeIgYtTAKb6jizD/6DsDHNu7a+zau/+utq8rfDB1r6eAAHvEiWG368mhB+YNYHhv2/von8
 +Whqu8zaImBXaVpk8ir8i8mLNMt+jzEnvCg6s4QIA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

Add TI INA4230, which is a 48V 4-channel 16-bit I2C-based
current/voltage/power/energy monitor with alert function.

Link: https://www.ti.com/product/INA4230
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 .../devicetree/bindings/hwmon/ti,ina4230.yaml      | 138 +++++++++++++++++++++
 MAINTAINERS                                        |   6 +
 2 files changed, 144 insertions(+)

diff --git a/Documentation/devicetree/bindings/hwmon/ti,ina4230.yaml b/Documentation/devicetree/bindings/hwmon/ti,ina4230.yaml
new file mode 100644
index 000000000000..40bf0841f1d2
--- /dev/null
+++ b/Documentation/devicetree/bindings/hwmon/ti,ina4230.yaml
@@ -0,0 +1,138 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/hwmon/ti,ina4230.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Texas Instruments INA4230 quad-channel power monitors
+
+maintainers:
+  - Alexey Charkov <alchark@flipper.net>
+
+description: |
+  The INA4230 is a 48V quad-channel 16-bit current, voltage, power and energy
+  monitor with an I2C interface.
+
+  Datasheet:
+    https://www.ti.com/product/INA4230
+
+properties:
+  compatible:
+    enum:
+      - ti,ina4230
+
+  reg:
+    maxItems: 1
+
+  "#address-cells":
+    description: Required only if a child node is present.
+    const: 1
+
+  "#size-cells":
+    description: Required only if a child node is present.
+    const: 0
+
+  interrupts:
+    description: Optional alert interrupt.
+    maxItems: 1
+
+  vs-supply:
+    description: phandle to the regulator that provides the VS supply typically
+      in range from 1.7 V to 5.5 V.
+
+  ti,alert-polarity-active-high:
+    description: Alert pin is asserted based on the value of Alert polarity Bit
+      of the CONFIG2 register. Default value is 0, for which the alert pin
+      toggles from high to low during faults. When this property is set, the
+      corresponding register bit is set to 1, and the alert pin toggles from
+      low to high during faults.
+    $ref: /schemas/types.yaml#/definitions/flag
+
+patternProperties:
+  "^input@[0-3]$":
+    description: Optional subnodes for four input channels. Each subnode
+      describes one input channel. Input channels default to enabled in the
+      chip. Unless channels are explicitly disabled in device-tree, input
+      channels will be enabled.
+    type: object
+    additionalProperties: false
+    properties:
+      reg:
+        description: Must be 0, 1, 2 or 3, corresponding to the IN1, IN2, IN3
+          or IN4 ports of the INA4230, respectively.
+        enum: [ 0, 1, 2, 3 ]
+
+      label:
+        description: name of the input source
+
+      shunt-resistor-micro-ohms:
+        description: shunt resistor value in micro-Ohm
+
+      ti,maximum-expected-current-microamp:
+        description: |
+          This value indicates the maximum current in microamps that you can
+          expect to measure with ina4230 in your circuit.
+
+          This value will be used to calculate the Current_LSB to maximize the
+          available precision while ensuring your expected maximum current fits
+          within the chip's ADC range. It will also enable built-in shunt gain
+          to increase ADC granularity by a factor of 4 if the provided maximum
+          current / shunt resistance combination does not produce more than
+          20.48 mV drop at the shunt.
+        minimum: 32768
+        maximum: 2147483647
+        default: 32768000
+
+    required:
+      - reg
+
+required:
+  - compatible
+  - reg
+
+allOf:
+  - $ref: hwmon-common.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        power-sensor@44 {
+            compatible = "ti,ina4230";
+            reg = <0x44>;
+            vs-supply = <&vdd_3v0>;
+            ti,alert-polarity-active-high;
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            input@0 {
+                reg = <0x0>;
+                /*
+                 * Input channels are enabled by default in the device and so
+                 * to disable, must be explicitly disabled in device-tree.
+                 */
+                status = "disabled";
+            };
+
+            input@1 {
+                reg = <0x1>;
+                shunt-resistor-micro-ohms = <50000>;
+                ti,maximum-expected-current-microamp = <300000>;
+            };
+
+            input@2 {
+                reg = <0x2>;
+                label = "VDD_5V";
+                shunt-resistor-micro-ohms = <10000>;
+                ti,maximum-expected-current-microamp = <5000000>;
+            };
+
+            input@3 {
+                reg = <0x3>;
+            };
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index e7652ab2061a..5aed784b245d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -13166,6 +13166,12 @@ S:	Maintained
 F:	Documentation/hwmon/ina233.rst
 F:	drivers/hwmon/pmbus/ina233.c
 
+INA4230 HWMON DRIVER
+M:	Alexey Charkov <alchark@flipper.net>
+L:	linux-hwmon@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/hwmon/ti,ina4230.yaml
+
 INDEX OF FURTHER KERNEL DOCUMENTATION
 M:	Carlos Bilbao <carlos.bilbao@kernel.org>
 S:	Maintained

-- 
2.56.0

