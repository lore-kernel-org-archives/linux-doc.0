Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129319;
	b=3S0Z8YZLzLQJJb0qceRQcWKm2Z5i8F+7KhQGMsIo9jpMDKbGUPy1y+2q24v9iiIVBj78
	 4eK2MqrI3jODbBsa5il8hVLf3zJ6U+nU6YZHiRVSmGi+SllSR5MW1Y5mI+mHokdHjkknx
	 3FTeCUb2CuomPXy7XJDiBpTHfF/kQt/unf3PWUgz8cifxXx/MBfQys718PLNMtIufmJnJ
	 +fPjA5lB0avBC9t6xPYxEA8d0pSxVdahsEglI8HTr03kZkUXaiVaCLFPWF2lf2emNIp7u
	 JIzHIjRNDq3CNH9PhxEnCzNcIG4iMkRYgCp2gYmQzJjQ4jX6mk4zmd60aszkCiHC/oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129319;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wgX1SDVgjT+JuUO2+RmGmUy8lTeZXxevsdaO3KUTgRQ=;
	b=A5hApg4A3pbPQQTdg+RO01g2DLCVMcEvvJlly2oQVAPzpeAEAXZTFtaweXasntRWfjOw
	 4R17UB5FHIz8WRAY2VZ112yy+jkVYpZCfvCTH9cpTb1Oo8pd+gz+LZNOcNRSsIr7DSmhs
	 DESVk8zuqSmaR1ZTQpOCZYjgAHMj+G6D11mnW9V6hKmC4gc8jnEKylKdfbsoMl9UafnI6
	 SNN9RCN8Xp1ecvKoEB1n9W4TdqmZ+PzZAhdI5IX6b3iv3oEr5PHIcomTzHLFzRdYPIiyn
	 9oNhLdG+p83/GW69OrGA1lfZihmWG+T9IlNs6lBKAAXNYnct078rtWCv0hhh6nAx1MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hNvIBxTC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WKR7eJK8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F4A060A262F
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 12:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F4A060A262F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hNvIBxTC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WKR7eJK8
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQAic1722806
	for <linux-doc@vger.kernel.org>; Tue, 1 Dec 2026 12:48:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=wgX1SDVgjT+
	JuUO2+RmGmUy8lTeZXxevsdaO3KUTgRQ=; b=hNvIBxTCElJLqu0ky6U3SK2hBFZ
	6xl5FyMMtzNkoVWoeQg9+4gN4An2uF2Y/gc27sr9CjQOJ8tSMDPN5LzuAz5mQcbW
	Hqk6odZK2F0o6jbpaSzUX8zjbvQOfvmXkWk+3fWXA+0kEG6s8nbe61JYWSyhIA8N
	qyw2qWSECQ3PdSUEu3T1b5biVMGtGptCk7LlVo3vGvUiuOE4okZBvZPglzZJXbxt
	QTbbhYVuFJ1ZKKJo7YTmw+lHdWmlzMkv0kCcZlJ1Z1ni3n0dRySUFoF64VSKHTA9
	DUR2pWVxN7ehNXwu7DP2uWcAEWpiaU0F/8RJw3f+pKBn2Z/uTsp9dyvyNDw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadhfs2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 12:48:38 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a1db3cd3cso629202185a.0
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 04:48:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129318; x=1796734118; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wgX1SDVgjT+JuUO2+RmGmUy8lTeZXxevsdaO3KUTgRQ=;
        b=WKR7eJK8VnbED3aMZ3Gv2F/gmX/I4bSYaB7gjYJGmE+7lH4Ndfohs7OHSLJAm/Cigk
         W90TWzrnf93IVrsoZmvD99Qb0/dh5GeH7fIeOrNzBK3HcTkN0Fqc0YO/SKqcafo6ofiQ
         RwdaeIylhM6lf1ST2wHI/XzHSUjFWMScr9mBCQ5b1RQrcpBV3tS0al8z5Vmy62o4u0jN
         v8Coc67oEOemM3RS8mM4WQyZEuLxPsmLLFTMscrTjwKXzJejz4Oc+JnO8MA+pxTbBd2e
         rcKw14KHgJ/Ay6lKhtM0HF9dVrsyf639s8OMhz4oZ9oPQBV5Fvda1jxo2WjBK7ZTcbz5
         2nXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129318; x=1796734118;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wgX1SDVgjT+JuUO2+RmGmUy8lTeZXxevsdaO3KUTgRQ=;
        b=I6uc6Y/GV1/eVdxh9THAQZXrsGwcbD5W4UmiidpC4lgJPHGrpKZGRIYmOZbzQs5+0A
         9MIj7DU056I/l6V9Zkp/qYkmv8YYdh0ZsN8xT14poiQ3YbvpxOhU0kyWscS8xLss/6ZE
         NqEp0Y1e7WHVHwtBX0rsyIGoKVjVMbJ6Bk2tE+U/DyIQ5rsn7vllxhVgh0yqex0QjX3N
         JwmpM5mKphCYyCt/Jd4DvuzvHJIdykQeslcitL1gN2zHMZkgFE/kfmnMAQl1+tBpjQyF
         DtziNM/hr01NXSaNqYC68OhGg0aQV9o+32F4NSnEoFwlCdPzD4m4XLkdSh56dc9ensoF
         VmFw==
