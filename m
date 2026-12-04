Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383907;
	b=nQFj5lNM+7OhvDj1eiaWvDbAyc2UiaVEU9YYKHws1wz837E+91VhLxQch8rF8XgGXKC/
	 QG8VYzUFU5dbeOVdSvvXhiQOT9DBlGfPJNLVKLkB3BnXdPwsfZNU+xFBUDAPUHKAOkM7/
	 c/CLlQW1Nn5PNYf2iJUyZ4ejeQPRDYh/GsF4AGcU5s07a8DTv5LJBqeUozfFra5XpwrAY
	 hB1cpR5emGCVeWpvYj3En8FRQRnnV6MyAWnGSJleNiOepsgq0us+dDMRrbUBLpKlwh2bI
	 N1SDZBfYzp7YDmOc9mbCxx98gnGUe5rkWUgQ/TWYI5Xx0gk/00nx3dB4zuCkLLSSnGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383907;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gDoTw0U0beLwxXMq3XFQL3kP8mqiHtynLdl+c0GA+rU=;
	b=mGdmH5x5zKD06M9jL7AGPfznsRds+lncpX9mHE4pWr9z0ST87kJEcdwmBT4XnOSCRyGn
	 evTkDusX4cvEkAUx7W9Xkl+I0K/br+OREh/MA5vm4GMmysbzcEXmbKEPBAtVcMrwVSj+x
	 2I+lR2Ef2UYGt0rG1/J63PW1iMEuCbmSEKBMxze1Xt4pUbNJ9ueBT5iOF7KeAWAdGSmRS
	 s9R2NNUsFdnx42hWBoM5LeOlaeyDcyIm93Zs3G+D6oJPaBB3k7ky9bkCkXr+IvfEmZsEB
	 OigR1Ib/M/u+q0hSC3u/cDZLNhnjjOdS1b1qEsfKehbLrnUb4MCoHtDjnxYS9FqTBng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLDMsXgE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jpviDniY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE94E606A690
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 11:31:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE94E606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLDMsXgE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jpviDniY
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BIcuN241179
	for <linux-doc@vger.kernel.org>; Fri, 4 Dec 2026 11:31:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=gDoTw0U0beL
	wxXMq3XFQL3kP8mqiHtynLdl+c0GA+rU=; b=HLDMsXgEg7e1Hr9AzuGy5TsolKZ
	Kkl7xgL1inPSxpMov0R3pm49OU1Nz6Q+BLRUm0gIZ73s0ieZPvviQThrhCNoaw1K
	OIIUD3BwdlkHc8MoD2C38+S+6Q34biiRimC2E3f8rt9VgzdecnWOhBhoI6Z3AM8l
	F6bH53g3TuRVbKWnjUBdDeTYIC4Iy9O2F2B2Lqt93SYCdR42iCt3QgdDO1aZu6SI
	MvxhtJFVIqEbaglpHewcL1c09OBtdhB8Ahq8phHUoacNuu+1IqZOuDI0211/hXmx
	R+hUf/ODclWTZbYC9fL/otQGivnsk8plgz3/2KUH+szYOtgOg6/U471BnfA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7w94ac-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 11:31:45 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-944138ed63fso102694385a.3
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 03:31:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383905; x=1796988705; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gDoTw0U0beLwxXMq3XFQL3kP8mqiHtynLdl+c0GA+rU=;
        b=jpviDniYmgxYJY1rthqoM/JAwJnm8YV0ItQ9rC5nUFs6JzVROYxxoc87E2O+YeUdcH
         EXP3R3CyTcbggiKJoImCkdZYmOjKAM1iA7bXQQAftUpsyAEAxwOHyrUz419d1U1qH5+h
         hUZ7yVVMX2k3BGy7y77xr9wSnVeqrvdX1+r/apwBt9KXgyCVwLCtoLctRTjlArIkw0WQ
         EaEvHRDX9OHotro/tG+9Cyun5UDy9+l/2aJgPnRSVD9R1TMVK7er1uijg5ic3oRF1vJo
         T6776unvWRvSx43gsGWc2OjOeQEJrEfgHkDnJch/w/4eLCmPrR7RMknV36ie/0PDfcJJ
         /xRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383905; x=1796988705;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gDoTw0U0beLwxXMq3XFQL3kP8mqiHtynLdl+c0GA+rU=;
        b=tPA0mA6v5x8uTsiz8e5DkHpkouQn69IoD3hhGZrL/eZIVmUKs0KgwUdPl1H6Pi4rpP
         dbh0W5pRzs9+ggW/nkEGcTgnhquQen2mV78hyiANBb5AOT4/ItEM97459WPZyuYgDzsM
         E4MW/NDshX/z38UTOQ8kgXtAKrnH932P594kxwv5giZKyFo2OKWK957N9l5Hdo/iYJgC
         qysAke3bs9UaMR9M9yKAk9QG+POflD8WwDa0E9nk+SpYGCAHZYvhEGSRhE4uTA7iK3RT
         kY2hQ148491nH3U9Mr6Nr1dOtxKAE9Tl4a1qpxERx0FvwJPJv2W7tKi7e1m9VDkY4oKS
         5Tsg==
