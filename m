Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383912;
	b=qNRs/thwkOeXLlNGnjZvLsD7kIjun0NBX6VEmHtGWdWOO0L1dOvM1HTTmlQ1d4Hq0M52
	 3Xy0o1If8t9A4jKrgqYqIWqI7jZxvbcGes6/exFh4jZnR2tfle/I8AAfkjmGGuIvEb4IN
	 Mv/3sfPdKLDaJnaFAYlcv7lqpla3PNkgpoRs7oOKSFeN1wssLTzXT0NOJQU1Bhw4FojTC
	 374pKXNk3ZjHudUwuF9hqFffvvyNec/V4RTD3geS0FOgBtZJN5B7PxlXMHm5J40f6vyXs
	 KjRtw/td3hsgMgvNk3oWQLLCCbu4xnOpH1FrrwAOaC6iAbMHhii2vzyV1UIVC4qq3+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383912;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HJ6Qky1cNrxYj5dzNnobQfwDUwGzIuyZhqczgVAaeys=;
	b=4JjQ2dWuNBIQe4don8PFoCffbYfp3UjIwk6jKD4r6Nik/7yqS6JH9F9i4hmrMRN7gYgR
	 Yh34ifdxCIYtJjRe1DnYszdOJg0plQ1X1BAy1I+hZEfSE/hrnaWt3OPkRJN0P4A4Tbx2C
	 e6ZxoRDzFycqoxzCA9yjJ3mMyy50RJyO7SpyCRJJFccqPWMT0uT0LWMtfjS7+zOCiARsM
	 4JTsUveX1BTrFhf8o+ZPJFAXiJKeDCuL18HHxnf6HYCZV4y428rBifhZ/ujdnxRJ9+Aru
	 h7NLJpxmnQyjgmQgX1SxghIzb3/ICQ6m9cFjm9TxAh6bp0MarLRAXY2iHxpXwfnHSMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HbsPw3SM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jpwzTLZK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A44960A2601
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 11:31:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A44960A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HbsPw3SM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jpwzTLZK
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BIrjn2325429
	for <linux-doc@vger.kernel.org>; Fri, 4 Dec 2026 11:31:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=HJ6Qky1cNrx
	Yj5dzNnobQfwDUwGzIuyZhqczgVAaeys=; b=HbsPw3SMGCpQLzElCnpl1vg0Yie
	0WeHukrciHS2SQwf7OjSEgAuCE/qijuj3k+F9Jozsi9wAdpmLt4jz0GfpLbHv+Bl
	sNhmdm8n/D5vnGqNyfrf1dBdtGzi4AKXfkmgXlw0T2SxCSBvOPCmX/jvxuJeDtyJ
	+ja2HnIYtIkiM+GqfR79LVn9r9ISGUzdXg+/+dJ12N7Dhf/YFXYq9CQufxCQxb5F
	eKnyrSVaZJiCDcE6sflfNTtegdPyLu9YTe3LLRCRM4RHhv9goegP787uY7+cQawi
	kw5Tq/ksr7wSvss0egFFex/tVbp/nVQwboEtEoSEAZjFF+kBHDE/WpMUu8g==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq8nh45f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 11:31:50 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2d60a8bf5so153589137.1
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 03:31:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383910; x=1796988710; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HJ6Qky1cNrxYj5dzNnobQfwDUwGzIuyZhqczgVAaeys=;
        b=jpwzTLZKSksLhTKZN9Rdbmb1pGoRRlel+RppyReifsI3heLZ3cAbDukpmnsibljsj/
         aoNlKLI69LY74q3FKgQ26xYh8f5jXMlZzPlVYx4z/0b2ZQqVQ8kP01P9PI4Fhx+iHYYf
         avo5msYONiqJzXiqK2br6xyTJeoWz+SuIuwYPL0K/pVWlasd6qTSET0PjD9rRx3WuNwQ
         gI+FKVHb9m+2k+FUOs5JN+OwWui9G/sjKgTAfvlvvUDqGNlZrYfEMjsF6SEbo3p6enFf
         tG51tMXGtMPQXrER2vlztpO2OaPIUkoC0j9GL6yStI1rRJmMxOpMBL88nK/YKIMmUjJE
         6V2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383910; x=1796988710;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HJ6Qky1cNrxYj5dzNnobQfwDUwGzIuyZhqczgVAaeys=;
        b=HgTF62Dvgb9gDVVl+sWt4PAmgFPEpf7n6dTtuUR+LS0VPpLVGFx7lFmkvthLwxLO5t
         Lm2jOGeQ7+Ypi3gKvz6gU0GcnGMCvxn4No352f0JxMse+kpok2uNIjDvlPy263aKJkpJ
         DD0+uT98Q6Sp7r0IfnApQ8MyP69KoD9ybDrQiv4GqVf/lxLUKEeA2wKn2lB0wre0tPi3
         8YiHa1dPXIaRU4a0LU051TyZpn0bCL5tWbA7qmD/52fyFb1CPWdCzy0k6VAwsQMWDPwh
         tWTvQ3WOecj+97/EzUJB52DoEnVbHZyO9Ia8ATsW1iS+zWhWVegPfTEIHtJZOEl8Vd1Z
         r2HQ==
