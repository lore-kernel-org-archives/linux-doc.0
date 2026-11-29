Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952221;
	b=naB21owh4mda3k2YRCIbBlooMLiWgjqX31cdn1kQO5XEBQc3q1qiSvasQUn+Lqd1a3I8
	 2X4NyH5WHT/sqIuziRHBLmzXNfPhE6439/soDgAGC9NlzRDImlzPU+WUYU2P9a9xt5LsQ
	 U8+vaW1ZZIWCV3Lbh+ABEIjowzUPKJQ1gou4TEk9mQl89OPiaJaPcjYB/CsZ1EcNbJ70U
	 2XsF93QdgFNMaGwgYkCnvFjugxOyvUlGhWuPA5e6heMt5mJGwzG1k+lhWRydpIsr/v7/c
	 MkRRW3ksdO1p/obGKj73HVaJLINbFLUtV0b4+n3BvsCNJKQrsQ4Hqu78GsUxY3Paufg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IPxhcaAoHLOv2Tw0ZjYVkprTnSL5JjqTI8pXQQM267o=;
	b=gqywg7W6uaPhl4q1pwt2vWtYedRZlEml2boFI6zFmvRBVHfRx7SSh/0V4CtmSf3eSzZE
	 lXmPRC6KE0PODERvjZZbaEOYEzF3u4D1FAxRQlkA585xNG+ZsMOyPNJQ77LQsIsgkDDEB
	 93LoV287ajSNl4AJX/GOey5lV39fUwy3fGlyTq5xEKj88nM5jUc4tgZO1FqWhv3h95TuT
	 5hBhjN4oGPTAcD2BYo83Pbs/WAdAYqAbny77DtlZK8lbZYSH0DM7x0nBI12lxV+A2OxPB
	 0VLH4NHsYMb+OlOz+uLKta+/pchbdKqWXO1uLuyxdTi6Nm5hGsCQf248rvjbKS/ue1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cS3GBw0f;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B03BC606A33E
	for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 11:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B03BC606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cS3GBw0f
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a32576da88so5454148f8f.3
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 03:37:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952219; x=1796557019; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IPxhcaAoHLOv2Tw0ZjYVkprTnSL5JjqTI8pXQQM267o=;
        b=cS3GBw0fypg2UMxtiMDBFyWqRvpO/EH08GEi/kL7F2NTPmkDOd0T56ZMengB1NWUX7
         gxy0yakPlHUYMJlWDEtiLVNovnI9ZG4H/72TaV9n71ROZKvZYtly6nII02EU0AWca3SJ
         Q3BkmH2ih02997VSQkpZz7ipzaR17fIOKITdtaOyPC4TsTJRjnLow9RScRI/W//Jw1xE
         tBCmTPVwWje26nHnuWbVqcpomYKWDwZvLKvtwPkonYKJQn79KvqvJf3FTxmiEo+PNeGY
         A2DhWgDL+ZSOi7MQMWxvOVTVK3G5I0PIVhsOaZUDgnVNcwSXvWJGI6V7EBvFbK7acLed
         TLCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952219; x=1796557019;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IPxhcaAoHLOv2Tw0ZjYVkprTnSL5JjqTI8pXQQM267o=;
        b=rr84eonMm80LDAUEdZJI9bbbAqfrL+1r9xo9BHepN2eBb9jDc3ZGEvCSnvtaXEcYxd
         UOOIG5G4qp2dO5eZAQ20pHUJbSvFYsl3t8OidkGORkYp/lkzEqy3mLHKKqI+QN5KEd9b
         UkEi8oVj30vTC54BlpNrPjb35fSwvgE00D2tzCkahqk2hNGI5sMDW9APFagSDlarKVAo
         lRqAnwP0UwVdvcAtJTIdWM1cyh4eba/ltGw2N4LKLfrT/wQ0hC76IZTNjfNmK21QV7od
         Vtth4kst0ivJVAPvsyPsErh1fGkQAAPIA1czWRPBy8MGVpK+0Gs+pz4pyL/xmUJZuBmV
         neyQ==
