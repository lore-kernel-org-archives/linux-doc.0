Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016355;
	b=mMHW4W9lZT+14oU2/jYW+aVSXKZ5sifmlXoKDrRxeHigtMYgXxiVMf+njDMqPIANL5jW
	 c+I7l1BsA4Djllep1QNTsCqrSIyccXqBbGUcuiF6SNWpjsin6TmYPr11FBw7KEStSG+zo
	 4zObmHIkIGM1AJAG2EMXf6YYbnoe8P3nsGxlfa4qE4kTb3z0a7rEaEA3bR3mBsWvQFVLp
	 usQdkLB1nFghY0LMP39CA3nFgm+AdKHwpqVt6sTvZK8mbfCXTVSN2RMFJX4yWKBAfQgac
	 I6XvmwVrO3tFzGIIW0DCsCHooGXH95aYCa4o+fYNKMx/QEM4IKgnyN4RvkSSTJOoyZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016355;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ISQhLx3ArYfijxZwKEZRM8rKEPWKsHja8PbdXb+NPzk=;
	b=d9MCypUfYgErCqBk7Vyoao1iupxA9B1KOpHPEj7cm5hzwAZP4DsmZuJjWN95gjY0bLtc
	 hLNmbr/IpGM7AD+QeFM4sv3OH7HYNYJcotnrD9g8kBUq+NOuRHE37/MnQoshSJZ0xUQ+Q
	 wmULdHnEyYwZ42RJLBfL5z93LrpXdKiEhp0G8CEsxG4DmOS21FlGPuNdo15o0irEdtIwX
	 CN9sbqNa2YhXTvwWKAKf68G9S9hHe4vExuHCvA8HyKJ8ng10Uw2luYnj/XoZ1SSEzplo3
	 1seURMrjUZoLk7I1yBojatBT1nISRux6wJgw57gUgogESKaE+I7kj/jfu2v5WBJuBaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=anmJ6a62;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UYX57+km;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1C86606A339
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 08:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1C86606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=anmJ6a62;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UYX57+km
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7p7tW2100268
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 08:59:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ISQhLx3ArYfijxZwKEZRM8rKEPWKsHja8PbdXb+NPzk=; b=anmJ6a62rniT8pIL
	XkaLBxnChkPHVIHK1in3VEQU6K9fZNoRWslkZA4976N6zoEubF3xrz3ujZOm2bGS
	HJvbGRiTyMk2ZX48y8axZu1MgoWvK9L8kyX7/+6gmflpc9NwPfUJlvxcnVswM/JK
	GUVzMwBSK5xvcUUXZaFTkg3zTIOk2h2dgMSUFA4ugdfgi9rm9O2PiuwcTYzAB4bd
	gVrjNz5Gx5UZ1yHmpJotFz50JMfjIWLuce8/sLKGbfhQu/yRKMU+PywPIFDC+dLo
	pl7RHM1LkSZjP6VPKBqFkPgSZvMqXazFafOKFl+c38t8NywDSWFkPdXNIXsdjRHZ
	NXu1qw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqwacaw0g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 08:59:14 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f79fd09dcdso1149305ad.2
        for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 00:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798016353; x=1798621153; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ISQhLx3ArYfijxZwKEZRM8rKEPWKsHja8PbdXb+NPzk=;
        b=UYX57+km1xoqbi4XfefCDir1aDc4axUvzY+g+IEMcRw7PRKI2VwzeD0P7nQ6FgzE7z
         KZeKVUE+Oj+JKj4Ms4xrndhjb9AoTthASOxTtv+fVbMoTwuUGSqSJN3uVZpDQTmRLKjo
         GJP8Y/aU01N7o5FUvBcLAgliCWdKPZfUoCEXabrOXgr6R9r9ehqsT+R6tPmAsfMrfxYT
         TWxVH4zwvuFok/N6m3CWGoCI4d4bimw/duSeNIYaak2mK9ITeDXzDryveHKJ+/eCMvjq
         GECh+In3kjNE85HXYOTzxbcjbdqTkbZ2TQ1D+h8rQsl07TSIPgXOEWFqo/6MdZpsfj5o
         visQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016353; x=1798621153;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ISQhLx3ArYfijxZwKEZRM8rKEPWKsHja8PbdXb+NPzk=;
        b=tjYQpX3jfn0+f2/AqU+BNQuhkKFi3yDbU6oGEEfHK9k5obXqFZ+ukXCboDsUOPuv0C
         KSazUqtWcmOP7BCkdNEJiJlf/vFgFlt8Lokn5v4MvPcrlOyDo9uQibAtkERm/sX5ARHV
         JrOoUUOwxznifH8JUHtoIAyXXCqQDCR0Ih9LaZHFmLSMw8i/0wKmPIR6lUm+SM9gv2go
         8KuLsJp3xx99kORBawmcKo/qUPnVZi98YeaG9gLucub72IUfV5n0hnoHamQh06lLi8Ie
         tdKmfxHIwjCnvvyKnGkcaejF6wUyDlKG19LLfRT7lLkXMlVRXY52GcDMS9qRdXtVP9bs
         dLNQ==
