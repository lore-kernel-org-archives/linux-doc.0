Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970898;
	b=stHNcCW+QAPynv+XL/W5pZc2klzQlpvcKRPQ0SR2MjRZCvNHwUsyDpOoIn6QVLmG1pgZ
	 5kdbMs84/6eLRgy9JHwwhcbBICTYniGZEv4TW6q6r27c3vg8phESIQIsbJoT0VanUPrFT
	 AlaouBRRjxxGKXsQsLAY8HsWvWTNJvMzjP5CcAC1layLyyd2RLR0eBABnzFHYs0Rj2mij
	 ERtPO9c10AdNOufUaAnmo2U0T2EHeaqIYjKjUB7SFRFarAykkPOOnkiq9Gopu9pvud735
	 9IAMEbrpbTEIF89ZAkbWEsAAtjCqUcW7ao33jzhmV9XK8G0UmHVTZTphqwP6O+oC+gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970898;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0NDgLhoQRqApxiWe1Gk/sJN/Bpktj2XRDsHlgO1v2RM=;
	b=o3XyliAfuzXFMIxmN9tbDQ5bL9fRTin8hr+vpJn68AFaWRvee0eul1ZZq7SzGdrRJzl6
	 cEMPM2mgWbbIFqM18L+4+jxmVHAoMGhcpkboidKGt2N3KmKiCdosAcOHN0Zs+BGYErEYT
	 d/W+1xxy9zCdgjkOUrWfIRpDLSkoFFzloi2HRtd8eWgyc4O7Iw6FNTjlkRReVeUdX1ixJ
	 a7pFj8BqJFHVgaKP2PKnzVl0FaHaYNRkw/NgVvz7+jA/ExxXKDgBqf8jh/zliqhXzYCJy
	 gfL9ijm4ZnUh+daGDQb/1C16V9zq27eCyX2lWF5rdx68/JmTQf6b2IW/aZyQKSxr1Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="nYeCC/qX";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hBn8zWD+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4316A606A684
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 06:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4316A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nYeCC/qX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hBn8zWD+
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uOjX2421545
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 06:34:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0NDgLhoQRqApxiWe1Gk/sJN/Bpktj2XRDsHlgO1v2RM=; b=nYeCC/qXODwKS/Hw
	tyJmQrHWWoiGvJRqnyV7K+JfCQ0TdFKp20lCPRSmXtCLnKVk+LpXNULDrNBOncpu
	58KhL6RR0qfs3K9P6MoMP2RSFKAfrUA0dPSgVDmcZgVl9CLfui0vjLomTzJM1xAr
	CjxrVsKwdOkJWOaP1MP+Nr0Lzx36BW95k+KpFTV9FTW1yP4sG9B82pLBx8xMIXJ0
	M9KLBRZbZ/EsW3U9Yn55cb4BniEfgiYW6GauxwrmtwCwALoNQV/7k8LoccPreoKJ
	Epg1kX3rb7z3i2+0Itoi6UVsoPcQBA0ca7MsNwlRj3j7JOEmFgSy25Yl58R/w1Gg
	gHsRNQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw1qn0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 06:34:57 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso536276a91.3
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 22:34:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796970896; x=1797575696; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0NDgLhoQRqApxiWe1Gk/sJN/Bpktj2XRDsHlgO1v2RM=;
        b=hBn8zWD+WgQXZqnzEZplq/WRcUR1GqjQ2PCy9VIbrG+O33h7lBP6y5Ej6Nzy6hzIkv
         +/Lbzm9xRyT0pNI0x/HvbvBcivfSQT3p7ZstVN9L5iXUn53/sMMkG0I18s7/w+MIVxnQ
         nnQN11TrK8L3JiAw/8Uk1oH/HUioAcLcT+/u1mFwsOPYKyW8NV/g364AVU+y0W1kTQBp
         Ff1HXjbVkQaihJFoqkLRiqso+sCUt53Hql6NDsExO+u2qlM6HmDk+kLByQtE/OVTAhBr
         Ou4ztFEiqwntKFZBZVMa75bQexJW3MOYfV0yixAotXU5LuIoEBewYy5v9fuv2XCb3Aj1
         vdgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796970896; x=1797575696;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0NDgLhoQRqApxiWe1Gk/sJN/Bpktj2XRDsHlgO1v2RM=;
        b=Ayzp73wtI7ReNtJVpWn7Og5bfc9T6TyYA2nYB5jRvDmTzPvm4EeM18W3JTDEM/xCK5
         O8pUFswrW9OBF3NOfdcnRg5bj+OZU3Jwt4EkEcanCCqyYLcmq0Jl61GQwoeAjbkwZbn4
         E8AFGBoThAUJbvxsoMjiT6h+cgVAujbkhLzrPqiqS8xqqCRJbl3l0YrIpM2p2eHQFJ3E
         bz1RIX21YkIlKq9fID2ttOysHEOhPWFnYVTaFWDKFZd/V1LTS4yHCR614ftE26Q63yit
         +ne3hogiDqt8bsomEmhpxiY0GZ9K2bRoYehyU0J4B5BzBZNzhHSXRKmI91j2U5kWLnZ9
         Y8Vg==
