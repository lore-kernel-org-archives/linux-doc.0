Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056246;
	b=ZSUl6GzAzo6CKGlZeKhKiAma9RFruZqurHSkCHrjDHdcckK7Az0T3WJv3+VCxvcvU7E8
	 FtS04CeHyJEuTQEW1Po9b27VC8cGeb+ItIIbsM0UnH5ZJ/umUpVPnH38uAnHmp0T3dxzi
	 xGypETWbnZ3D9msGve1T3icTIaObiAHRRxQPOyyJg9WAJUnrwykQ21FteKU5JxDodOM++
	 LPQXURQWwe8J0oq4k5I+zIL9SbdLQgUehoXWeGS38VFjfgT0844CN2zwX31foetpuHjqx
	 vVrDJdsHzJtV4V8GHgN4kxn1jHmqOx4FZ+PAEu/pz+3YQF6YrX2uQnDbx5wo+x0yiGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=EyFKKviFKEdPA1/mTIAZMpdo9jg03KTsm1zg5y/5lIo=;
	b=40YqUEavbahViEMIhq8jahlB4ovwI9FEJjkvWvfP0wS+nLhBt7/yBERH22v9rSo8QSoJ
	 /E25BYp6Mrk7Mlk2smkGDa3HqdHFRPKg/mg00NpCVL7gIDXzODNGhEtjHNc1KWZwdYzlj
	 mqLelU4dnpQfob4nXBH2g5MjqP7CxO91Yv2jhLyFDlV92HwfyOnKpgRQcpwCl23ykLjoR
	 UvWTf7YgPVazwdmbbp6VkSpicMuRQMMKQ2dLS77v8Nl6erIE8IsxyY/p+1EVho+DSHBq2
	 6iw/6OYxkk5PHKTS5o74HHpq7XcolRMk15OPoMdqukwQ61MXbDcFq9eTnWxtdPqB1cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ka1A3NvP;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F33E5606A330
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 16:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F33E5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ka1A3NvP
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so136602265e9.1
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 08:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796056244; x=1796661044; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EyFKKviFKEdPA1/mTIAZMpdo9jg03KTsm1zg5y/5lIo=;
        b=ka1A3NvPST4eMUp0X2/pLxEiD0KBaB7u27DMPMig+0fn0eiqyBds6x3SH+LWKgHe/z
         /YrBeCTAjfArAeANFzA06WNMfIfA/CTjdKo0OTEtBpHB+3LDxeXh+3sNJb8b1r+Kclwh
         ZtViFCr0ojgwPBYG1KjnrC8vYk4mnBgvOytDMS0zIGkoS9NrWVrZfHQi+ai3vXL7hN5E
         lUSFmeJumesQzTMCiW1QEPxvhC6Q2VWiSHKXnWspMQl9lpKDPxISreDU29RlPICXsn8O
         oFBpzWH8qbu7kJfGI4zYtlaAoYNLjSSZ2RJ77BD8d13Zra7s2qsYDMrh7KuS+2X2TxTz
         HY7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056244; x=1796661044;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EyFKKviFKEdPA1/mTIAZMpdo9jg03KTsm1zg5y/5lIo=;
        b=hLI3lTuAzhgCcEB5pWQg7Q/f4RoTTkjrpii7LPWb7gaSDuZTTClO7X5Y6ddEMiQUw4
         KkKRpTIf4PagnQuAMDb2BAMODbExtchTdkGTcGJNSyyrQTL8fG8ZKA2nJsChBWb0q7Jc
         26d7OH+ZGNAkoBd5TgJT0Kb/4QT+IB8t4D9FwNj9YMP0eqKO/CGpMzd/XHwxnTAPV5Ik
         JfetgcSLNlC4jh4idkF1Vp6V7wzCk+Na+mCnfXL/PyknqPyOIpIifO/8uSsFQnirm7Mi
         25AIqa5Nbca0bDgA0tfH5f0UQGWJQIdLfFOqm+tCe6DZjf2+Fjl/ma0ezZJd9zg9SW1c
         JfLA==
X-Forwarded-Encrypted: i=1; AL+hErHsHSAwZvXrTa/+NwvP5u3PhElf8I9xRIUfdpl9wnE4xoEtrHPlbQyul36PJQZCiMw3fIyuFni9WOI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/RW51VamYQbZB3cmuaIoW5Ix6Pd6hPI5PTVR1fxGGx6jz99Emc
	VdRzgyG2vHjtVKTWX9OT3N+il8djhSDOPPzZdzttiFDW/jh7J1BKWnh0iu6PPCxvTfc=
