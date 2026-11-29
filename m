Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952223;
	b=RsESzaHXOxa4OtjKFmcyMPmBPgMFBjOzCBhvUjPYX1fGrtLkaZHkp9a8ckH7bzt0FNNi
	 /0+kqf9RcLrsVGe/SQ+lc+gsROUMwrRGTbsr0Iuwt+4hj+QSoGlUCGSap6TbNmTcWmpUJ
	 pLQdHTurGil+5BfIt+4BbmybdI8Mb2sAzRqIwQyCMR3aeR2xr1vC6pxCd84+s/fGjSqiX
	 B0O1PtJNUhOhoJ2o1EUF2F44FzZll3psiWYnfX4MlZj0aBUxqCXGyvucJHEfe4xnPVtXd
	 8Rahwtr3SqkLJvYGHtWTcWLJr00h9OgBOwkomzT5LSNNUPrBPO+YiQCkgR/enG3eTyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=aF+Pv47A/OetdNAJbT7KzFEfJ0Kw1hFbNrAGaO2kH3o=;
	b=UMpP88DlV4/6qN5XE5QwBThIr9UG1ndGlsrHlIruWVzFf0i3Lb21O03FONtMhnck8gUA
	 RkPHlKwq723gW6UqnZe0uTRuwcdt+iP50LNhEqfjUnI5x/XXjjD04Eq3g8356yzSIhJ5h
	 hgbDsUxSie6KZ1bcxtlC6Qm7wBiUGivY5rCfcJTzYP2EwgQ4azgg20bHDgpXfP3BHeCEa
	 819JnZoRCP3GKLNue/hFvNuwpy8tKAO1f3cdaeXqHaIo45204dye1gt9D8Ty53IyTx40B
	 jBG23fGpQhgvwc4PIY/nugAafP2UsCYUrguIf+UHg05cQ3IgLxCjfT+4vR8X79c3MJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tBqXujLN;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16BEE606A32D
	for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 11:37:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16BEE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tBqXujLN
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso39018655e9.1
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 03:37:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952221; x=1796557021; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aF+Pv47A/OetdNAJbT7KzFEfJ0Kw1hFbNrAGaO2kH3o=;
        b=tBqXujLN5IgsnoMGvTEcZWystbD2AF3bL8wlBlyWukEqHlRhPZ7mkocsgSbkAzd7VD
         BUfojY//sFqWT0TfKXWKSFFC9+DHWVLW+LeYPuNWCE6hD7UscdB/0r0pD5kAkXWxI9A2
         1Y5EwS96ST9fIyai5TAhPyiVlkqG5k71dGTxHIrFe9HYirGPww+V4PUaBflf0oDngdaE
         OThajX+JYiVXbNEz8eIJnAS5h5bcl25i1WiXePnO6GdIu1a1diLQEVgHM7KokgXsE54o
         6KH9wYyUuh1ugxlEbko3fJCKr5cQlP4V8L27b3R/Uy06Y22lqhiVTYwKghilZQ7v3CGD
         bw0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952221; x=1796557021;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aF+Pv47A/OetdNAJbT7KzFEfJ0Kw1hFbNrAGaO2kH3o=;
        b=qWpBuDvAZkG+ykxHVAJDtzTH197TlWSE4EbGNiGTJ5dykAkuq+zgIjNJ1J50eFXeL8
         3L7kD8TgU1xgB1Y2hEZrkkb8HBUuF1NfZFV8z/UeYatuzfaeYAnL90XhuLCKoDrYExlV
         l1AY6d+aGehNcvgATncemcmvFGx5f3oJtKcKXxxxg8oMf84X+RKuOkK1uomkoykyM3gF
         RKizs62IDQ0xXmB1Bcq0pCR5k46EH9uXBDJibRXX+0oaoHxTBmdJUIbdkVWcRETMto9i
         ySr8976Ihe1X+cOGQJlWyluiVC2wKo0sPpm6E2LWXqisAhmi2YaEBT5zLvWSheosQLui
         vttA==
