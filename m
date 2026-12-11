Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970903;
	b=W1aob//KGYOoMvpwy5zWuOWVecQ3gO1fq7vIuKEgkgAshiW7/xJVMgYvaGvX1baOdMUn
	 rNvgNjDUCPLqbJw4VKitPcY+ZFzsFrCOLxOtkRS6zUas8ZAtS9UFWSr9YWT4oWb0DjXyt
	 GifddLdaxWKb2eRrluZHE6GAtHciH3nTTdyzX3J+e1aJmMXjmrfP8L7E+T8PJhZW0IEat
	 F7AhZvzkO6QMDr5MLf170tOCdeVGXrWOO2GuE902cjOsrfxO8IHAze5hJ0ZN7skrvasBv
	 Eqb3w9x0Vir3tpwdEbMOpRN5xPisHHshQte1tpqUXIgkPGOUsU0Zaqh9Mug+qx0439A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970903;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BK1yJcBG2EvojU0KqDzT7OCBqxhRg4fTDSVaNSVS3f0=;
	b=VuS4rZD1snB4Le9QPYfM5C7dFxWkRZHQ0xsqsqmA9zI9dhe2/bmyMhMsE8bYIcaHvUg9
	 sadLJNMj9GmDBrSDnh6TtetqO6JKIPelXgzjiCcxlewgwxPoMQTwTHdL2+YGC02JkAR5W
	 GwplsQd4ldmvBg/EFZyThaMNFpG+amWRVTODn2z8SLTUcLIPDBBYhfINe2SJqOgzjjaBQ
	 saMbRXoLkQ953h25rdaIhkkFe81tucnfp8heKxols0SbGAQiPpEn5lgwMi6XrpVxZkFF6
	 qu6X/kh0HxkDInE6wam1GgMXxPl57EsFRIOZo8B6sn1Hl4Ik9jk2ZQmKN0ASTtrW/mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lMh+gqXr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YA8zwMUE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9646606A688
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 06:35:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9646606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lMh+gqXr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YA8zwMUE
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uDPq1847523
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 06:35:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BK1yJcBG2EvojU0KqDzT7OCBqxhRg4fTDSVaNSVS3f0=; b=lMh+gqXruu/Z5fgf
	Hr97PYfdkL5iOhLmYsnNX154qfJXi2cxOVzZtxAORMUBKP1v0Oyf4cDRtqZyiIn6
	Pb4lxSWmiiFrEEk2bzY4M6qeUYf/wl/9AZ2uyFGH3tFOyHH398gcq7LyObUUvQNu
	qC6ih/PQS3IRJxx2GwUSlXV/31GnQxHIYDADxNVR81eOUjuTXmrnYl6rM2eD70NB
	9y/Kenn//FpG+VdpZJ8h+fvKJo9RiHaBiXHbtXS93f01aP52aWJUximXp5kqZ6HI
	r28LQxlKj4TNBZiVPquJwpE3tjkUlGMezKpklQchNLmIv7lIo0mJLXkh+obOLurx
	QlGPzg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fb957p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 06:35:01 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41b099809so487615a91.1
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 22:35:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796970901; x=1797575701; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BK1yJcBG2EvojU0KqDzT7OCBqxhRg4fTDSVaNSVS3f0=;
        b=YA8zwMUEJMOY+mVubBkZmCkDctvQgE4EdRAH8nHQthwwdPkMxqp+Cw7yMqERNNkzd/
         JjGYDbhFuGYeBoMMm6q0kLxF4H1qoYrGIWg6SlIiRHO8DrLY0IuB79Ma/jlz0UKWZYYV
         hO3gA8bj3EM1UIWhVbOWJb/t0HXwsqlVaKnxd2/nO3p9+pa6M25/b+N9CDJkqiXTo+9D
         rPpaSHlQ4YybKZVQdT/m30Z1PHOEhBw5ox5V5mpphfmi1/wvHheGyRyrncuQEhms1srb
         enXHHZ/NW9HmUIiaUDJe67JH8I0+duqm4GDP04Opboy7fT6wGkd/Z2+xNoUsOa4uEAMw
         bs3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796970901; x=1797575701;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BK1yJcBG2EvojU0KqDzT7OCBqxhRg4fTDSVaNSVS3f0=;
        b=XpXJ7mC1G6XubtyY6ZCNyvcbneevIeAScfdzWve0ajhDeGG9Cj0JcvLvX28FohScNB
         qE4jyDYyuEYomjeZwgSYBktjdEtoBTygDxrhhr0C3SMUlAIwjAWs0rHe5yX8sRmWLavD
         3YDxXHL5BEM2Iur5tVSg1AnU5FkJpf+aDkQzuWoMUVD+Dy9IKkg+6aRpM+478zTJqFQV
         f6dzqaDxrKfTiGxWdsSbfGyaDOZQPuAvzOy9BHZ8i0HoKPcAgcrv6mZ5HgJAPfhXx/NB
         PuSD/d96VMx6hMhcscgfUK0hU7b1OTraV3wiDmWWo3bHwgX7HdYiL+0piUKO/wVuXB1Y
         meGg==
X-Forwarded-Encrypted: i=1; AL+hErFEZTc568QD9dIV3UsOAhko5smD2XL03Qn3pBJ149EOBWuG4kKJB8bt7cKAIcGaFUmgaViFyIHYpdc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3BLyTacLxYD1uQVYOswklZGolmcDZxkjkZXjDsjynUxi++sHl
	CzyaWIsVNFiVPZ3LYoKzL5yjlApnZNUfKXdm1Ms8hEoE0vFVXSJzOP20MJDmPBncFqdq8qSK601
	aqM5eWiMw2lwzXI315aE1ub9r5rDyhVEu4IRhHw5G21/nHIZn1xGLHKQR3EKxMts=
