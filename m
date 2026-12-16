Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408253;
	b=jhxQPTLxN40ElwLvLX61j5igthJlvwnQIZU1ebH3e1hOEciSavEs2xTPZdbzr/GH3roY
	 THm/veOdIXHeGxzWJcLd22MzmE0GSt2RR7YIW0ieaHyKYN6L5yFtwL8VUjIJFT7K8HvMQ
	 HgVoLf7fYTW5SNVxv7dm5ELSwX+YWnKMwe6qnEM5wThLrP7A36NFQ/GphY8i/cfOgYdPi
	 +8SXOgajT8QBr/Fr0Ip7Th22YA8psEHdLKzUwOoOHq6qANtmd7uOKL07NiX5ywiwv6JMX
	 v6g2bPF9U0N1nt5wZslDf44K3S0skBrixbKrSKltrDKBwjorB+kcH2am8eCx0skSvxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408253;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bRkTMard21b7b4oTakBYy2OS/YBSOeHvihe4l4dyqUE=;
	b=hxKOwutQjxjpzLmJFSL6paFMwduWHJQvHT0r3VQQ8USM/j4VNZ2AERqejtljTcTR1Fkg
	 z2XApZdycaqw+50bd6ybjfYv7XG3zaj25tmpybsmiChYHw66v2KcibO6zLPuPy7nYa2m1
	 c+W65kvxpa7tszSf0h8l8c9/O9n4YddrRJ7o5319Ft9pcGm8JQTq4n/mGRQJDM1x52gvP
	 i6vPoYzwMNVetU8gAbAmfbKMmkFIkytSXmqyngLhk1ngEWw7Hrug4W9PUs+sVMKxXxklJ
	 spD0NBSuHFAvYwz1NR3uWbNC3G7knLiMlTCd9Q40PUdYwu8KSFR0UVItYRTi2cOMvTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Sce9ULv/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LwtPH6FO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA44060A2617
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 08:04:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA44060A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sce9ULv/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LwtPH6FO
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7t3L12956258
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 08:04:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=bRkTMard21b
	7b4oTakBYy2OS/YBSOeHvihe4l4dyqUE=; b=Sce9ULv/vOS1Ot5tZx+G+RI4Q9C
	pjpDf6xsWHVnv6xkGdnRbvbGnMEx1fbygDFeaKZsMpNq2mb5sRsDj38us86Q69HB
	vG5Eq5r2aQkHdQ0VcbLhuS2paU1gblCxKZRQl5FCcoZrO2plClYx4yFzCauCzq1V
	cYKjRcJdc54LeZN0+5DYlLm4ZA3wNHWQd613ifG2O7bESueMOUeA9yPJaGo3DyCA
	imD2GGSddKT5+yWzmt5r7iPhOUdbkBui9rLcis1HiGBbN2nHHQ96tnuy6G2IBdDk
	3/MpM/j9vVOOqAl96xY4ib6y7Jdw5Ec/BPTerNdb/CDFsHb3AOOttNTH5Ig==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs1bw1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 08:04:11 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc48fbca26so235258137.3
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 00:04:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408251; x=1798013051; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bRkTMard21b7b4oTakBYy2OS/YBSOeHvihe4l4dyqUE=;
        b=LwtPH6FOijswDCKtBwKscesIaMWE94if5og7FZ58bDpiudW8tvoXJtWI63p4Pa+b4y
         wQlqnCoUkxNDw8dQ0NXlyZ5J0fCnQ6tUlxtFzECdHJuOlYUcGi0OUdB4gi2zJPZOsI2+
         3mlMlc1Fz2jmP5yg5gbnwhAPImXpznEKdNfoC5yYU7N2M1uLaDA5MIqjk4Kzd80kEEEu
         p0IeMiq0V622F6zFX/LmbjVx0Uq14MQpxGFYdUSo+MJok0k4ymHzPkDUeyKGeYYdjjO3
         it+RCRxZnl47WYMKOGkx9yxZ9EdMJPq7ZkpxqNsjH6iNTZqR88+xE4zH4GpmK97hbB/M
         lJqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408251; x=1798013051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bRkTMard21b7b4oTakBYy2OS/YBSOeHvihe4l4dyqUE=;
        b=wYiUFYA67yBlwn1dWjRXqYHRX1jaHkkRO3M0k2I9iaSJD1vY4QcH7B5uBVleiW1z+C
         H+jVfCCclLy139m9wqYDPG0A1NwmB9I6D4+ET1akYt2W4ipzTjC1x5LOSdYqArSVFF0C
         RhjH5/nqnXVpXGu8RoEDTtuhupoXYlkavQAWs+GBvOBgXkRDNGQ/GGg+SVam9ypSvwSr
         1uizdTJ5Spdr1Xv1kXfYb/9pFzx1lU3Db6xOydTrKBoEEYn7OJsL2rkybQMwZ2H+Z5+7
         p7m97ZtZVQkuaGtOCeRar3aE9WKVwOeyJ6m/fx7VMSqncKfUhC4DR+chGvPiO/wFqTp1
         qzjA==
X-Forwarded-Encrypted: i=1; AL+hErHL1Q76zJ7VQQSiiFdAo8Gf7La3l8CmuaAqmZJY7T9KMJUE38fCf0KsjfykFLUF+19PM+jLcFlPlm0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxa5Xp1Hep5+GGR0x2fgJ+wlSNFRs4dhov1p2VqsntpJaBAUEo
	MCtvoz2mN9vk12rK2pp0sHvWO9z4wpZJP2hj5hdXc3lf7+VyfsPYRfztenFtmCISbMH/s4jiKXU
	zB85ydM+HCQ5rULPfSCWcAZ+F9yARL9qsJRtuh4WRRTnqSXNAFYzoTHLcottOwZc=
