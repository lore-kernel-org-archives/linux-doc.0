Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585005;
	b=p8xU004mtV+8t421lAqSsdAW4/50NxNTukpFZRRwsSHNHb9kGf8C5N4BqeQgYV1FeUyW
	 RmU9K79meJ7hesGtrj8yndtHnqeJ3DJQ7BthNfCA3L9lUjQobQFy46yZ3JXQ1GB0pWuta
	 qW/PS2YgCwwuIXEqmSPoMQaBGRv2PFM16z7ggqbHOTlABF+xVHtZFQI0x1O/wcIczTI/+
	 febfpoC2tVTntnF//AraAIHpiYUh5qrZSVfq9qLkyq3rEXpMdt7qkEbMjG2ksmw/LuO79
	 NTQDWBvEB44kNlSv0KICMVXsLe6oLIBom2qo5R/iyE3/t3h/b9TCxBPY90yjXdAZ70A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585005;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9MV0nD1433ylnLxa5zxY6Mt88scTpQfUwy0ywkPXMzU=;
	b=KtJafV6cZ8b30f5SQ/Jg3S8sxImoRCFmOUwwIDm7ZMa5/wYX+q4ie73vrEZEZ7OMtqp0
	 Wnh+SQEWgaEbwuQcFxtcZi81r3LNxQFdj3K0j9R3Vf5xRqIWB0UizbSxqZPJRJYk+IXdI
	 g3fzpLX31wYyoeZHM6/vXl+pEKEcYCC5kuC+YHO09bUabu1sX0nif8ixCwP6LeBxuuT03
	 fN/At+q8CR4tDVnUhw88LtO4p3Ghiu6+KhsixKufUQaC4TzA+pLIvqA4dNB7KMrXhIft8
	 MsXCoeac7+mMlFpr6u7yq+GTjQqY55I078/667urncdoHD7VNRo6mMfaqoRteT14cTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QV1tOT0S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="gd7mRo/R";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A74606A32D
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 09:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92A74606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QV1tOT0S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gd7mRo/R
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q5RE3189074
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 09:10:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9MV0nD1433ylnLxa5zxY6Mt88scTpQfUwy0ywkPXMzU=; b=QV1tOT0SFz/Mhdoi
	jc5ZTgqhjdXmTzIp3aMEJOF8PcUc/Ew5fbm+fCk6AIqP9xTnAJe1NpGpcWOXSzKw
	yYwmiKMICbLmGOsbl4Cx1t0yKoG4G77QZAk/baGz0jhSPkkep3bP6WAmkvNCUZOY
	sXEkG0D7m0Yjl3XHzHyqgRjJj5qxOamvp9wT6OErTOnQJtIiGLgTlNQg70NTQBOB
	5NHuSQmDG2OGXr4Isd2OKC+Kc4B8155AoNgQ/OAaluyD1J9pSCN0bRG9yhWJZXVa
	GgBzODFX7B8MzU9cQTCNqQpNZ/M0q4cmYDA28rU0L71dEs6RR3PLkkj6NVuq5P7S
	mINdbw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm313efd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 09:10:02 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-934963b2bc0so371849685a.3
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 01:10:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585002; x=1798189802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9MV0nD1433ylnLxa5zxY6Mt88scTpQfUwy0ywkPXMzU=;
        b=gd7mRo/RLiq999E0k+MM627Kt8rBlbgbEwfjGkOYsKTFnJntPhv6jnw01E+tG7ovpZ
         V80Qn4i9njCuP2b4ScMNgxSMQFlWbf/NErerXr6n8lONLCiMkEQIJkVDwz6yTBQke+tz
         FNV2s6pIYuBchslq4HIu55iJ6Du2pepLN02c952dRs2PnkcpwPxKkkJI2TY0RWig/nLW
         d6vVhcEewsnMg2+kIHy2rFIWbFq7yhkjfAwbFEDN9MwJbMIQEU3gj6212/Yy72A79vlm
         hh81q7tYZrY+IBd9aA4r48C5JtynN7tWB1vabIdJU36ZCPqNsoumYtGXWdhyDkAqzo13
         +cGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585002; x=1798189802;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9MV0nD1433ylnLxa5zxY6Mt88scTpQfUwy0ywkPXMzU=;
        b=TxE9eWm/LY03vIZPnWbW9Ki2OYh97Tn9cbEOU6+xymJ3pq5LbBfS+msahAFBc1XMPI
         N0x8Ar5X2hwsZPvTyLvlCxtx8GEgYsyR9eVRMF2euRYdUj7R3ElKdvkd2G77G2KnTtfI
         09rUXgLpYsVvQFZdRHVQgrtXcGygd5jnZOL8z/eG+EMzbU+pfP/IUIPp33I5Y8i79ltU
         YiAvgGjybT55yFOe6NF1dGb4syw0i+kjyYxU4X1iuH7XxxHOgeWMYSiXRPlaU7LrXzHe
         6Z2m2OazagOwrGtP5z5ghqEwAZSm29OW31ePvffnFIzW/vL7eGneagEuzNiPLBy0nxXG
         nz0g==
X-Forwarded-Encrypted: i=1; AL+hErGtBwgGmAOLyTflapFas1SPKyN42kzY9sgowVxKdSZ8aVMeK/0oYf0Q8IGiobou7nkVjP/9ycXXM6s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcrAJ7mUZytc2FV9BWm7tgBQHFagKXWw5ZOFmKhArDLOd4Jit3
	ivk49CKbXIgNE/apWR1WgjgoDDrgZzB9rWq8J6wN3xg97C78jjZhY5iEOALUJr8jfN8T5CR/qfU
	lr8hJRS5V4VbQXJ/uowOQ497ZQwrNGZM8RP7CzhFldZXECn1qCYd8rBn79W8Cvyc=
