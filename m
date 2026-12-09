Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828948;
	b=iDu0jhI5ArOe3g5X4+DUpYX1Ugjvx8g2o6wiL7jngMpHVwS/SeGJtt5NXnbc3FQrWz6K
	 AbtvfRuSxfIpxGPWSfQV7oPPggfbkDZBNoTWAZMmLTq+PNURDs00Xtcr1+L9qQcXRN4vn
	 LpA+c54MsdOFYka2ip/ZcCCk7JwxpS9sC8Nx3NmNoQp2iWi36CJgKa4CKHLMwh/Uad0YY
	 s4SA3nugwEUoli4Kn26wZL5j1LKF+eLZe9ynYdO2J3i4yXgXHILd8BPiaoGIH/MIquJ50
	 jxP/nTL71XcWkn5d7OqwUumKjt+TAooxfk5dK2D2NEMV2y9Y6yCZyGv7Sh9fm5lKgsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828948;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dlUkAFah1pDGr5QHrYV/fCibSgsHOCGU+1f6tDZ5iKU=;
	b=iTursqAASj6GVZCxjGAyhc8mjg1cvgsu6wobBkkQngsotm9JC2O6nzYL381Wtin4kbpM
	 IbSQEwmIVfhEKTvfiIampQJ2MJzaAD4+74cUIqnLGlO93e+uRN1KBHSqyPIbM1iV+Vn4d
	 dqBZhoIWWg1HoY7EhgZ0IYgxyOJUSprMVVK3h935xVWRyo3vALAvQXspOjL9KKbr4QKQh
	 nHuuXUx8vmQNBJrUyamy9XuQ+KddV7JLKtCDHK1VVpLNXryQU0xfUb1uLBu+SbjRPOycj
	 5jViEwvEt5mRPhimNAlkOJOpYIV4J7XBVB6QQ/XReLNuzSyDT7aTvpU+tGabaeUtH4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vdy4cBt2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fcV275pG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E9E1606A693
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 15:09:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E9E1606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vdy4cBt2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fcV275pG
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASm7Y2234452
	for <linux-doc@vger.kernel.org>; Wed, 9 Dec 2026 15:09:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dlUkAFah1pDGr5QHrYV/fCibSgsHOCGU+1f6tDZ5iKU=; b=Vdy4cBt26U2i8MPH
	oWeEZ1WAmoRTzq/lxJ9f8LdNgEwMN3tFPU7WXc8VEk5fynDF+ys6VBK3eL8RxdeO
	h8WNEs74DubHwZqWsvuuQAIR/Z3hIRWttIL/BSlxobXKxd4pEd3x3ijcbA5R4yZW
	H7ktJDuWsyKC91ISZ1vUBbXkSTxAERqifwUKEP/mKWjXzBUC/RUBCthIRt75PfI9
	ciUsV5P+Zwtw5/NRxulRkOYV3v0DNwtGQA1mEcdtGUvwz2Z+f/+UD7jx0ArikZJ4
	xoXYMEGvQQ4aBk4bv2VXnbStmr3GLzcKjIB+1HcEr87gYwRLTtGpe0+M6Ky/teHX
	Yr+Ktw==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcjxts-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 15:09:07 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b18c67095dso15542017b3.2
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 07:09:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828946; x=1797433746; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dlUkAFah1pDGr5QHrYV/fCibSgsHOCGU+1f6tDZ5iKU=;
        b=fcV275pGjc/duXc3CW4693DdXY7iFu0DedbRp0U2dEjhZMiPiOwY9oD4TY7Q51t6MT
         ai1iWAc5SWGHUvMoV1wDK6YNthy7G/+hJp/tGIv1ax++2XdeZPglAxuyTy7EOqmXLhMJ
         Qf2Fae106GOrgFMdoTLiFmfhVSDtbGiZCmcTTBwr2dfq9cU6R32KNi9Uwt3GVNLuNoEe
         o/ooy1FoYVutbfRtYpPZJcqWlX99jOdfrx8RfzayHkUyLHYpfIdnR3GsZkWY5slTPRba
         REKQNbuS8o6rNxNFWBtq03VFPrAUcHBOVEkK3p6RYm4qlgO+WSUM6be3jUb3901CH2LQ
         B9fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828946; x=1797433746;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dlUkAFah1pDGr5QHrYV/fCibSgsHOCGU+1f6tDZ5iKU=;
        b=CdPcxgYCYw0Ve4j5McKWcP6I6VgajFYy3nXXQqt8B8H1HK30JA8IZDQG9IzWJXhxU2
         MOSU4EMUedYUsKJNDiZIS1ST59NX/oLmQV945rEKOLLBpft9Yj5sGZdRHDygMFDctVqS
         JOB9ODkcM8G6vyX1Gc2paXLdCxY+4n3MJ7cdPmpLCeqhpXk7xc5CSwtQyN8uTyZPgqNp
         Nx3n5znKZwPK3Tc2Gi/ZNMcXLvT4yPdQI3KWvoymlyAy2vAQyVNSBNSuvg+joTbnV9hX
         NNAMXaX4z5MXSYa2gOaj7S9bPZE2y8QOOvhrZ7RjZtUMCi3K286v3397DG+VetpF1n0B
         Fb4A==
