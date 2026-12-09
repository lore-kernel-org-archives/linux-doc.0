Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828955;
	b=ds9CqyY6AqrrqqbEd2jhZNn4ZoIYrX/hBaGqLFc7qjyl+/shOG8cK9N6+PjUGrY9qVkS
	 WtCAHPfgyvA8kYKgjna6UuCL1TSDPQJaRcI0/StjHWStiqhM+WZT881+1YoRQ7oED4JI+
	 oYBBl2lpgvOplk676iovnMjpN1pGYGXcQs8tlsXmo6cxqu+GMhsG+jW62EGd4R0YFWq0o
	 moqP86HUpGP/FvNw2VyoQ5MZq5e+1xq+2+quM/51Y37bWr3rz6WOnARjRaxxrGPnQc1on
	 NFJZaOztGYMwmx4A/E/jXNjrWPigcPL3YLbJ41Oq1WySGvE8+s0ULk6Z5gusSqevS2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828955;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0WUEElN+Bdgb0cxNoRhsvpPXezmzHn4795JIa4XIafA=;
	b=VPbDbDpC/LsFD9Gu2aDCImsdHUh9meTZmPKzIQnsnWgzjT/HCzAuHS0lYWdmZIP8zt7Q
	 EBHNJ8F/FV3Gj1ZOavp1EyTFLIHJtQ/o4mEv+uHLfBU+x1BnHS4DOewohH26z9jyXNN8r
	 zkPvVw8hn4vINrCZZj0qgkTmsvF8kdCUATu2AribNQqQGXG1/y8fzjgrxXPAumrMVFOTZ
	 gIjpgigHqqIlqi52IK0+Qeq5zCnUZ1SM590i3C5lClmjW7Fhm4VB4EUY16/6yL/NLk+9R
	 2kJW6wB8wKdFX0UZQuGH42vvF65r1DCpnJP1s6uFhpWiJViAk8ztDP3x4IoUYRQ6NVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JuwU11cM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UdPGazW5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8DD6606A6B1
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 15:09:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8DD6606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JuwU11cM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UdPGazW5
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASUjQ3665877
	for <linux-doc@vger.kernel.org>; Wed, 9 Dec 2026 15:09:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0WUEElN+Bdgb0cxNoRhsvpPXezmzHn4795JIa4XIafA=; b=JuwU11cMXzzZD6R1
	pwfLBk+YWUJBYSImMqeFmyjKsZ2GDXKGYLq4gw0hXR1NpCM7SLYGyfHV8+k+LXWW
	Vxp3ARXENHcjYOCk2xi4/CD/ikxY7U29fy6N9iCNC+0Xen0nrT6n1rQ/PWYz4EKy
	Bqq38+GuDgc6T+qUlDT0eJq1jPwZy5TvMbc4v7SDrt8fxUJoH/sDCPIbPzOjYtyV
	zb/+jg37aeTqHdvU1Kz9KqbzjkcGTez4CYevL3CYs2249FjRHTAN78b/JksmNyTN
	N4JRNFeFEfse5e9HUJlrCTKg7ZlA7wDRhk6L1BokQJnas5XM785H5KXOmIyOldwd
	hOv5rg==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9ab7tq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 15:09:13 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b3b74c495dso16604907b3.0
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 07:09:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828953; x=1797433753; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0WUEElN+Bdgb0cxNoRhsvpPXezmzHn4795JIa4XIafA=;
        b=UdPGazW5+5Cz0tQIE/rQFpkNXgSjsEUtf6kCNkttIMim5K8B8nc2SRRHQob4jSJ/xZ
         bjn1FIulc6qM7J3byBTHS0+zGTvaxPQ0M/OoBnd9cep8kDeT5SFmBKM1LGqz+PZpcDFQ
         4q9/ADRDxSvm2mlXVPl3Pf6+Utc9QR4+/GoH5YIp8ZPtkM951AYqjLMbfmHxEfb7rDzj
         E+ao8Mp/Jakgnos54z9K0H09ySDHzkGJeLwnCGzumPpQQvLN9bAJG2/yRw2AnKDPBiKY
         ZkuPstAO+X+lW27DXp+iHGrJp/FCDc9Lc6CLGxrnb23mp8oWaS6Mk8Ub3Hggko1r+zmN
         sKeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828953; x=1797433753;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0WUEElN+Bdgb0cxNoRhsvpPXezmzHn4795JIa4XIafA=;
        b=GWTiT47ZFQBXvV1JnLkOQSQpKlk1gAPNAn123cpM1uuwGByldMWjrWn1f1gykWeFvl
         V6BZPR5PYVtRPxnt0xUpeSmqzhWHT4oAxPq6Khsq05sfUke+/RDu4McZ63VV+LnBz/qF
         WclQNmq7SRH6nIa5h4KpjZn7lG6rwM2eEL8MKN/cT5238ac0G67HQoIuWmTeI1J/mEfM
         gxoKKbeUBYDy28FYkmFkSV2jEGiaenDxUNvCNjhZar0LZiq6DDSHwvTvOsfodiMuJpJe
         lXk+v+HLdyGXUxhd+uEXFW+6liag+LFBYhfj93mHCCX+KNI1jzV/GQHLYxDC7CM99/3+
         UQ/g==
