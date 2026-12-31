Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713836;
	b=vN5rZNiMwJmHlRFvTnT6tIebn9vidaCNSZqQKuNuuZM1VbpLwphDh/BO6ZniGpoua/2/
	 NULa3b3C6zOLd3hfhYxrgJz3qhhyutL4sKU2EhPNcCQP6YIciTYYIHfs2PsEl0j6r8Foy
	 +kzjrkKU8EaXQfqbkZWqvdOngxbUkIjdzt+Rsf6s3C+rabOcO1BoCP+V261/0iVsUvosq
	 SrX4kikvfFv/mcGyLLENnUf4sh79wWr1xBpAp7KSaqELG9hVqaElVaxMmZ1Nb+VEUQ5Mn
	 nUqXQjV7n7VPr1iag4s5jMAHq/hMpFF5bbC35l9M0P7VdWO41iIxccjCcN7BLEY9yyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713836;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yLKnLgy7u+0bn7Vid4zrHRwKf/rWT9MVyhM/1N8BMCU=;
	b=KFkP+9fnG1pGLP0Ijgcb2v2S6G8AOoZ7a+qys0Kg2hXnfmxR5RTCaH2+SAHtUqr1w1YL
	 +RhY9M1zD1Np79l9e9GxQ9y5jAm1cobjZNLWSi40BwlYdghQWbAJYf2fJXIZpexHhNqYF
	 d+TimcfMkSY8f7yULObWCr3HLa2sASlHmYIC6IHRZZQxQNPrUwlxsOAH+olRcX8/IZ14q
	 SHHiLmIYcZBTIny82xdhy1yieq0bjOygCkzQ1ybSDwbNk4XjDIlqrR0Lknc8ub3H8tST4
	 1Md6xGcfxXg4ZO+Vl/yuZz0xE+80CFHodmHLLNZn88Aw1G/NLnICEiByFhb+IfejElg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZE4VoxNx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X9OEx2Mf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7462A606A68E
	for <linux-doc@vger.kernel.org>; Thu, 31 Dec 2026 10:43:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7462A606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZE4VoxNx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X9OEx2Mf
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVAZJCb1724882
	for <linux-doc@vger.kernel.org>; Thu, 31 Dec 2026 10:43:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yLKnLgy7u+0bn7Vid4zrHRwKf/rWT9MVyhM/1N8BMCU=; b=ZE4VoxNxGEKaHmSY
	zXHTIQckiF1scu95zsLyCVO8RCNrQWHw96SSk4gYy9dyxOm3vFPFsKyhsy7W8H+e
	ioDdZvWJ3LgTlxQ1/pYD8Wf5r1dKX98HCC88ZRXVnpW17STY6Oj37wA3GjUpwxpd
	ujf9V1PC9I1wbGRdOr/z/xF0Mp6eOgAx+yywWRCJjHXkQjzj5RL/xFEtPHxKBloq
	tEm9mXmnH715xT0Io6ZgQzGs7Cd3OitNtvRukwGL/+bbTKfmxGm2ZMbK9CXPa6MH
	S4VwtB0Wn7B2a5oaWgYuSO/+rOcdyCMxB6aUlQyySLDLBw1qehXay3OK0JTrGd6h
	RTvWxw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m3akws-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Thu, 31 Dec 2026 10:43:54 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bc38e4292aso3779675a91.3
        for <linux-doc@vger.kernel.org>; Thu, 31 Dec 2026 02:43:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798713833; x=1799318633; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yLKnLgy7u+0bn7Vid4zrHRwKf/rWT9MVyhM/1N8BMCU=;
        b=X9OEx2Mfj2HemRNqhUTuRIi5KAyCcLO5FI9aa0vI+hy7UVOLx+MC5BC+UcCg8ypjmF
         EiutmW+jNCo6lcF9yxad2S7nvRtQdMjjJYchStWSDvACypnIIebWdYRWUOp17d5p26Lz
         hLxxraE96Cd4rGjAMHzVF6xHOZtRyTkMdJDkCUk+z1RXuheHUhp4dlhVgkj4M6y1tSv5
         xvQW1qkjBSRIZHiPMxpcsV2AYVxOeR5oFdmBScJfQARORC0cF81TPRH60yitpiaGBSN/
         msNhFbqpbvboEUaGxW9YKgRfv7AkNxmNPBnHbRyciHpQqkHLmIpj51M20syuOxEibozw
         nzOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713833; x=1799318633;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yLKnLgy7u+0bn7Vid4zrHRwKf/rWT9MVyhM/1N8BMCU=;
        b=B+3p5LuWsFZydrsyrvlgiofyLU0YxWf7JIp1PjsCEAFy6lBrjChV4mhVaGDUuX2DMk
         Oiff7b3kw7T+WpnKrL7C2dhJg71eFAcdecutU/0drYP5y2ST0AOmjcelx9aG0EohE7qd
         VpBX6uys2fEjoIWqCvNYjk6Y4LEIsqbddiBLTyzkD/K2mhZOKsV3NVjDo567TyniUTSk
         fnb2W2sO4JqNRs3kw0EAUQtN8IOtBm6EvsS/0vWv9tpg7zJnh+Oiz/3hR0R4tXhyhdB1
         SSEyspXiaAe2mSQ818hfdtbnz5K2bPucF3wyta1+aOIKz0t7FquGghOBauXQ4dXzyHGD
         QGfQ==
