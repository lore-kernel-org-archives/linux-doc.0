Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383892;
	b=YAfgPXBxO3PjToXjfI6wCnMHwgDXuQkbuMv0RrSBj05E/yRAVMUXNEFCqhiP899NTSeQ
	 FlbewsOwsVK+ZhUCzqjDumwG8QpoUsAngBfNM3+xyPZGP5QzG/yIo/+o9Jei3+r5/ydkO
	 L0PsuaCtrTBj1ms6zLpyb05XgbM8iFB7pRtT7MUWrY+A2Xgs3cNwJy16wlOV9RanjMe+C
	 96nOvRetDRa9hyiUwI2WJElHAZ3mt5cC5gWfkSQrvAZPwsfnHUSRkLf1vT3M2b1FQkyxs
	 r5p+ztLnaxE5EN7n/px8ZC4YD9xUZ38BJT9VIn1v2SGjBWJ3tzyaSYLsaO9sZXVFEpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383892;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
	b=RbAdJq+KXkujC797Xp7RORekhEGAymjWBk4oyKr4ZdiaJ1mIoPW2KO8ZYICX5I8HMVHw
	 FIeHjx8LM4Ih27CgINXxiQ5XWKNsAe32ZrCRpaxQfj6itX0DI7i57tMCoxy7ugOu9hM7x
	 rzsZ7Ah1XA6c/qiHWAWZxTMnnDGbdNgkY15lD6BYx/T2TqVPEjnjvLQxSeXh+ZTdF6HUf
	 BReCf9wq39CpnrvEtg7qSqsVmKZzD4Tmj2cz05uV/c/JNz3uLf7guCNshPqkDwHebhgpx
	 bH0XzDGMknECbxtM/PoAjPnUA9VKHc04plJ0OvmOO6dvtTUIFPPwL7djH8+iFERWg/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B7keVwQe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="OJXD/nsR";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B381606A688
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 11:31:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B381606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B7keVwQe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OJXD/nsR
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJ6Ok2472355
	for <linux-doc@vger.kernel.org>; Fri, 4 Dec 2026 11:31:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=sdHfAwVsSM3
	RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=; b=B7keVwQeBQ6DmPKpDIOc2r8HzMN
	qrjdwK0y0F5zBUHnH4qrHg6gA0yID1PXIxu8ne3GG1p5mS2OWra2dlkciX+kq51Q
	MPInGCU4/Q3n77E0fOlUdQVs1q4eAH0Z25LIGJkoUQ0e+LAunxi9WhFxSPwYK+O0
	B+xgXczE4Vm14fRsz4QaAL/+4JHqkLX7nXBJ0gPTR59K39W2KSlMWUhapak5Sd/X
	O47fQ/A0XSYVZvNjq5PlsjFq04gCrTySB56lyquAztjt621WaqMrbffLKLADCl6X
	dzBbTpWiMfdta95IzzQ01Z8ePy02toE0dYlIEgQml2jUmP9AnULkx5q2jBw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7xs46a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 11:31:30 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949dc497896so87957885a.0
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 03:31:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383890; x=1796988690; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
        b=OJXD/nsRcGdb/vmCprThfey6zzlZ3KXaeX1FAFYDjOWtph3jG1t7tyl5qV9tJFFrq4
         H1SlkYlhSoZEAv+uHI5HV4+nuoilteYDpNr5pUOYzwU95BCTT0iHvsaYG0g8tEKu2o+h
         VdqZTZFgU5IZEgYgS4wnDkxY0KT0/bCbmZXnWPpWNXTf/UcnCB+wkQ7yuoYBmwshIfvM
         w36UhdH/Dgi/DZt+Ba1M2iMc3qdVpWAHzCkHWLXsJctuxI5cdX2igJsW1aatiAf2pQXh
         PqhImfJvPYUxF7FNcVrgmKTwI8tBQLEDQtlGNEoGznvqSKE+8p4pR8VgLtXqzu7Ed0XY
         OopA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383890; x=1796988690;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
        b=MuS92fY46i/wnzoLlHtwj89Lc3T+53GG764Ijhd8BAIJJ93AJf+8qlgHGQAsU/BWQC
         zZXHtPz3BzzCKoJ9LBP0RcSjkCw62J2my3h9sQsW0XEep9huspt+crrtBOCE0JdV/eUt
         VzUBVz/xDCKK2Tr3WLJa4E4xy2c+ifrf1MjstgDgo1QQMtKQG5HlHay/UlgFC12Y+YF9
         /C2OpdQi2XWDlPImLbHcIdRp6/2yYXDg6fgPks6c+xHmTZBlxpkvANaYlSxqskZSYUQu
         K/BJ35/Yybt/8WnybmWf61FXIjmIb/K8iIT+uTCZL+pNdrNqIZxavj7LTCSzbw8/hfW1
         jjEA==
