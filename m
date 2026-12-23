Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016348;
	b=olmxFH2sHq1NS6s6JaipkH0tMrHQZ3oIRa2qXVaYIjb5K+14YG4Sm/aEXQcTPBqb+T3l
	 JN4cV/uZjHmLQKrrWHSP40boQQJEpHPzM3glJS3N1i4r7C4SWwKWTfOX9W7kaFRcRb/cq
	 r9u1a+28qfgakCyc03JT6b8campJoHs5aEAT5SsXyJbZc7BwTYltJ9UknHJc7f4vfFYvZ
	 TT+4IjXFCqvapPCUyNrWpWP9Jh505qpPRCCybsHdvoGL5z9mIgkq3KOdtpU6wI7wjOJfH
	 lpFOF43mJcXud6KGxklqpEd6/shA7eUfe0SGdAQ4Fkfml3ih3ECDSA19dSB60/MWqeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016348;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QUzO6j//d1lr40DxgLib57dOui4e9VnOyV87CGh1vpg=;
	b=SDJ+G0CXjghv8gUPNeQVxgA6Gv4XJbml1n9iz5DCJRMm3WopYPgncbaNSZyG2gMwFw9e
	 Ey6FLk6LY421SkYl1h391v3V+Akf8dzTdvhxl6uGGmqsz9bfO1FalVz/FSMWkYakyD8xc
	 FyqlR91YyhO1fYbWHWK4jC1jwX5yzgT42xJv1bLdZoebQsw3zO5SUGqWgGjxWTLCPw7Yz
	 7ngyUE5U8f56+8WmMvCuDi28YbkUDgXLT6sxRe/apIVstma0m84LBF5C3UYTBxSQQ2fuj
	 dTPVg65zeSCDHEQAylhUiGQs+0D2nCnimRwFBH/ZeZdWxy9Skc7dlg4l4mhiiWWQ4Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YZtmg08m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BRS9QONM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1FB9606A338
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 08:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1FB9606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YZtmg08m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BRS9QONM
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pAki2160333
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 08:59:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QUzO6j//d1lr40DxgLib57dOui4e9VnOyV87CGh1vpg=; b=YZtmg08mYCa8eaIf
	KDspnqZ3culyMFcksblKUlIHjcjo3PZnRBWB8cz5PmUV0MQ0m/h4nv06gw8nR6Ys
	EBwdrRwmwxBsPnyHKfeiJ8FSMXygRetjwzSmv2K/p/wyTInMZGhZVWCEBT7iyQrB
	mnms76YGuaadnM7mHhG1BRgq0uh2J0TC4Ck0CIg/7QTkb7c3kNtAOUP8D5qyUQFK
	6FkWrFVKuPVq2Z6zlKK14ifDm7EFEFa8co/fjmmbSgbqeF273pFVrNq1h5uT5x45
	NPTM+DPb48PgglGqUY2QmIhBfveeOaFuvqivnlX26TGrmqQr0u1HAO6eFTs9Mec1
	WyGA8Q==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9st8avw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 08:59:06 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f59742e5d1so16083775ad.0
        for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 00:59:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798016346; x=1798621146; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QUzO6j//d1lr40DxgLib57dOui4e9VnOyV87CGh1vpg=;
        b=BRS9QONMdxsIk3isC8xBZJP/1rSLR7LYo62iBVTICJrsRyldsBW3nF8c1/zFrlOXhd
         hTIwbkV/mstRZjU15Z6YCF+9+tbwBdRyci8d+sV2coezRT3oaBCrpnIMNkPEznmch2QP
         h8Lk/MD5zrKD6GH87nfk4oUu5IsrKrIQnTcpeshfjdcN1PNUCakxVmE1upz0srv4GUeN
         RY2hizF7HnwTRbIp8oWmP4I7DpJYslqPqgxT/pZHkW+i4ScZKu6ZGnuolL9v5gxKpXQH
         xOE20eYUfTNhBuXvMdA6ZC3+EA78pXGNVL9PRIxG5sZ4FQl/+fkptRS3Qzbjpo284yOi
         3prg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016346; x=1798621146;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QUzO6j//d1lr40DxgLib57dOui4e9VnOyV87CGh1vpg=;
        b=g8yruabDfmmgEmMF8ODLjTmB5W6krgSXgudBs4GE/hUsPnhBwHAybewKKBcbH5LQso
         lHsPi2bcEzm3r2pAiPdJVDHtri7A+WI61zFfAxDWbyYzzpR2Ia0oh8TYSdCUMzDCwTm8
         GdxHJjnoh2hRzTLJtdZOiZjQl7Y1KVOaHLU6aj99LXi+mvF+CMHOSLDyJew7OfZIrAYq
         1xY+vtWp9xsEQTj+s7fCyHZYyYzrwYPcE7WuDU6dGvccnJzLK5M3BQZPqpFLDU9D2c33
         JODXwjnK7wzwEjeDPDRXWLjdhiCfZ1wpEQLfsY7PStsAHKWpdLMSFEfX/tIKaPFTO/Ev
         x3aA==
X-Forwarded-Encrypted: i=1; AL+hErFo1Hm3BaU6G5rYW3BFKhQvmQ/WdiDJ3IB8LGmoR5XmRsdzHYocZVoab7xHz667cfSo8tEWUCpNdQI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7gKCHm8g9K0j/cOTP4iet7LrrX/l3c/cTlewTuxWaleHOAkGK
	OGKg5KHgP1/c+RHKyQ5npbMAxqrOLPZpl3xyce+SkEBA+b2CpE5qH8fMLAmYZl2fdVWlRPdADze
	j+cbZ8qbcesZ7+99oG1lojzUUJ6PkW++wi0Q7bFXavEJprVobaVOFtoYVFA9d05o=
