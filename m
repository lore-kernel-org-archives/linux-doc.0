Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408256;
	b=jAfWKomZ8eni3x8d3fH6QjuRyAW/Msfvre8o2floTky0REFpBlnXUOFFlIyCvCS3sPBU
	 74CLHAxBEikZd9QEKeGVCW7NnL2z7y//utuGrHu1Fenz7zhMDMb/5ZGbxA615Zhz0c7vi
	 u7McBqjckFxurlrZqBF3G+cj0R1ugSVpHrPE5Fyc4wa4Zz8ix1cAOqA5VERS3P5t489AO
	 YUGbeT8S9x8H6wK1aNAHwAdoYX5Bkmi+0PptQ2P2kJunTss5iAq0IwOGYRCEa0i969QTr
	 nTETnGQinETb+vi5Rb4KkT/7jf1tlE8LtSEES4agv/JNJtmK3q+nhmUb+LJ/HRFGwjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408256;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=I3xULyPLBodYd7PU3ipk5yiGl5O3boapqY8KjvBvM7c=;
	b=ZDUpIDxH7uAyADr2bnf95wwRRA/EWY291/bbF4VHoAkD9dBYXzBDC7VS0ChRAk9e+RAp
	 tYo5wRPN4I5MlzWh0NdTC3M078Doia4qu4vagyPYu6yiLjMLFgr5TTYeGvg+k9buKo2mu
	 aGqZyAX8j6y1xwnWfJ5DhotE75ziOiF+mA/H2t+0VnTo6vT/n4PX1QGjbMPdAIMHLLwUV
	 34aYCqHl/NZVok7nlD7WySsTkD59kJzk6SnBpWvSPO0op2W1D/O6E3oJf1cq6WqC40PeF
	 lXIRmZnFCWnsgUG/sYsVOzApEBeehfW7kF2jlxy6/5yRRu4hjVXIseUBEaVw3a/Uzxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ZekFmbj/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A3+GIpYb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E18F60A3804
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 08:04:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E18F60A3804
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZekFmbj/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A3+GIpYb
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7oQDp2957265
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 08:04:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=I3xULyPLBod
	Yd7PU3ipk5yiGl5O3boapqY8KjvBvM7c=; b=ZekFmbj/WiOc05tK1jUT5NXZETT
	bSI+R2+JcT9ZEQW+I2T4a4d7vKHsRBgB/sFOTdetZs0T54zAAcEGTb0Q9TwkZTtt
	dU14iZyoYJ1/wedFaHfnEvJiQQS22rJsdcELUcwbRdn+F9MVawoS/y64pZBl4mlc
	EtXoev+PNmlvCsIGgwp3mTyrnM29NY3NS1RXvPHoYQbWD+LWh9xxmZRX5iV/70c+
	XLrmzGZPdOQhnFEODTkduKSVnwyzviAxN72PYYQSpugnBbKFIUaDUNNOeVcGXXOr
	iyeT1SFnkQfAkx7WaHcRbz3bY1FzEj9s3Rb0gel67rHi9DWnjwzV3JYxK1w==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs1bwf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 08:04:15 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f0286c75bfso514260e0c.0
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 00:04:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408254; x=1798013054; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I3xULyPLBodYd7PU3ipk5yiGl5O3boapqY8KjvBvM7c=;
        b=A3+GIpYbvUA6iY9jJXI1+GqaL4jXrIjhKdOxN9f9sjwpXVOEcCsdaJmg1QbPJguObJ
         7VmxbhHS1qp1WUlQjiKwIFZJfub21+EW6Z59sZX/RxJrmAE26jJXtB2SvoOQ0bz1xqMD
         HG42i27oAg2lLq79ZiHO+plrwtE4kGdGx4crte6UfHGFjyoo6oMYbGnVdmcypNbuJq+f
         knvYknf0lIZPicxI49Y7YOFWcikAhY2vTNuY6i6Llt6g6JBdMbvhc7w1QERjPxoqWa+d
         8B+HBm95YHWVADTy6Egcb/fffVTAOcldP92zpTbIfqrxCMkrnjYTPa/Cx3e3AY03IRaQ
         BMvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408254; x=1798013054;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I3xULyPLBodYd7PU3ipk5yiGl5O3boapqY8KjvBvM7c=;
        b=u/CsvVh8TSyy0dBqB3ser+bpF0xeUc9rKnvOzqKCHTeXhi1LfDBLPgEeKq53Jfzutm
         blvufbHb/iKgsSisFPGMZ2KQNO56L91zBPoLZFVgM6gXX+COsReL5BoX68RnKiOz2WzI
         8RMKm5qecXr3flna6pS99EhKk/+H5LKTragXrTEDRfCnrms2mODrHXFKQZLxX89UB8DS
         cR6hYdoCtdabFMGHbjY/myJTC9NlCx84fh1YEQttgSQLmfJoZruRacliLz7Fw1uV7jUQ
         z4Vo4a/9exUG+/j5ZcPDXM9T4jn+JBDQou9BfTieb9iLwH6RQw1QnMW1GU2tFALgViNX
         3iGw==