X-Forwarded-Encrypted: i=1; AL+hErF2Y8Hs7svdbLbrUuvdNaFAnBKaRbORIA2hIdK4fCUL0nHnY/dldEKVPGFE7hmgw49wM0EsSDbWRHI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9oTpqwD9QcwRg8KKULFz/Nr8qcPbSU/AfsLNb4BZOZbEOnE5+b
	RVI9T/SWZA058g0XRf/oR3g7R+qgurjkZLxdrFO38ByRrgtNp13zDuMjj8QGCcw1lbzZEfRQxjz
	JNs4ZuaA7tLTxE9tqwIoqPXbUTekDXEeczbOJZScBZ2H+RYYyIEaCRBYXM0Twfdc=
X-Gm-Gg: AZFdTZeiY+jKx+DrnkK1K19q4866qtO/3DxqBd9w5HtCEtwNdxujXRWCcyyAimXAgts
	vEEgZAXED15bHwNHv+AeSLcPDYMIxXppWiEblP4zNu3jRadKq8wiSVkqSBA5U9DZdpjih+CsN07
	ozJy2RlgJ8xlpFn2Qc5TwCU6P8lccfwmtnHjvghFZhycNYDTRY2+Q9oO9XWh8fiDYDHCkYie78P
	RfqsEpdJr3Ks8ceWRhEw4Y50NngzunVyMQ8yNdLYyoef3u0LC+AU34bLzaQRmSxyF1AdJ59sRWo
	31ZLjfGs0SOfsxF+dPe3gUEDkqzGLd1C/RIEH1vl5UZ4NMeh9fcLhGprWZBTK1xeGrhxOSh7g9C
	eNFoShfudfkCHL2jGUyT7Je8yg81MhZNOTbs06pyRLnOh+YEUlNTInu7MNGPy8Qyn
X-Received: by 2002:a05:620a:6910:b0:944:12d5:fd45 with SMTP id af79cd13be357-949bab2a96bmr6743517585a.70.1796129317741;
        Tue, 01 Dec 2026 04:48:37 -0800 (PST)
X-Received: by 2002:a05:620a:6910:b0:944:12d5:fd45 with SMTP id af79cd13be357-949bab2a96bmr6743514185a.70.1796129317328;
        Tue, 01 Dec 2026 04:48:37 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:36 -0800 (PST)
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
Subject: [PATCH v4 21/24] ASoC: qcom: x1e80100: register WSA speaker thermal zones for speaker protection
Date: Tue,  1 Dec 2026 12:47:50 +0000
Message-ID: <20261201124753.196748-22-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-GUID: 9uAFzKYH-MzjfzV-hIsIfacHSsPvpFUp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX7cJWkTCMy7JF
 dekeod2o3SwOaR6F4VOmjnAorVwarai4AKhCqDZqzCjS+HgaLYPzSnEBAPpSesJA+wkGA0TUL84
 XbXkPVJOSRe+YWZWcIIt7EuzftLKFcnMkYLIssc2RxPk+X7wG4qPFueyxPzqG4gIlp8z2T1wTeS
 rmr7fq2Rz8WVnwbZln6rYtM75emmF8xwnrEkC5WVurJ7xiU1zuzQcufcincNa5lhXzhpXsXZDHN
 iKMmMuGPxt7NNzmbC6GaaM7PcN0FWDHUiv2R1EQW6yfh65MwzloTPuvLINt4sQwiLUxHhUIuMgg
 9nMLOZgwTXgSj7qioIb0WGtzcZ9MKrnBVCMWyY9sYMgxkF9oakrBNS+x8cJcnvMEbP3d5jys13h
 28l8Ym9SXOsVJmPJwXHs7xChdiu3WMYxoa3abVJgRqOYNrUJpDSJNqc3qjm9asi+cCoXFQ+I2YJ
 Tu4T89q9fW3NgJ3UoBw==
