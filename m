Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129324;
	b=1+3IgfeGdI4qee+HNRTIFuOxYluYMOW84l4OAPQ5W/fiv7Lfpz3YRZXn+REaH6rHTjQQ
	 gYLNONMm4dd4ZolAkYCUOOtDmG45OpDFKQAGNyjfOX55gZvugoFX+ge9ifd/zqJGJaafB
	 xNGOSxjgmu7pYEfYFOVNkaVVArekWg1k8eXNicQSK2G2WWivfW8fYJef6P2qV6WiJlFyB
	 /sr/mpXosxuoASJnthOc19OcAUjhZVK55RG0SLn9Qi8q2u3c7dVpL2hfDa8/cBWkltWyC
	 nQ2j4sySf0UBPqM+LOqcPAk+uBfjCJSYKS6cCxoX7dQZ7QxUiaqV2LzfsNC3Vf0xgHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129324;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+d8c0i3hNU5mKTZP7Y//KNrPmV7Pw5Q18mW2WOEBugY=;
	b=JtWrv1B12bEuc4jhwCOOxT8XVBp9rzi5On2rX7g04q5owc3VJwkwaYF8h4RQqiPH2mKT
	 95ypg9wJ+CEBTARUlsokHI2sVoI7vkGweLaNWVFn5lWpVzdSggk7d7wjamnxoBVEAycn+
	 DW/VMzqN8FwAujwT9bqEzoIHAKHu1tEFiJVac4aLvZkszGhSpS2odCyuGnJqLavS+7EMS
	 uwBJQpV5SgNTyC5B2FVgqdTREeCtDvzfbCHYBnmQk9T1uXbBfbFbsaEcw4cwrlrIRtble
	 WhUAqHcKSR3UarzhXoFWcX8qwBpFQx7DISmi8GCi3k9G8eEvnpuX2T1oI5cAijNOgMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iwZ09V6l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PgZ8fpQk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C0CA60A2636
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 12:48:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C0CA60A2636
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iwZ09V6l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PgZ8fpQk
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQOeY2313318
	for <linux-doc@vger.kernel.org>; Tue, 1 Dec 2026 12:48:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=+d8c0i3hNU5
	mKTZP7Y//KNrPmV7Pw5Q18mW2WOEBugY=; b=iwZ09V6lj5wuiOOIQ54sygbANgi
	Ez3l6dW3jJboCbQtdzOEulKTHImxQuS1XwqAA0vhWMAtJS6X3xP8Q4ooiwA0kfI+
	4M6dbVtueBecd6GQd34C4rtiGvS98DkD2i/dl6uR/XBY6xz3GWLh0EUDdf+QyHxf
	wt1PQYjqAAoDZX4LY7T2p176sJKhdJtaguKrObLSkkDVOyDnWUDuA1/JwTIsRCpU
	HKEdCwGNEhOeQw+7jFmCwmkmbKEBbYGq9AipbNGq24sp6hsnydtqvX/Mlk5SmXhs
	6VMcSntbecwww+TKcmuna3gM/1xKylG5wFA4rLo8H6PL6mC0Dsp3goj5Jzw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb62ca4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 12:48:43 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f5844cb60so1899802685a.0
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 04:48:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129322; x=1796734122; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+d8c0i3hNU5mKTZP7Y//KNrPmV7Pw5Q18mW2WOEBugY=;
        b=PgZ8fpQkpcXAtbuRwKxE0R0GVvELDMmHmyGGwjeoxWvNiO1JSBJT6LRWSJDyLgeHev
         SW0sGAIEDjP4zmbZ3BFg35+zPTl0fo4FlMfTfMwbp1UcTxk4m7B4Jwr5XwyWppow8CRS
         Bd3wYhgutJ57Im+RvnkZu0qerF+WyLwgriet8lpjS3DmwuIA7l+D5WaPYRZC8OjHio3O
         XlhI2HifhnxySvZSphooqtn+AlzPek1AWKN+USvuhdlMlWaYkhel1ELiyt7USrrNYqZv
         ErV4x5cgEELyGcaXQbR3pZulPBJyzhQBfl0m6A1c12TVFXWnU08zLXkzeRlS547V9eHd
         ZSYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129322; x=1796734122;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+d8c0i3hNU5mKTZP7Y//KNrPmV7Pw5Q18mW2WOEBugY=;
        b=uqJo73HagFUsQQgLU9MOlS0WfwwoLKxmm14KoIHUZsuOrVeP641OLV2hXO3XM4ZIit
         VoOaSbnzkfNECVMkgfoH4+lILuWLaFoTPTVonJotu3DVV6WadX43EB8NQsXSw1W05UOp
         orl1K67mKJpWJYWYMqhp3IMLTkprT3OmqusjFY1hpmU9j1c4qcaKDcEtwFewzeWZZhOF
         PUBQuZport9UGUsAYDTVWm1h+vGs1i/8Wseo8fQJGzsmN7WOdQQ3+em7I78mw9JplfWZ
         1EXPCHlvtCCmNkXE//M8wyFiCcf9MOTkm1CKrF77paNjCfHtqfzeaEYlXU/qPsd7m1vi
         IkaA==
