Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713800;
	b=AYLzq0YejTcpCfrTpxSzdaY4gmAFaRr6WYUNKFx15XmERW3X5Khiu/WNUS7BWAxOCplp
	 e97iKFZyH78Z4uJxCUE0ksHRMR/nC2zGpBwmmfPjywDj2pqE/OJAgustgV19x6UbsrbsP
	 gGwEYdanPH5NwD2Ae52o1gx8H4isNTjq/Mjzcj84Zwt3sJ5zojO8fLo7cfg5j/EvzGB7V
	 IOnbGUiqLa4z+09Qb2I0WVJQ1YR9DK6rgAClOHncgYliBH+LUiVTeB2VD8X1Cp+R3UadT
	 tTPWUyTgQK9WXKNWDS1D3JyDZjakHAt28PJeggIr/alHDfBVZXEVG5W6ZB4L2e6kFsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713800;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=t2mBfbhbUzw9FwalGCYGlLKfwz9LxHdYA6bmz62hIJs=;
	b=sC+034YtN0ugGQTtt++Y+3IEM+Bfko73ESLhxZHrWldWHY5NMJRhKhnTUMEGor3qJSUk
	 Dz5aQgQ46Qo6yqAHsdc+yvdP/+5YYUXUZCPWu1F1W8Svh81sv+c1KTpJ9gVO/rJf2psC9
	 qChvTXIhORcFfKRY6sy+2tFwyG8KK+Pz8iOax3FYOoLjpxU/lyZ6N/uK/pBKJ8I1Ym4Pe
	 zmK3grp1o5JTLUwzG2CN2TZOfqs5irNsnDiRe917YeM2dqwX6XSkzi01dgFfCOVnDb5Bz
	 BJdnG6MiisfdN/pA44iMGNH+wmAdGCWG52ZwOEqXTjQzd6hp4Dwm+FaRi3l3DaUnMCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nvHGW0Jq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zn+1SLVj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B92606A683
	for <linux-doc@vger.kernel.org>; Thu, 31 Dec 2026 10:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75B92606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nvHGW0Jq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zn+1SLVj
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVAa9Zb1904587
	for <linux-doc@vger.kernel.org>; Thu, 31 Dec 2026 10:43:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=t2mBfbhbUzw9FwalGCYGlL
	Kfwz9LxHdYA6bmz62hIJs=; b=nvHGW0JqWlCTAzN7l9czTbMCMANfK05MOGHP48
	fCjfQol+ZzI/3lOhBCeWcwaKOIJFVGaFJ7QkJB006kFlzv/FZUVqZXNwKlacV7uo
	FrQmziWd1snjwgQr+yCpXRSazoFdIH1g5TQC87VoSpBRvS9lvGAYgeSjEmCkfZc8
	uZjZ7leifUf/E2Ap1iNGrlimqcHsjHcJv1wj1F+egeOnlws7x7v2xI63mzYMkWtm
	3tZwjr5HHONL8paPmwTL5zpGUm1wNEPyg91hGCHmZeONHwUesVzUwrtweYgkewqd
	2btw8604aGe/hisaacaJBlbqYxXCz3zWpJ5KFV9ydu+A6ogA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcbfh8pw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Thu, 31 Dec 2026 10:43:18 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bc1569e8fbso5349992a91.2
        for <linux-doc@vger.kernel.org>; Thu, 31 Dec 2026 02:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798713798; x=1799318598; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=t2mBfbhbUzw9FwalGCYGlLKfwz9LxHdYA6bmz62hIJs=;
        b=Zn+1SLVjM561tRYVSd3CqLz4kgwAaoxnitTmk5703qPwtthr3AapAYew2clhkINH0x
         fdH9PL0Z3dihqYWW7OMEQAHlOH/DXXkd5Y52RE36eTvxM3RRvcQhW7mruUS+Bzy6EnAa
         A8rBXHWCjVzEgWI9LfqDR3wUy4L/ZZ3U2imV+9KoJQJRBRrP3q6tuSYKhvIcxTHtk24R
         nH9Qxq5RxopxeoCMrWx0dxCrkxaC17VsdBQ2+IJj9P60V96UGNe6sgg93p6rRa87oQ2Z
         x59KMpIuW+wy7OVETiuvb+ipwed+fXIfsYm2zenjAVtf4jpRccR/b+sWaiVgjWVr9wCA
         7PZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713798; x=1799318598;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=t2mBfbhbUzw9FwalGCYGlLKfwz9LxHdYA6bmz62hIJs=;
        b=llwHbdOeYEtfZ7CZn4A92Z6Cen+3ALsH2zUP/uFZfRpL6r15r0MxHKXABuD1mD6sVP
         VMvZoVJ0MHSrYhlZ5ia/3BwDooWNmi2TbTD9OfmJZASWNvGciNO63HeoxUwzmbf51jWs
         vpaMczx+lrOmBoELst49PuqWjuxN09wHomm70sGYC3Zv5ogk9hea52m2dITMpYO4URem
         y51+h/+LatXqlqPDOdg8RXcSj85ZZqq92uckfO0AzaqOKyq970lP/eNu0xMxSW5CitdM
         VbnYSBq7PgCIuUeFQT9yY6vhyEbzrw92K9Jt3MmCC93LEAUq65/SmyQfg2q3GrO+DHX9
         0Zrw==
