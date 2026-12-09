Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840291;
	b=lXdjIiZz2DYeqzrws9S2a4KqAwhApWAedjV5LBBRmd/JNmCTYsxuqQPS57fAxbgP7CTO
	 Dw3jZIeX+9FrQCvAUKdHY+8S0jTb0a3KFEglCAta59ex2md5TmdyQVCBm7dRgVh3sqIXP
	 2FqkGsnZP6LwHFEd/r2K+g+NwDTVgrIe7iVXTrNtIn4nOZ/TdlezbaGJM4aXGt4IxjHMa
	 cH3tXYQRPQY2m0aGeZbCwZA8B1y7jgowRJNEiWkqAKB2saMb4OGVoGcWZWFjd/up77FU8
	 7uncx+ZIF8JmdyAu4yyOU1ZfBnBHa8QEAFebkenuXqACvriAbTU5E0j/cnA9f5WAP1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Cc;
	bh=ACYmiYPk9KA8qAKG4U0x9oJPCV7DGbMvYr3yvMxiya8=;
	b=kcvbsEu9yMqtD1+B4rKWz2TfAqiBzk0M+3W2XWN25d6o25CBGToxLiPrrvP1RsH6E50Y
	 va9zAVIIQiXxBElappeLWL4Eiqa0t5eHpTtSIGsuPJlqo4zzjxMr4IX9/unQcacd9CzDC
	 O+CLHgEJa3ZhEMFb6QVb+I5s0KyXidmytZHC4RV21ZM4BsSFpPl4aChzKtZFk+jisAAH/
	 7e+qSUsWVPvRkXnJLpJJY8asoBEjcjNpk9B0O4kVJBWDbzYotMvjfpcp47tlFOy7sCXMA
	 Up9yCpILhro0LryyQA9zuRlrjizBTB2+cMZ3z5Vb6/Wuf2V5tfW/JxbhTq/74UZdrXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ps5hl0cm;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6084606A323
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 18:18:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6084606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ps5hl0cm
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b509dc9d79so279948a91.1
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 10:18:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796840290; x=1797445090; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ACYmiYPk9KA8qAKG4U0x9oJPCV7DGbMvYr3yvMxiya8=;
        b=Ps5hl0cmWWrZaYLLl5fJIf8TOg4cEVy1sPKmgKTXuzgTHXhZsC8djSJ9YC/O4iVeZA
         DtaZX32gqNwQgHSH/0nmeTvvKdEW7pMUmTapdOgYpe4veXIn6SEAWz6A7/xhm+rfOMZg
         z4IbRVA/eDt8sN1hhvKZKAXe2LJPzYfKVX0WxLQtc5+qy9fF9m058zFc6zOiUltCxiQK
         pz0RhhjV8lpYu3G9E25sCN/Bj8reYtVPBQjExO5/j5+xczSGuPlxX7OmG7XUPoxPF4di
         FKqyrzcXqJlUdxuSCbwO40ZqWmQnjpHoBpIk413JaO7NMqGhngYntqd2dzrX8IOBBTV6
         jMYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840290; x=1797445090;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:subject:date:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ACYmiYPk9KA8qAKG4U0x9oJPCV7DGbMvYr3yvMxiya8=;
        b=LgwJFsD8qIX4nwhNCjR1SqsPvOirmLqYFZjrmYRo188JjpJLyaV7dlMzY0Cj2kvbwm
         7fweiTXMWm+KUXUBj2SzYPBLOvSnSrix/8VTXd4QIvBQYFGMPK8IjjebZz7661mdnGwb
         lkHHR56azh/p4rgHr0u2+YOVZV/xYLBnXdQRNDxSdzMw2xg/0xQpUJ8DiHclf2CyIge2
         PayvZsdQO9Q9CVPO0gLYUHjTd2wM1DdfQOXzhQSdDW8MJ/jozCTF5K2MD6OGXPS9MiyH
         nbQatPw+pGY8ECdlsbRNUGvHMiWpOTJJuohm/2y40F5ZDBhDvuZyan2OeJwY2W3M5Lu5
         uPEw==
