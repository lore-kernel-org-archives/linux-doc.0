Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185337;
	b=U4mOJlVNKlTYmcCPqEGYX4qdTm9hY/3lC5ZwTzMRsd2n4AU5xrBewss+OIMQQPmmfKGw
	 dydNDoEBnbWdixtCsiVSDN8YhH4AdISBKZkf1HuofNb2qeDM+hPpLTNH8hsVxdeN4Turs
	 wTXdajk1HxwhdAuhA/7C0qrUDxKtLNJVDmK22NbwfRy0OIBKl+aPEdycnpiGa9Isr52xT
	 doitqxxs6Ez2Q6hZrrVpBlNn2U29M5GNfy9Hm1FA2zwNbU763DlOVbMtgftJWZrOpEr3I
	 NaJ+Fb2eIwyWjlGppkJFvceowaXoYGBl+/Lxhfdlv0axRYt9opCJLZJRdqfwMuZig5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185337;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9f6V1AgXkoW167/UdSV6dmbqPvhSTz6YKqpllkbNHvg=;
	b=V7HpeI+AypBnCKz1eYRmRxQLfmqNtxdh21a+jqr3QLqqu1j3t8XlSqO8tdFKojcHTiL7
	 otu7EnUhHA9umJSwjr6uR9ccEcksr69rTcrdJrKwcHl7ozUB/gWgps+JVW0lbpD9EOk1D
	 RzDBLn6j+g5zLMRQAEgjLm2Gf+ffpxVubG78Z0+YZ9ZlKJEpWsHr57I7IkUQ8NZ1SYNF0
	 0TnOc/uNCXf56NwoGtwedkjJ3ihUEJ6Yy0p+sx71mUBSqWuebp/4tYlSI1bSIRo6BP3BQ
	 r0cL6qVqWaniBvHmoXe1nVORdq68vpYovHA5KwdIEvvYZEe5hrpxr8gqOpYhU1DKGwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k4+0vZRP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JThbH6BD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D4BA606A682
	for <linux-doc@vger.kernel.org>; Fri, 25 Dec 2026 07:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D4BA606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k4+0vZRP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JThbH6BD
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP414L13654430
	for <linux-doc@vger.kernel.org>; Fri, 25 Dec 2026 07:55:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9f6V1AgXkoW167/UdSV6dmbqPvhSTz6YKqpllkbNHvg=; b=k4+0vZRPVbagrPWd
	aRQac9y/kJGKbinLZyYf66q7a9r7InqkGcs3HeKmvRs4GqtExQQRhvTI33O491vS
	aMRgxOxeuzRyh8XJS3/gYNPkJeHzgbL0cP+5v80c2n0reviGcGBAWtHg3zkjwYDh
	hmomFOODzw3neoNfb1as6trr1x2OBo2xAeho9sCcavLjK0FxuZL0SsV7mu9ncnTW
	1N2LWwgz56Q6PXjlYSKJK9SEePFwzR3+Q5yjkbSRN9Djql2fgUEL327vaJKbtxyd
	jkaL6eq4dKddSSIJpTLiK5KTSllmxxaIp9oXxYq3wNRtFIbjMaxJJ1fG+wg71L09
	yPKJIQ==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js86b9jqg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Fri, 25 Dec 2026 07:55:35 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-139b62317d0so9223017c88.0
        for <linux-doc@vger.kernel.org>; Thu, 24 Dec 2026 23:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798185335; x=1798790135; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9f6V1AgXkoW167/UdSV6dmbqPvhSTz6YKqpllkbNHvg=;
        b=JThbH6BDWOnp+nb5a3uRHOpb67I7FNK9P7XnvFs0Ru6v5cDQzGyNxM2GSFqEk/pC4W
         8z21ihFeVnRTWdRv+g0kQr8xsBgV1Q+99W234tiLvciyfNF0K43zt6ucw7GhItctg588
         BzgTY7RgE7xZoAbTDa/VxIZvk7NcVSj1TnACJQAgT0Ag+oY2Ar154Aoq0NwJQYDTu7Yg
         Wd0R+tSXDw9z4vh5RZIwSA3NRzBl4br/GZoJLnT0ERe6+CI7lO+cSuwXFK/8OVfVs9fR
         CBNqMNRgLtalebE/yYh1gJCqV0BUW7fVgGTVHsbrU61xn099k3IVHKPkiVd2BBHnyxh9
         QvgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798185335; x=1798790135;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9f6V1AgXkoW167/UdSV6dmbqPvhSTz6YKqpllkbNHvg=;
        b=vF9lZOlCEn0KPpynRSLXo9ogdw3jOSjjpB/b/oWvBTYNHV38ScRAwl+AQqd6jD3qPD
         31n/jazN4UP1bP3Td59ArKwv/JZcnCF47YaCa4Jd5jDGb8FMfvWJ4SLVugXWf35uW8RQ
         T4RuZwTY2RGMh965cdG2WiEfoLWQL8Y+/oMvZ5QplQpGo0oZFXCQH9jhX0T51qP3CIO+
         RYjpp8hC5YSGULvZ0ryDQSLAhqejavaV/zetodpVe4A8vHg0KbKEMNA7a/YGnnc19gh8
         LA9SdmcNrEJ37xhfouW1ZDAdBBaR5ZCTB1gzT3xFeJ94iU8k0YgCAY3ZOahjPcqkG6MC
         HJ3g==
