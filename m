Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016344;
	b=anXPHSVwV2Tz1m98P2+90bg7dqivLrVJooadELx5kMzpCCiMCYx+3kkeelwC3MbFBzJD
	 bBqpvC5DX4myktBDPmzy6gZ3MRrBkAnNhJyIXExk30cstKTx/fl/gwPmGhNMQpPuV/nr/
	 th2K3IsI04ZUKWwO3EF/OvYtC6oXWuyBQy9JF2L1AE4HGUfvEbubE9+oqi+sJrDcXWXPd
	 0WcHKW3nwSVvkNPHdOMF6tDBjMRVj2/gx0Ou91X+axT3+ZpVT1G7r7c3Si0M7SMCnugEh
	 xIlyITTfInCb+x+AnDwbG5gpfNkbYW/piNdVWZ+/dWo9HA4b2fo20rBckRqZMdEO/PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016344;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8Fa4diVlWDeu3XttjWrSZubBPXg2lFdb3UFzCcI5bao=;
	b=p0IoXCTOCI+pPwowlTIIxepeSdPitb/l8GGkN95yzOAgVJtUAohBYaExXJ27rOmN1b6Z
	 CemnaNxukUE2fDQ+6+FVqCyk9S4LNfXZhfcCJGRi2mOniMRxZ+nkyL8s+2yP7KjIsrfIf
	 DeD3HBhcBxXGSOTv+jP4PlOjk6KT9oNBp0IIBAhVFP/FLdabxa4M742gkfOk/KPvD3nyg
	 3yaUOJ0LNjbL9GJHuAIfn8/xjO6324ar7PpNqxxF/JRoFyQK7DwP0JFqjiagA1wQ0bqK5
	 at+tp9haRKDC8ti4exulfGCtsXcG0RA+BeEyjB7DofXjOFAj0l3TNtS+2QPWqdJEFag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oUPLxHbA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Guze+0x6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33B9C606A33F
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 08:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33B9C606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oUPLxHbA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Guze+0x6
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pd8e2805372
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 08:59:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8Fa4diVlWDeu3XttjWrSZubBPXg2lFdb3UFzCcI5bao=; b=oUPLxHbA4mJHip7G
	dYgghycP73IeewqB/A9POPxMb+cwkuWWUtrzaM0MqN9j3iWzPURdTNtn3Rgz6I32
	nM2QyWDnRszOXuN94n9hmQZuBvayuvY7xQS2EFgSOoWtHfwU/XCBjI4kLNtsq+93
	K6LLgVopCkssrQp0pEbegY0jwcYRJEcUUY8gn4bzkoW7/uH71ZffNVuojwWblA1D
	bQ5zBHU4IqzINIC3H0ARTQjxIDVebs5dAmgySpLzh2MGSMkBuUSZGOxGYN0iQQXc
	8bkGVHPk2Q332z9aSe36Dp53E0C9P2dFLPhL4IyE77aFPF0k5wSCB/e6fY9PQMm2
	ttkBMA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr6c5s2xq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 08:59:02 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f586c53ab6so19193635ad.2
        for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 00:59:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798016342; x=1798621142; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8Fa4diVlWDeu3XttjWrSZubBPXg2lFdb3UFzCcI5bao=;
        b=Guze+0x6geytTlSO2gIdCNDzFU7Dgp5pcLftRv/EFgk4aA9BameR8D1PsBo2kGXEVy
         QQlb2KPJVKxdhPziWmdHhP7hDpefdNvwhatJzbIjJawIWZ8WyiXy71zCj1ogeCskD91F
         uRMGGxKwQeU2Jx49/+1nl37mHY22ge+LvnAfyt+QVaadb1V3lsP6Oy5YYZ35jjil6j2s
         iWzciq/1PhNcJd3Hkh5kCvr0f6On5FGspI4XPvH+UDZAqvtYQQMFknQa1Wkq2XJn9siB
         ZdNaAiS3wBq7mQANQLI2hfdvKmdrWwqP67HnvOuReaXpOxKJkDGj6706URluCD22dMXF
         oMyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016342; x=1798621142;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8Fa4diVlWDeu3XttjWrSZubBPXg2lFdb3UFzCcI5bao=;
        b=rTSg5THPMuZJ6me890yRhoTOpfPRGzxi/Ihc9EQgZIwCLiRtsQmaIuG5G5itEBOCBk
         mGpa+5uUvQZUPqwE17PHiWtZbGBNvX9m0X8dinbGCRS/7k9r/vaFK5rfkZIPT2ztmumX
         wjlIludykPBok/YesoAPnAdvc3ISNrhipLdD2NqeL84WaLQaKscfT2XpxF1m+NOCQbCR
         BN7/1loZ29msseOwQafUGtw4Ni3ZkX1HBcI2QQjP7+5c/kdc+VRTjXQvr7tkE+dDB5N0
         WDfjXMnyenCHFakVquadZXAV/7iu9KSHA0VX4CJbwgkfWZ+UDpJfxI92Pw4ublPF7Pdg
         R+XA==
X-Forwarded-Encrypted: i=1; AL+hErGwO/6POjr9aqOKQn3px2yjrV863NxUpupRBQ18mw+NBXn8DMwmZeocbV3ywcoD5uF8cmq3Xfxccy0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFeZuJ1XopHFJEJpUy1vqRyzNLFDErOhnolo+ZCVM2K5excsdf
	GBSceRqf1frOgJg6hQIeWYGHphpkVj5cQieHCg4W4+1JafqztoIkbY0wt6kI8PYkyyfiJzsdSV/
	RC9Nb/LQaHmPBVs51ic+20ujsPeoAQ5qqET5ZTnvufwoQxhr7QSJqYTVUIUmUOlY=
