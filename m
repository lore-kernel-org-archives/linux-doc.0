Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129304;
	b=vveGp5IGJrJa4Vpg2EuT3kvFPbVnP7FcrhTwsNK+tvpzKjR4la9QMvUlk3togx6/acFm
	 XfWGy84clema1eTTkFUe4NjL3oP3lbWvWsvo+z1cz5wvTZ3u3fgSWCK5TwGubm9Ie6aOo
	 3rnc35ILPuPIy2l6X50aPBRy8/AUBbqx66nPHNgn/IexBv3Nvlj0qHJMeDNZxy4e7Cec3
	 LL0yXhEdMFKVtumpGM2/p0NiVkRF8fgGtwYI4K0mqLHIQk/5+jd45+pzGSuKxSWwZFHRR
	 wOvwotO1PMCvxHoRghD2bv6pB1Zxl6OGZwIgoP8U7MO7NHo/lZWOsKJZFjbWWGIpzMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129304;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
	b=SiuYy07Coh9ZIa92SLSiypeyhx6O9y1Fhnp6PzyCYCUuulrkwCDjoZzIWHpRG93L/kfI
	 kpb6wpwJc3ojWjhDFzTruuR1sfpNdT4scngMWm0GMCnZF+1/YL7AOXRrmyDnqwN2ITvMP
	 smnSnqrJONg+T56ZCUmbA+5i1HgW9qdYSS41ywtzdoHmNgid3+ycLa17NJsHnj9QCW3v5
	 RznkXZNKisqPoDNHafQa+pSbFhR6qCkiI3Iu3pSrWOs81dEJNabisAK4wHm6FZ4M/8rJQ
	 3RFPKS5JdBeJRWb2MW+4+ovwj6ZNP/qzeC+6zrn43PvB7G6FsMUP4IpMJOyAyTYKkng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f48Gyphl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hzP07qmE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8755060A383E
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 12:48:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8755060A383E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f48Gyphl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hzP07qmE
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQ8733856905
	for <linux-doc@vger.kernel.org>; Tue, 1 Dec 2026 12:48:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=1jczA2gdxIl
	RxOZA64AsqdOa6OkN4wEosPPHptQyeyg=; b=f48GyphlVleb4YDhUgijwaWYIiG
	fHzEZAcFoqzaARIwoNyVW/vOKl1K74LYrdAeQQyPW4ajXoSx1F1I2B5PCV5rfdrJ
	7RWFxq50wD0yzmX4kxo8KhKRXz8vKbszmRvgn7CMC0DHU49Nt9LbjzJ7igWkEWth
	tniLdiIYKJYpz+pwkULR4233nmImH2rj0+D2eYDSwM1rZlPjSVq5DiMmNxPotjpC
	tYktYkZQnWT9Dq1xZZrwSvYrp3JCOtAhTEUJELLnxvP7rolMS93R9ZII9g9wdy1y
	aNY9mPwC0GBmrIauEmIenwIFTc+d/pqswnEedbrbX4e2iQlpOdurHvrx3uw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng14jb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 12:48:23 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949b0d322fcso293760085a.2
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 04:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129303; x=1796734103; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
        b=hzP07qmEA4hSJ5cKBmHYdanvyBYzjU+7qlGO/Zn8QJtB2JZ/2idumaSfiS7NTUUqQ0
         k2GPCaNPCYHu7yHtl2D3RE8JBjetrJ493LYYuV6ysNsSLcfmjH7k9NcMbvQisPh6CDre
         mqU4/KnBoB42N8MgcNOV5rHJr8nJgI5o9SO7SODgSoDm4jnWA26U7TopxvTeZCfGBA9m
         IEMgAxv+nSpgfWgIsCmQVW/TzQ335qlXFXHsn7MjEpToND29QcP4Uvk/Nh9qkh+/JveM
         m/BWZr+HoWNUXhIDcdRpQGgqDsGCcTjoIzvFOPDNkKoKOAmV2DeM32/0qBkrvWY/PMeW
         jZLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129303; x=1796734103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
        b=TyhIWGbEN7Dqpgjeyew1QuvWkO5q0mF5CRkBn43aZBd85Eb5IRgs2xNHQqegaFcAZO
         mQZLRET0nTvsMf9XhAPyWjgu/To7cLbKC9OuebY5oXzYmz9bGPT5HsYtXTXKjYf4Gz3e
         G9MJ/uBIYl4QiVBOD/UBS7EabCJlcodtrLtSLQh0ssDlZz+q+F3pTNv0xy9r+Dc6lemj
         zX/W1pHcLmwNUDFiFPWTakH9kMGvofMQeIYAFcNJccoDdNDbduu2Dm9PAWh9fecEly/N
         laZ9HQTAog1gwaCdVE7ioEqJ0GitKujxSa+dT7WwusB4523mfLD/15YUlhO1gH9i9VwP
         6nHg==
X-Forwarded-Encrypted: i=1; AL+hErGOppxwEYKifonDBDebTJUP0XaoedEDfMqmreSI4n5+/diYZGkwstWPZ2ymd7gOAxo0zwubZIxjiD8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vxc/VHMUYaQcU4qfo2LI8giN0qZScbFLJSt7m3C0tgtbDmJGf
	4sdy7BcitE+mb4YgJcCPBDLxEHcALC5Bj4nbTVOG5lIKPwD454pudTtXp2JnxU5C0Xn5BonzjM7
	CWiZRkv0lFgXJzqOnxva6aeDOrUrcZX+99ZJzyt4BCKxwYD32M/6LqsUWl6t+Auk=
