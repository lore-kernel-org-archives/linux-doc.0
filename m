Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408233;
	b=4lFQdWeqOV9pxiXbKkC17AI0C24weSTk51nxHaZ+bK0xce8NU6ZVpyr46F4zd4wiwYlm
	 Do71zcv0BJ1jTx6OMiKH5ygQznZ/+8jv3+5v4yKQXZ36ZmwXyfL95oBsUx0QNMyf0044E
	 WC5dnJFwk/wGhfh50JKo/u8tLu2knUGE3wxq4d2UD0iPEfzGDfQu0kCsr68hjPQtqq6B1
	 Jugi3xpdzAgBstnG1TOoVmYMpIDPnswf+F6sl6d5elw5qHwX3GwtR23OpSuFre2IvhGZp
	 tP//wPjZpoOUW/28xcK/kHcX6yQ8EC6pFD6NfIljXNDHl5qrRGWWd8DxQjx0xMXIRwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408233;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rgfxun2Qp3iuRz13yFVgrN+8700CX63E0+H3JIhASQM=;
	b=Yvl++tzcq+VcbcmSMgCQgMwiEY/+rsfr5xCkKqvlsd3u8Vfg+s+qppxzjRruejU2g4xQ
	 s+1ZXscZcxUkMlE3JJW7tK9HjTMvMtDxTx4GVs8bUPf70mgqEchX92yF2hkyltxfx7tjN
	 Z5L5exqQjqIuueDZJGJDG7wLcIaYNaO2jgNzZBiGN5ItCK0U9hTt1ul5VgSof9tN+OFEQ
	 P22J7YhYxs/T7w1fQHNjziWgQZ/IiWnucq8lpY0/7VqO3gZI3oPNLRHZyHSgdL6tfSwNQ
	 ONNvqzzTn7Knx6ygFg3kPyjbNd8/3C33NXahabKzN4oR/RE1cCILpzf8tbgXCObVijA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n2rj0KVD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="QZT/2W1b";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE715606A691
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 08:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE715606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n2rj0KVD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QZT/2W1b
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG5rFWA105779
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 08:03:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=rgfxun2Qp3i
	uRz13yFVgrN+8700CX63E0+H3JIhASQM=; b=n2rj0KVDacTYuBmIKVv+xHFzxI3
	CSx8cVhBkLC2RD/+Mf0LG8W0TO1ssz+Kud/uwOBL3JXDqU5OlhqJ6ueB5FhR2PzJ
	djoLngZC7pBEbjYGadO/VhQxYkaZ2UuYpUejP7YQ1SZiQXessvZjcFwl8376Fvt8
	NJjKDExaSx8bH+G5U3nwau6YA1bCLKVHN4EGecVWmgAVzu4EDj/7Xc/MnHFxA/Tp
	W4ZyI5S0CNXRov+i2k/1UvByUDSxLJrBVtK6WStjNSQljayJGmyx5nEyVkvWCAlF
	s50mnnN1pL6Q/VFenO5pwk3qnVCM/KLG0z9hb32nYaFkK0VaRqnchKS8NLw==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1rgsb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 08:03:51 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a17e2694ffso327925241.0
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 00:03:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408231; x=1798013031; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rgfxun2Qp3iuRz13yFVgrN+8700CX63E0+H3JIhASQM=;
        b=QZT/2W1bX5eyHYiJEQ7SOLQv+zwCTPS6AJCLz3S4qAK2Rj7KfzwajRnHWCakDKhKgE
         XtMwmAzl/Vo3UvaL2700Ba8VaH5plTb+fSB45Wo7aggg0mF899FM+tLf/kPyg8tK/yUi
         qDh/P0Amrs2+m7H52k03w5u+pzK4+3/m+daKqiM+lf84VluGIk4dWIKCNG3PQcYL5vwS
         TC3kG7UNiOo0vgOkqYeEB+aJpYA2oWc0kCCnGnhAnYqPgZEFq8A88oeMz6Ccwe8K4VPC
         WrTLJkWXYTWhJ9ZCZZjwqyZwQz1rIX/1Gzo3DW+wB75zf0UN+fb81EUuYQSkLDT4bgeN
         ggnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408231; x=1798013031;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rgfxun2Qp3iuRz13yFVgrN+8700CX63E0+H3JIhASQM=;
        b=XvMPOnLzRxrwii3o2beecN9dXNiQDq2JpsLxxzsI8/nocsgW9YrlKSdJUHB1Tnzz2r
         0hyoAClvCMpzUHNChaT2H2Rdj5uafLqTa6Y32KwbgbsxQSCs+wGmYuXnKtRDeltooGoH
         dhC4S7JAPErIj8U1AR9V4jc74EqQIScmyx6sGHvf5vgJbfLpG+jYyKf77mHB+Aua8NpX
         hEPIak1FJclTtpc4aMPsdr9r4sJrWTfmRunCSd9idPDrxaZOFIPSkAKbC8WAn563syfC
         tk8AXJZtplK+ssYBqcUl8KUsr0jYGRKVzl6IV0a4TcZxel1f48zg9P+E6ZxnsK0p1VxN
         DKfQ==
