Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129318;
	b=UU3tuhTFfjiG8Pknna5SFCSceZuiFxXtwcZjg2F5m+mSCM/2dieDzBjXyhsLZKZng/Wr
	 sRdb5MElWBs5pneaCsOib8LY+7z2u2qHdKCC/L7iqXQPezjcGdBwqc80gWWxLjA09e2Xr
	 dZjVbdhcp/tgf/jzI7U909vFMpeGnM1TuUjH1+XmM+8k2wzOSZ6+afkq/22C4aDW+VQzP
	 881f2ZNgIukkSFa4tb8sYmZmXQBiGsKQDIV/iD6GeR1thvnVFZWDX1hqm5wIqhDu4vRN2
	 MELYrso0Y8ZTQEJ0B92V2X6MagJRWT+yRQCHah1IF8i1YVSXM32Rw/CWD42uk9fUdTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129318;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=F+L21FTarZ4H2hYqr5kYcDkq6L8oSj+Gr70Hhv90lJ8=;
	b=jOFj3VoBEHvYbFXQIGQW81CaJpDq6beeqtlmie3bbb5T0q0lGE1VvZXnPa9UZ1NZm+pE
	 Bsgnx/m6kX7c3HJgc5eImBdNqAoZ8Aq4guY01px9pICdi4L2AtWSBAzdYZk+5RwWCHcm9
	 RxFfDVH2tfJ0nV4qBEy12+EBrCmmOkWrMdp1qMMRAKeYI4xwVe1RSJk1/7N/+e2wZQo3S
	 K5dnwy8yPySBU7evmxDgBT0TxXqSgyYLSHr8ngrqUfm+shCcz5i3O5mwuouVP9phO2Kwk
	 ZcaenDZQXZouSGwQEhkUVeVf7pHG45rgc27KMCODQ6xIObEM8HICWfzWzovNUMHSQYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="h6JEY/3b";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BfgLexnB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 409F7606CB9A
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 12:48:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 409F7606CB9A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h6JEY/3b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BfgLexnB
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQQOk2313415
	for <linux-doc@vger.kernel.org>; Tue, 1 Dec 2026 12:48:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=F+L21FTarZ4
	H2hYqr5kYcDkq6L8oSj+Gr70Hhv90lJ8=; b=h6JEY/3buUS44Ngdgw5VSCSb4Ao
	oEB6TOSXPAcnd+xRirXzv19PK7wajkvjFcn89R5CVDkWNiLQmWfwc/XA7FNktDs4
	ig5xknN/5/ZQGlD0iaxoV3dhlHOxkmmJfWKgOMiZhu22ulE7WfXG3MUx/aF8eWNi
	uybdp/oI8ZDxxPNe3izZ1knmysHfITTMgIKdTGafnFneMg8b/8ruUDHHtUTUtuaf
	GNi40OXAdFf2CodbAaMYX1u5CFACGdwrx8hx1pHxPHfZd7+SIc4ZB1MpyotpcYEF
	V1GkFzIwgnw+KogBePuAJxEzy5UNuUuVXE1ZCrzcj1zHjj6oyojkOlN02Iw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb62c93-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 12:48:37 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a37bdbae0so377586185a.0
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 04:48:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129316; x=1796734116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F+L21FTarZ4H2hYqr5kYcDkq6L8oSj+Gr70Hhv90lJ8=;
        b=BfgLexnBdPMr1hmi5pKakBDhs9FTK2gyO9YyOBmE2CNy1zFq1xEdEANnLBf8ZlA13c
         tqOc+BmKZsb7VPFrEJ/zEVe1X068iih5Cbg7Q/AReDeuVdozm1JzA36inNd927add4cy
         whbYL2JBujyMnCEWCbT+39a+AZeVOvkWgERNvzX28Oi7xRd8pkBFRM9UZd8EM9Q0NQFT
         fCZNk7zrf0gGITHDvJon6xroBB08Ov8eH03BbYP8ou3Icu2kYDsfvQz/cw6mqjagW2cK
         d/k6cZgYLHoS6yQ8MTwwh4bIG2oGftWanH/ub/rrp3gG7B3fSbkz1jU75ToklOAp3gsA
         QEVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129316; x=1796734116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F+L21FTarZ4H2hYqr5kYcDkq6L8oSj+Gr70Hhv90lJ8=;
        b=EBGwEfKiXt9xfbEwxP4dpjBG6gMsEDhhTv2YxvTb7qO2bqXrI4MWGnlgzU1V573q11
         Avk9mRrXTT3YEpjBlheHvx+2dwdCyh5GeCa1MdhSXgDyAHvX1sxsgRGNSHhzocWHy7Cd
         64wRKhbJecuSvVm5TJkNSbP09ST0yzWMcSoHRlpRhT0KnNfkA33a6Z87OEdC+3rPsRU1
         hvzy/BfbTtpZm2KkppQQXFCviiHqNGhf0V+SHHJcnsgP95SoUcKYKrMfsnelwW7ULMVX
         qDpfLtgN8eab4+cyI4sqP8cnhNdkVZ4LNWCdlc+C1Uhbrl25OD0Eay5jiGLfe4b6TV4/
         JqtQ==
