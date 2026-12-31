Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713822;
	b=IkBlVkgDB9NgmxjkvQHN3ebzbyCearxRBoIFJRwfshgULPUUrC5DbX5rMdtr4S00H3CV
	 aCkathTqqpivFbffMKQkOgIeT9REBVR1GP925UaMP8ZrkvGsZlpTFtwXycgiVfE207ULb
	 iwatj0wm6Eavz7EVofPWnM/fUp5b+5MsGwdrRPIfwps+CskVZn7gLentywOZ7sOOlXRW0
	 H4h6fg8fs2NQeNf2yQxG/BO50D3nqzxsBKtZCzQ3PXs9GptxrW2d6qMuYZt9prqavWYK9
	 Kr2POOIOUNwLKgZ2vrbYbRfuYAkg5LLyB5yYYAUlesWgo73pOQo8Sm8fBEunoiSzFpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713822;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tyZFDg6jBnJdGRE+bSgh0Rn0XOqseM6WRtLWsH5EXXg=;
	b=eMX/4CRDIG205gVejtRPUwyW/x4Zws/RatCfl32/Isht83M7zitBZOnZV2Mmz8xXMxAz
	 nN6WvNzKYpYM2bX5kCpzltVm3W0I4Rj41IWVBJk8R67/vcOCNQTldXPRGZyS1Y0DrIHn+
	 fpdKi79YkS8Du1LURn9Wqo+le5Fd0kTHSYgLh2WKYyp97SOIZW4CPbsKnUIHJXqBYQpG1
	 X3AFovn+Km+8j4+Uk3dlF2r6llxzCafKY8kfs/34vrwvp8oK7ZemdnMll0PKhT4BtGEtA
	 hmkSrhSnxst6C2gbvpZAyIjTow//EIPhMuIq/HG/bSp7qiNbAdDUtlztzojFdgC+aIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MclaZGzT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ok0vO+PR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E8D5606A697
	for <linux-doc@vger.kernel.org>; Thu, 31 Dec 2026 10:43:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E8D5606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MclaZGzT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ok0vO+PR
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVAZbMB3440052
	for <linux-doc@vger.kernel.org>; Thu, 31 Dec 2026 10:43:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tyZFDg6jBnJdGRE+bSgh0Rn0XOqseM6WRtLWsH5EXXg=; b=MclaZGzTHKmhoyPZ
	W8hO0ANaB3RlAEMpKXlwsqNslmouQ9IT3KOURse1T4VqbsD7jvGI05BWyDC0voQG
	nWg/Cx5txPHwRxJfSD//zqywQLhBrJvzUVGDHuur3h9ZHvsJDel7sm10HcomrgAl
	MKYK95g7Vnxu+Hwteri/BtizVCvg23HikFakYZLfGndhu1G8rn9WHf9yUfntYQd2
	0zSqhB+pq/UuN+vA53vWGy219Vaghy54VmeFnr8UoZ3HgUNY42A7KumOBUVWOr05
	M6c/JmfwQpRfljP4FNLH7kxxHDoBgPh8d8KrozB9VFCDQ7AplpQzvq7Qzm3Ry5fp
	MqS6XQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvmawn6tx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Thu, 31 Dec 2026 10:43:40 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bc6cd56a05so4850806a91.2
        for <linux-doc@vger.kernel.org>; Thu, 31 Dec 2026 02:43:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798713819; x=1799318619; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tyZFDg6jBnJdGRE+bSgh0Rn0XOqseM6WRtLWsH5EXXg=;
        b=Ok0vO+PRZG7i20CCO40mQYFN9NYk+dXg4dZL595wjuro70naOrvK38kEEhZEWegpmP
         sKRfxaHxTcPeEfsrx+Fn4CQDFCl3ejxXq8FKyEY2SRA/IG9U7L6Qx5KTuR4gPvG7GsxQ
         rH5vDf4Oll1NFAxLcJyFeU8hEOT2Y4cFq790WB1pL5K+q7xzYZzPmY902qWi9qHThcDu
         KM4tYtzyLjYOAhLRkFoa5eK9t/kAiZY2/78o0LL3n4e9X/rmEmJ5L79Gd36/bgPNQAjj
         oJCcQe4HmVvVPyEWiuJLF1Bjn/+eUxotVbMALYYiPKXNPHj5PLvy+YNzLKtAITimLiJe
         VkPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713819; x=1799318619;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tyZFDg6jBnJdGRE+bSgh0Rn0XOqseM6WRtLWsH5EXXg=;
        b=fc+CexJm3H3ClgLEG2hmmTCkG6bDRRNVpQRsp/CBQ4vC2NQewvKUuWmC6Lp8+J3fXq
         hI/UW44e4/JjUcC8sfMQheAs3HB66sNVX4s/z6h7jqbcCTsw41nOgIb/e6C2NW1sDyb6
         WO2oMqhVXHf60EQ8f8dZ2xiGPrdYDIpPudJPs3Vga9kuHp4ht83/ot6DFo5qMzzQ11ED
         2PLtyQ7iLKj6I3Jn68m/7puEQbFEbkDIx3xkJGeK0wWwFqRHRxc9DcOtoMDB0BoKg95v
         DITWvrV+W8vhPIddJcM4A2xigrRsJqFBRn6tTyFGG00bssaHyR1sBggSOxa5aot+onS+
         ELUg==
