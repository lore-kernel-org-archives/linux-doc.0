Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016360;
	b=d4Fk0ekW2Y0yV3ex+33CUsPemGHDwPsKatf2N3KxkHMhgeYZxnPzq7coqhhx7xTBGEX+
	 NRrWO53fQmWp6hrPIYmRc6wcXqkxbttSFsvbhzkrK1u9nFGPIVXdmfE85Etavse8aLLrI
	 7UiVt/NezIX99TtFosSq/t6psP8r4WApcBKB/rUAarRCFvmpt6fNQ/8opAOtYXNyN7Eud
	 JYQcfR9ls+98FBMom5cc/YMGfNORLPEnoCg/j/60AJW/E01pJJdzFOnXFQ+9hTit366NH
	 z1Y4k4bm0fjPBUwmIRTccNAd7+m/k07zF0zuiXGVuMmzC3eegkkkvw21kvA7cr5AyFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016360;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/4wEwcUJbzvKP9JYPBfBbIvnBeRVnLJ9IXp+0YBTSS8=;
	b=GrGjkqEEYXoLypV6v7+W/7G+C5ufUMMDu75eo0ZapF1NGr6P5iVZplUzfIa/IX2uXxsT
	 TQaLrDgxjpY1jNDELXwgSny5hFpSVUuQZIBUIapVOttyMCLNAQ5zyESoT+8Ji5OAiDWpD
	 NqF16r3yZPwVqzbfQIiE/wmzYTAjkVhwEDXBw8qj23a7C5WLkntD6SYKv/ZTRnwpZgpPH
	 g49mbL4QeH4WTuNm1MMBkTdkgb3OJRXsnJb4SE5zK0jcU72Zh1YTc/G3tPFAZMkjCoDqw
	 Niht7G6AR5eELpZTIatEzeLrkiIZetupGreaWAHgxvj7XNXTFZxKU4wa5l8d3JpNHmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O1RKMfRf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=esQ4gOmY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD6F606A31A
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 08:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AD6F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O1RKMfRf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=esQ4gOmY
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pajF872579
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 08:59:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/4wEwcUJbzvKP9JYPBfBbIvnBeRVnLJ9IXp+0YBTSS8=; b=O1RKMfRflZAITc2c
	77uBJg7lSMyxhMMOmpmhaJuAEKgk50tHup8cLs+Ve74rMoOZj4+FuhBLMymtKAjL
	bl3JfiWGP/VOWXukbTLarfEkpJ3wn7m16gfHyJcL1IfNnfU8514ucCI3hB/eTx5C
	dB5lZVXrb8blbGSo2z52JaASb1J03ENzWONLGOBXtiRuX1CEPga6ap/OBdv4PxKC
	0rAxMvd5sY/8cVWnGBz/NAZUFAK3jPfCEuEqdqA6GGSUbeegx9M0R1SfcG6rUPsf
	qUIwCzYSRRX1KfrLmsXpqsk44v+4E21yDJERcy9jFwBSe1BP6LgMGlgvsO9Ob0XE
	27M6vQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj3dxt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 08:59:18 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f4d184de76so15420385ad.3
        for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 00:59:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798016357; x=1798621157; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/4wEwcUJbzvKP9JYPBfBbIvnBeRVnLJ9IXp+0YBTSS8=;
        b=esQ4gOmYBeMiPz5QhMBMmgetjV5gixBD4/kj3ZW88CFtfZgIYZIq7T71XL7UjtqRIT
         GBs7pZHbUollqEdKh6TTrBUc/3ITpRFuJRvdn2CTE2r0Oj+mtyNUnfYuCc6Xtq++HHXf
         j2INJ9zoewAIp1VYfYwIp1S0EJmCGsLNSU8bsAnjn7R33RvADTg41R4Q96nYEcgLoL1J
         KcYDwPqf1cQj2uSvlZhxQdJypW94lEl0Nea39H5JPf47kI1vJhMKSojRiGwYVGpXT7Xw
         BUSzvIunDvv5fBnk/FOzTp9x/zQqc+LiXp0+X6Dl6woQGlhWyfci6nk9oe+0Lr4yRXq3
         y9Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016357; x=1798621157;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/4wEwcUJbzvKP9JYPBfBbIvnBeRVnLJ9IXp+0YBTSS8=;
        b=VGvPaPns4MavdIEpvXSrwuuwvif00INZpQW/Na3cYC7S5CkyBR7BUtvQSVYVDHyNjs
         bxsiJviDmTN9qxWwzLRlNYZLMmx6+6xsOA7JCv7Q57fo3V1rLSqzIvdTj/oEyKnqJi45
         +qWZJA9lBKeKZNTP8ru72w9syK2kgSrsFK0jS9rp+42yiIYQLSNf6AP5LAxku0VGH69x
         6XYR/B2U7gS17ULxX0Swm2H3QscOcu+ndaEc1W+rntku168tRQWxMTtFkeRI3IjUM8Aj
         tymIKN2WntXH3oQgNlftizjF2ATg66FWJoj/R04U0iKj4h1gB0z2zUm9EswU8STfCO/s
         QtQQ==
