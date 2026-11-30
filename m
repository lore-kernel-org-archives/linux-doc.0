Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056247;
	b=wXh57+dnJSOad0RcUymQlx7SDIihfuXq3eNT4hX2P9FjFKOr8/uPfR2xEnFWqug2jY2V
	 dMLN8J5JgqDgZ7kdF/o8M/jxDRMCfobGC12YE78jl+t94z+S9Y3S4Y3al1w0bkQdNg+Yd
	 lO2rwg4ycC0TRqVN+AiA0BBBxG1xKlwOjsO+UdVmYdI5n0w0pAjG7OBDzZpPpFzKsXwuU
	 08ay67rIV1GSyvjryMHQHlcHMyoQdsfOwNL8/Qu0vnqDwt6liJQ+iCEUFxOwf1uSy2OW1
	 5oBzIVaTl0lO46yr4WCa6UBhArX8FTATsgwMr5kHnEqFgIG+VDa6zpOEqK7PA/uXB+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=pDNpfs5Q54IdLyjA8RlT0A6hFYHdgbi95ge4+qxF6Sg=;
	b=HedS88yLpUPTXwJVq9VeEN6lTgLpOk3ujch8Uz0VvIn76sSKc+kTXSEL0S5PAfHqTBUL
	 Mj33GRFQYD7Bdqu+Z45bnO8ZVO8TfQqliqHkr6tHBPqJGnNuzC7buduHa2X7sM5q0AAdU
	 wd1IwZk0+Z9vR6c7zYTae0qCIvXVVslY6rT6De0E2OEwBqJVG6PBTCEZvW9JVnA0T4dQ9
	 kC6qX8AQ55MRMYw9n3xj1fvQccPXSSAb/fEJ2ge4i6Iw10KWHV+eQ1Aqq33ctcmK7TW65
	 N6bXTLKx31BTOtQmx5F6W1cvst1JQ1phuZxyj4tME1w+EafTaotnDiFuCZuV1n3p34Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AE+cmXLB;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6C02606A688
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 16:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6C02606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AE+cmXLB
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4b467581b98so100174495e9.0
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 08:30:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796056245; x=1796661045; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pDNpfs5Q54IdLyjA8RlT0A6hFYHdgbi95ge4+qxF6Sg=;
        b=AE+cmXLB8wtIR1A2X5yL398UHAug3ggXt4cbgpYFDwHmk4wXYu76p/FVps38CBtcAH
         oEwto172ykWwROOqF7fX3ut09NJyD39bZ8tP2hP9Lultza1/okdyPXTUy7ftNlB+6Lih
         yy5PwdGffUuQovDYnH4x5ObcBqiZ6tP7o4kkp6nzGa7BWsqjgp1jj9KiL6sRrkscwFfO
         +ebNEATr53Zh+w/maegK2dmlMe8b7m2JWJcb+iwT6pBMo/ZmYqhl6b4JciC2JsJewWx6
         8x+hmIZHqjeGh+IDAhidCia7o5Z/5OY2zL3e5KQJKoO+F8JshB+HqocLhrCRXdgcxeDD
         wT1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056245; x=1796661045;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pDNpfs5Q54IdLyjA8RlT0A6hFYHdgbi95ge4+qxF6Sg=;
        b=CHm46IdFVNdFm+fA9cW1KpjsxWxjslSOEQxfNOZlgiTa6bp0ryW/pRq98kQWX6aJ3G
         zOO7tPBPpV6TXoKP9TMSmqPPLoQQLCjSPvAWy/HolA0b+K6tpsLboC2YLWqRJdfdC8Ym
         GAIY3ZbtiUBpJLLMh4ctfiJdOL3Z/glnjxzAPMvITxDKimdv0S6ynNRF5xf+ZMeKbXU3
         u/J9TP3/wWtvlfWNBkzoY9J9f2Dsyh5vI0tpq+EWrnZYR8eNAZc1Y+xUH6NjSDEKoSyM
         gHrBjVrxag1YVLpHnWuN44f1M/6HwJ6KO4QTzfGqIlS+xO6QxH1KW2iEfLz9c9ugdbx+
         xI8g==
X-Forwarded-Encrypted: i=1; AL+hErFiyTS7dhu389UyL0/zqaKyuAKONkDydCWHyzKwxrF99aHYLTyhHObD/CDJTbXhwctMFLvxoM9Byg4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OIYTP/UIADXQ76w/yjA2dhV4/XkWiRk9MhyiKhGGVj7CCwOPw
	yk6hGMjjhK6idPeE+z8wRiPj1YFYXhTpmVUiZXPOH9IgfQJGYLCNJZCkHgEzSP5RrM8=
