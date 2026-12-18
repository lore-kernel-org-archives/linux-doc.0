Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590094;
	b=JEtmD9vyfwN30VqSce/+qjKt/OYtvkrsWDmziqFeKTk5Pt1cyFBO/inPmV20yYx6MXs4
	 HJw/z13z/t79NunP+DJtSvOcgjxCzitUaBoVIoJjzzmP9wUYjgQdj7bMzoA4n62aKaqQF
	 ga+s0dcsLD4p2h+EvvT8ZRcAR9QbRK+U4/j8P8MLUbbW3ecFhQNUYdgnXapByBfgVE0SP
	 fiFMJJl7lRAJAjX2ubehW1S6SqPgGzNLyWB5f+V6FdZu0PFyJM8SKdc1bSJiY+OizzgZe
	 L2TTzNrCavSuYO7Imdx87bPzaHqhPWO50VEOKlRXcwHsbcg6Cvr9Dm/uWZCAcbECotA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590094;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9f6V1AgXkoW167/UdSV6dmbqPvhSTz6YKqpllkbNHvg=;
	b=s7N+MKnQELuoQULFGbS3ytZSBJIVYbpEjXNfxbGPaSzHUSj3Q+xV+54YpofrblAX5o//
	 CaHAdQTVVt/C6xOY7Bwj+WY2xUL9f2SuuaBI2HUdQ6T/sozWpxUGyIv+od0nATAUmKXmh
	 /b5rD6zBoV9oWSR5S73WBHzrwsv80mpOU3x9KC0OaM9TAFae6H7d1hyQFBd3SBnRvX2qi
	 eE27Cy9VGMwVKjJTA5XA7eF0VYSrpkSdZp6Qrt1eyHUMgkLjgAUHxHW2JPMhbRnE4PBhj
	 UC1BGvGohS+1noVvpMR2maBRg4a25LwL63Z/Qm4BQ7Dd0ux78qYIvOgPb6T67bZ/S0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QjkGWwn+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZZqahhXN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11381606A334
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 10:34:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11381606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QjkGWwn+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZZqahhXN
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QenF3767978
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 10:34:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9f6V1AgXkoW167/UdSV6dmbqPvhSTz6YKqpllkbNHvg=; b=QjkGWwn+Lo4d0Wa2
	pfpTz29kPVFgD0YB0P42VBx3LaPajj3TmYpwApSoEQ/JTJIx/orYxjmilmdkW6ez
	f+41beEW6XxMhysQhuVwtOmeLaCPCH9j1z/DML13x2YHrqGAIsnERV9CgWzFiSeN
	Mi6v18utqHoiJtZeUksenzz4Xh82a42UgbT0Sl6YAyILljBiZu5tVQqpzK0Gfwpc
	6pXlm/xe1rjitNwHeYMdXyHdvMV4pniuLdUmxGQ/jVJRZKyfOQtXgCI69VbcUUCV
	nQ4c48cX+vpe7vAkBI2jz8PC7fggv0PDjX8ms2wiLvbG8qy5EUCoFCOJgWk97jwO
	/Bmxog==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vagu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 10:34:53 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3425098ae4bso580353eec.0
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 02:34:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797590093; x=1798194893; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9f6V1AgXkoW167/UdSV6dmbqPvhSTz6YKqpllkbNHvg=;
        b=ZZqahhXNK6a3pC6bvtC0LlP0XUTMlrLLx+z37TRUmDhpTSkHqWnT4hbmV3gsy0PiOY
         fbw6Xgl2cym61pf69nUm2/0P8MUnRAFqEQQijwlrl5QE2ULuBI6torVeNhjh+wUrPtxD
         yTvg5jz+pzCjErupOQTrPwAnEMMaXoJTClk39VDoCJBeF9hF0ztCo5nvYveX4gXVhCae
         y3vet5FgvUh/Pa1snfKG47ChekBMdX47z5d2pcnxYX9+yf5lJJBx5npccWrUHbU7pi2n
         bYQXHBaVTSH3RRBSupvNrxthQjKK8UdAF6jQtjeK7I/ID01Os+1Sfae7Fk0yhYM1JotL
         IesA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590093; x=1798194893;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9f6V1AgXkoW167/UdSV6dmbqPvhSTz6YKqpllkbNHvg=;
        b=ZxjbwnBwVPyGLEhBKx+c/jKE+HSu2vAMUoGNFvwhMJ0t7LkjiE+rtAhYvjbKAV5akU
         R17LfSGLe1dteELgJmxI3UQqSNW42NGkOIeDxnxkHssSVjV908WpFDlO/7gCmvalpSJy
         PrBYNxo7n8Kgl2ANOBgUDfgwr9ir/5wND2sTqD7cMcYIesmBYvcWfM6y52B2DvJvmIOG
         Bd79CxLotHqBC/gD7MrQmTdml9eUOx1XXwsNlcutqC/1X/QgYjKn3KZNaa1jR4HXQNa7
         +2G3RhxahmRhrUTAUXlJ+/csnJugP5IAPzzxUB6BPTVUPfFspupapJfvuIxciktqyB1P
         ct5g==