X-Gm-Gg: AZFdTZfpCc/lGCZP/CyQEXJvuTcjmYxG8Ja00m3dpETjyNbbN/O9THuu3ThX7cKX/PM
	LOGa+aJON17uBZ4V6AcqIUwGJwPxQJssYSG4v+ULVwx51MATMUdElcXWqQrkZksZjL9fJyv3loo
	YjQrcWgBRRVUZ8RavVhRTqdiUbpgGK856U999T9g+P4Punm6+O4fhk375smS66SwvHQQWeRlWTf
	bzF4bCBzAXdKLfKq1kHa3X3L3REYwNd8613mJj3VftG1oyqWS9WKyszZjcKyCEptvcQji72lic7
	/opNyWZ92e3mv8J9FVsdINQYAmPqjvrj2fsfiulD8WkWmmpQbYD9MHNKtVm02A58L85HVfNlO9n
	w3etpD5t1TnVi8ScVbTnHEZaHexSYk3DAUpvL6qb2Ng5YBXxjR2gL4tORFbbkYKwcOsVjchGPry
	z0m+DbsyS6CoDrAcdukKm29JPda4gKV9255itseReVifSM6ezfDdu44SSCN5y+dRNBvC7YP6ldF
	BVPPYd7mcLYhdEzH0QKVnlgWt6ipiZYFksq9NvrThwfjidxzrHBfMCys19mepOEy0yNK9DFm7GV
	O7Iy53wlWPbIm9E1gc1+Y11OgwtaO5TD+65eCJvESlc0Mm6PXDI=
X-Received: by 2002:a05:600c:c086:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bbab2c6d69mr229206385e9.8.1796056244077;
        Mon, 30 Nov 2026 08:30:44 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884c3063sm900147645e9.15.2026.11.30.08.30.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:30:43 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Mon, 30 Nov 2026 17:30:36 +0100
Subject: [PATCH v8 2/5] unaligned: introduce be56 unaligned accessors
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
Message-Id: <20261130-topic-sm8x50-iio-max34417-adc-v8-2-6efef2782816@linaro.org>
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
 linux-doc@vger.kernel.org, Marius Cristea <marius.cristea@microchip.com>, 
 Andy Shevchenko <andriy.shevchenko@intel.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1503;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=VWjXeVXU6bySoahX+1zByOy26x+PcpghUtYIOiReO0U=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrDaSuVl75N6tT03S7nqsWCRUY7N1DoGS04XalZLc5
 RKF1R/WJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaw2krgAKCRB33NvayMhJ0dPtEA
 DIf8dR6ur/q6H3/IRQeWLo4XqBsdHYo6GI/NjHdiLQ7JSUX/zQGFCPKy8oVOeIR4wRpiFA+1jsrifG
 uY9uu3ftD0rXBAEAyL9EZukhKieXbIwLEXC+yhsfoLfwdvOOapPcc3hmvbXlGB/a6JO06jF8ywURjD
 OWe+BKOmO5CgBXFHbgsoYQcuxXmiGVQ+cKeYNwzWamBEQgP+ni1D5VWHetXN6t6TQ4/o9LtOZ1bW6I
 spN7lnQWp4on5My1E0uLIJeI18zqz7wZ/enknPcUTT5mQ3LFl55nrUKiPvXqwSNCHvF6xLzJ8QfQ2k
 OrkdUMo/GyupUiIkO3oGWYiZ7fIstw7FWyBzbwK0d9fkvQyNQ9oq+239ljh/4Xa9TCNxLB4HBAkQx5
 xdF8wFB6lN/rj0ZQfsA5Ke7oTpQNkCyA6PCOcWlbo4KVaVDr4EzP3Xo06gNbl9XOyEtOKJI+3NFup+
 /YlZC4Gl+l1ZCnJs5ig2zRlxOC/mpfOhnFLvR/35h77mB0k/wvKKJaIrRLZbfa3Sap19LaPdQenlXX
 SAGTsXMCBDr5kiEd2ik5ZMAi5cTQGvL//tHNaE5lfOazEM5uGT1/IOeREMokHtAM8xXWZ6MXgOsjOF
 pkRFboGGP97ShaiOk9CjPBCVb9BywXoVigcPLmjNI34w4Nre/2mGAbgfMNJA==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

From: Marius Cristea <marius.cristea@microchip.com>

The MAX34417, IIO driver, is using some unaligned 56-bit registers.
Provide some helper accessors in preparation for the new driver.

Signed-off-by: Marius Cristea <marius.cristea@microchip.com>
[narmstrong: update commit message and move to include/linux/unaligned.h]
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 include/linux/unaligned.h | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/include/linux/unaligned.h b/include/linux/unaligned.h
index 18c4b0c00e2a..d7937088b2af 100644
--- a/include/linux/unaligned.h
+++ b/include/linux/unaligned.h
@@ -142,4 +142,31 @@ static inline u64 get_unaligned_be48(const void *p)
 	return __get_unaligned_be48(p);
 }
 
+static inline void __put_unaligned_be56(const u64 val, u8 *p)
+{
+	*p++ = (val >> 48) & 0xff;
+	*p++ = (val >> 40) & 0xff;
+	*p++ = (val >> 32) & 0xff;
+	*p++ = (val >> 24) & 0xff;
+	*p++ = (val >> 16) & 0xff;
+	*p++ = (val >> 8) & 0xff;
+	*p++ = val & 0xff;
+}
+
+static inline void put_unaligned_be56(const u64 val, void *p)
+{
+	__put_unaligned_be56(val, p);
+}
+
+static inline u64 __get_unaligned_be56(const u8 *p)
+{
+	return (u64)p[0] << 48 | (u64)p[1] << 40 | (u64)p[2] << 32 |
+		(u64)p[3] << 24 | p[4] << 16 | p[5] << 8 | p[6];
+}
+
+static inline u64 get_unaligned_be56(const void *p)
+{
+	return __get_unaligned_be56(p);
+}
+
 #endif /* __LINUX_UNALIGNED_H */

-- 
2.34.1