X-Forwarded-Encrypted: i=1; AL+hErHTrdceWPMf0QZeRLWsbtAW+8RJGbiGzxzoi4L0b3v9LGs3ynraztx4t7TQKZaNp84EpVehQwTfods=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRqUhnHZJ5QPhOJ5BrMwCS3vFExo4nW/TRLnK+qSk3hxWe5cvd
	HPTJ5uvKxqgZqQ8KlS6WQXd/cWSG8EK7lIzulEMt4MSOTbBNN9mwijgDxLGZLHNfuAMazqswhwx
	/JNHkpX7mh07jbKKRguibfyCSJRvkf6OJfiahqdRJRU3fR+j63dfxI71eLJgQPlk=
X-Gm-Gg: AZFdTZd5wo4K3jZB1wC99GRmNcB7EFzuEFQ0fPNgufOyz4xIU2g5hE/Q7iR+yFhMiep
	F/CqDlOMDZwXeXYBqYDEkfusnXZ3IY1I4GabuOKL4n7wzqosOK5VNoUqqE2emhFcRyFjngMi8Gm
	kFx6kN50CSQbprzyoGnXwwh/QScyToq1sNmsdMiVkqJh0Z9Argfmqcyls3QfZupbK07GR+IwddC
	RloQbIigK9uy0/WuXKwGuXnIllV9WiMcFNI4qkz5bmMmMoSl471G5x/wscK6/9mT5BD+HVJrpS4
	XWWeC5gmdddJjh2hg64LSmpAXzv+PdFik83SXHJcOqTNpADYmqWz3Bm9yNMeJ9GRPkiQxVz6jka
	XuHY7fKQfmUYmZDLaYZ2lpHO8/rtAQxbw2Lk/xfjOPhBwgr5EZsc+yTnJRxBl9plOg6q8MqqMwm
	/0rmgYIyFpEJK+DScXN6mkNnneGe47ag3ioVtpeQk4skwNLYHOFw==
X-Received: by 2002:a17:902:da87:b0:2f7:6fb4:cba6 with SMTP id d9443c01a7336-2f7723dafebmr43568385ad.57.1798016357485;
        Wed, 23 Dec 2026 00:59:17 -0800 (PST)
X-Received: by 2002:a17:902:da87:b0:2f7:6fb4:cba6 with SMTP id d9443c01a7336-2f7723dafebmr43568165ad.57.1798016356883;
        Wed, 23 Dec 2026 00:59:16 -0800 (PST)
