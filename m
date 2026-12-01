Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129322;
	b=nH6oNOltzxGHI3Ivf3XZU8A347NgRD0HOPt8sdoQ/QV/ZYhRUyXpCOrZL53FWnRvDP0F
	 C9DOPELFTCJzzw6IwVgHuXI3XGGRFmlMaD13O2IkAR6H3Vm6p6VTrL7ebvHRP+PZK9Pzy
	 wUGRp/s16qrqiGj3llXwqoX7NIk390WVaGGRNtakYX2XO9edDdj4W4w66KudO6Ocr65y3
	 uVo0sHHvVQD2Zkx8Z+ZOb2OAhmMPUyB+zJSaTVOupVPY78IZnf+Z6n0fPrD1bDec4hQR2
	 faJhjrnuuubEpQH1ZOZaRGHKxZj2pOjBc4UjKWmya6MKu+pq+h5PSEwYEdUba71gKTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129322;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
	b=2QTO++3iysEkVYhhosAucFibZ8tIN1YSErZ7+iqVM4JGAEef3vWGlaR1Ce6qOIfAlGv2
	 kbaDy584JKlP7JsBgZj15dZC/tPOf1wtIZVSbWVbjq1aDfrMhu87rr+9soj+Ey01EFY4Y
	 EwnXMYLeCq83iIn2CNB4+l9QF9jTY1E4wNZMIyuQDfyGinYUvfuXhIGolfX2IF933WbL0
	 z2UpzkKAPLnwhb+CqLkoQOH1demkUST+DQS9UgB3F3Pp9D8nHz0+iiKwOLn9X2jUHy9is
	 PGyZWJmqgN+9BLaUVH96BzSv4aPO4onnkyEWIL1IOfdYq2QvxFTw2SGK+3y+j0MzeRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DH9vwGEv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dBO92zwV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3997F606AFF0
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 12:48:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3997F606AFF0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DH9vwGEv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dBO92zwV
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQAig1722806
	for <linux-doc@vger.kernel.org>; Tue, 1 Dec 2026 12:48:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=jGkkTM3LLt/
	pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=; b=DH9vwGEvTgxxOFlNt2YsftAdRxY
	XKFtzfadFjUish9CDTo9ihjzpKO8fSu0LHPAaSpMdm2yl4AmwZF8PR5LGKJ3iY4o
	7bsGq4ip1KCnMR3n1ONLfSogPXX6KbPTFOO7n3gSAyHi2+u2ssyFagUrG4BHu5LH
	LO0RqLwskufoSCjbifDIDSARCo2Zdaq+WrU38biZdYih8iH0FYD4KvOqc3xYRAqs
	8G8QCXQwMUYimoQ/FTh8ntyjRDIz+sMYvqTXyvSQr5A+YKlzh+n2CB406kqawa2n
	T2oM93uunQQlEVR4Bqe+JNOt8ijJKKPDoX5FBwwz9dwY7V5jX+IBiBehklg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadhfsg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 12:48:41 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a37bdbae0so377594185a.0
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 04:48:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129321; x=1796734121; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
        b=dBO92zwV/Ja8w7hp+veiEFDUzqdTGB5adtF1fosaYtO21J+VLt3KdX2X5ow5yomM+w
         qu71/yZsewjoHMuDIqeXF1+nific/NYsDHP3CLRIMFZys78uaFn1ydd1TO4OYy7GEPmI
         +Kqsj0Y/TU1Gxo+qshbJH66td2jmXazYup6llyzuGY6gTwIX0jDIQT3DS1b1RzLIWaa6
         7H+mmFwA+5vGntGcYBbsTz3J8OQUBs6b3FRCbLCiBiW5Z05cqmePDPmDPHTOq2IkDDzQ
         Lat5eEgoEbiHF1Y0VDyDtuGnwjB0aueq0kcuf983+MTMlG4L4x7eyHiYjH64doKHTiN/
         NP8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129321; x=1796734121;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
        b=raVpznpI7sVf+8L11wJij5dk/gXD/6fMFl91tNwJCvgeHIMvePH7nbg3gX/mUjXkwu
         xGaQhIjXNFQl9PVSP25PvQZk9jFqxohciSKCykKrwmuk6cVpCbLM5rJP7OAfLP9ge9iP
         cLcI0++e3USYGPjgftAdaykIxctR3KhN2+cmlrwY7ug7alUJ0RdGNBKdqsE1E6zplr50
         N2f+ufWURnujfWP7vDTZ7kr7cDWHXw6hhKjvQyQx+XUOT0jHIybIg36/ciFxmFoNpQhG
         w45khl95nNYRziIDNQGOdicQ2pSaPExna8NNIVxGqV/xoelD+CoQHY9X8dYbF8UICo/X
         PIoQ==
X-Forwarded-Encrypted: i=1; AL+hErHsZ5KmyPqH3NeTv00bsjtD78UkG5h+q/GxxKFBG8NRQfescCICpHljSUEdolbGhUb84nAHS2f0pnY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8u92nDacQiPvNIscjJG6IQZoAp2zoiyOr5Xf1YXBNv5qEBsu9Z
	m7TBMXu66yIKNIAKDlastn+VxETrCuN5l3I0uq0dBOHGPc48YOJISEyC7puY0GkorIRu75ilbHE
	ofYoJJ3XnYW1PmZ7XqTHrXDJWGKkeNVIIh24p2Og1kWSPN0yPo0KJ8IEaHdAI6Kg=