X-Forwarded-Encrypted: i=1; AL+hErExV0P7S7QBg8hJUxcbh4I4QBTPuENlawcMqe+v5Q9/qcCO0KAu++MnOYZQTX5voZ+vPMZ3+q0A4ms=@vger.kernel.org
X-Gm-Message-State: AB4q+uFswPhZQJLJn7vK0GhVJbZikTvAWXzOJSEfAL29Per2Fj4rW3/E
	aJ4/bybGTTkDrG1VfdxwRxrpPW+F9M9+T2NoyQkVETzmKuObg//x602lMdGgPcaoEsrC0f6I74Z
	psy4Og2weqNxO/FoOsNXblESA5CeAiT8XLW+AEbI89llKZlnJYzygfEbcT0KyLWtWSqAYJtB4Sw
	==
X-Gm-Gg: AZFdTZeBAyR9sc/SCgpXEH8kpkjA6zEnLpAlO2FJnPXvmk/UcV8kj50sZRNxRgGCUuZ
	O617SwtIoEY5CofWsy24xvdrFSBigHTxOxQUXNlaxfSuAFOSqBcmLnZdRHt9qbvMFmBqhbOBGvX
	JZ8NPFQSpLDkzcl0hVSbe2CtQrc5HiD5AXW+vq0b0Xe/sNcDBIpkTJ+/7Z+yIO+JZY1ozM9tkZX
	DryUyTaLIMvfzEHx6C/wSESltf5Up6rFPtg1+tEzLFc9ZENZ6pq5qOFHBWM3NnBxYi3uAtPtzBM
	yBpXWP6+S0jNlv+JZWqZCxbtxLKUqRS4/P8rGrZqQeGRJAjHD2P09BTCk5HpLpHKnMT/QeZwYfL
	95lW5zgW0AFj6WSXmuN1RAqdw0JH3RbpBkMMFwyXn/v8MaojZ6F9edJbdwAZvjk/bKNPLpLKj4W
	+uOsr5nfn13h5ciuJB0vM7dwTQiZ5rkVpuDtVh
X-Received: by 2002:a05:701b:465f:20b0:1ba:97e5:8d82 with SMTP id a92af1059eb24-1c9b96c8de0mr11061466c88.32.1798185334855;
        Thu, 24 Dec 2026 23:55:34 -0800 (PST)