X-Forwarded-Encrypted: i=1; AL+hErFTQDeYZG6ZHHXmbKr6c3tYrQi4O9lWWE94JWg873GKT/iawK5kSpseSxK3dtVMAZYyPyoZg/xuPa0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9yhN2n4HZPAO6ozHeBq9bv0YNUlCSKM3AAfUUnc1MpdwhKRw9Z
	+EVivVsnP9g/Y3Q1SotM0AMw4iDrfKhTTQgm2pxXeeVaD3HwK+nfsLTzkpGzS/3kvY+BtLHtqM5
	fwvjVM5dj+oJFhE1PP0MzZzJvDnyCT79nalJAncSuZbTsx+8f2gb2uP+1wWusA7U=
X-Gm-Gg: AZFdTZdTP2lSwViIYk3ORYe7uwX0zltf9bT5IJWWeBfZDNErlEXt/3rMHKul7ISeTFv
	UoahQNBM4VKf9s4jaxLrEr0sr5e0gz5CuW5ryab53vyndZmvuElrVkKATwMcOrK+9i8q+Om/aDl
	9zBo1E2X0yTLEGugskDVt+Jp6pnWTTn32cec6hiF/dOyYDQprq9/XR17crOIeKpmLcRDZk9OOkx
	j7oKA8RfusdTA7CeMQEEpiI5CoQE58HUka07yrA/IDbXCaP2BfkyM0JQ93XeZhxjzTXYki1mRo1
	SEmM51EhW0cvK4/xMscl1RIcSRX0UwTFDqpZl8CRJ7tw9ynhWSKp40ebHsJc0j5kD3gCvZK6Bt+
	Vmsg4k0EqRJ+bTt/dq2z4i6FDpkNS/t3Tb/oXD6A2XCQLiyVfXuXRkxb9aLwScSvY
X-Received: by 2002:a05:620a:bc7:b0:93e:c12c:4402 with SMTP id af79cd13be357-949bac8ad54mr7223443185a.79.1796129316453;
        Tue, 01 Dec 2026 04:48:36 -0800 (PST)
X-Received: by 2002:a05:620a:bc7:b0:93e:c12c:4402 with SMTP id af79cd13be357-949bac8ad54mr7223435285a.79.1796129315810;
        Tue, 01 Dec 2026 04:48:35 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:35 -0800 (PST)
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
Subject: [PATCH v4 20/24] ASoC: qcom: x1e80100: carry WSA VI feedback on the WSA Playback BE link
Date: Tue,  1 Dec 2026 12:47:49 +0000
Message-ID: <20261201124753.196748-21-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXymKsgmArVlXQ
 z+40odZo4QRkdKVqruxsMWT/8E7hYN+7y89NU7ZmyTLJu6+Z5g3qTHI2r/BZ0ISZlb5yd7DvYuN
 FwUD4+seaaWd5Vj5qXL7jJfAZdFUDEc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX4MVrvHkrcVK8
 rZ9IbYfki95vli/Bn4wEE5Gp/dEIKi/E3btzl6CbvXRF1ZpUPhhG1wE/8490+KC2ZOUQYOH/aYb
 aFiu9xFnZhDaTWEL0zT+0k06wDRKSeQJBXTYoKGizFvT49DiHQ9FD50EWL2ip2oSz87tiy9IrRQ
 h3gqNZVuumlcUAwHcxDt3rSagQ1qLhYkKawKAiaBAD7b02S/vhquHTWKLCzVE8KJx5QOy7iahj+
 VeTI94v2mWCc8YykZ+UM5eapDwHtCMFVP1B0nX/KpubquYLyKFdnM7pLGMB/TiCPbGaG5BocEpS
 Pg8n3p4L6xS25GfZwvhe0mC+5x3ZB67HoehMVbWYlA33qew5pVaGD9wEX9bmC9isy/D57jv+bZ5
 iS440Dq9Ql+PBK2gGvhCq+O5BDkkC8e1n6vcax6UsQl2JD+bN0UL6JtMi8SLP3XZ7+3ucT6cJEz
 5BajFbCtUOW9ht+bfRw==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0ec225 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=XkUP1P5AsvUOVAuvPJUA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: Janyreevf1pGfEhkzf47JgdC-inTCSZF
