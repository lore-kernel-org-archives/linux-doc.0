Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808569;
	b=j9Q4B7H5AN9bFtYUWp9UjzMd64sdFEpK97al5z6Lk6C+TOd6F6vrBUzHTr8Ya6TM9JT5
	 vbMA1AqP1ev9y9x2W1y0qllp/ZOxK/ZV24csfs3YCqNtTY19082XlEwCeEvtOI2DVk960
	 HpZ8XJLRpREv84uotPjCkqJsQ+WjSkLRxSyIg5RZEYPu/eQ+Y+Xl/8xgLGkyysmKkzjZB
	 e12rPApSdDO62sDli8KSBTHAk+JqCUsC/YC/BRntNGyJ9ZrwHo+ktQ6JJMb4+ifMUlBuY
	 GtDjGOXIvp/uw/7Qc4SNoRsVlASsnanlnX8FrUyx5F49o9+wdZjXmCyoq+Lm6+0e9Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808569;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iVLRVM2osefunzKyjZakgRnK59M9eBgj0T0QdnXrQhA=;
	b=XRFlrd1XWt32K2PHfiAh+UGQWIoPhedIzS06vdbPq8eAYFGUAKwVC2J9r1qVGLTong8z
	 qfhagbrySZPZ4hTksvu4mLj2TkVUHH73hOFQswHEL//lCocQR8de3uMiOZ4h0guMlUC7O
	 o3XVYcTIQDRIQvDPVfwRWgtz8KEvD7yx0SoUAS1pHUvHhTUICxGiLUfhFkxC1+dcDvNkn
	 S2LQkclgNPlfrXCMjfoF4BQvfrE5QqFDJv7eHzRLyEK91c0/TTrpPdCYAiM3p63h3xjFB
	 tJ4iv2xi5kg7WG+dUO/mO51p+/aWG/P/rFIcL8WxvL1MrI4+DA9EyOBSRIoQOumHgmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ofVr/DIL";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NIsyc16M;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9355B606A685
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 09:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9355B606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ofVr/DIL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NIsyc16M
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aR9g1111140
	for <linux-doc@vger.kernel.org>; Wed, 9 Dec 2026 09:29:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iVLRVM2osefunzKyjZakgRnK59M9eBgj0T0QdnXrQhA=; b=ofVr/DIL/ZJsA6SD
	Al73dw0T2IJkyD7GbNhRzaP1jr22xbOPrb8CoAQloBPZC0e9oNQNpMuabdcYvlnm
	HCNmPpPcLW+4IdGaYQrj9W/vUvcEF76XgITcV8XdHVXmBa4gTCm45wNNL455wIxD
	ggTFvrHc+Sv+e3tfC5SHmx6Wj5XtUpKLO8L5nloHzpYmUkrx7NSUG9wm1LgS0VK9
	lhZ5d58fCF2HnEoVCxiTHusmdWuJRI+VjosQYqNvOTuiEgax4BncMBDjPDFDl2Qf
	LMIjJT+6GEGvpGgwd6DnMqVs/kNhH/+CzNr3YsTwSC3hiVgA4Jy5bL4HGnemlciG
	5SDU4g==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1av3c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 09:29:27 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2edd25534afso7517525ad.2
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 01:29:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808567; x=1797413367; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iVLRVM2osefunzKyjZakgRnK59M9eBgj0T0QdnXrQhA=;
        b=NIsyc16Mq3uWJJ8tNqL2expN9h6Ff5yjCl6y3t65iLh+bby9scC2vOO2PE+azpm4vF
         dfDlwxXX7mP/fHWTK7lXfXVWjDhTchmpYDLEuzbFY4C9OQpNWwlBw8RWLST/ZlM7zI2z
         3SOhmKrKm46LqdDAxBmtxAubrNfm8MhlP4AAsPUbQHJLD5UNvmQ+v5Z1w5qAqK703bvG
         7ObdJ56TFvzjljBl6PCPQR0pIjpYJmBnhIA2AEKpFtJTisZ8bgSf4pjgc2eV+ElPAhoJ
         t2BW10fTqflaYCbCL+0BFyQqVPUEcTBRhhjdiWuAJVCGCUmoLHyI0RUkeTzwOqesjrdc
         C5hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808567; x=1797413367;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iVLRVM2osefunzKyjZakgRnK59M9eBgj0T0QdnXrQhA=;
        b=XtwbJf3znzq+Uqvj827XFhriKkXyxEiBbF1rEIBD3RyIoZuevjZkp7ipWUfpjUW4w+
         8iGDMMXqrTuM477reklrAVY/mM+LwIJwvCnR8xpFpkKpgqIxVP2cIy45i/h7kCkqoTpb
         7G8Rj3fymGaXkQu27sfVwTF5+ep7XNsZqPvAGD+pAn9cj50pNYU6QSsFxWJ/qKR2ja3N
         J4ej3dX30K13iBUF5DNLmS9k42ecJvGxSwsqy7czEvGgtZl6pH0LuxzjH660oZV0qRnH
         YTVqLK6HpVv17x9i7CkAZvo2wl8Irb0D2DR85nn+rt4w6NSN/cC/tDH9URiXKwPJNRTM
         XLKg==
