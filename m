Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952259;
	b=CNMQmgt2Dd/vy/pvi5bENKOITnRn0mEA2HVS7/fQSu2M+0wQWzAxD8pBTURHWFjlALad
	 Iz9zoKLNrhlIfcxXQbWLOkwB0MngNw/OfuWgGvsECJ5idFG3/OtDPZECA1Iu0jAYAwv9h
	 F+221xnFv6tOb+lgx4BtK2Bt4LgVmCTcAMcfQv8Dgkc1X4CYPolYnmJWg0Yc050rgV0YW
	 EFAfEEaV3H3XOUIQDqaGcn7EBl4EzopXyA26U7+zBvl7BUYqFdpAGRwk45tibHqrnm9j0
	 B5nUCaeLsqtuLFDsg8Q5czanmkogrMZTQUeEwFdWmxpSCa2Yv0M6yhFLJVT4P0jz/cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ddxZsXCeqw+0jgWQucJqtSUk4G/D5iTjYdy3ouKrvMI=;
	b=1WoajaGuyIJ2NVhLWroh2yMtsV1m/xtQsbg16RYYxzMnGfER8m/oLBy1iSjv3DJOXLRY
	 VWeFWR4mEQjOKo1GTUbpXET/ZAgKuuaHtxzxt/TUcOcy7X1R5EwrVGrfDX/Sl2aYTDQQj
	 X/aHAwLdnHpB36mbt5fd2Epx6CbNKsGWC8Af0wN4DpHjl9l9KY91MIXzMc1IJESxK6RY0
	 AZYTJ9LJYH+Umhi5FqOnrYcuJL6lePZVrCkQRpbXFKUlhGFSz35Bq2HqcGeZGDymzJmxK
	 nDf5+eXPBX4sAX9qgQbdTmWdkG6D16W1kzDbqiiNKh+k7J01Ae04nfpisGvgQCZMfAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qXtszEpA;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B7060A3838
	for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 11:37:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90B7060A3838
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qXtszEpA
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a358881793so4980369f8f.0
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 03:37:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952253; x=1796557053; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ddxZsXCeqw+0jgWQucJqtSUk4G/D5iTjYdy3ouKrvMI=;
        b=qXtszEpAttGFNfablC9IInPaVOiphwY8L5TeOX0NB+s5mo5MmCQmpR/BMU19a0QiSB
         OvoQFdKDAAQ1BfacI5DhkdyE94iZg4VpxCo3DFEoZX4FFfvVdNTp41sSm0FZBRzLuatX
         /Rq9sPsrUdSptRd0dynE0frwt2XACWGCKS2YvmRuj6HjbU20P+c0HoIO7INlRn2fvP3B
         k4h7tqripw8SxoesHIdyKW8+5mEvbQodxn5X1X1W4mECoeQXYZZhT2JRyjlgjEllVrRC
         CkOYTsVWKjTK/S9hpv76i2/57fHW9QBm7PQ+vBwKsHaKXoOHCx0tzplRYsRRkFURbXlO
         +xFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952253; x=1796557053;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ddxZsXCeqw+0jgWQucJqtSUk4G/D5iTjYdy3ouKrvMI=;
        b=uCE18BpYc7pGH52hWKM4bI6ihtPpqw1B9sf8O3YrMTxKMaj+RmGzASWnP005bEbium
         JvyMVN1znGM2gC0E9lT8FcbEfv24odGVzJtNPLs4cC3+ytlUTN/m40MzggUhYGpN1a7S
         fsWMcuETkgcTC/jXrEDwbKBg+8GzEOsEPmLQSrcsmwkWep+qFDIKmjtXAWt3Fz9foM2A
         aSpxLp6GOVB7TEret4FeePyIxAGMeiHrLdpNSB4TbA/ga2E3oqMXNEQLW6NQYIOS8ES2
         kEfBNeEXQCWA5tVFXH/j99T/NKjn4zJZF9Z9jwKToq+7G/rxouH96h70ED9nQlBtwfqB
         4VrA==
X-Forwarded-Encrypted: i=1; AL+hErFCcLP7frvYM1cYqv9CsYV9cAeRa43luZBfJ9JnEVAUmJAj4G7O8a0WayKgjfwlO0osGtuU4FEdHQI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8wcm63DJSdGf5FQ/h0LFO0MbjTEThDVbZ0h6QkyaQpK2X0N4lz
	OMlHwCFEe7m1Bq1jTh0Jqpvu3WoWHKyjTeS7MEJ7q6h/wYNw/2jgTHM/KCjWOmrALCE=
X-Gm-Gg: AZFdTZeoN5ItjjPJxFoipIWAvWfN5KeiRAiMhaJdTkptc7QG9418p5ha+b/dEZKCn9h
	xjH3EozvYHpo2pMvGKHhLJeBQjfbvKL8qACXJ+J0ErT+lmsQBEKiskBUgIed4aXCqOjDRAWsGaC
	AtKX2ECs5tVk9Vh3cEOHrWOioRGuK75O0Kp0Yx2eqWY8S1Z3ys7cc7gKi/APPfCLHQ0I8NERIPs
	L4AVNOOR4JE16oJJXaM6N6Om1ygcq/nt688QPAN3Sn/RVzC4aeE3MXl7nbGMTp/iZEgGZKT0xJP
	L126IHPhz1/rD+djOaK3x641RnFjN3LyDlf4hTUuplEFrB/jQG1FNp/4EFiYqJHPUdnPt4Qm86W
	/lgx5YM/UjvSWAZSS/gTCKa/dsavDa0AiEt3atPOahlbcWMSf9NwcGUtcpaWrxHABsHarkJ7yci
	DFfXoQPBJh+2yN02mkfm0K3AldcE5lIegdMvK/Nr93Szf+DLy9r5iAL1HSbLiBwQQMmGnqB8UuB
	algOSAMtLjG0qr7YdQoCADdUogLekSZPxtYJERw6CCUGmInnCAs1L8+qZXGiCOgUTA41OcfLbzq
	wzgV8eTyvUaIJuc1aaQjPYxXsdAaTKcD7Qi0UBri6nIou9QGrwFMUA91XFxRrhJ9MR/eE3c5ai0
	OCqNDr9UnLEns23BOucIdUiT5gFQj8zHdjTWztfjT0USYAdNuDBYocgikBHzm+jvLsFNqK/s=