X-Forwarded-Encrypted: i=1; AL+hErEVgHCFgcMZNm3j/1BEMkeb5+2fMwPWRGyF3sEgj5Ju6us80eODQXvjb7d+QuFhNrpZpIFKjj9b95s=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Z+YvVNgFLIa0nqN3FiUWABj64nEHtrCgmm/m7G8ehEDzBOng5
	MeCdJQ0WXWw0zvzt7cHFQGyR0LGEe3+/juOjLgFsOMUdDLj8YtyWTbFDq30fhz6oDy19VfiB2vy
	7sgS1sp14eOiBRjggDpsIfhKl3USuZ6gmUiFrzrrdSFF+jOvQil3mKTfuCKVPAJA=
X-Gm-Gg: AZFdTZdCCEJEgHbdc3Tmib0qlldZweSUVZpfmd/VjgMRDD1wZITR9s2ZvnYf8yhl3/L
	+6K+38owA98q/l/6Ei5J2LI0VxY+FeIo5gwnbcZuM8xlPTAfABX1Md49pnh6tR6SHo8mBS35pHZ
	dEykCRFNUHuJqH/UUBCOUbkPz6vCWS4ipDyoo4A29dlK2/3cq3NhEwhfV+TF4hBAC+DYN7znyIk
	QOheP4y1breoqEADX/HRyuDxo3aBrlPu6SVdWY6DO0BPVvMtjgmSHkia4iF2lJWsRwfpuLRPYaU
	4Gh69ydHzxJGws1/4fJsEZgfjgTnwFhjdH6O3EMvilGtPz2vd/87BUY2bG4eYRLKlNX3ZhLt0Qi
	EyKjiUHZhI+yFFAGQ9PyPieYhm11zUlXHfEiBIb4X7qVeDDqduHzJi97UbDAZZy4n
X-Received: by 2002:a05:620a:459e:b0:949:70ec:7e9d with SMTP id af79cd13be357-94a827ee0ecmr246016885a.14.1796383904370;
        Fri, 04 Dec 2026 03:31:44 -0800 (PST)
X-Received: by 2002:a05:620a:459e:b0:949:70ec:7e9d with SMTP id af79cd13be357-94a827ee0ecmr246012285a.14.1796383903693;
        Fri, 04 Dec 2026 03:31:43 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:42 -0800 (PST)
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
Subject: [PATCH v5 14/24] ASoC: qcom: audioreach: send cached R0/T0 to the VI module in normal mode
Date: Fri,  4 Dec 2026 11:30:50 +0000
Message-ID: <20261204113101.1141644-15-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX24ukBm4U9uTy
 Rd6/MoSg0+9CEIS3qgdX/yes4fbGbZzjM2/FfYSMmMgH7AxDPKu0BmZOUPR72oBwkybxE7xmNFW
 Sg78aLphB16VKxsVljTeobeJA36j1dlaP4/7P8nSzuMZiFSU8ODzsWBl/1wrY5um6/fqjnOJheV
 63/QWA5ixY/5f88MykHiSPb84q20WQBeohOeDoefB6V19S/iPI52r4ejur0y6ksWPxSo11dwPmO
 7YGXtvW59LIVavxtFjT4qcGuG7nI1HoU7zC/tYrTZ3Oftmili+VK3BmS23pqTskRdZepyfc+NKe
 2o+VgTg9NGW4mLYiNt3GSdwPV/+abbr4+Et+qeCyY1FODsM+t4cUwp3PHo+hBT8S6Rp83ooSUVv
 7KybgpDgkVkcCgO9W9+arXuc4OeWgc8E1xHSLmcDWGQJe6fRiz7cQA44BmZ0b31S9iaNq3k6a/b
 cOLnJOowj+Lb4rY/2UQ==
