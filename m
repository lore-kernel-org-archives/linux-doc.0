Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287652;
	b=ap8BguiMAS0bQPKdrGAQqZdxqMaHntkk7aiTUV1OVlClyB1xB3APcSuhXZTWbGQ0G8kp
	 MfXxtEjThvs4Gkr0zd4RZlzx8Akahxu7jklIe7VCCM4Kwo4AuhOoQ+oiiRoUAx29AjZRO
	 oH9WDIo37rOWRlzFHruG4Ys7PpcJI4EVWMWMW151yroAZxZtowIT2x9bYsxin8qKBMpu1
	 WzNNToszUAXPRT40AknC+DGcjzgA3F6p9Rd0H1eFpXV/zxMdzPugfJyA7MqB0BxAzhRIb
	 BM42xmOeVn8ZAc/Z728+MazZRZH+nr8g+p+ygRZMtU2+b70UxZ7Hni/xG0I5TsSVSLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AwyoNkHSRvgiYpAi9FDJ/zsqLpLv1LzN+ODE6vCRfaI=;
	b=dpy2YSbHtbKb4qXJnG9o5cC1DrePaZ7iQ8/jrLoRu97cjXddgOe+QgRm/sxqndAB0k1J
	 gNGPhPjbGF414ZxOZC8XcS3TTt+Gj3KZux0mMe6lJkWFm82HXdUddTkc0mDTMsG2ACuzh
	 ZHHQ9nW8uM4kmqYQF8i70p1rr4IHfofhNo+ipcBo2eHK08vjf/vnfPfcRceOJZWPk8b16
	 Mmi4dyJHRn0/C2DmgwmJKBboTiTrHdjZrmIA3U6JEhyxJQX2gzVIlm/FwKcOBK/qcl4n/
	 eQ/EtoVK4VkJjvk4N4yEYcztodatD6Kj8u2gcpxHOH9j/7oxSPoUmSGmT2ev1KmXrCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DSDgVXAH;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E549606A32C
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 08:47:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E549606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DSDgVXAH
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b5489c6b26so2930645a91.2
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 00:47:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796287650; x=1796892450; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AwyoNkHSRvgiYpAi9FDJ/zsqLpLv1LzN+ODE6vCRfaI=;
        b=DSDgVXAHryAMlQwGuxRqy2eBkCK/OxC/Pqv/e/r0BUGm6VgMthw/Qfl/V4ZriW0tii
         YamNfbPse8/Ayl44ftYa6L4o5oetEPTP6wu/ErEEuA85n2wUyF/X/W4+g5qfLMNArQCb
         FtMb6rI1v7xK2uqxc2A4IUmHXXgUNI12+yIUF0TXh//+e9ffC8SboNDqMLTLX14q35TQ
         jivejrQbk3QBl9Yc1W/f8mDIw8NE2vPHB2hQ5waZQqRAwtznMrFVP6htuPo4GatntwfE
         bx6LyaZFyHBxup+4If8hC79mUvtBd/SVtcSkH9TFd69AqkWbrW2Ci2KreGBupi/0gLMm
         GNSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287650; x=1796892450;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AwyoNkHSRvgiYpAi9FDJ/zsqLpLv1LzN+ODE6vCRfaI=;
        b=Uejr5+YpftGStfomcQfDSxo3ck/vRpgfeDRymrdn3zz25PFWTAq3Vy+4LX9FSnFnh/
         jT9SPkno7F1wH36Yt+ykubTZG1Cn3qyT6lPrjP9B2Y4vfdAxYapAe9wHUsWD43pWGbRw
         Sou1bBiEBmatoBdgWPI0OHKcqxYbhHsHke5F7ahiCUoD3NAjZpjYr0KeQyMQ7roJn2kR
         fekVWtpGLhCM6L9DhCs5KIFFrYDu+rmm38EZGQOweBzm792mo87iHzIsbIQ82Eu6JHBS
         k7j37Wbyf0ND1FqXyqKv/rBXKebr3qrpDMHEkkbfX0L1i9aqkVUEiHbmS1Ty4jdUdz5T
         Gfag==
X-Forwarded-Encrypted: i=1; AL+hErHYjfL0bmFpY0OTl9+9tYvvc12jZGmxkVNfEFkPrqcISezlDPGlhZlYZXWa32wiK3wG4fHavE2eaVs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tMPw6ZI3H7kPtxW3kcDyTGcyuFtYrlk5xje9Z9sxRoGIm/cEe
	qKe73g2t1BvBhUKusqDfcuRnQ01lGdh0lh2aBiVoVvqBJGx/hwc/QtZl
