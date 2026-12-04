Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383897;
	b=W8zX5Op5ETr26pQ1p0oJd+UpT+OS+DWjikr+aalMRjaEy8ZqHV2bWAa7Z8kxn8/CG1KI
	 Qx2+nVUHIz89mMmIfVd1FRX1kHcR6nZsigCJ/HkRfZBGfheoG4VXfGROP4gEZQ9iaujXD
	 ZPSFLS7hzrKXR/lDQdKBzZEBQ5mVbK31yUKABCjbsszNjBPBIKkyYi2PC8jx4SzDppl+8
	 1Hta9JLqThzw3n8XdDGKvgmicSyVsj77RkV7lbfxsxaAKsdy6SvbiVIket+7GMwHtfiyu
	 8TEiwuR46NJOq6lKXpUljPlB9KmeRZ5zuy3Yjcq1ZgUcLE5eUKV5d3tDpT1ZW0VsVdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383897;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qOMPDqhbroLMB0KuZDtE6SlOmWdahicTpV18zHRYxXQ=;
	b=x9wDEHI5F52/sbKkfP7gg/TlDjNsYFlQlIdJPZf1H4cguS+KOsdVusVItHTMQcv4QJUU
	 Sz8k0EEsRsSkMEhxKjmTb6nTylujN0LoOqWF21NTBlPqTeCcRzcLESqmdVP1wyflVw59w
	 CM/D7qBuv+1OKDMGS1/4PMFSgzSscTh9ZcR6NTuMHWBe/L3N3+gb6gCUIUR7cJLNvvau2
	 GKS/adCxm78TdIy71bxDz4QPKByvVpsUuP9oC61Ltru56e0mFoZNAiv5zg9PO9VpAfWzC
	 BIACrspkzBsVM8iQfXkjOlBfFnbb0drhs7Kdu+dPOwwT3dj8iL+wydWoG1Dbfn+YCRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQC+Zfjg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eqld1q55;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3460606A68F
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 11:31:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3460606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQC+Zfjg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eqld1q55
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BIcZU241233
	for <linux-doc@vger.kernel.org>; Fri, 4 Dec 2026 11:31:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=qOMPDqhbroL
	MB0KuZDtE6SlOmWdahicTpV18zHRYxXQ=; b=QQC+ZfjgiICwck8iXuolUuRAlE4
	EWlX3TXLLkujSVr/jtGlMpFpVliOkQmGADsYgYBXHNj++o+VJ3NBeFnjNY1fSLRV
	IZwJQS2oxQ+63hh2fxL4U4839Q5NL4K/PaVG88UghbhSPqmhgZq2+5SHMuLWaPKK
	oAJmX1CTIxltXvzRcummemovpL0q2m6zdHZQr5IkDj+x1KsMzqgELtN8DPAzaqSQ
	jWWUuu67e3J/wz7v4Bi4dUWV6ZEF0Z4xAn20Ml7ehSMKORIPpe9iKuvXpdsXG2G+
	mBwGncGAY9U+pgZy25Rlq+IbYLm7ov+pmaN+GyOUQ1gpv2TSd9AysoUvUWQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7w9498-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 11:31:35 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94967c6d4f4so83824285a.2
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 03:31:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383895; x=1796988695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qOMPDqhbroLMB0KuZDtE6SlOmWdahicTpV18zHRYxXQ=;
        b=eqld1q55uZJ22TBEX41M4Z7s2WfrTYFjCInip7tw0L88GXNzUMlMB0Plbw4U+d8BEx
         oo/olB4/6dI1yOVG9gw6u6KvbRG0MqmNsDY/N0TtBNxxzLoDt0YnnpIjygL00TOQiD6G
         D2JBEVi/UYeMO07ccmbbty5PmQC6h2t/woULC7ff8B4MooU/b7I++bhkhej2B8XERzrf
         tQ40wSaqzTKcKZTutsa6eqno6cbYqiP8NsApQP86ppmgJi2j3/KPjS0sL6+ERk8H/9Pc
         JQp/IJhVx5kPwgfNWVZTt15Rj0zpEKzC9dq4prvMW52+/VREnKmbMR2KvYyxx6bedVfR
         VEJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383895; x=1796988695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qOMPDqhbroLMB0KuZDtE6SlOmWdahicTpV18zHRYxXQ=;
        b=MNQtP9+cb0+o2N2bADXufWkozHHJhlmeYqqPsYSUCrrpEAIwlvL6KJvhkWBMu9K3qA
         TaE7z4tF8FQ+KlRGHqHul5vT4XUUrRDtOtgeM1ly5cXCfUvyjlUkQq8SjFdRvi8q0E63
         l/htas5kFgdZTY0U+1XRhbVCJ3eOiZ7Gf9W5pW2GkdLIf+Wj7YXCoIsgiMm8IK+hQ0oj
         LifXj617Nd0BVCBjHXU0CPSzA/XKmd7SI7APG+CGnQKHqp/xss+yAllmk7nPDrmXOa6H
         u4xcqm5CnhXSxmezf+vQDOwYqBvcFXtK/VPnd+YLHLfGSOaLqF5+sSFjPkc7thzwHGet
         yZsw==
