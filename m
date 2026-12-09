Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808581;
	b=NaqCHKPl73WPj1u7Y2EntaLqRPMOgq+OhXwrHSXRSXtpfQjtuh9od96dj1jeVBAdTxJe
	 86I0vx6XawAFcLdM+/7/RJX1/SUa8NWUQCku1S/kM1xZB1QVT9oCohMPxJQfTsR2+Tvyu
	 ZcgbG0Cwtob8pqT+s5kddXS+waQ1n0ab/sHAo7VOYizwMU128R96o2MD1/uyWe0axGJ/O
	 CT1/cx60RmiwqZ6B1BEs3p1jm/lYVqE4L8N3sYmekoFt3ImSg+A+Qdn2+S9kCDW66gQZE
	 cJMrqITvXwi3tzTdpSN1+Ti0Uquy9+OG7a17DnX3eV31SnMFubJDYlfGfuwDPqFjsWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808581;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BIrMTfyIonOmY1GNvBcsxJZZMZU4zQSdH0XcMZTdSWQ=;
	b=XXcZOhjXGwdHbkux8Xw5PL/h+7l24YVXBFUrJirHyqVkSwbAyBNoBGW9plyj/+l5ZXnN
	 DwWOBw4XPV8/8ZOvosmAmnDlexOi/pePdb4RAT6YA52v9sZuwXrlSDESqFhYJH7nygOPX
	 eSRLsLMmm280B9ie7Y71vDCSdDdutpzUoK5BoMMyor93cDtGfGoD9FXRCZgMiQxq73weN
	 l5suyklF8eQXvU2i2RBb03b8w3lpZzM2KMujs7AkZJjfpHmUBLKlbTljcSJg9lMpzEba8
	 Mqq0ptkpnDZnRMgq4baBu4J80ZMFCWTPlpUoanTsoek6dpHzrYwesrhvExFljDaK1bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kzmz8+Wr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gfSD3fUB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E5C606A32F
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 09:29:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94E5C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kzmz8+Wr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gfSD3fUB
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97Zver1929134
	for <linux-doc@vger.kernel.org>; Wed, 9 Dec 2026 09:29:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BIrMTfyIonOmY1GNvBcsxJZZMZU4zQSdH0XcMZTdSWQ=; b=kzmz8+WrCFwtHrbj
	Y4YtO/+god6i0boVK104HG+4DQRA3SfOIIt1FgAIO1ZrnEnDsh6q7PpgAkw8eq4b
	F5ZT7oD7WVSlhA5/nKY1ZOm2muC9iJ4lkDvgBlzbJ/NS2w42hsM1eER+Jyed1Wkf
	5tTityE+pweUcL/e4/HQonhpc0VRNKNo+aEeHT7hU9lYGgrdyCKXq1AUftB/2Lr5
	kxcF0DwZzvH+pq0RbdDhb9kqMkcMI1adQVCKV8x+SLLOiHq0g/CVvrxr62Mn8A7X
	sBfcVIR5U6fx7dQrKJSlnle/Bx5SPCFzpJxLF/CVyBfQi5O5eF/o90puXnulWC3e
	s5Dm9w==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amgh6j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 09:29:40 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f20fbb4420so7999315ad.1
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 01:29:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808579; x=1797413379; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BIrMTfyIonOmY1GNvBcsxJZZMZU4zQSdH0XcMZTdSWQ=;
        b=gfSD3fUBmoqTGEMtjzW+JRwVR/UGBNBPATAWgOX2VMz2BvLD3M2ax193r2eGjEq2eo
         NO40dcAAQv0eeazv7v1lSVx0R3Cs/uqQ4SIOr+iXDJ6kAEoWGgxORfeeL3cbinbVam7G
         1JtFv8TtCdx2Bpcs/QOoy17E3/UZoB2bOI8l4zdGu/iLnjFYjjLtrefx1DTIB97ZCTdO
         juPS9W6aN8rvN00cUkkH+V/zvTWhlCxYs5ydS6MKc9mg/z0djX3plAhun4CrCBDDi/Jp
         hl0xfxhCSXu6pKJz6etYXldSdwWuvnCemPDIaXJCew8GyvxqDgGBlpHBflFbwq6BiArq
         v4sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808579; x=1797413379;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BIrMTfyIonOmY1GNvBcsxJZZMZU4zQSdH0XcMZTdSWQ=;
        b=xnJ2zaziuTI1WJr22n1WVURNhfYtFGsEGrGdOBsevHKFtv/3OEXHSdjH75gg8nC0vS
         VyEHCkz/F2eot29AfM416uylnwnpj2L3r2knQftD8ZwfYF+kJVg7YNbs1WL45qXJeZ3V
         IKsrAPguPIvjGM54Qe55DYn975+jr8foZN44hu7YoI3TmxQ02p5sjM5GT3+VZ0ngw8I/
         J+NIHEOAJQAHAFPXQGAh8pKgSeCZrkdDitiaheHcdva+XHa+egh9yw/JaGsYov3XYL9O
         jAmPGdB4Cq80iXXNsyg9jLQ3dg8Fq/lskxeddNSfA4kWboz0nV/BViSQIcZSaT0umBET
         z7CA==
X-Forwarded-Encrypted: i=1; AL+hErFOLMHGpoK70Ux+NU4zOxDPTUIb4WI996WAGQ8wPqgSWovyk3cTGfdcNrYkYqAB3xQcOAeAIr5EnAE=@vger.kernel.org
X-Gm-Message-State: AB4q+uENsU70gUbjc6R1/IdlCiK2TSyT7qsPDbGG2n/0PfqRGiMA53V0
	5357vT/SDXGvLzgbwFymGX9leCFEGaKEUN5aSWwnepQVbdHfStkr0AU61meAKm6L+WLG20YZx9p
	ND59uN7MLPghaFhFy6AwA6tDGefYy2e+sLQBjJ81VG1lCSkYCQixYMIpebdMNfh8=