X-Gm-Gg: AZFdTZfykS+vWQDToddvaZECOz2FmQ3o/b2uURt3a2iDrllLknX0WfgFntvpdbUrDbt
	WKYCz73ojKtVVAj/R5tQ3Rg98baoQjIeFa4mrHXSJDVVPCtEkgZ0DGYrb3ILIxN5hs5wNOqv8j0
	rvRKQR/pmjKNzOqdrNTGBc65WlTHH/kNh9EgyJYF6Fj01R3ib0VZUPDHPDqLBmRHAZKYzw3RUzk
	bASzwMD+QYaVwIqG5opSkpLtlWSJJZo9XpCfV/aWMXaVmfsNKhgzXpbF2nJtqxNDv9S5wRUSJOi
	Xs9RiDHAcdmVUywe0PpA9AWERR/qZam18GC73DKhtLJfok/450I2R+zCHG6/DjSADfZcskO7lPf
	6fKdtdEcrA20Zz2tqUlH2CyR8kmLpU3guhTivs3PrHC4d1TMD0yKVh2R1v95aIttR/BkQIJ+CUl
	lNlOFKHue64ohT
X-Received: by 2002:a05:620a:a813:b0:94b:5b51:c346 with SMTP id af79cd13be357-94f11c0d109mr708866985a.24.1797585001910;
        Fri, 18 Dec 2026 01:10:01 -0800 (PST)
X-Received: by 2002:a05:620a:a813:b0:94b:5b51:c346 with SMTP id af79cd13be357-94f11c0d109mr708862385a.24.1797585001445;
        Fri, 18 Dec 2026 01:10:01 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm18561321f8f.8.2026.12.18.01.09.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:10:00 -0800 (PST)
Message-ID: <98cfc3f6-fb4e-41ad-8191-2ad3a81ab9c4@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 09:09:59 +0000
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
Subject: Re: [PATCH v6 23/25] arm64: dts: qcom: glymur-crd: add WSA speaker
 protection VI feedback
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan
 <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261216080323.19893-24-srinivas.kandagatla@oss.qualcomm.com>
 <2ce79e46-62e0-473a-bc04-726d6c2a59a4@oss.qualcomm.com>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <2ce79e46-62e0-473a-bc04-726d6c2a59a4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX8B2T7h0fOPJs
 ae6bqxPHeEl8Ch8FmNG1PrDllUBktwUIeMWDjj/5PuSzNnfzmtOs/QOgAwASADKzp2ynNDGFISJ
 tWRr/wjgt5kYpXk752JfQBBncah7UUs=
X-Proofpoint-GUID: w_R8Ekg-a5f7csrA6-O7P8u9hK7srNFO
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b24f86a cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=1_QmtBK7PyBu8Y27UPoA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX0PCztkn8xLvS
 iZYAfd+bfo6T0dIbVtBZf/qU5KQYI92t6myHhSUlN0rReg1ArbjfiPkRAshslGeCybLisxi8tQ4
 C1DU6NlaMAignWF/DCM9DRZu7X0gkzWyfh1zLz9eKmgRw/3I0ylqXclnY7Jdopw4gIeXuabE+fq
 xsIBQbebafaR8P95zlDPZ5tXVVG4Zo+3YtK4a4I5aA5aIlBaE6kmA/77x51XScvaH5OV4BvcVay
 9l5x/iBkFDZELyvNl1HHhk1Ng6VmTw9GvXVQI05RVlVWbeOL+DVOF1osL2a7zy0DSlZHHjipZgY
 r7e3aZWwb8quYLVD1PnRj5rpqNjHaASZYZR3R6P6KqXR8TJLifIrUSLjVnhjdjHJ3YW3fi7la+5
 fHfurntn9WvYY6Bmbkk3sbrLg6JDPfrjqLJdcHMZXtFOG+AwXJVOVzbHDXOAKxCax8QNI+ifkEi
 pJmK4409pecLvShABlQ==
X-Proofpoint-ORIG-GUID: w_R8Ekg-a5f7csrA6-O7P8u9hK7srNFO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180036

On 12/16/26 10:11 AM, Konrad Dybcio wrote:
> On 12/16/26 9:03 AM, Srinivas Kandagatla wrote:
>> From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
>>
>> Add the V/I sense DAIs of the four WSA8845 speakers, the SoundWire VI
>> ports and the WSA macro VI capture DAIs to the WSA Playback link, for
>> speaker protection. The speakers now expose two DAIs, so give them a
>> '#sound-dai-cells' of 1 and address the playback DAI explicitly.
>>
>> The playback-side WSA SPKR codec DAIs sit next to the speaker-
>> protection VI capture-side DAIs on both WSA (left) and WSA2 (right)
>> buses on the same WSA Playback link. One MM1 playback open brings up
>> both chains via the machine driver's multi_direction_codecs flag; the
>> SP<->SP_VI control link in the topology handles the DSP-side pairing.
>>
>> Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
>> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>> ---
> 
> Sashiko has 2 concerns for each DT patch
> 
> https://sashiko.dev/#/message/20261216080323.19893-24-srinivas.kandagatla%40oss.qualcomm.com
that is going to be fixed in soundwire driver changes, i have not posted
that patch yet on the list.
Will do that soon.

--srini
> 
> Konrad

