Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129312;
	b=ElbcmX2i4O+fObR2x8kYwNX9VGw+MXTSDREMoZ9QKbvvS0jJm+cBAIO+PkYpOjQK5Psy
	 Jl5EUJeXLgI3qdb6I+dE8UnzLvcMTqdw134Uo+DpmaxWgCILi2IMXB8h1Yy50zEPSt77K
	 rdnrrgH2pgv/z/3tuh0kgv1K/zxp6EpEnxZmOBUNDP09B1NidQn+tXQe4byG5sbmhJU6p
	 iYKQOrAOhO1B95Rht3JpHIKhP23HCkymtC325QC5UetkQqDVdGgM9ZtPC//ho3VVbHep2
	 45uttHqRzCGvhqYC5Krx2v/3m1TL2C1kvw/7rg5FcnY5dhs9HYVw9pmmT97Ql+mPgTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129312;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QwUOiNs7yLeHGaqrTVWxGp4yINu76FhTSOHEzS1iazs=;
	b=JryzPR1dg40z/RyBnkZQnU3SyNx8SzVoxIwV6vn73QGUWnK45cgSv8MtM8+Xzwic+bsx
	 eQtf8Hf5cM13OIm5F+bJEUfVZk78ZVXtIDvT8VKpaiiscdLRWIwyVGif3VgTezF8GGnMV
	 JYg36lwVfCCP87uIfk5pLclEejRtaOH5+ddj7j3WK4rOlDicbeJf2YM20KV4gltYbxbKw
	 OVavD4EXZ/c6nRCN3Y30yiyQ9AeGlzdKMSLWvN/Scz1gecUhG4KPl7vTIQJFb8ibs4vjP
	 72G7kTKUBfWjyj2nFEjlMMTnPOEd9PIB9k3+j33xSlER3lgnP++JhfavJw4KWBoVQHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EGJcqro5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iZCcUDfE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 241F660A6F7F
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 12:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 241F660A6F7F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EGJcqro5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iZCcUDfE
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQ7YF1722707
	for <linux-doc@vger.kernel.org>; Tue, 1 Dec 2026 12:48:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=QwUOiNs7yLe
	HGaqrTVWxGp4yINu76FhTSOHEzS1iazs=; b=EGJcqro5iFZm0LXv7sD0WNqbm8O
	omg5YRxknNSRvbqJoy3nV8pWx9UmGt8/0qYSBe/WWclkLC3SZkHxffMqJaaVHl7G
	9M7bqHfdWVbj8tfnG3nZxwS3ihi87WEgB5Wi2gsXbvKlhHe+C1DFM4cDIT7LpMhO
	ve0NkQq5v59HdQetN3hHyITI/gKF59uLtjevXjozd8hFWqMujOwsUOHQ1rmnxFoq
	AA4DhLCnyQ1nfhJuu1DHKQLOE1uHSPCtawjwNN42Fu5jqzF+0zjk2bRfXQF1Txtz
	qkHYfcX36n9DE3GN7HUiKrEJalcfTfYvKNFzqt3eX3TmjgNiQnCTKx8xFtQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadhfqx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 12:48:31 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92135a58c91so151881796d6.1
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 04:48:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129310; x=1796734110; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QwUOiNs7yLeHGaqrTVWxGp4yINu76FhTSOHEzS1iazs=;
        b=iZCcUDfE6W43t5iib0EsqwH3tCYdRTRO7zYEUZYdXufVq39AK0jrRkVL6eF9Bf7ZLq
         FjTue2G/+ClU9WIpHtdYgesvweH031vWipZI48fBjHlYu+T7Nhk0EuLb8bqH3qHVMJSe
         crvVgyCEqNFFM7k6fmdnQi4JPw9dnNB148s2oUFx16Fm7c0T5R5WwSeoJuvJ3ylrqgr6
         TJXOOymUdwIt9SAcACIHs9R0OdsOhcJnYH38LhLy1kjwSNFmO5/moOvVKkfL0gbhAp/n
         OaXdhIslRe5+v4LjgpJSUm0kLTegbE7EC0bkb24etprySlHzeuUeAI8q/IrcNOZuLUMS
         tNtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129310; x=1796734110;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QwUOiNs7yLeHGaqrTVWxGp4yINu76FhTSOHEzS1iazs=;
        b=j1P9DNYGk958pNGapHO8y47ji7vuzZcISWfFdRlLuD5PML2QQ04UNKg6LrgfWK7f6v
         z3a1SS63FrfWIthLNj4ygVbpyt9jm2iDdii61St3QVc1cFY688L/5Ujb4Gk/sC5omJpX
         rzxlCpDmokuBkC6NjBvyhDDQA0r8XPS8acvsbC/Q8oahM8fIEs5sgkz32znUil1TmVLp
         Wj4SSKgdGsDbbpsTRaVtCQqwqEfWCFdL2AKbaghRPnH6uy+l/g2ofTTeCNCZ5Qlh3w1L
         wC4d33zXXgj1TpKI27uBAbJYnPJu7mUqcagzYh0Dt4sO8o9drv7Zbpebj5HMvT4xVJcF
         PMpg==