X-Forwarded-Encrypted: i=1; AL+hErEylGMcZ40N8dUeqCpGN5FAcOl3Nv23GosF07FD83FDZLeWKEo16BGGfs6Pta3xaSCFDzq+ojejc44=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgwCRszyk5ICNqYkAXlRoorCiwb1Wqw6QpS4bh1AyeULmEfYsF
	yvjqmImhvXRYwH5AnXSzNZcRuKUOGpJGOx7XR9zH+mMH96KA6JFhuASor/2aGYH191AcSIy73HI
	Z3e9P9fhR+OVJQxyXvxdsIGwyzu/8TyUdr/0E7sc27mS7+XoBTZcVP6pvhRlLyaI=
X-Gm-Gg: AZFdTZc3jkOxNqW5FMTVNHaXv0q4xOAeSnms9IGMQCSO8Iuf7qjXMDYRmfgZ+jhDIYg
	RQvjjx/qY9HJ5MajlKPceHKvicqmWvk5t4GSl260aeG4pHtU594vHk1eUVygK5+GjEOJsqBCCny
	UTRw3rTqG8RoT/ZWXzCkMXMrgZg+Zxf2Nevg96yZf8GoMtzKmd3ku9w+1b1/+Jr/WJibuepBn3o
	NlXYdze918e8KY3+cxspO1qNhBx+cJPS7SAjhdBBtzqhTHL4F8y4U//8VdgIrTtLErnys5KT3WX
	RjynOV6bGMWfXlFDvbKulk/j0ngatNa5fAIuugFDCEoWHSpVHiFLgBQTDiCwQbq3AAu5KsdAJyd
	CqxVbUZZ+Sz8glNvR3VkwcmtAwfYmAQvRocFTC4aH7BbNIOcCNOf5oyQX83mVNWe3CCvB3WrXnp
	mzMYPp93xRSxxGiw==
X-Received: by 2002:a17:90b:28ce:b0:3b1:8380:a9a0 with SMTP id 98e67ed59e1d1-3bbbb8d9248mr21356440a91.46.1798713833421;
        Thu, 31 Dec 2026 02:43:53 -0800 (PST)
X-Received: by 2002:a17:90b:28ce:b0:3b1:8380:a9a0 with SMTP id 98e67ed59e1d1-3bbbb8d9248mr21356425a91.46.1798713832845;
        Thu, 31 Dec 2026 02:43:52 -0800 (PST)
