Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016363;
	b=Nx57sPxJ3/0sSKusVGb0dYbZCkMsv9u5qCootpJjsaengPH2y3R75Cd38gFfbmlONhY3
	 dXWxZt6EiJC1p63xVQOMa0oPR4WFnZFcutpUighDLj9EFDDitjurCZA0iMHe/kahs63GG
	 K7ekVjuoQuQyxLKARUztQhAxkS8Nb6zgljXte39lez48H1ek84OP1jnXnAGanKXnnL2dm
	 D43kYlm/IAH2YIUUV+foig9RzorhmRiXgMmvqBzma59x7E+Fv9jy7CbRTOJWZa3jzzDBg
	 9h041AmxBp9DXBl7GdxNO9mPQv9nHOfVz7KgK6THa0E7cCwFgPN74Mp4370T/RUwvbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016363;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CEwA3Roe5dbyBJSYIXRGzDvxExFCnqu8vsoH9e0O3go=;
	b=NdaqTL4JEcfHTQyzrQ50IPwJL8CCSiRYGTf++qVSTcG0OUqIYZ1Bxhc+SqpFw7874PaF
	 X3pgIovng6RD9OTatgDHptvTwhlMmu0pu7fqtdcvWKXIBCbrfutNLBXeRVbILr2heEaeu
	 2RIhm5UqDOiWU6A7daWMSgS9lW25XzJRp5V6/4z7VZ2rPPkMCNRLjHEcacTupenTUGsS4
	 OjsQjr8LIQes5FF7K6UfYnOYoQg04pBBlnRTsGY38v+WJgVHP2ZCMg0seMl5hXqkw4I/T
	 wfGc9x4wiINznV6/ehnA8tnBTWz8u2adghUCaZrIsU5jt05tcu/6yzCbV1zlOOBYQGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e3HcZxkT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nmko09+2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4149C606A334
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 08:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4149C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e3HcZxkT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nmko09+2
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pCLA1019771
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 08:59:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CEwA3Roe5dbyBJSYIXRGzDvxExFCnqu8vsoH9e0O3go=; b=e3HcZxkT5BIapDBe
	aQaFOyjvVAYIrKBBwoJKSgQqUAEKJXqnOJnXSIGaergq5/el22lu/xw/KoK6/kYT
	55CDf4v++9dooHveEzWGGTX9D/pVuf/jZIUvnT4EtccvitokA7r2Zb65DpxbHlfa
	b4PZhBvTzvqF/iDe9DmP6gd4t8EsL4zxE0HFdqNflewNOYzrJ4VyEG8sgvYSnzs4
	cooIVEH3QJe9nn907E4cwu/jc81arsxjCj73PDPavDYFre+vR/OHFgEBeVMGZBaW
	njMYHYADlJuUd27ZWGS1rA8FfxXQQfQCDk6ASCWvDjSOnR4nWoU84WihKJLKREwd
	lnFl2Q==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr8q1rjxa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 08:59:22 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f533b196e9so22133025ad.1
        for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 00:59:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798016361; x=1798621161; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CEwA3Roe5dbyBJSYIXRGzDvxExFCnqu8vsoH9e0O3go=;
        b=Nmko09+2OOHNcTZdQydTPZraG2VQnrShfqdd/VHOcT34CJJ1C7Weo41Jh5Q9UI4/mH
         2TKRs/t3YQTNfZ96flvUf7zBAWw0Crskv+AQX8bGH4InrRUlGDDf1c2hFm9Bj0RQCqiJ
         JHtCOAwfTwC8k2KQCcXHQoVzaBETAmfDRK1l9Fi5m0kf5DWmW0/hNLSN+e94YctEJEby
         uZgiw5l7L8lKdHvnsxmmMCTMAp+EuFu04GL0psgYCYIPmQAmnJNVPkS41EgWAG2iRj7m
         7MjtsO5ZzMlLNvqPWCkrx0Q/tpEdDbza92VeS4fXgMWGPjgv/QjWawseA0p8e3yQATnR
         BmJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016361; x=1798621161;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CEwA3Roe5dbyBJSYIXRGzDvxExFCnqu8vsoH9e0O3go=;
        b=JrJTP2lo6u6jYgCRP7wOGYce50qVxMBNchTwmxD32SMzji4Vk9hcLhM3mLyImLUscp
         lH741Oeqqhei7/qxmoWKTBQnmgCkMByz/ULIgqj0ZEA7Zj77+ShGfets5qRNEgisoZHn
         dIL0NhqyNnmtnxGpb1VqTmJMM7avzZqxyJO0AmZGpoTaHKuRlHErNZ5XSY7MCTSBPUN0
         lqaNtvIkADg+J57VvHuGT6OTcZVqGBqJWG4px/I1jkis4n+/eeXbydkuEn9P83QsORN+
         kciG8/k25qvFp5ZcNBw1IDmKBYJf0In9UzTxG1E93a1Jear/4YEJxdYB/xNGiOl5+UjZ
         ichw==
X-Forwarded-Encrypted: i=1; AL+hErGKS4ym7TubvBneIcU4QI7uRQNG/hEIC5evrpckCmmI/L0XiFV9VTWDoPF0XBnx/fACmAT3Sz/N2+w=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3udrzQEcPtxM1yb8bqFDkA9nIdZmDw800rdGi3M/Gns+OEx1s
	M4ItxARdwqhKNgPvGr3XLaoRnd5KxQhaXSi5qXSdIiDvnHJbzyKaOUbsTHviZZcdQHpThQ2KaV5
	LhHN3rHjEm9zBohcAfZD69QuGqdi3IuO1H/wXyNrJZoStYLf180phpQrXpfGdGgs=
