Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535519;
	b=xaI9w1EBvPggB3hjQHjrO8rwIJXegncimcLdbIyk1cd4Cs0BYGD1WhY6CHJGeJIDxuUH
	 FmmQ1Pp1/nd1AePthJPqfd4qkipEfxok+7j0ygOK32mSoG76NT1rwY0/ueUHDJoiSDtoo
	 qAgOHEuJ0V+hkrXoTgTh8sDRsQLOYHwMtja3AJiuizoJlZEkLXxSInIXnTk7ZIgCiQdTC
	 VMEDwVLlW2pWU30sm7JJNl/16uhC0JIQJq7p3GvYDX7MjngFLwZllU3cdPvn64j3KQND5
	 i7w+plXnnwe4pB52svqTKbLRMHeYxbxAC2p6iwTQgF2RJIu2p9X9P0y8+6Pc4k4lDFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535519;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=Z/r2dnUgl36G/TKTY3vC3mClq1n5yqUK8hStrclG20g=;
	b=EWiAwzrxX/AnFUQAD4mu5/YzcFdm/76z7BZViPY7Ha4HYXx2nB/dLbSPoEa8eke+4++I
	 3YHBe2op8uEDgT+JEQmth4r+syiz8obsyG6lp67f+77mVBt/frgcriZbWNiCGHWCj3FI9
	 a3NdvJVhDxIjEMuWdKr2hVq3Xs62BJv8KuED1lmqQ/7RjJGDk0Pzh+qS7RXJ0N5AapSAa
	 B2wQSj/seY1lkWlzD/YSg6jwAHaPCm/fkgIuMX81X9/aeMrccxEeM7E6BgIj58gQusV1I
	 UT/OSkxDJiHxg2wgiYRxxy3rKvwGFfqLLkfPdiE54EtiE9P4d0Xp/euSCfppi+Ilxng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CsCBM+dP;
	arc=none smtp.remote-ip=209.85.217.97
