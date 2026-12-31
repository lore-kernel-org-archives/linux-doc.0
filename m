Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713842;
	b=nWfumi1jn/rq8QMDrl3l7LdPr2VUPeTFyX3ewsog60wN7AcD5JdClJZ65X0Gu2H9DNLs
	 aR+m+mrVZhYYZimTipWR0WyQZOtj9L99oLTBsCCRfmf38cD9pqgV3Spj82/YQdT0xsqpH
	 WfgWDyIcW2Sx8zZlQr7S2CwA/j3MzbgrpHuJtRqosxIWq6wyxMkyx6rILITTrmmHeK3gu
	 cRwqrxqF/rLqAb2yw82TRaIq6xCwOVGIDe9hqPE8Xohn2i1xVrBojLoJVptKuyZ4JsRfF
	 xaBbaQOHCshvS3E5AbKXxcFBCNKtgcDZ5XYP6WzIq1NtlBcbxKv7lixZHBhkeSnbrPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713842;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xVOBSoHeq6ilpKf/8Fu4yRMvzm3L+Z4WGoHqcpXUmqU=;
	b=J6anjqhZYBo/wPunADas528tH6xREkxbw1rC1PsN0nuCOim+OqJNJ8nNTUzBHeWlkhsN
	 J25hcw5iNf03yGpihydfcBjHzv/ZfgWf+83lrIukkdW691Dg5+VdB7VTY2o03/S0M+D0n
	 O0JWTL6J6dLIwcSYRbRtyJ/tXZ4KYOsjAzoiNrm2tzWCmA7OSNovxceNSxPNI0+38jUtW
	 344FE098sRL6muwKIGY+77TktyeAiG2+BKgmGwhLC7ZnRp5EKgH2SdD9WL4hxHVeQLKvd
	 lyixhnqkJYlEdlm0Qqi09eEz24GYtHj+LkZE9Ke6xqkpwJ22I4KqSxgLk+5QNoXTB5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ekBVpAvf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Lr4Q/7qF";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAEDD606A684
	for <linux-doc@vger.kernel.org>; Thu, 31 Dec 2026 10:44:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAEDD606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ekBVpAvf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lr4Q/7qF
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVAZlr81904210
	for <linux-doc@vger.kernel.org>; Thu, 31 Dec 2026 10:44:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xVOBSoHeq6ilpKf/8Fu4yRMvzm3L+Z4WGoHqcpXUmqU=; b=ekBVpAvfeZWt92s/
	ubWj4L96XWbm1PLHFBYXe4nLPVkmQH7Xeh5Ks/pBuWV5paUMib61JVoM4hUu/A9T
	1NHTAYTJOjTKMolCTrkqmSc1HFyed+hEljCeOpqKAcq2bXvKq1KjBRFUCW4JUE4M
	RBch8Mb1LNFz9393BL87flNz/lPn6hTq5DiLN+2nAONkRPrS5ibpOoiyUxoirnn1
	JGAOWikkgUAdA2qDn8MM/VD9xm9Vtt4I+g7o7VdPfe6P2Dd3OfqS5VSk65L9LeME
	Jg6m9p2y73nOcOFq1ZI6pYLDnlrqdtf3M3qp1bY80bJHTl3xNa/dHvjCRrsoiD7J
	vtPc4Q==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcbfh8rc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Thu, 31 Dec 2026 10:44:01 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b9c4f48a79so8194606a91.2
        for <linux-doc@vger.kernel.org>; Thu, 31 Dec 2026 02:44:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798713841; x=1799318641; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xVOBSoHeq6ilpKf/8Fu4yRMvzm3L+Z4WGoHqcpXUmqU=;
        b=Lr4Q/7qF/n9Yn2ZyKNQ4AQlS+UYqJIMqGhuN0+O56XPFdmkoQjOHTozljY2ZgCSJVd
         W7Nrd+JjXSFcAjfoGAbyPkU4Xpcgswfm/EKYEyVCCyehA3BOfQsl7HpJnUj60R6G6vgY
         l1vuNg3JdExB60W4vCqc7iCyTByqOreFhtP2zXarxtQFYKAD+e0CKx6uVk95SniNUWaP
         DIdy358Zx2NdqFJ/rvP/rewidpiBYdWUUGNBFp964XQdK7D7kASGGhO9lsra6JW/x/DQ
         L69NLzo5OJtPtJTldsJiXZZaVaebius93QTpI6Nq/COxkytR0FNf9n9c09+Y+DAwi4mw
         aPJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713841; x=1799318641;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xVOBSoHeq6ilpKf/8Fu4yRMvzm3L+Z4WGoHqcpXUmqU=;
        b=yJB0CGEruEwPL8vMomZgJqqtsJ9FDK2qMRuPov8vqq/HIgbBqyQXDt1P0GfoHRSPL6
         5aIWHfcMnbUXI2qe0e/6xyRWT0EZOG6JV6Y2gDnKF7M7F3oxVvkU2HUeQfJZ0cmGcpZ2
         hAVTvtpGOK7iLDQhmZ/DeqHpcrmOM5wB0QMS24qSqrmZ4PB4ME5LZN/xlRGlAnCIdBCx
         pXFcPEqdMnWvDTfQLKrA8JazX5BwAG0+Td07V46EqzUMvuQfjmD3hp/g2+TY+8ZdopUq
         1SkPNPN2Va2jUvjpTaEsGrDHVQ5SHzc0SAWdHPp7Bd8pO9Bt1EXjSz/X0rjx1EbM+01W
         uKpg==
