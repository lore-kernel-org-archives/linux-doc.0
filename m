Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129296;
	b=T9KMYqsnb05FmkGSWvNGgTyU7nhOdcQMVyTDQe2dEMP7RDSaRnQz7g6LKEzxIiJ94W7T
	 ZDsPBk4ZHsZeaZoK9iqcYqi6zRDC4IdSUYc7HBKhAXClfVfizWJozsm/1d+IU0kSUOb5C
	 irzvL4ZPGvOfvYhErWPnP52oFgJBIqP7pBFo87kv26x3b0HR7lq24Xl69KPj2T6GHLvez
	 iwiVHK6KimajnrRuUdHE8+fZ+Y2IKYCg7o1Fp24oJSaM5u3mqJLf65r4p02ON0k4zUpcc
	 JPuJEnLAuSyu2nHJQVh/fLzW5TqkCcZPaS9S8B4dyheeTUKvXAm2u/Wt/z/8QkUd9uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129296;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
	b=zDn/fqvCw58SLHCs4ScY97Hn4Q9pOpAf2ikYXq+6BfFRiNWRONdwpRlYbkkcW6q1eo9j
	 BJThqIG5PYGq4mZ86wtQnESOBOb8/U/jzy3Aaff5OnHNW+ZHC9yDLIQQxVmnvu8ssUcAF
	 cmaTblqFvTK6Y6N+ui4Za5qHlowvprQpdSVpiD5FgF+7iTqG+KeTzLJdqW+x1jkQB1X7v
	 p7Hq7WDGuNIDmfOUsMlfQ+ihMCTOYTkciGEYS6F1i2RsMnuXXEruXQ0AKwIzfHEy7cutm
	 8qlk1cz3/ZwI2vv30+dB/NSag9DgG1hk2mK+xJf/h4Af6e6KIN+mxgMgcynUP1ZwLKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="K//I/jmt";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="E/Vno0aB";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51C2B60A2606
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 12:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51C2B60A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K//I/jmt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E/Vno0aB
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQUMn2313635
	for <linux-doc@vger.kernel.org>; Tue, 1 Dec 2026 12:48:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=sdHfAwVsSM3
	RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=; b=K//I/jmt3jMYAw18dARgdB/xaXB
	Nxc1Q1Gq9AyM1yFaIQS9lZH4HRKuqTP22iDI/ORiMTxN+forwlubGv3nwQAtsJc/
	DxC/AiGoUyERJJsAVjYrIM46E9CRLrJ19InAzATPWl/1lJlH8UviB1+r+0b+pcKc
	4FQJfkTbuu3m6sqDMSBEd/+OwxAnwfTWZVbH6yJwXMr/plpGA2s52XwqKmSg7FwA
	vBcDa3pf7F8Ju10fBaSvWSgnH+UzLbLIrqrII3kGC5Vt3ag6AhhTzk9e1V/g2MKb
	hEmXMp9LIjKkni7XVmNWgHAuLA5NmvKT8PrXe+9J5PPlDbkQ0IUEiT6zgMg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb62c4n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 12:48:14 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94967c6d4f4so1329556685a.2
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 04:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129294; x=1796734094; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
        b=E/Vno0aB3UDgQIABpaeMbcFCEJ9wHfbOzPYOgDtfmwSkRFHaobikBZfS7seGun8Ylc
         dU7nKWjp0iqybRISX1SMq8sDtugG1f9qQrkRavKI4/FLz4XyxZWsBHU1ZfWoYMhZ9EPA
         a1n229q0AAxdnKsCg1XDx8K99g9ZR30+NbyezmlYc0DwN0f6Y242Xd+Q/Vvx2Mp0I1Dt
         WC3/uteLM493cv1YGAOE525+WvdN9+vsW1xzNucBy6isiLjHNrgxoueyhj1Qm7JwcaUr
         Ag0UsafaxSSVxAGcWM+QOgMstG7CDz+sf6UgKJb4BGRfPHUqn7odxuPA8YzUFUJKvLTE
         G1lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129294; x=1796734094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
        b=n8hy1Ibh9V9tARTo4j2OdazucrYc5LfR4dmKIvuKDsXb1G59SHE6g/pR8JYEUBNZ7H
         oBJONff1MtMEIbUtASm507LEF6zbeXYYIuTgrfWAA4VBHRMCiCmAdMyxXUaXCaqveZ4l
         pl/FmU8PUCacb1gWBy4g0yHfoQVy3V7KDLKYWoeC/FF8eimpmlEZyKXPKxn2DtlYWte+
         6w05QxB1WV7Zf68QOCehTJqDYQ0W8jF9Z971tbiCDJFEMz6IIb6nj5NRQSukLOvxYiMJ
         IOeZQALr48IhJOM73VArL5keBJGbGpbryhf/Suz6Mw4vgizA6mX0KRmSV01X+3EuTbyY
         yn0g==
