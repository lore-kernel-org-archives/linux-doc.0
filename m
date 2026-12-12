Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797090086;
	b=yZrhBlKjlq7wbY+bpCeCEAbSk1+eAwGPQcg/+Y01eg4/qmVkiASA0iSmMFnXJ7blYmZx
	 p4X4i1T3Yzy40KnqQ8x2HqzeTRTJAyJRWofAmfV2/cyOaA+A/QAFUZZfCMZaSbTqVT7wI
	 QJNrzZgbEuEf23Nd7s5XEwkQERBNI3ZliB0Rc1zJ5uEO31hbEReTcCFXG7v0uleRR9Cki
	 B8b9yKpFh6oJWFn2nNe+A0+gzeGWPsXB+9lEc51ubOe+U2h7rRrlxwF+iC/EI0pcZJotB
	 +7IjR5H746oQTf500tQWqE0d9qihifOuFdgUfAgRxNRfwdtvfNwwpfKxt9aFHXUy3fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797090086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=+4GvEf3cjvx7IXGJ1ywXfd4iYRY1y7V+5z1ddc2E2tM=;
	b=5qEdsH37DT9snTdtBdGd8OtoKmLTbB9tAsx6KH6VTFGZP4y4OwyiExA7mb/nVoZmIWNT
	 giY95fR0MqJfZ3CyHpK6JghRah5Gy87C7Kx9uESpvX9swM57U2eBSh9UKjUIe7ydVZ4Gs
	 n6I876SYeZrtW23OBl5E9Z71FS1yqE2xdo/mJx6QZmkReDxXHy253hNqd6qgFarCl7ZpA
	 LQ58eawOFSL+LsDx54RMv08lM9yuFq8wzCDDwDVpWj/Dzx4y4GCf8qcQtrtZmhONW6WQ3
	 Odu3zNwNr2t3HktfLPz3uY40njd8V1ieizcQ1q1nsLLxreyE5mRsKpJFcYpMHQpLrnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vDs+bLYW;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E9C7606A331
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 15:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E9C7606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vDs+bLYW
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1273214f8f.2
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 07:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797090084; x=1797694884; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+4GvEf3cjvx7IXGJ1ywXfd4iYRY1y7V+5z1ddc2E2tM=;
        b=vDs+bLYWc5dUvJ6bki2APunlkyCDQy0XAH0BKQ6lBG1DdVYRtYPBg/yF6sHF//t/q9
         DI23LdVND2uJR5AeBxPwsp1jPH8HGFt40wWz4Ml64oXeorWpu7+OfRgwaSpV2PKCRFAX
         cbSEowOgW6g9yq++fMTWjiOMCfgtkNpBsc5mCdKxOKcpUciFjUhOQZRZLf3tSfVve5Hh
         jpKCBwMykVe2JFQWG0v3oKS2+0oYhbudoD1H/BBO3aNOouE6Fai0eQgyoMR4pz4V8Hl2
         0S8dSFwj/FKg5MJlM2b/ebF1qhzJxN/CKdt91T+lFQhvXKtlAkjwggKwD3WxLItHTkX4
         4DDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797090084; x=1797694884;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+4GvEf3cjvx7IXGJ1ywXfd4iYRY1y7V+5z1ddc2E2tM=;
        b=pZG6PQv11wvL21oWDlsfme7IgQk17DM5by2kTXsGOaLu98k9rVoUnCK93qLLp7vKbz
         HNg+5K9HJTG1nXszs1NC/wdZi5i2a+eAUV/2E2HbdXL17cid7y+DepaxKqoJIbj8FX7I
         aX1DOzfVaRNJGxGWRzKh84Wij5exXYAuYqpbhm3sqIfaEE+Kfanf5Vwfms0qcGA27RGA
         Kt/Az4N8dOq+7qesv7uQwicDWwswLbUaNZbmQSh+2z4iyoNw47pm9XxFC7A5yK7QmjX2
         CdeApspf0Voo0pIylxiBypKQOpKCghiKqZWAtLY0jFOHS2f3W1KJgZEtvB57a8U/esKK
         GUWg==
X-Forwarded-Encrypted: i=1; AL+hErGuhNkC60xSakGVt8afJmHL0pn2lo51N20PnVP5IfmSigEn2AU34YKUkKIkZcfiDUgufEkB2yLFEtQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+irFTZvyWnrDJWenyJzrza5QMgjeksiSck6yhst2ABqYBJ+Ac3
	SXQWCh8s69X/QJ7YQ6JkvndN1ujT550eK5eTHgfl00tXuFlcXnE89Kar