X-Forwarded-Encrypted: i=1; AL+hErE4A3vp4Xw7SeaKXxUOFRn84w7trpOs/6FWvxYA+H0VCMZORtKeWmZiMVXQvX6W2Qwuo1b5+sDI0Hw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qQb2uqzAGifYOmgwxWJO8xf3jhB69OoUrGr2wwP4H9/cxyZXm
	4vTXJUu7j8bb4xFz/Fd3m3ns2u/jOuQDvT3poIt5pmAAMH0JKe6m4XvZ57x9CCpNnWB3JXgQuce
	1ZcIHBFGmjsdfnQyClMpSlB9IR3Rp/RdZAFRbX42u2vs49SgK5z6CtlZzpgArjQI=
X-Gm-Gg: AZFdTZciXtkAxleyo5lEzGDgjDqjsdAfECb8WPtkd6B2luRJef5uXVXhXDu3aXX18pv
	iUUFquVhgyWW/WcdwLuNR6wfnmuVBBlzy+weLXFLCoZ8EC/xGQBJgLG2f3BrsaglASSrEUTUKVG
	O0Zvq6ooPGSo1n1Hlmy7v42StvauzQDmeVRh6BFG30P7mljnx24svOa3vO+enhEGDltf4vNbVIU
	/fX1V8BpVJSp4y3i/K1VbJhQs4VyhUk5kgpwLHcqZupNWFl652Xfv340TZ7YopMWtqgjN7n+xef
	xggrmQNGFKtyBQ9ylQfmJt60UqvmubI88sLvjWs7Go0YemU7kf64BuaNwOECY3YCZ1M1Wf+ZqEB
	k8B+eHs5pKEWgZtvMa8pZ8032rTS4vinytEiyiKJvXk5AhjknByzSTTxUFGukhfrO
X-Received: by 2002:a67:e708:0:b0:7cc:b162:ea33 with SMTP id ada2fe7eead31-7daec8215e0mr1113500137.27.1796383910086;
        Fri, 04 Dec 2026 03:31:50 -0800 (PST)
X-Received: by 2002:a67:e708:0:b0:7cc:b162:ea33 with SMTP id ada2fe7eead31-7daec8215e0mr1113472137.27.1796383909546;
        Fri, 04 Dec 2026 03:31:49 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:48 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        kernel test robot <lkp@intel.com>
