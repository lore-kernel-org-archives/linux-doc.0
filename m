Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383903;
	b=RSM9LiE2KuQQyfrhFunr7QplySp5Q7CPIf6ye/7qP7BWRpNyCznXPRbil/GQjbCZTwc1
	 9mEFW6JbzPJYwFhgewXXQuikSwTtDYliBJ5WrBIqrE0maTA07Eew/QXIgkdIIuqlrv0eg
	 93AkOB8BXvfUBo2VTbZDromiUzhwxbizcb3AwpxedlwDFXGyVZQKcPzfYz4rgQ/GfCraY
	 bZQWPx5F32oC/5lzfaJ8EyCmwUFBLJFicONn41i48SPU+gNK8rGv6VzDDfjHap5cMEvGG
	 Ipiqm2U4qBT2zHoqtVxKTv30bYOYCUzO8QS4+SFIaTFOwiFDqekwBQCJUWu6dU/PSqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383903;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VeNCnVlQIalUSPQmHj0YhvT5xOZPpGH7FS+9Ev44tBg=;
	b=3vjIkBdfpyDXNQ99R0jKcrZqMBKRFTXjBONGZJhhiU9cDF3XKHbL5fNOIZ/xSa0gsF6s
	 MPkwkyvpXSQAWtXHc+Il0lEL30KHR7L/ODkn8glBlauiGN+lNGPnG+vC1tzderJC7EZvz
	 3RhqRFfZL7axTT0W65TVr6a2CDaMnwhv5NgGEhUmDweaBMy8O0lMoyr3teVL1SRb08zBb
	 XB2kRFSjw4wQ/VvuasVWXKEZXBhneEvSjpuQhQVOyUMsJDaFBf/CuLK64PACMDZll5bgE
	 J9Lx6Oy3kh/FmuGhD9hwoSLbqcSGs1cj6OVNrD1iWR9VivnpBhgiA3SCgT/1mQtcT+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QLtlrZFK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TyJxU0gJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE43860A382F
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 11:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE43860A382F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QLtlrZFK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TyJxU0gJ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BHwjx3128473
	for <linux-doc@vger.kernel.org>; Fri, 4 Dec 2026 11:31:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=VeNCnVlQIal
	USPQmHj0YhvT5xOZPpGH7FS+9Ev44tBg=; b=QLtlrZFKcfzBRg9sXJPaoJlRG3K
	Q2tWzq9PtBkV6t+raNut4XMVL2sgIWDSkWSK0lXp8JTtLYJbYcokYTbHW+hrJPaF
	zShtjfx0ldmu7N4CFLKp5JoBlid4JgXuL0WHGHh360rxWPsprmXps52LIBzv6GYs
	OuJU/9ibhQjZFeXpP256ojk9OSejdbdJbSQMR9k2bxHdi7Ewv40QUu+uYsnONqm5
	0oQpE9mAGrVfRyCRiSqcIiB787fPgsr4p4bSoQEsOP2Mh7rL7b33BZiU3Cd5EH1p
	ZSJoSwBf52fGxeInMa21F7+Et2nZAy68KZJEGVz3LCKQVxnHvnak7rIajew==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7uh36a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 11:31:42 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e0e6de971so130244241.3
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 03:31:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383901; x=1796988701; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VeNCnVlQIalUSPQmHj0YhvT5xOZPpGH7FS+9Ev44tBg=;
        b=TyJxU0gJIQucLwYcj//sFfw9wzvy/585rAEHU6nHRr32yfNo2IRfLDVO5Sh6v6y51u
         Hs4TJ0CtXMPngiUc4GxzIimqTlbcFaOqfPbqyXY8n8F0+j++r1zHwhqg0hla8XHY/0TL
         NnaSjot9/gNV5BJMicE6S7iE83qQ0zmIg/czBD0hBOawqqEnWBR7QorYB4tR9Gk4rGzv
         zdDKQAsamKGlgEX3+CXzxAPKMPAQHgg3xRLhxc262K4S/bXpxJuD4zljZFjP0wvVRixq
         9ZJ/uEkcegAiUOOQ7/xpcL5raobxnoWwQ0qwbfkEIX6ZseooOb8/k3bNwqAl7wEau/E3
         AU5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383901; x=1796988701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VeNCnVlQIalUSPQmHj0YhvT5xOZPpGH7FS+9Ev44tBg=;
        b=hA921Q72R2qNBlCiQnDxWjbt6QqHk9tuBc2+s1Ud8qkvbRLGuSlRRjFdPYYZ6ZL8nl
         f5oycKEX5oHLK2Tg1b/C74pvntBpXyRqgLWgqMy7T8lvCvbv5tK/lf/J6rJuRaynw/2V
         tP9JzPPFuTHsC3rUHA13jXm+qq1iUB89KO3qMc1yuDIwd1nntYeKVfKFXGR13hrC/dM6
         J2eXPYROmtUAWaaojejWycJTb+srAa/0lpSWb7UTF31E7qChRluQFwDuNm4M/y1ex0GU
         +fC8u8EWeVeeIdxgm05sDFFhtL1lYVm2dkzUXPIUTLaaII3Kh5700AfEiz1cIqYe10TY
         SN7Q==