X-Forwarded-Encrypted: i=1; AL+hErHAbhGqZPE6JpS9IF7AKeg64lDjM+n9mfzi7+rhFpXNMn3UePyirzd60v52jv0QollYXwWXFZviw0Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z924ZP7K4p7Q9KTBzgclst9SvqIpP2K4UhfKhXNzrKnY71X8pv5
	D485dmHzuySXgju1MBUMLnYX8ubZPHopxdvLLK/KRgx4K6lNZXmUnTdKKFPYsgWlcWQ=
X-Gm-Gg: AZFdTZdPurolbaIXD7E8vSh+a6TmGbqOWnk7vmnYM04VUEeniqhznbTqto803I0D/Jk
	Gj+5ayLajMvjrnlu9IaMrKKtVCwmVLTBHkWqsVBoxU3T/SYfXswGJ5VSokaXopw3f5cCHgFTHy6
	gBLL4oFb02PmOP+jT0BhgEIVoCpcEHzM52EbzvrBcHvLmOqszmsw7S1BvDOQAS09onx4ThhkVeq
	zvl2m3xThtKXyaoI1QMknfPZt+k2/mHWLNyVV6uz06L+LD892RcgP5DYbXpOTl5NgODOnu/fWwb
	lEpX+L1ip5p+woMGdH1ijWBCo31UsQHg9x0BV4dwLDvRVZ1odkMrB14uJtft7p8zTQFcuHMdoGI
	+2To/iXewyYnKUeee1A6nkE66qaNWWe6sD3jWgf0Jgun/i/BuHUA2Evd80cqj/E+7ffpPN6knaH
	7/ErvauORNZxsmcv0PkJa7QSTjjH5LGRNEMB6djhpKk9ojoTTGnt6ctLYhOZHvUiM2mUdsxp/u7
	lovD+DnF+TgM2KxWTwrq6PxnqIZepKHCznr5cyiSwCwerTCEWgerrVjVDxgN7+QEwLrkV5jo3oV
	TNsUBlEsbav04HrdCVeC2wztdUbcrfVH7F6ufLNxB42tKV7d5yOSf82lAtR3/INCPiZEvpbBaEa
	zAJrcsWTPldIVqBlUdAXsBsZa7EM9k+RQVN58hdCVMUYK2wX7XA==
X-Received: by 2002:a05:600c:6744:b0:4bb:afae:150d with SMTP id 5b1f17b1804b1-4bbafae24acmr202647815e9.33.1795952221531;
        Sun, 29 Nov 2026 03:37:01 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz. [46.135.55.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.36.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:37:01 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:35 +0100
Subject: [PATCH v4 02/14] dt-bindings: remoteproc: k3-dsp: Allow a second
 sub-mailbox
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
Message-Id: <20261129-thames-v4-2-003b1e3365bf@tomeuvizoso.net>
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

Allow specifying a second sub-mailbox that could be used by the firmware
in addition to the first one, which is taken by remoteproc.

This is required by firmware that doesn't use rpmsg for their
communication with the Linux kernel.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>

---

v4:
- List the two sub-mailboxes as items with a description each,
  minItems 1 (Krzysztof Kozlowski).

v3:
- Initial version
---
 .../devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml      | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
index 278b88b7f906..61aa27a6bdb8 100644
--- a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
@@ -51,10 +51,14 @@ properties:
 
   mboxes:
     description: |
-      OMAP Mailbox specifier denoting the sub-mailbox, to be used for
-      communication with the remote processor. This property should match
-      with the sub-mailbox node used in the firmware image.
-    maxItems: 1
+      OMAP Mailbox specifiers denoting the sub-mailboxes to be used for
+      communication with the remote processor. These should match the
+      sub-mailbox nodes used in the firmware image.
+    minItems: 1
+    items:
+      - description: sub-mailbox used by the remoteproc core
+      - description: sub-mailbox used by firmware that communicates with the
+          host by other means than RPMsg
 
   memory-region:
     minItems: 2

-- 
2.54.0

