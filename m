Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383910;
	b=Jrbm7eKbIlYiyP8Sc0ZlN5Xaj7ipdcF4utKb+Gxv6ah8d6Z/TQVfDe2qt+ggUC23zwhU
	 PS6+B7iEMrJ64exc9+H638ilM7aXAJGGjOgulDtYB4CCMO8M0pCxTsMbQ0nOXqblgXZQg
	 CgopcVwj78LaJVs0jNTec6d8MxT9ePV6a/YQx7zo15zLaxtpIBDVqgdDkmf9+vLah6cEB
	 BjD9sKJzrDxn2+A4p+K7ZuP2uWPZzusFYYWzUx/5+bPyH2kHZzOMZLpK1O8fGXXKUPAye
	 dyAGcObN2l+uORQ6HrWEyzN2QudItvNWkhTcNBKSH4u7IXvrIqWYgtTAqqUNhHN6/eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383910;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Y40gGs9NnNb34RlNPhfUqkLfGJOoZkYw4MxaimSHgR0=;
	b=iCl+dyVE3i4UbwB5lS/EkkUgIr23jdD7xyPLMbzM1NC+mQQUnHm3f0hKU0KwRr7u0mpd
	 psoOE0+RgQEkfci6MTw2NgjzZRqoSGWl+46/ShqVzXpQV7Xp4u8gxcG+IYvHnJYdj3kwD
	 UXun8WJPdjucGPle8CJ38w8/vK8JXFjCW33/s1Zha/VHUX+Sx1qIoFRN/8kiPvLZiI/Zg
	 WTuHvwQWvi/lrvorih9ru1pTdJJAsiYSoazSngWASCLVpiQeriNj1TKTJsmUwtS4nAsfO
	 OhwZwaNtO8Im7woM+/+5pousalMwus8Yk6YoOg+5pwiOEHFoehk9DdGnU7JNuet9NWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="LyiSYpv/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KkSYNJTc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AF4460A6F61
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 11:31:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AF4460A6F61
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LyiSYpv/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KkSYNJTc
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BHvBn3128449
	for <linux-doc@vger.kernel.org>; Fri, 4 Dec 2026 11:31:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Y40gGs9NnNb
	34RlNPhfUqkLfGJOoZkYw4MxaimSHgR0=; b=LyiSYpv/fZevDIo88div6VcOfCW
	CwnxNBbNSayMxthZ1IIBzXv6TmleYT3LIuyN8v3DkvwnDIVptS78KjPYiMi1o+i6
	VDlJ/xt57AzRx3LV5cKco/dieK0NNyJizH0FWtDRet7j7w9hqm+787iCBlSpamyv
	v7FrVuO6XTOwaLRh+dV78EXZUUu1tB9o674ZZa2O3tM+So2DQHrcjvuSDXmFYcCN
	buYzwOKGYXWk0Pz5JNjTlRT0R2qTIfpjItfm0UCoxXCCcYQPCWoDbfCS5YlZJeD0
	z0Tih4uaH0voTj51ANyJ2i0cuifubYOoEsDg3MWiFu9pTyJ2yKjoVzTSI4A==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7uh378-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 11:31:49 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99e0b2d9ba4so615076241.0
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 03:31:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383908; x=1796988708; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y40gGs9NnNb34RlNPhfUqkLfGJOoZkYw4MxaimSHgR0=;
        b=KkSYNJTcR2DE2iVSiKFc8mZkDLuPWBha5uMY/x2FOHchQ/LstiaAcP0WUKT2YdT5Qr
         7VJ2qPrD5DwosabdH9Vvsib83LDFryzRy9pUz9d7wuLHilsPIXIO2UuYCMifsBfeoB4Z
         OF4IbAXl8+Dz7Oxiy/ybZ0OrZ4cdNqcIOhw67wjNV4jaquVBlLhXFoJdzgLCZelfRq1Q
         6bCLN7qAGPkrKF51344uxKfUqJ1u/M40zB0IXShbnZbtQPpLsk2VRLG0KRykh2lmW0s9
         Hzfi8AZoe2cGJqqukx/0jrxxgkVh0JkZoejSkf9CsadxHu2r8kMT1BwLiAQBPLif26bq
         khWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383908; x=1796988708;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y40gGs9NnNb34RlNPhfUqkLfGJOoZkYw4MxaimSHgR0=;
        b=jxoy57GF0ygoL3znb/M/jgvrNdoy4q0x3rX/ilDNpgaRIrg1Tsc6Q2Hk6EjiUEUXfs
         45bqFgEIPKIX+S25kqQmGO+Tywl42tMxF6HjSLy+HRQlzWHIgQaVBfLlGxXJZfKQE6BY
         AMhdiJF98cNQE4DVh2xmdTKOhGviDQ39iSobivd0z/cOfnSDmuiAMD+kyspbVwbqwFBA
         9SkYN9k0KYOD0+QSddxONd1eLXXhCyY3uBxVO7Kl5QEHGX/GeLFL0gxzzHnZ6m3LF4mZ
         xh+DY2ubux3KasmYwyp69wvCPYVwOxzhO1hPOPkCK2oub89ET6YXyiwYBco1dexwIuG/
         Qq/w==
