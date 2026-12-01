Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129293;
	b=X//0RYDSZfciqbnZlo1Ja6W/Se+Wx217vQz2CHqIuqBpztYgx90mcpPx8h1Shdz4ZRSS
	 ovjFWLnLGO7ZQnFnHRo63IZdkL+3UzhD7q345cEXQ4pNKxtRsGN8PVvEKRlSM55NPcLsO
	 ElfDwCO9eAHqQEcYKzK70J037GACQkdqnU/Byax4fWXnEo6lY3iM+Ode7KuTwwM39vQEE
	 Va/2hoW9q5JpMZ4CIEPOgWMoOWfnxHNmx2ewxpshYPk29Wb39dlVWvU2t0EnAV5lhFNrl
	 VmAmuo+AJt3O277+94GZjg7l2ETyuus7QiDlLMu4lvvM5GZnDM5/Lr9vqwMFr//3kEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129293;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
	b=psKXKlGzy9fPUW8sWyi7InDRzL7Dsmk5FUf8NdR9MqxLQ0/hlpfPbYbcBUkpKkhMhgYW
	 jXbA4wUS4TbMPVwiw3hbU/uQ0jNvi9cfroqWCck8GgEQt3cW6metMapQH/xYUfQAmjbkI
	 DVmgqxsjdtuOc/rjvRLhi1lP0jpLcWFRB41vDtl7QBzKejbuiWcDcIJJDBmC0K/TIXx9s
	 yenOzdKI/CZORhFkAzRaNTaykpFQE+02sI/llqLB/+AZ5sOat/7qylOlzvTY/NOcQdjpw
	 kGNBEtP5panGHa4xhPGh1AqyKoOwLfQic0aIvnkS5E02p4HSxOM0vL+QEZ0QWDeATNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="VZ1/pRQJ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hLsPiF3p;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D25E606A6AE
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 12:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D25E606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VZ1/pRQJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hLsPiF3p
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQPur2313349
	for <linux-doc@vger.kernel.org>; Tue, 1 Dec 2026 12:48:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=HIb9xlJIhjI
	9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=; b=VZ1/pRQJjyApxuir+vzsaAoVRBh
	dTqgUDEL855WeWwUjkT1UjP5ANWFOO0odHD+wE+u7rCJiqKBqgUBLa/Lwima7Itr
	JYryY/LSDdTh6PWF14uyTywOg/IL6doJRqE1zyGIVX53LdKEsRxpKA6wtFKxt+5i
	nzuXl/FN3+gx2hTcn3OnvudL2Ry23/M+ixC1sO6fr9ShSWTfeM380l0MTfQE3XK+
	2cqUPNdRppRy6sVzSItxoNSZbMbT9Ay8F3CqA0gsUdMzW88t5GHMADKtcbpKrC9D
	VHqVJbleSOHWMqTIaOFeoXhJbj53845jBBeGSOoFBzLOEkKHiS/q9Zm2ASw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb62c3v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 12:48:11 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-934963b2bc0so2007499985a.3
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 04:48:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129291; x=1796734091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
        b=hLsPiF3py3wL9cqoiP1H+SRL81IHpYA0Qr42nh9B2eMRA/Dcg2PlaVA6lQ55AO1w7G
         tc/GyCjGyv72QYFTfeAYmsVHIoKTwxwrmQWapnmPJDXJueZ93GI4rWzGJggveTA9jLOL
         Qls5YbzqdeUvZY8O6wgz0mFsgeLbB+tNqFGVs2PcKWOg7sCfvumnh2yu9Y0Enf0WCzmU
         8XgS+vGmx7GuLt4C1VW5zTfu/Jujv2PrVWjnOQDgo9NRdLFGISjDt+mpusuWq/A0/HO2
         aNpWF55s4nXgtWW3y1g7aokLM8pgg7FmAOBweVo1ScIfJB9MzFIB9QnJ7cqYfkle0xaN
         BfNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129291; x=1796734091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
        b=Umx93uos4DFAC4BZttoyKUf0O3/7QhYnOsQR89VU00t2GIZm6bSEP9tuoOzXvJ9XDJ
         lg7iJcNr97+dftKGkW/KmYmoy1QxM0L5a1+U81sxs/T3QAjZJ0sioRF9HKoCdcR2UKGb
         yfIzmvzpp0yP0HYQdVlbN/BSNHWdmrfqkrwpTaO9Lo9dtpApkdA2c5+DmyF1U8++Sceh
         W+fPaNo95H2+5x3ji/DUzVlGJyvrZqX+/2kekHJqgPa+mwjTZQh7hmvY5NlBmdfsDzW1
         QiEICoHTHMlL3Yrvv58yE3ISjeObTZIkleg4/Vzz/RVVqbaZQydr67/TYJVBVF3Qxf0c
         epmw==