X-Forwarded-Encrypted: i=1; AL+hErFCcY7TuWWqnBihgqAh/APzOoilJLDwpnRIxNvTA8Rtr7C075yzIDw8FjyJm2u+/sfzYO5uW05D/lI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHG1oFXBeVYiYmVx/XxqLC7A5hAK0ScjASZ6pNxDdb0eJwoSMbj
	tsdf9UtMgD08Wq2RiE3Ev4lOIOn7oolY4YR2dmCmR9r0UhBE6445lpj+8C4dlLkCIGyYUJR2Th5
	p/jwalRFCCIY8zvZ4+V48Sdt+GCHJ69ioi0A1RHr9zB/F4xjs7D811e71W7wRAgc=
X-Gm-Gg: AZFdTZd0HYdzBQiZwvjbI5E1o8CkuXgi6O/humesB5/L2Kw0341zhM+U9DG+m0e2emw
	5F6FOx1sjrOEUXhXpL1Gp3sfi3RzFwHuEpXKLh2EiQ+bd6M2zTeNUER6zf4+zGYlIuU43NcSRFJ
	WRr7bFGNBEKkZHFo8IWinmx4UyHvfWy6PA/ImrUW+ogV7CJT3czYTnYQz990tXbWsofaAafGkBG
	SsLlcCL+58wWkkZ44G5+w6UaiMOhFBmlP4HWdOT3FE/qF4zI+eNPBmWrDq4kxlH8Z018PjC09az
	d/E7LpeMoiO/Sepkrsqy/q906Ws1dGRVx3mS83W2fabrhNoROVp0dlHP7fNomqCY7jhbx1EzynA
	ThsnwxfnaCa6eV2NzTiPQE/V37WGQxhiGbPRyrJwNlI5bGY9ShR4gPG0Asi1YKbwa5cXxHVZcOq
	zszJP7esYkGHwnQA==
X-Received: by 2002:a17:90b:52d0:b0:3bb:72b1:2445 with SMTP id 98e67ed59e1d1-3bbbb7d61demr23432800a91.46.1798713819224;
        Thu, 31 Dec 2026 02:43:39 -0800 (PST)
X-Received: by 2002:a17:90b:52d0:b0:3bb:72b1:2445 with SMTP id 98e67ed59e1d1-3bbbb7d61demr23432778a91.46.1798713818671;
        Thu, 31 Dec 2026 02:43:38 -0800 (PST)
Received: from hu-gkohli-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm59935444a91.8.2026.12.31.02.43.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:43:38 -0800 (PST)
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 16:12:55 +0530
Subject: [PATCH v5 3/6] dt-bindings: thermal: qcom-tsens: document qcm6490
 tsens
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
Message-Id: <20261231-thermal_bin-v5-3-215c58f5d3ec@oss.qualcomm.com>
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
        Amit Kucheria <amit.kucheria@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798713789; l=1843;
 i=gaurav.kohli@oss.qualcomm.com; s=20260302; h=from:subject:message-id;
 bh=DlJILnnIwPkNc9ycxMxAczmYCMYuq6dLS+tb5ah+uIM=;
 b=PQw8RNH6Uvcvt6ZbapM3moYjGTlI2RT9G+YTe1QPhzR3qLev4vABtctFrPMKfpP3KmmIVcaHh
 9GjnC+gOJRaACwz9BiW4GlDqagL/KjM8gzjRL7ZLcFGB9qP7NAZxAY0