X-Authority-Analysis: v=2.4 cv=S55MU4sP c=1 sm=1 tr=0 ts=6b12a4a1 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=Mwi3BovQvHUnjdVep3oA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX/w5wbX9KcOx8
 WBkLFLQtacftLdCd9LmtnGdDWomwV22o+uyX94c7heA8ezVw5kLo2f8mCUQ7mUOIb3t2oMA+nyw
 5gXV7PKetdJoFDv0vckvc3Ai6UsvAwQ=
X-Proofpoint-GUID: AXKvp9bosJkM3Vg8mtXPvF--kNX9gzbA
X-Proofpoint-ORIG-GUID: AXKvp9bosJkM3Vg8mtXPvF--kNX9gzbA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 malwarescore=0 adultscore=0 priorityscore=1501
 impostorscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

In normal mode the VI module needs each speaker's calibrated resistance
and temperature, otherwise thermal protection has no reference.

Send the stored values with PARAM_ID_SP_TH_VI_R0T0_CFG in normal mode
and store the result of each successful calibration. Values written
from userspace are range checked, and a graph whose speaker count does
not match the stored set is refused instead of being partly configured.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 211 ++++++++++++++++++++++++++----
 sound/soc/qcom/qdsp6/audioreach.h |  21 +++
 sound/soc/qcom/qdsp6/q6apm.c      |   2 -
 3 files changed, 206 insertions(+), 28 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index be37681f467f..3555c97c2000 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -35,6 +35,15 @@ struct sp_vi_r0_result {
 static struct sp_vi_r0_result sp_vi_r0;
 static DEFINE_MUTEX(sp_vi_r0_lock);
 
+struct sp_vi_r0t0_cfg {
+	u32 num_ch;
+	s32 r0_cali_q24[MAX_SP_VI_SPEAKERS];
+	s16 t0_cali_q6[MAX_SP_VI_SPEAKERS];
+};
+
+static struct sp_vi_r0t0_cfg sp_vi_r0t0_cfg;
+static DEFINE_MUTEX(sp_vi_r0t0_cfg_lock);
+
 /* SubGraph Config */
 struct apm_sub_graph_data {
 	struct apm_sub_graph_cfg sub_graph_cfg;
@@ -285,6 +294,15 @@ struct apm_module_sp_vi_channel_map_cfg {
 				sizeof(struct apm_module_sp_vi_channel_map_cfg) + \
 				(ch) * sizeof(uint32_t), 8)
 
+struct apm_module_sp_th_vi_r0t0_cfg {
+	struct apm_module_param_data param_data;
+	struct param_id_sp_th_vi_r0t0_cfg cfg;
+} __packed;
+
+#define APM_SP_TH_VI_R0T0_CFG_PSIZE(ch) ALIGN( \
+				sizeof(struct apm_module_sp_th_vi_r0t0_cfg) + \
+				(ch) * sizeof(struct vi_r0t0_cfg), 8)
+
 static void *__audioreach_alloc_pkt(int payload_size, uint32_t opcode, uint32_t token,
 				    uint32_t src_port, uint32_t dest_port, bool has_cmd_hdr)
 {
@@ -1475,37 +1493,20 @@ u32 audioreach_get_sp_operation_mode(void)
 static void audioreach_sp_cal_watchdog_fn(struct work_struct *work);
 static DECLARE_DELAYED_WORK(sp_cal_watchdog, audioreach_sp_cal_watchdog_fn);
 
-static void audioreach_sp_disarm_vi(void)
-{
-	guard(mutex)(&sp_vi_r0_lock);
-	sp_vi_r0.armed = false;
-}
-
 static void audioreach_sp_cal_watchdog_fn(struct work_struct *work)
 {
 	if (cmpxchg(&sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_CALIBRATION,
-		    PARAM_ID_SP_VI_OP_MODE_NORMAL) !=
+		    PARAM_ID_SP_VI_OP_MODE_NORMAL) ==
 	    PARAM_ID_SP_VI_OP_MODE_CALIBRATION)
-		return;
-
-	audioreach_sp_disarm_vi();
-	pr_info("audioreach: SP calibration watchdog fired, back to Normal\n");
+		pr_info("audioreach: SP calibration watchdog fired, back to Normal\n");
 }
 
-/* Finish before writing the mode so a trigger racing in cannot be clobbered */
 static void audioreach_sp_finish_calibration(void)
 {
-	cancel_delayed_work_sync(&sp_cal_watchdog);
 	WRITE_ONCE(sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_NORMAL);
+	cancel_delayed_work(&sp_cal_watchdog);
 }
 
-/* Release the delayed work from the module on unload so the timer cannot fire */
-void audioreach_sp_shutdown(void)
-{
-	cancel_delayed_work_sync(&sp_cal_watchdog);
-}
-EXPORT_SYMBOL_GPL(audioreach_sp_shutdown);
-
 int audioreach_trigger_sp_calibration(void)
 {
 	if (cmpxchg(&sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_NORMAL,
@@ -1559,6 +1560,86 @@ static int sp_vi_q24_to_int_frac(s32 val, int *frac)
 	return val >> 24;
 }
 
+#define SP_VI_R0_MIN_Q24	(1 << 22)		/* 0.25 ohm */
+#define SP_VI_R0_MAX_Q24	(64 << 24)		/* 64 ohms */
+
+#define SP_VI_T0_MIN_Q6		(-30 * 64)
+#define SP_VI_T0_MAX_Q6		(80 * 64)
+
+void audioreach_get_sp_vi_r0t0(long *vals, unsigned int count)
+{
+	unsigned int i;
+
+	memset(vals, 0, count * sizeof(*vals));
+
+	guard(mutex)(&sp_vi_r0t0_cfg_lock);
+	for (i = 0; i < sp_vi_r0t0_cfg.num_ch && 2 * i + 1 < count; i++) {
+		vals[2 * i] = sp_vi_r0t0_cfg.r0_cali_q24[i];
+		vals[2 * i + 1] = sp_vi_r0t0_cfg.t0_cali_q6[i];
+	}
+}
+
+int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int count)
+{
+	struct sp_vi_r0t0_cfg new = {};
+	unsigned int i, num_ch;
+
+	/* One R0 and one T0 per channel, so an odd count cannot be complete. */
+	if (!count || count % 2)
+		return -EINVAL;
+
+	num_ch = min(count / 2, (unsigned int)MAX_SP_VI_SPEAKERS);
+
+	/* A trailing all-zero pair is padding, as zero is not a plausible R0 */
+	while (num_ch && !vals[2 * (num_ch - 1)] && !vals[2 * (num_ch - 1) + 1])
+		num_ch--;
+
+	if (!num_ch) {
+		dev_err(dev, "SP R0T0 has no channels set\n");
+		return -EINVAL;
+	}
+
+	for (i = 0; i < num_ch; i++) {
+		long r0 = vals[2 * i];
+		long t0 = vals[2 * i + 1];
+		int r0_int, r0_frac;
+
+		if (r0 < SP_VI_R0_MIN_Q24 || r0 > SP_VI_R0_MAX_Q24) {
+			r0_int = sp_vi_q24_to_int_frac(r0, &r0_frac);
+			dev_err(dev, "Channel %u R0 %d.%03d ohms (Q24 %ld) out of range\n",
+				i, r0_int, r0_frac, r0);
+			return -ERANGE;
+		}
+
+		if (t0 < SP_VI_T0_MIN_Q6 || t0 > SP_VI_T0_MAX_Q6) {
+			dev_err(dev, "Channel %u T0 %ld.%03ld degC (Q6 %ld) out of range\n",
+				i, t0 / 64, abs((t0 % 64) * 1000 / 64), t0);
+			return -ERANGE;
+		}
+
+		new.r0_cali_q24[i] = r0;
+		new.t0_cali_q6[i] = t0;
+	}
+	new.num_ch = num_ch;
+
+	guard(mutex)(&sp_vi_r0t0_cfg_lock);
+
+	sp_vi_r0t0_cfg = new;
+
+	for (i = 0; i < num_ch; i++) {
+		int r0_int, r0_frac;
+
+		r0_int = sp_vi_q24_to_int_frac(new.r0_cali_q24[i], &r0_frac);
+		dev_info(dev, "SP channel %u: R0 %d.%03d ohms (Q24 %d), T0 %d.%03d degC (Q6 %d)\n",
+			 i, r0_int, r0_frac, new.r0_cali_q24[i],
+			 new.t0_cali_q6[i] / 64,
+			 abs((new.t0_cali_q6[i] % 64) * 1000 / 64),
+			 new.t0_cali_q6[i]);
+	}
+
+	return num_ch;
+}
+
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch)
@@ -1623,6 +1704,14 @@ void audioreach_vi_calibration_event(struct device *dev,
 			 i, r0_int, r0_frac, sp_vi_r0.r0_cali_q24[i]);
 	}
 
