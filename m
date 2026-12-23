Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016351;
	b=zNCyDbaGO5W8t7RtTy2kS2Vqk0Qfg3I2byH6GErTXRkC3xs1t+E/MXQbDyydLBVAPcjp
	 uD9grBS1mALLcxBKqk+bXkhccYR0wtINQqQto0cCaegGpoXaPg48a2xQxmVW57QGFrq7J
	 2WbKau94W+8RMFK6sxyQu5pFcrk4ybprqw21QFn9KGpbBp1XL3x/O13AzoNZx2ySkAexc
	 ziTbjzNOl7M4u3Kj7hu79bBGAlTT+iBTsdLkcmXC5QJVVFgJ6MTmMgOdh2O2hH6/KoGbW
	 rcKIX++wnFolIsRZfjNhshiY5JcDV5owOkKogWoiNi4JDge7RcOGClOr6JWTJWdyrtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016351;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=X1/gFZLLdZf7nGCnf99DLIl3DMpGBe2bpAFhucSxGdA=;
	b=pzxDcUEuy+/+kxPAO8l4fkUjvLxI4hc1M9B+ByXCoOxFCis8c43/Xp6oNJb9wqISfg3x
	 OYb8t6skZ29jz1JJjxrxTutKYQjVEA027Pw/j5LVoxtHJS+kNWJIO5tuqs8qItkMyhjyX
	 Znivayyz7NR882RXqJdAc+Kfa/eZXBNb43sGlFdNuw7KXb/M/prGVskcvEMGFBkODO31N
	 pVqYHAFnxDPvWfbtdFyswNonDoQZhy4ksorrHt5eCHTVFtkwJtaOmwB1/uZP1ktfrNoF3
	 qo/Qtmr9crzNddW4PbwN5x1CmMZGG3FtEjMMeNZIkmNqi6a7HRJ7pt7KFtEFtAUCtmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A2q0Xza+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="e10Xl/f3";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2609606A685
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 08:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2609606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A2q0Xza+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e10Xl/f3
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN8m2KO3175002
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 08:59:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	X1/gFZLLdZf7nGCnf99DLIl3DMpGBe2bpAFhucSxGdA=; b=A2q0Xza+xN4vOv4/
	YCt3YtfM1n0cPYZLElJe1KpVoDtodsQHxTHXP52ER0ZUiOm8+Cs7rcjWf9FQgPDR
	qmrWUj8GVAfFypPVrrp48e6yi9sgMsfTL7Yl/g8oK6T1jaV5p1LdZBQ4rL3aZmwA
	55k6C5UUaO9WOAv6T/oN14Nc9TxFdY5jOb7fyvfNgKaPYw+OJkWDATLNSDidUN03
	0FzPThb6BZMkPDgQ0qH2K8H9+p84Kb9NrEtpYIdpX2ZGm1AMiHAOSJBZux+tGpUV
	KwkiIFyr6n/ZgOf7mtwm18FkK87R9WSa46un44MUlbJBPlCoZ5Q6YtqOMJx/uOpK
	gt12ug==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrb3yr1cj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 08:59:10 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f53a47041bso15213165ad.2
        for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 00:59:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798016350; x=1798621150; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X1/gFZLLdZf7nGCnf99DLIl3DMpGBe2bpAFhucSxGdA=;
        b=e10Xl/f32uqdItdrC8Ld5sVqG56RTFHFzhHW7Np8nSNW0v40pFVgTzg1zeXsSsQtkF
         wgxGax9vv2XqQNfwI6SeOHVPovoH39IPLf8q0gJTBMOlOSIC96BY4Hg+7Ez/DmXu17CB
         KR4iR5y1FrfM4fN5i1l/NQtcR6wUozXjoVgX6l/NcomeLJWPhHSin/Sf8HMKJUtv4l1D
         8Fpr5nEIv6zX0VHkqK4vV3q4tht1nuCYpD2P8m8ckWjzhwDDwbV/EghHllL1NG85EtVR
         drGdCmGDeLA4mFpTKl5npz9uO+/LNyqW4z+v/xN3olGP2u/WtB65E1cvHxJOxMmXGwwa
         4EIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016350; x=1798621150;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X1/gFZLLdZf7nGCnf99DLIl3DMpGBe2bpAFhucSxGdA=;
        b=B+H15e0tNMl+bPGYkNx7z6/XJ+nijycEyb/grSRNYFiN+xMBFRr9b9jrLqCCFUGAGc
         4373oxxh5xMp+eD17kJCbQgV/++VFuLI7d20E1T+TBh4zYEvwrSipD0VkInTrdfR46Xd
         hgVVfksurAvY+Pocdec4MNYxrKH2kr2OLupgJyFoJ9pq0BvPREe0fC628zN3vXQgesiz
         BrPpW+8X8O07E8xf8CwwEUAAo68WQ4yCZxGPwG4XQju5aWzG1hNCGMzS8A4cpr1td3jP
         S57PKTIFl81pv1XujJq+oi5NMngjSsMQ3kjjrGZDD8BzIv6xG+LulJcMvxRU4Ch5VL5x
         TjLg==