X-Forwarded-Encrypted: i=1; AL+hErEIMzvnD/qAaIDn7YfBHfYqEqd2pVpytB16ANk45fxwSyQ5zONSzMuw7u1HXYarCYHgtsdtPJ9Azkg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qMLwppgWTdeDjmVtnIV5qLd9TAdRaLvQztYbFjMPGl4/AFtDC
	k/61SsTC0N1pytXlCCB2hpwypV5OgmhJLvMc1lD2INb3jWmkKfyhS5785y19vRkPKtCpLMPpio2
	4bounvfCN6BMkN0IhHjFJCZMnTFl6cV/UNOxjhTnMrV5ihE4X+e8hI1GD0IZ0b5E=
X-Gm-Gg: AZFdTZcaq9KbhR2e/uWJPDYI/s8ZzM8HV/fljcQiJ7/C+mLkL4hyGpF3Ksfae1VAeNh
	+aeKPNL7MmOamIG6wBAYjSmPcg18dliZwT485DMOsv7Zk8vEqUa/ZACYgAS0AZKfgjUlqyu9HS3
	XQos6f41yFTgChk6BbvRDf+06FerYCo0TzTK3rsVwV4yAjpekHoL/ba8QHF0XlNDeNO+NmQiwP+
	mnp0xwtcDZ/T+3xhxymd80dwmuzV26mDFa40gdggjC4UPg3yTgjJYi9xZHoVJ8zY9hjh9rCdXBZ
	lNItpBOEg+aE7zbvMf5E3knAxIPUFTsJ/Yh13oaN/O7Yf7TDK1OAEZAqN+PwFGUO5W2AKHzVmLe
	IVWzDdrcGPTxk3LgNkrAAtD0pZj2+VwINqLgtYY4uu7ZUieYmn1pjhkhJbwQsyFKD
X-Received: by 2002:a05:620a:1b8a:b0:94a:adc:835b with SMTP id af79cd13be357-94a82f1398fmr212511885a.83.1796383894798;
        Fri, 04 Dec 2026 03:31:34 -0800 (PST)