Subject: [PATCH v5 18/24] ASoC: qcom: audioreach: add live speaker temperature (T0) readback
Date: Fri,  4 Dec 2026 11:30:54 +0000
Message-ID: <20261204113101.1141644-19-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: umkCRN2X5xUnokvgFjpyn-UuGgAWQ64c
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX0aZ6H8arFM7G
 sr8lcG9pE8DstlHmUQpaPpzAPyr27WCav4x5cnHJj2oG9HfUHTbTfko6fQEY+1w2qfDXa6+t95i
 KfcAFcmIGMGvTNTCEMRh0Y601PgIbOc=
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b12a4a6 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=q1V8l1fC7epNXPYdszEA:9
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX81sD8H9mxAli
 Z97pfvwH2zRdEw3PYlz/elzrQstGDygBcQ3pOZWX6s7sr/+0JsgFXNPiC+U29xtMTiap7dB8ao8
 qeda8HVsrTwwMEjrqs64TcvBcghlE4KLCoS8xTwGPKg2fKW2rFiMwzvmE1scpOxOa/A0cHBIds3
 0oTVpyZNf3ZPr8Yu7BSwIz01R1irqVLblLMLbIS6snmgiuILcX5bJq2bN3kGj4duTDbBQgRWOEq
 qjBh5lBpYVfQ/Nkwp9ko68eQD1rWQ7Wiv7bnDw2+ALEBf34GcVO0enkBgSKHyK/RRc7IXhJEnxI
 ASEJDPFXKoavASdTmyFPKgLLZToeVa3FMMj/jAKwpiESzUS6cutXl3T8aM0KyWsoks3/ySUmhN4
 vOAnwB+X1rNBwpEeDYkj/fKXA+T+CH0qqjgEoA4kK3739ocUmvgrqn2XSxoFoDpAIlupyTmEVRA
 NWkB+B5UC8myogY3wig==
X-Proofpoint-GUID: umkCRN2X5xUnokvgFjpyn-UuGgAWQ64c
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 spamscore=0 clxscore=1015
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

A calibration needs each speaker's die temperature when R0 is measured,
so that the R0/T0 pair given back to the DSP is consistent.

Let the machine driver register the speakers' thermal zones in VI
channel order with audioreach_sp_register_speaker_map(), and expose
their temperatures in Q6 format as a read-only "Speaker Protection T0"
control. Record T0 with R0 when a calibration completes. A slot that
cannot be read reports 0.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/202611231947.lq10qE2P-lkp@intel.com/
---
 sound/soc/qcom/qdsp6/audioreach.c | 132 +++++++++++++++++++++++-------
 sound/soc/qcom/qdsp6/audioreach.h |   5 ++
 sound/soc/qcom/qdsp6/q6apm-dai.c  |   7 ++
 sound/soc/qcom/qdsp6/topology.c   |  41 ++++++++++
 4 files changed, 156 insertions(+), 29 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index d1f6cd2b6635..cf6c686f88bd 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -2,9 +2,11 @@
 // Copyright (c) 2020, Linaro Limited
 
 #include <linux/kernel.h>
+#include <linux/math64.h>
 #include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/soc/qcom/apr.h>
+#include <linux/thermal.h>
 #include <linux/workqueue.h>
 #include <sound/soc.h>
 #include <sound/soc-dai.h>
@@ -44,6 +46,13 @@ struct sp_vi_r0t0_cfg {
 static struct sp_vi_r0t0_cfg sp_vi_r0t0_cfg;
 static DEFINE_MUTEX(sp_vi_r0t0_cfg_lock);
 
+/* Speakers' thermal zones in VI channel order, set by the machine driver */
+static struct {
+	struct thermal_zone_device	*tz[MAX_SP_VI_SPEAKERS];
+	unsigned int			 num;
+} sp_speaker_map;
+static DEFINE_MUTEX(sp_speaker_map_lock);
+
 /* SubGraph Config */
 struct apm_sub_graph_data {
 	struct apm_sub_graph_cfg sub_graph_cfg;
@@ -1579,6 +1588,61 @@ void audioreach_get_sp_vi_r0t0(long *vals, unsigned int count)
 	}
 }
 
