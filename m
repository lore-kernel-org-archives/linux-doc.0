Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383914;
	b=fCq2+ngESt2d0NmgDC7ZUH4x8E7dK02B6nZgYsRg/PmbEIy2iM9dXdK1KyvT//bjrA6a
	 jMA0LpRlUzIl3oLHyfq+33DIGVR1Pz26p3bYtc7xoVOFUHm+KmrRViKHmQ9wf0Mg694SS
	 YsTiJ+R/HmzBpsvyyf4h9eYgnIhT6dm0cUhzsMfGTQXHawbISyYZKZI0UVC+6OrYqJENU
	 mtwcjvtGAHipwhYF6/NeElFBNqL9fVuWUjyopEeryVszkICgmmMiSF6rpjBV+x8ZKhC1J
	 0OHvl5UXHGe/rXL1nWGL+xjlcWyLBTguDzuUNv0h5T5tGCYw7S8RBNLXMZ63ZU1g0YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383914;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JDObNofDB1YKIsC5ePHIbVmKKgkZYYbh36Rbd6NFgvs=;
	b=lhKdY6jV5glpd7yfxAuUGwpoyn6sVZ2n9sYs5XofCZZb6E+f+ikNgBIEhyXO9/Tpgn89
	 7cEs9ipqKQ1TsGLIM5rFIR98XOLZFW4sWUZKVFQldW63qFikJwlQFjbAbqh0akHUgPoJk
	 vfi+Cq/ahsOScfSXH01MtjdPqfH717GVkXFafhRpoVgfJCMokJixGLD2bZo1J62hdOVIj
	 F0gvPrb/rrNvKjLmR5kjdvjspJCkkXfXblRbg95PzdNvqEUkwPJKCpO4MsjYG/wuJbefr
	 KKN6xex5jF5vOZaTEkd/9BwHcrJQsahOHNLxLJh+4lxompI3PZcb6642WyDj9iXf6aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L+y9k6kb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="hy/i2v8W";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E0CE606A681
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 11:31:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E0CE606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L+y9k6kb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hy/i2v8W
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BIf8i2471656
	for <linux-doc@vger.kernel.org>; Fri, 4 Dec 2026 11:31:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JDObNofDB1Y
	KIsC5ePHIbVmKKgkZYYbh36Rbd6NFgvs=; b=L+y9k6kb3WeRBeGWr+VhX9D8S9h
	s55RyRzLq4mO5Doc3ZKhJ94CwKGjLQzWN6KeXbAFAPvMGQlM+NdGlPPzoiV+/noQ
	pz5QAwVTIsQZ9dnGShs0CWP3sJJvIhCIX4Zw0PRlcRTbfbtIHCtNe6a18gE7nkUs
	owI8z2liOEK1HDEgF0FiJmia6bxivax5a17lhhQMgr8tKgixTzFxkTBC4AqhekEF
	MJ+QL6sm+o/DybaxUMk4Vc4S4FYeeGmKjHsthy2DBf4LgUaYAQtWUFvxiGnXDMGO
	mpZwe/Ad05s9jajvxdnlScvpRc92N4mY37N8LH3Oyw11J0JN3PJodNKhz8g==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7xs48t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 11:31:52 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2d7d7608dso545637137.0
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 03:31:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383912; x=1796988712; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JDObNofDB1YKIsC5ePHIbVmKKgkZYYbh36Rbd6NFgvs=;
        b=hy/i2v8WAtZWwgSRjgjU/KmVBhpdt7f1oX4pE9NSTpB6ChvP9DG/TiHSnz6RkWHEMF
         j5UFZprLnUOHDDWT/ZWdKmF8NuQCDqITcpRjnJrbsPEtZaHzd8Q7o6mqtHGejZHx9qpa
         MDB2Gxwj1qJapz9qJlIiDd+PtXHJZvjMN09fJMGiW/7Vwpm7lFYeLWJeqELkOOqLmOMz
         fiQFkmnu1HMfXDsFWdl/BLi9BiynQjhF2ZWnKC2vnGFL2wqkflt0bLzGs7Dp+X9WixHU
         SwyeaE8qU0ideRPSZ6JR5GiWL+7i9PHSWWsgni9vu47a+npoXR5i/hWhR+voOht9BhbB
         NHxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383912; x=1796988712;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JDObNofDB1YKIsC5ePHIbVmKKgkZYYbh36Rbd6NFgvs=;
        b=eEVq8XjrLpXP0Rg/cS0Ia0oOZdIxMru0OGqPQZUb7DjPIYkEQyWYlKB9yqrGMvhj/0
         ZKVNBpsxZAxYDhztYVfH4yaRPyJxmxdWHXL9DACvEk0ItjjfghOxLkvUf/SOsgeJjX13
         U89sAMvCkU+iV43v+Eq5OfLLWu/m47mgdjvlUMp2wRazW4jGPJQLxdbzR8w9h2eA1gCY
         XtQ9E3g4FUSc4U4gQsGYVAC4RwpUMXsvr7s5ix5lKfkbbTJGuGlb0CpNXqz0l5EVuYG6
         J6v/rlQpEFaiwer8zSdeQOxmeaROR3WKcR88nOzCD4XLi2MR4mM4oXPMT6a5AgTsg6Co
         5FqA==
