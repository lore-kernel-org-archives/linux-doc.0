Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828960;
	b=EXleVMBGjrhykqONn/Mg6ZbZfke+OmOe6sXX+oiK+E6jM1N0ZsqWSXJ/CEYXq1HiNihB
	 fbJ/hrl25LQABqcRngQzTN4p2sPRqbLlxP6jsiEqLpauVdH/Au0SEkaP8GO8q9RdNzv6U
	 6+jQXfKTA75pnDtHV3rxPk0dKgxHothjqF5YhVtjy9YtQUVN0m7fmhsy1+jSoZeZNSQ/A
	 v9oxWMwzojvTyHp9xE8x6F4G7Z6nZU38m0beuS7fixGf63EGBhzAs4R8Ruh0885JTPiPN
	 9oLtL26lwL/G09dFvxQ3gWml4bj/R8PgQF+D836FAhIgVwqrA42xh3XKiM6r+yidMoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828960;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WLnYLRGx8im8cNS9nlAqR/2s2I+A76WWYgRelz04Hd0=;
	b=aqbKK/wx/prEGXbOsYF5Qqofu3HOdt6ceepgCt3SuTq5kpoti+WLYFlvJFqsQnCNWqBJ
	 12uXPuK7XVOIHKBCz2B71HRjRIqxrVEKSKbIrPl8MYsmROj7lQ6xodkUczuDr0F1ZNGgK
	 mPz3hXiBJ721OBkQcSqusUCfFlG4BCk2eCoLuNa2dDMGNSabmsJ4ocOOWTdJzFXmbHTbS
	 VqnIiSSjFjR8AiRiOJnDWNfffCJZ5SkUNumiXoUDBc3i8SjbgT5yutxf0RMSkr5ALmjiX
	 QrKdB5fHs8oqNvf2NQmt5II6o05ruCTdCqq1/pOJcfb3hf8Zajxi3XFPtx16EhMhgHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jpLk70VZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CTo0tXCe;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3806560A261E
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 15:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3806560A261E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jpLk70VZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CTo0tXCe
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Ee9gm1658945
	for <linux-doc@vger.kernel.org>; Wed, 9 Dec 2026 15:09:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WLnYLRGx8im8cNS9nlAqR/2s2I+A76WWYgRelz04Hd0=; b=jpLk70VZSoUI2OwW
	HXF8b/mrSR7vGq5natAF5vEN55UHmHL9h9NfOImPjKG6LAJjxOfqDuNZEFsETpew
	LbeT5v08bmNWZ44FljBjccdu2pZjZplruFNA6XhgSQPicbCZX8XYrOu4QfVWdd+i
	85OQnQuWjnQBab3uD9lKoqKj3jifrMa6Qt8oO4HAxftoJB0E89vpuruFZLXwCpE+
	UYVF3Ayn201zioRdwpmINUjS1lEhReJG0uaQP1RKI1DDMv4qNAOx5lRIssJf8Fdw
	VLeFb/Mg/BFDSmNqzcnITFghdyTHm3IHXkorDeQ041uTIqU3GdtuM/Wf9CW3E7yZ
	K+FRJw==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv84hx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 15:09:18 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-67c1c64551bso129277d50.2
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 07:09:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828958; x=1797433758; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WLnYLRGx8im8cNS9nlAqR/2s2I+A76WWYgRelz04Hd0=;
        b=CTo0tXCehmqF8vmUvlZkEVyGHetUcUwADfs1UOLh9r4SfUXHuv0h91B3bsKLgTZA9t
         9cFJZ2h0QZLhAbqOmVZ/OtzmGhc4Pg4Qy/UiLHeGtBZTVZYuseurkI56X/IFxSCF1MYJ
         vRyQ9EEpz2IG3XVf3B41nBCmHTpruA48CHIq7JKRFfu3h+PmaERlcRAbmkH3cNYjOEPO
         Q+fCDRhtno+dQLxPUNSsvksfZkJOq+0Leo2jN4n6GnI9rXMnjAXwFjgdrb+U6RrkGmXk
         nJardDw2wwVM6z8Se/vhtDgsN80hW7vQUqRHOSc84eoDf3CvoeQrfu8vV6eXL4a3C3o6
         Y2Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828958; x=1797433758;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WLnYLRGx8im8cNS9nlAqR/2s2I+A76WWYgRelz04Hd0=;
        b=X5T5AkvhBJ/oep4pDNqiEOjecLMYJJNafA6kJqTC+IlPRFPdm2PArMHiZ2HN4zvfwR
         x4zTkihHC8L8jluleSyJ+gtM/t696Ktr7lyU3sPDl+7QAbBQXhtFS0sT4cs8eB1sHLhV
         0+tpRioLuPFF7wG1BXiEfXtCe7oFbr6Yj/yfkJriSKhtTOzoliWFryyAspgph1pB5GGS
         sxoCW7C5vXnbMt+yR8Aqk7akEqMOG6y9CYCnV2vgHG8xWhgU7rJyeuYwwqNRBtauKFS1
         BC4aIAusLBF6AgGZFu/21AMM9XWHUQuq+hCmT0sm/EviQbh7avKhQ0UiJgxQV5XfBphh
         xclQ==