+int audioreach_sp_register_speaker_map(struct thermal_zone_device * const *tzs,
+				       unsigned int num)
+{
+	unsigned int i;
+
+	if (num > MAX_SP_VI_SPEAKERS)
+		return -EINVAL;
+
+	guard(mutex)(&sp_speaker_map_lock);
+
+	for (i = 0; i < num; i++)
+		sp_speaker_map.tz[i] = tzs[i];
+	for (; i < MAX_SP_VI_SPEAKERS; i++)
+		sp_speaker_map.tz[i] = NULL;
+	sp_speaker_map.num = num;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(audioreach_sp_register_speaker_map);
+
+/*
+ * Read each speaker's T0 in Q6 (degC * 64), 0 if its zone cannot be read.
+ * Returns the number of slots read, or -EAGAIN if any registered slot came
+ * back unreadable (e.g. the PA was on, so TADC was off). A partial reading
+ * must not be cached as a valid calibration reference.
+ */
+int audioreach_get_sp_vi_t0(long *vals, unsigned int count)
+{
+	unsigned int i, n;
+	bool any_failed = false;
+
+	guard(mutex)(&sp_speaker_map_lock);
+
+	n = min(count, sp_speaker_map.num);
+	for (i = 0; i < n; i++) {
+		int mdeg;
+
+		if (sp_speaker_map.tz[i] &&
+		    !thermal_zone_get_temp(sp_speaker_map.tz[i], &mdeg)) {
+			vals[i] = div_s64((s64)mdeg * 64, 1000);
+		} else {
+			vals[i] = 0;
+			any_failed = true;
+		}
+	}
+	for (; i < count; i++)
+		vals[i] = 0;
+
+	if (any_failed)
+		return -EAGAIN;
+
+	return n;
+}
+EXPORT_SYMBOL_GPL(audioreach_get_sp_vi_t0);
+
 int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int count)
 {
 	struct sp_vi_r0t0_cfg new = {};
@@ -1644,6 +1708,7 @@ void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch)
 {
+	long t0_live[MAX_SP_VI_SPEAKERS];
 	bool decisive = true;
 	bool success = true;
 	unsigned int i;
@@ -1704,12 +1769,28 @@ void audioreach_vi_calibration_event(struct device *dev,
 			 i, r0_int, r0_frac, sp_vi_r0.r0_cali_q24[i]);
 	}
 
-	/* Only a run where every speaker succeeded gives a usable R0/T0 set */
+	/*
+	 * Only a run where every speaker succeeded gives a usable R0/T0 set.
+	 * The DSP reports only R0, so pair it with the speakers' last T0
+	 * reading. If any zone was unreadable (e.g. PA still on), skip the
+	 * cache: a 0 degC Q6 would be stored as a valid calibration ref.
+	 */
 	if (success) {
-		guard(mutex)(&sp_vi_r0t0_cfg_lock);
-		sp_vi_r0t0_cfg.num_ch = num_ch;
-		for (i = 0; i < num_ch; i++)
-			sp_vi_r0t0_cfg.r0_cali_q24[i] = cali->cali_param[i].r0_cali_q24;
+		int t0_rc = audioreach_get_sp_vi_t0(t0_live, num_ch);
+
+		if (t0_rc < 0) {
+			dev_warn(dev,
+				 "VI calibration: T0 unreadable, not caching R0/T0 (%d)\n",
+				 t0_rc);
+			success = false;
+		} else {
+			guard(mutex)(&sp_vi_r0t0_cfg_lock);
+			sp_vi_r0t0_cfg.num_ch = num_ch;
+			for (i = 0; i < num_ch; i++) {
+				sp_vi_r0t0_cfg.r0_cali_q24[i] = cali->cali_param[i].r0_cali_q24;
+				sp_vi_r0t0_cfg.t0_cali_q6[i] = (s16)t0_live[i];
+			}
+		}
 	}
 
 	dev_info(dev, "VI calibration complete: %s\n", success ? "success" : "failed");
@@ -1794,11 +1875,8 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 		audioreach_arm_vi_calibration();
 
 		rc = audioreach_register_events(graph, module);
-		if (rc) {
-			audioreach_sp_finish_calibration();
-			audioreach_sp_disarm_vi();
+		if (rc)
 			return rc;
-		}
 	}
 
 	op_sz = APM_SP_VI_OP_MODE_CFG_PSIZE(num_speakers);
@@ -1862,26 +1940,23 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 	if (rc)
 		return rc;
 