+	/* Only a run where every speaker succeeded gives a usable R0/T0 set */
+	if (success) {
+		guard(mutex)(&sp_vi_r0t0_cfg_lock);
+		sp_vi_r0t0_cfg.num_ch = num_ch;
+		for (i = 0; i < num_ch; i++)
+			sp_vi_r0t0_cfg.r0_cali_q24[i] = cali->cali_param[i].r0_cali_q24;
+	}
+
 	dev_info(dev, "VI calibration complete: %s\n", success ? "success" : "failed");
 
 	/* Edge-triggered: the mode auto-returns to Normal on terminal state. */
@@ -1675,9 +1764,9 @@ static void audioreach_arm_vi_calibration(void)
 
 static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 					    const struct audioreach_module *module,
-					    const struct audioreach_module_config *mcfg,
-					    u32 mode)
+					    const struct audioreach_module_config *mcfg)
 {
+	u32 mode = READ_ONCE(sp_operation_mode);
 	u32 num_channels = mcfg->num_channels;
 	struct apm_module_sp_vi_op_mode_cfg *op_cfg;
 	struct apm_module_sp_vi_channel_map_cfg *cm_cfg;
@@ -1705,8 +1794,11 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 		audioreach_arm_vi_calibration();
 
 		rc = audioreach_register_events(graph, module);
-		if (rc)
+		if (rc) {
+			audioreach_sp_finish_calibration();
+			audioreach_sp_disarm_vi();
 			return rc;
+		}
 	}
 
 	op_sz = APM_SP_VI_OP_MODE_CFG_PSIZE(num_speakers);