X-Forwarded-Encrypted: i=1; AL+hErEo7YU1jbyS+3vrfnNUhHcsZyJLxohRC4jvamPq2ixcbteIiLTdukXO0QcrsikStns6GkrJHuj02nI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/0uiCftiTgx9LM6VWpq/J8n/AwfLeIOM//SIZKS9PUhByfb4sb
	5sFwOQhWokQoRB4oZ/vQIk7xM6fw1qEeykb2AH+g12HblpIURQJ9SsLa4G5nNVfB6Po=
X-Gm-Gg: AZFdTZeeeP4FJtO2Drn0i+AlSP9HLtjiYtrWuMFOzFKhVGuGhLs1R7FMjKe45NZJyfW
	Nnk8tXqNcwxc2Ig0Zl/LtehFlWTxRtzAmwhp6TRR08EGjTYNN6FvP6veXZ0mLFEnl8MVfK+ZIWJ
	6ucomcv/jQv+1lH2yLLuxOkldcr52oESjPYngAKpcmNfONFqo+jD7JcBhUUEStTw6rItdq4nnlt
	RSqmDCVg/oaOn2SD2ZNP70jnoXFY+JzGrEyE6/hQFwIR5fK8a9Nq8qzt9h6bOrleGjCXkQ59E5m
	iGLCXhWEEZP+iig6AEP6zd82/yQDktl8OolpOZlqoixaF/4FTXgOrVEftr0iMi56dOMV3QfQUOb
	f2FXIRdhphVqAXxcDggraSgOFXO596hjAhPYybwZblJB6MhhHgSlLlXaAMoI5DKABWEZ1IQCn9a
	pz2HUrK5DQe5ZPCnHrMEksbzE49t3vU1CfX20BrYqto0zvKk9WSVoEmA1QZwnWnQS/Yo7t248En
	Awr8SXiyp0/FJ4eb6/zaODCOOd8AwcjLTi1931qGQJF1CqSfW31yuS54VofH1ewcoaqqR3yU4Jk
	nUjP8jpTUhsfOwkfs7RskL3aKNtmtKIRZOX0Rtg/m0LN47Owm14Y3m+MyjvVnjV8HxGSZUi/wCW
	3k1cXb5PMFRmwodGRmnhRwb/bGnq/Gc4B+YTMSW+6Ix+VMrt7dA==
X-Received: by 2002:a05:600c:848d:b0:4bb:52d8:73ef with SMTP id 5b1f17b1804b1-4bb88940f1bmr599635895e9.34.1795952219141;
        Sun, 29 Nov 2026 03:36:59 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz. [46.135.55.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.36.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:36:58 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:34 +0100
Subject: [PATCH v4 01/14] dt-bindings: remoteproc: k3-dsp: Add the L2
 auxiliary and DRU regions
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
Message-Id: <20261129-thames-v4-1-003b1e3365bf@tomeuvizoso.net>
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

Besides the existing L2 SRAM region, at least some C7x DSPs in K3 SoCs
have an additional region called in the documentation "AUX L2 SRAM".
This is just some more SRAM that is accessed separately.

Also add the memory region for the control registers of the DRU (Data
Routing Unit), which allow starting DMA transactions and polling for
their completion.

The two entries are optional, so existing device trees still validate,
and are allowed only for the ti,am62a-c7xv-dsp compatible, the C7x
generation that has them.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>

---

v3:
- Initial version
---
 Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
index 8b1ed384ef22..278b88b7f906 100644
--- a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
@@ -122,11 +122,17 @@ allOf:
     then:
       properties:
         reg:
+          minItems: 1
           items:
             - description: Address and Size of the L2 SRAM internal memory region
+            - description: Address and Size of the auxiliary L2 SRAM aperture
+            - description: Address and Size of the DRU real-time register page
         reg-names:
+          minItems: 1
           items:
             - const: l2sram
+            - const: l2aux
+            - const: dru
 
   - $ref: /schemas/arm/keystone/ti,k3-sci-common.yaml#
 

-- 
2.54.0

