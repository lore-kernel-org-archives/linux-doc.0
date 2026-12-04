Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383901;
	b=gTjRSlrreGnH1emT0F+ebR8At+xqLfRHt2Ggxcmn5K7HeAEz5rf0hulDa2YxgeT4a5BC
	 vQIHwCrx+GsD+b/02QAIL+3VvaJhkZP9ZBVSen4TuHz2MewyplVZL16AN8RwLQKonAHTt
	 yI4dZaWnkj1/3ShDePiTk3rMsp+MlT6pH7BSYyiMz8aKL5/LCdVc5jEZsrIR8rvveNk90
	 KANUmh7oVkfm7mA4NcBj83UP+Zac0xYH4n7Tbs5lPLZCtuo/8Q5XrhGAzz11CyHpM7vcI
	 nGVd2fT0kBiOOiBdW0Y2SRLTp9IfoMtC8/nz//jE0cAovcJaWE/sIlsi060WocG/Fkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383901;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
	b=jrl65ze9Du7dfjHDYl+40xBaeJitQ+7gadhE1W8P0brIkhLo6qEJZ4oFyNeNTFmW/gbD
	 mKX8u9F0xC/10JQ7RE/Vjez4E5w/T7ra1ln3a9TLZKKz4UYMJ/bBuyI5jPE+J3j87M2g5
	 WrIqu+6Z98sey2pLLNnS1E/bcsxBdIBikUsjmkKpK3wUFLokvs9xMOJq7kgMoC+82Bz0M
	 ZcnIN4JIn8Iv1mjZX6Ko9zZBA9/E5Cc+YuZjmzAf+k3PT0tsPmeoevY/O0ZszViRGji5E
	 lP6C12SL408KpJOGsyqw8oPtjxf6eUX1071a1qhhA1phbPBdfHccKqq1GArLTykb/Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nu0GKkrG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EGjAJOun;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B12860A3816
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 11:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B12860A3816
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nu0GKkrG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EGjAJOun
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BI48r3556954
	for <linux-doc@vger.kernel.org>; Fri, 4 Dec 2026 11:31:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=1jczA2gdxIl
	RxOZA64AsqdOa6OkN4wEosPPHptQyeyg=; b=Nu0GKkrGg1l7NzbI2RjRJ1HPhUn
	E875yHzOzkBuwyb9smTKUZ4P75yJkAxoH7kMpPWdgnQuIMyYeOsyaifzKE383bG2
	Jhq9E/4OdQRrewwbg4tBf+EXxr0595IVFMN9eZiVupBj/ZFMhFagldDAMctdDjTn
	s3xjBLjxf+J+0SsV/2w6PRwhY1jVnRyYD2D23b4rhT47ESphlm82Lt8LSo++zKts
	LszysNVCBwrCgHteD64gcb5FEwfiyN/erP/OoQXu221Kkz/hytG8Jy9/9GSg5aun
	onelrMx6qMj+/bUxdfKqwPnpasLDSdvpDDZre5wvmVfqEweLuahfJ33mI3g==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7s14cr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 11:31:40 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f5844e383so129111885a.1
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 03:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383900; x=1796988700; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
        b=EGjAJOunob0KG1w798phHEztGqGOaDjOqPwBPKqFguEKBVH3RPXypBV7d/inEthERV
         /GbQFrKxHbQi/wnVUBLoUTs4q+Q66pSJwhDIzVmCCcAXBk4frtNQL5iidGVJzpGawfyP
         XFwWfJxMVgvZLcElJLthXXaR+cOtn8tFXOswq/maztMXWvw6v+YeBS0kXD1QL3DCeEK1
         PCYINlFGgxFGq3TNGgAkH6UUEP+xfTA6InDviBFs6ePmQqkx7gETBZbjKijL9zg3Steh
         8nB5WUgsIGB0h4meqnahBOxWeAu6bSSaYX7T6mXgD5IWSUt0r4gdNklUUeBfddf2oFGT
         u0dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383900; x=1796988700;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
        b=Va2E+FgJAcBAmwWu2GEMzmacosVFqw9kFVRIAwVf/q/guYlRw3C0hY/7RCVHVFrAyE
         VAfTrrkB/UNo3juJ5UI1Wla7buEnRR/EvX7j0RjOS+Sd5El4N/fTw55eS3M9WhRBHSSM
         cL40vML45v75NGQIoPaifwudlVsLWmABa+tLDkI5rm3lxo+5wmPOwwlb+HPzB6Y0ENBl
         FfrjMIUprJL7YCEuyr/ZOFLIRKzJVBb1x+8bRyozeN1TuGRho2GnKid3g1mANL0t0ga5
         TXQ5B3n1nVHMjr9ik2/9kvANuqDOUxCWskG93AJI+5Bzs3pb1Xcd6B3QVaWzXWyBjbCI
         cU6Q==
