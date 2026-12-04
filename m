Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383920;
	b=JwNlKbLrJ00Oz+b+TYurJD+dSWFdG4B/o0Rx0fadmGV6c4UQesJasn4tm5a/PqHhZ2nZ
	 YLXAdkMeAnRfUaykcn+pWyJr9qvLowK4TEEvg5PtctsNPfmldwakv8E94f62cQ6VDooIc
	 AOZg/qkCNFnHaUtaNj6AyoelPpmeZGaV0mkjfo1rkGXZK34j5TRbgtdZJnpD+9XRlIxTd
	 QfR2BXhi2CBjG6YUcEzk9CYB7s5v4tiCyNESlExqBVIkAlbQ27Sq07sN6Ub35gDJXnXi3
	 6ZK7bJfkjuUzMAnAws2Vd3E0R80WHqR1r139KH1wsaFQKGaISz+Kjw9vWCz7uSCONnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383920;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JuorYAq5Cooe7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=;
	b=UbeS7Pjx6G3sc/vuvMrmjEklo0yYk65VOQF4NYtNZ7fMBYm3g+HU+Nm4mtL2RNzvEGWD
	 kBJh/zGmi8scyepglot/Mq6RjxUhvAqNeS1gHH9E68p+/6NROCxBhSGEAMflF1OTYHf/1
	 0P/CmBYIFFebs7rCMQ5eSNwNIn/aCiRgvUEEX7ZsENhvooLzdtP5wIiAsjWmlnbSLWHZl
	 kH8YRF1v6783V+PsSRJOJqQi3vRO6hmrN5Iyysb3FRUo3EokrtHy21M0C4QewAkj+YwvA
	 qrrrRLNYSOidm9yNw8EN7lId1+3YgKVxM0nTRc535OcC8eBHZdifMrxCARVHDUBo9ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jKvW9Fif;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=atmgi4Ke;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64711606BF38
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 11:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64711606BF38
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jKvW9Fif;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=atmgi4Ke
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BITGb3129880
	for <linux-doc@vger.kernel.org>; Fri, 4 Dec 2026 11:32:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JuorYAq5Coo
	e7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=; b=jKvW9Fif6L7wKG2WCeIz0KEiB+8
	CyMyfur+UNbmBGnqvjRhlozp9F7d1gVxn3UrRG9Tnk9ASilSFKO0k6e1jEqkc07H
	JH61xQp2h8VQSQEmbzjZPwo5M85tA/MoqGgBUrPu9MOvLVWeVlO5H5Go2rc1GNco
	mfjEVJjC85xw54lq3kQQo9NTIDnT4Qntw/GzPR3rkJtaWBHpysK5AFLMwdAcfwq7
	lEr6tkxK+leJ2ECV7Qa+7QFUNozNlnGkSzeRB6LRbd1f/4JBhrLSkTJ8LZsiZcqy
	vk/mK3/Zf1TBQnHr4f7IJ9FvB3dUjep5HyWRwkD67Cxbu3sIG4C4SvreEIA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7uh38k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 11:31:59 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9905fc56b60so595236241.1
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 03:31:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383919; x=1796988719; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JuorYAq5Cooe7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=;
        b=atmgi4Ke2a0MZznunRIljgev2xbxrmKsUj5lmyinST+fWDIGWlQEBH/+4P1FRRhiVM
         p5BldeBRjKuIjPTXSoFTsaRgIq/fXkY/NneWpzyAzI0wZLPnRCJUCBAyLiUYV3JNlf8f
         4tUPGi1HFNAIyGXXcAssV8dr1l6HsUx5UnbICAzXqSWjmn9IAYmAuSWKtIJkPpg3QKZj
         Y+FW03D/FPYwnTbnpe+cVHC4f/jixugBfQUtZ1vUMASf1KqpC8g/mnIwYGFLnH8y0Cbb
         MIDjbkiIQa7S6FZSMhk9AYkimmDzW9nq81JLXl00v3PO3U3BXjcDDIhqU0ZOjSaV4acP
         BLmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383919; x=1796988719;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JuorYAq5Cooe7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=;
        b=0X5kEeCCXcvlXGsex9sKYp0DflC95iEKmUn2YY4xwVJIrKFwN8wP7U2fAg6OnyRRvr
         DdQadOqH7X/6cGt5qwysW/BWucYsMMPKhaO/4G60WwI34HXCgVo+IyuYBdtgNrrVu5cW
         /ERuiX1rmN3q8T7rYMZkB0U7ztZhwEWPKZ3IVKp8/HA6V/wR3xuV8jZ+n8HjrWZxrvgL
         rkubqWpX4S3EYFQYHV82FHtiYaTSDUwjK2GR8XZXCbdGHgWF9oqzvwrNrII1tzb1GP6Q
         fV2VToz3xl+X3C8naakgLCD6smW7nJtN7m42ByjuhxFy4Ai4MRBPh4d6AwSk0s2sO7L9
         CQnQ==