X-Gm-Gg: AZFdTZeE2wcztVPmeAWhs9/mRHLpEdjFPPOX8atvrGH1usat0ZhAWT3fnKcF2urylXs
	bpIuy1k4d0dH4c1IzCYawt/u17LkQLnXGDvJdzFVGgMEn75hU1pOAd9s0x419S7aXKEXp/ol9Cw
	1L9QJyzG2xSl75h7yuaP29ooUGpV1I/AfGcwaDztYKBMIPoJ3Rx19xNxhUHnuoMQ0WtaCLvJCLl
	EDmeVlu4W5/mzysNTSoBVT/pTwYRduwAnqpCZOEN8S3CsWNV2MtLFlRJKr8U7nMKDoHJ7IYgOX7
	zr0YxZCE6jSApNqD4kcXChFsWBci7WD2ptrHPO/pchGhZ00S6vcjJUeZv3G863jftkSp1hTZelZ
	85um9AbqH9gDurk0jCE4f9IaW53yZHQvWI3l4JOaM6CG3uCIPsJ6IChM87/VxNsKFOG+brQjU2d
	qjtpHo7QwthUOzEuqy9Dxa+3cRXG23X73pM7DDNDEmy7Jh1vtc9Q==
X-Received: by 2002:a17:903:230f:b0:2f7:5a9a:f277 with SMTP id d9443c01a7336-2f7715776e9mr37858435ad.0.1798016341809;
        Wed, 23 Dec 2026 00:59:01 -0800 (PST)
X-Received: by 2002:a17:903:230f:b0:2f7:5a9a:f277 with SMTP id d9443c01a7336-2f7715776e9mr37858145ad.0.1798016341337;
        Wed, 23 Dec 2026 00:59:01 -0800 (PST)
Received: from yushli-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm88882175ad.66.2026.12.23.00.58.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:59:01 -0800 (PST)
From: Yushan Li <yushan.li@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:57:05 +0800
Subject: [PATCH 4/9] arm64: dts: qcom: lemans: Add dump-table node to SRAM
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
Message-Id: <20261223-memory_dump-v1-4-d2c00c463ee4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016320; l=1210;
 i=yushan.li@oss.qualcomm.com; s=20260518; h=from:subject:message-id;
 bh=ACmUHen0uKvfoAqX7EBA2w2Jr1ruqR9M2nTB4xV+/A4=;
 b=L7Dtfv5bNuwwGvNV6LIfDnY0tjrHGB785/MMvkx1PHJGD7oS7GO6+aw0TJ3uy1f27tyPB+Amq
 8hKyoypJW5KCwhxOR61nzCp8zSZVdgtfLMIBB4OOq07IJ24yQiqeqfO
X-Developer-Key: i=yushan.li@oss.qualcomm.com; a=ed25519;
 pk=GNPNDTyE7g8bLMhurnY05ASKFhtWcXHWQBt4AVdKb0I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX8W+BtatKvpTW
 qvVlhkriAwMAQMZEnwlhksHB/SS6REncHQk8txveOOUghr6O21ZJ3TENSqhetTYyDjNslm7H3Ae
 Th9BwPSc7eILScBEJaCizCI3yMmp2NCscY3L2rqLeybbrNTblGmdrD/VEw6m/hdtUeS3INN4uNg
 TEO3jqcBF9ZxN57Zx+vbIgwVu0l5eJFIzbsBFAUhRhFxfsSEkgCP03g4vCbgA/aehI6ytYz/kvX
 ckQruVCbR9E2WvH0tFTQaaL2dIvotTW8JRjly1dkyDrhXCIdsGf53hTap6EZCVQVkM8mizr87Qo
 eXKPTYJoFqW1A3xUb88B9sFqFKPPNDZ1eSAe3per9+4CRTGYnH4paQ0Hy51X+pu6EkOIOXUlIkr
 Zw2DTlHH99Xs5DHZsJM3fJ3W5ZI8ynu/M+ioXsSUq7yc7/VbgDn+yRhRisa0o2aWt2mPKLx2V9n
 K9zLkgD+CC4Xq/wUxCA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX7OWBdhjuRqMg
 dyiTIwwxtFIqmpYTptkV2figBZhCBbL7vmwteZmi9X6aaXPs27yBw6NqAdnJb5wYKzwfL6qQziM
 p/M5Mxo3HveLJKtdk6OwON8RUl4NcbM=
X-Proofpoint-GUID: vJ1D8KdWpr3DtQPc5sj_gc9VfloGIaB2
X-Authority-Analysis: v=2.4 cv=RbYFmFtv c=1 sm=1 tr=0 ts=6b2b8d56 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=CwaOhjkCwhcN7lXlxcYA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: vJ1D8KdWpr3DtQPc5sj_gc9VfloGIaB2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230033

After a crash that ends in a warm reset, firmware finds
the dump table through two words kept in always-on SRAM:
the physical address of the table and its total size.
Their offsets are fixed by the SoC's SRAM layout.

Describe them with a dump-table-sram node under the SRAM.
Lemans firmware parses 48-byte dump table entries, hence the
qcom,dump-table-48 fallback compatible.

Co-developed-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Yushan Li <yushan.li@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 4e1755a7f2cd..897319d54733 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -3824,6 +3824,13 @@ sram: sram@146d8000 {
 			#address-cells = <1>;
 			#size-cells = <1>;
 
+			dump-table-sram@10 {
+				compatible = "qcom,lemans-dump-table",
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

