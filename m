Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185338;
	b=fDrfBTEi2Kx01zYJ1pndObbNtOSaFBgClh+vSR9+sxkBYYbDlS2Y0bzUcKr5KOnPgFHK
	 XAcAytuLf13+YE/rhQ7J5uE0f+rlArYqOENIuRF7KaMOr6fK0SQa1W1ziwyviXSj0m8JR
	 M8pOQK0zPsXxgC0zG5YdX5nKtjc91n2bgpFyuz0/yN6vVnIyVd3pibw+F9bJV80Z8VBac
	 a0Li5E2rhqvTUDK/0rkewOms1iMdXZrHD/8kTLEqaXzweVd8pztrzBm0NoXNOtke5xQ6S
	 DeGj55FrdH/uWH4V6yY9OuMrpBrsCHV4mpqTgoJkfH4Pl2MqDeXTjRkTeJARXicx7bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185338;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KllCt5l4mgLY3CRmTWEOxO2jBtH7/gCFoKGdomhKZ88=;
	b=gZpfv3bn/VW3vhqFRfvH/M4eRgyMdUxuLOFJye+5yrJpC+fKHY3CfoiNcYNy6y9cf0Ph
	 LU4VIyJehi2gQ9IxjDoHAUntPkdWN8CQ/0ozfFX23t2X2UTUAG5fFeefOwNGLUBwYM8yK
	 s2+SUJfe6ZBYFXDEAoJOz7wWFBTc4FEWQHJOkegQ4lqIlQ3LTOhgVb6sOyUBPb6YR7IbG
	 xnZH60CTv3s8wUF6P4fMhttYkROLxP31KDNVG4uWNVTQeCs1VUubjDjRRXufKUoVzZbDI
	 Ku8sxCyNNiCQpzUr5WR9ZXUbjrL4kyxQi2YynMTAWXnBqeZgTfLUw3ymrUyTxQ0Qjdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FOmOAeJn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ckj6GSBo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8A2D606A334
	for <linux-doc@vger.kernel.org>; Fri, 25 Dec 2026 07:55:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8A2D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FOmOAeJn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ckj6GSBo
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP413002099722
	for <linux-doc@vger.kernel.org>; Fri, 25 Dec 2026 07:55:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KllCt5l4mgLY3CRmTWEOxO2jBtH7/gCFoKGdomhKZ88=; b=FOmOAeJnd3aB+Lsp
	gIErgkwm09xhguLFUwbuvotGSXZZsE8pmzV2wkh10BhPqDelmAdjVReYckxG+dkf
	5NXIuawt86qy2aU4h5OSzlIwRvXA680itlTNh1CkZJ8r5O0fhV4sggXnMG8q9zTE
	xBaxxDYSgsvfgO3pDYDhJE0917fuP9ZuU4UoHlRVhQJ0VL082uxsF804OvWGxVC9
	0NK7NldxoefTvJwNYJnBqGltJGvl9On7oeS5hJl+8mnAwvRwiJgaOBqXepUt+Fv1
	djGWlQn4jaPImffmjaOPNJlQOsR0jNbzVPyJmcnQFkzoJXT9URBJKyAodTOaBnpy
	UAlZ5g==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js8hfhh1t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Fri, 25 Dec 2026 07:55:37 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5fdc87860so4214136c88.0
        for <linux-doc@vger.kernel.org>; Thu, 24 Dec 2026 23:55:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798185336; x=1798790136; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KllCt5l4mgLY3CRmTWEOxO2jBtH7/gCFoKGdomhKZ88=;
        b=Ckj6GSBoP3lC0a7qy0zHXGPW3cMIlqosl8Zfmr8ky9my3+TYLoioSWFFOmyFQJwNSj
         zcJdA8tL36HEAbIU1xqE2XKVMjuB+Me3Bi2qNxY2Ypzmenvd2YUcuBGr4xRX8GmocxCm
         OkBGS8T4vnWXI7/pwyZ2amw/oD8KgM+WgGEk+ND/aV9uEJMTo4nkZL+3HWnGRZLS3CKC
         veEfGurvnZnmog1AIltNB9VXi1uXvQhHLgIeW12Mi/6siAkZhAYQfAUz6L3gGYnit9r3
         sgoBzU0oZUfNvnLgUMrEKfp2Whb0bGJKCmVXXQJFyQ2FfxZ3nyhQ1PH88cm8QCZ5ixbf
         OI/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798185336; x=1798790136;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KllCt5l4mgLY3CRmTWEOxO2jBtH7/gCFoKGdomhKZ88=;
        b=TrmA6LgHVxZPkXXZMcyWPSkRIre1CcFl/kQJG1tk1P5+Xuy9vfduGWPsW0oj3MZF9i
         SJCgo/bu48k5X7ezMfE8mV1yUTRd1C2r8oDKGkjIIJR/YDlQa3U1YqQZzDxokFgcuaOG
         npR11N9Pool42u1aRGURqxj0+iA7/2JMU83A/F5oBWQ8fbQClF46hl+Hm+KBXAps9IKl
         +g8+pa8W13GQT+srPx7PPdw339D7YLK8aDtvvNLJieZxUTk9xNj0/kyg13ZMAKtVzk67
         E4mh+l2JVnUfGnJcEjOEelUh8ephGDNIvkcIbWXhD9hB9LyA49VqjJGwPxbB2zam+AUc
         vgyw==