X-Forwarded-Encrypted: i=1; AL+hErHOkXEjnhE0jQcaV9eKPhBat5YzPPauAWyFDoQNVrSPsO0xudeSS5QBhwitiA2IjWH2cQJXHT55AIs=@vger.kernel.org
X-Gm-Message-State: APuU4Z98kfiu4vCXcbMkhSUoWqF/kTbqhkKiF2h7Cnu0R9hlP7lj7wya
	ovkLCGM5FcLhTH4TQLiPUpHW5Q8h/tAqDBxNs+MU3cJiP6bneTMa+sM9A7oVvvOv1+SkSVS1zAZ
	kAzH4yCu59euLDmPj/OvTTAT7oSjitMf56gIwSuX9yPnvNuB2KS6ZwuSBTM8rGFE=
X-Gm-Gg: AZFdTZdyI7HRvNQyp/JcRBZxItukQfN9Pl9oaoQaCNZrcdCqJ3WC78GOOMKgR+BXtPN
	V7OrCF/q+9Avi+0vEaCY7QMYnS1LLUPjkAsiA0iLxg9h7mLRHKeWrvOOGPceRZv7ceGx6B0sT87
	8o8wU0rfjgZDF4WHwVHLa5+vET1MrCVMvsddXf35Zj0IHIMhURzpvD75k0iebX6RtkX1HsZEo+k
	QBvtKLkblR+CsZY77UUyVkpURb6UjLXYvwU5lKwCuy9ehw8E7uirRpRL6MsKHDovbFjo0maW9Ek
	TrxuhDTDz5wUGBls+ijpQKnejiqtP971LWRldyUCSxv+olVzNzl0+T8zHXpgP86yFUfDfdMdD60
	LbEIFmGmw64Ou5c6J8Z3mFoKNAUZ6aFUEKsxNrlmZWT3nmywSiMP7qnzbAPLstJi/
X-Received: by 2002:a05:620a:2792:b0:93e:64ac:5dfd with SMTP id af79cd13be357-949b3402246mr6409564085a.3.1796129322146;
        Tue, 01 Dec 2026 04:48:42 -0800 (PST)
