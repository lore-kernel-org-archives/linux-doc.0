Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884889;
	b=DkmCh/GCUb0L4VnDxhtWcfjI7UyVId96rKyvdk3xA+ANyAxrkrnNiWG/I0ya8wrcesvt
	 C2XQMi9KzQxmsGqXA6ISmP2NVPIqTh70htEU0tCVUzzhGAFz5tuq8JuYX79+pboTLY4py
	 2QGGotlzWS89u/OBvd9KUUV1YbgHxKcbsxEQM8+lkpFmWRs9nYvEIqsr9tEXv27w5tkv5
	 Ng3/LyDQC5RqU1KUhZU9bRY+8x+tynd73Rbg+Xc79I6BPJyn/q9qtnUQ9WRDyfEHhlBuB
	 4VTpZItRp3DRaAv7zQZbH9G8oaWcawYc8ZH1DhUhNpSarBqH7Aw8FBNwV/gIjb/rXlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884889;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WmWaoQx1ZgVCkuM5cUE6C4jDv67Fd4eSFtiZWODy2S0=;
	b=V8MNq+vVqZbuvOxgLGpMtaSYphv2/4cRegFDUTydPE40dNbLMiK53Ucm0IUvcMtkCouU
	 jCNt1Rar9ArkyTgpj5cAXng7oIbShLy99TG+uzBcWsVhl2RbNw46JFA370nbkqQSG/4dq
	 a7hVJdyC7dmf5yNsZM+vcoMbQg8FERKW8jpBRlF8QOfl5Av0tAg+R2hXf/J7nsuBOXMLI
	 hj+fbcFOnAzv1TVonk0spwN0NXu7Q6jCRY3xGVf4xwp3vID3MkIZa8br9uJh7boPQ7Psw
	 +EgQDQ1CWeMSri6zGuwSy3QYEIJRVE6S+jzbRPGJ478fxE5+sQ+inVtaBKt8asy3jzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T2EaxpSb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jBvWjiKJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E335D606A327
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 06:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E335D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T2EaxpSb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jBvWjiKJ
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA2pMUJ008505
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 06:41:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WmWaoQx1ZgVCkuM5cUE6C4jDv67Fd4eSFtiZWODy2S0=; b=T2EaxpSb2iDWrAdr
	922cXE7iqdP3hMwf3tQqHaHCeo3EW3MYebrUnnZW20pCXtp/sonKjuK6SS4wWi3E
	UqOi9WLTFj2XztA/ZBt2fr8s7473EfZF9Xnvl2+jv5Ytzv1a+lze9ZPxVkPvmnMp
	lC7xVg2VmiUuhZTMZGK4yNKyDDtjP6xFnETJHy3BFdHglszo27SkidWtnSUzxamX
	VRRGijXymn1TtnKJRUb/SriVvoRs6IVbLG5Ebf58vrnBujqjNst4Iy2JNPASmmKO
	iNVpDhqBOrYt6fk1ZpbJ4L5Edx+r4qvFJ7gUuYYqk39SsuvFZ/dWYbfLW3K2j1uo
	84l7hQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg02880-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 06:41:27 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so2030399a91.2
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 22:41:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796884887; x=1797489687; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WmWaoQx1ZgVCkuM5cUE6C4jDv67Fd4eSFtiZWODy2S0=;
        b=jBvWjiKJ5rSh1i4vUleKk0zt22Tcnb4Z4ruhUaTOW9YuEhe2yvJ+UaNL1EEhfuNGZz
         bjFTzC6LmpJoVX71YXcyadE8oGacd5bS/2NScjtwvjSJcLa4MzcIPrbwR6J893qxHvkH
         Bap5YZcMnfNFi8Tsyu9+1CO2PRPibDaVYbRuhPJRYGI9OifeWli/Z/gPt/Txp7PTsal6
         6Kve5U6PmYdcEpZHd0h962DF6iG+ws7005j5vDqSAfahoaUPDm3OysCnphbWdLHulgNi
         Ztz+1jXrb3LuQ4irwH1t88hidKWpJOELHyYu5KO/myUscffBhxH7w1H81glbsk7oqFKr
         lwKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796884887; x=1797489687;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WmWaoQx1ZgVCkuM5cUE6C4jDv67Fd4eSFtiZWODy2S0=;
        b=E12ThEv4ttciUkYeUJiEjbUTrpioAodGc3NjBUHetZR6x0LbOwFSDF0tJxR9hmKzq3
         qOJMpFQSLU8yZkWPKIdurTV6HFXBkCw6b84q0AWw69ohsk7L0ofJqqvl/4irmh9aF5un
         iZPYN0evRr5p5feSM4jyDx2yLJP4XSDinRm82up/jKe2/NzKYRSkICuerWgHHcksg4TP
         qHSoaFk7pD7yz9zsgiqETiQZkzzqaR9JLPDJUuqm+aONG6hXxDJ+aoC2a71K1+Tuo/yC
         V0Q/3YBafNomB9QZcaiIzxqm/tNRRO34O2XzveNDaqZA6uatfmsaE42BRr1Utdeh8Mjp
         6iXg==
