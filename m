Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383917;
	b=KNdYS3sSNqiwPSSjUDsoxA+4fme3btVlqSMhE8Zf9DbCwuma4XgGYszc+Joka0zaSkHg
	 x65VNLRooOJfOy9mPcSV8+2xtxIa8EMO8PDJxkFyshiS+vhX7EknGRXlDgvynVFzgsxjK
	 GGsm30F8hIW/L5MEOfM458vOZ6fk+cR5AL+7vtCFqQ75nwOHRnAfiTFZT8uYbqZJ3E0nh
	 YLC39Jx50bV29BsSyC7Ws33aTP3wlQsS4sFWsNrEpyrRYK+AEBD2SR2BqEMAY1FJ1a+65
	 WA2/lONNKK4OG95+A1VFhRLUbvPNZmszEDClebQV/7jW7YqGXq53zQC1zQCYqUWFY3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383917;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=itZTiAPfNQTkSPt/1RyR7QS/NDn9F+sEqZ3vIEoscDw=;
	b=2/HJnSv74UDssWe2rDVRXcAqygaeJp81C1DGaw7IKB2Ib78KqTi3VDsakSyVM8XpwyAH
	 d06i2bbfPWtW5730VZfDgAUGhYJw9Y8Bk/rQDeSVAcFvnVs7lFIkNSVebjSUSMcKqtD1A
	 JjjcXEeKsY5k8cNWKjYIkqUuNPq1+V055zWe98ohjZQQ3z6YRkuUa+rQCe2fO3M9d/0i0
	 LI2brWLZywU+4EOzCzSemoo4Stfw+8dUOF28mhOssZvld+XauDa+RcyeAU9iVd/57TFuq
	 LBGplXEhUpLktPesAImUXnuhraBMlchULYGXLDZKZRJKnZjWOTv0+4qSQ8MJ2OVRbaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="hIVv/0XP";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CuO2j104;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB61606C5B8
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 11:31:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DB61606C5B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hIVv/0XP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CuO2j104
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BILQi839945
	for <linux-doc@vger.kernel.org>; Fri, 4 Dec 2026 11:31:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=itZTiAPfNQT
	kSPt/1RyR7QS/NDn9F+sEqZ3vIEoscDw=; b=hIVv/0XP+cCculzcSqdCrtKvRrN
	DYVyPXDQZd63TG38RYVkglAupa9RLgkUxry71bg4IqiBEiX+dH+NIMnud0ONY04p
	l4mABoAKUCDUPmA+iGq5N888KRoBrrHOpPso8+9exVpqFHLY9rzwx9d9OTgI2liY
	aBZKTedQDFzHJGgN3Bb669Vm16mcFccZCUAf9Q4eMrVtp8SA2vwjC+94AgCOuLu8
	CyhXoOvl4lNdLl9TqVV0o7OZOOVeX7+jPfquJrfbdMLvLxeuJnF3RiEqlLOCg4nG
	zN7BO4fAB93WFVSwFX4vqDQox6sZ0NC6vaCs9xVeuFcUZvLohoAxf7OeBzA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7ps4cf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 11:31:55 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-990835cec5aso560591241.0
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 03:31:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383914; x=1796988714; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=itZTiAPfNQTkSPt/1RyR7QS/NDn9F+sEqZ3vIEoscDw=;
        b=CuO2j1045EH1U4G1WPyjjvL3/hIx90yAL4JnjeDuwA2jNxCKk2Cp43dL9sf1TKKVSM
         weMhxcIli2qEHus7ka93yGA8UpOPLv6JwXXpkMtD6Z5W6tFshSl+JSRLATwRI33Xm1u7
         zFNpS/IGu6Abzw3o9u9fUzLdXLS7zeseSihIAoyzUe1wyF8qUMmlZT/PbKT4smitKXAa
         e2hwDwiBt0aaHLgQm1dMArTMoGMd7ov3GPT9yuBQgu/m/JPrfiuizBhfbWSfcTPbNbBv
         XbNuPgIMyaammq25rMifQZs8JJrP7o8lbmQ8NWrfr4FtOXkkhTY4Mxs5sQMJEkMcqZQN
         VmRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383914; x=1796988714;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=itZTiAPfNQTkSPt/1RyR7QS/NDn9F+sEqZ3vIEoscDw=;
        b=rjMztbKzq3eg8HMFRLmpgg+Ego13w7+a3UKusOmMcqt3E/oPUKViY5Q+ggi9PXHVr6
         KWk4Svv6N7rFoZLrdc121TMGOYB7QOEGvfUo+X9WgGahM3YkhlZvYKGerj1NnL5A8HIf
         i/rGcP9LROUKaqvFIArjiXUjLMbjCxh+aKT9/z+b89TIs47gU95RH7YMBRz+d0yN+MNo
         aNT8aUtIs1HCLHhmZBT1CjAceZ/34ANQhM0UEE+TQPPucU8XQdsGkF+OuOxBBE5hUq3L
         KNwIgxijJs5Dr9Wt909ppBxuLKzTwGH7Hir6+DewaE5JfyJoCHiG11jUGz4RpRtcE51B
         QR3Q==