X-Forwarded-Encrypted: i=1; AL+hErFA/lBcMY5x4YF/rQpq5P+pt0Mcopf5ntVCjBDAGgpsGOy+OJLJ7a+YZm4r/t+I4F8mTVF5ErUwf20=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuhvpiCCZIZmE4VUPv+gQpeWaLO4JNyE2FbXtNGUUAjkJ0Lfvs
	3lcOcTm5jS7F7uRieW4wmW0UQaz78W6TtaL1cdi1eikydR5j59nU5rY8/G2U9HGCIuaG1p4k93l
	8cMr0CVhdipB8gevbu1MOfhjwEsFwFFbV2gu7Dbf9raASx1bkfhM8xSXx4cUnMN/THHECRa0=
X-Gm-Gg: AZFdTZec8jfmnKbGincZck0K/hsXbQMyZvNjxT1uUpS8SfEad7Etdn4kqu8VwNo5Vrf
	OwmVw1JlTJWv0uECGrxsJGLAdzuAG4lS1hHumKvkEofB2cHbhxmf05gyc3lnsnjtTv0MGOnjkLe
	oHbc4RgQT1PYqf+oouNpdB7NZbjLeH1KVMueOpQ/JaDvRnhtdE2wS5AKRriTNKNm400bIHnA90G
	Bp8qhtnbx8tyyAq1zn63/eh/cFcRx+YVfxGzKQFZFzPl/qvDYOhFUpSL3oq44LPL1175coQBI4s
	iSYuHSHbIG+2iC7SJBzFIgEP2LIkEL9h6ia62HaeSvIeM6YRan/VDA6wn4Orc2BrIQKtwY06Y8t
	K5lRdC7m27+RH7hoppBCvbPDiFSSt+j+09Ni+8H/9JKyEvgsLm7WRCQMhZNihVJGATT2YPFSV/l
	xjQt9FZmLTRDEscQ==
X-Received: by 2002:a17:90b:3f4c:b0:3bb:aa61:3bf7 with SMTP id 98e67ed59e1d1-3bbbb486d31mr20446724a91.19.1798713797719;
        Thu, 31 Dec 2026 02:43:17 -0800 (PST)
X-Received: by 2002:a17:90b:3f4c:b0:3bb:aa61:3bf7 with SMTP id 98e67ed59e1d1-3bbbb486d31mr20446702a91.19.1798713797135;
        Thu, 31 Dec 2026 02:43:17 -0800 (PST)
Received: from hu-gkohli-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm59935444a91.8.2026.12.31.02.43.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:43:16 -0800 (PST)
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Subject: [PATCH v5 0/6] thermal: Add hardware-binned trip point support
Date: Thu, 31 Dec 2026 16:12:52 +0530
Message-Id: <20261231-thermal_bin-v5-0-215c58f5d3ec@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAKwxNmsC/3XPSwrCMBCA4atI1kYyiW1SV95DRPKY2IBtNalFk
 d7dtBst6GbgH5gP5kUSxoCJ7FYvEnEIKXRtjmK9IrbW7RlpcLkJZ7xkFUja1xgbfTmZ0FKP0qB
 1niFIki+uEX14zNrhmLsOqe/ic8YHmLazA4zxhTMAZbTQvDIoUaEt9l1Km9tdX2zXNJs8yMQN/
 IsQsCR4JpwsvWNSaKzUH0J8CACxJEQmlFTOl4heGfuH2H4IzqolsZ0eQWeMdc5YDT+IcRzfyDJ
 n5HYBAAA=
