Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828958;
	b=i8+HfEL4eHrfNlzLD02E8XZon9Ybz/E8hq3lGDoN+4L95AH21OXitKud1mpgcfUttocg
	 cDVlg5xg8mztP/dfDZrW9c8BWPacZArQCdGCVyZVTrDPYOa1uvb1UiXHxx8OarWy/A6J/
	 Sv3vc46GEt27u5vOk/4p49Q63a0YgJpKM3FUrHRPEhXyLNvyiRQpx585k0az63c8w6FvW
	 QdNixNw4kr7k+BqJCyS1AetussaD6T1RInNAt7E26ClgoAciu5zZYQJeOOS+hQBFLJo4p
	 aRFpeSDSM7mXAfaYenH0lWgKp1gwv7ecOjubB/q2nHHcrVsgjvxmdorgMZK//JqmNOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828958;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8NOu7i8FRgTUfu4MLns8K38pCJVjSc6NYJFwEdMZDq8=;
	b=DlP97KlZZnlM0LIxWqHDqFuirjxwcSCUdiSVNaYvvlb7u/MWQug8UbmGmTyf1iwRNou/
	 xg8mc7maYJhhD1fXI/l6s+bz0jc1R+oUQlT+2WqIgROOjfZmmS6bK5X6yfLDD6FclL0Lf
	 dhVhidoBxSRagUwSDMhuoDopbNPnHGs8y1/E1aSa46V1OJlTnR8tnKXQcXHg0drrxR+PZ
	 yu1e51ojSx3S7bW/E7Y2V+a3e4gNRtNdtE9xBdYALPU/5PsDcADMHBNRo+z9I7fe0usd5
	 y27JYvCoM9iXzryKFDvk7ztN5j091kvKs07bAp3VAy3D5DqBob4p6IHw6CWUKn7ahOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="YDWAtoN/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VbuoroDh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1054C606A6A4
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 15:09:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1054C606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YDWAtoN/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VbuoroDh
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASRSQ3665745
	for <linux-doc@vger.kernel.org>; Wed, 9 Dec 2026 15:09:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8NOu7i8FRgTUfu4MLns8K38pCJVjSc6NYJFwEdMZDq8=; b=YDWAtoN/0eaIYL18
	KamJnaEVTfKSyyTzvfuauLElHWjJmebnULqo/rmbBcj1bAz7uQ6/Kc9AOzlHOKZo
	o4+jRpu3o3JLUh35W8qRV6fe7JNMsxAe64XNR2KIaLSZv6INN/KaZKFbyXfrO53u
	kRHgJvne7tFQpvsDThCVBUjVPJX7S4ZQb8OdUZZMEd59xxchdYKbsVqBolwUZ8iJ
	7ohBSDdGGo65+X2GyI3EZvK+sC/1rOi8JiOrNo267P9mVA96zhOLYZtf+6OtGrmS
	bzvcbTOvHZ44hR41n+yc3tGT9WTeI7wi5U9OlzguGTukLi/aostjgJC78swD6eTz
	BGMK1g==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9ab7ty-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 15:09:17 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b51464f007so16910217b3.0
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 07:09:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828956; x=1797433756; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8NOu7i8FRgTUfu4MLns8K38pCJVjSc6NYJFwEdMZDq8=;
        b=VbuoroDhMOIxs/rE2orekhaA8fAE3LSJY20BU5gB1AW1oMFHd7K/fg1wI3M3A6HHVu
         FDlGnyjFJTgM1cUm1CryV9d8k17c0f9c6smM31cmoMdgp6agqlpS2QOStmztY/0ee0wn
         1hn10FRJYD/OaAj00UgAKE14+wstqO9QhXKxc/+BobW08rR3M9wLahf+KxZWKKXj/5Sg
         hRqIaJbf3OVKbmFXiAjEX4oHTjk84uvKIFVfxbSlNr0rmR4ixefwxCbNi2qqmrMJYM09
         8TSoM2WSAh272YObty3FRM119zKtgkVFOM+azIReEfEwpPLS477YGctZlgn8xHSPi81y
         ryGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828956; x=1797433756;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8NOu7i8FRgTUfu4MLns8K38pCJVjSc6NYJFwEdMZDq8=;
        b=mDuDaw+vbI34S/ot0hU6gR9JMcZIi9P5QKEzQCJuCgY649UyU+AsWy3KSgmvPbieFI
         B6vN7HxNV0MmgRr9K5dO6N02kJ17v+ZNj1sEyHJMFxZ9STcRNLYwcPly3INFJSXGxdgZ
         kf6n22msMDzyLYMLRYGYB5lO4M2ragmkvF0Q77YMDUiuI5QgdmyGKgilAcGni7sW3/u5
         ck+DXd/mgCg8b87NSSKoQyfZmGdyLJXBZQx77L1hiwPjwLtZURnI6yynnhEcXMqvIS62
         Hnb8dublt5Rhr2Lini6itEjHAJV4bIpBWvfuLvildcvFQhqqNidqag5rbDdWAOieIVWy
         crag==