X-Forwarded-Encrypted: i=1; AL+hErG4yUqwrddVkYkAg1j523PChIyHo+3ltedgJN5WZeE9iHNzJr2S+FYm6XhoI9za2kPCserHZIMFtoM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/eE62sqvFIEuYhF/2KvSQQMtIBQFoccrDyZTQ2p/U7OIpBFPv/
	MgPdvm+eGxbxB5VYTmCIIxK/xTuIDaLV9iu0qM3HFbCkrSaPGg3iouh4ikboBCkCiLl9gzl1NVe
	SuQztZS9DPsBaO/IfRmK/0Ek/CNGENpdkT3ZuuiTmOMgVTphUi0PK6QyB0LRBk5o=
X-Gm-Gg: AZFdTZf1XeCodQ8qiRrfSJEpa8/1ivOlM8pZjI0opQuTGX39CJ5Ou2d0iMIGb6zC+q9
	lKxCni2x33oNdObP5OkekC3UsJKDXrBGI35Q820bjE4CKdTxmTR0J7K+HqL5DMRz9FID81MLxf3
	4QoEcl9CzC6O77MNnI5G7QrULg4BzTtK9oCQw87e97r0nU+P72aYQMnQGG1xakLb83Go3VNgsPa
	xUrgKrGNQEY72EGCt89/1c6vWCFNSZqVT79VTcFzYyL8NPVGmoQS7alX7rh9+2wbFN3YzDQRx+2
	SkdX3R5lGC+ybLe84rzyguYHm+3KKEgCcIWGX421bCP3ST35SKD0gnQVXTW+xGTMqEvRtPWSCVv
	DxwZj2N7Zf69rHjufNni4mlWZAJ1ExcmVueJtzstXOLSTAdJ/TUx4jVRNTd5lGcnM
X-Received: by 2002:a05:6102:c0e:b0:7c2:635a:4f4b with SMTP id ada2fe7eead31-7daec8a410fmr1125596137.29.1796383900972;
        Fri, 04 Dec 2026 03:31:40 -0800 (PST)
X-Received: by 2002:a05:6102:c0e:b0:7c2:635a:4f4b with SMTP id ada2fe7eead31-7daec8a410fmr1125574137.29.1796383900459;
        Fri, 04 Dec 2026 03:31:40 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:39 -0800 (PST)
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
Subject: [PATCH v5 12/24] ASoC: qcom: audioreach: cache VI calibration results per speaker
Date: Fri,  4 Dec 2026 11:30:48 +0000
Message-ID: <20261204113101.1141644-13-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: Cvkmz96tNO_f4lRfOPUnZ41m2umZBNm5
X-Authority-Analysis: v=2.4 cv=fo9J914f c=1 sm=1 tr=0 ts=6b12a49e cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=9ZV4jQrK44SIZejVWmoA:9 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX1vP3SHHuPyp5
 bQWCeafgx7QmdLBGLdv1pyw4JkxV9trInSiMRSEH3DBRX2H2iv2kPVgoROG6C89qnwHsbPAaRqt
 krVIYyqco+xSYZCAUTPtIIA/wWuaPlmsa6XvyB4EyWjarI6CKKudCPRzE5Pl+P8pCN6ZYtI8zpj
 4ubw8iNv2L6tgE4ZB8nAApnJfzmT0hnJfKwhVMLXdvq1agGJyIGv9Ey5X1av0QA5kJz9i2dQbYU
 ObWsdiKPm8BbXXhYdbDhSvTS7a6eRi/KCqxaY6Oqxrntkk+h3NfGdn53nvKredrVN31DsQStV/n
 QuxBUl+MFmDzVr4F4h53pQxoYMsqngx5IdF8/tJUlxpEzA8keoK/GHTzLXiiUZaMNVYbKzzhjel
 YteNjY+xVyGty+VFLVZlDzLJT86mQStfL4TvvmDmTUJrzgwDrGWefZIsBVnDGq3p5UJqR3cc4j5
 ftbBpx2Ubrfn5MdjKTw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX8RSp0SRK2Zto
 o+jhvCRCMHfpcXHsWdAZd0yFMJ8rip4RwtmGasfqUDmNz2NZ2TVBejik5Sddh3QGCykuzJ8L7u3
 Z35dRcCGXYNMMsA+4mq0azOrYW+2Gyg=