Received: from mail-vs1-f97.google.com (mail-vs1-f97.google.com [209.85.217.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0924C606A695
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 19:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0924C606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CsCBM+dP
Received: by mail-vs1-f97.google.com with SMTP id ada2fe7eead31-7db06eacdd2so378357137.2
        for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 11:25:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535518; x=1798140318;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z/r2dnUgl36G/TKTY3vC3mClq1n5yqUK8hStrclG20g=;
        b=Kxn6/SpWSpOMZ/lG1Wx3hQ/dT1J51k1AA7hCnnMt3cFCQfOKwjt2Qxdoh4lQIyg9Xq
         qqZoMNDr32xq3YT10tRtbxFhE0yjNH3pxixVOOOYqdazkcnuVbTii1CtlJng5kItABt1
         UaG/w2Dhm1zyZf2CwAjhq2xFvSIslqB1RTUzbDz5jQfnQOVMfyk6w4wu4anthTxGyhUO
         pmWDWVA8MuAObNB4usfuFAaLwKADmG3LEyErv8VRUiT65kYeTGpNFS/h5uRwRWGLD28W
         uDabgREHOfQm94by7wrLBFtoxvGK5Eo7OD+DjCVvXDqZ4a23bCynmZeZEUqE5zVtQ3M0
         uoew==
X-Forwarded-Encrypted: i=1; AL+hErEpwFzRhbwMRCzE/5pRFiVyR+58skM3bqbXWoX8/rdSd0+axg0ZqoWt7ChqlwwDdgB3W8NpXTl+W+M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHO2Z4wNce4HKyyb3NjzBkh2F/gvOhA7yFOtSa0Wictqjtg4cPu
	833xTI9cF5lFCugvS/JQ3hqdtHM76wc5xc3qsQWJJrcr95yP4LARZbfTLCmKXRFdGku4bcAhkWc
	+aNl6+JmQ2MjmMqYCjbsqMHoq+OUJOguRwB0bPJqJ5nBRiWRUaPIWbT60j2KUzwRa2y3zjdfYUW
	eU9ihIGfvmAKZjeWT8Gy7FSKY9nbtrAooeqQJoLWWmD/SRYZuAPq1oHkeTxOVLA8xlXAcQwsZ44
	V6wAed4Wye1AN5Xn+9H
X-Gm-Gg: AZFdTZdHQ0Kr/QR5mGk5OAv3AmFFnSfXNs0rL+XOc/ONu/Ra6TnP/cM/aEP3hqXs8XE
	ioInP4Dwng7XYTRcUw8JKcIoxWfIEL883JEa4KvrPzQon30LeZ4W0aFvertiV4thmmrDqG1l4G+
	a7LmFAqHo6klZks5gDybcggOhT8QIp+wu8iuXVa7+H83p9/nz7K6UpsfFf6CS9DCftOQ7AdGkDp
	jdCPFWq1nixEaEQm6wJx4opX8xu7ZF5+dlGe++/oybn4lM2V8V4gl1AGVsKVsmN1rKYYVhnMb1p
	Rl/QSmAJRTV50B0T3TnA3NXP4YZl6lAuSk5nUJP6+VVFPzxFbuBawvZZN2hzfUEJ5EjMeNxH3e2
	Kt9+PJIdIdEiXLYZPn/yZ4p5Yor5sM7UJqR4/415KeNJkV4GVN8cDEeQ0z52IteZy0Eq/63y2XS
	0J+P1VbjZ3a7oVML96fSvm/aOmpljKwto3RRFimy+hPL8gbqP3
X-Received: by 2002:a05:6102:3fab:b0:7cc:9d82:ae17 with SMTP id ada2fe7eead31-7dd6c1dfbf9mr1507178137.11.1797535517936;
        Thu, 17 Dec 2026 11:25:17 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-9a16fea7d68sm531661241.0.2026.12.17.11.25.17
        for <linux-doc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:25:17 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9210bbc04abso19879526d6.2
        for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 11:25:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797535517; x=1798140317; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z/r2dnUgl36G/TKTY3vC3mClq1n5yqUK8hStrclG20g=;
        b=CsCBM+dPLKSNKRp1rTSwSqc05T3i0n3tup1fJHmJ6gDRqGuUSGiEBkUMI6/b/4Ramu
         wBoBGXXGDii03Mk0UyWpCk2LlRYBHqNpprx/JbGZeBUQRgdLIPcwZr2JYz0Q66sEYxsE
         0mPUhgyNVW5uu8u+q3+0M86veinmF5F8X0ok4=
X-Forwarded-Encrypted: i=1; AL+hErEaE2s5/15oUT8RHWAMjpEx8wgg+Wyaj0wB2hWDzGsoaRxwdO52y8gK9ultZpZaJIHydi09KBbY9XI=@vger.kernel.org
X-Received: by 2002:a05:6214:1942:b0:924:4a58:456a with SMTP id 6a1803df08f44-924534e3c5cmr57367986d6.39.1797535516894;
        Thu, 17 Dec 2026 11:25:16 -0800 (PST)
X-Received: by 2002:a05:6214:1942:b0:924:4a58:456a with SMTP id 6a1803df08f44-924534e3c5cmr57367346d6.39.1797535516308;
        Thu, 17 Dec 2026 11:25:16 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bea5bsm50486466d6.4.2026.12.17.11.25.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:25:15 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	andrew+netdev@lunn.ch,
	bcm-kernel-feedback-list@broadcom.com,
	conor+dt@kernel.org,
	davem@davemloft.net,
	devicetree@vger.kernel.org,
	edumazet@kernel.org,
	f.fainelli@gmail.com,
	krzk+dt@kernel.org,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	pabeni@redhat.com,
	rafal@milecki.pl,
	robh@kernel.org,
	andrew@lunn.ch,
	bridge@lists.linux.dev,
	corbet@lwn.net,
	coreteam@netfilter.org,
	fw@strlen.de,
	horms@kernel.org,
	idosch@nvidia.com,
	jonas.gorski@gmail.com,
	linux-doc@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	olteanv@gmail.com,
	pablo@netfilter.org,
	phil@nwl.cc,
	razor@blackwall.org,
	rdunlap@infradead.org,
	skhan@linuxfoundation.org,
	willemb@google.com
Subject: [PATCH net-next v4 1/8] dt-bindings: net: describe the Northstar flow accelerator
Date: Thu, 17 Dec 2026 11:24:50 -0800
Message-ID: <20261217192457.2164510-2-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217192457.2164510-1-florian.fainelli@broadcom.com>
References: <20261217192457.2164510-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Describe the BCM4708/BCM53011/BCM53012 accelerator register resource and
the GMAC2 consumer phandle. The accelerator is inline on switch CPU port
8 (IMP0); GMAC0 and GMAC1 bypass it. Document the additional port 5
(IMP1)/GMAC0 CPU connection for exceptions that cannot safely traverse
the inline lookup. Keep existing boards unchanged unless their topology
explicitly opts in.

The accelerator registers belong to the AXI MAC + flow accelerator block
and sit in the 4 KiB BCMA window of the GMAC3 core, outside of the range
described for the GMAC3 node. BCMA GMAC nodes have no compatible string,
so select the controller schema when the FA phandle is present.
Describe the complete node using the common Ethernet schema, one
required register range and the optional MDIO child. Reject unknown
properties and inherit the common Ethernet node-name constraints;
document GMAC2 eligibility without encoding its unit address.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
Changes in v4:
  - Rebase onto current net-next/main and add Rob Herring's Reviewed-by.
    Keep both binding schemas byte-identical to the reviewed v3 version.

Changes in v3:
  - Address Rob Herring's review by replacing the FA-only fragment with a
    complete BCMA GMAC controller schema. Reference the common Ethernet and
    MDIO schemas, require one register range, and reject unevaluated
    properties.
  - Remove the exact ethernet@26000 node-name constraint and use plain
    descriptions. Keep the GMAC2-only physical connection documented and
    add a complete GMAC example.
  - Validate both examples, 176 GMAC nodes from 44 existing Northstar board
    DTBs, standard MAC/NVMEM/PHY/MDIO properties and malformed cases,
    including the old unknown-property acceptance reproducer.

 .../bindings/net/brcm,bcm4708-fa.yaml         | 52 ++++++++++++++++++
 .../bindings/net/brcm,bcm5301x-gmac.yaml      | 55 +++++++++++++++++++
 MAINTAINERS                                   |  2 +
 3 files changed, 109 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm4708-fa.yaml
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm5301x-gmac.yaml

diff --git a/Documentation/devicetree/bindings/net/brcm,bcm4708-fa.yaml b/Documentation/devicetree/bindings/net/brcm,bcm4708-fa.yaml
new file mode 100644
index 0000000000000..69dcfd060589b
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/brcm,bcm4708-fa.yaml
@@ -0,0 +1,52 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/brcm,bcm4708-fa.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Broadcom Northstar BCM4708 and BCM5301X flow accelerator
+
+maintainers:
+  - Florian Fainelli <f.fainelli@gmail.com>
+
+description: |
+  The flow accelerator is part of the AXI MAC + flow accelerator block, which
+  also contains the four GMAC cores enumerated by BCMA. It is inline between
+  GMAC2 and switch port 8 (IMP0); GMAC0 and GMAC1 bypass it. The GMAC2 BCMA
+  Ethernet node references this register block through a
+  brcm,flow-accelerator phandle. Miss packets carry a prepended accelerator
+  descriptor in place of the embedded switch tag.
+
+  The registers are in the same 4 KiB BCMA window as the GMAC3 core (the
+  loopback port of the block), above the 0x800 bytes that the GMAC3 node
+  describes. The accelerator is part of that block and has no clock or reset
+  input of its own in the device tree.
+
+  Switch port 5 (IMP1), connected to GMAC0, provides a second CPU path for
+  exceptions that must bypass the accelerator, including TCP control,
+  low-TTL and oversized packets. Describe that CPU port with an ethernet
+  phandle to GMAC0 and an internal, 1 Gbps full-duplex fixed link in the
+  switch's ports node. Port 8 remains the data connection to GMAC2.
+
+properties:
+  compatible:
+    enum:
+      - brcm,bcm4708-fa
+      - brcm,bcm53011-fa
+      - brcm,bcm53012-fa
+
+  reg:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    flow-accelerator@18027c00 {
+        compatible = "brcm,bcm53011-fa";
+        reg = <0x18027c00 0xc0>;
+    };
diff --git a/Documentation/devicetree/bindings/net/brcm,bcm5301x-gmac.yaml b/Documentation/devicetree/bindings/net/brcm,bcm5301x-gmac.yaml
new file mode 100644
index 0000000000000..ecdfda56fb51e
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/brcm,bcm5301x-gmac.yaml
@@ -0,0 +1,55 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/brcm,bcm5301x-gmac.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Broadcom Northstar BCMA Gigabit Ethernet controller
+
+maintainers:
+  - Florian Fainelli <f.fainelli@gmail.com>
+
+description:
+  BCMA enumerates the Northstar GMACs, and their nodes have no compatible
+  string. This schema is therefore selected by the brcm,flow-accelerator
+  property. It describes the Ethernet controller, including the optional
+  inline flow accelerator connection on GMAC2, connected to switch IMP0.
+
+allOf:
+  - $ref: ethernet-controller.yaml#
+
+select:
+  required:
+    - brcm,flow-accelerator
+
+properties:
+  reg:
+    maxItems: 1
+
+  mdio:
+    $ref: mdio.yaml#
+    unevaluatedProperties: false
+
+  brcm,flow-accelerator:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Phandle to the BCM4708, BCM53011 or BCM53012 inline flow accelerator.
+      Only GMAC2 (BCMA Ethernet core unit 2) has this connection.
+
+required:
+  - reg
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    ethernet@26000 {
+        reg = <0x26000 0x800>;
+        phy-mode = "internal";
+        brcm,flow-accelerator = <&fa>;
+
+        fixed-link {
+            speed = <1000>;
+            full-duplex;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 592552cd8bee5..d5c9d5914c9c2 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5675,6 +5675,8 @@ R:	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
 L:	netdev@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/net/brcm,amac.yaml
+F:	Documentation/devicetree/bindings/net/brcm,bcm4708-fa.yaml
+F:	Documentation/devicetree/bindings/net/brcm,bcm5301x-gmac.yaml
 F:	drivers/net/ethernet/broadcom/bgmac*
 F:	drivers/net/ethernet/broadcom/unimac.h
 
