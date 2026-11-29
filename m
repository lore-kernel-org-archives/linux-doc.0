Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952264;
	b=GjZ6JXi2F6lwPze/QIURBjbpdcLTERtCtJInO7nbhMXWLeRn4W+JsT0cfhgbtiG7Rkc1
	 4PSgFXf7uKDhwKWv/aUw68nVJ8FQBwDrX497hayjYBiPQtQhvCQFifrov7fhyAo/hLEAR
	 12HviO/P/moEHnUaY6VvGkAgO3Eg4sJVgWM3ZgzX9e2LuBFBhTQs+TZ9bYhqvDCVHZcla
	 XOCDa89CD9a6eY5v86Qc8E1P8Rj5kJn7qCNZuAQapz3QEKfaYmCEmNlAt1D9OsG0LDsHu
	 0/bI+kFjKRj09wk2JWDNzlQIUsnX3p3DWfi9NqonWvd+xxwI7AclhLgQCENBmYwM+BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=00s78g+IyrPlvsKp4G0WwwqwHfUMSLYuv3sKQP0hJA0=;
	b=w6X+CMt6079G3TzXao/TFraTp9x/Mts6KQ7+1FZMDLWqDS/jBviQBlNrxQvrVIvwkAEw
	 yz1Zk9dpErQcSHa2zvvQNdL/DTrji/aiMAgw1ky0O5/BJ90MH2DmQ2vDE5QVfNnHPg7wf
	 8lMcvj2wXP1N3Uy8o0RYeHmQU4JKPYvp2/LwC8nG9mlrZFCU/prTq2cFMfu7XbqK0s07T
	 rxSJ5lAjGZSR8Vmmk5xLGxuKvG4/2yy5TljMXIJYP7hCChKYaP97BqzlioYmk1I7ZdRL2
	 RAsRhk6J7Ely6ppEeKtW9Rqk7HMsbfAD29vz38vMiLU/V6OJ5KZjtMyCX0Ol2sodcHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oFeDmLI8;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92567606A680
	for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 11:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92567606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oFeDmLI8
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48e09aa5264so5549628f8f.2
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 03:37:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952256; x=1796557056; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=00s78g+IyrPlvsKp4G0WwwqwHfUMSLYuv3sKQP0hJA0=;
        b=oFeDmLI8mznGXOQH/gGfc8VVEZhuo0GTsiYBcU0ONxSw+dqmJm4+7LarCaQvE4frnj
         ZFunqRY+n2Dcd0JruWzxtRfLt43EBHcRGt5eBddkcchDFghNbqXHIhUqq16GdXjvlJuN
         elRYtTQwii2HbUhrHp8/WBuEhlMQ+CObJjotFoY5JjRq3fqj479rt3AmZ6fbNeDzlgqQ
         1oEcyjW15fX7HTrKWOlf4ivC5AjbAg6wXOtBJqdI1gaYXlW/Oir3N59LoStf1wOvqC1x
         qTP+4PrPD3nq5nHikqrgh+PXxMm7h0gohneL5nKFubSiyJ8W9L92a4pZKp2nFxLR2RjI
         pD7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952256; x=1796557056;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=00s78g+IyrPlvsKp4G0WwwqwHfUMSLYuv3sKQP0hJA0=;
        b=DV356BbDlMLDxBDxkeCNKDzsNQRJqitYv4j3kZbKsRkWO5RJ3GzTDrB4gKw/ua1hDQ
         5kyk5CUeq56yE+/E1kU1k76rPx5TTZZXINDNZnAd8ygmdwfdf/isJ68lazCjGNCBZqRW
         x4UBVgWIOo0WTb6idoLbXcMNFVRMvNfbVArpCKIq51WvIt/2kMcdISCo05hNkPk+y65i
         i6lEdgak1l5gyYXgMgPUtJtakLGmTvDhRKIFUpMk/zBHrSTsHo6up6YhyjcMokAH6MCW
         lsdUR+NCE2nlbtD7icNuIAs0QE2IjV0jKHovytonIMG6uuz98SdR4N3P5xAIctB8b4nj
         XkMQ==
X-Forwarded-Encrypted: i=1; AL+hErGoUhv23AlQv0KXZm0WZyBjsI/4WDngGB2mKv2ccCyLI9+UjxlAypqY9qTd9igtUKPHZAHgVfwY+PI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9BEs/E8rBqMd2V/dq8MyJfjRYXGMYcWzCYbrH626UylVQr6sKU
	//o7JsFOwqRSliQ3+gDlssXBXKQbIB9GVy8ZUTgIRagArk0LkaeR+Ia9EUv+Gc3fWtI=