X-Forwarded-Encrypted: i=1; AL+hErHVqjPAKx3zJLAbodcTR6BX+V1SfGDeuKRNrHJutwAyd5RBgiYEmH9QsZ4O2ZXZobVxvdHDSLAL4Z4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/QkH7KOzgE9HXvmKpwaSsGL0iAY7npPlGY6wENrsWFjqR3zuvx
	kS3ac1IY5s6J914at6xbNeEnx9KWfYlCRQYkHotr5cT4IEPxmM3o2rlkwGbjnOcigaYx0spcywt
	WhTgXgQHAVDodrXsG1CPORGd8rxo1/7fVqxjFSb0tzS5Efj/tAcwTx/uW+6M5upJl7pWUHOc=
X-Gm-Gg: AZFdTZeWyEkOR6zaTSnNZdh6Gfor+uBjY8ywAEBV1/Tlk1gum1oUMdSuIATW/E49aDp
	gGTgCWFKxHkaEXMuoZdYa/j7BvlCk3kBdNrhU7e+5MLPEl0WVXEPHlfQHpGiT8yFTrvROibDYWq
	GNyxMYMP4Hr5LAMcuY0mtReEO2ANsU1Fzs9h7MbCJ+e7PfeERQY80EGL3HIVAZ/LTwNY25fSrHu
	ESQkd5bMA8N3O9YiJCvvdCd6z5EccnpObQhimIPEP4QjeHIcJhCw77L6s8v//AxDjPUxQxeEwMK
	N3FrNk4ZAAjZGt6Q0KmaKWqsxIViPznJJoMBrN5G1tZnB068xBsjP5S0Y1leejeD+KYy92m7opf
	bTTVyhwx99L4XvZcRV9J3ZIVop5i4sVRc09kDzk3gZ01z5E8ZyFAWteOs03pFsXOiJAruAnhf+v
	FyOUy4R8QpTUqk2FDdfGTbo62+nxnOaDXGa0Lp34e4d50493jo7FMGuw8v07+rW64=
X-Received: by 2002:a05:690e:134a:b0:67d:eb6d:7429 with SMTP id 956f58d0204a3-6802daf33bdmr1027858d50.100.1796828956412;
        Wed, 09 Dec 2026 07:09:16 -0800 (PST)
X-Received: by 2002:a05:690e:134a:b0:67d:eb6d:7429 with SMTP id 956f58d0204a3-6802daf33bdmr1027815d50.100.1796828955680;
        Wed, 09 Dec 2026 07:09:15 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm42717845e9.1.2026.12.09.07.09.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:09:13 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:08:42 +0100