Received: from yushli-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm88882175ad.66.2026.12.23.00.59.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:59:16 -0800 (PST)
From: Yushan Li <yushan.li@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:57:09 +0800
Subject: [PATCH 8/9] arm64: dts: qcom: talos: Add dump-table node to SRAM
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
Message-Id: <20261223-memory_dump-v1-8-d2c00c463ee4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016321; l=1226;
 i=yushan.li@oss.qualcomm.com; s=20260518; h=from:subject:message-id;
 bh=fuSo1Ga9NyEYeriNJKiOIVdVFXIB2TCIgqJPy5BFtt0=;
 b=DW5YU4Kw40n2CXSTf6enNnU0aMpU2FEdBRP75tsNu3haPa8mupW3xZt1sQ+aAseIbqp14CMxY
 b9QM6JZ0MHbAT2IhTPfhhmCDmMWgEJhDulMRP5F5L01q17cb9nt/+Ov
X-Developer-Key: i=yushan.li@oss.qualcomm.com; a=ed25519;
 pk=GNPNDTyE7g8bLMhurnY05ASKFhtWcXHWQBt4AVdKb0I=
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2b8d66 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=YMLgMSQPQz59ch4qUPEA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: GaFoULbrcGesnykYKmQchyI9WVa0tSEf
X-Proofpoint-ORIG-GUID: GaFoULbrcGesnykYKmQchyI9WVa0tSEf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX2ctzsqN3ALW8
 9YuPa3KLGoip7AlvV4VZLby0uR5CprMjMI+ztPgcb+ZvqZyGWogkLZZacjJ1wEVkFCWMulWZTo6
 6Ksipbnwfbe/IRKDq5/YRXiQME9mh40=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX4vAsuC8ih7k7
 +hSssbs9fd+fbxj2KcH1GPTi0jjR8Y3bwC6NO2KBQIZbUAkXkvLxiClx/q0W72YbOozFC2Bt+nD
 xj7ssu9DIZG3uYfX7tWxTIx3IsZ+SEHMye10/tzcxLkGe7GNWODOorN12mXkAr9j3zdEWE1H4c2
 cD+ankCZKI4juIzi1z4TsVMPI/1gETYLKfdqppXEWHs20zFbHdN9D4tUu2g91tfuXl67EVEcdFC
 gC4HK/DEhybeJNuN8OY/C7EhmCubj2lpuWfZJwya5lSwNTs58P7x1Y3PJ5zwv8XjXXHpez4afqV
 Q1/ia8B3stH9mTuLgeM453uGVwb4G5w/VUWnM/cCg8ObJmK6FPeTonW8Uc9srbkfSMynQW0FGjc
 gAG+WAyFWTZ5Kaiyq3EXtnqpOWqZ9w01uEtvT3GX+F90BT3XLV8O2sXQ457XYinj899PWhDgxHt
 kp/4S61AjfC/c32K33g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230033

After a crash that ends in a warm reset, firmware finds
the dump table through two words kept in always-on SRAM:
the physical address of the table and its total size.
Their offsets are fixed by the SoC's SRAM layout.

Describe them with a dump-table-sram node under the SRAM.
Talos firmware parses 48-byte dump table entries, hence the
qcom,dump-table-48 fallback compatible.

Co-developed-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Yushan Li <yushan.li@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/talos.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/talos.dtsi b/arch/arm64/boot/dts/qcom/talos.dtsi
index 1d74e459f892..0a155531024a 100644
--- a/arch/arm64/boot/dts/qcom/talos.dtsi
+++ b/arch/arm64/boot/dts/qcom/talos.dtsi
@@ -4731,6 +4731,13 @@ minidump_config: minidump-sram@1c {
 				reg = <0x1c 0x4>;
 			};
 
+			dump-table-sram@2a010 {
+				compatible = "qcom,talos-dump-table",
+					     "qcom,dump-table-48";
+				reg = <0x2a010 0x8>,
+				      <0x2a734 0x8>;
+			};
+
 			pil-reloc@2a94c {
 				compatible = "qcom,pil-reloc-info";
 				reg = <0x2a94c 0xc8>;

-- 
2.43.0