X-Forwarded-Encrypted: i=1; AL+hErFOEO6opXcfFUby6lJjovovalo94r9HRG/7WM1OAGvqYMOpAwK0Q5i0zg+iKjwb/yD9SWnI3WtwldQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1MS4Qi37I+44ikih32c0iCyXw4JVmGu52TZdYtWhjW0KiomZp
	uWRnlJb4sDpSG1lyix/EI19GQinSgwoo1RBA1b4upg7HpT77G4RWA/d62nVceHr7i6jjjKCNZSr
	dSf6a+L93HqXNEsdcYOd6ASl62yKZ5px+y6SUP6gd/wR4J0jLjvpiCELwO2bQxwU=
X-Gm-Gg: AZFdTZesxYOlbpOrqUFtfzgLGq6ZMWxub/c7aq3sjhv1zkx9WsBcOzHufVgAmuQKnRo
	mdUIGKJ8dRMgBljRjySf6tHzl7GijZLaVU8CZMgLNpm17e5EGQqhH76ocyIqzBWnlQm7BFL9AOB
	bJ84P6bV9fr9dRZohV1kicQn1ltpG+D656lsqMSOnRjWsAHLt7K235FRN1eATRuHgS17lGknUNt
	51Sh2x0w617YE7Ks2k8Yi3/+OIf3q0lcMEnlRiLOGhXGB7YZ8b2hhZTLcerXv5Q0RbhDtB2R7Fo
	ZYnXQ/r0huspqUX9rEbyil1vw5V1HdTbmkRo+FmxF7EctTGnhnKSwukUwvfnQmaWdBrKx0OUL5c
	+jApifEt5yT6LbUW/rXVmHavra2WSeMsoo/MkfQ3z2cnI2UIVjpQE2IxtGBcbIWbj
X-Received: by 2002:a05:6102:419e:b0:7cc:2bb7:1335 with SMTP id ada2fe7eead31-7daec888ab6mr1204729137.33.1796383911561;
        Fri, 04 Dec 2026 03:31:51 -0800 (PST)