X-Gm-Gg: AZFdTZeSLK7kN1OWqINvJ9gPO7TkgJCtvsaOURvR/GPHB80MY3WaKAB7ZaqYI/axwDM
	UJZZ+PtRpt1o7bsGfXmnmc7ndXDmiFbHlzraDCtW6BJgDe0hvAT9IFEKsVFQcf5VNnSo2A3Y54l
	gwZ5OFmA0OisMFCZYmDam0FntvJWPlGRo0e9HdgS/j2cOCom57xRM3pQpwmvWTxjOknB5clTk6s
	afMFOFfcRoC6bV1Wd+o5FKGaUab71jU2jMuR1f/7BqaG11jmWD8I2SS1Hvx1nqCYSMWZO63dQ3v
	8Qw6XWAIpjiEDNJ4xYuryoeBR//7qT5XlmtVR4JHYFR9dJtHQ0JHcIh5WxQgw6B99jy7Bcj3+oo
	MG0s91U3+ZLA31PsKzHADWYWxEWHjks4tskwdsTyChR0eGMJzjs3XjvIjkfvuU/UqdZoE7kWoYH
	gg0Ri/byVwfVXoPaXHWTmaWIN2
X-Received: by 2002:a17:90b:4a48:b0:3ac:7116:434a with SMTP id 98e67ed59e1d1-3b8ba695659mr1355212a91.15.1796970901002;
        Thu, 10 Dec 2026 22:35:01 -0800 (PST)
X-Received: by 2002:a17:90b:4a48:b0:3ac:7116:434a with SMTP id 98e67ed59e1d1-3b8ba695659mr1355191a91.15.1796970900372;
        Thu, 10 Dec 2026 22:35:00 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc421227sm1213606a91.3.2026.12.10.22.34.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:35:00 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 22:34:49 -0800
Subject: [PATCH v4 3/4] leds: rgb: leds-qcom-lpg: Add mutex lock in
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
Message-Id: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-3-0c26c69df009@oss.qualcomm.com>
References: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com>
In-Reply-To: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796970890; l=812;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=ROITpTafPVHHbnZl/ZU8n8MBbCqvEl2f1M0bY2CJGqk=;
 b=qvIF0XGHgd+pAVfyxI3EjbhbHPX7h16ary87cZbk2MYVHI0CdaeE1Wge1qAWmNxyWcPbWVLfj
 V7UbDlYVY+FAsvZP9nu4ZmQcE/5KHiUQxsAh7b2oqxSyX5/Kx3WIhwT
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNSBTYWx0ZWRfX75IDUDEUMbwH
 nR6z6t0xxUvXASfoE1tv3czLK6MvO67rKtyMit6fROaZA9MH4jCncnfsQjSA+zgz8dFRd0t7i9k
 ihH5iEvYfzlNpxEn0mkl+Ru8nul4NXw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNSBTYWx0ZWRfXwNrQC0huCFEU
 fqMBiUzDmzXnUN7EU1On2FXavReTVdFSYH3i2ztVecQblcQJ2SaYsu1brdP2w6xIhHdP3Gz7WNj
 906VsW82wfcQhuUt09o0jQqW177pOTbvvPC4zhu8Vj8/DfzDfsNXUhDQe5DnBnybgWuDExnboEv
 JP8DmJ5SU9PmiT6pgbi6v2jyaMQpP/cc6Inux9UoQWs2C5KVm9kqwV5MbWEaJQ02l7npSfiTVfM
 jWl+lcW3wg+2HHIob8MGddXa0Ii7MDH18SFYMiCtfjLfm2ixFnOoAb2TyGOE6BwBZE0wj96omsB
 q0qEftD/4J4lManZZ4UAyHlYRl3w99NyFQQF0a/TrSLFKXNS2RxKPVpicH+msGJMpohLZp0trTF
 nNcAuyeeTJh15GU25UGhQ/ZP0UTOQkKb2oncTRgj+Og07LlDedgNsV4IRmoNyPtn0svQLnNks0Z
 64PfvJl/jIHHAi0RtlA==
X-Proofpoint-ORIG-GUID: 16T9CcZZvds5lFM5RC80t-BJZTHylmQ8
X-Proofpoint-GUID: 16T9CcZZvds5lFM5RC80t-BJZTHylmQ8
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1b9995 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=_SGh9dyU8YcHfL2lJxYA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110025

Guard mutex lock at the top of lpg_pwm_get_state(), to make the
register read atomic against the register write in LED callbacks.

Fixes: 24e2d05d1b68 ("leds: Add driver for Qualcomm LPG")
Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
 drivers/leds/rgb/leds-qcom-lpg.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
index 109b32dd4227..8cfc9a304471 100644
--- a/drivers/leds/rgb/leds-qcom-lpg.c
+++ b/drivers/leds/rgb/leds-qcom-lpg.c
@@ -1512,6 +1512,8 @@ static int lpg_pwm_get_state(struct pwm_chip *chip, struct pwm_device *pwm,
 	u16 pwm_value;
 	int ret;
 
+	guard(mutex)(&lpg->lock);
+
 	ret = regmap_read(lpg->map, chan->base + LPG_SIZE_CLK_REG, &val);
 	if (ret)
 		return ret;

-- 
2.43.0