X-Forwarded-Encrypted: i=1; AL+hErHQD897Lmlkpe8X4f177SPepEitjzWR2x5LftV6kLzMC4RDVEwyFZzE69VgP61S7rCNbX1Cq8YhMoI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+toc+T4cI0XbWkUI8ZKTmAwSOsg4Ih5bNi1kcucc4UoWphj25N
	xqbtymC05DTvq7yXe4QOu6LiIIrZNUwsmEzHYQSTFGJWLH69HJUSru5A9CYuhbUdgNzKqrYxWcG
	1SBjBoeEdyC0jSmC5e9dHhC0PyXI3Fq2JRK+dWKBT1KhMQt1xAD58WpR/w5Zuv0I=
X-Gm-Gg: AZFdTZf63ZLUaYgJ3nXr9Eg4OyOr7ulbfKzMDZEVOM17inLzZC/BBH7HyohEogm3mUB
	/VM4XgwBRP/mLwrblB37Ha5LMof2wJesuFmrwfA3JscdroQ5Z+GX/hekwaajbIn0E7YvpK3HVhD
	2SqA4rhKi5jVNdlCBbw9fD6kAjaCZYEdygmNHirxXmCOMXRHL+1jYhAEqun+D5vk/ns7vU4Tf6W
	ANIVN2LJkmMkM7JcE/FxVr+sc+Qyuj1jEBZgJGKsSAHtDITt51CVFOyl68O0dqp5BQWcdlMeZJe
	gHYv7BIjF6DMH8tx0md7RyQP3z/OG76mha2994uBnIqxqjFu1nVsLBaE6tQ9uDlt7soxtxXC/BS
	x7qE1jE82QeIPcdLJZ3C9IdWBYHyWq/J8tGFhvHx0BGaWiAPQDyMJIHipXWL3J+De3ciaHOavdt
	3W/aLEM3dtrzL06TSs2hqyUwrcnnz2wa8t8uA26kMj2xWzMExBgR9sF1yB/egs5Hg=
X-Received: by 2002:a05:690e:1248:b0:67c:2674:ec72 with SMTP id 956f58d0204a3-6802d94102cmr1646358d50.4.1796828958220;
        Wed, 09 Dec 2026 07:09:18 -0800 (PST)
X-Received: by 2002:a05:690e:1248:b0:67c:2674:ec72 with SMTP id 956f58d0204a3-6802d94102cmr1646336d50.4.1796828957646;
        Wed, 09 Dec 2026 07:09:17 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm42717845e9.1.2026.12.09.07.09.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:09:16 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:08:43 +0100
Subject: [PATCH v25 11/11] crypto: qce - Communicate the base physical
 address to the dmaengine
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
Message-Id: <20261209-qcom-qce-cmd-descr-v25-11-06fa78ed43f7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2441;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=2ewockSla45S9rdZM5YiPDrB3QF7AckK9cEVfRpAEq8=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGW79hXTicS4sbriSkl+WTQvfvIP1lErHcntT9
 u/w2WA+rz+JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlu/QAKCRAFnS7L/zaE
 w8o4EACKTbBYMsB35SHCZHBhMHzLjSRSaKvwxczLjWem97KsiwKn/rFdkoVml3ukk5e2wJVQAPH
 TVe9gw2rxIUyzJ5Ga2BIDIIPcec4N9ff3tGFdZVPxcQYs96yXSC/6rXjzZ94vXx8yNnD6KapHRw
 GIfJlao6gISHH0MPquv3Z8TFTCQgxfMi5vt/VZCc8MSCF01g5UVLiS8r7ea8W4JzoDqWhlsbNOD
 xNQOxU38hsxF7itrBl3QQ9m23vC9kux4sFWbegeHadgmLOsELukOCAoabtsHcFj02VeIy0MbLHZ
 txGM9ZAastNT+YhcXARD1pTXBo+y1ZyQOIjyxkrhD1xPlRux0A/CKEO6JGYV880rEEfWHh/YEFG
 C7p17ZP9yE2aAZ/UuGV0+ZUN3DjEjISo9nCOLeFbEQ+C0csxTK298laiHRLPTYvOR4tvsANq6Fj
 D4YZpI2CwvL9GnCymsv7V893YLr/c5U5cpZVppPZk90krG8vlr5ogyA5fXJVLqEvLAa4SU2tbx/
 NLtLfzNUVDl6esKEF4zaQ7aQPaGY6xyzzbCnXsdmyd6qsXwaR2TfN+eavEmSpjZusdkbJSR0owT
 65hjvcQPPpq2UUKHu4cKC3qvi2Cm9mmWWCTsN/SJ1nF+52xnKO1aDfANFMFeMPPmUwTzse2ye+9
 uU0gHfC8KXHQBVw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX7Pd//VV7kC2v
 +GmKNvr+YYQXVz6qnFEEg6KfbVla7xnWThLM6y/Ntx6RL2Jt9/bSd6yc/j2MQ/v1eJRyHHUvXtg
 zq1UbtWM/M/aUoc2a2OxIIZPv1Gj55g=