Received: from hu-gkohli-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm59935444a91.8.2026.12.31.02.43.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:43:52 -0800 (PST)
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 16:12:57 +0530
Subject: [PATCH v5 5/6] arm64: dts: qcom: kodiak: use thermal hw-bin trips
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
Message-Id: <20261231-thermal_bin-v5-5-215c58f5d3ec@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798713789; l=6428;
 i=gaurav.kohli@oss.qualcomm.com; s=20260302; h=from:subject:message-id;
 bh=oBT8BUqjIRKUb+LaSL6+FrQUP3rulWBkmaqEljL+ox8=;
 b=doZH9o9C4um63at8tpB4uhVWMuCpSpZMXkuBMa6IdsPnnK8MCaF1T3TulwdNF8zWzOrobGxsB
 qdXtjbVrkw6DgcLZefv418MwLb6H/kdT+kQCmyuzsvupg7bkWyLtqWP
X-Developer-Key: i=gaurav.kohli@oss.qualcomm.com; a=ed25519;
 pk=IdNsqe8rWsF6dbpGHfwPEH9zM0nbOdRH72HxUT9qPak=
X-Authority-Analysis: v=2.4 cv=KLTPn1Fo c=1 sm=1 tr=0 ts=6b3631ea cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=qTZB-rSUoNwGSBBruFQA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0MSBTYWx0ZWRfX4+6/wwPP5jl7
 BDbLi8/V2fpmIw9+ML4FnlBl/abi8M1vISchmM2DGP7QmejRRx8Im69V2SEZ4YeEi7+bKDHiGOI
 /uaH0SyIxG+6oH0s4IctzN5RnDy9B+s=
X-Proofpoint-ORIG-GUID: StUVEX-qXLH-2R7F-JVrkGtDnRUDJw3D
X-Proofpoint-GUID: StUVEX-qXLH-2R7F-JVrkGtDnRUDJw3D
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0MSBTYWx0ZWRfXxje9EQpiBLB0
 LkI0Wov+EdnorrRzeVH9F+ve6IOw1um9rhoyd658ad4vCHGULVF8j4HwxKvF3yZAUKxtLdWUuWx
 ONz0A0dfXl/1W1FZaAiJiYbVNcLudjLvcb9zGos77yV+j8G7y4D65kQKPoYUiai5ZdWRZE0itf2
 07XO0tTjp2LDyoKXk4LYqsXk7r2n7/MSiM6mf+P8UENoLVPkiY3PWAlC6I5buLQGT8xBA+BPdjX
 Ql/e4Qib9316e8/xBqz435ysVFwYwL/Zb8GHytQv824BPWiDqjfeXgPjXbT9gGI1SE8WpQsS/6M
 IpyfscXkGjXUm908Xd9gD3fxVpzEF8Q7VbmBJ3gTb4ruRq0f8loYFLC/kSQY1Xa61XH3LBL2ft5
 51BAX/dItnUWxA8788KYnN45Q6aHnvG2PxzYobpUln5UT8EueJL5LOIHnp1Xq5Aa6xoj2MIOSLS
 AM0INbVtIwM6F0nuB/Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 suspectscore=0 adultscore=0 phishscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310041

From: Amit Kucheria <amit.kucheria@oss.qualcomm.com>

kodiak-based SoCs are binned at manufacturing time, with the bin
computed from the jtag-id and feat-id qfprom fuses.  The tsens driver
now reads these and feeds the resulting bin to the thermal core, which
selects per-bin trip temperatures.

Add the jtag-id and feat-id nvmem cells to the tsens nodes and convert
the passive mitigation trip points from a fixed 95C to per-bin values
(95C for bin 0x1, 105C for bin 0x2) using the new
temperature-bin-millicelsius/thermal-hw-bin properties.

Keep the fixed 95C temperature property alongside the per-bin values.
Kernels without hardware-bin support only read temperature, so they keep
registering these thermal zones and throttle at 95C, while kernels with
hardware-bin support prefer the per-bin value.