-	if (mode == PARAM_ID_SP_VI_OP_MODE_NORMAL) {
+	if (sp_operation_mode == PARAM_ID_SP_VI_OP_MODE_NORMAL) {
 		struct apm_module_sp_th_vi_r0t0_cfg *r0t0_cfg;
-		struct sp_vi_r0t0_cfg snap;
 		int r0t0_sz;
 
-		/* Snapshot the cache so q6apm_send_cmd_sync runs with no locks held */
-		scoped_guard(mutex, &sp_vi_r0t0_cfg_lock)
-			snap = sp_vi_r0t0_cfg;
+		guard(mutex)(&sp_vi_r0t0_cfg_lock);
 
-		if (!snap.num_ch)
+		if (!sp_vi_r0t0_cfg.num_ch)
 			return 0;
 
-		if (snap.num_ch != num_speakers) {
+		if (sp_vi_r0t0_cfg.num_ch != num_speakers) {
 			dev_err(graph->dev,
 				"SP R0T0 is for %u speakers, graph has %u\n",
-				snap.num_ch, num_speakers);
+				sp_vi_r0t0_cfg.num_ch, num_speakers);
 			return -EINVAL;
 		}
 
-		r0t0_sz = APM_SP_TH_VI_R0T0_CFG_PSIZE(snap.num_ch);
+		r0t0_sz = APM_SP_TH_VI_R0T0_CFG_PSIZE(sp_vi_r0t0_cfg.num_ch);
 		pkt = audioreach_alloc_apm_cmd_pkt(r0t0_sz, APM_CMD_SET_CFG, 0);
 		if (IS_ERR(pkt))
 			return PTR_ERR(pkt);
@@ -1895,10 +1970,10 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 		param_data->param_id = PARAM_ID_SP_TH_VI_R0T0_CFG;
 		param_data->param_size = r0t0_sz - APM_MODULE_PARAM_DATA_SIZE;
 
-		r0t0_cfg->cfg.num_ch = snap.num_ch;
-		for (i = 0; i < snap.num_ch; i++) {
-			r0t0_cfg->cfg.r0t0_cfg[i].r0_cali_q24 = snap.r0_cali_q24[i];
-			r0t0_cfg->cfg.r0t0_cfg[i].t0_cali_q6 = snap.t0_cali_q6[i];
+		r0t0_cfg->cfg.num_ch = sp_vi_r0t0_cfg.num_ch;
+		for (i = 0; i < sp_vi_r0t0_cfg.num_ch; i++) {
+			r0t0_cfg->cfg.r0t0_cfg[i].r0_cali_q24 = sp_vi_r0t0_cfg.r0_cali_q24[i];
+			r0t0_cfg->cfg.r0t0_cfg[i].t0_cali_q6 = sp_vi_r0t0_cfg.t0_cali_q6[i];
 			r0t0_cfg->cfg.r0t0_cfg[i].reserved = 0;
 		}
 
@@ -1913,16 +1988,16 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 
 		/* Protection is now active on the DSP */
 		dev_info(graph->dev, "SP active in Normal mode (%u channels)\n",
-			 snap.num_ch);
-		for (i = 0; i < snap.num_ch; i++) {
+			 sp_vi_r0t0_cfg.num_ch);
+		for (i = 0; i < sp_vi_r0t0_cfg.num_ch; i++) {
 			int r0_int, r0_frac;
 
-			r0_int = sp_vi_q24_to_int_frac(snap.r0_cali_q24[i], &r0_frac);
+			r0_int = sp_vi_q24_to_int_frac(sp_vi_r0t0_cfg.r0_cali_q24[i], &r0_frac);
 			dev_info(graph->dev,
 				 "  SP ch%u: R0 %d.%03d ohms, T0 %d.%03d degC\n",
 				 i, r0_int, r0_frac,
-				 snap.t0_cali_q6[i] / 64,
-				 abs((snap.t0_cali_q6[i] % 64) * 1000 / 64));
+				 sp_vi_r0t0_cfg.t0_cali_q6[i] / 64,
+				 abs((sp_vi_r0t0_cfg.t0_cali_q6[i] % 64) * 1000 / 64));
 		}
 	}
 
@@ -2153,8 +2228,7 @@ int audioreach_set_media_format(struct q6apm_graph *graph,
 
 		break;
 	case MODULE_ID_SPEAKER_PROTECTION_VI:
-		rc = audioreach_speaker_protection_vi(graph, module, cfg,
-						      READ_ONCE(sp_operation_mode));
+		rc = audioreach_speaker_protection_vi(graph, module, cfg);
 		if (!rc)
 			rc = audioreach_speaker_protection_vi_static_cfg(graph, module);
 		if (!rc)
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index 780d3df717d0..e60e9c656122 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -9,6 +9,7 @@
 #include "q6dsp-common.h"
 struct q6apm;
 struct q6apm_graph;
+struct thermal_zone_device;
 
 /* Module IDs */
 #define MODULE_ID_WR_SHARED_MEM_EP	0x07001000
@@ -1136,6 +1137,10 @@ u32 audioreach_get_sp_operation_mode(void);
 int audioreach_trigger_sp_calibration(void);
 void audioreach_get_sp_vi_r0t0(long *vals, unsigned int count);
 int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int count);
+int audioreach_sp_register_speaker_map(struct thermal_zone_device * const *tzs,
+				       unsigned int num);
+int audioreach_get_sp_vi_t0(long *vals, unsigned int count);
+int audioreach_add_sp_telemetry_controls(struct snd_soc_component *component);
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch);
diff --git a/sound/soc/qcom/qdsp6/q6apm-dai.c b/sound/soc/qcom/qdsp6/q6apm-dai.c
index f7ac0b455b2d..c9edcc8c72ad 100644
--- a/sound/soc/qcom/qdsp6/q6apm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6apm-dai.c
@@ -20,6 +20,7 @@
 #include <sound/soc-dapm.h>
 #include <asm/div64.h>
 #include <asm/dma.h>