X-Developer-Key: i=gaurav.kohli@oss.qualcomm.com; a=ed25519;
 pk=IdNsqe8rWsF6dbpGHfwPEH9zM0nbOdRH72HxUT9qPak=
X-Proofpoint-GUID: 7BYmpfov85e9q1a7OEsNQTSzwEwDhZYf
X-Proofpoint-ORIG-GUID: 7BYmpfov85e9q1a7OEsNQTSzwEwDhZYf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0MSBTYWx0ZWRfX4ZuHq81P10wn
 uUW+eXZI+weC9QuNHhwpReRHJ2RCZlZVmUtPaGd4l7w8b4PMUAkAkz+JYFZXVbsg6wkqzYDK6Fi
 NgO5V8M/kdhyFxIZ8Oi/q2B1vqS0AIs=
X-Authority-Analysis: v=2.4 cv=I+/w19gg c=1 sm=1 tr=0 ts=6b3631dc cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=VzBDfsQTI6wPN1YFWBEA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0MSBTYWx0ZWRfX9bqTA7uX/6m1
 MTIF5JIMZVeTxWIgm6AncoM5oFQ4ULlctjBTH6Igyrt0TT0KsR5K64XC1zCEsf80BbX2ja9B/qZ
 kM7Z7UU8EYBqQl8BqkI/+UdFDGuAH0X4pRApkYS00hGhuaIWcb2cN58w/u7MaFjqAwUse8Rx2WV
 k6msHHuC534BYDBWR2GGksuae2+SV90nHNzYg7ro7ugHNp5kotVzKcd/tU8cCfN3aEj9SXCyZki
 l1DpsSJxBCSfe5JctpSRr+seff5Ks8F2jqSqkRoHoMWUEXSBH2RXKKN/ppjgnmavSJ5lFnllJeK
 tltKHzg9FK3R937R7f2E0oardGplb5NH3BY+9c5WNdwWHKfX1Qb0eZ550z5twEw47xgfymfU7Ej
 l4mKA6QX2psPQc5nPYoIox9c1M7eOhXMIy80kJxP6WuZy18Aaj2flc4VYckOeuzpelgr/A9u3KX
 SI+2JHIR9zqtSv2hTGg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310041

From: Amit Kucheria <amit.kucheria@oss.qualcomm.com>

QCM6490 uses a tsens-v2 IP block and supports hardware-binned critical
trip points. Add its compatible to the tsens-v2 enum.

SoCs that support hardware-bin critical trips read their manufacturing
bin from qfprom fuse cells rather than the usual calibration cells: a
single "i-temp" bit on hamoa/purwa-class parts, and a "jtag-id"/
"feat-id" pair on sc7280/qcm6490. Extend nvmem-cell-names with two
oneOf branches so these fuse-cell names validate.

Signed-off-by: Amit Kucheria <amit.kucheria@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/thermal/qcom-tsens.yaml | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
index 3b440f395fe8..a5c4eb46ef07 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
@@ -67,6 +67,7 @@ properties:
               - qcom,msm8996-tsens
               - qcom,msm8998-tsens
               - qcom,qcm2290-tsens
+              - qcom,qcm6490-tsens
               - qcom,qcs8300-tsens
               - qcom,qcs615-tsens
               - qcom,sa8255p-tsens
@@ -246,6 +247,13 @@ properties:
           - pattern: '^tsens_sens[0-9]+_off$'
           - pattern: '^tsens_sens[0-9]+_off$'
           - pattern: '^tsens_sens[0-9]+_off$'
+        # hardware-binning fuse cells: a single i-temp bit
+      - items:
+          - const: i-temp
+        # hardware-binning fuse cells: jtag-id and feature-id
+      - items:
+          - const: jtag-id
+          - const: feat-id
 
   "#qcom,sensors":
     description:

-- 
2.34.1