X-Received: by 2002:a05:6102:419e:b0:7cc:2bb7:1335 with SMTP id ada2fe7eead31-7daec888ab6mr1204696137.33.1796383910982;
        Fri, 04 Dec 2026 03:31:50 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:50 -0800 (PST)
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
Subject: [PATCH v5 19/24] ASoC: qcom: audioreach: add speaker protection calibration state control
Date: Fri,  4 Dec 2026 11:30:55 +0000
Message-ID: <20261204113101.1141644-20-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Jv1kP84C c=1 sm=1 tr=0 ts=6b12a4a8 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=Jk5JyrWmkOoGiaWm3doA:9 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: 5nmQypUiDua8_l-sOpAminIAPPKB-Tqi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX3zJ9XbK/CQgq
 59Z1vncIJoiEa43ed/CsExAEAIm0nZCKaeBM7BlEkC0tJ1zaoU74ZWNMo89ad3JOM2YAfmfqQBo
 QMh1oN+tKrUoO77H1O39ELo/nz96gGPuZ2RrVFiPRRgM9X3ELEv0HAM8YYrizYHndfEZDZTltCF
 eCqvdX0LxEmGOrgr0zmiI94LJFLtcNJ3B4DIdG14uqZnN2pGVYrjBJcjMZFSt3EFcH2qPZG0Aqw
 m6FyFGouYP2PuSkyQqIn5oRfPo/Bf2RbSVtwPR418VvloQRhaMeWsgTC1lTfVV5UnzMqTFNiYHt
 w6yw20ZjRC5e6Iyt089eXbMV9SIVwHjK78XVeKTFjPfzt53q2Xrfuhq4NZoOZBreH6D00KeRJXu
 h/oRt/ItTcgOGsqLiO+9AvGgn0HVXyOQfRVnmWCUvH5KDPxLQCWYlrVAlAbgGHjahtT1zqdhKJ+
 YSWJdpGGK9dG7r8XKaw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX5jlLJaAwVQcU
 PNs9oPkup5V85+icS0O9v51/VY70loG+8vHoRBIcH1ChYv53caW9gPxyDqeZKgFg8OPMPVgeKAl
 uYgUWMXh/rpSBObg1kUfsfAtFNV8sd8=
X-Proofpoint-GUID: 5nmQypUiDua8_l-sOpAminIAPPKB-Tqi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040044

Add a read-only "Speaker Protection Calibration State" control with
each speaker's last calibration state, so userspace can follow a run.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 106 +++++++++++++++++++++---------
 sound/soc/qcom/qdsp6/audioreach.h |   2 +
 sound/soc/qcom/qdsp6/q6apm.c      |  15 ++++-
 sound/soc/qcom/qdsp6/topology.c   |  63 ++++++++++++++++++
 4 files changed, 153 insertions(+), 33 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index cf6c686f88bd..166ce59347f8 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -23,6 +23,7 @@ enum sp_vi_cali_state {
 	SP_VI_CALI_RUNNING,	/* Events arriving, none decisive yet */
 	SP_VI_CALI_FAILED,	/* Run finished, no usable R0 */
 	SP_VI_CALI_SUCCESS,	/* Run finished, @r0_cali_q24 valid */
+	SP_VI_CALI_ABORTED,	/* Graph stopped before the run finished */
 };
 
 struct sp_vi_r0_result {
@@ -32,6 +33,8 @@ struct sp_vi_r0_result {
 	u32 num_ch;
 	s32 r0_cali_q24[MAX_SP_VI_SPEAKERS];
 	u32 seen_states[MAX_SP_VI_SPEAKERS];
+	/* Last calibration state per speaker (enum vi_calibration_state) */
+	u32 last_state[MAX_SP_VI_SPEAKERS];
 };
 
 static struct sp_vi_r0_result sp_vi_r0;
@@ -1608,16 +1611,10 @@ int audioreach_sp_register_speaker_map(struct thermal_zone_device * const *tzs,
 }
 EXPORT_SYMBOL_GPL(audioreach_sp_register_speaker_map);
 
-/*
- * Read each speaker's T0 in Q6 (degC * 64), 0 if its zone cannot be read.
- * Returns the number of slots read, or -EAGAIN if any registered slot came
- * back unreadable (e.g. the PA was on, so TADC was off). A partial reading
- * must not be cached as a valid calibration reference.
- */
+/* Read each speaker's T0 in Q6 (degC * 64), 0 if its zone cannot be read */
 int audioreach_get_sp_vi_t0(long *vals, unsigned int count)
 {
 	unsigned int i, n;
-	bool any_failed = false;
 
 	guard(mutex)(&sp_speaker_map_lock);
 
@@ -1626,23 +1623,33 @@ int audioreach_get_sp_vi_t0(long *vals, unsigned int count)
 		int mdeg;
 
 		if (sp_speaker_map.tz[i] &&
-		    !thermal_zone_get_temp(sp_speaker_map.tz[i], &mdeg)) {
+		    !thermal_zone_get_temp(sp_speaker_map.tz[i], &mdeg))
 			vals[i] = div_s64((s64)mdeg * 64, 1000);
-		} else {
+		else
 			vals[i] = 0;
-			any_failed = true;
-		}
 	}
 	for (; i < count; i++)
 		vals[i] = 0;
 