X-Forwarded-Encrypted: i=1; AL+hErEcXODoUytd1Hqp4z8Qu0g8TCq9fNuFU6iVlQokfS+jZi+EMXWJD/Fk6aVVclaROkR+/O5FpJFUrrM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+U+3+SDDlszJqYzoVxSgVoA6oLdpx/UgGc30N63f/DuNkDcst7
	4YW8NYzUdPgc/mhaRJSK+6T5Mug9+zruBQvT9KeVDZNlEwsnG1or24XBNVXtffzgrjdkAYOeLkx
	lkcL9nqBudIfLmEg1DZxRndFRQFiI7NodgDw4V+6gyx/TqQVOCct9/fTJK35ijGE=
X-Gm-Gg: AZFdTZdhCDii3sHTpV8hj/QPQz8w7wC0whQ9ZK+wKKLCJcIfGPqzWm9GflsYpBKwLjp
	KMpg/H4o/1K3wI+YqJ8KjurTjrZDY4kvYva/NvG6Qheui6qwR/HFmZAVxn4GG0fc7e10QZ+0uVn
	32uBr6qEidmWw8rv+KbnoDTqXEZIgHcp1oC3Z3tn/u7Ysi+Pp53SOFe9Nr3k7G/jLHNpJBZfoGJ
	JrWMIMBM7k0e3PUeYLrKsuMpFTPUG/yWbC4KA75ohNgEQWiCB8kYE7FDXqLw4j5IMKBZSPIOtt8
	W7WH3QnXY9UB5Lrt5305ylWCELbKktRIAls45NlEU4NVF/8sDhaTj/lASowpyeKUwadKvXkmmlN
	NKVC8VWzCN+k+UqLHwo7QCeddg7dM5eITcjPXVlp/6laH5g9B3/bAIvIAYtNsLgei
X-Received: by 2002:a67:e118:0:b0:7bf:8ec:4996 with SMTP id ada2fe7eead31-7dad6a16297mr2704315137.20.1796383918926;
        Fri, 04 Dec 2026 03:31:58 -0800 (PST)
X-Received: by 2002:a67:e118:0:b0:7bf:8ec:4996 with SMTP id ada2fe7eead31-7dad6a16297mr2704297137.20.1796383918460;
        Fri, 04 Dec 2026 03:31:58 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:57 -0800 (PST)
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
Subject: [PATCH v5 24/24] arm64: dts: qcom: x1e78100-t14s: add WSA speaker protection VI feedback
Date: Fri,  4 Dec 2026 11:31:00 +0000
Message-ID: <20261204113101.1141644-25-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: DOlx-A2M2fWPBW8o1vpfz3e6ce4CHmWl
X-Authority-Analysis: v=2.4 cv=fo9J914f c=1 sm=1 tr=0 ts=6b12a4af cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=1BEd9In6Z6Z53C4sQqAA:9 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX0orBsKig3OwH
 WDLhQM0a31R72A0w2kUu2uy9UP1BlEzRU04uIwvJT7/B6Kzip1W2uDFL4RiKzy9E14yeCgoeRMv
 Lb8tl0GovUMcM4CSsRmluOLn/sY5K5gwYjC0gKSZFtf8lBfJdYEU+DuRmSOYpyWNKc17623htyq
 nT0TZqE+G86a8xjqXeNPNhGKqSh4131kP3eL9+bepNraGCVWyGxGLU46OqhILSkSZ++xyf3eRSM
 NrO/YV5Tpb7wVdTltyJuqcZ6Y3gaxXbKn2YRVkDpLQSWypR1URsMR8qcgVBr04CdXEetv5z6aId
 s/jKUHSot1NuuKwC5fxe9PYIfSxeR5ZVlzkD7LEpfWPSX//15tB8lyGIX/A3Zrgm6lyGt4NaCl/
 G2E+IbiKtR/E++aKzvMVKe9di1KEFrOFs/r/T1U4XtjyTLxZChxW+AS4Ehn5pEZ7ABctDJxq2Lm
 AiKAUpzGJyXXFcbQNTw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXzTq9yoNfi/hP
 Jjja36GiLNVH2mprIzJZ72+KJgb87oqtoRS2m857/H8tNvMvOjMp8FQarJ8+ekKSLv5cr1zbDbN
 4OHihljzI/dwEPXtN2nbPM6A7hI84VU=
X-Proofpoint-GUID: DOlx-A2M2fWPBW8o1vpfz3e6ce4CHmWl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 suspectscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040044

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
 .../boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi   | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
index 93c7e3a02041..2242bbe59d94 100644
--- a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
+++ b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
@@ -478,7 +478,11 @@ cpu {
 			};
 
 			codec {
-				sound-dai = <&left_spkr>, <&right_spkr>, <&swr0 0>, <&lpass_wsamacro 0>;
+				sound-dai = <&left_spkr 0>, <&right_spkr 0>,
+					    <&swr0 0>, <&lpass_wsamacro 0>,
+					    <&left_spkr 1>, <&right_spkr 1>,
+					    <&swr0 10>, <&swr0 11>,
+					    <&lpass_wsamacro 2>;
 			};
 
 			platform {
@@ -1340,7 +1344,7 @@ left_spkr: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrLeft";
 		vdd-1p8-supply = <&vreg_l15b_1p8>;
 		vdd-io-supply = <&vreg_l12b_1p2>;
@@ -1352,7 +1356,7 @@ right_spkr: speaker@0,1 {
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