X-Forwarded-Encrypted: i=1; AL+hErGKtjITzY/su26OySt2R3BtqoCADuzWqQte9YcagfVwjOc29OYq2PGIB/gTfak7zbt2ssgSHYcq+4c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJvWjcQTPJXIM4cx0OKeakK5eGz2DaFHPEGv+gO+xvX+68NIJd
	DOw9DzivYV6RYmMy0ciXhxVIhPmb3ypvMr1dxYNDG8tHvyVJRmX5uzWGM2N6RZGQ6Y4F77EIqXh
	0h/eWaTYYfobruoMYt7VqqP5/l9SOVVLSYDPOQVr+7/zUKrNXAGESm3wXjgymYz0=
X-Gm-Gg: AZFdTZeOgC8YBAbjJryOJ/aN9Ys8qWiN9hQ45qNdbatPbjronqFJN/LDMRI1wdsBJnO
	FNfRDp0o6NT+EVN7P8LR1ej6rxyQfmGYaZkG7K9YZMzVORE2hKtXpFd5HVjd4wLJjsGWNxEEJhB
	UWfXhc4A/pe/OYV1pNr8au10bJpVek0oUcfzzUQ+OBOCN6nfHUWr7F6JX+pSJPNesuGrYpe7hev
	y44HVabrallh3gQ3tHAOwYhewWKIgBYRLgTPE2G5U0P3uhXyn6MeSqtFZDi7P9SW1J09ziSw+20
	tW/LWvVV8Xd89Da3mFSNlMxkMTMFbBwjAJLjPFA37cOblLgTzwQfWQG6fbvRI9z0ObHVdWHxTbu
	VGkN5DpmhBe5nfBxQGeXBLyDB3wsSds8d+o8PDp7a0FeakY67yCowPW10VCeu6fB6yFHosirH81
	NZjk2CHgBXp2d33Ng8/K34Gjx4UCn9xDy1SI3M
X-Received: by 2002:a05:701b:450c:20b0:1b5:d170:6393 with SMTP id a92af1059eb24-1bc0948efbbmr4401433c88.6.1797590092627;
        Fri, 18 Dec 2026 02:34:52 -0800 (PST)
X-Received: by 2002:a05:701b:450c:20b0:1b5:d170:6393 with SMTP id a92af1059eb24-1bc0948efbbmr4401409c88.6.1797590092070;
        Fri, 18 Dec 2026 02:34:52 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bee8bfe156sm3687407c88.10.2026.12.18.02.34.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:34:51 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 02:34:47 -0800
Subject: [PATCH v5 2/3] leds: rgb: leds-qcom-lpg: Add mutex lock in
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
Message-Id: <20261218-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v5-2-ece4e9005d76@oss.qualcomm.com>
References: <20261218-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v5-0-ece4e9005d76@oss.qualcomm.com>
In-Reply-To: <20261218-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v5-0-ece4e9005d76@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797590088; l=873;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=O+nMddb/NhOCBBbKQFUZVuMXNSY6SJLOeOy4bnhXYZk=;
 b=MaogjsHGgyzDACGwsU1Isin7Qyt/U3vIgQ4CpJl/XWIlWzy1q1I21HsWLFkunQ7bA0MXutqLR
 RSct6FE8QYoCx1y9eT+cY2lEtDEz79u+J1ove0+xpZVNII7D0y2f1wt
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-ORIG-GUID: 6m-LclrjwJJq9BhNw0QwNTu618AAzOw1
X-Proofpoint-GUID: 6m-LclrjwJJq9BhNw0QwNTu618AAzOw1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX1JAE3+dJsAbm
 a3s9oFtfvtVjv6hJcSPfTbgBO4gBwrOW9tE0X7aQHisGkuSE9jCFryjY7jeFMBuxoxemcIo9Xuz
 X+4y33wJjA/hyvP9WQ7TeFfrWLuLz4xbi4nPDDMNtE7PXoeqYP8nhZOJ60ntCdSmjxrHPhrrKvi
 TL6qEn7FeIenhYVsO1OfFN//G9koSUs6I98GI15Tdz2zWDyKdw+03aRGtEE8lw82yz7zQ4osN26
 Fv8zWu7WF62NBl3TMIKM36wugATo5PJa9lU0ETQDWarfbOj0YHccvEnDOzZIqKv4PYiNFKcay/q
 N9APa/xqAXxyr4dfyjKyZe2JDbe/Xukpkpvng4DsH2QRlfxx2hvrgm3T3RFCX1NO7xmt0IHHPT/
 wU+voZx31arAbxaqSxRDvxAm8a+45/pAz4WKNt93c6dhe7u7+ik9W1oTNlxb+pv5YcfPiSQbeud
 I0be7IXWBMe7HpUMKjg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX4CA7Bmluf3x2
 fvZR0ZXECxNCPA3guTGtwqU+QbhrbGNwOaYmkZ89zJok4OhG5fp0MZuzxUeyOpvy9JaCnCxAfpA
 tsbogiTPZCn6lvRKIqEeSPAkcHeQoZ8=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b250c4d cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=_SGh9dyU8YcHfL2lJxYA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180041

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