X-Forwarded-Encrypted: i=1; AL+hErGZArOvgCwhqCySN1aObUZpIvwh/dAvw0Z6WQgr3xnrcBXgQFlOt2o9R+pEiQ6gVDxeoxpa4QVtxYU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/QqnhceQ2YU1l5i9DMUYwT2fsWFzrs/8Vr00Xfyki0L3Php/vE
	N8CpRAaxSh3unUQwMl+OcGetjrFcJFvQCFyEDaMrnXR7mM8yPjkP2nVQ0bCZqTAUJckx3gsfeTS
	InCC31hD5K6cXh7It5D1A8gi77Jk5stWesC2xJ5E6+D8IdtQMNcVmxVKWabyuTso=
X-Gm-Gg: AZFdTZedQX43k7T9zSM3Kv6rSSBlAtw1ad7Kcy81h1EZ1xYmkU+nH6WJUytQl6PlRYA
	WW3aykOkhzvzXXrsrSHegtpI/i73cs2TkbrSXbjqPPZGdcmEPVQXtTJow/PVyVgc9nng05sOxyG
	HmTkkKHzs+vI01TPYbrTlI/8ZUhAan9CBhzGaUrectwepxmoWgVzAhz7GGAzQ8CQ+2ZYhrmU7tx
	K1JAOzKx5M7BD6hFo878DUy+ndqkDbePZy8ol+hj+WgxZBubx+0zcUdQCvDvojEFN0rKepAGHDd
	2AYTGW3QoUUFeFkm8GBZlKZZ3yn/Icg1dNXv/0Ir+44BvUqemzE2Nt+jiVuAPUfr3U4MsB1z/7m
	oT1nqhjL7qhiGBNIylGohV8Y+ZXAONDP+3sI78YtB+EEPE+nrlBtCu/1VO9YeyMO8aLmOciLZSF
	h+SQKt2PJ+ZfaRRbzo/Bc90K4Vo/Q5eU15H2BmLLu8APJyHHrcIri2vPlxG0ji0Pg=
X-Received: by 2002:a05:690c:dd3:b0:8b5:4cff:d81f with SMTP id 00721157ae682-8b735b41259mr15108767b3.42.1796828946355;
        Wed, 09 Dec 2026 07:09:06 -0800 (PST)
X-Received: by 2002:a05:690c:dd3:b0:8b5:4cff:d81f with SMTP id 00721157ae682-8b735b41259mr15108437b3.42.1796828945728;
        Wed, 09 Dec 2026 07:09:05 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm42717845e9.1.2026.12.09.07.09.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:09:04 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:08:38 +0100
Subject: [PATCH v25 06/11] crypto: qce - Remove unused ignore_buf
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
Message-Id: <20261209-qcom-qce-cmd-descr-v25-6-06fa78ed43f7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2066;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=x3OlcFPgbKiik1SKfV1TfJwGI0sLY7GugTzS3IHjgKs=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGW7800vpHBPknNJOdAOx4/Dv7ADP6IAR1CLnC
 i+UgtAXOOaJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlu/AAKCRAFnS7L/zaE
 w019D/0WfNF+vphuHhWxt4zDqqbZV83zvsi9vz3bZQ9M5bP9VunMDSpHRd3VmGoAjwdml3KEeeU
 Zp8B0wZgTBoB+daALNbDJ2spYIi3X8OWfWyfUGzi/vR3ZLrv4PayzPjLq6oNbWWWhZMHS1oOL/d
 hW26D3EmVETW1nvgordK4TTvMLKB7myLXDsyJGWt1iwG7CTToi/F0X+P72REL5LRiYTc5cbA9T4
 /zjJGj46loCETBEjzA60h505bQZtceM2ttsvtC4ZhmwDcCTKq2mx0NhxaP5+WXlBU+tDssurG3E
 QreSsMGXdHDhiOJpMzH5SWdDxsS0lUyiZHH48A9rhUSblzWqIvJjjF2SwFZSdt9+NeDCT8utt0v
 sy96XddSOtBtQBUaSaGW3a8VIVT/qHo73J9LeH57kU+cwgzg3kddMn3fU90Kemu3WT2Apj4FQzF
 4teqmIncg1zOQW/KZLCeVBmTnsryNt5H3IdX6mvGnZXlrDCwgyrAzbdRLrwbRG+8v+vn/xWwQr6
 84bHUetm4Stz6vfS5nAI5jZV/c5C8pshQLCYvwAK+8X5F72zxmFCAr2VS+edmLieLi7mKzp30Qz
 vTnaKMkBIx5TclU6oR/XX+y9t2XrvUsZTnPtii0Q58fKTo4Zd/oG4mskHNQx3F/oMGiRkJg7t13
 eEk3KXhMSDs1eAg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: OIzv1n4dNqw9zTbuAw5Tptsw9D9GWEs2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXyvGVCr2S/ZD/
 DqOJ1Kv6C8W6QzoSzUpK8pCNKftA6RrmeUyIaklIsWsdUReZFpj1CNHj5Fp+g3424BoM3KKO/Dp
 Ofn9ekEKNpHNkwSyzAaBd1wPtFn2RVE=
