Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828944;
	b=Um8o3kTELY33fJP5v7X/uVp0rKYRloplQAgHCprgolcgXvVfD+lNG/bii6w5W4ekLI+j
	 ah4/A787XETQJzPQix/tt1D4VAZJIQkmALWEpHxvVRColgdmKQDj2a/srf6V/Y+kAjYCI
	 9OfL+PGIUHpeSQGwaz1ooS+K/PSQA4Nxp9XqC0g+KN7F7f/vcfnhpuC79IBSROcdQ/wjs
	 ozzIQbL7Yr54CjdN3Prz/Fx2MEIbxo0NyntJ/KMCzWGcggyvRui8wwKuxLTiC/gRTyt2T
	 qWC7EqRo/7+VOa6IAjQ4Bo+WDGmKSHkPSm7kYGyQVXchsaRMDnv0po5D8uBD/umIcVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828944;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2HaggUT4U91ih4YKDiBpPkKFqxo4MPAJ8JB4JP/WxDU=;
	b=BWNnlKtRLphtZfnMoTvZ2FqETDcnwpwaQb+jhuDLFKWCD2tDf2rsCvn+JlJw3atCJ3In
	 yusJLNX2cHPGsBccr5Ft06UnByGmsizhs+PNOMjXyHAcHJcOsJ9TnhW70f4NoAUkXfCp6
	 ksWEcppOKe2ZxQaiGTdpYBOPusxWeoi4GdiwHoOAQR7etXHaSa8AU+Hhzho0IeRcYIsOt
	 tt+TQUrBvnmogMcMn1M+AeYv1N4zn94XmL5AIhGcPFblLg0DoWaiadPpoeVETLsDWDPtW
	 3KV+VEl+QfIrXIlmCnXfx8kYQLmAN+fo/lXUXLKzcd2SEHGxBiE++4SWjx2WgzFwLmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a1AKzutN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Onh8Hrny;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 521B8606A682
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 15:09:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 521B8606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a1AKzutN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Onh8Hrny
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ATKlu2236128
	for <linux-doc@vger.kernel.org>; Wed, 9 Dec 2026 15:09:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2HaggUT4U91ih4YKDiBpPkKFqxo4MPAJ8JB4JP/WxDU=; b=a1AKzutNk28G8IWI
	5vPapqxtxi4LMgyH6IUJv5pyZhfUT2FiUcxNljKOHPEYgUCCXRtGNVfF9KZvaYpB
	tdNHPizD6GefrJwsxEOYE4ICe0bGoVZRfbhA9bCg1Zc8J9/sUC+ml2NDKoprGhiG
	tyZQxyd/VypEUi9eXxfyG9pra4jgUk7Uafg7iltgQ6F8vCKORYiIxAPD5f3zX0nO
	IpU0EzJSrbY3ej3aTb1x6oloOIO5SLnmzW539zcT+5Y6tkVQtpLfqz/5cFZbU8S+
	G229QpFE9qjJfCDM/nWbaYqTFawqZZXUT3+dPj1qG2j4mWJ4NlRJezCy20jGFo5h
	zABUVA==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcjxt9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 15:09:02 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-836caf085e0so15909617b3.1
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 07:09:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828942; x=1797433742; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2HaggUT4U91ih4YKDiBpPkKFqxo4MPAJ8JB4JP/WxDU=;
        b=Onh8Hrnyxum3yIPWK7SAUyCS46uqPL5JPJ8h5ultyHacf7yiwExxg1GRWlxXefKw1S
         IKTKn9OayhoEgEI5ep9n6eqa5ZUJp73W4aITIU2/xFUjzEW47Q43pqmuq0GXWrA7/+4F
         nPkZeUgJKIykIKafKoY1jmUcW4IavgdDCJM8XERtzgTkY+bTredKsIybci2crxXrAZ9H
         eG0C/iTlWzQDuERtmQjkMf52sQTp+7LNwxBT3AQoJWkfyU28B6aD93P7EgHGaCV4BNAl
         Ysg8PGfNo2gsn+5zbFRy9ELAFGRAiTiAZOVj1ED7Y+gbAucu19Dj5J0cw2ofD6ebT3Nm
         uc4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828942; x=1797433742;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2HaggUT4U91ih4YKDiBpPkKFqxo4MPAJ8JB4JP/WxDU=;
        b=XHHxXzi3NXX/QoDTyV+086AfMpcdjp6jlYrrxzER0RPwl2A70Mey0l9q9mA56pHpdJ
         o1CDBlkJWoT8nDgrGG0cxWH1ssb5NIRkELTBuxAajCeIADzX+zwvwUgr1FfqcU8BnEZQ
         OzY/qFaj6ByOBoTr3sp3sZY0F8ODMHyCvU/zu6eVRP+qaqzlI+N+6HxyRj4smfXlGG0j
         LyxegwXjmzapw9BHVvyRg/j1aEKh17rgOcBZ+9lH6pPRwkXoXIrTUZN5eK7B777W1J+w
         oln3rjDavQg7LSMkJBKsUjU7HxiO0fPVWxokz1U/3nhdn6qGBe+4lLBJ7CbXuIMlOkP2
         vb3w==