X-Forwarded-Encrypted: i=1; AL+hErEqap3uxnn1O0XnnDwBi6YzqetMYU/f3aRQYwbRGpGZIDNV+d6VLDhTtjex8t4mu/IpQ3ig45XnHgE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG11zZSyExlMBCH0zuHmyel8Hv7jel0z4JFUb2OjrUnGnKU/uwc
	O2i9Wj8/ir7B5tKGnjcHN8G2WwgWuNdMTM6kqAsYkpkzSC2+aR9d+rjGOdxNAI/LKhrwH1LoqJH
	tFsO3Nclkgvfg5QyDmdmikPuEFmz/669lLYtCZOb+02zbXF01caANNJVEJYIOnUY=
X-Gm-Gg: AZFdTZeQbXJNT6bUARAKGeVXhKyiXSV/bHpNjlHK+EfWD2RcuFZHLhHaFoPp6Gv9xUR
	YHN8P7wYTFSYDs7l83PhA+OcFfs53iHGjVrMXeKBuWlHbkEsEkjgwakvbEttNc141naEBmcSX77
	aDBMNrxuPNfCJOPiJD+9LqcfxGONFVqw/iOYAKRhpa95Ui6uau+BKU9w/E4uxuUGwsr93VuStD/
	xQTKUtLHhEClS7i8RIjOgHXmoc0/nkZykiDsrtwZ8p+9RpXzwEto6SD+ZjbTPLnECzs2oe5A3ow
	abcFRBXcO5H9+o3vI+2wzcJv5frPnVgKoXM7Q6hQV7ZE5MCcjGP90YNCcGl9ufAKCVHqPULCAM+
	iHMSz0Xpd+OoJHAEnye5Uncct1G4bpfk/w/SZnkQXkJ+kLxP8YS4prOjFi8D7ksbjzLcR4JXZHg
	m+6Vm9JC8IwYlPkIkBbGIiJanC5XjUrHdFTfU/CsA3fdcVu80rTA==
X-Received: by 2002:a17:902:fc85:b0:2df:90d4:7758 with SMTP id d9443c01a7336-2f77237b279mr36253565ad.23.1798016349577;
        Wed, 23 Dec 2026 00:59:09 -0800 (PST)
X-Received: by 2002:a17:902:fc85:b0:2df:90d4:7758 with SMTP id d9443c01a7336-2f77237b279mr36253425ad.23.1798016349143;
        Wed, 23 Dec 2026 00:59:09 -0800 (PST)