X-Proofpoint-GUID: Janyreevf1pGfEhkzf47JgdC-inTCSZF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

Speaker protection needs the WSA V/I sense capture running whenever the
speakers play.

Set multi_direction_codecs on the WSA Playback link so it can carry the
VI codec DAIs, with a params fixup for their 8 kHz, 32-bit format. The
core's capture stream events for such links power the VI widgets.
Nothing changes until the DT adds the VI DAIs to the link.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/x1e80100.c | 50 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/sound/soc/qcom/x1e80100.c b/sound/soc/qcom/x1e80100.c
index c927672eaede..3262fa39ceb9 100644
--- a/sound/soc/qcom/x1e80100.c
+++ b/sound/soc/qcom/x1e80100.c
@@ -6,6 +6,7 @@
 #include <linux/platform_device.h>
 #include <linux/soundwire/sdw.h>
 #include <sound/pcm.h>
+#include <sound/pcm_params.h>
 #include <sound/jack.h>
 #include <sound/soc.h>
 #include <sound/soc-dapm.h>
@@ -85,6 +86,28 @@ static void x1e80100_snd_exit(struct snd_soc_pcm_runtime *rtd)
 	data->jack_setup = false;
 }
 
+/* VI codec DAIs on the WSA playback link run at 8 kHz, 2 ch, S32_LE */
+static int x1e80100_wsa_vi_params_fixup(struct snd_soc_pcm_runtime *rtd,
+					struct snd_pcm_hw_params *params,
+					int stream)
+{
+	struct snd_interval *rate =
+		hw_param_interval(params, SNDRV_PCM_HW_PARAM_RATE);
+	struct snd_interval *channels =
+		hw_param_interval(params, SNDRV_PCM_HW_PARAM_CHANNELS);
+	struct snd_mask *fmt =
+		hw_param_mask(params, SNDRV_PCM_HW_PARAM_FORMAT);
+
+	if (stream != SNDRV_PCM_STREAM_CAPTURE)
+		return 0;
+
+	rate->min = rate->max = 8000;
+	channels->min = channels->max = 2;
+	snd_mask_none(fmt);
+	snd_mask_set_format(fmt, SNDRV_PCM_FORMAT_S32_LE);
+	return 0;
+}
+
 static int x1e80100_be_hw_params_fixup(struct snd_soc_pcm_runtime *rtd,
 				     struct snd_pcm_hw_params *params)
 {
@@ -181,6 +204,20 @@ static const struct snd_soc_ops x1e80100_be_ops = {
 	.prepare = x1e80100_snd_prepare,
 };
 
+/* True if any codec DAI on this link has a capture stream (i.e. VI feedback). */
+static bool x1e80100_link_has_vi_codec(struct snd_soc_dai_link *link)
+{
+	int i;
+
+	for (i = 0; i < link->num_codecs; i++) {
+		const char *name = link->codecs[i].dai_name;
+
+		if (name && !strcmp(name, "VI"))
+			return true;
+	}
+	return false;
+}
+
 static void x1e80100_add_be_ops(struct snd_soc_card *card)
 {
 	struct snd_soc_dai_link *link;
@@ -193,6 +230,19 @@ static void x1e80100_add_be_ops(struct snd_soc_card *card)
 			link->be_hw_params_fixup = x1e80100_be_hw_params_fixup;
 			link->ops = &x1e80100_be_ops;
 		}
+
+		/*
+		 * The WSA playback link also carries the VI codec DAIs when
+		 * the DT wires them in. Only advertise multi_direction_codecs
+		 * then, so stock setups without VI feedback do not pay the
+		 * extra TX startup/prepare path.
+		 */
+		if (link->id == WSA_CODEC_DMA_RX_0 &&
+		    x1e80100_link_has_vi_codec(link)) {
+			link->multi_direction_codecs = 1;
+			link->multi_direction_params_fixup =
+				x1e80100_wsa_vi_params_fixup;
+		}
 	}
 }
 
-- 
2.53.0