X-Forwarded-Encrypted: i=1; AL+hErE8lQstU6i4P+MKxhj9TnOrck/c8xMF8rr5PkHFotOJOvu1mhCTnRjeq2NuAktYroc9oN4+uYx9wEg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9KFoRgT7BjjYb8+kIwQFWAmbANTZRm7KSkUqiI+77lRgu/Sor1
	4L7E9Xpv6yq0xsqeAhAVEpVAc8a/7gVjMpIKsYW30qoyK9UzYNClySZfx9cuYByyHcy6UIQ4kOH
	ZIzL/3Ua3qL6kxBfbsomh3GvwAsRdtk3Vg0LttERDCcId/yoDqRchd9/hEqezIAU=
X-Gm-Gg: AZFdTZcKOEqsF31seLkIMWLZHT1Gp4+TdHrSJohM/2DEml0Lw3pCp5lMHTq7stf/urJ
	TuNI7dfGvOPhBDp8keXKvmJF50lzMAEN0wnHBi7liwRC5HCD0GeYl/Jn3ALuxhSGqUgRVa3eoWK
	m8qoAaaGUS/QJ/QPcGn5cbkzlAJ/78qDHs+p0dYglvoB2hIWMAs2QmfTl0LAC+FUsU6v2aMiFx5
	BjNyByx2PN7GHvHLV1KowLnbr++L5G7yOOKYUKOdhgMP0RoYchwac+qc93qaUlrj6oey20a8Gk0
	hvL+iw3FrNUZ2EjQzm5Aye4d6AlupOnEFEGRpVbRX6pQhQCLcj2znZum1iPAK6M+ea9p4urobwq
	mEX1qXY7cpEpgKFBFW30almcOgD9weW+oiHInEMgKoIKTnej4JOC5QlDNSq/953FCTRwoAFOsck
	jdzMeC04GuesSI6kfzADjzRSGk9fGVTISE1ApF+GE2ODOtDtYwoUJo0g4TMkZttvI=
X-Received: by 2002:a05:690e:134e:b0:67b:f249:5b16 with SMTP id 956f58d0204a3-6802db01f27mr1405551d50.55.1796828941565;
        Wed, 09 Dec 2026 07:09:01 -0800 (PST)
X-Received: by 2002:a05:690e:134e:b0:67b:f249:5b16 with SMTP id 956f58d0204a3-6802db01f27mr1405530d50.55.1796828941103;
        Wed, 09 Dec 2026 07:09:01 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm42717845e9.1.2026.12.09.07.08.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:09:00 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:08:36 +0100
Subject: [PATCH v25 04/11] crypto: qce - Cancel work on device detach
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
Message-Id: <20261209-qcom-qce-cmd-descr-v25-4-06fa78ed43f7@oss.qualcomm.com>
References: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Udit Tiwari <quic_utiwari@quicinc.com>,
        Md Sadre Alam <mdalam@qti.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Stephan Gerhold <stephan.gerhold@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Peter Ujfalusi <peter.ujfalusi@gmail.com>,
        Michal Simek <michal.simek@amd.com>, Frank Li <Frank.Li@kernel.org>,
        Andy Gross <agross@codeaurora.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Vignesh Raghavendra <vigneshr@ti.com>