X-Gm-Gg: AZFdTZc2+cbx7ylt1EdzweMAjseSpq2ryNYOMAxk8fN2C0u/9jZPleaQIJ8ikscCTqk
	jQiZZxDBkAZvBMke7Q3EzlMTQEcHhMX+UHFl/TF5vwnMY3EivaENnqGrrU7AHqMhB9INt2yDfY2
	hu254giXe4mcTt6RKvBmWWeZkHl9INN+YXMLsMBCUYAJzlCC4rc4Jc2YMXzCF6pNHJe0mxpLBdz
	SdTZQynoUd9K5wX545quX9mSbbn/lD+65oXkuqHbgpFnUcQtMI8+AyZeMYucqrWPALKfTkxdDnm
	Ml2FiiQG+IQgVZ54f88RGlRh3jlE5kisH9Jpf93hV7l2BBnHs1hn8aCunrwOFZmrIeVWLauGk52
	YA8WbUz4kc/38rArG8Js8+MLYNU96kVaE6Y5VzeF5eph33h2VwrN+m4gPBJjsK0c4
X-Received: by 2002:a05:620a:1713:b0:948:e2fc:177a with SMTP id af79cd13be357-949baa0d7a2mr6674979085a.60.1796129302770;
        Tue, 01 Dec 2026 04:48:22 -0800 (PST)
X-Received: by 2002:a05:620a:1713:b0:948:e2fc:177a with SMTP id af79cd13be357-949baa0d7a2mr6674974285a.60.1796129302318;
        Tue, 01 Dec 2026 04:48:22 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:21 -0800 (PST)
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
        Shuah Khan <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v4 11/24] ASoC: qcom: q6apm-dai: add S32_LE format support
Date: Tue,  1 Dec 2026 12:47:40 +0000
Message-ID: <20261201124753.196748-12-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: A2SRCZtZ0s__kkwcQB_ZOHVH43zPi3xX
X-Proofpoint-GUID: A2SRCZtZ0s__kkwcQB_ZOHVH43zPi3xX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX2W/7+eHZjJB1
 K5I6u4HwlBNyziUGM4x8lTnpuun677BAEWCSGZiSRnLdf8eSUe+txiz0enLdCYCjebzOTIomZ2l
 g8BRO9VkJ4Hc2Mx59205UesVsI4B30Q1LdAsktrmmMbWmRl3rYX1daGjYh25xFQKLzTxhv5gabe
 MixgkW+9LUZq9s0L/FDlnORPJkKbhARFzQwqMZ++x8CpsoYl3bVodJg/91dTnFo0Z3K+Rq3NokK
 WLp0tn2d2orsTQCyUAmt02QIW6nF86PHA/ejseKSGTWqAU5YR8QlUG4jv0GqVPGeU3Toe33NnQk
 ReSir08aCjFSDcFia5ScFrE14+Tq3f06aSPUAdb1h00aNxpuj739ru27uJPAw2q9AvqB3sSRV3j
 EgypUdIwNzCb/bpJ1ptOv5sZ5IoOORWGoRZeDuCHNHszQQ7OSDuZ7BRiu4Ga0sXYKEDaoz2G0XT
 08IbzDQc3t6FniXvnVA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX/IwJFxVmaOtQ
 aUcWysz4n533jZYnahpOQC08jI6qP82PNwKTJRulBjakBOE14hHIG0V7NG2Qob3v1VKL2NBL/6n
 yNmXXUSQGINDY7VkUfeQMT0XiFFeWEw=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0ec217 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=0GeEMZVGUYcv1euD6hYA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The speaker protection VI capture carries one 32-bit V/I word per
speaker. Add S32_LE to the q6apm-dai formats so it is not converted.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/q6apm-dai.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6apm-dai.c b/sound/soc/qcom/qdsp6/q6apm-dai.c
index 3d667d7c612e..f7ac0b455b2d 100644
--- a/sound/soc/qcom/qdsp6/q6apm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6apm-dai.c
@@ -205,7 +205,8 @@ static const struct snd_pcm_hardware q6apm_dai_hardware_capture = {
 				 SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME |
 				 SNDRV_PCM_INFO_NO_REWINDS | SNDRV_PCM_INFO_SYNC_APPLPTR |
 				 SNDRV_PCM_INFO_BATCH),
-	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE),
+	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
+				 SNDRV_PCM_FMTBIT_S32_LE),
 	.rates =                SNDRV_PCM_RATE_8000_48000,
 	.rate_min =             8000,
 	.rate_max =             48000,
@@ -225,7 +226,8 @@ static const struct snd_pcm_hardware q6apm_dai_hardware_playback = {
 				 SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME |
 				 SNDRV_PCM_INFO_NO_REWINDS | SNDRV_PCM_INFO_SYNC_APPLPTR |
 				 SNDRV_PCM_INFO_BATCH),
-	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE),
+	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
+				 SNDRV_PCM_FMTBIT_S32_LE),
 	.rates =                SNDRV_PCM_RATE_8000_192000,
 	.rate_min =             8000,
 	.rate_max =             192000,
@@ -784,6 +786,9 @@ static int q6apm_dai_hw_params(struct snd_soc_component *component,
 	case SNDRV_PCM_FORMAT_S24_LE:
 		prtd->bits_per_sample = 24;
 		break;
+	case SNDRV_PCM_FORMAT_S32_LE:
+		prtd->bits_per_sample = 32;
+		break;
 	default:
 		return -EINVAL;
 	}
-- 
2.53.0