X-Gm-Gg: AZFdTZe+g+H+ScrQBadjop98/efxBb3Sa0+spuMFR914FLUkd0yqY6yhMTLaOqJ5RFX
	JvZaXhrEwwc1MI7epf5Ee2Oqar1/bRS+GF9MCyYQjWgI2sdP/bSZXUGzvhzEia1YyjXaJHo/iQc
	8WqSLjQG+xLSFsjc9x+RYolHVc19gngkybZqylvjGwZBCgr7PpNnm1ogVjmHP1W16uFObLCm2aQ
	JVHHzlQitbWAuUWJIEOXhnH3+LppsKywqIr46HSlxZVEY4V6MbJ6gpQBFXr1UMs+Z+rbpyfd+xk
	uq9ExrvGV2/P3meC5S7K/pL/YvYjU1M0GcQshFi+IAM3ST2tPPzSBcjI0kTuQxtHi6nMgU7hwdU
	VIJuniRv7M9HUmLYfUfzQKy1gduuPYz/J/C1JTgfbG3RM3CflFItdM/gsvOKbA52R2W/8c1qpP5
	Q=
X-Received: by 2002:a05:6102:2c0f:b0:7db:75dc:714c with SMTP id ada2fe7eead31-7dbd25a3607mr426477137.23.1797408250913;
        Wed, 16 Dec 2026 00:04:10 -0800 (PST)
X-Received: by 2002:a05:6102:2c0f:b0:7db:75dc:714c with SMTP id ada2fe7eead31-7dbd25a3607mr426466137.23.1797408250502;
        Wed, 16 Dec 2026 00:04:10 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:09 -0800 (PST)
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
Subject: [PATCH v6 18/25] ASoC: qcom: audioreach: pin SPEAKER_PROTECTION_VI media format
Date: Wed, 16 Dec 2026 08:03:16 +0000
Message-ID: <20261216080323.19893-19-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b2245fb cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=2Irll14qWxTS2nb0BqIA:9 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: cprlupYlHvZNwjBi8E8N40IV6d_VNLOq
X-Proofpoint-GUID: cprlupYlHvZNwjBi8E8N40IV6d_VNLOq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX6n3xxtf+zF6N
 5TMckNQj44p9VCV+tj8X2Ro1Hg6OSJX2kqLIoqfRjxq51AfGHjrVF7RFDU99/hvVqQ1ghyfmYQO
 29FdHU2DbYihaAqqPDP8WEuYs9X+ssY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX1HytMDWmCPSV
 PUxoI4dkYA4F/DgWiqsouaRLdnPydU3cZ1lcB0xPB1Ttlinz1SxQIj9TuYyHBO4+iGHcbtIwVsa
 4QwbOlJBVSPr8qflQWsJT/cfumR3AH8sMVT+Ikdc59PoeTkj2EvBvPLYqXV+Is6F5I+i2NNqpSF
 UYiekztoU0fq5xJU60sN3PCDHJZRRrRcC4LF7nIwlOhLkuF/SdeFMQDQBHuoZOlycfcJROgU6tW
 jZMjt80hJ+TCHYnjSdVKsxb0w21WB5+WEw+jw4xY7kZFtnK4YfXe2uubVjxiCZeDOThPwh53EVS
 T44IHs6+eGhRsh0FQ3f0CVqkh3MUUNBxU9osTSLx22lBFzoTcPvfWHRPJCfnmuN1HYng5TOQYX7
 Wa+0PzMFaevZ349yRoimOMOUyvlYC7G+JMMVL7zDEsa0Rhk/AFL9Nic7pbkQ058s+tE++ijsxGk
 7I/2NuHpRHbfl/NggAg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

With multi_direction_codecs the speaker protection VI subgraph is
opened with the playback stream's parameters, but the VI module and its
codec DMA source always run at 8 kHz and 32 bits.

Use those for the VI module and the codec DMA source in its subgraph,
and keep the channel count, which follows the number of speakers.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 19cbb6098fe3..ce6e807079af 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -2162,12 +2162,41 @@ static int audioreach_speaker_protection_vi_static_cfg(struct q6apm_graph *graph
 	return audioreach_speaker_protection_send_static_cfg(graph, module, "VI");
 }
 
+static bool audioreach_sg_contains_sp_vi(const struct audioreach_sub_graph *sg)
+{
+	const struct audioreach_container *c;
+	const struct audioreach_module *m;
+
+	if (!sg)
+		return false;
+
+	list_for_each_entry(c, &sg->container_list, node)
+		list_for_each_entry(m, &c->modules_list, node)
+			if (m->module_id == MODULE_ID_SPEAKER_PROTECTION_VI)
+				return true;
+
+	return false;
+}
+
 int audioreach_set_media_format(struct q6apm_graph *graph,
 				const struct audioreach_module *module,
 				const struct audioreach_module_config *cfg)
 {
+	struct audioreach_module_config sp_vi_cfg;
 	int rc;
 
+	/* The VI module and its codec DMA source always run at 8 kHz, S32_LE */
+	if (module->module_id == MODULE_ID_SPEAKER_PROTECTION_VI ||
+	    (module->module_id == MODULE_ID_CODEC_DMA_SOURCE &&
+	     audioreach_sg_contains_sp_vi(module->container ?
+					  module->container->sub_graph : NULL))) {
+		sp_vi_cfg = *cfg;
+		sp_vi_cfg.sample_rate = 8000;
+		sp_vi_cfg.bit_width = 32;
+		sp_vi_cfg.bits_per_sample = 32;
+		cfg = &sp_vi_cfg;
+	}
+
 	switch (module->module_id) {
 	case MODULE_ID_DATA_LOGGING:
 		rc = audioreach_module_enable(graph, module, true);
-- 
2.53.0