X-Change-ID: 20260917-thermal_bin-fe7becdf0e17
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798713789; l=5698;
 i=gaurav.kohli@oss.qualcomm.com; s=20260302; h=from:subject:message-id;
 bh=gmpMsJ5I0QqIFthbgfd6Hd74KZgpcBJa+eChni7kfpU=;
 b=DMm6jHimewIUAygcvsz7SEWikM05X+sWqpzN5MfTcFoE7RlLzb8vMPFzelRdXfSr3UzVNpkbQ
 KdhhbAGvzyACKS4Iuvw2CD67PrDlHn3x4AQk4SEKCfoBVrIMDD6KZgB
X-Developer-Key: i=gaurav.kohli@oss.qualcomm.com; a=ed25519;
 pk=IdNsqe8rWsF6dbpGHfwPEH9zM0nbOdRH72HxUT9qPak=
X-Proofpoint-GUID: sk4JzOXnwGswsp-hCPjjPWIqPPkb1BkU
X-Authority-Analysis: v=2.4 cv=RrRQvymK c=1 sm=1 tr=0 ts=6b3631c6 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=OGjWj8McAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pSY2RR6nMrxUicIE-LoA:9
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22 a=UYjydHh6ynBBc6_pBLvz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0MSBTYWx0ZWRfX4uszR3ZYZe/Y
 v48fbiK8Wk9LrHkKKJVNfEIIC+JEf+Olpq2M+8k9R+tZUfhVGUeTCG8INWLGGqzQ+KXX51EoecX
 coVOv90tKjsleWWIb6PvdXXc/Bbpa2M=
X-Proofpoint-ORIG-GUID: sk4JzOXnwGswsp-hCPjjPWIqPPkb1BkU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0MSBTYWx0ZWRfX6RVELAntAYny
 OuX29sonwvUKOP6t823T8aXZsprOuqeRK4wEaTQhw+rrIgZ0HyD5qc/JvS+SUPzh02p6A0cvDYr
 ACwa6fdhdOEqXYcQOytWrdtqrJ64dgkRMgE0qDsHua2/Fu47dMgGLfacjgDmHs6Q+dCU7+aBI8d
 vE11uertGkeZwiZAnUwVNwEgLHIXSY67uGlTxFn2pNedp9iPeInJtL3A1vJOspVGdg0rUOtOj/g
 buTgT5qH78ZpLXYejhBXQDg6O2+57mqwAM/diE8VjV7/Z6ODlTF8t6bsoTFsGcDEpnLoDzr7Bab
 0QzoszOTg0uv5H3W+VpJqM18Nla7LLN843qiX+IExoAyIzmdMFZk+565vhQemp16mnGw/feoZt/
 RWIJxaqE65ZnY14tg8F5Q97B0X54m0+wraPYn3FT7ixPpdqwl3bDFByEv7vzMjdKdYxGHzCwMck
 AQ5Spq1Za9TOuQPCikg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 phishscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310041

Some SoCs are available in multiple thermal/package bins. The silicon is
otherwise the same, but the package/bin determines which junction
temperature limits are valid for a given part. This information is
programmed in manufacturing fuses and needs to be reflected in the trip
points used by the kernel.

At the moment this is difficult to describe cleanly. Board-specific trip
overrides can handle individual cases, but they do not describe the real
hardware property: the limit is selected by SoC fuse state, not by board
identity. Duplicating thermal zones or adding vendor-specific trip
properties would also make the binding harder to share across platforms.

This series adds generic hardware-binned trip point support to the
thermal OF parser, following the same general model as the OPP
framework's opp-supported-hw property. A thermal sensor driver provides
the decoded hardware bin when registering a thermal zone, and the OF
parser uses that information to select the applicable trip data.

Two generic trip-point properties are added:

  - thermal-hw-bin:
      one or more hardware-bin mask groups for which the trip is valid

  - temperature-bin-millicelsius:
      per-bin trip temperatures, selected by the matching
      thermal-hw-bin group

This topic was discussed at the Linux Plumbers Conference Power and
Thermal Management microconference as "Thermal binning support". The
discussion covered how to represent SoCs whose valid junction temperature
limits depend on package/bin characteristics. The approach taken here is
to keep the DT description generic and let the platform thermal driver
provide the hardware-specific fuse decoding.