X-Received: by 2002:a05:6000:4a0e:b0:48b:451:4f19 with SMTP id ffacd0b85a97d-4abb7971c1dmr56505853f8f.51.1795952252982;
        Sun, 29 Nov 2026 03:37:32 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz. [46.135.55.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:37:32 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:46 +0100
Subject: [PATCH v4 13/14] arm64: dts: ti: k3-j722s: Add the AUX L2 SRAM and
 DRU regions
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
Message-Id: <20261129-thames-v4-13-003b1e3365bf@tomeuvizoso.net>
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
To: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
 Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, 
 Andrei Aldea <a-aldea@ti.com>, Chirag Shilwant <c-shilwant@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Markus Elfring <Markus.Elfring@web.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, 
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
X-Mailer: b4 0.15.2

The DRM accel Thames driver maps each core's auxiliary L2 SRAM and the
DRU's channel registers into the Contexts it creates, so the DSP nodes
carry these two regions besides the L2 SRAM, and the bus gains ranges
for them. The auxiliary L2 is 256 KiB of SRAM in a 512 KiB aperture; a
read past it faults, so the reg entry covers the SRAM only.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
---
 arch/arm64/boot/dts/ti/k3-j722s-main.dtsi | 16 ++++++++++++----
 arch/arm64/boot/dts/ti/k3-j722s.dtsi      |  4 ++++
 2 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/ti/k3-j722s-main.dtsi b/arch/arm64/boot/dts/ti/k3-j722s-main.dtsi
index 5a5b9a1bfd9e..b6c951a1dd74 100644
--- a/arch/arm64/boot/dts/ti/k3-j722s-main.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-j722s-main.dtsi
@@ -385,10 +385,16 @@ main_r5fss0_core0: r5f@78400000 {
 		};
 	};
 
+	/*
+	 * The auxiliary L2 is 256 KiB of SRAM in a 512 KiB aperture; a read
+	 * past it faults.
+	 */
 	c7x_0: dsp@7e000000 {
 		compatible = "ti,am62a-c7xv-dsp";
-		reg = <0x00 0x7e000000 0x00 0x00200000>;
-		reg-names = "l2sram";
+		reg = <0x00 0x7e000000 0x00 0x00200000>,
+		      <0x00 0x7f000000 0x00 0x00040000>,
+		      <0x00 0x7c460000 0x00 0x00020000>;
+		reg-names = "l2sram", "l2aux", "dru";
 		resets = <&k3_reset 208 1>;
 		firmware-name = "j722s-c71_0-fw";
 		ti,sci = <&dmsc>;
@@ -399,8 +405,10 @@ c7x_0: dsp@7e000000 {
 
 	c7x_1: dsp@7e200000 {
 		compatible = "ti,am62a-c7xv-dsp";
-		reg = <0x00 0x7e200000 0x00 0x00200000>;
-		reg-names = "l2sram";
+		reg = <0x00 0x7e200000 0x00 0x00200000>,
+		      <0x00 0x7f800000 0x00 0x00040000>,
+		      <0x00 0x7d460000 0x00 0x00020000>;
+		reg-names = "l2sram", "l2aux", "dru";
 		resets = <&k3_reset 268 1>;
 		firmware-name = "j722s-c71_1-fw";
 		ti,sci = <&dmsc>;
diff --git a/arch/arm64/boot/dts/ti/k3-j722s.dtsi b/arch/arm64/boot/dts/ti/k3-j722s.dtsi
index ca10c6904b69..6c0d2ee94290 100644
--- a/arch/arm64/boot/dts/ti/k3-j722s.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-j722s.dtsi
@@ -185,6 +185,10 @@ cbass_main: bus@f0000 {
 			 <0x00 0x78500000 0x00 0x78500000 0x00 0x00008000>, /* MAIN R5FSS0 BTCM */
 			 <0x00 0x7e000000 0x00 0x7e000000 0x00 0x00200000>, /* C7X_0 L2SRAM */
 			 <0x00 0x7e200000 0x00 0x7e200000 0x00 0x00200000>, /* C7X_1 L2SRAM */
+			 <0x00 0x7f000000 0x00 0x7f000000 0x00 0x00080000>, /* C7X_0 L2 aux */
+			 <0x00 0x7f800000 0x00 0x7f800000 0x00 0x00080000>, /* C7X_1 L2 aux */
+			 <0x00 0x7c460000 0x00 0x7c460000 0x00 0x00020000>, /* C7X_0 DRU */
+			 <0x00 0x7d460000 0x00 0x7d460000 0x00 0x00020000>, /* C7X_1 DRU */
 			 <0x01 0x00000000 0x01 0x00000000 0x00 0x00310000>, /* A53 PERIPHBASE */
 			 <0x05 0x00000000 0x05 0x00000000 0x01 0x00000000>, /* FSS0 DAT3 */
 			 <0x06 0x00000000 0x06 0x00000000 0x01 0x00000000>, /* PCIe0 DAT1 */

-- 
2.54.0