Cc: dmaengine@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        brgl@kernel.org, Bartosz Golaszewski <bartosz.golaszewski@linaro.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1991;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=uehExm3m0QCMYWDijiTQOE3pDGT9F/lyxwmdWqryqno=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGW78z2dEjubpzGK5oFFtdihzpK04fzkL5n/2J
 Y50wkqucO+JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlu/AAKCRAFnS7L/zaE
 w653D/9TiZuYVvkjGMkBm4Kopc9BvIp1R+yyT8QvWitOe2DMO7rKduygDEGFqqRYaCtTH7GIhR2
 vDdhIQfOX3ssI2d0XG/ydMbl1FEnSBcyuaoY9vjZLiYg18Dzy9wkW+BTSpmHsM0UXa0LuUEq1rV
 8zoq+mIwr2wxjF6luk5VPuvzH+8h9Az4aGxrWzmnyW63NFE9yZq8HN1BSJyAgSb6jaD8PZzYcQE
 WRDzqo7amTk1y6jsl2RwK5JYUembZB3J10iZGB/hXWakWy/z0B7D9i4tt0Y+eSui9GTVyEM+Loy
 uf57iP6nVvArp2uQivKcCMryeuAm0mXYlZ4wVm3Gn9Yib3RiwAkiH3T8xc8mx/H8Oy+idABL8Vi
 EON+aHXo8y9Wr3IbrbRh6qfOXXY39HMQnHw6llcvuK6H08LSFtncQnGxQF6xIVT3FCy7gDnuptE
 4Vmn9gaIMmj5J8rRmYd1JkwRSLhpV2CMgssDLqwhu8ykZXFc6GxbAGPVY7L2BS11yFhyuy9fhCP
 KtAPWSxcaQ8JzOsZSExD5WgMJtS67cewaBK30PjtcQFFnRk8NvEyGxO9wzXw7eyPXB1amaCg0cI
 OyPfvdbIhFlfwDPAS1atCORmyN+9pqfrdfL7qeuO9g4KB5rKUZ8JndKq4tJTx3PPCg6wm4cqE1/
 a/tYSMS6dJXKACQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: k80noxCa9JhM7uETS8gXbLOLph8xn3KM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX5tLxEEcVVzqa
 7p/cblL/GZH1XO3jzESKpSeXU9Uoz6i/cpGvwReAYvnKta9Q9WXTZeOm4Z1O481Cc5j+7XfNro5
 +GSVHoI+cj61mC7OYUPr5ge4I+DIpT4=
X-Proofpoint-GUID: k80noxCa9JhM7uETS8gXbLOLph8xn3KM
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b196f0e cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=c92rfblmAAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=fKextUg1AYsGx-7qMEgA:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX68TZ5H28sJnt
 JjhN9/YdrhDiSVMPQgVQ78AG+FTLkAVyraA93SLLeqwHnSNtmgV+YeRImoyR3E88p25KNLZ+363
 ZF9+EgRHvv/qeAxH0+V9QY1vISRuusOQlsgk1WPxRm5p8O3jskmH7x59xp64UgaOlnPoV843DrG
 HyeoWeL4tCeurAOQFccrqtLLqj7c7F4yGleu7UmaZFGzJfVJJU3Tka/cJ7XSp5g59kcMJu5dkU8
 IlEDX5HT+ld44lQIPz1l3lzLobHqSRg/x7HdzYSKg1VRfaUzqoR9xOLCMycCdMm/bz8rWIeNJP6
 KZyreHVlSJ9YvsDZ+BQpUIY7K5Bu8kBJEzeBhpLQYdSl/69/CqYIVvAhKEuKq5fKcXYr3q1RVqt
 8kbiDBtD6GepnY4Vq17WXgRfUJ+/DauueUn2zm4Z/Q66hHj4rSJwHkE4ICY/TC/3I8Q8ny69Kvs
 cNvvO+I8gjh95AfhwMw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

The workqueue is setup in probe() but never cancelled on error or in
remove(). Set up a devres action to clean it up. It must run before the
mutex, the DMA channels and buffers are released as the work uses all of
them. Disable the work before terminating the DMA transfers so that a
late DMA callback can't queue it again.

Fixes: eb7986e5e14d ("crypto: qce - convert tasklet to workqueue")
Closes: https://sashiko.dev/#/patchset/20260427-qcom-qce-cmd-descr-v16-0-945fd1cafbbc%40oss.qualcomm.com?part=7
Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/crypto/qce/core.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/crypto/qce/core.c b/drivers/crypto/qce/core.c
index e35027093baa6d5eeb3656a97f84d9553114b74a..be697ff466b7d366c9f6ae83220463a2bc43994e 100644
--- a/drivers/crypto/qce/core.c
+++ b/drivers/crypto/qce/core.c
@@ -203,6 +203,19 @@ static int qce_check_version(struct qce_device *qce)
 	return 0;
 }
 
+static void qce_quiesce(void *data)
+{
+	struct qce_device *qce = data;
+
+	/*
+	 * Disable the work first so that DMA callbacks running until the
+	 * channels are terminated can't queue it again.
+	 */
+	disable_work_sync(&qce->done_work);
+	dmaengine_terminate_sync(qce->dma.txchan);
+	dmaengine_terminate_sync(qce->dma.rxchan);
+}
+
 static void qce_put_parent_module(void *data)
 {
 	module_put(data);
@@ -290,7 +303,15 @@ static int qce_crypto_probe(struct auxiliary_device *auxdev,
 	if (ret)
 		return ret;
 
+	/*
+	 * Must run before the mutex, the DMA channels and buffers are released
+	 * as the work uses all of them.
+	 */
 	INIT_WORK(&qce->done_work, qce_req_done_work);
+	ret = devm_add_action_or_reset(dev, qce_quiesce, qce);
+	if (ret)
+		return ret;
+
 	crypto_init_queue(&qce->queue, QCE_QUEUE_LENGTH);
 
 	qce->async_req_enqueue = qce_async_request_enqueue;

-- 
2.47.3