X-Forwarded-Encrypted: i=1; AL+hErH+yEp226eJITM2PgSo6cGd2GJHRvUvmd9lX42g/wvsO6GSUvlS1nmeC0/4bX+HImedqXw6x0VNwyY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/pXlG+qR6GYA3GKvkLQ2wfjSL90Pt3pzhuerGbhXY4gPCKojVI
	Th9dObORHjkPyUj1rUBqCaOvzAuOkF/CCi6Fu58z9/HJDpZYenVkc/UJ6jv8AiO+pqMuijeZZO5
	EpfjdpJBCsIuBeoqSgU4iFD4l6n/gSDAYZR2/ksyOxIfmqe6daBOcZ17VxVDY3+8=
X-Gm-Gg: AZFdTZeQqY1QJn0UUW9saq2gSZCWipWCq4q6qV5fIbFzfdxqXxCsq2gxopEBuMGAJmb
	MWSROWLo3SM5AUt3TFNYczzF32sobA2XPZ1SAvSml+R1TlVR1E+Eqcbh79E/s65jWU1rA9n5lsQ
	VIJezo6uHOo5hf8hFG4EPjBnuP6/iFZ5tSKjLbGP50SOih0gofSWK9B6zRlVVkthMMe9taFcrmd
	1SSwu5FqVzvCiLQuk7fg3eT7wpyovAxYsgHXyqf6mC7huRsPQJpFBv9EoFMiyBTsnirFI+lG3Oo
	ew3gQArDKWBfFEMZMIRlEBIm7YZ0BSMB51FxWyg27IppJtu2yoevnGfzpFKtb6gWr28Io7pNoTd
	0uM7YYkiNcL4gelYg8VK7+6BDIUD2iUdo5sCxqsKKOXosYCQYhr6KI2fMjyslNHgz
X-Received: by 2002:a67:e709:0:b0:7b1:3ecd:3d8d with SMTP id ada2fe7eead31-7dad698cd13mr3467714137.7.1796383914528;
        Fri, 04 Dec 2026 03:31:54 -0800 (PST)
X-Received: by 2002:a67:e709:0:b0:7b1:3ecd:3d8d with SMTP id ada2fe7eead31-7dad698cd13mr3467688137.7.1796383914050;
        Fri, 04 Dec 2026 03:31:54 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:53 -0800 (PST)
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
Subject: [PATCH v5 21/24] ASoC: qcom: x1e80100: register WSA speaker thermal zones for speaker protection
Date: Fri,  4 Dec 2026 11:30:57 +0000
Message-ID: <20261204113101.1141644-22-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX41UDoTKLMOuv
 oT21YTHOQnc3HRf9Zw/+nMToccScCuQmVFempjb2JoXDkZabxR4Pdy5pyQpcfkaTR9fdnZY4bZy
 1rw40tODsMXwkHgYgiyVQc7x3+K3KQaBHqsKi8BbD4FUlca3meA8b5YxTt0oFwpXgno2gFydnCw
 qhHZ+X/fv1vVNYlawN77X+8tYYmWYbGbyqCZU8dvJSLdHFqDAGAdBlmGIr1HQ3UEyZ9nX4ryo/c
 r4aEPnhI9IIEAjbhKQ0a/tMKFAaKnbpBklLJvUFZr/CEF/GUXB1INwdtpTOpst2eijoL4NdGtJ9
 j6RhmEGr2bKSAFm512WVrZl0JUPCqzXt2qjf0NaT4qPQ8w747mkBT+bscSSavf4CvVjirJDzJYz
 Kfun0zh4OxiO5RFHevtEPlfXcp4OOOpOGRdR8004ukRmYy51l7WcIUymo+2BHqbkGydlRLdtGWe
 /t4RnQAE5HC+EYV39qA==
X-Authority-Analysis: v=2.4 cv=DMUacCNb c=1 sm=1 tr=0 ts=6b12a4ab cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=BeOsmZ0ll0ga6f6xTaIA:9 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX3HPILUWnyPTS
 +nzYMOmhYaxhBQeDOf7cOOodDNklcGJ2c0e2XGmJKCOhaOacYNmyq8blcYpnOuu3akNWw45Isy1
 9uGAXtSP0BECg9B4DUW2w+J+eY7OAZ8=
X-Proofpoint-ORIG-GUID: xmFX6e1ttwj5xVyHxe_Ii0SJz0vIyYDp
X-Proofpoint-GUID: xmFX6e1ttwj5xVyHxe_Ii0SJz0vIyYDp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 suspectscore=0 phishscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040044