X-Gm-Gg: AZFdTZcsgVLnM/DDcuuqnP5swxBrtR0vFC1GMCzRw7pL/LLk6IIdTIaODxCx9LFdp5z
	btIRLaVoKOaFxY5XvkbWEeF80MEGvUIeAZk+y8VqfNCzQpBWm8gPCbywSVn2G5wjL90Qct/ejZc
	t9cvjVH75pdcg+Exgw9tQd471PiGFvF9SNE5nNUsIOCYegl8e4AdBwIJvhX8gwJCpKQ4J4HDxgn
	PRw8sUwdpeV40tIqtps1XBZpWZF82PtLVn5Tnf541CMpLNbv1SpBpV7FCLW5C4sW4acUhxDr2da
	9ualMyMEsFxy07HleQJIS26UFZoNY7ODeI2XT3/SwpihDZI1j7smIOv4H4JRMHYtxJz+NVUTSjz
	hy5R2mWwdLtwMVy3Yq1TVBtzBA6rPDbBASmEjUwW2p/3cHr0q4giauJ08Eupx2nmRMot0H3aWz3
	DLmNbuqVF6v3tm83Z87Y/3k8gxfwxK1DF5pzDQAcxqSDM7k3agqT2ehhwM7gpsaGKEoZKOl9enr
	StbiCyoAagIg8NHZBL5mQrJTmC/gPFIxyM9tRKkHqOE6iILUPnA2qM+bT7g57AMBPp/aFQiyxZN
	i8T5XSdzp43zz+6vIaZh1L7XZlCo20igcd+eUtKDm5STkTe1C4I=
X-Received: by 2002:a05:600c:1389:b0:4bb:7347:d5c0 with SMTP id 5b1f17b1804b1-4bb88826937mr634034325e9.9.1796056245088;
        Mon, 30 Nov 2026 08:30:45 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884c3063sm900147645e9.15.2026.11.30.08.30.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:30:44 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Mon, 30 Nov 2026 17:30:37 +0100
Subject: [PATCH v8 3/5] units: Add MICROOHM_PER_MILLIOHM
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
Message-Id: <20261130-topic-sm8x50-iio-max34417-adc-v8-3-6efef2782816@linaro.org>
References: <20261130-topic-sm8x50-iio-max34417-adc-v8-0-6efef2782816@linaro.org>
In-Reply-To: <20261130-topic-sm8x50-iio-max34417-adc-v8-0-6efef2782816@linaro.org>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, linux-iio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux@analog.com, 
 linux-doc@vger.kernel.org, Andy Shevchenko <andriy.shevchenko@intel.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=752;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=cnsE6Rty2kHjp5UHfqBxfMJnIeP4xl6QvSVOiuFliMw=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrDaSv53dmZh1c9YksEUkjHjcVVIerLXEytuJ7fgSN
 D3zkeoGJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaw2krwAKCRB33NvayMhJ0fyDD/
 98EVWyYIRaULr6/U3FxFPwFYT+EN0Kzg7TbaKuPjteQNRSdBa4FgUOkEfhUZ9bH03gcXbv6jHe8Two
 5TFVF3JbnieR6A2fFSWir0KKFal/Wuc5OFANL46YBUkSdvGBJAtJmkG2sifQbpZLaVyPUUVbuTXM2h
 AkxW3Vq44tdgRnBUoKe05EDvCNX1AXHOd/nf7ghXURUfs0L350mv9paZgGhVarA40vluk5+eS3LQAH
 HOflfHG2G5RGX9x+1YtCDKIqhiBWqSfYnz+zXJaHYJ9ALdcmFWjJB1DWvULrkNFesICy8jrt2yhXh1
 fJKHNd6uYheWlDzz3t/RlwuX/5OYj7OHUGpm7ooaAwAy0cpofism4FpFW3jj7OaVYvx931kQGBVecj
 efKr/8NXM5uD5oeQGa0Bs0KPH5t8gRXP5evPRBD/PHQrRiq77l1fo7M3zYv8LFrDkYDEpSgTqAt93Z
 IlbsKPn/f9x82Hz/HBoY7MVNoTlhwHP8cj1HNMVOSByzEG9Yev/dQGmwTcBQP2gEUesH0ahRXp0Mby
 vZvHRMNR2bPlLK5L4RgXZy76AA4cijatO+klmB+LpjFN2JCVVJPAPQrrAVsnEifGLHw07hF/mtkVU/
 32rPNBjM1FSR4Vtc/Di68AfULjtax4TayhfwLq0dyOjoEdrRAIus8AuqrNdQ==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Add the MICROOHM_PER_MILLIOHM macro to units.h to support resistance
unit conversions.

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 include/linux/units.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/linux/units.h b/include/linux/units.h
index c6d78988613a..784a2b6f57d9 100644
--- a/include/linux/units.h
+++ b/include/linux/units.h
@@ -60,6 +60,8 @@
 #define MICROJOULE_PER_JOULE	1000000UL
 #define NANOJOULE_PER_JOULE	1000000000UL
 
+#define MICROOHM_PER_MILLIOHM	1000UL
+
 #define BYTES_PER_KBIT		(KILO / BITS_PER_BYTE)
 #define BYTES_PER_MBIT		(MEGA / BITS_PER_BYTE)
 #define BYTES_PER_GBIT		(GIGA / BITS_PER_BYTE)

-- 
2.34.1