Subject: [PATCH v25 10/11] crypto: qce - Add BAM DMA support for crypto
 register I/O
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
Message-Id: <20261209-qcom-qce-cmd-descr-v25-10-06fa78ed43f7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=11947;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=rm0ljCEnPp1y0DbpO4EQgQ2hsGNsZMeFWVu9SG6oat0=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGW79l9Qgt8Nk1knxcxXKxLiyCOED9oICyNJhs
 jP3xJvQlVyJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlu/QAKCRAFnS7L/zaE
 w9OjEACLVMDBdF+uUoEqiIhzyQKFuEjsAHoi2wE9lDVf3TLQp7qC3H++o5mivgvLbqlmXso8HJ1
 6ACaRCBfjsJNpNCINFRYJJo2glVAMvoqkgnbp2P4lUTDzA6Qn/VxF5GF5XOAV42Fus5TUT4Nj8v
 DXOzu+TnatveIMrDQ3ymwig9UNE1B5NbMslQFxtEJDboE/26jsHArhzrBmv6E46czvGuGFpiz2A
 ol40gW15F9I07nKB0uYS1EYCJDSV5M2QhEgPyi0BCrAkmJQ5K2OsdjGOoWECFgQyxifVOd2Zai/
 kFMP07KrASb65pD+Bgb6HpRRtLHvubZ065GEhyTmMm+sYnWe/RgpDzLSd3JIJfrFDZX7BHz2ZCx
 1CzMgjfDGABGf5Ie1nIUHIUvntlMNzfRh4GQzNyNWA0g2elP8SsayM3EF8GDb1KFIXSvTJ5816f
 vaZleHsdcvaX+5LqZ8M6E2diYwhxmkylW7rQEHj0aW8Xp5nMHVSSS7Wtmrm98TO0ohxIu1DCJHK
 HqmgJiqp9ERdZKtwahy7n8jcfJOYlBO3dyGQ3r6JlCXXLcK4iVp5n7/N71m7NcG7pOyeBYGdCSO
 qFdGl5JxCPCY9K6RrI/M1gjRBk7j2aTV8G7G5VjXkL6pApJujy5Lnv4Y6/mF/fjB8x3Q9yui2UI
 UdCFXpsn37AcxFw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b196f1d cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=KKAkSRfTAAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=zcPKEGxboxvEQyn9QGgA:9 a=QEXdDO2ut3YA:10
 a=MFSWADHSvvjO3QEy5MdX:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: 5F6eV2WezxT-yM2d4cEDFRGHuAAMqpl8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX5XkgzemcB2KI
 /qYuNhaTZdWb9pG8WEFaRP1USMjRPMDK6I0nafTPJlT+c46S1AptKQuAbaFoXRCwTbBYTcDIYC3
 w08Jf+ngAGPzs/DH8xqXDnwMWHD+PtMi4irb5CHwREru5LvR51ZqtE1p/ELWH67e5vAr4oAiucH
 q0UqZDEhkrFDpfCwCDj2hZE9bg53UIDI39GHEMRtOZY5VebKGjG/jpXygnNjWE4SSo8turyp2UC
 /KtEst149uHqT5YId6GiRTvA4LRdIyjD0T176hgQhAwQzU9EqAbYSmf5XW9ap9Zve1df45Xpp3K
 xIrHZ3FkK7aE+B/aTj+bYnF84RvaDqI3FA58iYzYfxxgNvL2vGadfKYmj+Vca+5N+K41gOqHd2Y
 sWkw11hr7rRaOvaYwfS1B/w1aw8o4aTvHjIvmlwEFR9iPkypacf9OUSiBtApkW8EAh2wWf5tnH5
 LTLZ6TraYLFt3SUW6iw==
X-Proofpoint-GUID: 5F6eV2WezxT-yM2d4cEDFRGHuAAMqpl8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX+95I8o/9edC+
 s1jUw1QzSHTN6nBCvEfKeVntJK7CGG5yT1uewfzuTTwQ6MO+lQCkiVaoMtgEM4GTTIocHUuvzzU
 lDuQEcw6OSk7Brfg+IueREdDJp+Vr0s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

Switch to using BAM DMA for register I/O in addition to passing data. To
that end: provide the necessary infrastructure in the driver, modify the
ordering of operations as required and replace all direct register writes
with wrappers queueing DMA command descriptors.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/crypto/qce/aead.c     |  10 ++--
 drivers/crypto/qce/common.c   |  20 ++++---
 drivers/crypto/qce/dma.c      | 123 +++++++++++++++++++++++++++++++++++++++---
 drivers/crypto/qce/dma.h      |   5 ++
 drivers/crypto/qce/sha.c      |  10 ++--
 drivers/crypto/qce/skcipher.c |  10 ++--
 6 files changed, 146 insertions(+), 32 deletions(-)