Received: from yushli-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm88882175ad.66.2026.12.23.00.59.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:59:08 -0800 (PST)
From: Yushan Li <yushan.li@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:57:07 +0800
Subject: [PATCH 6/9] arm64: dts: qcom: kodiak: Add dump-table node to SRAM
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
Message-Id: <20261223-memory_dump-v1-6-d2c00c463ee4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016321; l=1235;
 i=yushan.li@oss.qualcomm.com; s=20260518; h=from:subject:message-id;
 bh=1yhf8QC7o8tlNADRSdAQXsqSxsdgzORWMT20EgHDgZ4=;
 b=jee2VO6dvXVfQtf6ESIAbfswnUwk6mvQtoasHbgoMy5KQgk0onTTVQQOSgZR8bnqf3Ux0r9zL
 ICN8rcNiyL7DOhbCj66W+5/uzVyCNZSKTkBDF4+Ql+b5cPto/YdWrGF
X-Developer-Key: i=yushan.li@oss.qualcomm.com; a=ed25519;
 pk=GNPNDTyE7g8bLMhurnY05ASKFhtWcXHWQBt4AVdKb0I=
X-Proofpoint-GUID: 5leK2UoXnnuP5fc6_bj_9ismY59E-Y5x
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX2QNJ32Do0v3V
 sgkKk3lbTtSD/TFTLCMllj92nN9JbrmSwAKQnAyTfV6kj/JGL3hHl6kxq78u4E7ahn9xrOs+7FM
 8mbIOfNkB0y1jvebCSQZ6kNa1bJO098FHqtj7UGzRBIMO8lUqfmAtoN42G/lFIuRBPHSgAO0K93
 mzssDs87lWo9m/iEaO2so2c5uJOmnpIZwie7qFMVOZUFgiCFnGdBeljiP6ZWyarrxBaDKii2PUg
 cXVwzEV/eTJDSOsYtf1cklTTxZla7+mc7Kv+qdyj41Y734ZSc439lg3YNY1EtW6af5cotxJfKA7
 NDqsFdSzTSJoyT77uP/vzhyuPMd8xncRXnPCcsH/udMrYSUslv23vtucUm60WKRJZEIoy3Kxhpz
 0tRdOY2TRsfxDVFEKPhCtgV8jBeY4L1t7RiQ+XRIglZ/QApPN6ki0Zf6/1ll5blSmIHw/Mws9Nf
 qQOyUFq0xZtFdNOMFQg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX7jxKn8vZNBI3
 AirU/lqmHsqYGyAnefydDKbUKt4WF7B+Z+kmKp1P7HB2SFHHuTxySRaUxpzFlKSJfHjSrC9qmPI
 mM6CHao/OWzS7S7poiVTl8Moh/tqUOg=
X-Proofpoint-ORIG-GUID: 5leK2UoXnnuP5fc6_bj_9ismY59E-Y5x
X-Authority-Analysis: v=2.4 cv=c78+0h9l c=1 sm=1 tr=0 ts=6b2b8d5e cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=_ihAXnlH0_1w6S6cXgUA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230032

After a crash that ends in a warm reset, firmware finds
the dump table through two words kept in always-on SRAM:
the physical address of the table and its total size.
Their offsets are fixed by the SoC's SRAM layout.

Describe them with a dump-table-sram node under the SRAM.
Kodiak firmware parses 48-byte dump table entries, hence the
qcom,dump-table-48 fallback compatible.

Co-developed-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Yushan Li <yushan.li@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 3c68b84ee29e..f15a9f71e94d 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -6797,6 +6797,13 @@ ipa_modem_tables: modem-tables@3000 {
 				reg = <0x3000 0x2000>;
 			};
 
+			dump-table-sram@5010 {
+				compatible = "qcom,kodiak-dump-table",
+					     "qcom,dump-table-48";
+				reg = <0x5010 0x8>,
+				      <0x5734 0x8>;
+			};
+
 			pil-reloc@594c {
 				compatible = "qcom,pil-reloc-info";
 				reg = <0x594c 0xc8>;

-- 
2.43.0