X-Received: by 2002:a05:701b:465f:20b0:1ba:97e5:8d82 with SMTP id a92af1059eb24-1c9b96c8de0mr11061448c88.32.1798185334363;
        Thu, 24 Dec 2026 23:55:34 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm56529640c88.6.2026.12.24.23.55.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:55:34 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 23:55:27 -0800
Subject: [PATCH v6 2/4] leds: rgb: leds-qcom-lpg: Add mutex lock in
 lpg_pwm_get_state()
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
Message-Id: <20261224-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v6-2-04ebfb794771@oss.qualcomm.com>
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
        linux-doc@vger.kernel.org, Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-17187
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798185330; l=873;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=O+nMddb/NhOCBBbKQFUZVuMXNSY6SJLOeOy4bnhXYZk=;
 b=qoOS5peL2KJqdMQZ9ZFQBJfwxfLKEk3iLr6Y0iHkAVeLB5s/xmAlPVz7Ou58NVTtlNAoQcKb9
 56vfGN+KOkdBOvpsJ/jbf0NsjCXQyXlgY4OmvLzCgQwU242jaS56pRz
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzMSBTYWx0ZWRfXwAZUrPFiRBXK
 Dx1QjfhL0Wpauj/MiuqKd1+6X4/jdxjiPuEuzTXPzPqqAWwrbD9RrtN1K9zt7jTRrkPVGTvKPj1
 dkP6MudmoCSxcsiS2vXOb5eNwHpqiso=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzMSBTYWx0ZWRfX12vgAaQC42FW
 Ndp009QPQZynvkE8hihoNz1Z1/CqEsImVaZtfTghBPaTOPJyPaWp5i3jkWtVmMsFCtESs8Ux/ME
 4JYc1RvRce0uCG9sxT9/byZ/7vOs/TwvpDZeoCobsM5F4kdy67yncwIfVBx0QYJ4IMpQIYOjyLb
 Yk1Q+E9DJa4wIg5WXwlynz8TE4H1ZORz+22GU1y4lZP9tkUR4dUFtu0e+pc7A+x/rEPUnaXmDvy
 W5U8L5kFDpHCecT3dmL6eXsQoKrlECCCQz/0H8w4zHV02lFyPlQtSScMnzSpjDLsfOK6OWHBxbU
 +jJpfp3Jj6uo5a9O4rNO+TUX9IYw3K58PAqQGFmF/PI8yRXV1u2qQHS5s0OXPdGvsVamIri3+83
 Wxhlz0mC4slyrmMCSTUATIdr5B8rHdC/TcPIlzKdynLN1sOQlt9QMYYathHz73WeAP1LMQDna8g
 JFhqWz/RwarCQ/8YY1Q==
X-Proofpoint-ORIG-GUID: G2JeEij4pG6MTreI5wBoVjlLIJs94EJZ
X-Authority-Analysis: v=2.4 cv=Cr8q4X4D c=1 sm=1 tr=0 ts=6b2e2177 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=_SGh9dyU8YcHfL2lJxYA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-GUID: G2JeEij4pG6MTreI5wBoVjlLIJs94EJZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 clxscore=1015 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250031

Guard mutex lock at the top of lpg_pwm_get_state(), to make the
register read atomic against the register write in LED callbacks.

Fixes: 24e2d05d1b68 ("leds: Add driver for Qualcomm LPG")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
 drivers/leds/rgb/leds-qcom-lpg.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
index 653391c6f893..9cfac8c1a120 100644
--- a/drivers/leds/rgb/leds-qcom-lpg.c
+++ b/drivers/leds/rgb/leds-qcom-lpg.c
@@ -1273,6 +1273,8 @@ static int lpg_pwm_get_state(struct pwm_chip *chip, struct pwm_device *pwm,
 	u16 pwm_value;
 	int ret;
 
+	guard(mutex)(&lpg->lock);
+
 	ret = regmap_read(lpg->map, chan->base + LPG_SIZE_CLK_REG, &val);
 	if (ret)
 		return ret;

-- 
2.43.0