X-Forwarded-Encrypted: i=1; AL+hErFpE/c7mTXaCsFiwJPpfDJHfBlCWyW02rAR5P2pHyxuj3VlbcpQ6Ui+TioxP+U+MfDa/IboSamH3p8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcoq5nXymMxlCYctHPUPIm+AWegwONBMv53/3yYwQZEs15wKaW
	4rJDD9gaokzHT+13h0HtXxjzKycGyJuWokUbGcAh9Nsditjt619sZVsn2/zKcfOrmbDFaFYeZgV
	M2hGyyHpo0YFi1Gv9VrgP1H9J7gzCVoSBeqS7M3WAvby5ZWIjZy3RHlr3vN5D+pKn8VS9/uY84w
	==
X-Gm-Gg: AZFdTZfUU4i7ksZ81kCLqfRope7p08EVpVmOFPLseekhfvu13vKe934MroEzavWHqNe
	b6/qvJyTBUmI/8/+Bs9NP+nnLADqQMLBIb30PTl2sg9pc7tp2NP//QAODqdVmKuwp9Q1s0ZUWSv
	E3ePxxGmvT2/JvguvbgQ6Q/CJ+KlaaQ9PUaBvQ7VLrz9uhXdO6EF8wjYihReChme7tlkaeReL1R
	bA3zC1jrVcoU/HxGgah6OXBtIJ7VR/FLqbwPc6FgtVHfleB70/3GGazEYrZOIg1sv1e8wMXXViE
	zXikvVRla7zB5fAiBA3mTIIfx7qmCuAf4/36PhOJ1q0vNfhK0o09AIYwRVdNyP35ESPdMOzvG8i
	nb3gnwx5mRxDVFYC29n8As6Uur9KNL0S1Py2rEjvXiRoOJvkVVvL6PEEy+1OCvoGeV/mdGHGTiP
	74qZQepETvGjjqpsKiLU40wKvN3npF+RVvVXPnyUIwEstBAnIo5Q==
X-Received: by 2002:a17:902:ec86:b0:2f7:1d68:796c with SMTP id d9443c01a7336-2f7722e91e1mr43018575ad.36.1798016353488;
        Wed, 23 Dec 2026 00:59:13 -0800 (PST)
X-Received: by 2002:a17:902:ec86:b0:2f7:1d68:796c with SMTP id d9443c01a7336-2f7722e91e1mr43018435ad.36.1798016353015;
        Wed, 23 Dec 2026 00:59:13 -0800 (PST)
