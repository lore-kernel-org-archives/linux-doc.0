Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408234;
	b=xi+CVokBxseDVT1Tx8PwAO6f4GD6v8cVSbQHFzCwhSyjC3t1lGNeS2TswiLx6BTUSSAJ
	 hckgoL7As5/DKwm1rbSv5s1L8pehKu3ulOMpdU9+ztJ//0quVhx9r51JwzfSrgbNSqcRE
	 GBKm/9+h1MFVhCoxzUUXQ+9CTbtlJ3QLtKy/ytfv2bLqYUr07Z62mY07iJX0RJZVCgbGs
	 ySD7qX4VHQOuEUfTm54rQuOMI4MZ/sZIZphfIiRFRx2A2vZHKzHTTzLZbMlljSBfAZc9V
	 E7w+fCLsTQNVSzk5ihiGmqXVCvatKwc0V1CpNis2QDxev203I4OW1OkEjlxYLaeYhGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408234;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mEdyDfpSnjiNi75pwVvixguKB8znmyWxwcul3WuSZHo=;
	b=HL9UXmKZMiNf2LwI0FOVDOGqdXGD1uURS5wXnakHU14qZXY1Z1kNXBKSJPmtLL/WnXnV
	 I/vccnEizlRPAWJLxgIVUp3iWF/uocvnvkQ29MNH/5zmYpL8tHvhpNGhBVvETMDWDYcaz
	 1J2J3drfLGuZAC1DZ9XdIs9TRxLgs/mE3eB7wugITgSFNFG4WZhP9Qcd7pUOc62W5y1Qi
	 HKZgPr1B/gJA3mn4IqUkKVI2a1vMq8dXQD8GhhGM1GOnV21cErsWxuMvz85U/LFI1dONs
	 evT2ur5RFw2K7o4dDm0XyV/0sSuCusACptJznGu2+UUOEpHpjMF4o33jtGD3z9Ee4+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lCg+iCE3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KvvgqZ5j;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28D47606A6AA
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 08:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28D47606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lCg+iCE3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KvvgqZ5j
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG2oKGi1906126
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 08:03:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=mEdyDfpSnji
	Ni75pwVvixguKB8znmyWxwcul3WuSZHo=; b=lCg+iCE3mlqHTJxxtXnIUGOhrvr
	ouJloCPzP3OAF+9YqvWNJLXGerpsVlUwfW8btcskI9QBLLRgu/eVOGT33Nxo95dK
	O9t3INDW2K0Uo+MYVPpJ0uIUvaABh9VBKIQfGM7sO5J1DdkGd+pd8ymp5L/JTbaQ
	kyqJ4SdBHZK4MRzxRP8ncSTk89+IJrXNPt1jNHztD8WwbAu55C9urzVEiVIcRd80
	0K3miDoWa2Usb2XZQs1S+DlqLwb88lVpnp9641bQAAnAcr39ks/tIH4GcVuwSqD0
	3QIAPYNqaPtPhj9kPado9Ra19XCxWlxhxp2fk8cVR77OEKxvKC1/0s/K5Qw==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbcftnbb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 08:03:53 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99076c676cbso364177241.3
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 00:03:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408233; x=1798013033; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mEdyDfpSnjiNi75pwVvixguKB8znmyWxwcul3WuSZHo=;
        b=KvvgqZ5jfY9Uz/+qlNoxTVzK7mHRv3KDqPSB/x8ehn/0US3EpWdKzHibgTZlhXPPrt
         UhgJiCu8c1R4MgsnhQnH4FgDlFfwN1x9wcRQ7hFaNICTNTHtFVA81ZDSa1ZBI5xBaS7J
         VoHJBEKifQfttG6ruGWD8uebnxRQO4m3wRhnCm9fOZaUVAJIUR/bA+8mNjZNNPJJJYGW
         FSEvWegXnTvsJudJxwNmrSUtwKPJMygOiVbvxoy/9jGCo2YNRMoldprsZq0Sl+ru9rJH
         IbC66MuTDzIrjoGxMoVJ9yVdzUIHqTm0zErpr3s5H2hESy8ip4oEoy3z1W7SPkW1s3E2
         llaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408233; x=1798013033;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mEdyDfpSnjiNi75pwVvixguKB8znmyWxwcul3WuSZHo=;
        b=InYOObZqOrHXZPWBNdIDXx/MgDYruP7vci6Wx6n1tadc0Z50S+qYGWzOM8scpqbJ0G
         +Cvh8ysRtG+cwx3qZSkOu/LGaMrt5EKyX2WJS6FkoZ+2vhyji/d1CB9klRZWbcmse8rn
         ZifbponV78QUjZJ5zNGmRG/bnkX76buZPkHAeJQAiM4478ZY9G05pCY0Vgpc8V82XO6o
         COOoTOrXqMfrn+UyB4JdcwbScPdg1J2vbj2sxEynHSreyEGsqn8cE5c9o1v+Qd+hq4UM
         v3kZehj7Go8KV8TlvggXxvwOUGWzkn8ZzhNcq+v9jIHiV1BeYz8cQGUnPCnqkafzQl0u
         jzug==