@@ -1767,6 +1859,73 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 
 	kfree(pkt);
 
+	if (rc)
+		return rc;
+
+	if (mode == PARAM_ID_SP_VI_OP_MODE_NORMAL) {
+		struct apm_module_sp_th_vi_r0t0_cfg *r0t0_cfg;
+		struct sp_vi_r0t0_cfg snap;
+		int r0t0_sz;
+
+		/* Snapshot the cache so q6apm_send_cmd_sync runs with no locks held */
+		scoped_guard(mutex, &sp_vi_r0t0_cfg_lock)
+			snap = sp_vi_r0t0_cfg;
+
+		if (!snap.num_ch)
+			return 0;
+
+		if (snap.num_ch != num_speakers) {
+			dev_err(graph->dev,
+				"SP R0T0 is for %u speakers, graph has %u\n",
+				snap.num_ch, num_speakers);
+			return -EINVAL;
+		}
+
+		r0t0_sz = APM_SP_TH_VI_R0T0_CFG_PSIZE(snap.num_ch);
+		pkt = audioreach_alloc_apm_cmd_pkt(r0t0_sz, APM_CMD_SET_CFG, 0);
+		if (IS_ERR(pkt))
+			return PTR_ERR(pkt);
+
+		p = (void *)pkt + GPR_HDR_SIZE + APM_CMD_HDR_SIZE;
+
+		r0t0_cfg = p;
+		param_data = &r0t0_cfg->param_data;
+		param_data->module_instance_id = module->instance_id;
+		param_data->error_code = 0;
+		param_data->param_id = PARAM_ID_SP_TH_VI_R0T0_CFG;
+		param_data->param_size = r0t0_sz - APM_MODULE_PARAM_DATA_SIZE;
+
+		r0t0_cfg->cfg.num_ch = snap.num_ch;
+		for (i = 0; i < snap.num_ch; i++) {
+			r0t0_cfg->cfg.r0t0_cfg[i].r0_cali_q24 = snap.r0_cali_q24[i];
+			r0t0_cfg->cfg.r0t0_cfg[i].t0_cali_q6 = snap.t0_cali_q6[i];
+			r0t0_cfg->cfg.r0t0_cfg[i].reserved = 0;
+		}
+
+		rc = q6apm_send_cmd_sync(graph->apm, pkt, 0);
+
+		kfree(pkt);
+
+		if (rc) {
+			dev_err(graph->dev, "SP activation failed: %d\n", rc);
+			return rc;
+		}
+
+		/* Protection is now active on the DSP */
+		dev_info(graph->dev, "SP active in Normal mode (%u channels)\n",
+			 snap.num_ch);
+		for (i = 0; i < snap.num_ch; i++) {
+			int r0_int, r0_frac;
+
+			r0_int = sp_vi_q24_to_int_frac(snap.r0_cali_q24[i], &r0_frac);
+			dev_info(graph->dev,
+				 "  SP ch%u: R0 %d.%03d ohms, T0 %d.%03d degC\n",
+				 i, r0_int, r0_frac,
+				 snap.t0_cali_q6[i] / 64,
+				 abs((snap.t0_cali_q6[i] % 64) * 1000 / 64));
+		}
+	}
+
 	return rc;
 }
 