X-Gm-Gg: AZFdTZd9ubb5u4JZ4poGQ5QFOf42jttrR7BIbygP5BFwWzV7r0DXSHazyKmP5HgdbPS
	dafcaJ/LmL3CdIEJCSCfei/8JkagwiUYUurh808mF/3qbLL4szPGwYSF2V4256L2RWk776zS+cP
	RKx7RUGdA+uoGz04/tDkpqJ5uUfOYt/VCAB3Inzx3pbDlQ4/kbZhp9NedkKup/pItsUkUaBTqOl
	+S+QDvnoNzrXj+9wYHvBPQUll16enz1TSfiiMDgjFMfCYPPavVTWZKeTaGfeZzfJk9so1UFdL/t
	JiGU1GjUrJ6T93EKER2FqTyGOJ/jepTH4jcjPiQEOOq0W5txIhGgTO8EAdeGfdj5aLcX051YEuI
	5293a6SUJ+jGmKLCexZqupSEM1geYqgOpQgWq2ThiffX41HZKnxhyTXHxzQ80I6Ry5NHQme7ipf
	pECepxz21ItGyEhO8Z0k4qVuRNbAuE4l1NHfP3jptro8+e7Dy4G+tAtcp55M8KzV44vRTA6i4Fc
	9ekwtEAIEv53n9mA67ZCDvKcX/pEp9BiH2gU6Jk8YSOV8W/5mp9fzd7Bo0o6Nk8hmuBZ0pIstl2
	hx1h+QKoO1ys/q31DLe9Z1bzlCj0dutZ5tIDcVMBfj56yHLkeDI1tFe5NOqIhDk8M+9aFaO4HUf
	VsiIoM46+GXPGCH1xrwCYuOWu6sIrFoY4
X-Received: by 2002:a17:90b:17cd:b0:3b0:ce1c:e74f with SMTP id 98e67ed59e1d1-3b41c8fe346mr41701242a91.27.1796287650416;
        Thu, 03 Dec 2026 00:47:30 -0800 (PST)
Received: from cs00-MS-7C09.. (2001-b400-e350-ead7-f2f8-9ae3-fb38-7c5e.emome-ip6.hinet.net. [2001:b400:e350:ead7:f2f8:9ae3:fb38:7c5e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d486efsm3237475a91.9.2026.12.03.00.47.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:47:29 -0800 (PST)
From: hsyemail2@gmail.com
X-Google-Original-From: syhuang3@nuvoton.com
To: Conor Dooley <conor+dt@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>
Cc: devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sheng-Yuan Huang <syhuang3@nuvoton.com>
Subject: [PATCH v1 1/2] dt-bindings: hwmon: tmp401: Add Nuvoton NCT7719W
Date: Thu,  3 Dec 2026 16:46:34 +0800
Message-ID: <20261203084635.5694-2-syhuang3@nuvoton.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203084635.5694-1-syhuang3@nuvoton.com>
References: <20261203084635.5694-1-syhuang3@nuvoton.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Sheng-Yuan Huang <syhuang3@nuvoton.com>

Add the Nuvoton NCT7719W compatible to the TMP401 hwmon binding.
Disallow TI-specific properties for this device.

Signed-off-by: Sheng-Yuan Huang <syhuang3@nuvoton.com>
---
 .../devicetree/bindings/hwmon/ti,tmp401.yaml  | 27 +++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/hwmon/ti,tmp401.yaml b/Documentation/devicetree/bindings/hwmon/ti,tmp401.yaml
index f283b567d5b6..46f916c3a078 100644
--- a/Documentation/devicetree/bindings/hwmon/ti,tmp401.yaml
+++ b/Documentation/devicetree/bindings/hwmon/ti,tmp401.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/hwmon/ti,tmp401.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: TMP401, TPM411 and TMP43x temperature sensor
+title: TMP401, TMP411, TMP43x, and NCT7719W temperature sensor
 
 maintainers:
   - Guenter Roeck <linux@roeck-us.net>
@@ -12,7 +12,7 @@ maintainers:
 description: |
   ±1°C Remote and Local temperature sensor
 
-  Datasheets:
+  Texas Instruments datasheets:
   https://www.ti.com/lit/ds/symlink/tmp401.pdf
   https://www.ti.com/lit/ds/symlink/tmp411.pdf
   https://www.ti.com/lit/ds/symlink/tmp431.pdf
@@ -26,6 +26,7 @@ properties:
       - ti,tmp431
       - ti,tmp432
       - ti,tmp435
+      - nuvoton,nct7719w
 
   reg:
     maxItems: 1
@@ -75,6 +76,18 @@ allOf:
       properties:
         ti,beta-compensation: false
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - nuvoton,nct7719w
+    then:
+      properties:
+        ti,extended-range-enable: false
+        ti,n-factor: false
+        ti,beta-compensation: false
+
 required:
   - compatible
   - reg
@@ -105,3 +118,13 @@ examples:
         ti,beta-compensation = <0x7>;
       };
     };
+  - |
+    i2c {
+      #address-cells = <1>;
+      #size-cells = <0>;
+
+      sensor@4d {
+        compatible = "nuvoton,nct7719w";
+        reg = <0x4d>;
+      };
+    };
-- 
2.43.0