X-Forwarded-Encrypted: i=1; AL+hErF/RPLVZNpHzrDhPaTA3qZ3JgSdwRQqU6okTHA/M+kekLqZARjAge78eU/8Jeyhigzpoam7G5SuCxg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3+qqSRIDIRbCq8VHI4gfTZGcyjtDPlDCvnYVMijO6wDnLQ0nd
	0xTJAQ39nIRBMFJGWcX8uaXS9KQyIJ/vmAxp3Ls9+4I3H9DCTrrzzcoNQqLW/2yWExIrdKFGCz1
	uKx8AhMOr6eO35G17HtV0LqRiqoUn3JpnGKgJbDYB1j5+wQc+qkpRMyN7H0VI2QE=
X-Gm-Gg: AZFdTZeLIMga3bxJ5R01gsIUWyvhofvJ1x12l3fsCeMNHzeo+VWp8j/2Q6dZtKonROD
	2LTVBIVst1yhmQJz6FZ0pOJIrw6S+hU1iJf3UbxM4FbLRTmK/bPLdwes1589QdiO+aUajKMHLAF
	7BvszzAqW8Uf49mTkKFyRx8rKwJJwvNdMB9+RUTr2/czytrhSN8Na15bS2X2F3bq0gGL/bcFb2U
	h1HqRMz9WQW298gS6utI79jl/l39eYZCttP9Dkd10K4f533W4qNfwHmT0/4jRaa0lqia0ftNcUX
	M3c66AqbsDUh6TS9dBtLLTvWi+qzZLbNvEWeNjfpTeUBi7bELFCEkujijQY09JBvwJW4WyYAhaw
	Gt6JvAy30z8krUlKAPjnqJJMWOygxBzX1w1P55dylkMJ3fiCOkkYNKSUgS+yUQAtzDkzPk4fMj8
	WonOo=
X-Received: by 2002:a17:902:d2c1:b0:2f1:639d:99d1 with SMTP id d9443c01a7336-2f42c579cbamr21909635ad.57.1796808566452;
        Wed, 09 Dec 2026 01:29:26 -0800 (PST)
X-Received: by 2002:a17:902:d2c1:b0:2f1:639d:99d1 with SMTP id d9443c01a7336-2f42c579cbamr21909235ad.57.1796808565973;
        Wed, 09 Dec 2026 01:29:25 -0800 (PST)
Received: from hu-gkohli-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f6d84sm12161715ad.58.2026.12.09.01.29.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:29:25 -0800 (PST)
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:57:30 +0530
Subject: [PATCH v4 1/6] dt-bindings: thermal: thermal-zones: add
 hardware-binning trip properties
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
Message-Id: <20261209-thermal_bin-v4-1-5edbbcddbca1@oss.qualcomm.com>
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
        Amit Kucheria <amit.kucheria@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796808552; l=4916;
 i=gaurav.kohli@oss.qualcomm.com; s=20260302; h=from:subject:message-id;
 bh=MRBVxmyDFMFreujRKraWX3gYc8OOcWZuuejB+X7XRHI=;
 b=wz8Iz3sOuVwWc2+n0jOV39FlC6TMGkSIufxb7Ggykju8kGeV9tV8L6xg54iCVfoZVK/FW4lN3
 ljrChjIorKAAoN3ZfCPKmoJ2QvNR7cIRCvBNY3L/QWHF0a2Xrux6B0D
X-Developer-Key: i=gaurav.kohli@oss.qualcomm.com; a=ed25519;
 pk=IdNsqe8rWsF6dbpGHfwPEH9zM0nbOdRH72HxUT9qPak=
X-Proofpoint-ORIG-GUID: 0zhQjkVsdlq1ItV1gBuns_LJuidSdrKM
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b191f77 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=j3Ouay22MIlEJhTpI7oA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX5z5R0JgSVerz
 hIn8C4oqNAYyO+/Xkx6niLe5hBKTUUajF40cIkpv9nAvX97Es9Nj4ZOoo41ZjU2ucwTKdXlnKmI
 CXl5xxgd7nSQau1h9SxmQS8LGGbyWwsfF6sxsH134IYyxZk0hMkKnFZDLYhzzRjxm4kkMg51a/1
 17ucV2ap8PFpMvrJQQLy8H5PFGcMfgN/dGnFvUUJyJr3YMp+D5Wpzpn5gI2puE5HdzKLrRN6YzD
 2Jho1dHTcHs/bqFjYQtKY+Zs0yBeINpLjQIxdUdCLhk23vzXlb1e0maLITv45bqmwaNmodK/Hif
 MGPDx1dyaU0iaiiFbwBZBa0AXtLtZ3CYMZvHSQwCg7PTQHH4So6X7nlS33rsI2h1q9l+n2lHInB
 Hbxdvgkk6gezDdal0VKZaGPURe+U2KUlTLs4m81wBOdQMVQX2mS262acyWT9r5vKctAeYXNVoaJ
 TxK6O7AybqBmaaCzRFg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX72NVRLUTe6K5
 8Zj17Cyjky8LPhw6u9lLxT6zfAfH1bYNJ/rl96dehHOlMaSDYt8oBbBgcsmCgTcGSi15LQis9Dr
 RXbz+Vr257upFCVr4dLaTrkiRS44svo=