X-Forwarded-Encrypted: i=1; AL+hErGyW6/BiO1Eeft8WtwcuFnomcam7vkkMNt/jilTMhG+hgwvlWburuqsWYOZIuBweflV37LpmcYkN2k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCunKgQIpqafaveblNZVKlbfOOErpnYer7rOs7mO2AR+9bPjBF
	r4eULhaC4d0AM/QpjDs4m8dkrOpK1wl+pGQEXSxf8WdYoSe7wtnMeReO
X-Gm-Gg: AZFdTZcY4q3eM5gsy1ppxETOZENXuNJTAQ9Mujgf/z9ooA2sRlQFzc3A6hDJQ0IGR+v
	nonxKsI6XKRkemxzOCemupfiHCfdQu9nFho1WM0qj1uxVeVYIiNgmur4+d+IZzUCZ+GxqJe6J/A
	6nWIU5AcXxMmQewfMWvWxEahhuftrKQ3apOH2FBSz57eTWd9mMatqAKUGVQc8pgxiqGLkkrP9mD
	5YIGc+mzSdFYwglW+FMhcHytWoPHJJ4vS6mrTQVRihwURSyjx4MM/IeQsYx8TDS3bFNdo2qDup1
	6rDLCfhJLpDAz4twejMZ50YnEEU/fFL3NhDGwp9MmML+l6mxMJz5qcCRpXo4POmeJDci0KCBo2d
	VZL+aYUyUqqT+DEIhLWoj2kAu1QEj4pSLg8jVtzQ/dx1e/zvmwFtjGQy8LxWz11GsSgRPwW2vsr
	NrVaYFP7brYPG4pKM/5jqtQy3XbHhoGyMElFnoOwXqXlYE2aG9U/Wgoge8TjCPwLA0IRAG45+45
	q7Cfqx7qvzokPmjQk+KgG+IiCqK3i9h2OdALFIyExKI3zo/OsqX5vTGOyhMUIpToKv/pood18G0
	OuHFSZCEP0cEX2WN1R5oMbPNNFidtuYMkcAmFytqtwkJH74ss5Qyw4sJdrvMpulTNLKGKXr5WmJ
	RGmoqKX05bmHc9qxdUWrGsz7HBU+IWTIa9cBybHuGJWeW8axDcQARAFOEh7ISLMI=
X-Received: by 2002:a17:90b:4acb:b0:3b0:934c:5e41 with SMTP id 98e67ed59e1d1-3b86f311d49mr3743878a91.29.1796840289778;
        Wed, 09 Dec 2026 10:18:09 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b87314b0adsm1896857a91.2.2026.12.09.10.18.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:18:09 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Thu, 10 Dec 2026 04:54:09 +1100
Subject: [PATCH] hwmon: (coretemp) Add Panther Lake and Wildcat Lake to the
 docs
Message-ID: <e7026f4928d9f969d2d127bf08adf51f9cad971b.1796839950.git.jm5905938@gmail.com>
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
Content-Transfer-Encoding: 7bit
To: Guenter Roeck <linux@roeck-us.net>
Cc: Jonathan Corbet <corbet@lwn.net>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-hwmon@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org

Add Panther Lake and Wildcat Lake to the existing CPUID examples in the
coretemp documentation.

Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
 Documentation/hwmon/coretemp.rst | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/hwmon/coretemp.rst b/Documentation/hwmon/coretemp.rst
index 0cd3438c00ee..ac7d37ac7828 100644
--- a/Documentation/hwmon/coretemp.rst
+++ b/Documentation/hwmon/coretemp.rst
@@ -16,7 +16,8 @@ Supported chips:
 			    - 0x4a (Merrifield Atom), 0x4c (Cherry Trail Atom),
 			    - 0x5a (Moorefield Atom), 0x5c (Apollo Lake Atom),
 			    - 0x7a (Gemini Lake Atom),
-			    - 0x96 (Elkhart Lake Atom), 0x9c (Jasper Lake Atom)
+			    - 0x96 (Elkhart Lake Atom), 0x9c (Jasper Lake Atom),
+			    - 0xcc (Panther Lake), 0xd5 (Wildcat Lake)
 
     Datasheet:
 

base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
-- 
2.56.1

