Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383918;
	b=cnzGIUyBKgTokqHEfjXKeXTxdOJAuba/YAAZpHLy6J/9W9LJP/yBi2saZZH9WU/UKLN0
	 0o6OCrH7Lk9Z+PE9UkjFm6vGX+HGH2ITpBrPv1PYE1sR31xpCW9pOiCR3+0hEPYbU+iYI
	 jML52VJ/F8Dt42W2jCz3jIownGROAn3oIsqH7Og7jywGgA3pvnk9wVjXfaxMpsWWyGw9o
	 vOEP4V3lW3zg+DLrVhn5P/y+rX5iX+BZICqGLoAaObIv2RGQi8lv/4oNyFLIwJLE+0Lb2
	 F7m1izCAGFfmKuafGVoL3Ikj4uGWBTQ2jVMrwEqF50VH9uv/y84tcAdFAXTZmv5wOrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383918;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
	b=Wp+kI0Glbh+mMFnDKx0bBJNWxVOnhASfvuhF1+Y1VD17Wjcw3S11T6JAjLpzphuLQ1lZ
	 MexsuZOAJkoTPrEXg9HhlwrSpFYEESuaVG2QXW+wsfVwlPYn9GqqqVQNObCa29kXjOYFc
	 4WLd27p5PpBVMzQaWpaQhEqHhNbNB7ZctceP22L5FJC63uydaPkfXSbqBecsqyB1uSWv3
	 OaUyQ3Ufl0nHub7JBZmvfwRWJWrd0M9ABqLYx7D61Yasb6AWl1mZ4/NjjXhFJWzEJT0if
	 QgHw+WMk2SFFrAxcNl/kt1QexE1iEhJJsLjKgYQB4JEGQxtALbPUpmARKwLJBEzdr+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WyKVjhwz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f5Twj9ZI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A0860A2601
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 11:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78A0860A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WyKVjhwz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f5Twj9ZI
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJ6Oo2472355
	for <linux-doc@vger.kernel.org>; Fri, 4 Dec 2026 11:31:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JE6OeoeYruh
	y5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=; b=WyKVjhwzgI3Br1llHfpbXOvv3As
	OYgwmjs3n73bKy9DTd/YQPj9RA9SZA4ekzVkNcGMdEubK9VLePbNi2ajUyyWGOUr
	DE8F8wWO6EXLXa5SXckHVuVewIvhP6rDs2wCVgqHLSq0rIW0IZisgEDoqLpjrmK5
	EOMre/wqx9C0Vrja74qNv//Gg1wm0iTyUAEpdemq7RlFEBO/X1xziAwVjdeTIKmP
	h2JiKRSyXZfCz91qh0HX7XDEt1Tzx99aZeGjB8phOaYcbJbgs/yclk1rjm/9UBYU
	XRDIPvQedEu7NEEraaDIq9Zxit71Be18gR3LLTDiLnDhPuuhYRPQOkyojxw==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7xs498-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 11:31:56 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9806756ea40so547788241.1
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 03:31:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383916; x=1796988716; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
        b=f5Twj9ZI5fZgLul3BaHntghAlSJuQuGruPljZL5yebjUG5qFri9IYgtsL8TfMV1xSZ
         nSutsB+DdJs4ND0LkRiKM04QhFiszjOLb+8T6GfZQythOJghTT7njDyvW4RlkdMq+BFO
         WNx+HQrxqqhgnQzwevL1NjeV7Jo66Zg79BTB0DKmvPdpJwEOF7EhSLUjE3aVM66sHBIu
         cIC6pHiOpQeJ3QJqonsvUHxe9LxPlQGzTkfM0DusEQBUQqz2JllROkTS8XNDfzcqePM9
         r1onbascn0eUu03tgpYUs96ZIIzAIkAqN5vAf/vcrwytNdJ+luZEyhKTmHYu/hzW410y
         nDBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383916; x=1796988716;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
        b=yjt0c5VdOknNSbTHQ5sGPCTdtgtYT3hSoyK63uyerl8NUzvADCn8BoJMujfNMEMSIA
         T15QOF/ECBtCm4PZU8p30hSYuYUvx2XnI6N0nxb40izvBm6ahAVEkHr0y6d3o42zgv0M
         DzAeI6PwJSZ0boajslstD7RAY0t31frPdhjCc0nOqngsdkINVVlO6A6+7uS38kbvsJ3b
         f/DNnJOFWxHaUwJ9FdNTiTk0Y0BxZmIU9oN1zOdeo1L6r6ur9p8HMEeqBFxWsmKMsjKM
         MHb6gWdnt0ZHJpCJZvqg+6YCWuWxPYTi/Hd04nJB1Ewr0WN9Be9cYPtCPHd+VNO1KDZD
         SDXg==
X-Forwarded-Encrypted: i=1; AL+hErG9CJc+of6++jmAWg5ZIV6udGQpAtRPx+0WDke6LlM+JxbKJFQcXj+KbP4cc6+8IuAny4b5vuxy0YE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9RWLPzZEJldpqo0uvA91D9DXiSUoMHTxc8JSn8NvDIjmfmp60o
	Rm09RbZe0wj/y/FXUSKm64CA/nhE1yHijImCeSM+//gjSas5XCHMeRGhkBFUCZW7I0HukCsG7vG
	Oc/4qkgOey5tyw+S5ekXU98Kyddpo894KdnU3ctCBcd18Lmf9/AZqJpG0R38K+jU=