X-Gm-Gg: AZFdTZefr542/mD98JMGjzfnIhK/7z55w2WYrVlLtHNerDSeInj5vh2H5saSKBGqpB/
	6OTg6fnTzv5s77P4Gl/4OyX5h2J5bKLG8gLEdcLAfGBfbrxUfItCiooGT3M4QeGgy9QMfFUt3wS
	J33uhFo1g+MVI8+qmaK0vHG5o06CYpD9xLGcgZZOEr2MUl0pripZ7xHEt7/4GBqdC6M6NhDv0JE
	UtD03V5APhiw4tf/e5JOSRXFn+xFd76W+BuiQOibJl3jjSYfhh8QAJbiy3psBvKmbibIS5Qe6uW
	IssQUBkotlPR3Nu5MitEj7bYwjiuAOf8LioSJ3fzysVVNw6bRtclJicxmRDaEGYxdDCYAXSnVr9
	pcD+AheD4y4CUmRyBz4LxO9U0wUl07AK0yFTqPZ42Nn1hjPYy0frI1T6xneJWK83cP5WIch8QCk
	3cHGw=
X-Received: by 2002:a17:903:3bc8:b0:2ed:662:e485 with SMTP id d9443c01a7336-2f42c34e718mr17047215ad.2.1796808579366;
        Wed, 09 Dec 2026 01:29:39 -0800 (PST)
X-Received: by 2002:a17:903:3bc8:b0:2ed:662:e485 with SMTP id d9443c01a7336-2f42c34e718mr17046825ad.2.1796808578850;
        Wed, 09 Dec 2026 01:29:38 -0800 (PST)
Received: from hu-gkohli-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f6d84sm12161715ad.58.2026.12.09.01.29.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:29:38 -0800 (PST)
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:57:32 +0530
Subject: [PATCH v4 3/6] dt-bindings: thermal: qcom-tsens: document qcm6490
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
Message-Id: <20261209-thermal_bin-v4-3-5edbbcddbca1@oss.qualcomm.com>
References: <20261209-thermal_bin-v4-0-5edbbcddbca1@oss.qualcomm.com>
In-Reply-To: <20261209-thermal_bin-v4-0-5edbbcddbca1@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796808552; l=1843;
 i=gaurav.kohli@oss.qualcomm.com; s=20260302; h=from:subject:message-id;
 bh=vwYmeuoZ5lHmVqk80h0qWG19XZnP39VU8XyF/LOm3ZI=;
 b=4oGNPBMKrcQyxRH7lFOqFHy+1yQfwmXYVWphNfmSjP5KsrdbqXsGINHiIuw7fUvt0iRqaVJ3F
 6ghXh1Y3BslB39Irtfg1lDtZL5YuNcnfmM+KQx4xPDAJ/Dh8FdBMutD
X-Developer-Key: i=gaurav.kohli@oss.qualcomm.com; a=ed25519;
 pk=IdNsqe8rWsF6dbpGHfwPEH9zM0nbOdRH72HxUT9qPak=
X-Proofpoint-ORIG-GUID: E5ooaxdPPnuCKrvx6-aNZREZvg3T-0jF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfXx+kDQhBlqDAw
 6VAE6AI+I0qVdzjwj6uL4Oh8d3Uj9Hc3nF3S3DstDwzeOlOrtjmdjbmuVFTLLnGOG1IR6do6rxL
 c9HCwMQ3LlzveFJUYl+RQlSxcfq+82DWXLfwaVY6h2ndRGEzySY1zKSfWvBLQcBoObIlcjS0RpR
 BI5OSE5hzY4LkmWxKVwPH5uuhlDbmsNSuQFCseTORW8RyeNDKa8bf9Gp1fWGZwcp3pbKIb9Ejp/
 wqzC8upjcSQ0wKWZ5OWYKBejZmz4I/l0L1zQ2k5/MnvFRX55KEfwAxNdlfW8kZMwNzcaa2eZR1M
 YnzMVLycI1E+oQGTdTK0WCT7Fw+TpjHaFEiuxoVnAxEGB4E8RdtMtAtMf2YSLuFYeRU3ggowNv1
 FMAa30WZCjk8TbYusyye2TwK28/jaIonXQ0B0jOCfxl9RgNlF77PO6HCi/u0UqMyWrWTRIJru6J
 CqxOY1IUh7JAuWdYWQA==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b191f84 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=VzBDfsQTI6wPN1YFWBEA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: E5ooaxdPPnuCKrvx6-aNZREZvg3T-0jF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX/0EBd943ZDmH
 CBB6axKhpotI6rkRDw93lPV5iRZjrcdcs7BVzY37pYiNEMak49/IjnVwdaKkGxaIP/k4IeQqqi/
 TdaOWzyNeAEpHvUz/Bhu3uIHfO455uY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090034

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
index c78074fbcecf..e72d6b8b657b 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
@@ -66,6 +66,7 @@ properties:
               - qcom,msm8996-tsens
               - qcom,msm8998-tsens
               - qcom,qcm2290-tsens
+              - qcom,qcm6490-tsens
               - qcom,qcs8300-tsens
               - qcom,qcs615-tsens
               - qcom,sa8255p-tsens
@@ -245,6 +246,13 @@ properties:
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