X-Proofpoint-GUID: 0zhQjkVsdlq1ItV1gBuns_LJuidSdrKM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090034

From: Amit Kucheria <amit.kucheria@oss.qualcomm.com>

Differences in SoC packaging can be used to provide multiple SoC SKUs at
different thermal and performance characteristics. The underlying SoC
remains the same except for how much heat the packaging can dissipate,
thereby influencing the critical trip point at which an SoC SKU needs to
be throttled. This SKU-specific data is typically burned into fuses
during manufacturing and can be read back at runtime.

Add two optional trip-point properties to describe this:

  - 'temperature-bin-millicelsius': per-bin trip temperatures, used
    instead of 'temperature' when the trip depends on the hardware
    revision encoded in fuses.

  - 'thermal-hw-bin': one or more bitmask groups describing the hardware
    revisions for which a trip point is valid, modeled on the
    'opp-supported-hw' property of the OPP framework.

Signed-off-by: Amit Kucheria <amit.kucheria@oss.qualcomm.com>
Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
---
 .../devicetree/bindings/thermal/thermal-zones.yaml | 62 +++++++++++++++++++++-
 1 file changed, 61 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/thermal/thermal-zones.yaml b/Documentation/devicetree/bindings/thermal/thermal-zones.yaml
index 72e419124f98..f98e40a19c56 100644
--- a/Documentation/devicetree/bindings/thermal/thermal-zones.yaml
+++ b/Documentation/devicetree/bindings/thermal/thermal-zones.yaml
@@ -152,6 +152,60 @@ patternProperties:
                 situation where the trip gets constantly triggered soon after
                 cooling action is removed.
 
+            temperature-bin-millicelsius:
+              minItems: 2
+              maxItems: 32
+              items:
+                minimum: -273000
+                maximum: 200000
+              description: |
+                An array of integers expressing trip temperatures in
+                millicelsius, one entry per hardware bin sub-group defined
+                in the thermal-hw-bin property.  Each value is the trip
+                temperature for the corresponding hardware bin.
+
+                Use this property instead of 'temperature' when the trip
+                temperature depends on the SoC hardware revision as encoded
+                in fuse values.  The platform driver reads the fuse and
+                registers the hardware-version bitfields with the thermal
+                zone; the framework then selects the matching entry.
+
+                Exactly one of 'temperature' or
+                'temperature-bin-millicelsius' must be present in each trip
+                node.
+
+            thermal-hw-bin:
+              $ref: /schemas/types.yaml#/definitions/uint32-matrix
+              minItems: 1
+              maxItems: 32
+              description: |
+                Optional bitmask(s) describing the hardware revisions for
+                which this trip point is valid.
+
+                Uses the same format and semantics as the opp-supported-hw
+                property in the OPP framework.  The platform thermal driver
+                provides N 32-bit values describing the hardware it is
+                running on, in a platform-specific format.
+                Each trip node may provide one or more groups of N 32-bit
+                mask values.
+
+                The total number of 32-bit cells must be a multiple of N.
+                Each contiguous group of N cells forms a sub-group.  A
+                sub-group matches if, for all i in [0 .. N-1], the bitwise
+                AND of the i-th mask and the i-th platform hardware value
+                is non-zero.  The trip point is enabled if any sub-group
+                matches.  If multiple sub-groups match, the first matching
+                sub-group selects the corresponding temperature-bin-millicelsius entry.
+
+                When used together with 'temperature-bin-millicelsius', the number of
+                sub-groups must equal the number of entries in
+                'temperature-bin-millicelsius'.
+
+                If absent, the trip point is valid for all hardware.
+              items:
+                minItems: 1
+                maxItems: 4
+
             type:
               $ref: /schemas/types.yaml#/definitions/string
               enum:
@@ -179,8 +233,14 @@ patternProperties:
                 The active trip type can be used to control other HW to
                 help in cooling e.g. fans can be sped up or slowed down
 
+          oneOf:
+            - required:
+                - temperature
+            - required:
+                - temperature-bin-millicelsius
+          dependentRequired:
+            temperature-bin-millicelsius: [thermal-hw-bin]
           required:
-            - temperature
             - hysteresis
             - type
 

-- 
2.34.1

