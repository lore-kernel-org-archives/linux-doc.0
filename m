Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697304;
	b=BUXVIYIXchqNluUFQm7bTMYDvpiIHtZNJE5KuZoZDa1K3DqMVSu0F14eQcWsrYc+R9It
	 Z/YPtLlupAP40bG4FeVGbSYYrNUSQzLY6NUCYzE9/J7LO7fopPHsY+BA0DrtIL5aDaOEL
	 pHd5hYaLypuv7wrjB6yJHZbNKA27bK6TcC/xfgqd0EJub26ZjxT7ZUnu7ajnwgzD+yQBW
	 FZeW5elTDAGLJFt4ydc4neUA7JL6DPOLUnSj9LVrAE9ABz8o/9DM36HObL7W16cn9yDIS
	 5MQ9YzvZuEqCCLC/qifdJj6ukFoW3CabjW5k5AkZ9ExR8h5qQ3NL4vsq3NAfDW3ktAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P+Nh+mfCaXDt09LCNFmuxD1JyyOPGDawKv7KHwajovg=;
	b=1K4e5t88/VKvN931l4DIU3SIZMOWfv8SQINCzwQRY5uSpjCIi3jo8oQCUR2EbytuVqMA
	 B4p3CW41Qd0OB0PzD2BCd45COzw5M2ADACM6W5Kkkq1X3Jaury9Ol8Rx2YhFZ9uBaZ4NF
	 NrIKR/tJUG9R/2MwMkh7Io/d0VTVWsqBNiLMrjyUj/wOnI+YOI1QQjNdJi/Q1FA3IQZXf
	 IRjcSjvgn6CNdmYLO+RMjiVdY0VoRJcPk1WJUuF1v8VofhuOPB+j5F4gLvxwr0wLRE/yx
	 oyyTR2SgCnPpve1P+6A3g9YJZJdP4965IpGHMbKVWaDmmH76bSycBXxLEBSNVjdbEbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4YhzvfM;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63471606A697
	for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 16:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63471606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4YhzvfM
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-95284f2cf2aso24977285a.1
        for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 08:21:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797697303; x=1798302103; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P+Nh+mfCaXDt09LCNFmuxD1JyyOPGDawKv7KHwajovg=;
        b=J4YhzvfMuFgrjjRlP1KsNHb+fyF98BVef2gh8vJob71Rxg9N0b4GNVP8rPpZr9eqiv
         n7MictlTZdhGjCaY8+NbqT9GTx5TQN/IZf67iMwAMNQXliybO3MFzN90MjS1Vlx1MeK2
         Kq/fgyCItlOFXWl0/nffBuTyuiv0LL0CG1INM9WS/WfMibhWZIkby9ZAESXZtGKOlWEH
         IPjIaITonQy9ZmkZLfpjqi19pjIQDW43iYHEdLZCD9EXb/03Y/HfK1jcEm4YHOeO23v1
         r+GnbaBIOrXCub74Xtd65b/9iqjwcOTXQfy84pSagy/PWr6Zz59cnpDUXu5dUzhREkpJ
         qhUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697303; x=1798302103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P+Nh+mfCaXDt09LCNFmuxD1JyyOPGDawKv7KHwajovg=;
        b=jvP/D/P3QebxhVKM5ReuH4L0u0aLFBS4/Jvo8juS8mFzjs2rvlFmKdeeTtUJrv6htq
         MtzTpgSDfCQojiUCWFlI6QUkcdMcSq7xrRR/vJl2+hXoQ6R8r3LwPjiiaANycDGc6ooj
         pOERKt6QIbLDP7jZ76pT1qGy3TZ2YyhV+COtKxAbw1PRluSJNs2D/Jo5TmMsItUdHNXt
         QoDiFyKcQO/URHkg+ptT5Zvwyvd8CDOIRPlg4AKvlhQZCll4q8UnCEZyeBfYr5fOI9W/
         d2pdN9JaKZ0twYIX44FIst4tIrTF91Kd+CER7EM3NbShhWaHBZHC+0kgUpxXz65h3/Dr
         B3PA==