X-Proofpoint-GUID: Cvkmz96tNO_f4lRfOPUnZ41m2umZBNm5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 suspectscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040044

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The VI module reports EVENT_ID_VI_PER_SPKR_CALIBRATION every frame for
the whole run, which lets the earlier simple handler flood the log and
drop the measured resistance.

Keep a per-speaker cache (R0 and seen-states bitmap) protected by a
mutex, log each state once per speaker, and record the measured R0
once every speaker has reached a terminal state. Log R0 for a
successful speaker at info level and for a failed one as out of range.

The cache carries an explicit "armed" flag that is set at the start
of each configure of the VI module. The first event of a run clears
the previous result, so a graph prepared and stopped before the DSP
reports -- for example a sound server probing the PCM after a
calibration -- does not wipe a successful result. Turn the
pre-existing state names into an sp_vi_cali_state_name() helper and
add a Q24 formatter for the log output.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 134 +++++++++++++++++++++++++++++-
 1 file changed, 130 insertions(+), 4 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index c7444f8598c8..a187e0b13633 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -2,6 +2,7 @@
 // Copyright (c) 2020, Linaro Limited
 
 #include <linux/kernel.h>
+#include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/soc/qcom/apr.h>
 #include <sound/soc.h>
@@ -12,6 +13,25 @@
 #include "q6apm.h"
 #include "audioreach.h"
 
