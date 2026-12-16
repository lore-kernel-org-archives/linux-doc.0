Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408264;
	b=Y27p7vNgrnKdPhegBOTPoeVVMPGgfAyLAsjwxAxpe7nrqx/Dj+0z2XJn5zJJ+NTnxKFD
	 n0KRZdrK3HqyO5KTnhF/DIBHLcQsec2pqFOHr33au6tOg67yGvisuu3IKfv16FZZotYi5
	 Cu0T+IC/efUqrdTKHsRoC1Y9tEA2fDtf2Nfrb2jNuO4cpDZMk2ONzu0e4URMr0/AJXRSY
	 mkZ58ziA9sx+Xx/9hU/53ctOd5pSokZegEXP/Gh5+pE2A7qJK+nMK4gKL5QtKvMCGsr9/
	 WHIdAoFdstcItlbzh9Zl00F3UxR0O5XKQx3E37I49/KtWOD44xyfDO2/r6PljDCM4wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408264;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JuorYAq5Cooe7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=;
	b=cJteEbmDTYTAz8FQVTdomR9mFHlumjF5ofgc/KxNJnbvbgF7TgN2is7q+SbTybVtU69M
	 /vcsH5dNOcb7S15m3NqqhFTfvOSTAjUB3QwQO2LMihbWIKoPbv3dWFBjfAUt8RHPOm0qA
	 Oh1nE2ABfHoLmw1E5IUR8BUx0gxeuwMuXxVB6HAsO4CYdKwGhMvKWIazYMLVn5eG+yxxY
	 RQDPaZ0PeXZg/ryod1gaJrmEZ9C4x60yHY998prWs0v6y2vpOrj7sAc6v6SegL9ZGcyoB
	 F2K5Q7fCuVHgf8pK1JvbRaqHXel0FSAced0o3Gla0j+5XFnmoprj7sigbMl7ieAWf+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j2xaxioi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PkbtuPBe;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7800E606A6BF
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 08:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7800E606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j2xaxioi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PkbtuPBe
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7dKHK1573645
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 08:04:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JuorYAq5Coo
	e7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=; b=j2xaxioiWjMWmGEekMMEPmBNOyy
	ifWGNjUTX4JP3uS1PXshp2mDcYlq2Q665weYy8sGOplz4mSCPVdPp1h92vi0/vVD
	uTvn0XuGx1kr5UQrn5f/YcOYdX2FLliWjuFLBDUWQQ9paaKVKPQTM/wS4Zb73fgI
	4D3kcanD1dlCWJe4085tk9BWNmFy1/UY0sl/zG7IGerYMSC2Fba6tLB2tZTDzoSw
	qQXQGawXTsgFCnsIPH8tqifEpV07kmZ2svFjUujyUCkADgltaStBftGcgJdpGxzT
	12Bv5oMfJP+gPz/Ybv4JtO50dtQZvnnKXMldBPyTHeOCWKSMwSRnsJVKqmA==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8updr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 08:04:22 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f04c3c2d61so497896e0c.1
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 00:04:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408262; x=1798013062; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JuorYAq5Cooe7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=;
        b=PkbtuPBerCPbLd0Vz5qco+8gUA65gWS26myQTbv+hutcTc/XanNagv0ND5Wc/ugESE
         nb+74Zkb+Jb/W+1cGt30aYvGN7CA4zWfI2kORkc6U6nsaeO9cmR6dpeKQ9Hdxfi25Fwz
         FJHU8E48yYcwaGtPovlI21Ig5b5FN/IKDvdxiCEZvLQf+FtMNhbJ92sjiUgfeMry2Vvm
         65zvkYOs6pLOevYxzzj87dmfnFIPtqyHVxZjCDrsMqhWZ9z4F9pi7MUKtiHUa0qN+tJ5
         Vwq6PX8u3hkNVMjaJNs7+RTTVC7wzJprehBSf/+89t85B5wXKqBwoNAu3jASOC5zCQHi
         8TQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408262; x=1798013062;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JuorYAq5Cooe7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=;
        b=ZBEJ93lhreeTnUOzsVSMVPjgnHzrU1Nn1Fr+UWIYNJAEz4BzeU+laUBW7fmGv4eqo2
         X5PX2OSica/0iCjidqcpxTMXFR2eqADQxVdxC6Z4/4hwkKLxLpPtRV99pb4NrHq4t2nZ
         0yRt6YcYp5aaKpmcegI4ry59i/TDtO6kdq3cGytzTnP3nV/yHKLlRGpaayOlTx6FNw4Z
         /EDDUP+sI3YAnJGWDvDDcMQS2upJLEq4vcQAGSU0KHTy7xjvb1kfspIz8Wp0jCMIxh8b
         QpDSmIDy4UJphmlBP1QJdlpujjgJHWQfPF7YxrQqqIrk5fv48AMSp8b9kNuqE2lpGU4A
         THAQ==