diff --git a/drivers/crypto/qce/aead.c b/drivers/crypto/qce/aead.c
index de3746e71960a035a58a039ac38e694f6d1411a8..7f75ebf8b9dfacb44cd10616a041f2a4e524cb80 100644
--- a/drivers/crypto/qce/aead.c
+++ b/drivers/crypto/qce/aead.c
@@ -461,17 +461,17 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
 			src_nents = dst_nents - 1;
 	}
 
-	ret = qce_dma_prep_sgs(&qce->dma, rctx->src_sg, src_nents, rctx->dst_sg, dst_nents,
-			       qce_aead_done, async_req);
+	ret = qce_start(async_req, tmpl->crypto_alg_type);
 	if (ret)
 		goto error_unmap_src;
 
-	qce_dma_issue_pending(&qce->dma);
-
-	ret = qce_start(async_req, tmpl->crypto_alg_type);
+	ret = qce_dma_prep_sgs(&qce->dma, rctx->src_sg, src_nents, rctx->dst_sg, dst_nents,
+			       qce_aead_done, async_req);
 	if (ret)
 		goto error_terminate;
 
+	qce_dma_issue_pending(&qce->dma);
+
 	return 0;
 
 error_terminate:
diff --git a/drivers/crypto/qce/common.c b/drivers/crypto/qce/common.c
index 3081d765a0f2c5965065645303eafd0017f8f208..5930933412e94918b808603986a6e2b4ce55afc3 100644
--- a/drivers/crypto/qce/common.c
+++ b/drivers/crypto/qce/common.c
@@ -24,7 +24,7 @@ static inline u32 qce_read(struct qce_device *qce, u32 offset)
 
 static inline void qce_write(struct qce_device *qce, u32 offset, u32 val)
 {
-	writel(val, qce->base + offset);
+	qce_write_dma(qce, offset, val);
 }
 
 static inline void qce_write_array(struct qce_device *qce, u32 offset,
@@ -81,6 +81,8 @@ static void qce_setup_config(struct qce_device *qce)
 {
 	u32 config;
 
+	qce_clear_bam_transaction(qce);
+
 	/* get big endianness */
 	config = qce_config_reg(qce, 0);
 
@@ -89,12 +91,14 @@ static void qce_setup_config(struct qce_device *qce)
 	qce_write(qce, REG_CONFIG, config);
 }
 
-static inline void qce_crypto_go(struct qce_device *qce, bool result_dump)
+static inline int qce_crypto_go(struct qce_device *qce, bool result_dump)
 {
 	if (result_dump)
 		qce_write(qce, REG_GOPROC, BIT(GO_SHIFT) | BIT(RESULTS_DUMP_SHIFT));
 	else
 		qce_write(qce, REG_GOPROC, BIT(GO_SHIFT));
+
+	return qce_submit_cmd_desc(qce);
 }
 
 #if defined(CONFIG_CRYPTO_DEV_QCE_SHA) || defined(CONFIG_CRYPTO_DEV_QCE_AEAD)
@@ -220,9 +224,7 @@ static int qce_setup_regs_ahash(struct crypto_async_request *async_req)
 	config = qce_config_reg(qce, 1);
 	qce_write(qce, REG_CONFIG, config);
 
-	qce_crypto_go(qce, true);
-
-	return 0;
+	return qce_crypto_go(qce, true);
 }
 #endif
 
@@ -364,9 +366,7 @@ static int qce_setup_regs_skcipher(struct crypto_async_request *async_req)
 	config = qce_config_reg(qce, 1);
 	qce_write(qce, REG_CONFIG, config);
 
-	qce_crypto_go(qce, true);
-
-	return 0;
+	return qce_crypto_go(qce, true);
 }
 #endif
 
@@ -504,9 +504,7 @@ static int qce_setup_regs_aead(struct crypto_async_request *async_req)
 	qce_write(qce, REG_CONFIG, config);
 
 	/* Start the process */