X-Forwarded-Encrypted: i=1; AL+hErEQp9YftZw+zDHseOz8wBU+ug0v2LbsK5oTjXuNmiVtRO7dmvaA/MsuYEGdTL+t6CMmuu91nHJy+5w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXPqAeHSJ9FHncQkIKUtWTzhnOXRHavoaByp9xcZE1MA+uY/lV
	weIGFM62dFysqY/pI9Nhjh93+dgtWd8hGjE6HXY3GMP5N54EBZSkKAmB/qIrUdXoSPHM7nrBKC5
	WwBqPmMsmUAXEl5R1mel24XZRmno82TpQNzhFvVvwFXN2iNbCOfCtq3a1X90Qz4E=
X-Gm-Gg: AZFdTZeaaOxjGiDiq6F7XPTFuU/qvxZV9lQLyqIAqXCR4L8PgFwPios38JYbdwTWHkL
	NkVO3mKq1pxB1aSBLztbS0Cpx7re58F8f20OXOo3jrsXOhV0wc8sAweIQsDWeai32iEjwzard2c
	ed0+MYfaGW/gMBroEFRLmO1moi/LOK4qbGEvpv1oYKlVhnT1T19Y0660lv4M16Iz7wlWs4iKld0
	S2oJrXQz2g0+Vp3vZN5ftk5tggxUL43dmWvR5/+gZB+icV9r8iukx8O7dz0eyQaePH1O+Wl1TKM
	iIfoL3+bYP1dpmuUhKwSEdVf/GO4dQ4lzljfy5Nk4EREzeFr2zwrvAJJtzWJLrXJIU9TBpEz1e3
	k6sCqBMzhSP9j6FfH4KR4FjtKi794NBXSxY7QDuk2jj88wswkTx6P+qAEasZLFUovZimT3y9iw4
	o=
X-Received: by 2002:a05:6102:8098:b0:7db:28b7:b059 with SMTP id ada2fe7eead31-7dbd22f27ddmr284099137.10.1797408231137;
        Wed, 16 Dec 2026 00:03:51 -0800 (PST)
X-Received: by 2002:a05:6102:8098:b0:7db:28b7:b059 with SMTP id ada2fe7eead31-7dbd22f27ddmr284077137.10.1797408230663;
        Wed, 16 Dec 2026 00:03:50 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:03:49 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v6 05/25] ASoC: dt-bindings: qcom,wsa8840: allow one sound DAI cell
Date: Wed, 16 Dec 2026 08:03:03 +0000
Message-ID: <20261216080323.19893-6-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX5lBUjQ9VeYp2
 Atg2ktVQ3QjtgousrfBR7xaYPh8owjvi10Xof6rBdXlY0XYsFNZSHF0z7AUIsZb5aHaXn44jfu1
 afbRd54LetoaEqI9DpCFkDMTTb+zZ6KQ0EhHTxp81NiLkIBYytBW8KCqe8AHZ2Dgodcp7yMrRYt
 ec1cMv1mf24TSzPSNQifPkPDGn4l4mxi2xIo6mkXicixzjgvjt9qtUoKITkQOm50M6Oh7mXBvpO
 jaD1hwwMLtMdUxwb0FYqpzmQwaAh5hG5HoGatrrJei4LUpeIc2f1CdhLg1WY//VrHmKVznpYTje
 KeaTfq5G7speEjIhVgfmaxFXZrzKIKH5RK7m3f9+HlMOt7Dy9EVcXtX2Z85pyFGkPrdIA1ec+xQ
 W7szGcW6x6+0cInXhEarLdl2eykf3giG7uiIPTQV1KMp6CUv/pKTkT6Dwyz+GBgrT8FTAQSsEu+
 UoF2Wb9Y2L20DYfw9oQ==
X-Proofpoint-ORIG-GUID: pa0QtiZQba2MH5CmmNDbEY5REyP5G8vk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX75D4AAp++M2W
 umUbvyURHDgiKitkBX0O+L+Up8YhCaW6bnrA9hilFsTSOsPU2G2M9fkfnPw8exHULHweYWY6ji7
 KJAMkf5cspxkZa+kJZ406nLU793a8YM=
X-Proofpoint-GUID: pa0QtiZQba2MH5CmmNDbEY5REyP5G8vk
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b2245e7 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=kSI3p4Jxhxt2vPjtXf4A:9 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The codec now has a VI sense capture DAI next to the playback DAI, so
boards which wire up speaker protection need to address them separately.
Allow '#sound-dai-cells' to be 1 for those, keeping 0 valid for the
boards which only use playback.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml b/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
index 866c5e780fb0..42ae6d60a874 100644
--- a/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
@@ -41,7 +41,10 @@ properties:
     maxItems: 6
 
   '#sound-dai-cells':
-    const: 0
+    enum: [0, 1]
+    description:
+      Must be 1 on boards which use the VI sense capture DAI, so that the
+      playback and capture DAIs can be addressed separately.
 
   vdd-1p8-supply: true
   vdd-io-supply: true
-- 
2.53.0