+#include "audioreach.h"
 #include "q6apm.h"
 #include "q6dsp-common.h"
 
@@ -1328,8 +1329,14 @@ static const struct snd_compress_ops q6apm_dai_compress_ops = {
 	.copy		= q6apm_compr_copy,
 };
 
+static int q6apm_dai_component_probe(struct snd_soc_component *component)
+{
+	return audioreach_add_sp_telemetry_controls(component);
+}
+
 static const struct snd_soc_component_driver q6apm_fe_dai_component = {
 	.name		= DRV_NAME,
+	.probe		= q6apm_dai_component_probe,
 	.open		= q6apm_dai_open,
 	.close		= q6apm_dai_close,
 	.prepare	= q6apm_dai_prepare,
diff --git a/sound/soc/qcom/qdsp6/topology.c b/sound/soc/qcom/qdsp6/topology.c
index f9a3e9cf4119..a8fdd73cdecd 100644
--- a/sound/soc/qcom/qdsp6/topology.c
+++ b/sound/soc/qcom/qdsp6/topology.c
@@ -1527,6 +1527,47 @@ static int audioreach_put_sp_r0t0(struct snd_kcontrol *kcontrol,
 	return 1;
 }
 
+/* Live T0 per speaker in Q6 (degC * 64), 0 if it cannot be read */
+static int audioreach_info_sp_t0(struct snd_kcontrol *kcontrol,
+				 struct snd_ctl_elem_info *uinfo)
+{
+	uinfo->type = SNDRV_CTL_ELEM_TYPE_INTEGER;
+	uinfo->count = MAX_SP_VI_SPEAKERS;
+	uinfo->value.integer.min = S32_MIN;
+	uinfo->value.integer.max = S32_MAX;
+
+	return 0;
+}
+
+static int audioreach_get_sp_t0(struct snd_kcontrol *kcontrol,
+				struct snd_ctl_elem_value *ucontrol)
+{
+	audioreach_get_sp_vi_t0(ucontrol->value.integer.value,
+				MAX_SP_VI_SPEAKERS);
+
+	return 0;
+}
+
+static const struct snd_kcontrol_new audioreach_sp_telemetry_controls[] = {
+	{
+		.iface	= SNDRV_CTL_ELEM_IFACE_MIXER,
+		.name	= "Speaker Protection T0",
+		.access	= SNDRV_CTL_ELEM_ACCESS_READ |
+			  SNDRV_CTL_ELEM_ACCESS_VOLATILE,
+		.info	= audioreach_info_sp_t0,
+		.get	= audioreach_get_sp_t0,
+	},
+};
+
+/* Kept apart from the topology SP controls, so FEs have them without it */
+int audioreach_add_sp_telemetry_controls(struct snd_soc_component *component)
+{
+	return snd_soc_add_component_controls(component,
+					      audioreach_sp_telemetry_controls,
+					      ARRAY_SIZE(audioreach_sp_telemetry_controls));
+}
+EXPORT_SYMBOL_GPL(audioreach_add_sp_telemetry_controls);
+
 static int audioreach_control_load_mix(struct snd_soc_component *scomp,
 				       struct snd_ar_control *scontrol,
 				       struct snd_kcontrol_new *kc,
-- 
2.53.0