X-Proofpoint-GUID: OIzv1n4dNqw9zTbuAw5Tptsw9D9GWEs2
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b196f13 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=KKAkSRfTAAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=tWRRbWwrKX-5tUpmLDIA:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXx9V2/6pawbGx
 BT4zewYpmzlxpyrjKrnbBeOI+iZdS0ViRJnQmwiALDi7QeleUWpxQjkdKJZ32/LyG9UArgiaiBt
 QNv+gj4cFMGI8R/oK2mbsjIAX8UUz4D02kwhUnhTnpjM11UEr0uF+ran96ZDpwFJLgUG2NP967y
 VvhoQ9IkGO8PNFpYNqmfP7ABzeyEwrvJ9Wk6s0E26Xf6M8ECVsu0/Dt+gltAa5iQbOdgbb0XKhs
 KECmbmkzYAF5vPcbuTJNu1J+bROn0WBZg7yCpJF7rkBRw6vRNpe0oTSPRYoDwHsFFzsD9uzur3Z
 Cc4Y1zaJYtPMJJIbYpuE2dUtqlMhh2/5hz+dgMKWLkXH29T3Y2hbIMNzp8WA51Q+nGDrp1Huh7k
 gTEjJ0uOza6HMLMt671Z38E+XdGzPtHz9xGJHeryNpR1/UOSRdMak+aR1Tq7eK4DHl0UlChTLfR
 /SYa3e45sDJBM0wh7Ow==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

It's unclear what the purpose of this field is. It has been here since
the initial commit but without any explanation. The driver works fine
without it. We still keep allocating more space in the result buffer, we
just don't need to store its address. While at it: move the
QCE_IGNORE_BUF_SZ definition into dma.c as it's not used outside of this
compilation unit.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/crypto/qce/dma.c | 4 ++--
 drivers/crypto/qce/dma.h | 2 --
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/crypto/qce/dma.c b/drivers/crypto/qce/dma.c
index 0df06e2903f06f8b966fa58befb26efd5bc50a68..8869b77484d8ba938f2b55be19cef4d1b70ef2c6 100644
--- a/drivers/crypto/qce/dma.c
+++ b/drivers/crypto/qce/dma.c
@@ -9,6 +9,8 @@
 
 #include "dma.h"
 
+#define QCE_IGNORE_BUF_SZ		(2 * QCE_BAM_BURST_SIZE)
+
 static void qce_dma_release(void *data)
 {
 	struct qce_dma_data *dma = data;
@@ -41,8 +43,6 @@ int devm_qce_dma_request(struct device *dev, struct qce_dma_data *dma)
 		goto error_nomem;
 	}
 
-	dma->ignore_buf = dma->result_buf + QCE_RESULT_BUF_SZ;
-
 	return devm_add_action_or_reset(dev, qce_dma_release, dma);
 
 error_nomem:
diff --git a/drivers/crypto/qce/dma.h b/drivers/crypto/qce/dma.h
index 31629185000e12242fa07c2cc08b95fcbd5d4b8c..fc337c435cd14917bdfb99febcf9119275afdeba 100644
--- a/drivers/crypto/qce/dma.h
+++ b/drivers/crypto/qce/dma.h
@@ -23,7 +23,6 @@ struct qce_result_dump {
 	u32 status2;
 };
 
-#define QCE_IGNORE_BUF_SZ	(2 * QCE_BAM_BURST_SIZE)
 #define QCE_RESULT_BUF_SZ	\
 		ALIGN(sizeof(struct qce_result_dump), QCE_BAM_BURST_SIZE)
 
@@ -31,7 +30,6 @@ struct qce_dma_data {
 	struct dma_chan *txchan;
 	struct dma_chan *rxchan;
 	struct qce_result_dump *result_buf;
-	void *ignore_buf;
 };
 
 int devm_qce_dma_request(struct device *dev, struct qce_dma_data *dma);

-- 
2.47.3