LPC discussion:
  https://lpc.events/event/19/contributions/2245/

Slides:
  https://lpc.events/event/19/contributions/2245/attachments/1885/4034/LPC2025-Thermal-Microconf-Amit-Tj-Thermal-binning.pdf

Qualcomm TSENS is added as the first user of the generic support. On
SC7280/QCM6490-class platforms, TSENS reads the jtag-id and feat-id
QFPROM cells and maps them to the thermal hardware bin. On
X1E80100-class platforms, TSENS reads the i-temp QFPROM bit. The decoded
bin is passed to the thermal OF registration path before trip points are
parsed.

The DTS patches use the new properties for the affected Kodiak and Hamoa
thermal zones. For the standard bin the passive trip remains at 95C; for
the elevated bin it is selected as 105C.

Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
---
Changes in v5:
- Keep scalar trip temperature as fallback. (Rob, Sashiko)
- Error out on missing secondary TSENS nvmem cells. (Sashiko)
- Link to v4: https://lore.kernel.org/r/20261209-thermal_bin-v4-0-5edbbcddbca1@oss.qualcomm.com

Changes in v4:
- Rename temperature-bin to temperature-bin-millicelsius. (Rob, Daniel)
- Add min/max item constraints for binned trip properties. (Rob)
- Fix thermal OF bin parsing and error handling. (Sashiko)
- Fix Kodiak QFPROM cell unit addresses. (Sashiko)
- Drop Hamoa GPU trip overrides and using thermal-bin approach. (Sashiko)
- Link to v3: https://lore.kernel.org/r/20261113-thermal_bin-v3-0-878df6eef8bc@oss.qualcomm.com

Changes in v3:
- Add minItems/maxItems constraints for thermal-hw-bin. (Krzysztof)
- Return -EINVAL for invalid trip types so -ENODEV remains reserved for
  skipped hw-bin trips. (Sashiko)
- Add Reviewed-by from Krzysztof for the qcom-tsens binding patch.
- Link to v2: https://lore.kernel.org/r/20261031-thermal_bin-v2-0-d76fd073ae98@oss.qualcomm.com

Changes in v2:
- Format temperature-bin as separate DT cells. (Konrad)
- Add min/max constraints for temperature-bin entries. (Sashiko)
- Drop the post-registration hardware-bin API. (Sashiko)
- Remove CONFIG_THERMAL_BIN and make hardware-bin trip parsing part of
  the thermal OF registration path. (Sashiko)
- Keep hardware-bin selection registration-time only through
  devm_thermal_of_zone_register_with_bin(), because OF trips are parsed
  synchronously during zone registration. (Sashiko)
- Propagate -EPROBE_DEFER when TSENS cannot read the hardware-bin nvmem
  cells yet. (Sashiko)
- Link to v1: https://lore.kernel.org/r/20261002-thermal_bin-v1-0-5a29be7e8ec5@oss.qualcomm.com

---
Amit Kucheria (6):
      dt-bindings: thermal: thermal-zones: add hardware-binning trip properties
      thermal: add hardware-binning trip-point filtering support
      dt-bindings: thermal: qcom-tsens: document qcm6490 tsens
      thermal: qcom: tsens: add hardware-bin trip-point filtering
      arm64: dts: qcom: kodiak: use thermal hw-bin trips
      arm64: dts: qcom: hamoa: add thermal hw-bin support

 .../devicetree/bindings/thermal/qcom-tsens.yaml    |   8 +
 .../devicetree/bindings/thermal/thermal-zones.yaml |  73 +++++-
 .../driver-api/thermal/hardware-binning.rst        | 119 ++++++++++
 Documentation/driver-api/thermal/index.rst         |   1 +
 MAINTAINERS                                        |   1 +
 arch/arm64/boot/dts/qcom/hamoa.dtsi                |  34 +++
 arch/arm64/boot/dts/qcom/kodiak.dtsi               |  44 ++++
 drivers/thermal/qcom/tsens-v2.c                    |  16 ++
 drivers/thermal/qcom/tsens.c                       | 189 ++++++++++++++-
 drivers/thermal/qcom/tsens.h                       |  26 ++
 drivers/thermal/thermal_of.c                       | 261 +++++++++++++++++++--
 include/linux/thermal.h                            |  32 +++
 12 files changed, 772 insertions(+), 32 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20260917-thermal_bin-fe7becdf0e17

Best regards,
-- 
Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>