X-Forwarded-Encrypted: i=1; AL+hErG8DDwAHRrarCMPc13Hv5lCE9pbugXFGpZfY3vmBE5ZZZoMdkjYCUBTI3MZ5yVm++gap0K156Yt2C4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/nXMWfLSotge8nQnNLXLvtgaVCVJy0wPT36VXZ4u0jfkrnsx+j
	+hbGJMFurEKVjv98w4NbqXKrzkR35766Ckq+WJxjlTmeGcvGHXOSTLiXOGwZdoO987lxi8JkOVT
	JlSbtznzN54f/u3z5mCP9zBxYG2HYVaT1q4usrQ2THlXtbi0ykdnMO9S/7BFiGKQ=
X-Gm-Gg: AZFdTZeXEPEqqNuCM7AFGLDhMA9prJusc7AYRDmyozUFCWOF4CVOek6IJ2dB033e5pX
	++vNexNQvyYVxcUIv2K0ZKaFeiSeds/QNr0j7psDiDOg4s0FovqXiXwiemiXlai725ikE+OPN24
	Qjj92x8AEE23mXyQ/M4dUJA7MKZyCuYi6sAphXxLeVTizaqbcdRGE2LmLdWJuJAJDYxPAEbvruV
	3UkO5jCcEZeTfRsvb0V+F9AmjWNNwQqpeOPMTAxRsCQjrXS82+2HICfjSP98+/lEC6wBE5EXcup
	fkTi+5ZUhnwx6tAiBkgSIhxtlupkaz4CRT18oD9Qs1mc3gM6yFF9qo/JBY6dS4x+t7/foPzFfZm
	ZBdNsuwqhN6Uj3qwdXm1B6ZmassiwJa4Ze28/DFNvzGxhHMmhy/7H57qZkzUtoeFxJltkkZFtXY
	5HyZofDk3/n5mfiA27CGTVoz3RKWRF4gJ/29vAKctOAxVzCl1/PMMD0B+FmnQfi2Q=
X-Received: by 2002:a05:690c:e3c3:b0:8b3:5969:f25c with SMTP id 00721157ae682-8b735a97405mr9125327b3.31.1796828952989;
        Wed, 09 Dec 2026 07:09:12 -0800 (PST)
X-Received: by 2002:a05:690c:e3c3:b0:8b3:5969:f25c with SMTP id 00721157ae682-8b735a97405mr9124987b3.31.1796828952421;
        Wed, 09 Dec 2026 07:09:12 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm42717845e9.1.2026.12.09.07.09.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:09:11 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:08:41 +0100