X-Forwarded-Encrypted: i=1; AL+hErHhaxDKPV285iherUOWuSb07oNXfU4tjb3ODHEJq+a7iOYEBxXMiBP7PMSiieBeipSBLrvIn2KABeY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3cfdAcGyA+rgYhXVme1BhQFL/n0a6x56bqLRjV/gibOCP5SvP
	4cjPcnBFN6gY7xP3qPFXwjEEzf/2CjmY+tdcTx2/bqd5r9oy8GrLVjhFPYiIJ4y05y5uy1wc/W6
	3Uu/uvvPgzY9vkMeCbEKd9HxiIV9G7MuQfqw8AJN4ZV82aLVWsgzLLt9lFkgsb3s=
X-Gm-Gg: AZFdTZc3hC4aEI/fMa4lO7cb8P9QIMnVNlRKwjOrlA712AmcniQjIx3HMotG41JaEtG
	pEBMrzxjb5tCtGMgzxRVCb72RkBfeFIv4lToYsSa/v6JnRMTXklR+z5bYeDHXJYskxFKDOZn3kg
	0TVXC3H7hWobpT14QKVU9hD25ep0g2sui1lIrW3RoYxVPPSzh+iZuy3+bkH1jOTOEEn10xO6TF8
	Igknmxgseoxq+5wb6lXEsgMgDd/B6Waa2dMlsuusvGq2xdz7KG5p7dG7O+yzsNdh2V6d1TguDbL
	bEnQBGUnvFroHyHml/uoDZBAPRSnHNuDMBIZzumv8DH65LkRJNbWhuCdBTJRUITJR7WyzqPgsVn
	hGKbq5iEWVL15rZVd8R389KddvRX/nvRjYDHqlzliz/x98NrJZZvTBUXyj3J1Md8EWICCi6PIQY
	8R
X-Received: by 2002:a17:90b:4c0a:b0:3b3:c04e:4b74 with SMTP id 98e67ed59e1d1-3b86f35a6bcmr5716005a91.15.1796884886732;
        Wed, 09 Dec 2026 22:41:26 -0800 (PST)
X-Received: by 2002:a17:90b:4c0a:b0:3b3:c04e:4b74 with SMTP id 98e67ed59e1d1-3b86f35a6bcmr5715975a91.15.1796884886233;
        Wed, 09 Dec 2026 22:41:26 -0800 (PST)
Received: from [10.239.154.157] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb7aed95sm3214811b3a.25.2026.12.09.22.41.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 22:41:25 -0800 (PST)
Message-ID: <262e632f-dfe8-4504-b6da-3183d3a9c9b7@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:41:18 +0800
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/4] leds: rgb: leds-qcom-lpg: Fix LED color balancing
 in HW pattern mode
To: Lee Jones <lee@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Anjelique Melendez <quic_amelende@quicinc.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Pavel Machek <pavel@ucw.cz>, linux-leds@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org,
        linux-doc@vger.kernel.org
References: <20261122-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v3-0-f911edd40a31@oss.qualcomm.com>
 <20261122-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v3-2-f911edd40a31@oss.qualcomm.com>
 <179568561811.32537.12779758747288611716@kernel.org>
Content-Language: en-US
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
In-Reply-To: <179568561811.32537.12779758747288611716@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: xlff1NpfmfDNy51sS3EScgFhS1PE_AJF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyNiBTYWx0ZWRfXx1G9hOraksVg
 yjp3ptHLa2b75W/oeQ99G2Kk49qsqDXySSTuHxtLYB27Ol3iyL+ZFPWKxIpOGVRzII9c/ZIH9RG
 z7hjcpGQ8bpZePD6t/ACiYLxceKEMtkIWrcpADvYU8/axdzpnvnHiqpiNnYUsI7agmDyTS4pyCt
 Gt0iDxlSqQf+05Yi0bChW3T60/Rg4468WaKM0M0qqwN0xkKWqcP1V5IeTSf6mbwV6/GBIwI/etC
 1JvgjQ2SY3Z/R7K0+hWNRpYk+ZQu+97i2I49rFoEjef5nSjS5hE/6UdcM6dgbFb2UEJQuhP1JAu
 x1zczi09pRtA/yFNYp5+eTlp7Btu18hgaT4Yl/DgsN0qX8ZOQiP4LddxapOstApWNpyOvcFZ8Y3
 ndsx9MqFA1NO7o03LrwmytSEVBo+QSvrPLgVcoPgoz236Ubg71SBG4gLOxKJhS4irJoZ0AsZr2W
 6goZ08COpWTR3l4r8dw==
X-Proofpoint-ORIG-GUID: xlff1NpfmfDNy51sS3EScgFhS1PE_AJF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyNiBTYWx0ZWRfX5imDs+8Ee+Xc
 hOa+ZNeDv1/SqxdZaDeMCb0SsKvsEipIX/ovHxCTVZ4U3oEh14Hhi0hN99DXeKgRX9+X2SUv1W9
 inKy1IfWqf4rjsvXxGmNvWAEILuciLM=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b1a4997 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=oKQXMmSqJLTsqkdCn-IA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100026



On 12/1/2026 10:24 PM, Lee Jones wrote:
>> +	for (i = 0; i < led->num_channels; i++) {
>> +		chan = led->channels[i];
>> +		ret = lpg_sdam_configure_triggers(chan, 0);
>> +		if (ret < 0)
> 
> As above, etc.
> 
> Below too:

I will change the rest except this one, lpg_sdam_configure_triggers(...)
function returns the result from nvmem_device_write() which returns the
number of bytes being written on success.