X-Proofpoint-ORIG-GUID: UZWUm40Y5-g_kWg0s3swcmmvuCh6gF4h
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b196f1f cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=QVw0DAsdHoYNFEXwcCcA:9 a=QEXdDO2ut3YA:10
 a=Epx66wHExT0cjJnnR-oj:22
X-Proofpoint-GUID: UZWUm40Y5-g_kWg0s3swcmmvuCh6gF4h
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX9dwmOpJw/r8/
 j6FomzPDXo4iksPinUA3tTi090Zo1GtZuJXO4JV2S7ybrkbrUiCGYR4AGq7MrULE4zqtDBm9LHQ
 eQYMn2c7jEGSZIKMQTHdKy3eoGNMUMHoEgYsc+8M+UnzieeNCcF7IQf9rOTgE1Ere6+Qyi9LmYG
 KtyQrhWDN0wFB+/3JWaVtOHbV+854WKU2t1agEVHNGFg3TnLJMaSeATJe/lRN/dNaW6F7SAkt+d
 oVBClLh179mW+WZLM7JH5C0o7FXHLMqwqGOIkNoZdPTX3sowXkv6P9880WNSkB7YTRfbAv0PXwQ
 H3Kssjc7i+fLC5Yfo0ihgmXjZOZf6Tk4uF7ozRTQk2ogoIou4xzpH/2JnvYcRp+NXEKa7sV11Mc
 NGGg4OYa/W18GS2x6sk4ziuJm84MNltw+ckKgRLGVt7hNFKHi+LnlLmM7UiSaGNB99F8CibMrIk
 +EkWs1Lai3ziGxNH26Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

In order to communicate to the BAM DMA engine which address should be
used as a scratchpad for dummy writes related to BAM pipe locking,
fill out the dedicated BAM peripheral config structure and pass it to
the DMA driver using dmaengine_slave_config().

Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/crypto/qce/core.c |  2 ++
 drivers/crypto/qce/dma.c  | 14 ++++++++++++++
 2 files changed, 16 insertions(+)

diff --git a/drivers/crypto/qce/core.c b/drivers/crypto/qce/core.c
index 198b826a797444aea4523dc209a8f8a5e8dc0301..cdd1abd9e0a1b40718c7ab1687338b9bd29b2d4e 100644
--- a/drivers/crypto/qce/core.c
+++ b/drivers/crypto/qce/core.c
@@ -290,6 +290,8 @@ static int qce_crypto_probe(struct auxiliary_device *auxdev,
 	if (ret)
 		return ret;
 
+	qce->base_phys = res.start;
+
 	ret = devm_qce_dma_request(qce);
 	if (ret)
 		return ret;
diff --git a/drivers/crypto/qce/dma.c b/drivers/crypto/qce/dma.c
index f6a8584eaeffcaef9b9bc91a2b91a95a358e6904..df45219603410d8e0870cb2574a4151a44ffe1e8 100644
--- a/drivers/crypto/qce/dma.c
+++ b/drivers/crypto/qce/dma.c
@@ -11,6 +11,7 @@
 
 #include "core.h"
 #include "dma.h"
+#include "regs-v5.h"
 
 #define QCE_IGNORE_BUF_SZ		(2 * QCE_BAM_BURST_SIZE)
 #define QCE_BAM_CMD_SGL_SIZE		128
@@ -108,8 +109,17 @@ void qce_write_dma(struct qce_device *qce, unsigned int offset, u32 val)
 
 int devm_qce_dma_request(struct qce_device *qce)
 {
+	struct bam_config peripheral_cfg = {
+		.lock_scratchpad_addr = (u32)qce->base_phys + REG_VERSION,
+	};
+	struct dma_slave_config cfg = {
+		.direction = DMA_MEM_TO_DEV,
+		.peripheral_config = &peripheral_cfg,
+		.peripheral_size = sizeof(peripheral_cfg),
+	};
 	struct qce_dma_data *dma = &qce->dma;
 	struct device *dev = qce->dev;
+	int ret;
 
 	dma->result_buf = devm_kmalloc(dev, QCE_RESULT_BUF_SZ + QCE_IGNORE_BUF_SZ, GFP_KERNEL);
 	if (!dma->result_buf)
@@ -125,6 +135,10 @@ int devm_qce_dma_request(struct qce_device *qce)
 		return dev_err_probe(dev, PTR_ERR(dma->rxchan),
 				     "Failed to get RX DMA channel\n");
 
+	ret = dmaengine_slave_config(dma->rxchan, &cfg);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to configure the RX DMA channel\n");
+
 	dma->bam_txn = devm_kzalloc(dev, sizeof(*dma->bam_txn), GFP_KERNEL);
 	if (!dma->bam_txn)
 		return -ENOMEM;

-- 
2.47.3