X-Gm-Gg: AZFdTZeVK+EPAYY0NYZ4yaZdZJI0uNObTMaPpT4Fl3ADbfm6Xp1IJAR5tzaRoDZydoK
	VPcKKr/uEak5Ooz/xIJkbGN4pvBpQBZdGMM2No9HEVFH3PnimD4ElsNJ00L5pSl9V1j4DQBx7YX
	EbhhHYSmwg/3DxGvuwZpaVMxYPQeXn9WjEgtsHL81F542FCiM+htgiAbN2aPizs45xgtZAxDh4i
	NmvqPMY2N0z3MgrPcY8XPl/I08Jj7o8eSKDzwCsMBrCjUGRHzzMVT3/BdewDhy0kLSBz1AeMBQp
	ccKdWu3jtUU+K0uOC3QHVYk6WJLLkS83EiBjZILunLPk2nbcef7weQLiIYVUhX+IAcIlNOvz3QK
	a1hIg3UNJCtElnCieK2q0iR5he7BXEOxfi6E/bGuwA3k+liA8IyV2lC8fCx6ot0DA
X-Received: by 2002:a05:620a:480e:b0:949:816f:cff3 with SMTP id af79cd13be357-949ba82355dmr6917197785a.5.1796129320678;
        Tue, 01 Dec 2026 04:48:40 -0800 (PST)
X-Received: by 2002:a05:620a:480e:b0:949:816f:cff3 with SMTP id af79cd13be357-949ba82355dmr6917192985a.5.1796129320178;
        Tue, 01 Dec 2026 04:48:40 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:39 -0800 (PST)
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
Subject: [PATCH v4 23/24] arm64: dts: qcom: mahua-t14s: add WSA speaker protection VI feedback
Date: Tue,  1 Dec 2026 12:47:52 +0000
Message-ID: <20261201124753.196748-24-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-GUID: Pn7Spk53oK5FoyvXAMpHvDayl8Zof1Dp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX7WbGxgPFwYIS
 m0n3b1s6YPM5rHOetxCV92SA210txyG32i8GN3PB87HqiM6vhIBEP/EVGR0rywLulMk8ra52keL
 ME5jMgoNkUzNBM5hihHa1Hb2SZ0iiBjY0UBACl2IXNHBu2gMYWtb9dYS2kLPv8SDh5NRLOiK5fc
 TNf904L3yWSdi8/XFFiF39+I08tXfhGqtwUovjCP3u7rxyOLsUnafF8ytXMGm9I+D3I0PLvJjb3
 pxmpohYca76tfKzIGoePs+AYvaA6JN43qrsv4P+OQxTl1BA8/jOd9DqlH+NoZM3P8yGgomXbbq8
 GeJVeXkw7XPE60fDQFHGQcq1L/4N/MJJ/HqtEian5GPE72DgtxXhglHiriyA3ouZNwqwdcNOmia
 W5WYgn0AAAHH+oPESab4LHIt6UYwZlXhgCtkKMEueLec2Prgv+zraXyb2VMbeayBmbw3ODfQfQt
 ILUtl/OHPxMD7sZTnrA==
X-Proofpoint-ORIG-GUID: Pn7Spk53oK5FoyvXAMpHvDayl8Zof1Dp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX6NAa7612xHfP
 GEVVTr4iLef1l4aVXPQNS5Bzbf9eDjlr6ND03VXlX1oJ79p4aW4yrC/heTZzWLmXa7YUMpf2BJo
 Fx8+nj0HQdQuSBBrhjl8tZxihQLNYD8=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0ec229 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=PlqI54VOmiubEWYg86QA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

Add the V/I sense DAIs of the two WSA8845 speakers, the SoundWire VI
ports and the WSA macro VI capture DAI to the WSA Playback link, for
speaker protection. The speakers now expose two DAIs, so give them a
'#sound-dai-cells' of 1 and address the playback DAI explicitly.

The playback-side WSA SPKR codec DAIs sit next to the speaker-
protection VI capture-side DAIs on the same WSA Playback link. One
MM1 playback open brings up both chains via the machine driver's
multi_direction_codecs flag; the SP<->SP_VI control link in the
topology handles the DSP-side pairing.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 .../dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts  | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
index 26d6d8285e04..35419545d715 100644
--- a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
+++ b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
@@ -269,8 +269,11 @@ cpu {
 			};
 
 			codec {
-				sound-dai = <&left_spkr>, <&right_spkr>,
-					    <&swr0 0>, <&lpass_wsamacro 0>;
+				sound-dai = <&left_spkr 0>, <&right_spkr 0>,
+					    <&swr0 0>, <&lpass_wsamacro 0>,
+					    <&left_spkr 1>, <&right_spkr 1>,
+					    <&swr0 12>, <&swr0 13>,
+					    <&lpass_wsamacro 2>;
 			};
 
 			platform {
@@ -928,7 +931,7 @@ left_spkr: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrLeft";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -940,7 +943,7 @@ right_spkr: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrRight";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
-- 
2.53.0