X-Gm-Gg: AZFdTZfErDFENSLSsYRjUlFqJ99Soum4iqX64YdVsKrcP9PJ0jgskx898vQZJF5z8CM
	qhJ3aJ5GGpb1huyg1tj6lOowpPAlZvj5QH4yzpGx7Pk1qR8KsRtJf9qpIuDZoa0l5cVRH3B4VBX
	AB9zbrpp5K7htQKrEuid6O9LSqOPzE9FD/daw8pmrP4v7yt/t/qCaOtto1b5V9+2OYY++orIBqo
	a3KSY/43A8MFrzz11GsIeLP+f5PxJKluDZfwqMIFgVTE4Ct0SxMmMYwK5viNYuKhp6MQd5ksz6D
	kzQP5TBPTsVCQWwx5W5lIshmQefT12sBypJpq8zKApzkdvOVh4UNsof2LeXrare+x4aomz2maFe
	57QrnycZcF0nF2JkXG3IKt4M8y7QNf2/2ZAyPM+24UBUGEgO1QTmnxzcAbU0FnfZs32cI7klvZG
	pLJxoA6fycsRq5QOa/1SAqiYj9TUsfrbuVSPmac2bUNHSGA7YpkF85jNYYbH4t/uofRvmmUP3Di
	24g3SpEgxm47AhTjRQ6s00+I8rCqKHSIaOMW6TdD5NJ4F0nqOH7MV8BqOUQOORWH8ZKizWeTV+e
	TV4vXc8+W0JEl4S4rNoRSXO+1iIE6H+JAzIiSwNBCTl/GG51lkFxezlF3nzwRwwScRHIjYh4bw7
	pDXy5ypv/S3qjUPMntU7lcxh7kl7n8MOxSRSR3/Gl+xavUMshIkyXFhP9aFhzwwroGLaI3DcvNf
	g=
X-Received: by 2002:a05:600c:3e0e:b0:4a2:1a:a116 with SMTP id 5b1f17b1804b1-4bc3477cb23mr38883725e9.0.1797090084476;
        Sat, 12 Dec 2026 07:41:24 -0800 (PST)
Received: from [192.168.31.84] ([158.47.184.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27beed39sm170466585e9.1.2026.12.12.07.41.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:41:24 -0800 (PST)
From: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
Date: Sat, 12 Dec 2026 16:41:23 +0100
Subject: [PATCH v2 1/2] platform/x86: lenovo-wmi-other: Return -EIO on
 invalid fan RPM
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
Message-Id: <20261212-fix-lenovo-wmi-other-ro-fans-v2-1-99106e414897@gmail.com>
References: <20261212-fix-lenovo-wmi-other-ro-fans-v2-0-99106e414897@gmail.com>
In-Reply-To: <20261212-fix-lenovo-wmi-other-ro-fans-v2-0-99106e414897@gmail.com>
To: Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Armin Wolf <W_Armin@gmx.de>, Jonathan Corbet <corbet@lwn.net>, 
 platform-driver-x86@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797090082; l=1375;
 i=karpenkovladyslav227@gmail.com; h=from:subject:message-id;
 bh=PpJ79z3p9msUTrGsJIrxjAh+YYbJBWVrYmmnvyc3Tmc=;
 b=3LUo6PdqH+K7AqFwkmyCSYW8IvZYpVXG/A0ybXkFK57udipM7G/6GHu65EKjx+SDU5c1ngADn
 B14xpMaK6gOBM/pBWY1jpltA/W1i2/Td6rUX5jm7zAyqAoU//BSbBl/
X-Developer-Key: i=karpenkovladyslav227@gmail.com; a=ed25519;
 pk=w7IGqmD9QlFJxWxRLOSj23do9QEIuVMCQHSHtzenNJI=

Some Lenovo firmware returns U32_MAX (0xffffffff) from GetFeatureValue()
to signal an unavailable or invalid fan RPM reading. Currently
lwmi_om_fan_get_set() passes that value straight through, so fanX_input
reports 4294967295 RPM instead of failing.

Define LWMI_FAN_RPM_INVALID (U32_MAX) and return -EIO from
lwmi_om_fan_get_set() when a fan RPM read returns it. This rejects
invalid readings both at runtime and during probe-time checks.

Reviewed-by: Rong Zhang <i@rong.moe>
Signed-off-by: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
---
 drivers/platform/x86/lenovo/wmi-other.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/platform/x86/lenovo/wmi-other.c b/drivers/platform/x86/lenovo/wmi-other.c
index 60c8a03f6..612b13e16 100644
--- a/drivers/platform/x86/lenovo/wmi-other.c
+++ b/drivers/platform/x86/lenovo/wmi-other.c
@@ -96,6 +96,7 @@ enum lwmi_feature_id_psu {
 #define LWMI_FAN_ID(x) ((x) + LWMI_FAN_ID_BASE)
 
 #define LWMI_FAN_DIV 100
+#define LWMI_FAN_RPM_INVALID U32_MAX
 
 #define LWMI_CHARGE_BEHAVIOR_DISCHARGE	0x00
 #define LWMI_CHARGE_BEHAVIOR_AUTO	0x01
@@ -279,6 +280,8 @@ static int lwmi_om_fan_get_set(struct lwmi_om_priv *priv, int channel, u32 *val,
 		return err;
 
 	if (!set) {
+		if (retval == LWMI_FAN_RPM_INVALID)
+			return -EIO;
 		*val = retval;
 		return 0;
 	}

-- 
2.56.1

