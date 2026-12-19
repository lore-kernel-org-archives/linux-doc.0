Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697315;
	b=ChnAhD4ulj9iBqmPo3uM48Qpxk/9aiuML1OH1ROWlXwb205QZH5ZNhFIWrM+jeTwxrxe
	 77qLvUiLynUbPjIp+im/MnFHsNToOSUG96n68GJsJGvV6U0pyrMM5dI7tBWSwvUywI2c/
	 +qHE8u51rcXqoSKkOiHZg/JaYxLjARtkHmKaUfDXqH/KyE7cPkXz04O1d0r/IzUf690aY
	 QYGLNpKINBSLrmdw+RJWae2VyQAIk72FbDd6hwg3xkVHgvalsMtlWOII0vpZqLyAiIGCm
	 0ZQ3zthmwIaFDuco/8qP8k3I/I6/MjJASRYkX0FySNhQ9454tj284lPtcl6N7HVLwjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XF2qu41LKTUmyjf7572cov9s4JPpizpVS/pggKQ51ek=;
	b=rfZCciEeu2peN9knhkhGuOyej7xwCIrb2L+z+nAeumUIfO4S9cgpfbCGns0mH7VnW/zY
	 POdo1oCNzxVy233nojPSyAapHuI5y3LzFR2Q+ZISic/o+Typyw7q2ggWjkQgmQM2sHTHA
	 H4R2FE553REecHV/cXQzgYWgQvlhAEpH4cVWwqogBXuNAme/DM5lIiMsC9zvA+GJhujRH
	 53QNr9LviG+dB+DYVFgBqiHS9uJl10uW4e2pwU1Z5PsUtNYb69SReyO4TU04k90HQSDuS
	 uhZO34r8sFXSXh1C7cRSbOwDhvFm6PBfwgYBMMqqFIvW32VweIcOUhG8i6Iti0P7wMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phvMO5rq;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B45FA606A338
	for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 16:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B45FA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phvMO5rq
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-9528b562a48so26627985a.1
        for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 08:21:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797697314; x=1798302114; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XF2qu41LKTUmyjf7572cov9s4JPpizpVS/pggKQ51ek=;
        b=phvMO5rq3SyMEYR+J6HfusKyiCOz/htj79GKhrkPJZ/7mSyvF22368hzMSgKI0Xvb5
         I3ENIdeHlY2YJPebrldcSA4bJ7m8i9GAkw4bO8fh9qk3idU/pIoeCmyaN3Wt9adX3DTs
         8AJ9sQuxYp84o4VzcysRS0dm3mb9O6QwyR8i3H3R9o4DVAusAbS+cq/EizAhHyy9t3rk
         5dRZHqFDz0GS/Jno4GDeLuHEt7WCljVXKvlkFkMUnllxwtQ7yGjU1goiCx/xreHlexu1
         FadDdWFQsi9eHs8Uq5vK32Wc+47+vAHGKiKZtLtAmu92gmhqbmP3/7bA7y9pwq2km+Mc
         UtDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697314; x=1798302114;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XF2qu41LKTUmyjf7572cov9s4JPpizpVS/pggKQ51ek=;
        b=YreUwQluqWIEiZzCFIt5ScURr9FrtCkfaHpIP9TmPih+5HtqZHx+2cEbALvrMv9JOv
         Cdgc33l7wOKhjefnKa2PKlb5/eWv7lKYVOs4SKoxdPQ1ny6qBHATIdB4DwOx+u3V2aJF
         NUmGtzjxkqXSQT+TLeHfzF+uFo+rZq33d0wDPpHTROX8kdTXeWANliqTx+NgJIYDKZNV
         aAlZJHkjX740uR1bXZSFt9KV+6MMQRZPqNKht2zjeBJMk6RFnb2xI9yqb3ZoQ+hqyt3R
         3QlqvnVabsQ02WH7m/9wLb4w/6CgHXeHjcIVXD8yEmdUFsjDmDYhlQ/GDxapBavNDClX
         5edQ==
X-Forwarded-Encrypted: i=1; AL+hErHqmy1i3zq6414aUYmWLQPIWdkHJu+rADVqpB+rPfozNGhfiqHd098l11Y570gsOOKArjL39vUwfMI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOpYS9M9BUfTwvvGHmXjZkMNcKvSQANDZZmjuO+uN3W1JO99hW
	1tVVkjladsrCaL5RsAoU1s/5XJROG5EsEfXHRvTxIsrnnu8wmgGiUrXP
X-Gm-Gg: AZFdTZfbXo49pSh2QOvFytrnMgtYkWcOSxahhPlf6JFLX00eWbYnX6354o+U6TSxbHN
	PKi0YirA8wnVVUk/KRU/6uQ3EBYokv9LJp36U6bJ+BUxPg6FaN9wjt6c1Tho/Z4ZvjX29d6D90O
	3LnqBTGOGfwBi7RshqfKewOyqL0E1QyNV3SfvUlLTyB3fpbtwG+2YCeORcNA5pI8TN/Ltuoe8uS
	lmWZzSY6on/+j2t7DbtVfSgCOkSilFXI4tgh3xZiSOIocF82QTBrfsk9mOZqNzLvW/WSzSo7m/w
	1oTd/e5/o754BDoAyurOQqPXwL+R0MiTh3/flrxWCe3p/kpJxw0fMdFK+e03vUI2kM2BNXUaSPG
	Fwfmj/0lSxM6/zlyj4PLXEy3jBrkUwa9O6pf5YFKmSZpTbZRyLYaog1RmD5hnRwPQhFzsW5f0Pw
	+vabBj/LWsgA6/9420phkFQXeosaGUvNaYVkccnKHZeDTiJe8gpNB1digvkvfrdUddnqNzVmb0O
	pt57KjFboVIEVOkPYRgnQ4UbakD/eKVtv5xlv8kg2S1DUk/gVhqHboEND91umOCaWhs+xgeBOLm
	Nehv8jiZhyPXSTuLWmq+qcPOFH8ctExNgcNsElfbe1l/+9rzas8a8SYo4SEuiXWDdkwMJQo2ZDq
	G
X-Received: by 2002:a05:620a:40c7:b0:93f:34b0:4880 with SMTP id af79cd13be357-951dd4bd992mr386884485a.22.1797697313589;
        Sat, 19 Dec 2026 08:21:53 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c091:400::4:1ffe])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350e64sm156636885a.5.2026.12.19.08.21.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:21:53 -0800 (PST)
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
Subject: [RFC PATCH 3/3] dt-bindings: regulator: silergy,sy7636a: add #io-channel-cells
Date: Sat, 19 Dec 2026 16:21:02 +0000
Message-ID: <20261219162102.25791-4-pmazzini@gmail.com>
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

The SY7636A measures the panel temperature, which a display driver
needs to pick its waveforms. Let it reference the sensor as an IIO
channel.

Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---
For the regulator tree, on top of patch 1.

 .../devicetree/bindings/regulator/silergy,sy7636a.yaml        | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml b/Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml
index 06164d6191cd..a2e386e74907 100644
--- a/Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml
+++ b/Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml
@@ -27,6 +27,9 @@ properties:
   '#thermal-sensor-cells':
     const: 0
 
+  '#io-channel-cells':
+    const: 0
+
   epd-pwr-good-gpios:
     description:
       Specifying the power good GPIOs.
@@ -82,6 +85,7 @@ examples:
         pinctrl-names = "default";
         pinctrl-0 = <&pinctrl_epdpmic>;
         #thermal-sensor-cells = <0>;
+        #io-channel-cells = <0>;
 
         regulators {
           reg_epdpmic: vcom {
-- 
2.53.1