X-Forwarded-Encrypted: i=1; AL+hErH1kQt812EKEJip/Q6Tk2cIo2zxiZ6cQbWEVV8RzdE1eOu0rfiAA+swsyKzj0l/9yrq0kfrs2AvdU4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qgmAc7J/79C8pIO9hjTgXMTX3e/YesRSx27bhuuHfNa7Vt19d
	BsexMfbN0UcsIl7rhhPqjZyT4aHrcrKi7W/R5LXG5mIGK6vrAzA9vFYkkCqXl5EZVg5VsyMLi/J
	GreEvOAk1rzl3d1inJ94zgFx0/+m6LwpduvxYMz0nxvihaOT2PqgNpHuAq+xKXvY=
X-Gm-Gg: AZFdTZc0pV/lYe/iVilezXFLIJIQAwWs9cz53oJYkd+WKQCPjH9cJx22a/V0KWovDvE
	fbJMC48UYrHhrXbcCFvUjHcTzsD3TOHdtGHlyVEbfZMnsEv5/gZEbWRNXNJLYVtdKKiFDcEz148
	qdPduP9lXTtmGSPsN1IlAPwx4eLrqwIMHmb3px4Y7JWUhrYPF24dVOzCwJUv35vAg4eIdqVgB+U
	htMxZaJiF6KenwierpxcwLcDeG7Sl6lVnLakgsJso/DwmzETifTQwdxzXG1idTw010SJTasrVP8
	N7LPaGaUfwY3vRvCje9P7bW3sP2nBe3iCRKFE3CKgEPvT7HuihDPVOnE2r3gJBO4/BgvNUxRhgr
	wIuf3chlVFAR11OlIuZ03fGgqTrImr/cyFVDCdzOBs+XrZgsEDFPjPVdUvZfF1Vf8
X-Received: by 2002:a05:620a:40cd:b0:949:5c62:e775 with SMTP id af79cd13be357-949ba9b991fmr7129438085a.15.1796129293587;
        Tue, 01 Dec 2026 04:48:13 -0800 (PST)
X-Received: by 2002:a05:620a:40cd:b0:949:5c62:e775 with SMTP id af79cd13be357-949ba9b991fmr7129432285a.15.1796129293097;
        Tue, 01 Dec 2026 04:48:13 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:12 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v4 05/24] ASoC: dt-bindings: qcom,wsa8840: allow one sound DAI cell
Date: Tue,  1 Dec 2026 12:47:34 +0000
Message-ID: <20261201124753.196748-6-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX0GPd0dkORQua
 5XZfgZPUea3tkiF6Ub4fbrTimJJ9JsbA7UyoNIt561A4CiPy2ezUQ9uTfSSZCp9shZB1Xd9Hcqg
 rxpdMbWHm0bHk6bnu+G2fCc5OMd3TEw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX1MkDeXaT1qoO
 LDtP6onQiLZPm8fZTO9dNY0i5mjVt1ZpauFuyq85Gbt5DCdd/0u2sBJk6l5FTj+t0JnGyYpW728
 APUguaIS5peO7fK9FDLijtrvWXiTnIJar9NrPEHtqi/ALLnxYw2twh6om+50H59b6qn6mhAcnd7
 IPYyl25csXvy0hIeJbccSx89CmyG0/ynXpghqTwjrPASyl4cH1Hv1VyP9oXfDabMEEP7OQO2BNA
 D6Jys1al5c/b0IVZJEr+BAjvvoar/jGxrrabUbwbCEDf54ZvI8aScS1euIEcQgk2Acb6xmMY1Bt
 L+SNZuS8IkM5KN16MMjOzm555s236fZ8nU8yy5IgSvMTpV4n3Zcki+2VpfF8yp1LcDvF3Jenhb7
 ZrkqCYzm/teKDf8mhc1hVnhi/fgW9cXxlg5H//5BmT4Bm/iSlVfTRrzT22kjXB0kpnurHjx9NxC
 IraBXdJCGZ+Nmbm9SoA==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0ec20e cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=kSI3p4Jxhxt2vPjtXf4A:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: rQE88G6hdoLjA66Ea2NQsqqkRy6bTyME
X-Proofpoint-GUID: rQE88G6hdoLjA66Ea2NQsqqkRy6bTyME
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The codec now has a VI sense capture DAI next to the playback DAI, so
boards which wire up speaker protection need to address them separately.
Allow '#sound-dai-cells' to be 1 for those, keeping 0 valid for the
boards which only use playback.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml b/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
index 866c5e780fb0..42ae6d60a874 100644
--- a/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
@@ -41,7 +41,10 @@ properties:
     maxItems: 6
 
   '#sound-dai-cells':
-    const: 0
+    enum: [0, 1]
+    description:
+      Must be 1 on boards which use the VI sense capture DAI, so that the
+      playback and capture DAIs can be addressed separately.
 
   vdd-1p8-supply: true
   vdd-io-supply: true
-- 
2.53.0