Subject: [PATCH v25 09/11] crypto: qce - Store the physical address of the
 crypto registers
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
Message-Id: <20261209-qcom-qce-cmd-descr-v25-9-06fa78ed43f7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1984;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=FCbapWxIJ8qgctByTLT4StQam6A2627gQ2yc4eMxKvQ=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGW79LC5LgAGcnCtNmNI/l3fKLT8a0wErI9u1X
 oGq/JvnsDSJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlu/QAKCRAFnS7L/zaE
 wyLKEACi+g20KBHsAcDlz3kcpWElAwsU1pQt5ykX3CUTUPgQwPsY6zKj7PAYcDhZltCixWfxNBy
 kNDA6eNqGYJWl9GZTAj/FrIdLVQ5er+8nHjZplw9l57QJH9vkRCGAE/BhX+CLHIhKSJtSrL5SDj
 1ajXZo5ZRuAXzHDEMrOJEy+fmIO/gTbhWSryMyHhbmEu1uuNq70N6rg0Xop+wEYlH8Bm89OpV39
 4yoob7LOSSq6A+S/CMS9ocm3H8Nw3G7mcTl+xYYb6zpumTVPfo/A88/+A5sVQj6hUwH+H3LBMjW
 M9ULTRWK2+E2HXN45+bv2rvNgdCWbegTEDqj72k7lPHBuZB0n0gz0t/+Pn3mFmAHyM/gaLakUGq
 ZTY48zssOGFtH4GuMhvL/ZgqGGCO4uNWmh12cPzX8OufvEOvwtSMaOOu0QtG2bAx7IAS+FIY8zw
 Yj6iiFKxFjwqtwMj6g/p8pUk719TdhvK3FybJioy5KzbaSla8ExZNhsgKqSklVgAzqsptLLZURG
 LmOwal3KK1aEYlxAdmlRVilrS3CC0trgT7xKk/nZVvZ4KpROSxwR5Z8b6txpPol4yfgNG6s1gkp
 9P/NE3hwpqFa3ayLcKVWFmqrRMOh1FmFgquEYPWfgL5yyL8ocq63uwvzHcO+c30g9+Axlhsrjyb
 Ba2y5Y1KJxi/pow==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b196f19 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=KKAkSRfTAAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=IL7sIRrJYBl3fnX2S7AA:9 a=QEXdDO2ut3YA:10
 a=kA6IBgd4cpdPkAWqgNAz:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: O7eWwFX7Z4wbuL4dp_7A6jYYg4mQ6mTy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXyCS1GIQnIqBC
 zRRA0+39qyLWJxo/gUEr36d6KueiTWUHS1qgqg7DCarBIGLzD0L6I9kiK4Hottcq7hgKNJEGu4y
 GDPRX/gGIq5JBDlsiRef9xVdTWzIqEU+ZbFdsdUpcJrEZi+vDPM1JxU+diLzInocw+uuVx7pkqa
 Un2y6McBiQUemwfu9HBTVe8fL8AG5nI3YjQ/AM+euVCeTzAPIv10KJSGG/aurMOfHxP+tGxnXCv
 vJeWYLTmeOKm7ytNOW2RaTXao+0L9V9Go7fAOWzERSwapMutCvHXWpEDpGaj1P1PypF9YI/Nzyy
 0Ikl8wy6cCWLeVCFk/eNeRon2GPChXFPTZau9tm1wEk+zy/lsIwEcokvFgEF7fy5K/oOKPlS5Ul
 Y4gg2NA2u4Ycgt3RR2oJTCYNqwf6ZlEsBzCoENf97rNFL34VpAS24djNtPcygFyAPTzrZ9PqLKx
 hw1A2v3Y1l57pgMqdZQ==
X-Proofpoint-GUID: O7eWwFX7Z4wbuL4dp_7A6jYYg4mQ6mTy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX0Qhd4EU0pO7Y
 00OR7mOLDujBI0rKE7r4NaKca+0nmZWbYlYmkJDTYUZz9Cy2m0mCxvsn8bOAX7g9pR2sWNEoikG
 7yB+pf618FhhxdfjaQ9vgDMiqjsrS4k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

As the first step in converting the driver to using DMA for register
I/O, store the physical address of the crypto register range. BAM
command descriptors address the registers directly and don't go through
the IOMMU so there's no need to map them for DMA.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/crypto/qce/core.c | 2 ++
 drivers/crypto/qce/core.h | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/drivers/crypto/qce/core.c b/drivers/crypto/qce/core.c
index 29bcf770146cc655c1f608e6cd936cd6e4c0d0dd..198b826a797444aea4523dc209a8f8a5e8dc0301 100644
--- a/drivers/crypto/qce/core.c
+++ b/drivers/crypto/qce/core.c
@@ -316,6 +316,8 @@ static int qce_crypto_probe(struct auxiliary_device *auxdev,
 	qce->async_req_enqueue = qce_async_request_enqueue;
 	qce->async_req_done = qce_async_request_done;
 
+	qce->base_phys = res.start;
+
 	if (do_register_algos) {
 		ret = devm_qce_register_algs(qce);
 		if (ret)
diff --git a/drivers/crypto/qce/core.h b/drivers/crypto/qce/core.h
index 53a6aa0fa71b337f28301c0093c1847e30ddd803..fac9ec80d8b16b6c842ed86d72518b1913c176b2 100644
--- a/drivers/crypto/qce/core.h
+++ b/drivers/crypto/qce/core.h
@@ -30,6 +30,7 @@
  * @dma: pointer to dma data
  * @burst_size: the crypto burst size
  * @pipe_pair_id: which pipe pair id the device using
+ * @base_phys: base physical address
  * @async_req_enqueue: invoked by every algorithm to enqueue a request
  * @async_req_done: invoked by every algorithm to finish its request
  */
@@ -46,6 +47,7 @@ struct qce_device {
 	struct qce_dma_data dma;
 	int burst_size;
 	unsigned int pipe_pair_id;
+	phys_addr_t base_phys;
 	int (*async_req_enqueue)(struct qce_device *qce,
 				 struct crypto_async_request *req);
 	void (*async_req_done)(struct qce_device *qce, int ret);

-- 
2.47.3