Look up the thermal zone of each WSA884x VI DAI on the WSA Playback
link, in DT order, and register them with
audioreach_sp_register_speaker_map() for the "Speaker Protection T0"
control. A missing zone is logged and leaves its slot reading 0. The
map is cleared when the link is torn down.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 13 +++----
 sound/soc/qcom/x1e80100.c         | 62 ++++++++++++++++++++++++++++++-
 2 files changed, 67 insertions(+), 8 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 166ce59347f8..cf30c18fa25f 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -1731,7 +1731,6 @@ void audioreach_vi_calibration_event(struct device *dev,
 		sp_vi_r0.state = SP_VI_CALI_RUNNING;
 		sp_vi_r0.num_ch = 0;
 		memset(sp_vi_r0.r0_cali_q24, 0, sizeof(sp_vi_r0.r0_cali_q24));
-		memset(sp_vi_r0.last_state, 0, sizeof(sp_vi_r0.last_state));
 	}
 
 	for (i = 0; i < num_ch; i++) {
@@ -1806,9 +1805,6 @@ void audioreach_vi_calibration_abort(struct device *dev)
 {
 	unsigned int i;
 
-	/* Back to Normal before anything else, so a racing trigger is clean */
-	audioreach_sp_finish_calibration();
-
 	guard(mutex)(&sp_vi_r0_lock);
 
 	if (!sp_vi_r0.armed)
@@ -1838,14 +1834,17 @@ void audioreach_vi_calibration_abort(struct device *dev)
 	}
 
 	dev_info(dev, "VI calibration aborted: graph stopped before the DSP finished\n");
+
+	/* Edge-triggered: the mode auto-returns to Normal on abort too. */
+	audioreach_sp_finish_calibration();
 }
 EXPORT_SYMBOL_GPL(audioreach_vi_calibration_abort);
 
 static int audioreach_speaker_protection(struct q6apm_graph *graph,
-					 const struct audioreach_module *module,
-					 u32 mode)
+					 const struct audioreach_module *module)
 {
-	return audioreach_send_u32_param(graph, module, PARAM_ID_SP_OP_MODE, mode);
+	return audioreach_send_u32_param(graph, module, PARAM_ID_SP_OP_MODE,
+					 READ_ONCE(sp_operation_mode));
 }
 
 static int audioreach_register_events(struct q6apm_graph *graph,
diff --git a/sound/soc/qcom/x1e80100.c b/sound/soc/qcom/x1e80100.c
index 745975574658..938d444f0e4b 100644
--- a/sound/soc/qcom/x1e80100.c
+++ b/sound/soc/qcom/x1e80100.c
@@ -6,6 +6,7 @@
 #include <linux/platform_device.h>
 #include <linux/soundwire/sdw.h>
 #include <linux/spinlock.h>
+#include <linux/thermal.h>
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
 #include <sound/jack.h>
@@ -13,6 +14,7 @@
 #include <sound/soc-dapm.h>
 
 #include "common.h"
+#include "qdsp6/audioreach.h"
 #include "qdsp6/q6afe.h"
 #include "qdsp6/q6dsp-common.h"
 #include "sdw.h"
@@ -162,16 +164,63 @@ static int x1e80100_add_wsa_chmap_ctls(struct snd_soc_pcm_runtime *rtd,
 	return 0;
 }
 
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
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
 	struct snd_soc_card *card = rtd->card;
 	struct snd_soc_jack *dp_jack = NULL;
+	bool register_sp = false;
 	int dp_pcm_id = 0;
+	int ret;
 
 	switch (cpu_dai->id) {
 	case WSA_CODEC_DMA_RX_0:
+		register_sp = true;
+		fallthrough;
 	case WSA_CODEC_DMA_RX_1:
 		/*
 		 * Set limit of -3 dB on Digital Volume and 0 dB on PA Volume
@@ -204,7 +253,15 @@ static int x1e80100_snd_init(struct snd_soc_pcm_runtime *rtd)
 	if (dp_jack)
 		return qcom_snd_dp_jack_setup(rtd, dp_jack, dp_pcm_id);
 
-	return qcom_snd_wcd_jack_setup(rtd, &data->jack, &data->jack_setup);
+	ret = qcom_snd_wcd_jack_setup(rtd, &data->jack, &data->jack_setup);
+	if (ret)
+		return ret;
+
+	/* Only register once init cannot fail further, so snd_exit runs */
+	if (register_sp)
+		x1e80100_register_sp_speakers(rtd);
+
+	return 0;
 }
 
 static void x1e80100_snd_exit(struct snd_soc_pcm_runtime *rtd)
@@ -220,6 +277,9 @@ static void x1e80100_snd_exit(struct snd_soc_pcm_runtime *rtd)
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