X-Forwarded-Encrypted: i=1; AL+hErF0aXplNI/7fRnu0jHgXwcfHUDoK5Ag0O35pDMErs77t8U1MEuup3fr63Mkjk+rCUF2U2hTqDl24p0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8T1l1oVehwCHnKGHEwdwoPyuDUr0MoozrMDrsKD4I6ZQ2iaZBj
	kjBYwNFKp5oLc2i3h+GbnVh4jGRQIvQitiXyYsqMdZJ1kin8Z94b7LdnrgiJnKuDJCBwiJKcWH7
	a9gSePL9CSmrAQ8Lq3EozRGCJnB8NzE/48MxU0cyWC+pW8EQQl9QvyJIowMtGpYU=
X-Gm-Gg: AZFdTZcj8nDRlsLphyowv6IHlelYn8Di4HVbefRyceDYhoBQRdIh8a24aHWr7+TZRdb
	DLSY5LFrxP80AYl9RtgHrksu03QoIg00x2pCZt1ZeTJBUyApGwhIV0a/XlehrZ5YiZ5m5YIbWgQ
	Ocib7tSKWuMm4Mo9mlGBDmzWVr/EY+paTVcoM1neehemLZb4v+UKnCAVkKDVYlJ77I1UdNXBz2e
	XHwQHR/oj7m4yJxqID92gNLXVMStqU85LeiGPEjTKOv1ZhtVO9xrQomWpcA98FZsRdMlplb2qps
	eLS7tgWulpnLjAPFbY6Fi6x9NP+QUEoc9HwPlrqhclupCs8uZWYzupSkPNLO+l3eOP6n/DSgnju
	LwDLdcKsiFUQcPLa/Xh/dPrk6MURm9UJvC8SCnT6xF+OBa/vUiK25cCzugI6GhHzO
X-Received: by 2002:a05:620a:7118:b0:93e:c12c:43ff with SMTP id af79cd13be357-949bac8120fmr6578145485a.76.1796129290609;
        Tue, 01 Dec 2026 04:48:10 -0800 (PST)
X-Received: by 2002:a05:620a:7118:b0:93e:c12c:43ff with SMTP id af79cd13be357-949bac8120fmr6578141385a.76.1796129290153;
        Tue, 01 Dec 2026 04:48:10 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:09 -0800 (PST)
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
Subject: [PATCH v4 03/24] ASoC: soc-dai: export snd_soc_dai_stream_valid
Date: Tue,  1 Dec 2026 12:47:32 +0000
Message-ID: <20261201124753.196748-4-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX3k1Gt4RmZWJM
 +cGWK76zPwjMHUWEN+EJo8H6JgBNrfphzZ4mkiqFhkOyGv+ehXFo31Qp2Et1eJ9nVsfntY+zHiI
 dk43ZCBMrPnvKHJnjr5xDfLu+2NYGYc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXzk+qxhk/7caf
 6wzBpU2QmEFpSYnYDnJepdMuiWry3RRID0IfIOILUyutK7IfDGgssal5gSsJZ5x26FsdoWfxHYG
 9Z6JXcXBSAhcloXUfZCsFf/r0Z3gqqE3I3MpDrnt7Fw3P2ljmVLpzHk2+rjJkPecIlrWwK50rZS
 Cb6dAzzlgKmutMVWpLrTt9L4Qlplt0kRZXlBM4ew3Yc+LXPuiUiZ3PAgQNJc7Cln7d1AgvpDTpo
 NB7RKfCgcLWZqjZxwvRYVrvmDLl4wLz24p5Iwv2BmJovWxZI8yHBSghkpCbtvHwd9YIjgSx47EU
 hOEfwGTUMP3wlO5RBkjgKn7AC3QgS54VADoTQG8guimSiyHn9eoE9xURtv22ruXYMGpAe0O0XIv
 wHvpaa3FQbltBfcriifCCYzR6rw1akHBdyIAAGS0RuZ57LMdzcv/z90gA29ZuFVauvBpuZt0Uxt
 pLUqeZ7UfYs4TeLG43w==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0ec20b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=cE0UM4t--Vybx2cbpv4A:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: CtmYQZ8KLp7Zf7OLvIIpoaDVEmPvyXOe
X-Proofpoint-GUID: CtmYQZ8KLp7Zf7OLvIIpoaDVEmPvyXOe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

Modular users outside soc-core need this helper to filter DAIs by
direction (e.g. the qcom SoundWire machine driver, which iterates
codec DAIs on a multi_direction_codecs BE link to handle each
direction's stream runtime). Export it.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/soc-dai.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/soc-dai.c b/sound/soc/soc-dai.c
index 73aea7291fa7..8224f12d0fb1 100644
--- a/sound/soc/soc-dai.c
+++ b/sound/soc/soc-dai.c
@@ -706,6 +706,7 @@ bool snd_soc_dai_stream_valid(const struct snd_soc_dai *dai, int dir)
 	/* If the codec specifies any channels at all, it supports the stream */
 	return stream->channels_min;
 }
+EXPORT_SYMBOL_GPL(snd_soc_dai_stream_valid);
 
 void snd_soc_dai_active_update(struct snd_soc_dai *dai, int stream, int action)
 {
-- 
2.53.0