X-Received: by 2002:a05:620a:2792:b0:93e:64ac:5dfd with SMTP id af79cd13be357-949b3402246mr6409560485a.3.1796129321712;
        Tue, 01 Dec 2026 04:48:41 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:40 -0800 (PST)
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
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v4 24/24] arm64: dts: qcom: x1e78100-t14s: add WSA speaker protection VI feedback
Date: Tue,  1 Dec 2026 12:47:53 +0000
Message-ID: <20261201124753.196748-25-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXwBxXUJLTquC+
 JCY4mAO2HkXdW6nVwH0VcKSwxKj0cuuuaM/1RSUt1hh9cU82ptIZtQPMTEI3CgDi6FE3cWJgS8E
 PJPmxl0mZlvS6CzV4p3d2PnWIILxM6s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX74mpH4rKfDEF
 X+Ts01/vcIlovk+Pxs9GE7jbkCHPdbbiJPFI/bXVJFolegsrkSAOSkyQAWaH8v/aiIC6BY46Npy
 I+rMPVK3WJMKXKo3HUTCFPN06/8RvEbcURsj1DOu4HhJdvJJBqwSaSpAu6azyruvuk6PD9arYtz
 mnMN4H8S3eAtzm5+EcifaVPVDJnZASMbdiBhghEujY9zIzbJ9CEZGLLtpHWKWHKrUa3YJRriXTw
 P7WixPTaIdADEBBXg5g3Lk+l/QR+gQXXHz5GL8IfRhfznXhWXmqQm+nhUpZmnyXjerqEy5axKKk
 cJPCmSv/lgfLVk9l9WUrnnCJHKwK1btyU0mT238yAHQyKicXBAVkbaE33IITcTBjnQPPimmxTRI
 yY6gS9zlCT6kNWssVYlSIqoBYeMMjbomRO9KAglmc37k+HT8iGFGmALxWii5UB98zGn6pt5/h0B
 jQK78Wl5isfrvy6LxeA==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0ec22b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=07M9w8tHMIt6-5hUJIIA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: NUmw14fpeYZTPFdqBCJw0vVM2weuPEqD
X-Proofpoint-GUID: NUmw14fpeYZTPFdqBCJw0vVM2weuPEqD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

Add the V/I sense DAIs of the two WSA8845 speakers, the SoundWire VI
ports and the WSA macro VI capture DAI to the WSA Playback link, for
speaker protection. The speakers now expose two DAIs, so give them a
'#sound-dai-cells' of 1 and address the playback DAI explicitly.

The VI sense master ports (10 and 11) are picked up from the VISENSE
slot of the per-speaker qcom,port-mapping, which differs from the
mahua-t14s Gen 7 layout (12/13).

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 .../qcom/x1e78100-lenovo-thinkpad-t14s.dtsi    | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
index 93c7e3a02041..c5fb20ef9f1c 100644
--- a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
+++ b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
@@ -477,8 +477,20 @@ cpu {
 				sound-dai = <&q6apmbedai WSA_CODEC_DMA_RX_0>;
 			};
 
+			/*
+			 * WSA SPKR playback-side codec DAIs plus the WSA
+			 * speaker-protection VI capture-side DAIs. One MM1
+			 * playback open brings up both chains via the
+			 * machine driver's multi_direction_codecs flag;
+			 * the SP<->SP_VI control link in the tplg handles
+			 * the DSP-side pairing.
+			 */
 			codec {
-				sound-dai = <&left_spkr>, <&right_spkr>, <&swr0 0>, <&lpass_wsamacro 0>;
+				sound-dai = <&left_spkr 0>, <&right_spkr 0>,
+					    <&swr0 0>, <&lpass_wsamacro 0>,
+					    <&left_spkr 1>, <&right_spkr 1>,
+					    <&swr0 10>, <&swr0 11>,
+					    <&lpass_wsamacro 2>;
 			};
 
 			platform {
@@ -1340,7 +1352,7 @@ left_spkr: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrLeft";
 		vdd-1p8-supply = <&vreg_l15b_1p8>;
 		vdd-io-supply = <&vreg_l12b_1p2>;
@@ -1352,7 +1364,7 @@ right_spkr: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrRight";
 		vdd-1p8-supply = <&vreg_l15b_1p8>;
 		vdd-io-supply = <&vreg_l12b_1p2>;
-- 
2.53.0