X-Forwarded-Encrypted: i=1; AL+hErGuepf9ODcqr0tEWG3nOPVI5c7Fu+tNq/bmu9EZNW0Lxq5b2/bTflmsYywY3nsE99b0URgEAc1X35E=@vger.kernel.org
X-Gm-Message-State: APuU4Z94W2vSVZmNdVD8GUCnn3u5DZsSbVkUhDeOngzEq8rAQ6cnlm1b
	qONfDJ3cyh5TPoaRv6Zakzg9ao9r4pYg50fd0UPpydPck8JwgUB5PfeKZVcDcaZBHEKc22YpfrZ
	QOzqExutJcEjpKyf7RDBVDgRc/VY9vO4IpFNRCfQjc4ZXs4vIv44qA7UJA4O6fvI=
X-Gm-Gg: AZFdTZdyneQyPIOhyMP6uKZqnGPrOKAuoDojPzU9nlt0z0rFdPXnpTwCYQ8Rdt4CaFQ
	0Oo9MAnS4iNFjrKGxx/swEjHb4ScMQK5mt3FxSmyQEpFlTw4WL/ChLOdbc93b1Bt4HXGG7rOMaU
	gTHJaDuymBHGcUnlSeEvzi8ENrC95YdzIJyjrTknASFjkHY1qhbmjFxhCrzXnbhkMoQqsR/CUj/
	BzlExomSlhTZXrwl987tg8qttOtTE3iRLECLBn9D9lYdC3wm045GxFqBI7TwSCSz72/u4l8Yn13
	WLyvcju9AYB9V6QmfnSmd5VZBF9z3lhT3AohuDLr/zHSocotj7P/w1u8scLKRNxdbQPbb+BkXg4
	l9OtaiFbQRRKW5uyu3qIi4fzjYkeLxqjkH5RvkqB/tLAMx7S1yUKDwI3jUDn451ts
X-Received: by 2002:a05:620a:488f:b0:949:70f1:de35 with SMTP id af79cd13be357-94a82688638mr236279685a.7.1796383890054;
        Fri, 04 Dec 2026 03:31:30 -0800 (PST)
X-Received: by 2002:a05:620a:488f:b0:949:70f1:de35 with SMTP id af79cd13be357-94a82688638mr236275885a.7.1796383889588;
        Fri, 04 Dec 2026 03:31:29 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:28 -0800 (PST)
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
Subject: [PATCH v5 05/24] ASoC: dt-bindings: qcom,wsa8840: allow one sound DAI cell
Date: Fri,  4 Dec 2026 11:30:41 +0000
Message-ID: <20261204113101.1141644-6-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Jv1kP84C c=1 sm=1 tr=0 ts=6b12a492 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=kSI3p4Jxhxt2vPjtXf4A:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: w6LVyuxoFtGqfG6jQt2J4zX1htBtZU8H
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX0PlQpNVJPh5I
 gDbuDD0bbCS7NHLpk6/Q+uHGHxjabnQP02hMcqbb6F87cueg0TWczWQvqSGy+JykEdWa8rJXuck
 hrpqkfg6dlUYUullAJozkLPANz0hHMOHDz72nGEergGekBtPlxOv9hN3J+n6vRF2YToXI6j1ZA/
 6rRKYWGhY+rDROzKQJuyW495cZAdg/pbC21HfYmPCRbjVC4RUVWP4jmaIr/MVfMSskS7uWWoxcA
 qD0zq8mHerfy+PqrT7sy+BDGre2jHwthHCciJcUK8ovifTCqAEmjKfkPoo8Yhwvf7q3kBjtFb60
 oQw1LSGgAWw+S5yef4M1xeXSkqj+b4BhOhAlspNiL3ABsFqAYP/312ixGGoz4SxSY9DKgxr6Fem
 3IiAZX+1wIT8sJTb+0weE7DgARxUYXBovEfvz77X5m+/zm+XYbnkqD6gSP0LY958RhC7pqrjHi4
 osYaEyk1OVxT0D7FR0g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX6aCrkEfFtL79
 UneuibnCXItSpQazaRkxq7UtOfPV9LH4jjE9UqgJ9uD6pYwoK+JmWqHeHUTGP7n5KBEDe6wTWEF
 LUo3trVpnLmDbL2MtyCzkAIrn0Ps8X8=
X-Proofpoint-GUID: w6LVyuxoFtGqfG6jQt2J4zX1htBtZU8H
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040044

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