X-Forwarded-Encrypted: i=1; AL+hErF18uuq3b+oa3CP6zsYqfyUMJsjhWRvD/x80Na9h5ZOmPJ0DtE7BZ4gk5+zUJxPSkW2SkX0GGjf+IE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVp2MUjDHMAkHVUSvyjGIs0oP9zhnbsGFGfHBzx1GU5DqGrd30
	0iqE9TKb4JHL7E4qv+leQAkwQuQ6fiCgCyCqP4lNoPl27vzwufB4GbqLFkYFpFcEOqdjSnXBS/L
	QE0sFs10r8kroWNpGEPNKS1iO2ndpjK58GmDXPzlv4o4KGNqXvdSk7aEZSe/dly3sT2GKmm4G2Q
	==
X-Gm-Gg: AZFdTZdiOoGb28Ysgu5haq/gKS1cWOKiDT7+0lSvHMyCIzGTpPgGuAC5qBHbx0u7Z1X
	4T46bjl7CNlNdPgsUR9AkPr1CdpvYOy6Yfl5TLjq5AKKQai9pZVuWC3H98PTZ3QU4wXkwxFQffl
	ScoE50krjGZZs/MBbUTmjAu1eEbyji/uMfNOMzxdKAIMA3whsoKnspl78tQdTBbrzSBaOZxqvs8
	Vo05Uom0ozd++zI9ekVGOydJvtwm7lbHIB1iiQ4iPx8kIkhXUc4uS5zrNRIVy9yzoql0YnnoGEr
	XkdTU/aWEYWTUVqlYNsqcttbikswG7epuFpR/RcvUJr8GZ3k8XUe+nb5t9GYgy5vhGYDIgp0tPT
	o1r4L21p+L+jPR41gOSLhhfHCy1wWOzKjwjTfuOPZk7eriqjH7vJ5DuTmDPg8MYqwL8wPGHALWd
	ViPfnXsaVt/IcnJldSUWVVUUw/6c2AoFyyQrU4
X-Received: by 2002:a05:701a:cc5d:20b0:191:a5b2:ef4a with SMTP id a92af1059eb24-1c9b7bc8203mr9879157c88.28.1798185336014;
        Thu, 24 Dec 2026 23:55:36 -0800 (PST)
X-Received: by 2002:a05:701a:cc5d:20b0:191:a5b2:ef4a with SMTP id a92af1059eb24-1c9b7bc8203mr9879136c88.28.1798185335524;
        Thu, 24 Dec 2026 23:55:35 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm56529640c88.6.2026.12.24.23.55.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:55:35 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 23:55:28 -0800