X-Proofpoint-ORIG-GUID: 9uAFzKYH-MzjfzV-hIsIfacHSsPvpFUp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX1CnLnGA3H/hE
 MRJis37qZUEQySc9atpoLxb9WlYyEHvXB+eQ5FILA7bePUXkTLafLbuQbVjDtJ/omeIPLdTdBZa
 lda/vV6crhbtGJgGnqfmpnGs19jAY48=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0ec226 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=OvuEwESikzyZ2nAUfTIA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

Look up the thermal zone of each WSA884x VI DAI on the WSA Playback
link, in DT order, and register them with
audioreach_sp_register_speaker_map() for the "Speaker Protection T0"
control. A missing zone is logged and leaves its slot reading 0. The
map is cleared when the link is torn down.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/x1e80100.c | 50 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/sound/soc/qcom/x1e80100.c b/sound/soc/qcom/x1e80100.c
index 3262fa39ceb9..9401d4702432 100644
--- a/sound/soc/qcom/x1e80100.c
+++ b/sound/soc/qcom/x1e80100.c
@@ -5,6 +5,7 @@
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/soundwire/sdw.h>
+#include <linux/thermal.h>
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
 #include <sound/jack.h>
@@ -12,6 +13,7 @@
 #include <sound/soc-dapm.h>
 
 #include "common.h"
+#include "qdsp6/audioreach.h"
 #include "qdsp6/q6afe.h"
 #include "qdsp6/q6dsp-common.h"
 #include "sdw.h"
@@ -24,6 +26,49 @@ struct x1e80100_snd_data {
 	bool jack_setup;
 };
 
+/*
+ * Register the thermal zones of the link's wsa884x VI DAIs, in DT order,
+ * which is the VI channel order.
+ */
+static void x1e80100_register_sp_speakers(struct snd_soc_pcm_runtime *rtd)
+{
+	struct thermal_zone_device *tzs[MAX_SP_VI_SPEAKERS];
+	struct snd_soc_dai *codec_dai;
+	unsigned int num = 0;
+	int i;
+
+	for_each_rtd_codec_dais(rtd, i, codec_dai) {
+		struct snd_soc_component *component = codec_dai->component;
+		struct thermal_zone_device *tz;
+		struct sdw_slave *slave;
+		char tz_name[THERMAL_NAME_LENGTH];
+
+		if (strcmp(codec_dai->name, "VI"))
+			continue;
+		if (!component || !component->dev)
+			continue;
+		if (num >= ARRAY_SIZE(tzs))
+			break;
+
+		/* The name wsa884x registers its thermal zone under */
+		slave = dev_to_sdw_dev(component->dev);
+		scnprintf(tz_name, sizeof(tz_name), "wsa-%d-%u",
+			  slave->bus->id, slave->id.unique_id);
+		tz = thermal_zone_get_zone_by_name(tz_name);
+		if (IS_ERR(tz)) {
+			dev_warn(rtd->dev,
+				 "no thermal zone '%s' for %s (%ld); SP T0 kcontrol will read 0 for this slot\n",
+				 tz_name, dev_name(component->dev),
+				 PTR_ERR(tz));
+			tz = NULL;
+		}
+		tzs[num++] = tz;
+	}
+
+	/* Also drops the zones of a previous bind when none are found */
+	audioreach_sp_register_speaker_map(tzs, num);
+}
+
 static int x1e80100_snd_init(struct snd_soc_pcm_runtime *rtd)
 {
 	struct x1e80100_snd_data *data = snd_soc_card_get_drvdata(rtd->card);
@@ -34,6 +79,8 @@ static int x1e80100_snd_init(struct snd_soc_pcm_runtime *rtd)
 
 	switch (cpu_dai->id) {
 	case WSA_CODEC_DMA_RX_0:
+		x1e80100_register_sp_speakers(rtd);
+		fallthrough;
 	case WSA_CODEC_DMA_RX_1:
 		/*
 		 * Set limit of -3 dB on Digital Volume and 0 dB on PA Volume
@@ -82,6 +129,9 @@ static void x1e80100_snd_exit(struct snd_soc_pcm_runtime *rtd)
 		break;
 	}
 
+	if (cpu_dai->id == WSA_CODEC_DMA_RX_0)
+		audioreach_sp_register_speaker_map(NULL, 0);
+
 	qcom_snd_headset_jack_cleanup(rtd);
 	data->jack_setup = false;
 }
-- 
2.53.0