X-Forwarded-Encrypted: i=1; AL+hErHBV+u6zyE0uvO+9m52k0K8vlCcHjsNgHlX21M5xpkEXWbXvZrI70LHZU94Q5ISIQRQMmbaUyn1kX0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+rnIlBtavx325Z6yuPRTPjVkG/07RCkGJP1L9YBHSDQGAezGs
	EbiwnTRTEDdDZqyYZb/VIrYFJC7ENa3mv7s7G4f/eEOrxFhzt3mZIiUPo+Gwvow4AV6pkiiUVRB
	8BzXHmM4Mj+wLx/BrGDr6r2OSTVnc9SPWqxzd4JWQSwincljRZHW6wfiYE3Pq24c=
X-Gm-Gg: AZFdTZdehjl1/hp1nyP+AX8AKjfu2o4HhLtSB9QLvSeUINbReJTTeAnSlYosS54afCy
	LCxz9GCJgvOXlENmdHHiPHcTVCADoZXdcwwobaUol1rB8T6pwoW2oUC6n6apZaSOBSK7YxIqJS2
	6zwkkaHXBL5VCbBXejOLzjCGzHgwsulapry0KAAn24OfHV48eAg4Hm9jItHVEx8CICclKIO2UtC
	sIeKszktVtEhAZoxbFWZHuTNJAmppr6wcLQ2qj8BIuymNDr0hNMdTuoCs2sj2KLoq5O4HtSwHP0
	hw6kMRGaRl//uL7f1dXcAwsKMTu635/bgFjh5Tw7/1EvWp6NZPRgPBtI4zC6sD+E0LbP2s/Jz14
	vXoVopxvsgyRfNIGYEFLHA0LablG7+6c8yskDenr1ymewJ/Ts3i/H7Tbmttbm7t0L
X-Received: by 2002:a05:620a:649a:b0:949:752d:31e6 with SMTP id af79cd13be357-949bac8557bmr6092025985a.79.1796129310309;
        Tue, 01 Dec 2026 04:48:30 -0800 (PST)