+enum sp_vi_cali_state {
+	SP_VI_CALI_IDLE,	/* Not calibrating */
+	SP_VI_CALI_RUNNING,	/* Events arriving, none decisive yet */
+	SP_VI_CALI_FAILED,	/* Run finished, no usable R0 */
+	SP_VI_CALI_SUCCESS,	/* Run finished, @r0_cali_q24 valid */
+};
+
+struct sp_vi_r0_result {
+	/* Set when a calibration run is armed, cleared when it ends */
+	bool armed;
+	enum sp_vi_cali_state state;
+	u32 num_ch;
+	s32 r0_cali_q24[MAX_SP_VI_SPEAKERS];
+	u32 seen_states[MAX_SP_VI_SPEAKERS];
+};
+
+static struct sp_vi_r0_result sp_vi_r0;
+static DEFINE_MUTEX(sp_vi_r0_lock);
+
 /* SubGraph Config */
 struct apm_sub_graph_data {
 	struct apm_sub_graph_cfg sub_graph_cfg;
@@ -1436,20 +1456,116 @@ static int audioreach_gain_set(struct q6apm_graph *graph,
 	return q6apm_send_cmd_sync(graph->apm, pkt, 0);
 }
 
+static bool sp_vi_cali_state_is_failure(u32 state)
+{
+	return state == VI_CALIBRATION_STATE_FAILED ||
+	       state == VI_CALIBRATION_STATE_VI_WAIT_TIMED_OUT;
+}
+
+static bool sp_vi_cali_state_is_terminal(u32 state)
+{
+	return state == VI_CALIBRATION_STATE_SUCCESS ||
+	       sp_vi_cali_state_is_failure(state);
+}
+
+#define SP_VI_CALI_UNKNOWN_STATE_BIT	(VI_CALIBRATION_STATE_LOW_VI + 1)
+
+static const char *sp_vi_cali_state_name(u32 state)
+{
+	static const char * const names[] = {
+		[VI_CALIBRATION_STATE_INCORRECT_OP_MODE] = "not in calibration mode",
+		[VI_CALIBRATION_STATE_INACTIVE]		= "inactive",
+		[VI_CALIBRATION_STATE_WARMUP]		= "warming up",
+		[VI_CALIBRATION_STATE_INPROGRESS]	= "in progress",
+		[VI_CALIBRATION_STATE_SUCCESS]		= "success",
+		[VI_CALIBRATION_STATE_FAILED]		= "failed, R0/T0 out of range",
+		[VI_CALIBRATION_STATE_WAIT_FOR_VI]	= "waiting for V/I",
+		[VI_CALIBRATION_STATE_VI_WAIT_TIMED_OUT] = "failed, timed out waiting for V/I",
+		[VI_CALIBRATION_STATE_LOW_VI]		= "V/I level too low",
+	};
+
+	if (state >= ARRAY_SIZE(names) || !names[state])
+		return "unknown";
+
+	return names[state];
+}
+
+static int sp_vi_q24_to_int_frac(s32 val, int *frac)
+{
+	*frac = (int)(((s64)(val & 0xffffff) * 1000) >> 24);
+
+	return val >> 24;
+}
+
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch)
 {
+	bool decisive = true;
+	bool success = true;
 	unsigned int i;
+	u32 bit;
 
 	/* A payload with no entries gives no new information */
 	if (!num_ch)
 		return;
 
-	/* Raised every frame; keep the per-event log at debug level */
-	for (i = 0; i < num_ch; i++)
-		dev_dbg(dev, "VI calibration channel %u: state %u\n",
-			i, cali->cali_param[i].state);
+	guard(mutex)(&sp_vi_r0_lock);
+
+	if (!sp_vi_r0.armed)
+		return;
+
+	/* First event of this run: drop the previous result */
+	if (!memchr_inv(sp_vi_r0.seen_states, 0, sizeof(sp_vi_r0.seen_states))) {
+		sp_vi_r0.state = SP_VI_CALI_RUNNING;
+		sp_vi_r0.num_ch = 0;
+		memset(sp_vi_r0.r0_cali_q24, 0, sizeof(sp_vi_r0.r0_cali_q24));
+	}
+
+	for (i = 0; i < num_ch; i++) {
+		u32 state = cali->cali_param[i].state;
+
+		if (sp_vi_cali_state_is_failure(state))
+			success = false;
+		else if (!sp_vi_cali_state_is_terminal(state))
+			decisive = false;
+
+		bit = BIT(min_t(u32, state, SP_VI_CALI_UNKNOWN_STATE_BIT));
+		if (!(sp_vi_r0.seen_states[i] & bit)) {
+			sp_vi_r0.seen_states[i] |= bit;
+			dev_info(dev, "VI calibration channel %u: %s\n",
+				 i, sp_vi_cali_state_name(state));
+		}
+	}
+
+	if (!decisive)
+		return;
+
+	sp_vi_r0.armed = false;
+	sp_vi_r0.state = success ? SP_VI_CALI_SUCCESS : SP_VI_CALI_FAILED;
+	sp_vi_r0.num_ch = num_ch;
+
+	for (i = 0; i < num_ch; i++) {
+		int r0_int, r0_frac;
+
+		if (cali->cali_param[i].state == VI_CALIBRATION_STATE_FAILED) {
+			r0_int = sp_vi_q24_to_int_frac(cali->cali_param[i].r0_cali_q24,
+						       &r0_frac);
+			dev_warn(dev, "VI calibration channel %u: R0 %d.%03d ohms out of range\n",
+				 i, r0_int, r0_frac);
+			continue;
+		}
+		if (sp_vi_cali_state_is_failure(cali->cali_param[i].state))
+			continue;
+
+		sp_vi_r0.r0_cali_q24[i] = cali->cali_param[i].r0_cali_q24;
+
+		r0_int = sp_vi_q24_to_int_frac(sp_vi_r0.r0_cali_q24[i], &r0_frac);
+		dev_info(dev, "VI calibration channel %u: R0 %d.%03d ohms (Q24 %d)\n",
+			 i, r0_int, r0_frac, sp_vi_r0.r0_cali_q24[i]);
+	}
+
+	dev_info(dev, "VI calibration complete: %s\n", success ? "success" : "failed");
 }
 
 static int audioreach_speaker_protection(struct q6apm_graph *graph,
@@ -1489,6 +1605,14 @@ static int audioreach_register_events(struct q6apm_graph *graph,
 	return rc;
 }
 
+static void audioreach_arm_vi_calibration(void)
+{
+	guard(mutex)(&sp_vi_r0_lock);
+
+	sp_vi_r0.armed = true;
+	memset(sp_vi_r0.seen_states, 0, sizeof(sp_vi_r0.seen_states));
+}
+
 static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 					    const struct audioreach_module *module,
 					    const struct audioreach_module_config *mcfg)
@@ -1516,6 +1640,8 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 		return -EINVAL;
 	}
 
+	audioreach_arm_vi_calibration();
+
 	rc = audioreach_register_events(graph, module);
 	if (rc)
 		return rc;
-- 
2.53.0