X-Gm-Gg: AZFdTZdYMRJ5xA5nhJJa2Wl23jGU1Fu9BE5mwzXmO0AyH9fshz79fLHP3GCSl7t2CCO
	5xKEl3DtKDenysyMKVO8AJCt3Md8QmfKONNVwCRDGJFKoxwFArPPYXnWhwfuh1ZUa402XHaMjp6
	TMmufmSf8GGYZc8w2IClkZMXgXn5K4mUulj40bJaPuC/+cj1oRRG+F2gEHk5o1m5heTTOfg82e/
	BHBxPV0/ghKcji684XylrPJORCm94rrj+91o2o4IRvyFKBdowRN4QYsqpPW2PLM/20vKtjMXA9B
	R5fX2fNNwOyAvVLQhDhS4MkInvnt4hwM8fKM0XF4/zb6oNRztJ435zsUi4QiWtnrZDurwfVIGlo
	AAqeqe+hWPmNn/wHs5QiTfgg5+OO1W/PaUZoIPl9J7oc48UNQOhr+qlYvvDcenpP7RC2wKFZ6YU
	V06BGlBVJUFHxZ8sOGvhAMhjKcpgJlw0GqJjf31rndPn6EXj1Uk/u0f+y/hVOHJvJOLO9hbBfw7
	9v8z3WTfDAviPM9NmTEEe34oFVY9kP2G9LN/7uBLVebFbVg7hHnVt/+JH/i/bY1+dG4kOtcuo1Q
	wGdVbShzU0QNhhT3l12eYfoXURxIFw3uGwr5AP0B3aQHeu8lxxZ6FAbdP6thOCfcjMOBQlhP4cv
	83KB4rBKCukgQ78uYqv1yIIPuVYaxgdPa0tFsQ/koVsWU+xYPgQ==
X-Received: by 2002:a05:6000:41d3:b0:48e:d36:77 with SMTP id ffacd0b85a97d-4abaa97737emr58068157f8f.4.1795952256014;
        Sun, 29 Nov 2026 03:37:36 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz. [46.135.55.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.37.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:37:34 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:47 +0100
Subject: [PATCH v4 14/14] arm64: dts: ti: k3-j722s: Add second submailbox
 to the C7x cores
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
Message-Id: <20261129-thames-v4-14-003b1e3365bf@tomeuvizoso.net>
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

For firmware that uses something other than RPMsg for communication with
the Linux kernel.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
---
 arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi b/arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi
index a59c3648d805..611220ff2655 100644
--- a/arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi
@@ -86,6 +86,11 @@ mbox_c7x_0: mbox-c7x-0 {
 		ti,mbox-rx = <0 0 0>;
 		ti,mbox-tx = <1 0 0>;
 	};
+
+	mbox_c7x_0_client: mbox-c7x-0-client {
+		ti,mbox-rx = <3 0 0>;
+		ti,mbox-tx = <2 0 0>;
+	};
 };
 
 &mailbox0_cluster3 {
@@ -100,6 +105,11 @@ mbox_c7x_1: mbox-c7x-1 {
 		ti,mbox-rx = <2 0 0>;
 		ti,mbox-tx = <3 0 0>;
 	};
+
+	mbox_c7x_1_client: mbox-c7x-1-client {
+		ti,mbox-rx = <5 0 0>;
+		ti,mbox-tx = <4 0 0>;
+	};
 };
 
 /* Timers are used by Remoteproc firmware */
@@ -152,14 +162,16 @@ &main_r5fss0_core0 {
 };
 
 &c7x_0 {
-	mboxes = <&mailbox0_cluster2 &mbox_c7x_0>;
+	mboxes = <&mailbox0_cluster2 &mbox_c7x_0>,
+		 <&mailbox0_cluster2 &mbox_c7x_0_client>;
 	memory-region = <&c7x_0_dma_memory_region>,
 			<&c7x_0_memory_region>;
 	status = "okay";
 };
 
 &c7x_1 {
-	mboxes = <&mailbox0_cluster3 &mbox_c7x_1>;
+	mboxes = <&mailbox0_cluster3 &mbox_c7x_1>,
+		 <&mailbox0_cluster3 &mbox_c7x_1_client>;
 	memory-region = <&c7x_1_dma_memory_region>,
 			<&c7x_1_memory_region>;
 	status = "okay";

-- 
2.54.0