X-Received: by 2002:a05:620a:1b8a:b0:94a:adc:835b with SMTP id af79cd13be357-94a82f1398fmr212505985a.83.1796383894289;
        Fri, 04 Dec 2026 03:31:34 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:33 -0800 (PST)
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
Subject: [PATCH v5 08/24] ASoC: codecs: wsa884x: register the die temperature as a thermal zone
Date: Fri,  4 Dec 2026 11:30:44 +0000
Message-ID: <20261204113101.1141644-9-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX5bkg8OnvMz74
 DK4f16hl5Axbbe5OXZqFREoT2laJ3vUQyOCgQjUd7upsJlhJP03fwEYDpZ9dFyW+ZnIJKWqmXe6
 WjXMoy464sj62z7BpeiqiVxGforvYobrLZtgMYN3La/hfzSPXNPzdwTdHRValc6R2AO6vH9GfMI
 GBlL+lAaUGI+6cas+DoOl8qdlF7TuOoxeEgi+UTWGf7c1H517xjVyqkVEeU6dXYqm3guUlT+TPM
 qZBSysLJ6vZBpdI9Ss21bP4fIZ3JA/RprQIhiKLo65rWiQWIDkxOMPEFohmJDVymv8XVUsEnVfc
 tpSlGur+4aJ6/P+pIMilNh3N3HxBiWrOtx2RJot7M3ztxxwr2r/NWIhmLplBY5VYTVbLM91/Tm4
 60xRMi5PRiPeAojg6nyqVGrEf5ZcmrqncviZaiIvl+fNvQHrbzw1brbOm33wdNv7ftXXkxY22IL
 kzLQbh0S1JwZ70TjkyQ==
X-Authority-Analysis: v=2.4 cv=S55MU4sP c=1 sm=1 tr=0 ts=6b12a497 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=tVp_3sND4Aq6qzMKA7wA:9
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX0+mK0mYohvFF
 1PHD8oDZe7PjXtnV470kXCp3SyYLoqEbKsU749Jm95O2hzKhs8DBEEetfm6skpwVKO5RmaAECix
 i3A2x3Cf6Qu4aCJy6zJYQbQnkca9zwI=
X-Proofpoint-GUID: EaXVuCG3p46adCm3lQwQyJPNulLhpeiT
X-Proofpoint-ORIG-GUID: EaXVuCG3p46adCm3lQwQyJPNulLhpeiT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 malwarescore=0 adultscore=0 priorityscore=1501
 impostorscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

Speaker protection pairs each speaker's calibrated resistance with the
amplifier die temperature (T0) at the time, but an in-kernel user has
no way to read that temperature.

Register a tripless thermal zone over the existing temperature read,
named "wsa-<bus id>-<unique id>" so a user holding the codec's device
can find it with thermal_zone_get_zone_by_name(). Until the codec is
initialised, and while the PA is on with nothing cached yet, return
-EAGAIN to hwmon and no valid temperature to the thermal zone, instead
of a plausible looking zero. -EAGAIN would make the thermal core re-read
the zone every 250 ms and keep the codec awake.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261124071812.oiRgQnHg-lkp@intel.com/
---
 sound/soc/codecs/wsa884x.c | 82 ++++++++++++++++++++++++++++++++++----
 1 file changed, 74 insertions(+), 8 deletions(-)

diff --git a/sound/soc/codecs/wsa884x.c b/sound/soc/codecs/wsa884x.c
index abf9d88ec7a8..e5813ed139b3 100644
--- a/sound/soc/codecs/wsa884x.c
+++ b/sound/soc/codecs/wsa884x.c
@@ -23,6 +23,7 @@
 #include <linux/soundwire/sdw_type.h>
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
+#include <linux/thermal.h>
 #include <sound/soc-dapm.h>
 #include <sound/soc.h>
 #include <sound/tlv.h>
@@ -1779,21 +1780,19 @@ static int wsa884x_vi_hw_params(struct snd_pcm_substream *substream,
 				struct snd_soc_dai *dai)
 {
 	struct wsa884x_priv *wsa884x = dev_get_drvdata(dai->dev);
-	unsigned int num_ports = 0;
 
+	if (!wsa884x->port_enable[WSA884X_PORT_VISENSE])
+		return 0;
+
+	wsa884x->vi_port_config = wsa884x_pconfig[WSA884X_PORT_VISENSE];
 	wsa884x->vi_sconfig.frame_rate = params_rate(params);
 	wsa884x->vi_sconfig.ch_count = 2;
 	wsa884x->vi_sconfig.bps = 1;
 	wsa884x->vi_sconfig.type = SDW_STREAM_PDM;
 	wsa884x->vi_sconfig.direction = SDW_DATA_DIR_TX;
 
-	if (wsa884x->port_enable[WSA884X_PORT_VISENSE]) {
-		wsa884x->vi_port_config = wsa884x_pconfig[WSA884X_PORT_VISENSE];
-		num_ports = 1;
-	}
-
 	return sdw_stream_add_slave(wsa884x->slave, &wsa884x->vi_sconfig,
-				    &wsa884x->vi_port_config, num_ports,
+				    &wsa884x->vi_port_config, 1,
 				    wsa884x->vi_sruntime);
 }
 