X-Forwarded-Encrypted: i=1; AL+hErHYf+Saorjgbvc6B+089VF1d/TRPolNboHxnd+7cxl2AQn42eUT3XhCsgsFqrPeAMcCoQAMHgUY54g=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5hsoUD1sSjy0p57JUJ9edk11HGkeqoYM3WkWVECtfBd2FYSww
	xVI0mYoj7wbwYZsLx6FgKiEwZKoL72HZepPha38MtKfW3ae7mngtJezNtXQot6KwJbSE8V3hxXm
	cSr+2QIDdNYopZqY2c3Hy4JvTvvfiUtSl5XxrWNWEsfBSMeIWK2/waVd5bKb6JD8=
X-Gm-Gg: AZFdTZds7Hv28bsKz7fPw6NEQRu1NHadPf+voRdg8p4CxiE3Yjnn5qRBDl2YpKF+mhW
	zIY9bcW1dxMmCmEvS+i034Y4Lp++30ps9QbUpCvMtyKLtFHFJcyvCIHE0e23f3BCQVr2Lk1DukW
	Wqz2aU9/eBbdCxLI/THwN8n8bh1bjItogA3F2hj5LgIFWkMCn8T13DijvhJ/f4L1DDhKOFfFlco
	hkG+hctsxlNhw72PQfOHAkpZd2gHEvoG3HB+HUYkOmA+tSRSJArY5HkpgPeZVBD6xhMuG+7+F6s
	9q2MVS37tNS4mq1z7ZXEgsIPr+96g3CTHbwVvW5h9yDy30C1LZksWzJbaTXqYM2IvdBuDxYAbXt
	wOqg6WAFlVq7p0WiOjakSOEntwHMxqYkiNSjSBzOcW7KqC9cYy0biFIOhr5Tws9S0Sn/UOGE5/F
	o=
X-Received: by 2002:a05:6102:c16:b0:7cc:23e7:e74a with SMTP id ada2fe7eead31-7dbd02616a2mr1017466137.14.1797408254510;
        Wed, 16 Dec 2026 00:04:14 -0800 (PST)
X-Received: by 2002:a05:6102:c16:b0:7cc:23e7:e74a with SMTP id ada2fe7eead31-7dbd02616a2mr1017437137.14.1797408254012;
        Wed, 16 Dec 2026 00:04:14 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:13 -0800 (PST)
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
        Shuah Khan <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 20/25] ASoC: qcom: audioreach: add speaker protection calibration state control
Date: Wed, 16 Dec 2026 08:03:18 +0000
Message-ID: <20261216080323.19893-21-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b2245ff cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=PtZXKgXIBpD1pWcnlbsA:9 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-ORIG-GUID: dxnOME-aiXdrbfRP5xsKZfYEKeirzwCe
X-Proofpoint-GUID: dxnOME-aiXdrbfRP5xsKZfYEKeirzwCe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX6AzU6N5lPKcF
 JcOp8t+zd05e39dyjx+M8ND1xTV45yfiajc8c49kdyhUYkZZz7m9vzGfpjjvcYP1Nepz7K5LHcN
 P/HWxbn+HYpNbWrD2rXpce7Gdoa/HPQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX6GELMNOWHc6n
 TEt7BMQZ9HwI5qwIy2FUzC/weU0tuOZNGS4sVxcWSwsmufCzoKPsyEFuwfNbgXFHmt6BW7CeGFI
 PzBu9wy6fXD05tMfLr7t5K8pW46XULgMeDzDjmAv2ZBdQp5d9K1wXZ8EeI0//x4uwc9e5S57qDZ
 SryjsZyQGPPmxYZZw09iB6gAJnduWG4UTcCDA+6AdeAE5e3WNmnPn1qIFU44I7YvJO/UK586c6u
 FlguD/oT7QNFh1ZIe9Q/R5KrWZkf+0t/2E3aLay/5/5yCK6nTMfzLuxXSoSvG5xzRrx3w5cGj38
 j6KRJq93W5E0GlrrCavADJuX6PVBnrLbIz2IKxhUqQ8Kz5d0FVt+m2GvL8ZxyGBmVcfXZS41dAd
 r7WLEti0ECEBKYEgaMOpJeyTqdh4i54H1rDjhE8E5BNSToZnZQvIYOwJ5rbGe7+5DeDYkBkvVs+
 boBqlmE6sRY+t0pXxoA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