X-Forwarded-Encrypted: i=1; AL+hErEd/I/vjpTk6p0vpZ0UlXpsaQNpzNepv7/ALe5t2PVxNg/6R2AhK/m4880Ev4MHXrICBo//E36JAkc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaI2GVuCNw9OChO+O13NHAGkRzX9D7E3RIiG7uJbfY+bHrJrCy
	8uzYhmMHHyxyEAUtnAIqj3Hf7nHcL6IuDMrpG2WvnVKVK9EJoimckM9Ulsyysqt1t3XTOyKhl41
	eJ0rLpHYhixb9a0G4WvJhE+Xt9+Uu5OwwTyEt9myqUM2ayWtrYZmXrQZYrfw7cyY=
X-Gm-Gg: AZFdTZc3/31QsvoyuOaP1qiAipWPsWvjV6YIYaYATJ56qXGefGUfOoihFj1N2sQFJza
	B2Oc8Jp/DGxKMXBkKYbehpxce4qiTHishmXs21obJY5fonOGSsEP9R9JSk942TDnsQ0vZLlDOyn
	RZvCdEe5AdHaQiyfSP5YRTLuX/w6hrWstySO3WAjyvYwVdB6bviABRMytUQnHuQO9mCUkLStYxn
	NuMDpziUh7dZ7J+Fs+n5Yx63aBhjCFC6p7ZlOEIp1mnfODI0wl43WEhWbna3WPcw3y4imbOK6D9
	XpOHcOMXjoXiwv5xnR7FtDPy3CkNURmgl71bkm0w5P4PMiJvE0jOdDTdWnTkqkiwSd2M9lyBrJj
	C/jXBHOWXWmtyqu7mGtG3nrcc2hzLuCJJoDPGwS6Zs5q2lji7ZDcjrDQ5bOl+g4GANQvptw4vaX
	xfR5UJnSQjc7l2jQ==
X-Received: by 2002:a17:90b:3c02:b0:3b9:bd13:aeab with SMTP id 98e67ed59e1d1-3bbbaeb5c3cmr23589942a91.4.1798713840503;
        Thu, 31 Dec 2026 02:44:00 -0800 (PST)