@@ -1934,11 +1933,17 @@ static int wsa884x_get_temp(struct wsa884x_priv *wsa884x, long *temp)
 
 	guard(mutex)(&wsa884x->sp_lock);
 
+	/* OTP trims read back as zero until the codec is initialised. */
+	if (!wsa884x->hw_init)
+		return -EAGAIN;
+
 	if (wsa884x->pa_on) {
 		/*
 		 * Reading temperature is possible only when Power Amplifier is
-		 * off. Report last cached data.
+		 * off. Report last cached data if we have one, -EAGAIN otherwise.
 		 */
+		if (!wsa884x->temperature)
+			return -EAGAIN;
 		*temp = wsa884x->temperature * 1000;
 		return 0;
 	}
@@ -2060,6 +2065,38 @@ static const struct hwmon_chip_info wsa884x_hwmon_chip_info = {
 	.info	= wsa884x_hwmon_info,
 };
 
+static int wsa884x_tz_get_temp(struct thermal_zone_device *tz, int *temp_mdeg)
+{
+	struct wsa884x_priv *wsa884x = thermal_zone_device_priv(tz);
+	long mdeg;
+	int ret;
+
+	/* -EAGAIN means no reading yet; don't make the core poll the zone. */
+	ret = wsa884x_get_temp(wsa884x, &mdeg);
+	if (ret == -EAGAIN) {
+		*temp_mdeg = THERMAL_TEMP_INVALID;
+		return 0;
+	}
+	if (ret)
+		return ret;
+
+	*temp_mdeg = (int)mdeg;
+	return 0;
+}
+
+static const struct thermal_zone_params wsa884x_tzp = {
+	.no_hwmon = true,
+};
+
+static struct thermal_zone_device_ops wsa884x_tz_ops = {
+	.get_temp = wsa884x_tz_get_temp,
+};
+
+static void wsa884x_tz_unregister(void *data)
+{
+	thermal_zone_device_unregister(data);
+}
+
 static void wsa884x_reset_powerdown(void *data)
 {
 	struct wsa884x_priv *wsa884x = data;
@@ -2196,6 +2233,35 @@ static int wsa884x_probe(struct sdw_slave *pdev,
 	if (ret)
 		return ret;
 
+	if (IS_REACHABLE(CONFIG_THERMAL)) {
+		char tz_name[THERMAL_NAME_LENGTH];
+		struct thermal_zone_device *tz;
+
+		/*
+		 * Register after runtime PM is enabled, as the zone is read
+		 * right away. dev_name() is too long for a zone name.
+		 */
+		scnprintf(tz_name, sizeof(tz_name), "wsa-%d-%u",
+			  pdev->bus->id, pdev->id.unique_id);
+		tz = thermal_tripless_zone_device_register(tz_name,
+							   wsa884x,
+							   &wsa884x_tz_ops,
+							   &wsa884x_tzp);
+		if (IS_ERR(tz)) {
+			dev_warn(dev,
+				 "thermal zone '%s' registration failed (%ld); SP T0 kcontrol will read 0 for this codec\n",
+				 tz_name, PTR_ERR(tz));
+		} else {
+			ret = devm_add_action_or_reset(dev,
+						       wsa884x_tz_unregister,
+						       tz);
+			if (ret)
+				return ret;
+
+			thermal_zone_device_enable(tz);
+		}
+	}
+
 	return devm_snd_soc_register_component(dev,
 					       &wsa884x_component_drv,
 					       wsa884x_dais,
-- 
2.53.0