Add a read-only "Speaker Protection Calibration State" control with
each speaker's last calibration state, so userspace can follow a run.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 30 +++++++++++++
 sound/soc/qcom/qdsp6/audioreach.h |  2 +
 sound/soc/qcom/qdsp6/q6apm.c      | 15 ++++++-
 sound/soc/qcom/qdsp6/topology.c   | 74 +++++++++++++++++++++++++++++++
 4 files changed, 120 insertions(+), 1 deletion(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index cd572406f63e..82260a113aa4 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -1697,6 +1697,21 @@ int audioreach_get_sp_vi_t0(long *vals, unsigned int count)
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
@@ -1787,6 +1802,8 @@ void audioreach_vi_calibration_event(struct device *dev,
 		for (i = 0; i < num_ch; i++) {
 			u32 state = cali->cali_param[i].state;
 
+			sp_vi_r0.last_state[i] = state;
+
 			if (sp_vi_cali_state_is_failure(state))
 				success = false;
 			else if (!sp_vi_cali_state_is_terminal(state))
@@ -1859,6 +1876,19 @@ void audioreach_vi_calibration_event(struct device *dev,
 		audioreach_sp_finish_calibration();
 }
 
+/* A run cut short never reports a final state, close it out */
+void audioreach_vi_calibration_abort(struct device *dev)
+{
+	if (!audioreach_sp_close_vi_run(dev))
+		return;
+
+	dev_info(dev, "VI calibration aborted: graph stopped before the DSP finished\n");
+
+	/* Edge-triggered: the mode auto-returns to Normal on abort too. */
+	audioreach_sp_finish_calibration();
+}
+EXPORT_SYMBOL_GPL(audioreach_vi_calibration_abort);
+
 static int audioreach_speaker_protection(struct q6apm_graph *graph,
 					 const struct audioreach_module *module,
 					 const struct audioreach_module_config *mcfg)
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index 18dc90b1f4ef..da33c6425e7b 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -1142,11 +1142,13 @@ int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int
 int audioreach_sp_register_speaker_map(struct thermal_zone_device * const *tzs,
 				       unsigned int num);
 int audioreach_get_sp_vi_t0(long *vals, unsigned int count);
+int audioreach_get_sp_vi_cal_state(long *vals, unsigned int count);
 int audioreach_add_sp_telemetry_controls(struct snd_soc_component *component);
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch);
 void audioreach_sp_shutdown(void);
+void audioreach_vi_calibration_abort(struct device *dev);
 int audioreach_compr_set_param(struct q6apm_graph *graph,
 			       const struct audioreach_module_config *mcfg);
 int audioreach_setup_push_pull(struct q6apm_graph *graph, phys_addr_t bphys,
diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
index 352ebffdbd3e..96cf252dfe98 100644
--- a/sound/soc/qcom/qdsp6/q6apm.c
+++ b/sound/soc/qcom/qdsp6/q6apm.c
@@ -818,10 +818,19 @@ struct q6apm_graph *q6apm_graph_open(struct device *dev, q6apm_cb cb,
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
@@ -857,6 +866,7 @@ EXPORT_SYMBOL_GPL(q6apm_graph_start);
 int q6apm_graph_stop(struct q6apm_graph *graph)
 {
 	struct audioreach_graph *ar_graph = graph->ar_graph;
+	int ret;
 
 	if (ar_graph->start_count == 0)
 		return 0;
@@ -864,7 +874,10 @@ int q6apm_graph_stop(struct q6apm_graph *graph)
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
index a5468d1c252f..966b7c08b8db 100644
--- a/sound/soc/qcom/qdsp6/topology.c
+++ b/sound/soc/qcom/qdsp6/topology.c
@@ -1545,6 +1545,57 @@ static int audioreach_get_sp_t0(struct snd_kcontrol *kcontrol,
 	return 0;
 }
 
+/* Last calibration state per speaker (enum vi_calibration_state) */
+static int audioreach_info_sp_cal_state(struct snd_kcontrol *kcontrol,
+					struct snd_ctl_elem_info *uinfo)
+{
+	uinfo->type = SNDRV_CTL_ELEM_TYPE_INTEGER;
+	uinfo->count = MAX_SP_VI_SPEAKERS;
+	uinfo->value.integer.min = VI_CALIBRATION_STATE_INCORRECT_OP_MODE;
+	uinfo->value.integer.max = VI_CALIBRATION_STATE_LOW_VI;
+
+	return 0;
+}
+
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
@@ -1554,6 +1605,29 @@ static const struct snd_kcontrol_new audioreach_sp_telemetry_controls[] = {
 		.info	= audioreach_info_sp_t0,
 		.get	= audioreach_get_sp_t0,
 	},
+	{
+		.iface	= SNDRV_CTL_ELEM_IFACE_MIXER,
+		.name	= "Speaker Protection Calibration State",
+		.access	= SNDRV_CTL_ELEM_ACCESS_READ |
+			  SNDRV_CTL_ELEM_ACCESS_VOLATILE,
+		.info	= audioreach_info_sp_cal_state,
+		.get	= audioreach_get_sp_cal_state,
+	},
+	{
+		/*
+		 * Write-only edge trigger.  Writing 1 arms a calibration run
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