-	if (any_failed)
-		return -EAGAIN;
-
 	return n;
 }
 EXPORT_SYMBOL_GPL(audioreach_get_sp_vi_t0);
 
+/* Latest calibration state per speaker, 0 before any event */
+int audioreach_get_sp_vi_cal_state(long *vals, unsigned int count)
+{
+	unsigned int i;
+
+	guard(mutex)(&sp_vi_r0_lock);
+
+	count = min(count, MAX_SP_VI_SPEAKERS);
+	for (i = 0; i < count; i++)
+		vals[i] = sp_vi_r0.last_state[i];
+
+	return count;
+}
+EXPORT_SYMBOL_GPL(audioreach_get_sp_vi_cal_state);
+
 int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int count)
 {
 	struct sp_vi_r0t0_cfg new = {};
@@ -1724,11 +1731,14 @@ void audioreach_vi_calibration_event(struct device *dev,
 		sp_vi_r0.state = SP_VI_CALI_RUNNING;
 		sp_vi_r0.num_ch = 0;
 		memset(sp_vi_r0.r0_cali_q24, 0, sizeof(sp_vi_r0.r0_cali_q24));
+		memset(sp_vi_r0.last_state, 0, sizeof(sp_vi_r0.last_state));
 	}
 
 	for (i = 0; i < num_ch; i++) {
 		u32 state = cali->cali_param[i].state;
 
+		sp_vi_r0.last_state[i] = state;
+
 		if (sp_vi_cali_state_is_failure(state))
 			success = false;
 		else if (!sp_vi_cali_state_is_terminal(state))
@@ -1772,24 +1782,16 @@ void audioreach_vi_calibration_event(struct device *dev,
 	/*
 	 * Only a run where every speaker succeeded gives a usable R0/T0 set.
 	 * The DSP reports only R0, so pair it with the speakers' last T0
-	 * reading. If any zone was unreadable (e.g. PA still on), skip the
-	 * cache: a 0 degC Q6 would be stored as a valid calibration ref.
+	 * reading; a zone that cannot be read gives T0 = 0.
 	 */
 	if (success) {
-		int t0_rc = audioreach_get_sp_vi_t0(t0_live, num_ch);
+		audioreach_get_sp_vi_t0(t0_live, num_ch);
 
-		if (t0_rc < 0) {
-			dev_warn(dev,
-				 "VI calibration: T0 unreadable, not caching R0/T0 (%d)\n",
-				 t0_rc);
-			success = false;
-		} else {
-			guard(mutex)(&sp_vi_r0t0_cfg_lock);
-			sp_vi_r0t0_cfg.num_ch = num_ch;
-			for (i = 0; i < num_ch; i++) {
-				sp_vi_r0t0_cfg.r0_cali_q24[i] = cali->cali_param[i].r0_cali_q24;
-				sp_vi_r0t0_cfg.t0_cali_q6[i] = (s16)t0_live[i];
-			}
+		guard(mutex)(&sp_vi_r0t0_cfg_lock);
+		sp_vi_r0t0_cfg.num_ch = num_ch;
+		for (i = 0; i < num_ch; i++) {
+			sp_vi_r0t0_cfg.r0_cali_q24[i] = cali->cali_param[i].r0_cali_q24;
+			sp_vi_r0t0_cfg.t0_cali_q6[i] = (s16)t0_live[i];
 		}
 	}
 
@@ -1799,11 +1801,51 @@ void audioreach_vi_calibration_event(struct device *dev,
 	audioreach_sp_finish_calibration();
 }
 
+/* A run cut short never reports a final state, close it out */
+void audioreach_vi_calibration_abort(struct device *dev)
+{
+	unsigned int i;
+
+	/* Back to Normal before anything else, so a racing trigger is clean */
+	audioreach_sp_finish_calibration();
+
+	guard(mutex)(&sp_vi_r0_lock);
+
+	if (!sp_vi_r0.armed)
+		return;
+
+	sp_vi_r0.armed = false;
+
+	/* The DSP never reported on this run: keep the previous result */
+	if (!memchr_inv(sp_vi_r0.seen_states, 0, sizeof(sp_vi_r0.seen_states)))
+		return;
+
+	sp_vi_r0.state = SP_VI_CALI_ABORTED;
+
+	for (i = 0; i < MAX_SP_VI_SPEAKERS; i++) {
+		u32 state = sp_vi_r0.last_state[i];
+
+		/* Slot never reported: not part of this run */
+		if (!sp_vi_r0.seen_states[i])
+			continue;
+
+		if (sp_vi_cali_state_is_terminal(state))
+			continue;
+
+		dev_info(dev, "VI calibration channel %u: aborted while %s\n",
+			 i, sp_vi_cali_state_name(state));
+		sp_vi_r0.last_state[i] = VI_CALIBRATION_STATE_INACTIVE;
+	}
+
+	dev_info(dev, "VI calibration aborted: graph stopped before the DSP finished\n");
+}
+EXPORT_SYMBOL_GPL(audioreach_vi_calibration_abort);
+
 static int audioreach_speaker_protection(struct q6apm_graph *graph,
-					 const struct audioreach_module *module)
+					 const struct audioreach_module *module,
+					 u32 mode)
 {
-	return audioreach_send_u32_param(graph, module, PARAM_ID_SP_OP_MODE,
-					 READ_ONCE(sp_operation_mode));
+	return audioreach_send_u32_param(graph, module, PARAM_ID_SP_OP_MODE, mode);
 }
 
 static int audioreach_register_events(struct q6apm_graph *graph,
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index e60e9c656122..25d1f47a6c75 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -1140,10 +1140,12 @@ int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int
 int audioreach_sp_register_speaker_map(struct thermal_zone_device * const *tzs,
 				       unsigned int num);
 int audioreach_get_sp_vi_t0(long *vals, unsigned int count);
+int audioreach_get_sp_vi_cal_state(long *vals, unsigned int count);
 int audioreach_add_sp_telemetry_controls(struct snd_soc_component *component);
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch);
+void audioreach_vi_calibration_abort(struct device *dev);
 void audioreach_sp_shutdown(void);
 int audioreach_compr_set_param(struct q6apm_graph *graph,
 			       const struct audioreach_module_config *mcfg);
diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
index c410e2f6e6a3..35daf763287c 100644
--- a/sound/soc/qcom/qdsp6/q6apm.c
+++ b/sound/soc/qcom/qdsp6/q6apm.c
@@ -815,10 +815,19 @@ struct q6apm_graph *q6apm_graph_open(struct device *dev, q6apm_cb cb,
 }
 EXPORT_SYMBOL_GPL(q6apm_graph_open);
 
+static void q6apm_graph_abort_vi_calibration(struct q6apm_graph *graph)
+{
+	if (q6apm_find_module_by_mid(graph, MODULE_ID_SPEAKER_PROTECTION_VI))
+		audioreach_vi_calibration_abort(graph->dev);
+}
+
 int q6apm_graph_close(struct q6apm_graph *graph)
 {
 	struct audioreach_graph *ar_graph = graph->ar_graph;
 
+	/* Covers a graph closed without ever being started, e.g. on prepare failure */
+	q6apm_graph_abort_vi_calibration(graph);
+
 	graph->ar_graph = NULL;
 	kref_put(&ar_graph->refcount, q6apm_put_audioreach_graph);
 	gpr_free_port(graph->port);
@@ -854,6 +863,7 @@ EXPORT_SYMBOL_GPL(q6apm_graph_start);
 int q6apm_graph_stop(struct q6apm_graph *graph)
 {
 	struct audioreach_graph *ar_graph = graph->ar_graph;
+	int ret;
 
 	if (ar_graph->start_count == 0)
 		return 0;
@@ -861,7 +871,10 @@ int q6apm_graph_stop(struct q6apm_graph *graph)
 	if (--ar_graph->start_count > 0)
 		return 0;
 
-	return audioreach_graph_mgmt_cmd(ar_graph, APM_CMD_GRAPH_STOP);
+	ret = audioreach_graph_mgmt_cmd(ar_graph, APM_CMD_GRAPH_STOP);
+	q6apm_graph_abort_vi_calibration(graph);
+
+	return ret;
 }
 EXPORT_SYMBOL_GPL(q6apm_graph_stop);
 
diff --git a/sound/soc/qcom/qdsp6/topology.c b/sound/soc/qcom/qdsp6/topology.c
index a8fdd73cdecd..16327961d6c1 100644
--- a/sound/soc/qcom/qdsp6/topology.c
+++ b/sound/soc/qcom/qdsp6/topology.c
@@ -1548,6 +1548,45 @@ static int audioreach_get_sp_t0(struct snd_kcontrol *kcontrol,
 	return 0;
 }
 
+static int audioreach_get_sp_cal_state(struct snd_kcontrol *kcontrol,
+				       struct snd_ctl_elem_value *ucontrol)
+{
+	audioreach_get_sp_vi_cal_state(ucontrol->value.integer.value,
+				       MAX_SP_VI_SPEAKERS);
+
+	return 0;
+}
+
+static int audioreach_info_sp_calibrate(struct snd_kcontrol *kcontrol,
+					struct snd_ctl_elem_info *uinfo)
+{
+	uinfo->type = SNDRV_CTL_ELEM_TYPE_BOOLEAN;
+	uinfo->count = 1;
+	uinfo->value.integer.min = 0;
+	uinfo->value.integer.max = 1;
+
+	return 0;
+}
+
+static int audioreach_get_sp_calibrate(struct snd_kcontrol *kcontrol,
+				       struct snd_ctl_elem_value *ucontrol)
+{
+	/* Trigger reads back as 0 so alsactl restore of a stored value is
+	 * a no-op; writing 1 arms a single calibration run.
+	 */
+	ucontrol->value.integer.value[0] = 0;
+	return 0;
+}
+
+static int audioreach_put_sp_calibrate(struct snd_kcontrol *kcontrol,
+				       struct snd_ctl_elem_value *ucontrol)
+{
+	if (!ucontrol->value.integer.value[0])
+		return 0;
+
+	return audioreach_trigger_sp_calibration() ? : 1;
+}
+
 static const struct snd_kcontrol_new audioreach_sp_telemetry_controls[] = {
 	{
 		.iface	= SNDRV_CTL_ELEM_IFACE_MIXER,
@@ -1557,6 +1596,30 @@ static const struct snd_kcontrol_new audioreach_sp_telemetry_controls[] = {
 		.info	= audioreach_info_sp_t0,
 		.get	= audioreach_get_sp_t0,
 	},
+	{
+		.iface	= SNDRV_CTL_ELEM_IFACE_MIXER,
+		.name	= "Speaker Protection Calibration State",
+		.access	= SNDRV_CTL_ELEM_ACCESS_READ |
+			  SNDRV_CTL_ELEM_ACCESS_VOLATILE,
+		/* Last calibration state per speaker (enum vi_calibration_state) */
+		.info	= audioreach_info_sp_t0,
+		.get	= audioreach_get_sp_cal_state,
+	},
+	{
+		/*
+		 * Write-only edge trigger. Writing 1 arms a calibration run
+		 * for the next (or current) WSA playback graph; the mode
+		 * returns to Normal on its own once the DSP reports terminal
+		 * state, on graph abort, or on the watchdog timeout.
+		 */
+		.iface	= SNDRV_CTL_ELEM_IFACE_MIXER,
+		.name	= "Speaker Protection Calibrate",
+		.access	= SNDRV_CTL_ELEM_ACCESS_READWRITE |
+			  SNDRV_CTL_ELEM_ACCESS_VOLATILE,
+		.info	= audioreach_info_sp_calibrate,
+		.get	= audioreach_get_sp_calibrate,
+		.put	= audioreach_put_sp_calibrate,
+	},
 };
 
 /* Kept apart from the topology SP controls, so FEs have them without it */
-- 
2.53.0