X-Received: by 2002:a05:620a:649a:b0:949:752d:31e6 with SMTP id af79cd13be357-949bac8557bmr6092021385a.79.1796129309826;
        Tue, 01 Dec 2026 04:48:29 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:29 -0800 (PST)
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
Subject: [PATCH v4 16/24] ASoC: qcom: audioreach: add speaker protection mixer controls
Date: Tue,  1 Dec 2026 12:47:45 +0000
Message-ID: <20261201124753.196748-17-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-GUID: MbiVbHAXcTglp0wpvP2hcefLH0_vfHur
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX2d+TSuNNUtue
 LRd0lntRcfhJBfbEmfR42c7WG4zwHZOgIj10yQvmKy5muyP3Vtu5N9AqOnI2+R3BfgvMXeO6ADd
 b+erMZYBpGQDGo7DsBLJlfEQFJQ9DNrQyDoq5bFZgHmiRbWn0xsUp/KKD2GiTpCj1Q1vWp2T7hD
 WZNAFS1iV3QVFkLwqj2LH/Ar/R1JweumcFh/iQsopWTrhJtRfWA2TvYiWY3O3izOLH/u+/nQpCK
 EtDn2uNvfGTtlsY2cRRczISECtp4qLH1JgmnqlJMdualprvK4lQOt0XauvCLKhnEVrPz+tnM89y
 iUYgO7EvfEjEhoPSzMf0mcPcZ0IPZ52JQ7KFG3siLHg5cAeqjB7t0sbvcWqAeoSGiJEixbVA9L6
 Ifp8gd+nHYBFM5HDjk1NUUhWfwaTfC8C5AOqpxjn+KrP3n1GwbHQjTl/AMLxR+hZkEfl6XrUeKR
 /XHwoNzo5W3bXbF6DSg==
X-Proofpoint-ORIG-GUID: MbiVbHAXcTglp0wpvP2hcefLH0_vfHur
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX0m4jmnBfFLni
 tC1DGrJwxVF3HTSJPn7JUQfMlbGN74li+ZoZ/TjWtP5vpWMZ8U2fpjnmxy54629HvLKNvwwajrq
 JHaRW8YcrEqbemjd0cUtHIMkiOEJvkE=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0ec21f cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=z7hZsS5TAAAA:8 a=U_FWf4IRJOzsE_kR7ycA:9 a=pJ04lnu7RYOZP9TFuWaZ:22
 a=Qe1wxHrAD-1Q-kOd8w1m:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

Add topology mixer controls for the operation mode and the per-speaker
R0/T0 pairs, so userspace can run a calibration and restore its result.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 include/uapi/sound/snd_ar_tokens.h |  2 +
 sound/soc/qcom/qdsp6/topology.c    | 75 ++++++++++++++++++++++++++++++
 2 files changed, 77 insertions(+)