X-Gm-Gg: AZFdTZcvj2s1UZ0XNcF1srEAnZOpgvKb9J6p5B/f4W8ZBNB5jVn5ekqAv/o9Bqq6Fac
	Tuj1RpmBq3m/GE1w+VGlxtMdr9rV4jTO6qhpuMmaRblSI3qJ4qqLU4k7pqtILCuE5FEZ1TIByyX
	b7Ra3YEufZVKVURkKXIcmJ+qb7Fjt4e9Dq15apFbnDG2vo2UUPUNXvs9rDDlwCJav7PJiAdMW6V
	zFmD8NNhaFXgnh/uAHaXWvQCmDirs3raHXWCY/YHDpcvHd9OL0Yqv7rlH9LBuqnCgEynEshZ8d9
	vLw+FoygD9utcBa9OOHRwwQwqcJUBHzeLwPJqF2Z7vVJ0xmCE7RcBX+TnAQ7JUb9nYFMm5LZu5Z
	H53VNonEMU1fxCFbwfbH90kuWfCPP9V2h3je9DCIZY6dfwGxw7tsCb4ywpBX+7Zod
X-Received: by 2002:a05:6102:3f13:b0:7d9:19e4:3878 with SMTP id ada2fe7eead31-7daec7e29cemr1190665137.20.1796383915994;
        Fri, 04 Dec 2026 03:31:55 -0800 (PST)
X-Received: by 2002:a05:6102:3f13:b0:7d9:19e4:3878 with SMTP id ada2fe7eead31-7daec7e29cemr1190628137.20.1796383915552;
        Fri, 04 Dec 2026 03:31:55 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:54 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v5 22/24] arm64: dts: qcom: glymur-crd: add WSA speaker protection VI feedback
Date: Fri,  4 Dec 2026 11:30:58 +0000
Message-ID: <20261204113101.1141644-23-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Jv1kP84C c=1 sm=1 tr=0 ts=6b12a4ac cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=Iq1yyRatR_DTk_j4oukA:9 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-ORIG-GUID: 23TdTmQ8cFjhzggGSCHRorz4PNg_T-ye
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX6zep04sax7i/
 VEfBDVfX3jOE/rILAWAMz3zs2IivtZGS80CX1OUMiuKQH1yERCSR7frfDWYprH+5QXmpdaNbkxI
 X2ViEMgDtughequ/veQSeF+ajPyQzNPS/RRFp4gMI/aYsHl0iO09c+1Tw6pOYmGR7XtXkKAP7DY
 QUoSFVJ/u3lg9nSCYlz8jjuq4/kPZxSjuoAznMGPsLUkRCEOavdcOOHy4/BnMw+CYmZ/ohQs2S2
 T7rftlMhgsOWgORU6DFU263hh1/DmdS4iLmZSUYdIvUnq4W30SH2GaXXwm1FoDlL40tMbfzgAJ0
 vamp8jRIdfK5nAY6hKIjjbp3aSWa+4dHqaCzWlsyWxRdAaoj6Vx5T2elqBYNgwOc4wL1LzqYGY6
 w4eoFo/7lSIJsbktb2qOVz9LySe2ZpGMnH2T5UZs/sxpZ+K+i51Qw/nMw03dQ5TIyIhbN9Zipc9
 nm98+aIGkTosOyeysPA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXx6pjBNZ9n819
 T68mr9ySZ5HeMExoYFNJ/L1bkyAUtBtYME0pVAwfsNTNVZh7e0GuDpArb53TH5adHBbzeprReIt
 yfnNPGth6bR22rWuIcVeJshvtpJIlHc=
X-Proofpoint-GUID: 23TdTmQ8cFjhzggGSCHRorz4PNg_T-ye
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

Add the V/I sense DAIs of the four WSA8845 speakers, the SoundWire VI
ports and the WSA macro VI capture DAIs to the WSA Playback link, for
speaker protection. The speakers now expose two DAIs, so give them a
'#sound-dai-cells' of 1 and address the playback DAI explicitly.

The playback-side WSA SPKR codec DAIs sit next to the speaker-
protection VI capture-side DAIs on both WSA (left) and WSA2 (right)
buses on the same WSA Playback link. One MM1 playback open brings up
both chains via the machine driver's multi_direction_codecs flag; the
SP<->SP_VI control link in the topology handles the DSP-side pairing.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
index 58158b51fe29..93bee2a97e54 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -257,10 +257,16 @@ cpu {
 			};
 
 			codec {
-				sound-dai = <&left_woofer>, <&left_tweeter>,
+				sound-dai = <&left_woofer 0>, <&left_tweeter 0>,
 					    <&swr0 0>, <&lpass_wsamacro 0>,
-					    <&right_woofer>, <&right_tweeter>,
-					    <&swr3 0>, <&lpass_wsa2macro 0>;
+					    <&left_woofer 1>, <&left_tweeter 1>,
+					    <&swr0 12>, <&swr0 13>,
+					    <&lpass_wsamacro 2>,
+					    <&right_woofer 0>, <&right_tweeter 0>,
+					    <&swr3 0>, <&lpass_wsa2macro 0>,
+					    <&right_woofer 1>, <&right_tweeter 1>,
+					    <&swr3 12>, <&swr3 13>,
+					    <&lpass_wsa2macro 2>;
 			};
 
 			platform {
@@ -923,7 +929,7 @@ left_woofer: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "WooferLeft";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -935,7 +941,7 @@ left_tweeter: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "TweeterLeft";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -951,7 +957,7 @@ right_woofer: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 13 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "WooferRight";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -963,7 +969,7 @@ right_tweeter: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 13 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "TweeterRight";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
-- 
2.53.0