X-Gm-Gg: AZFdTZeaMJltbympK11gsomYTTUrIZzFKk0weDLdPfl0oQqLHCwyyAo0n3XNaR7MWiJ
	tLl5W11Wj6uuquiB4XmhBjmeNymP57LtygZYl8XNy9BN7fMTYp0NNSYMnxsf/kx8vhDserYMSmH
	almLFyd6UYAR4lAfBFHgHke/NXVA1h5TJFGg+qE3gbf962RMq56Wv420n3PluL0SsWqtMqx1WWd
	6QCkjjWSRbigJKfgs60U8+JWFbHm5Wx/f8iYv+6+Qc3meiTa5uWSlmkeEztgN79h9k6FOnECwG2
	CxKUmzFTI7cyEbo+AbbEoN6hqd1nnP5zsj9F+MIBBhA/4BeY4/S3nk40wTPkdZ1luZ2W2hRly1+
	CDYLR+9OORLzP5a5NtZmk42jXSObTWXAI95mQMEuOY4WcjcTHVapdyknuShAdcroRHp1s16JRFy
	iTenZmDSgmp1dAhsyx2kCuBaErZeddkCDTAzmni+BBL8FJoyn3Sg==
X-Received: by 2002:a17:902:cf12:b0:2ee:2557:4069 with SMTP id d9443c01a7336-2f7722c8b4fmr44178175ad.23.1798016345771;
        Wed, 23 Dec 2026 00:59:05 -0800 (PST)
X-Received: by 2002:a17:902:cf12:b0:2ee:2557:4069 with SMTP id d9443c01a7336-2f7722c8b4fmr44177785ad.23.1798016345251;
        Wed, 23 Dec 2026 00:59:05 -0800 (PST)
Received: from yushli-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm88882175ad.66.2026.12.23.00.59.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:59:04 -0800 (PST)
From: Yushan Li <yushan.li@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:57:06 +0800
Subject: [PATCH 5/9] arm64: dts: qcom: kaanapali: Add dump-table node to
 SRAM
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
Message-Id: <20261223-memory_dump-v1-5-d2c00c463ee4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016320; l=1225;
 i=yushan.li@oss.qualcomm.com; s=20260518; h=from:subject:message-id;
 bh=dX+ONVtHhdZaEg5nqjqDNbDtrskqRG0uwdvBnVroMTg=;
 b=arh4UkGRR3FmaiOBLMYhuckKJ7wdy44dFWiimhMiVv0xjr1+AZhXjreLwFSlGrGL41BvELLi+
 Ic91jVdO0uODxY+VidR1Vu8kH1BqcY/WYfgsQo6e4JHtGSo+0aytYTQ
X-Developer-Key: i=yushan.li@oss.qualcomm.com; a=ed25519;
 pk=GNPNDTyE7g8bLMhurnY05ASKFhtWcXHWQBt4AVdKb0I=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX+NNdYCLN45oC
 qBy03lX+pAmXd0/hJmd78oKBi897r3LFsmgyzWS09DIiaKapLr/1uKH1RxOi+oza44llKML58iN
 rn4umWx+wj09fyEG1kXlQbBqCZe79F8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX5Bj5ZwyLOGXd
 3QwYfi7BhUeC4MEwV2M1L561pqCzLCVZxSm2IjnNTzWYZnljaPotmjFMHCAq8G+UQcr1du4jL1I
 5KEM9rRrBVfIfSR14V2X/WTWnmcrqSePCJdP9wtj7uoinnhiHVBooOCZsHqYt1Q8uVziJ7hG8Ta
 y+JqvvWbgCYKiY0vEK2tohGjXDaa/opC90qqG7sbRgIlIyDH6xyQLiJUqvjt2hzHzDsZfnTelul
 xtvERUXvKza5qdy4KtDr5mfddohyfVyB9GqLgAouYGLd4R0a8i2E0BSM1rdkVZ6qoE6e1BQR3A8
 fTJAjKyBktZd3RdzxKT7Ij+gFEavmTuomFmALvyaFUElm+LapZpFOTLUhWkU1xoVuXQ7E8wx4Wq
 Asdl84StHKkhKsj7KxeepJ7FpQx2OZ6lbqbnSWjq1thH1eGokGH7DnyQuQ4v+Rx/eFUuL4rPB/K
 gpEvpj5xq7tW6irguzw==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2b8d5a cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=wCtTkUWZHO12G19cdbgA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: ot2hF3vJNgTGCp3v6kbYCLs5MLUIkNni
X-Proofpoint-GUID: ot2hF3vJNgTGCp3v6kbYCLs5MLUIkNni
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230033

After a crash that ends in a warm reset, firmware finds
the dump table through two words kept in always-on SRAM:
the physical address of the table and its total size.
Their offsets are fixed by the SoC's SRAM layout.

Describe them with a dump-table-sram node under the SRAM.
Kaanapali firmware parses 48-byte dump table entries, hence the
qcom,dump-table-48 fallback compatible.

Co-developed-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Yushan Li <yushan.li@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index cf17ccd20d3a..9e9f9710d55b 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -6809,6 +6809,13 @@ sram@14680000 {
 			#address-cells = <1>;
 			#size-cells = <1>;
 
+			dump-table-sram@10 {
+				compatible = "qcom,kaanapali-dump-table",
+					     "qcom,dump-table-48";
+				reg = <0x10 0x8>,
+				      <0x734 0x8>;
+			};
+
 			minidump_config: minidump-sram@1c {
 				reg = <0x1c 0x4>;
 			};

-- 
2.43.0