X-Gm-Gg: AZFdTZdgXpW9tkzHwtFQzqkbTKGIjucU5Tns9tbO12JvjRyh7ai9E0VSyZ3avAzFdmi
	g9tCglM40cI6NArPDb5uMzAaa43+WgTRqG8Ieq7n1TlkiOluHfwZPF/v4fvb6dn9lek1Dy4U0Kq
	nI5YLdlIVsAreYulAPWxMvAuskvsA1To4K+2IcwX8cpLfnPPVS8LXOX7D1NUN+olFSycYIv1mlE
	i2eGi8SFE9lw5TFiM7qPFzTfZxYt7rNkOhKb4nHwFweSYbKR8JmlNZ2ppjshGIRo19aOhHIQmC0
	CgcKktNDCvxxhx1wBRmkRaJuswmoFKYvLr/1I24pqnKX0R56BnRhTi3rchJ1BVX595hoMgsSGdX
	NANQTDjd1XnxU3yFmZySrbjlp77oOTBu7XvBdYv2ske+hiS/RjTIB3fiSQZMh5DHQQ4AG0ZggKF
	K8ll0cJ8dbBuhPpq+/DmZIHbkUeefFVTb+fwrHFSD7nXLqVRcrpw==
X-Received: by 2002:a17:903:388c:b0:2ef:effd:4606 with SMTP id d9443c01a7336-2f77210dd24mr42434605ad.2.1798016361204;
        Wed, 23 Dec 2026 00:59:21 -0800 (PST)
X-Received: by 2002:a17:903:388c:b0:2ef:effd:4606 with SMTP id d9443c01a7336-2f77210dd24mr42434445ad.2.1798016360782;
        Wed, 23 Dec 2026 00:59:20 -0800 (PST)
Received: from yushli-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm88882175ad.66.2026.12.23.00.59.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:59:20 -0800 (PST)
From: Yushan Li <yushan.li@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:57:10 +0800
Subject: [PATCH 9/9] arm64: dts: qcom: glymur: Add dump-table node to SRAM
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
Message-Id: <20261223-memory_dump-v1-9-d2c00c463ee4@oss.qualcomm.com>
References: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
In-Reply-To: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Jie Gan <jie.gan@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        Yushan Li <yushan.li@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016321; l=1219;
 i=yushan.li@oss.qualcomm.com; s=20260518; h=from:subject:message-id;
 bh=hpF9uC40Ei6Yuvoba8YOP8ij05uCRfoeWfmXiFpgGkU=;
 b=abWWM1QA3bPV1sdt31ia8O3PPJoZCrmwqPcChw1eZV/aCiA7CgazYzs+DmkHm1CW1gexutIdC
 qdgByUc7IDOCNow7fI5p06p69iYI8E8OG7LeHvI6FdA1nnA26dXuR21
X-Developer-Key: i=yushan.li@oss.qualcomm.com; a=ed25519;
 pk=GNPNDTyE7g8bLMhurnY05ASKFhtWcXHWQBt4AVdKb0I=
X-Proofpoint-ORIG-GUID: ILfcAF2c7sZxughZQzEa5bHgHAkOMNFT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX+6uygnOOftTw
 StGTGS2B1rnK2pHzdWQ/laF1fFxJUKvzyVw9HfbWuUxgekkhOOI+n+eFAYs1C5CxPsiqySnb5q+
 aD8cmttsL5SjDywfErKKC+Dtpf53DtM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX8fuJp31nbk54
 fjUSYFBM81EzmiQEA0M5s8FpFzLubNpD93sYmeNF6qXUvSLQJuXvjEHmPgPZFzWkMligUsh4WIO
 pLTMgKxFSXchhUtNCeAJ/48tpB2aId3Qg+uqvOWzOxKCerXiE2TFZK4XH1bxA9rVR/Mhi7ugBS7
 bmPagx8HpW+vNNHmzcfSEdBVbpBrsOmydw2w7Mq7gtJWfKNWJKpwZDYONAlKNkZJJJra3FWU5Op
 /7RmHKOZeEdoGzuVE4SDiyM3CW/JGzd5fK5aS4aV4yS8slGsMmBp6ARP+sub7zbzl82BwX2nwE1
 NcZdoegbnVKI6VG2SqlkwytnfY+QVWqv9mGXeRomTWGBqG1XOX08HpA3lvSvsaI9roojRBDqchk
 Qd3cP+y2J6drVIOcvaifAiwiyfqNF7St8KN+pN3oV7XVQjopp+XV6EFxiaHsscYTUeQkTQfOA/f
 1Msmmgz8VH6OK9j8MNw==
X-Authority-Analysis: v=2.4 cv=eZ6o7LEH c=1 sm=1 tr=0 ts=6b2b8d6a cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=hXPkmdopfgIuQXmDa1EA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: ILfcAF2c7sZxughZQzEa5bHgHAkOMNFT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230033

After a crash that ends in a warm reset, firmware finds
the dump table through two words kept in always-on SRAM:
the physical address of the table and its total size.
Their offsets are fixed by the SoC's SRAM layout.

Describe them with a dump-table-sram node under the SRAM.
Glymur firmware parses 56-byte dump table entries, hence the
qcom,dump-table-56 fallback compatible.

Co-developed-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Yushan Li <yushan.li@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 2e347c7e8f43..d9efec42fa80 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -8233,6 +8233,13 @@ sram@14680000 {
 			#address-cells = <1>;
 			#size-cells = <1>;
 
+			dump-table-sram@10 {
+				compatible = "qcom,glymur-dump-table",
+					     "qcom,dump-table-56";
+				reg = <0x10 0x8>,
+				      <0x734 0x8>;
+			};
+
 			pil-sram@94c {
 				compatible = "qcom,pil-reloc-info";
 				reg = <0x94c 0xc8>;

-- 
2.43.0