X-Forwarded-Encrypted: i=1; AL+hErGAJV3M4tOWgj7k74dbXC5ABpaRr1ciopOeQk65Nj/z0PmHtnI4UoCm/GbSwM8o8dJ44OJaiYZLcBQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpVGizHRGtZeU7Z6dMr3Yx7ItC4j5k7ndoNC1fnBO8054C9O8F
	ridwfdpdPAEqx5SDtcejNp5I8L8/mKUM981Tm3rzEKBGdpkyociASuOSJvNLZ7Ced9Rd51XizA8
	oHuQuCexijiNdJrwnQXyCI5Zpvd6JbSwCkwL6YqJPDxW9GKxh88N/xZwFDWFqWGs=
X-Gm-Gg: AZFdTZf2k9H7xJMHw26Y0m6xM/FqakjRSf7R+Z3eErk342ke8meIU5MVlQOJAMEj7nU
	tEb6JLskyZl8F4VbCM5xt/QGG1ormQWvtodqveOXRORDsQRmuVAQbkUX97jygX5o/aCnDWd/Kqs
	odbvLPnD/OwBm+O5HY08Eu8n7KCJIv+oAXbXd0u4lLw+FhsJQarRitC2XnWYFA5W2Xsr1fXOocO
	20aYskXCE+tS28+0tGfl2tKPzrHPVsXx7vFZP2wbFO0jRkwzr4/T0Vqx/VmXQl+Ndvx0GGjQ+6+
	qhU31Xc22iRiVZmdzOPgOVs5n90lNJ31EnKRNqi9Ww7DSlUn4WRb1uTOrq4jdvatE2XPBRavIpP
	D8L4dCHgCkm3UT74Zuv98p4Q4UC03uC8D/yOvjaFD1CjTC7k0CUxI0JS0Mgmqs4R59JBlnkBjxy
	bghhBvLg9KpDThGHvgjYoDnkfN
X-Received: by 2002:a17:90b:1646:b0:3b0:96b4:ceb7 with SMTP id 98e67ed59e1d1-3b8ba1c6699mr1434388a91.8.1796970896061;
        Thu, 10 Dec 2026 22:34:56 -0800 (PST)
X-Received: by 2002:a17:90b:1646:b0:3b0:96b4:ceb7 with SMTP id 98e67ed59e1d1-3b8ba1c6699mr1434368a91.8.1796970895443;
        Thu, 10 Dec 2026 22:34:55 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc421227sm1213606a91.3.2026.12.10.22.34.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:34:55 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 22:34:47 -0800