diff --git a/include/uapi/sound/snd_ar_tokens.h b/include/uapi/sound/snd_ar_tokens.h
index 7ab8e11ca5c2..db62dc7f9c8a 100644
--- a/include/uapi/sound/snd_ar_tokens.h
+++ b/include/uapi/sound/snd_ar_tokens.h
@@ -57,6 +57,8 @@ enum ar_event_types {
  */
 #define SND_SOC_AR_TPLG_FE_BE_GRAPH_CTL_MIX	256
 #define SND_SOC_AR_TPLG_VOL_CTL			257
+#define SND_SOC_AR_TPLG_SP_OP_MODE_CTL		258
+#define SND_SOC_AR_TPLG_SP_R0T0_CTL		259
 
 /*
  * %AR_TKN_U32_SUB_GRAPH_INSTANCE_ID:		Sub Graph Instance Id
diff --git a/sound/soc/qcom/qdsp6/topology.c b/sound/soc/qcom/qdsp6/topology.c
index 5dd7f2c51d5c..f9a3e9cf4119 100644
--- a/sound/soc/qcom/qdsp6/topology.c
+++ b/sound/soc/qcom/qdsp6/topology.c
@@ -1465,6 +1465,68 @@ static int audioreach_put_vol_ctrl_audio_mixer(struct snd_kcontrol *kcontrol,
 	return 1;
 }
 
+static int audioreach_get_sp_op_mode(struct snd_kcontrol *kcontrol,
+				     struct snd_ctl_elem_value *ucontrol)
+{
+	ucontrol->value.enumerated.item[0] = audioreach_get_sp_operation_mode();
+
+	return 0;
+}
+
+/*
+ * "Speaker Protection Operation Mode" is read-only status. Enter
+ * Calibration via the "Speaker Protection Calibrate" trigger instead,
+ * so a stale alsactl state file cannot flip the DSP into Calibration
+ * and nothing can leave the system stuck there.
+ */
+static int audioreach_put_sp_op_mode(struct snd_kcontrol *kcontrol,
+				     struct snd_ctl_elem_value *ucontrol)
+{
+	return -EACCES;
+}
+
+/* One R0/T0 pair per speaker, written as a whole set */
+#define AR_SP_R0T0_CTL_COUNT	(MAX_SP_VI_SPEAKERS * 2)
+
+static int audioreach_info_sp_r0t0(struct snd_kcontrol *kcontrol,
+				   struct snd_ctl_elem_info *uinfo)
+{
+	uinfo->type = SNDRV_CTL_ELEM_TYPE_INTEGER;
+	uinfo->count = AR_SP_R0T0_CTL_COUNT;
+	uinfo->value.integer.min = S32_MIN;
+	uinfo->value.integer.max = S32_MAX;
+
+	return 0;
+}
+
+static int audioreach_get_sp_r0t0(struct snd_kcontrol *kcontrol,
+				  struct snd_ctl_elem_value *ucontrol)
+{
+	audioreach_get_sp_vi_r0t0(ucontrol->value.integer.value,
+				  AR_SP_R0T0_CTL_COUNT);
+
+	return 0;
+}
+
+static int audioreach_put_sp_r0t0(struct snd_kcontrol *kcontrol,
+				  struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_soc_component *scomp = snd_kcontrol_chip(kcontrol);
+	long cur[AR_SP_R0T0_CTL_COUNT];
+	int ret;
+
+	audioreach_get_sp_vi_r0t0(cur, AR_SP_R0T0_CTL_COUNT);
+	if (!memcmp(cur, ucontrol->value.integer.value, sizeof(cur)))
+		return 0;
+
+	ret = audioreach_set_sp_vi_r0t0(scomp->dev, ucontrol->value.integer.value,
+					AR_SP_R0T0_CTL_COUNT);
+	if (ret < 0)
+		return ret;
+
+	return 1;
+}
+
 static int audioreach_control_load_mix(struct snd_soc_component *scomp,
 				       struct snd_ar_control *scontrol,
 				       struct snd_kcontrol_new *kc,
@@ -1505,6 +1567,7 @@ static int audioreach_control_load(struct snd_soc_component *scomp, int index,
 {
 	struct snd_ar_control *scontrol;
 	struct soc_mixer_control *sm;
+	struct soc_enum *se;
 	struct snd_soc_dobj *dobj;
 	int ret = 0;
 
@@ -1524,6 +1587,14 @@ static int audioreach_control_load(struct snd_soc_component *scomp, int index,
 		sm = (struct soc_mixer_control *)kc->private_value;
 		dobj = &sm->dobj;
 		break;
+	case SND_SOC_AR_TPLG_SP_R0T0_CTL:
+		sm = (struct soc_mixer_control *)kc->private_value;
+		dobj = &sm->dobj;
+		break;
+	case SND_SOC_AR_TPLG_SP_OP_MODE_CTL:
+		se = (struct soc_enum *)kc->private_value;
+		dobj = &se->dobj;
+		break;
 	default:
 		dev_warn(scomp->dev, "control type not supported %d:%d:%d\n",
 			 hdr->ops.get, hdr->ops.put, hdr->ops.info);
@@ -1550,6 +1621,10 @@ static const struct snd_soc_tplg_kcontrol_ops audioreach_io_ops[] = {
 		audioreach_put_audio_mixer, snd_soc_info_volsw},
 	{SND_SOC_AR_TPLG_VOL_CTL, audioreach_get_vol_ctrl_audio_mixer,
 		audioreach_put_vol_ctrl_audio_mixer, snd_soc_info_volsw},
+	{SND_SOC_AR_TPLG_SP_OP_MODE_CTL, audioreach_get_sp_op_mode,
+		audioreach_put_sp_op_mode, snd_soc_info_enum_double},
+	{SND_SOC_AR_TPLG_SP_R0T0_CTL, audioreach_get_sp_r0t0,
+		audioreach_put_sp_r0t0, audioreach_info_sp_r0t0},
 };
 
 static const struct snd_soc_tplg_ops audioreach_tplg_ops = {
-- 
2.53.0