@@ -1822,14 +1981,14 @@ int audioreach_set_media_format(struct q6apm_graph *graph,
 		rc = audioreach_gapless_set_media_format(graph, module, cfg);
 		break;
 	case MODULE_ID_SPEAKER_PROTECTION:
-		rc = audioreach_speaker_protection(graph, module,
-						   READ_ONCE(sp_operation_mode));
+		rc = audioreach_speaker_protection(graph, module);
 		if (!rc)
 			rc = audioreach_module_enable(graph, module, true);
 
 		break;
 	case MODULE_ID_SPEAKER_PROTECTION_VI:
-		rc = audioreach_speaker_protection_vi(graph, module, cfg);
+		rc = audioreach_speaker_protection_vi(graph, module, cfg,
+						      READ_ONCE(sp_operation_mode));
 		if (!rc)
 			rc = audioreach_module_enable(graph, module, true);
 
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index 9f1ef0a3e510..780d3df717d0 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -723,6 +723,25 @@ struct param_id_sp_vi_channel_map_cfg {
 	uint32_t channel_mapping[];
 } __packed;
 
+#define PARAM_ID_SP_TH_VI_R0T0_CFG		0x080011f5
+
+/**
+ * struct vi_r0t0_cfg - Per-speaker calibrated R0/T0
+ * @r0_cali_q24: Calibrated DC resistance in ohms, Q24.
+ * @t0_cali_q6: Calibrated temperature in degrees C, Q6.
+ * @reserved: Padding, must be zero.
+ */
+struct vi_r0t0_cfg {
+	int32_t r0_cali_q24;
+	int16_t t0_cali_q6;
+	int16_t reserved;
+} __packed;
+
+struct param_id_sp_th_vi_r0t0_cfg {
+	uint32_t num_ch;
+	struct vi_r0t0_cfg r0t0_cfg[];
+} __packed;
+
 /* VI per-speaker calibration event, raised every frame in calibration mode */
 #define EVENT_ID_VI_PER_SPKR_CALIBRATION	0x08001511
 
@@ -1115,6 +1134,8 @@ int audioreach_send_u32_param(struct q6apm_graph *graph,
 			      uint32_t param_id, uint32_t param_val);
 u32 audioreach_get_sp_operation_mode(void);
 int audioreach_trigger_sp_calibration(void);
+void audioreach_get_sp_vi_r0t0(long *vals, unsigned int count);
+int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int count);
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch);
diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
index 6494eb80f089..c410e2f6e6a3 100644
--- a/sound/soc/qcom/qdsp6/q6apm.c
+++ b/sound/soc/qcom/qdsp6/q6apm.c
@@ -950,8 +950,6 @@ static int apm_probe(gpr_device_t *gdev)
 
 static void apm_remove(gpr_device_t *gdev)
 {
-	/* Release the SP calibration watchdog before the module goes away */
-	audioreach_sp_shutdown();
 	g_apm = NULL;
 	of_platform_depopulate(&gdev->dev);
 	snd_soc_unregister_component(&gdev->dev);
-- 
2.53.0