-	qce_crypto_go(qce, !IS_CCM(flags));
-
-	return 0;
+	return qce_crypto_go(qce, !IS_CCM(flags));
 }
 #endif
 
diff --git a/drivers/crypto/qce/dma.c b/drivers/crypto/qce/dma.c
index e424986f6040fe8ab705d5b15e14d110b349bc06..f6a8584eaeffcaef9b9bc91a2b91a95a358e6904 100644
--- a/drivers/crypto/qce/dma.c
+++ b/drivers/crypto/qce/dma.c
@@ -4,6 +4,8 @@
  */
 
 #include <linux/device.h>
+#include <linux/dma/qcom_bam_dma.h>
+#include <linux/dma-mapping.h>
 #include <linux/dmaengine.h>
 #include <crypto/scatterwalk.h>
 
@@ -11,6 +13,98 @@
 #include "dma.h"
 
 #define QCE_IGNORE_BUF_SZ		(2 * QCE_BAM_BURST_SIZE)
+#define QCE_BAM_CMD_SGL_SIZE		128
+#define QCE_BAM_CMD_ELEMENT_SIZE	128
+
+struct qce_desc_info {
+	struct dma_async_tx_descriptor *dma_desc;
+	enum dma_data_direction dir;
+};
+
+struct qce_bam_transaction {
+	struct bam_cmd_element bam_ce[QCE_BAM_CMD_ELEMENT_SIZE];
+	struct scatterlist wr_sgl[QCE_BAM_CMD_SGL_SIZE];
+	struct qce_desc_info *desc;
+	u32 bam_ce_idx;
+	u32 pre_bam_ce_idx;
+	u32 wr_sgl_cnt;
+};
+
+void qce_clear_bam_transaction(struct qce_device *qce)
+{
+	struct qce_bam_transaction *bam_txn = qce->dma.bam_txn;
+
+	bam_txn->bam_ce_idx = 0;
+	bam_txn->wr_sgl_cnt = 0;
+	bam_txn->pre_bam_ce_idx = 0;
+}
+
+int qce_submit_cmd_desc(struct qce_device *qce)
+{
+	struct qce_desc_info *qce_desc = qce->dma.bam_txn->desc;
+	struct qce_bam_transaction *bam_txn = qce->dma.bam_txn;
+	struct dma_async_tx_descriptor *dma_desc;
+	struct dma_chan *chan = qce->dma.rxchan;
+	unsigned long attrs = DMA_PREP_CMD;
+	dma_cookie_t cookie;
+	unsigned int mapped;
+	int ret;
+
+	mapped = dma_map_sg(qce->dma_dev, bam_txn->wr_sgl, bam_txn->wr_sgl_cnt, DMA_TO_DEVICE);
+	if (!mapped)
+		return -ENOMEM;
+
+	dma_desc = dmaengine_prep_slave_sg(chan, bam_txn->wr_sgl, mapped, DMA_MEM_TO_DEV, attrs);
+	if (!dma_desc) {
+		ret = -ENOMEM;
+		goto err_unmap_sg;
+	}
+
+	qce_desc->dma_desc = dma_desc;
+	cookie = dmaengine_submit(qce_desc->dma_desc);
+
+	ret = dma_submit_error(cookie);
+	if (ret)
+		goto err_free_desc;
+
+	return 0;
+
+err_free_desc:
+	dmaengine_desc_free(dma_desc);
+err_unmap_sg:
+	dma_unmap_sg(qce->dma_dev, bam_txn->wr_sgl, bam_txn->wr_sgl_cnt, DMA_TO_DEVICE);
+	return ret;
+}
+
+static void qce_prep_dma_cmd_desc(struct qce_device *qce, struct qce_dma_data *dma,
+				  unsigned int addr, u32 val)
+{
+	struct qce_bam_transaction *bam_txn = dma->bam_txn;
+	struct bam_cmd_element *bam_ce_buf;
+	int bam_ce_size, cnt, idx;
+
+	idx = bam_txn->bam_ce_idx;
+	bam_ce_buf = &bam_txn->bam_ce[idx];
+	bam_prep_ce(bam_ce_buf, addr, BAM_WRITE_COMMAND, val);
+
+	bam_ce_buf = &bam_txn->bam_ce[bam_txn->pre_bam_ce_idx];
+	bam_txn->bam_ce_idx++;
+	bam_ce_size = (bam_txn->bam_ce_idx - bam_txn->pre_bam_ce_idx) * sizeof(*bam_ce_buf);
+
+	cnt = bam_txn->wr_sgl_cnt;
+
+	sg_set_buf(&bam_txn->wr_sgl[cnt], bam_ce_buf, bam_ce_size);
+
+	++bam_txn->wr_sgl_cnt;
+	bam_txn->pre_bam_ce_idx = bam_txn->bam_ce_idx;
+}
+
+void qce_write_dma(struct qce_device *qce, unsigned int offset, u32 val)
+{
+	unsigned int reg_addr = ((unsigned int)(qce->base_phys) + offset);
+
+	qce_prep_dma_cmd_desc(qce, &qce->dma, reg_addr, val);
+}
 
 int devm_qce_dma_request(struct qce_device *qce)
 {
@@ -31,6 +125,16 @@ int devm_qce_dma_request(struct qce_device *qce)
 		return dev_err_probe(dev, PTR_ERR(dma->rxchan),
 				     "Failed to get RX DMA channel\n");
 
+	dma->bam_txn = devm_kzalloc(dev, sizeof(*dma->bam_txn), GFP_KERNEL);
+	if (!dma->bam_txn)
+		return -ENOMEM;
+
+	dma->bam_txn->desc = devm_kzalloc(dev, sizeof(*dma->bam_txn->desc), GFP_KERNEL);
+	if (!dma->bam_txn->desc)
+		return -ENOMEM;
+
+	sg_init_table(dma->bam_txn->wr_sgl, QCE_BAM_CMD_SGL_SIZE);
+
 	return 0;
 }
 