X-Received: by 2002:a17:90b:3c02:b0:3b9:bd13:aeab with SMTP id 98e67ed59e1d1-3bbbaeb5c3cmr23589904a91.4.1798713839927;
        Thu, 31 Dec 2026 02:43:59 -0800 (PST)
Received: from hu-gkohli-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm59935444a91.8.2026.12.31.02.43.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:43:59 -0800 (PST)
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 16:12:58 +0530
Subject: [PATCH v5 6/6] arm64: dts: qcom: hamoa: add thermal hw-bin support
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
Message-Id: <20261231-thermal_bin-v5-6-215c58f5d3ec@oss.qualcomm.com>
References: <20261231-thermal_bin-v5-0-215c58f5d3ec@oss.qualcomm.com>
In-Reply-To: <20261231-thermal_bin-v5-0-215c58f5d3ec@oss.qualcomm.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>, Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>,
        Amit Kucheria <amit.kucheria@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798713789; l=4527;
 i=gaurav.kohli@oss.qualcomm.com; s=20260302; h=from:subject:message-id;
 bh=IKxu37K64ko6iEGR4g3ddT8HzjmBIXnDmpbb0ahWCiM=;
 b=xf13XYmoe0Ai0VR+57pvRY1ftl433C3kLKvv0KEKoyZzJwCnqIC8LoPwichE/9QKNoD9xEXcq
 1Zm9/yXaGX7DRLEaVTcRrVzzQoa2+l0GhESoRjhzAx09CRhQyls/YEs
X-Developer-Key: i=gaurav.kohli@oss.qualcomm.com; a=ed25519;
 pk=IdNsqe8rWsF6dbpGHfwPEH9zM0nbOdRH72HxUT9qPak=
X-Proofpoint-GUID: KEvK_IIxxlUnxwtvH4zLPMWtoGp6KLqk
X-Authority-Analysis: v=2.4 cv=RrRQvymK c=1 sm=1 tr=0 ts=6b3631f1 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=k3gFth-Hq2SZAQQvQNkA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0MSBTYWx0ZWRfX2zvP+t4RS/Xy
 fl7f3QtCffpY9M3tElpVdPa1Qe/PKTT4nBZCwYGXbMGAsyI1GZ+fdAAN1hlBgGdj5fVqelcywMM
 /y0dOvSIy/IFJ3PTnYUfXD5uqhNY9fE=
X-Proofpoint-ORIG-GUID: KEvK_IIxxlUnxwtvH4zLPMWtoGp6KLqk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0MSBTYWx0ZWRfX87Xy8mfwdx+8
 sNBm2TogNiCkT23OtUHGZubwKQdwYoGijY8TXTjF3saSkNcF3pOph1LD3J9A8Jizggsksfd+7eY
 PpCW6CnTB90Ui6HSSHXQvPmgywWChAEqHFJ8oPUFF/Jn5BJ2Eo0jrnpR3rykn91zpxUyfMueZRe
 eqXEAA6MidrwL1SKRrAvCFWi5FT+r11IdXQPro9kwyScYsOYaxJXcmipOD+UOLstnkuXmWBqWOx
 5/WSu8Kd55BoFJBMoAdTx4XOAw2a+nTDXBnL4j5G8bc0HClyEyxcsxkWv7nYaEswYqxidAlC1GB
 0Mcd5bnZ9kM/qeOaB1Iv7sp/hH3oDFy+IXMuxpwQPsQ/jdyZHMWtECv1M2qO4zDB3pl0M3lgPOh
 6kNPA4WSHR6D4sbE0hf+J2ExAOd+3jEy42dSc1LsgreruGIoRIC+MbvJs/Kmx2+3wgWeFYUjUww
 SBsQeOmrorvUo97sKtQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 phishscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310041

From: Amit Kucheria <amit.kucheria@oss.qualcomm.com>