Subject: [PATCH v6 3/4] leds: rgb: leds-qcom-lpg: Stop the channels when
 clearing a pattern
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v6-3-04ebfb794771@oss.qualcomm.com>
References: <20261224-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v6-0-04ebfb794771@oss.qualcomm.com>
In-Reply-To: <20261224-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v6-0-04ebfb794771@oss.qualcomm.com>
To: linux-arm-msm@vger.kernel.org, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Anjelique Melendez <quic_amelende@quicinc.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Pavel Machek <pavel@ucw.cz>, linux-leds@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org,
        linux-doc@vger.kernel.org, Fenglin Wu <fenglin.wu@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-17187
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798185330; l=4205;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=tutkpkWXn97qLvkM27XcTfI6bYgxDdyW9MhfH1sBolM=;
 b=XsnNkjQARqT3LK/FsXLn7Xp7G9DemiSz2JrdCJtbedUdpL7XSQ83UF/eRVhX1sf/tadymwdyg
 /2oBG/kCedeDbmu+MBFUWTzhHCe5CXvIV5Ow2fCXpMjIULpdQsyBt1M
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzMSBTYWx0ZWRfX0pMA0Nr07L4C
 EAyx7hgTExEb7oBpqY5GaYRhd6W4xdHASmNN1zgJeGSj4EVIv7/hrq+fFxKPUHManxGJYLjslq4
 q+50VT0pb2MOKfYGjwRpBQgDxOtpNas=
X-Authority-Analysis: v=2.4 cv=OI+yTiaB c=1 sm=1 tr=0 ts=6b2e2179 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=JwN4WyBOuAHebKbHXuwA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-GUID: fxyvjEchv-LzNLByVGceU7NLrqdd_NHS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzMSBTYWx0ZWRfX5cAlRQndyuo/
 8JVExDWSLwQ+ndkBONO8HhcpS5S4Wda8C0VmvW39Vj77BXPcxrnPnH+Y7VOiHse8Z9GDiGXYYDv
 0S8msWSYjfieWlYesHOb06BclN7s8CS5AXbacBVDmGUEjjl2MRxooXW0At7kGD2db5MUmUQLLa3
 zVFvwA+jNT9xemiPh7JfsiYnRdAhbEdsbZ9w3PmEEK67uG/JX82QVhMpgn62IrH+UNQ3OU78gcg
 n4NmpnVAtFzhZCMVLSgTX5VME3LVV8fqAdz/LyU6nZILswaHAI8V55XxtFybtBw2x3jkIyR6r9z
 4v9HZ8CoNWJf9nm9hQBWGDZGOYk8T4l2kZ2GH673ec23U+E5Wm2d2PJ7wRjaUaVDMykb0R9WfqW
 WUkaX7lClbD7KAd4OKy6egukmuFHkR4uk2UcqvI0xI9ffB1R0O3pEBvlaAx24h8x/5OWEmCjv+z
 BmJwu1CtSW9aFDOIR4w==
X-Proofpoint-ORIG-GUID: fxyvjEchv-LzNLByVGceU7NLrqdd_NHS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250031

lpg_pattern_clear() releases the LUT range of a pattern without stopping
the channels that are playing it. The pattern trigger clears the pattern
before writing a new one, so until the channels are programmed again
they can keep playing a LUT range that has just been released and may be
overwritten by another LED or by the next pattern.

Stop the channels (TRILED enable, PWM output, ramp generator and PBS
trigger) before the LUT range is released. Add lpg_pattern_stop() for
that, which tears down every channel even if one of the register accesses
fails and returns the first error, as the LUT space is released
regardless. A LED that has no pattern is not stopped, so that a LED lit
at a constant brightness isn't blanked by a clear. The brightness is left
untouched.

Fixes: 24e2d05d1b68 ("leds: Add driver for Qualcomm LPG")
Fixes: 6ab1f766a80a ("leds: rgb: leds-qcom-lpg: Add support for PPG through single SDAM")
Fixes: 5e9ff626861a ("leds: rgb: leds-qcom-lpg: Include support for PPG with dedicated LUT SDAM")
Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
 drivers/leds/rgb/leds-qcom-lpg.c | 80 ++++++++++++++++++++++++++++++++++++++--
 1 file changed, 77 insertions(+), 3 deletions(-)

diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
index 9cfac8c1a120..0c78697c86f0 100644
--- a/drivers/leds/rgb/leds-qcom-lpg.c
+++ b/drivers/leds/rgb/leds-qcom-lpg.c
@@ -1172,28 +1172,102 @@ static int lpg_pattern_mc_set(struct led_classdev *cdev,
 	return 0;
 }
 
+static int lpg_channel_stop(struct lpg_channel *chan)
+{
+	struct lpg *lpg = chan->lpg;
+	int first_err = 0;
+	int ret;
+
+	/* Attempt every step even if an earlier one fails, and return the first error */
+	ret = regmap_update_bits(lpg->map, chan->base + PWM_ENABLE_CONTROL_REG,
+				 LPG_ENABLE_CONTROL_OUTPUT |
+				 LPG_ENABLE_CONTROL_RAMP_GEN, 0);
+	if (ret)
+		first_err = ret;
+
+	ret = lpg_sdam_configure_triggers(chan, 0);
+	if (ret < 0 && !first_err)
+		first_err = ret;
+
+	ret = lpg_clear_pbs_trigger(lpg, chan->lut_mask);
+	if (ret && !first_err)
+		first_err = ret;
+
+	/* The hardware state is unknown on error, force a full reprogram */
+	chan->enabled = false;
+	chan->ramp_enabled = false;
+
+	return first_err;
+}
+
+static int lpg_pattern_stop(struct lpg_led *led)
+{
+	struct lpg *lpg = led->lpg;
+	unsigned int triled_mask = 0;
+	unsigned int i;
+	int first_err;
+	int ret;
+
+	lockdep_assert_held(&lpg->lock);
+
+	/*
+	 * The callers free the LUT space even if stopping fails, so stop every
+	 * channel regardless of errors and report the first one.
+	 */
+	for (i = 0; i < led->num_channels; i++)
+		triled_mask |= led->channels[i]->triled_mask;
+	first_err = triled_set(lpg, triled_mask, 0);
+
+	for (i = 0; i < led->num_channels; i++) {
+		ret = lpg_channel_stop(led->channels[i]);
+		if (ret && !first_err)
+			first_err = ret;
+	}
+
+	return first_err;
+}
+
+static bool lpg_pattern_active(struct lpg_led *led)
+{
+	unsigned int i;
+
+	for (i = 0; i < led->num_channels; i++)
+		if (led->channels[i]->pattern_lo_idx != led->channels[i]->pattern_hi_idx)
+			return true;
+
+	return false;
+}
+
 static int lpg_pattern_clear(struct lpg_led *led)
 {
 	struct lpg_channel *chan;
 	struct lpg *lpg = led->lpg;
+	int ret = 0;
 	int i;
 
 	mutex_lock(&lpg->lock);
 
+	/*
+	 * Stop the channels before their LUT ranges are released, and release
+	 * them even if stopping fails. The brightness is left untouched. A LED
+	 * without a pattern is not stopped, as it may be lit at a constant
+	 * brightness.
+	 */
+	if (lpg_pattern_active(led))
+		ret = lpg_pattern_stop(led);
+
 	chan = led->channels[0];
 	lpg_lut_free(lpg, chan->pattern_lo_idx, chan->pattern_hi_idx);
 
 	for (i = 0; i < led->num_channels; i++) {
 		chan = led->channels[i];
-		lpg_sdam_configure_triggers(chan, 0);
-		lpg_clear_pbs_trigger(chan->lpg, chan->lut_mask);
 		chan->pattern_lo_idx = 0;
 		chan->pattern_hi_idx = 0;
 	}
 
 	mutex_unlock(&lpg->lock);
 
-	return 0;
+	return ret;
 }
 
 static int lpg_pattern_single_clear(struct led_classdev *cdev)

-- 
2.43.0