@@ -89,15 +193,16 @@ int qce_dma_prep_sgs(struct qce_dma_data *dma, struct scatterlist *rx_sg,
 {
 	struct dma_chan *rxchan = dma->rxchan;
 	struct dma_chan *txchan = dma->txchan;
-	unsigned long flags = DMA_PREP_INTERRUPT | DMA_CTRL_ACK;
+	unsigned long txflags = DMA_PREP_INTERRUPT | DMA_CTRL_ACK;
+	unsigned long rxflags = txflags | DMA_PREP_FENCE;
 	int ret;
 
-	ret = qce_dma_prep_sg(rxchan, rx_sg, rx_nents, flags, DMA_MEM_TO_DEV,
+	ret = qce_dma_prep_sg(rxchan, rx_sg, rx_nents, rxflags, DMA_MEM_TO_DEV,
 			     NULL, NULL);
 	if (ret)
 		return ret;
 
-	ret = qce_dma_prep_sg(txchan, tx_sg, tx_nents, flags, DMA_DEV_TO_MEM,
+	ret = qce_dma_prep_sg(txchan, tx_sg, tx_nents, txflags, DMA_DEV_TO_MEM,
 			      cb, cb_param);
 	if (ret)
 		dmaengine_terminate_async(rxchan);
@@ -107,14 +212,20 @@ int qce_dma_prep_sgs(struct qce_dma_data *dma, struct scatterlist *rx_sg,
 
 void qce_dma_issue_pending(struct qce_dma_data *dma)
 {
-	dma_async_issue_pending(dma->rxchan);
 	dma_async_issue_pending(dma->txchan);
+	dma_async_issue_pending(dma->rxchan);
 }
 
 int qce_dma_terminate_all(struct qce_dma_data *dma)
 {
-	int ret;
+	struct qce_device *qce = container_of(dma, struct qce_device, dma);
+	struct qce_bam_transaction *bam_txn = dma->bam_txn;
+	int ret, ret_tx;
 
 	ret = dmaengine_terminate_all(dma->rxchan);
-	return ret ?: dmaengine_terminate_all(dma->txchan);
+	ret_tx = dmaengine_terminate_all(dma->txchan);
+
+	dma_unmap_sg(qce->dma_dev, bam_txn->wr_sgl, bam_txn->wr_sgl_cnt, DMA_TO_DEVICE);
+
+	return ret ?: ret_tx;
 }
diff --git a/drivers/crypto/qce/dma.h b/drivers/crypto/qce/dma.h
index 483789d9fa98e79d1283de8297bf2fc2a773f3a7..f05dfa9e6b25bd60e32f45079a8bc7e6a4cf81f9 100644
--- a/drivers/crypto/qce/dma.h
+++ b/drivers/crypto/qce/dma.h
@@ -8,6 +8,7 @@
 
 #include <linux/dmaengine.h>
 
+struct qce_bam_transaction;
 struct qce_device;
 
 /* maximum data transfer block size between BAM and CE */
@@ -32,6 +33,7 @@ struct qce_dma_data {
 	struct dma_chan *txchan;
 	struct dma_chan *rxchan;
 	struct qce_result_dump *result_buf;
+	struct qce_bam_transaction *bam_txn;
 };
 
 int devm_qce_dma_request(struct qce_device *qce);
@@ -43,5 +45,8 @@ int qce_dma_terminate_all(struct qce_dma_data *dma);
 struct scatterlist *
 qce_sgtable_add(struct sg_table *sgt, struct scatterlist *sg_add,
 		unsigned int max_len);
+void qce_write_dma(struct qce_device *qce, unsigned int offset, u32 val);
+int qce_submit_cmd_desc(struct qce_device *qce);
+void qce_clear_bam_transaction(struct qce_device *qce);
 
 #endif /* _DMA_H_ */
diff --git a/drivers/crypto/qce/sha.c b/drivers/crypto/qce/sha.c
index acf6c67c2a31907187e172719cf014a26027874a..71b421f3fb3acb0ee8703a45f2017734ee6bceee 100644
--- a/drivers/crypto/qce/sha.c
+++ b/drivers/crypto/qce/sha.c
@@ -107,17 +107,17 @@ static int qce_ahash_async_req_handle(struct crypto_async_request *async_req)
 		goto error_unmap_src;
 	}
 
-	ret = qce_dma_prep_sgs(&qce->dma, req->src, src_nents,
-			       &rctx->result_sg, 1, qce_ahash_done, async_req);
+	ret = qce_start(async_req, tmpl->crypto_alg_type);
 	if (ret)
 		goto error_unmap_dst;
 
-	qce_dma_issue_pending(&qce->dma);
-
-	ret = qce_start(async_req, tmpl->crypto_alg_type);
+	ret = qce_dma_prep_sgs(&qce->dma, req->src, src_nents,
+			       &rctx->result_sg, 1, qce_ahash_done, async_req);
 	if (ret)
 		goto error_terminate;
 
+	qce_dma_issue_pending(&qce->dma);
+
 	return 0;
 
 error_terminate:
diff --git a/drivers/crypto/qce/skcipher.c b/drivers/crypto/qce/skcipher.c
index ddb81be520455d396139c3b7ad710978c10461ff..559b26e2bca16a595a19a68a4e136130907a0803 100644
--- a/drivers/crypto/qce/skcipher.c
+++ b/drivers/crypto/qce/skcipher.c
@@ -142,18 +142,18 @@ qce_skcipher_async_req_handle(struct crypto_async_request *async_req)
 		src_nents = dst_nents - 1;
 	}
 
+	ret = qce_start(async_req, tmpl->crypto_alg_type);
+	if (ret)
+		goto error_unmap_src;
+
 	ret = qce_dma_prep_sgs(&qce->dma, rctx->src_sg, src_nents,
 			       rctx->dst_sg, dst_nents,
 			       qce_skcipher_done, async_req);
 	if (ret)
-		goto error_unmap_src;
+		goto error_terminate;
 
 	qce_dma_issue_pending(&qce->dma);
 
-	ret = qce_start(async_req, tmpl->crypto_alg_type);
-	if (ret)
-		goto error_terminate;
-
 	return 0;
 
 error_terminate:

-- 
2.47.3