hamoa-based SoCs expose their manufacturing bin in a single i-temp bit
of a qfprom fuse. Add the i-temp nvmem cell to the qfprom node
and wire the tsens controllers to it so the tsens driver can feed
the bin to the thermal core.

Use that bin for the GPU passive trip points so industrial-temp
parts get the higher 105C threshold.

Keep the fixed 95C temperature property alongside the per-bin values.
Kernels without hardware-bin support only read temperature, so they keep
registering the GPU thermal zones and throttle at 95C, while kernels with
hardware-bin support prefer the per-bin value.

Signed-off-by: Amit Kucheria <amit.kucheria@oss.qualcomm.com>
Co-developed-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa.dtsi | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 7d540e839452..461ab3dd0ba5 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -2762,6 +2762,9 @@ tsens0: thermal-sensor@c271000 {
 			interrupt-names = "uplow",
 					  "critical";
 
+			nvmem-cells = <&i_temp>;
+			nvmem-cell-names = "i-temp";
+
 			#qcom,sensors = <16>;
 
 			#thermal-sensor-cells = <1>;
@@ -2777,6 +2780,9 @@ tsens1: thermal-sensor@c272000 {
 			interrupt-names = "uplow",
 					  "critical";
 
+			nvmem-cells = <&i_temp>;
+			nvmem-cell-names = "i-temp";
+
 			#qcom,sensors = <16>;
 
 			#thermal-sensor-cells = <1>;
@@ -2792,6 +2798,9 @@ tsens2: thermal-sensor@c273000 {
 			interrupt-names = "uplow",
 					  "critical";
 
+			nvmem-cells = <&i_temp>;
+			nvmem-cell-names = "i-temp";
+
 			#qcom,sensors = <16>;
 
 			#thermal-sensor-cells = <1>;
@@ -2807,6 +2816,9 @@ tsens3: thermal-sensor@c274000 {
 			interrupt-names = "uplow",
 					  "critical";
 
+			nvmem-cells = <&i_temp>;
+			nvmem-cell-names = "i-temp";
+
 			#qcom,sensors = <16>;
 
 			#thermal-sensor-cells = <1>;
@@ -9026,6 +9038,12 @@ gpu_speed_bin: gpu-speed-bin@119 {
 				reg = <0x119 0x2>;
 				bits = <7 8>;
 			};
+
+			i_temp: i-temp@180 {
+				reg = <0x180 0x4>;
+				/* bits = <offset width>: 1 bit at offset 0 */
+				bits = <0 1>;
+			};
 		};
 
 		pmu@24091000 {
@@ -9949,6 +9967,8 @@ map0 {
 			trips {
 				gpuss0_alert0: trip-point0 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <1000>;
 					type = "passive";
 				};
@@ -9976,6 +9996,8 @@ map0 {
 			trips {
 				gpuss1_alert0: trip-point0 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <1000>;
 					type = "passive";
 				};
@@ -10003,6 +10025,8 @@ map0 {
 			trips {
 				gpuss2_alert0: trip-point0 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <1000>;
 					type = "passive";
 				};
@@ -10030,6 +10054,8 @@ map0 {
 			trips {
 				gpuss3_alert0: trip-point0 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <1000>;
 					type = "passive";
 				};
@@ -10057,6 +10083,8 @@ map0 {
 			trips {
 				gpuss4_alert0: trip-point0 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <1000>;
 					type = "passive";
 				};
@@ -10084,6 +10112,8 @@ map0 {
 			trips {
 				gpuss5_alert0: trip-point0 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <1000>;
 					type = "passive";
 				};
@@ -10111,6 +10141,8 @@ map0 {
 			trips {
 				gpuss6_alert0: trip-point0 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <1000>;
 					type = "passive";
 				};
@@ -10138,6 +10170,8 @@ map0 {
 			trips {
 				gpuss7_alert0: trip-point0 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <1000>;
 					type = "passive";
 				};

-- 
2.34.1