Signed-off-by: Amit Kucheria <amit.kucheria@oss.qualcomm.com>
Co-developed-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 44 ++++++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 3c68b84ee29e..9e0b9cb2bddc 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -1028,6 +1028,18 @@ qfprom: efuse@784000 {
 			#address-cells = <1>;
 			#size-cells = <1>;
 
+			jtag_id: jtag-id@180 {
+				reg = <0x180 0x3>;
+				/* bits = <offset width>: 20 bits at offset 0 */
+				bits = <0 20>;
+			};
+
+			feat_id: feat-id@182 {
+				reg = <0x182 0x2>;
+				/* bits = <offset width>: 8 bits at offset 4 */
+				bits = <4 8>;
+			};
+
 			gpu_speed_bin: gpu-speed-bin@1e9 {
 				reg = <0x1e9 0x2>;
 				bits = <5 8>;
@@ -5816,6 +5828,8 @@ tsens0: thermal-sensor@c263000 {
 			compatible = "qcom,sc7280-tsens","qcom,tsens-v2";
 			reg = <0 0x0c263000 0 0x1ff>, /* TM */
 				<0 0x0c222000 0 0x1ff>; /* SROT */
+			nvmem-cells = <&jtag_id>, <&feat_id>;
+			nvmem-cell-names = "jtag-id", "feat-id";
 			#qcom,sensors = <15>;
 			interrupts = <GIC_SPI 506 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 508 IRQ_TYPE_LEVEL_HIGH>;
@@ -5827,6 +5841,8 @@ tsens1: thermal-sensor@c265000 {
 			compatible = "qcom,sc7280-tsens","qcom,tsens-v2";
 			reg = <0 0x0c265000 0 0x1ff>, /* TM */
 				<0 0x0c223000 0 0x1ff>; /* SROT */
+			nvmem-cells = <&jtag_id>, <&feat_id>;
+			nvmem-cell-names = "jtag-id", "feat-id";
 			#qcom,sensors = <12>;
 			interrupts = <GIC_SPI 507 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 509 IRQ_TYPE_LEVEL_HIGH>;
@@ -7176,6 +7192,8 @@ cpu0_alert0: trip-point0 {
 
 				cpu0_alert1: trip-point1 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7219,6 +7237,8 @@ cpu1_alert0: trip-point0 {
 
 				cpu1_alert1: trip-point1 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7262,6 +7282,8 @@ cpu2_alert0: trip-point0 {
 
 				cpu2_alert1: trip-point1 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7305,6 +7327,8 @@ cpu3_alert0: trip-point0 {
 
 				cpu3_alert1: trip-point1 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7348,6 +7372,8 @@ cpu4_alert0: trip-point0 {
 
 				cpu4_alert1: trip-point1 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7391,6 +7417,8 @@ cpu5_alert0: trip-point0 {
 
 				cpu5_alert1: trip-point1 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7434,6 +7462,8 @@ cpu6_alert0: trip-point0 {
 
 				cpu6_alert1: trip-point1 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7477,6 +7507,8 @@ cpu7_alert0: trip-point0 {
 
 				cpu7_alert1: trip-point1 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7520,6 +7552,8 @@ cpu8_alert0: trip-point0 {
 
 				cpu8_alert1: trip-point1 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7563,6 +7597,8 @@ cpu9_alert0: trip-point0 {
 
 				cpu9_alert1: trip-point1 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7606,6 +7642,8 @@ cpu10_alert0: trip-point0 {
 
 				cpu10_alert1: trip-point1 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7649,6 +7687,8 @@ cpu11_alert0: trip-point0 {
 
 				cpu11_alert1: trip-point1 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7764,6 +7804,8 @@ gpuss0-thermal {
 			trips {
 				gpuss0_alert0: trip-point0 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7791,6 +7833,8 @@ gpuss1-thermal {
 			trips {
 				gpuss1_alert0: trip-point0 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};

-- 
2.34.1