X-Forwarded-Encrypted: i=1; AL+hErGre7NDcNRZc6SC8MeILrP/Ppqxtak/iJGPEfBJeu9R0tnjrbbv4rKkQx+uP/oD58lTPaDKc7b3z58=@vger.kernel.org
X-Gm-Message-State: APuU4Z/aWSc2RHy+d/GSU1MQzdatKP2GU1KviBL6AFqV+EyNubmJDWU1
	gL4gxfLGQ2LSJuEy8nLB1MtOt6+zsRmC4DQQEGwA7cPOli1sY0bTlaCJ+77oJVSVpmfMX68+FkE
	+3klNpiTePT75S2DN10qIn6map4T6G6WGPOj7FhjzOTnVQBuUuzgPOlPR9RXHgNw=
X-Gm-Gg: AZFdTZfGBnCo6xxAQVC419iTAxRh4h39dMl2lo25fHeIXe6oxkWAkzF5wI90VR5xidO
	cPUUK8ZvdbW43u45ADLCn1+es0lmEyo0x7CwY0ZG+3+OKHkqZO7Amujm8RB2WCCQXKxo0ZaJ9LH
	3JTLxY65Ku1nsjbbrlkMrjCNyn/WOUiTfAorPHSqlCMj07iL37E1I/EsV5jQUraZOws0eCmD907
	lDOgtNtl6SqP5kbHwy4YT8aogJ/ky5SeYWlYdljr67jez0wkPxdlCqLbEchfMgAdg602lL1hYGx
	jlPjm9YUvR18KpOqooiY4R9w1NNppy1sS+Fl/OF5vqC/4u9y3CBs5l25u4BZqZU5D10/ZTbN+fc
	0T8FdmU1cwJVzsy2zyngl28lkuIMwgFIKHTbTIS2uzdllHKWDAjdE20s8JZHl3D8v
X-Received: by 2002:a05:620a:454a:b0:949:710e:2cdb with SMTP id af79cd13be357-94a82e05a38mr224973485a.69.1796383899445;
        Fri, 04 Dec 2026 03:31:39 -0800 (PST)
X-Received: by 2002:a05:620a:454a:b0:949:710e:2cdb with SMTP id af79cd13be357-94a82e05a38mr224969385a.69.1796383898986;
        Fri, 04 Dec 2026 03:31:38 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:38 -0800 (PST)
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
Subject: [PATCH v5 11/24] ASoC: qcom: q6apm-dai: add S32_LE format support
Date: Fri,  4 Dec 2026 11:30:47 +0000
Message-ID: <20261204113101.1141644-12-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX4Z5vuXoNZ5mn
 JFMKRYWE/+t1xhrgEnH+AGwkbBJo5glJ7w/ugcqHuaMBXdiXOFvhMghMa+QMGIcFyDW51zDG++1
 xDKyfLZ/E0eMOqfmqFZjUMO8tb1FgNujyMsev5mMNRbZ8PXa5do1VHDXchgcYKWcaFgrUMsTlT0
 2M4Xp+EilCt6vl0FBiYbyogAT51USXAkQC0Un2XtZUY+fEt5Y82urxMnGywii4KcIBSoA/SXisK
 9W3aFRtDofbJhuJZ8bYDz9QbEsym8P3t/fW1MYV1WYr6oSNSERDgrTyHBYXJcYLu1D8O2kCOWkS
 NX+sP2Kri5RmHZMfkvQYsOS+sxcY55BvsYA1Iw+inn63kR/Oy2sIovN/Z3DqqhnJIBYuRkSx380
 PnLqrCQA3BnTf0DgfnwRWw3ORg/axkzRYcgWwxErnqTFM30AJFDrEsDfsbhvz5AoqKYzcPfzNNm
 zxYqKm3MOpE0lgpgk8g==
X-Proofpoint-ORIG-GUID: 0bvB-zI7AYIg9AtCE0FgTDTqXzNkCcrQ
X-Proofpoint-GUID: 0bvB-zI7AYIg9AtCE0FgTDTqXzNkCcrQ
X-Authority-Analysis: v=2.4 cv=AOKPfg2Y c=1 sm=1 tr=0 ts=6b12a49c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=0GeEMZVGUYcv1euD6hYA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXyogc9gG2f13X
 ShqHUCQJEJ5E1u1+WxZFagO+cGxfLMNfOuFzTZ24GgVg0+ZtsO8KjRa29tBMj1svjzqouDPmz/Z
 4aYEepzFlnHGOCCJbyAgSFrm5z9QImk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 malwarescore=0 phishscore=0 bulkscore=0
 suspectscore=0 priorityscore=1501 spamscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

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