X-Forwarded-Encrypted: i=1; AL+hErERll1shSYSpJ9+Q7NCVZ3Z2oCaK0I9PmRHzaYo24/ZTlIpPGq5frXfUHCLDGQJi+gS//iYuzwmjz0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/b1bkts+o7axKqL2txO14lQ19OwQdHNaDXU/j5WQ+SIiEl/PAJ
	REHjaLkSMR3fHy/7iK7r+A5nZ1B6i7cNGD4TwTdPBwZpyLE8QP7+byNmz3l7ZdvTSjEMSjNfWFh
	VEk4I39JQeRpJS6qMPjQzEKVoimunQxn9dXDYyqRn6TxQy93bkoHKPc/G+pl8+5w=
X-Gm-Gg: AZFdTZf8jYRl0qss0o0nTarSktvD9Av9DXgldwb6aFj+EGYFFQ2boHLTyLhTkimnFIe
	jstaEd8tW2bJIOiLdXhGcl0sWGm+eHXSGL5UYEvsbNX6IoJK8ajfZ9Bq649q0CIBOM6A/Fhj61q
	Q7f+/8UNsj9Y3LjTX3GUUTOyPqCf4Agxhn2Zq2Ilt1vhBEKw82ehaV1kSR/znV4VenTy4fMKfZg
	zchjZ4EeMbTvHW/KQ7q6YkEexxRPmFG04mCo7kCEo9yH2dCutb9R54m0Jf59BlfzSM93+5y1TBM
	gMEr9viUT7SsVwnFGjnCESt9Cb4J9TZFp8I7FgzQes0hSB+bXBKtwjOk09uEoZBjxjC0oesO7EE
	e2A/uOe4UreIjHq1hzj/yI4GQB7HShKU8R8DgAVE7OhsgJLAcDsj1nuF+5p0epiqI
X-Received: by 2002:a05:6102:2ad0:b0:7c3:9982:67d7 with SMTP id ada2fe7eead31-7daec7a551bmr1387666137.16.1796383908482;
        Fri, 04 Dec 2026 03:31:48 -0800 (PST)
X-Received: by 2002:a05:6102:2ad0:b0:7c3:9982:67d7 with SMTP id ada2fe7eead31-7daec7a551bmr1387634137.16.1796383908092;
        Fri, 04 Dec 2026 03:31:48 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:47 -0800 (PST)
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
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v5 17/24] ASoC: qcom: audioreach: pin SPEAKER_PROTECTION_VI media format
Date: Fri,  4 Dec 2026 11:30:53 +0000
Message-ID: <20261204113101.1141644-18-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: Mzja4ot3VX3AlIVqe_enu99qImLC6d4A
X-Authority-Analysis: v=2.4 cv=fo9J914f c=1 sm=1 tr=0 ts=6b12a4a5 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=2Irll14qWxTS2nb0BqIA:9 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX38RvxQmrwGjG
 /5PRUvEhjTKhGaJ0X6o8KtUw/Ymsxh5cemRh38CFlZyTz1TclR3lROEFd3BaWE8pKT4YnoxOAPN
 zxVlVZdHKLb6kPumEZXn7dIRzKUf1HjQYVZo3nWNKpK+OcJo96tU8KIP9Bioo7EffRnj5+OhBm+
 rgCnbD5rgNc9EZ652Tz5APPCu1/L5qPzUayW1H9Wkkc4jWXxBX1lBmwORNeOB/O8aUe+ktZGMfF
 7NkhmphqHzvtdj4xZ+CAqiVKOhybQXaa8GlBsJ07Q6No1Knv7nnEyrJEk+4cO8iqnnkh6SMKxnk
 m4Oui76bXmBunzJlq5w3FPJCt24/kam8EaXXs/bURIjkVf5GR97Agrwd7Uyuq+JtHjz5Ni4T5CD
 fotDTTKjwWhQ3YDFwiy0M5ArPdmYBK3iYXCMEbploqQMJpXPebCQVEHBDEEavW3Po8pB+x77RBY
 uu1z1niE0z4OutC38Eg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX3GSbgHQLBSfv
 1FK8hn+gOX9AIbdnKR7ZZ4ZQNtH4lc3d7zuGtk4xRnjQf/+KTnc3RS+ctx9dbFlg4aktHL6CiXH
 bDQQyWufmUB4WauBPIlJ6ETmis+MoE0=
X-Proofpoint-GUID: Mzja4ot3VX3AlIVqe_enu99qImLC6d4A
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 suspectscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040044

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
index fd803d6ceccd..d1f6cd2b6635 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -2064,12 +2064,41 @@ static int audioreach_speaker_protection_vi_static_cfg(struct q6apm_graph *graph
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