Received: from yushli-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm88882175ad.66.2026.12.23.00.59.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:59:12 -0800 (PST)
From: Yushan Li <yushan.li@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:57:08 +0800
Subject: [PATCH 7/9] arm64: dts: qcom: shikra: Add dump-table node to SRAM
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
Message-Id: <20261223-memory_dump-v1-7-d2c00c463ee4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016321; l=1218;
 i=yushan.li@oss.qualcomm.com; s=20260518; h=from:subject:message-id;
 bh=Szb6PpFV4R4y+mUwTHNgSWQadmPRRtYaaTuaL1etNZg=;
 b=X6TEuGryApbByZG5V8K4Czv9MFpRMT6IM6w8HXmEuxfodlfSXkw/vnQQ5INtOfmvcGSvm7cr8
 3+ZVQlgwW1QAroUITjVkqUToaJBDKumwwXyVPxBVOGkBnC0fhbNTWMZ
X-Developer-Key: i=yushan.li@oss.qualcomm.com; a=ed25519;
 pk=GNPNDTyE7g8bLMhurnY05ASKFhtWcXHWQBt4AVdKb0I=
X-Proofpoint-GUID: IhuD4NjGGr0UnwSqfZw59yt69anVbmP9
X-Authority-Analysis: v=2.4 cv=dqZOmFg4 c=1 sm=1 tr=0 ts=6b2b8d62 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=Mt9Fy9zxpZO5dfVgOBEA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX+6xSevdTE0t/
 cl96lV9DvoJDHek+xZAMm/2FeYMArSagDN6errtuVlWANAD/Sbee7mX6yNfkG4r/Wcg8dvHOK1a
 U35AEXeHmHzLndBolQBzUXd322TqtDJnSwSCHWtCFnRTtlYBjWkVaBzEN0nSpKyGcS7B8tHjqTu
 TxKN3R+S0iaDgHjvKxzsssjQBBecxPJ7BRGRJDEtR6jF04RhEMDrxW+my81+/6guARZINgqFAVK
 ZXCICwXKnLwSzxFR5k7y6eIjmYjPkJuL0G8088prSGfyv4eamoukRcO3Zf6D7E0j1824TWF/dRm
 sCMOtUEEkhxoR2+KHoo5Ci7hm3fpDdYYlOV5Y4FUKOpvqV59Sg8DQfc08JTosWzSO5yYjXWY3RI
 aLzpOgW0TDgFKWrgBhk3Ydimwt0HtocZU952vI+qrQs6x0/JJAtbeTx7DehqGrAWY2X1bEqyWRr
 NOKi5TqIcGyvV7V7ZJw==
X-Proofpoint-ORIG-GUID: IhuD4NjGGr0UnwSqfZw59yt69anVbmP9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX3ZibzuG7PlTM
 8PSavCB7fVfKzKR2C6Oy1L6c+KDTtm/2/EDlwgHkd8TfUogrw7K80ioBu9xP5lUChLOAfigsfqp
 WiDDaP+4lIW+ebdSwjDiccSTHSsVDxs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 adultscore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230033

After a crash that ends in a warm reset, firmware finds
the dump table through two words kept in always-on SRAM:
the physical address of the table and its total size.
Their offsets are fixed by the SoC's SRAM layout.

Describe them with a dump-table-sram node under the SRAM.
Shikra firmware parses 48-byte dump table entries, hence the
qcom,dump-table-48 fallback compatible.

Co-developed-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Yushan Li <yushan.li@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 6860db175698..5c1f020df83e 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -4218,6 +4218,13 @@ sram@c11e000 {
 			#address-cells = <1>;
 			#size-cells = <1>;
 
+			dump-table-sram@10 {
+				compatible = "qcom,shikra-dump-table",
+					     "qcom,dump-table-48";
+				reg = <0x10 0x8>,
+				      <0x734 0x8>;
+			};
+
 			pil-sram@94c {
 				compatible = "qcom,pil-reloc-info";
 				reg = <0x94c 0xc8>;

-- 
2.43.0