X-Forwarded-Encrypted: i=1; AL+hErGcw0XUOhFnGTMA70JvW5fh0cXAF6OHCYDPndYbS2yYrLNXSf1b5v08Ts4FooHzoaFnf+5KqggOCdo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhkdhGtXcHefazP8x4phoo7ANB7pUmGpuQvrJ64bSJZ9CVlv2T
	LPX9CIKJEm+25k0L8bliyvfnKIsh9ImQooBOplOMODTl2AbRx0GJGm1K
X-Gm-Gg: AZFdTZfhY54dl86k9RFotDPRIfo6em+sYF03VR4Swao23xgZxb0ZNrVscpk72TE0UB5
	9h92d5l7NM2Pvkr9XzTQ19LnI/6X0UJNXnsl2l+B/4TxIakkzOiTEiOQpMOvWjLjWdRA726FIp1
	SnJGHOmLGvL8WuyOyOQz3g3DEA0AjWwDAogUuEJH0596fRRv3B4CMajyw/YGNu6yA9SdIPXMA9g
	I9eWUgjCFiGgj+lvbVxqEvTjJVqnzLRLJbogmzfjQiVp/zbSjWe0X44v2IAd5+chBK6M0xao3ZE
	Qvm1xEKF7Z5tMghMx97ZaI8y5+SAFpVDNKrDvt5Fnc4TbkSKI16ZbGDtkfF6zWDyIDqCXDgD6uf
	nm3LXLT01/YU9IjzXei85QQ+HnrxEw6YbETy/s1mlq5TWnX0ZLDn2UhG10aNSIARAePG9CzNoW3
	Wrf25s6l0YnU57uDB6pW9XwiQH6T/6AoFdHLE5MQqgD/PGHgQo0kan++X8XvbZeeAZb/wrBiBks
	qS+s6xzOcOjF+EnjUO2gV73BtrXxY0sr2vBlsfi0kffhzobDJfvBDEZDA2IHB6956iGpkFWP33r
	DCFlAW5q9t7992wy+UpOFhhXfYs5SmcPWkv29J3dYti7uV5CMJUkB2e7aIGJgXaXmDTav04pLj7
	f
X-Received: by 2002:a05:620a:2309:10b0:93f:6c76:215 with SMTP id af79cd13be357-951de3721e4mr260774585a.50.1797697302618;
        Sat, 19 Dec 2026 08:21:42 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c091:400::4:1ffe])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350e64sm156636885a.5.2026.12.19.08.21.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:21:42 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>,
	Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	Alistair Francis <alistair@alistair23.me>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/3] dt-bindings: regulator: move silergy,sy7636a from mfd
Date: Sat, 19 Dec 2026 16:21:00 +0000
Message-ID: <20261219162102.25791-2-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219162102.25791-1-pmazzini@gmail.com>
References: <20261219162102.25791-1-pmazzini@gmail.com>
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

The SY7636A is bound by its regulator driver now, like the TPS65185 and
FP9931, whose bindings are under regulator.

Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---
For the regulator tree.

 .../devicetree/bindings/{mfd => regulator}/silergy,sy7636a.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename Documentation/devicetree/bindings/{mfd => regulator}/silergy,sy7636a.yaml (96%)

diff --git a/Documentation/devicetree/bindings/mfd/silergy,sy7636a.yaml b/Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml
similarity index 96%
rename from Documentation/devicetree/bindings/mfd/silergy,sy7636a.yaml
rename to Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml
index 4f829fe75d41..06164d6191cd 100644
--- a/Documentation/devicetree/bindings/mfd/silergy,sy7636a.yaml
+++ b/Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml
@@ -1,7 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
 %YAML 1.2
 ---
-$id: http://devicetree.org/schemas/mfd/silergy,sy7636a.yaml#
+$id: http://devicetree.org/schemas/regulator/silergy,sy7636a.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
 title: silergy sy7636a PMIC
-- 
2.53.1