Subject: [PATCH v4 1/4] leds: rgb: leds-qcom-lpg: Fix single-entry LUT leak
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
Message-Id: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-1-0c26c69df009@oss.qualcomm.com>
References: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com>
In-Reply-To: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com>
To: linux-arm-msm@vger.kernel.org, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Anjelique Melendez <quic_amelende@quicinc.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Pavel Machek <pavel@ucw.cz>, linux-leds@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org,
        linux-doc@vger.kernel.org, Fenglin Wu <fenglin.wu@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-17187
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796970890; l=1815;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=YMWRIDXyPBG1SSZb3nKSx8QJ5tuY7K+AmXfS57hQb9Y=;
 b=a/1UxpLl5sB2eQC8JpbUEG0b4xpRAoC/rRtJb6JnAqTNHF03zvbeyqu6Nmgwn8EY4t2wr5+Wi
 4KCns0fma02DT96esGlN4Fv+nQrRrd54wcvtD4X1U/DxibB4wl4Tq6o
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNSBTYWx0ZWRfX1fFZG/vdcE0n
 Xcmx1UxoFnJ0o/Xx9WWxkk/5rfqHE/VqUIfh2KV/adAK/IMIbWK3XT0daOHLo0GZf+YXa0X/Bgq
 RftBmqLKNUU26Yce+gNcU0+Va72lD5EOa/OBJg0O5yIVB4uKnkPUaoKGo1nA3tCmD7akVrI/tf2
 35KKxDXb+pehi7sX/M2X8meUACh+O2cN8WZu00vRpbloh1pLLNBh9Hdwk6pBr5PT+uifF3yEzLA
 kAc6FdBUzkmNuDa4ZG76L/wUCTgP6QqG935+eL9DMq8zMp2AzAcymIPmNEELOx8m7xe7xXYpZjn
 +6KN8DGdNxhAyYmw13RgfExP9GzH5N9qsgAfhljiSoyDC4cXFPlXvdNlZgvuGPvghJmtn+c0KOW
 dWdNLG3NiAwjf14ZcVc/MDnws0QqSQ3TwXUL4/GgHB18mOq2ZE3kNZ3hMgB1FfsTGku4rtHd4pl
 5VYQJsjifAkm/02osIw==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1b9991 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=D5s9qnzRQ8v5-tUEqgcA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: e_3akLiEvkz3m9dz2wCJPRlgj91WzJcJ
X-Proofpoint-GUID: e_3akLiEvkz3m9dz2wCJPRlgj91WzJcJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNSBTYWx0ZWRfXxF7Rr/KIO3k5
 v7qpFklfG8dve4dlblQMzYf+RERlLgn++hgMz2nZJEWb+3k0xF2bcxEdGYxlSUGJuwrh4lWu09i
 F2FY8KhVgKzGvNIx8CSPjcw/rlH5w/g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110025

A 2-step palindrome pattern is compressed by the "ping pong" detection
to a single LUT entry, so the high and low indices of its allocation
are identical. lpg_lut_free() treats identical indices as an
unallocated range and skips clearing the bitmap, so the LUT entry is
leaked. A single-entry LUT range is also something the hardware must
not be programmed with, which is why patterns of length 1 are
rejected up front.

Avoid ping-pong compression for 2-step patterns, so a LUT allocation
never ends up as a single entry.

Fixes: 24e2d05d1b689 ("leds: Add driver for Qualcomm LPG")
Closes: https://lore.kernel.org/linux-leds/7e474cdf-fcb2-468d-844d-f8afb5976d16@oss.qualcomm.com/
Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
 drivers/leds/rgb/leds-qcom-lpg.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
index 24ffe079f221..653391c6f893 100644
--- a/drivers/leds/rgb/leds-qcom-lpg.c
+++ b/drivers/leds/rgb/leds-qcom-lpg.c
@@ -1042,8 +1042,13 @@ static int lpg_pattern_set(struct lpg_led *led, struct led_pattern *led_pattern,
 	 * "low pause" and "high pause" with a dedicated SDAM LUT.
 	 */
 
-	/* Detect palindromes and use "ping pong" to reduce LUT usage */
-	if (lpg->lut_base) {
+	/*
+	 * Detect palindromes and use "ping pong" to reduce LUT usage. Skip
+	 * 2-step patterns, as compressing them would leave a single LUT entry,
+	 * which the hardware doesn't handle (see the length check above) and
+	 * which can't be told apart from an unallocated range when freeing.
+	 */
+	if (lpg->lut_base && len > 2) {
 		for (i = 0; i < len / 2; i++) {
 			brightness_a = pattern[i].brightness;
 			brightness_b = pattern[len - i - 1].brightness;

-- 
2.43.0