X-Forwarded-Encrypted: i=1; AL+hErH56cJnVq40MwkCagVMUl1EnfFTkDVzDHB2sLsIW/SrKag3KyMzwFrceehd8PYQ1qX94eCSpd+EfVs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHKmKBWIu8yWtRU9HgCVkBmY5mUn6S8QB9HYp4oKRL6+PlpQUi
	TYkEGVbaim3bmc2m/ClniWEbzt5ea3kLKu5Vp95b5E4hQ6aBFrpmsgwFdVBn/6RUxFQ0cZ15qFE
	ew0+fKRnb/gCmeMvOr5b8ZlvcfAakuFUYLNCMcbmBNRjqHKE7AZN/JJf7IxvhPRo=
X-Gm-Gg: AZFdTZdPxXhNPAswDe/t5IAnfVCRV6BVkpHf/LmeJx7EAJ9TPPyXpNMRB4QoxUq7Div
	rvtTLV97CbW99lnVS6q9ROZ4DtSXubrfKOZr1yf8gU53U4+/0BFzIOmuwLXSN4zqZLtuOS0jGCf
	yRNWnDS+pWA9Y3LhteQPoPrUTbJC5KMgWhv4fQV8REUAEzvzoULSD024MkU4ayjdBi8VYPYIvHi
	og0FydM6rlC1J/aOxXAhUXSi3GRU2n65zDs+fZN/CvPJSxCXgGBdzBZ6k+xNKBPYeuexuRM+KuZ
	UuK2x633KZ60GkyIPS+sXhD54HliHfDSPkw3p4QLVjgOvs8MBMZed7F6FXzBY40QIzA+izrfQEm
	n60+5u6kpZYPxRYLplgGE33MnrEOUpYWgmtuwbE7E5OVIdxHW+eyZKScx4MLijM5Et5fiF9kwww
	k=
X-Received: by 2002:a05:6102:418e:b0:7db:2399:bf17 with SMTP id ada2fe7eead31-7dbd2521ca5mr521734137.10.1797408261793;
        Wed, 16 Dec 2026 00:04:21 -0800 (PST)
X-Received: by 2002:a05:6102:418e:b0:7db:2399:bf17 with SMTP id ada2fe7eead31-7dbd2521ca5mr521708137.10.1797408261286;
        Wed, 16 Dec 2026 00:04:21 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:20 -0800 (PST)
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
        Shuah Khan <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v6 25/25] arm64: dts: qcom: x1e78100-t14s: add WSA speaker protection VI feedback
Date: Wed, 16 Dec 2026 08:03:23 +0000
Message-ID: <20261216080323.19893-26-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b224606 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=1BEd9In6Z6Z53C4sQqAA:9 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-GUID: _aU9mdCh62FRvmlXbM8y5jljif1X2v0_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX/7j//a1io37/
 CysHDqbyPyC4/eZNGzR3uVIycthBXgwcTyylK/frgyZ/QE8PfDPDR/eizWio/UzmfCcz0zrwFyQ
 f1+OxVecIRsAXsCpoKNcCLdZGlV2zD8=
X-Proofpoint-ORIG-GUID: _aU9mdCh62FRvmlXbM8y5jljif1X2v0_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX/zELThxBsWQG
 lEYibVEyqaHILqEwmJX9aj5titue+zB1OJLtRDX4BFjcueeE6JZdfQIRGWRlujC7OdN/j/cmtK4
 LclJJZsW3076p46tXcP0GdGIbS56kmngrestDwVyyo+muOFiVFyaPrZCL5uTrhV00zrmAYehPbe
 JtIErz5Xw8QrX9U/N7yUIOLuFBUrf3jWbMaJMVuZzlPjkyt3X4ltayNSWiOL/19rASNuJPYGUVx
 orPaG1NLxCa4IzNs0yyvcFuJFAbjL/BqlalFaLxcVOAOffZpkJnAqX/JBaAgf8ZQhXHCm8D2dse
 dGCiLC7CPlPoiSo7vqt5uGBHBkCqdTejdop/g/gTBF7xarweJ2LnDDV8KLnLB60CT8JfFfMpWZZ
 p0iTF4yBQ8KGXXueNn3nszbWC8LOC2rWTWf8Y/Q/wah6UmwflTsY3KtqtEO0MgFzZkcRnshaVIW
 r+F7L6DMWTD1XUHwaXQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160031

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