X-Forwarded-Encrypted: i=1; AL+hErHVB6EIyN6cPkxeQB8JvdTE7ZpchKhwF+UUiwg09C3mGgRLUlFQkqCBNSomjn3Px2zfjec5nNlapp4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXWrYXfuXbWlBUihB3nZd/+iZmqP5fPgSw8VzQ0pqbqXhq8TfU
	+f5f+S8dW42pFqWQ1Hm5H5ZhEktlkwFojIvq4ztzCwoZaWFLcoyoENI0zOPydVdXkMEnDtOtvCT
	xrtAJ4fKZmBbbeNhHGewXAj35c4mo2kjhWwMPXxcWpp+0tu7h9TUhdMex8iNmn88+lRoP9os=
X-Gm-Gg: AZFdTZcwv8WOz6lysDumAjZd66emGlejVBU41jJEX9mkR7CllKFG/ZV/Ju6wNkJHUTi
	bu59gfT4Xdq4K50MkDRCvdh/VaF2TtYa+EJUJy22fth5LmdlPixFbCKp6im4WqMupfl20vhyXlK
	RnQEtemgqFTQVNSwaGGbS1v/ejy4gg+YGrDuX2zO76nRMnnZmvedimNaRiu8V1jtPrnY15+MW/A
	2d+++fxUEj2rmDNQzWQXf59N+sgZ/9X61fGBILWxtreZeaORX4bRZd83ehOsokCWMToRpE+ZHPV
	sAR77oiH/3yH6nJNbr/zM5BaCEWPvctYfaQpSdgaUpJ9rupDd5aSlosc/4D/rIolRIEVSw3eD0l
	3Lxt7zxGzQDuGxEIMpzFg2JP3iz5D2Mhc7FabsCUqfSosPvioeiLpAWWJ5N90h9HctP2Nl+aduU
	M=
X-Received: by 2002:a05:6102:dd0:b0:7db:341e:8da8 with SMTP id ada2fe7eead31-7dbd25a25f5mr440436137.21.1797408232673;
        Wed, 16 Dec 2026 00:03:52 -0800 (PST)
X-Received: by 2002:a05:6102:dd0:b0:7db:341e:8da8 with SMTP id ada2fe7eead31-7dbd25a25f5mr440426137.21.1797408232104;
        Wed, 16 Dec 2026 00:03:52 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:03:51 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 06/25] ASoC: dt-bindings: qcom,wsa883x: allow one sound DAI cell
Date: Wed, 16 Dec 2026 08:03:04 +0000
Message-ID: <20261216080323.19893-7-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=C9Z8WgP+ c=1 sm=1 tr=0 ts=6b2245e9 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=OvKpkuo21zVkkKGiR0gA:9 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-GUID: 0dF9AkNd6YbVpUZTFKp70XTsA6SHfVGZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX9Qo3M3mTbw6V
 pYwuPPje8WUvvO4w0vgj6rXPrKGC2uGvDG3zhwJ4vNd+6FPayah8mcZJ0CKUUGpDwkGMDRKViJx
 WBbFMIHlPembvWNa7Q/TzX3WrYRldcPXWVZIN9cANGAEG3SwHE2M1adli94zyPHUfk1lqsZPzKB
 cSQ1PNftLp8X80rd1KVLMhr7PZVE5IQIModyYFJEwKXx7rdFbXkWwIGlUnIspHMD9kjDN0XDO5L
 D7aQipJlhkvISFXg0esyTYv0H5td5UcfZnDLIxqzeVJ3w+HNT3owzz+hpLtBuXDqCA0mOd9Dtmv
 ynfsgAQvbiVcpAEDIs0CJlpmQrH1jyYflkegNO6D+73ufaUH/smFOVlbG7VSGq35unzRzU0Hfpn
 vntudn5kKWs25PW7+EeN54uDz2uJBPBNOrUa/TZ7dB5PJzmFUHLuwiifERT7L9X6ZQa/+rhf6fY
 DX4L+liQyiIH/Wk5hIQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX2L9usVe8bk+i
 0WNUWg/Fk358j+SLbVVbPXC3FZ5iMXp1QDwyYFfJcmajAKYlXnEELq13XL8VCAGhCrNwSRQGrGP
 y4WtT0UP8EmucPfqJThYwwx8AKIxHVk=
X-Proofpoint-ORIG-GUID: 0dF9AkNd6YbVpUZTFKp70XTsA6SHfVGZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

Mirror the wsa8840 binding: boards that wire up the VI sense capture
DAI must address playback and capture separately, so permit
#sound-dai-cells = 1.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,wsa883x.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/qcom,wsa883x.yaml b/Documentation/devicetree/bindings/sound/qcom,wsa883x.yaml
index 098f1df62c8c..c60b3fc3c023 100644
--- a/Documentation/devicetree/bindings/sound/qcom,wsa883x.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,wsa883x.yaml
@@ -48,7 +48,10 @@ properties:
     const: 0
 
   '#sound-dai-cells':
-    const: 0
+    enum: [0, 1]
+    description:
+      Must be 1 on boards which use the VI sense capture DAI, so that the
+      playback and capture DAIs can be addressed separately.
 
 required:
   - compatible
-- 
2.53.0

