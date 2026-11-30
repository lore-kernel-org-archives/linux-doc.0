Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036979;
	b=XgEPxOHOe9ZV0X82w9MR+t6DAzSMsrGJRLhu1dHtmCqpIbGj+WiO4Skd0NdUYCUv5djQ
	 HYVZPJXdZv2TxA/VrwlNQub1UHaeUvRHaEymWpwm9N7ylCupEZGd9wzESPTowws4srTq4
	 diQXFZy2x+tTxT4UMtJ78CB63e8ArrHa9nqlhrw78rZDVTjSj0kPXaVUcHf6hQJFkpF4y
	 T3umPIIDJMdKClagMxKZ9ox6SvHTPbZJJjWRSPVX5Ft8Xm7nR5I6uR2nORrj4MdZ4Ufo5
	 k9ZeeoLQ27UR7OWavagoZmfsVfanG3D3x3ac5YNioqUXAtqCIGQuNMT3EFCLqNK45cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036979;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=408NKKhNgrb0yBGuQ6vKRce3XTwq0yfBgT+apySdU40=;
	b=4LaczHPINB3kYmtc7lGZV2kHAJJ+biYHw91BP5/BTV9EmqzaVrDVgH3YzRaB8RYe9eS8
	 jHUGAntCC8fMBGHLoJ73kWUYTsV3RnBGyQLjgg9/vtoQutmiuapZyPbiXuliWtVXv41BR
	 pJYCJEbo/S8e4pMFJJXSBZ30+DOTry7KbFTGO/DCkFFNAx1OKTPNYOTm6oirQN1EorT0B
	 asU3l+WMjaiP8E8H6s2ruPZpkMFQQppvoThtUHwAlZLQkWJ1N9So7uNkj0gRLPlOVaJRW
	 n9QTvMam4KuqgekUkO/OZx2hKBvVBwzVZ5X4rFET3NojtWd+LvlvmB3a2jYPRiIHPSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mzFpMcsB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hfo7uMPc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B38FF606A327
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 11:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B38FF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mzFpMcsB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hfo7uMPc
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VCmZ3018291
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 11:09:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	408NKKhNgrb0yBGuQ6vKRce3XTwq0yfBgT+apySdU40=; b=mzFpMcsBXDxtJtQI
	I7VlQ3JJlXRPqaZyyUdwvFpUVGoPIzzBOeno9MtChFTMRM7IFBN2v5j1F6Ym/uq/
	PBqBSPM5ldKb2cq3cLsYakBvxgecb2wfVIP8WCD86KrUTXQmnHwBm86QgZzoeSko
	WqCJiXD1LzFi8/lL7oZudh4yvizGJYYrQRU7oHWH86tFHL8daRU0b94zXw32aTaS
	V6Y4fBYNXUBO//dTwjP2LWbX0TZFsEkVyERITv5gGWhIkO6da4H9KnyFMSdFUR6g
	1qQNAPDlomJJCofSKlYx+wow5HwT38Tnh1KKbIb8ifbEdny7U2smOhIJIra1fVjb
	LNWXCQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qphc1e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 11:09:37 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-944138ed63fso1036478485a.3
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 03:09:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796036977; x=1796641777; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=408NKKhNgrb0yBGuQ6vKRce3XTwq0yfBgT+apySdU40=;
        b=hfo7uMPcs6gmokiXjneoiCv0Og9XzFRVb+WdFuPteln7rCZoEktKddAlpZOD3VlQkk
         JURrHQD0IdJ/Qh33CNMHxKHZCEZFt0OV2NsaHGdHiRetun+fv/dL9RDkL+YOdWR9Y6q1
         i6qGugG6/YrQQTpYeH+lhiDWKjHxqE54J5sagWGDtrepnenubbt+7wng4Dj6Ed44AtWI
         j+wbff76fuQqu5rr9iiAAZ+Kszukg+KZxhZujp03byuYjGbdagaYXlYKaug5y1ZPtuGA
         UtbcPUpngjxh83iz/5+2SMujWVZRvY5xDnxea7lZYiAgfsu/2lFs/9en84FG0XvEsOM9
         MN6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036977; x=1796641777;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=408NKKhNgrb0yBGuQ6vKRce3XTwq0yfBgT+apySdU40=;
        b=MDbBGAN12egIiJ/HOWCatYs+yV+zGwdY1rXEvEVJGb6hnV6DjFqWvVvqlvT1vw2ADA
         Rt+VDdew0xyXqNTfjlV/7sg8bPSmBUP4EfCZtSLuGRnqLxEdlUFa5jxuhZq1GEaeC5sP
         jo2/xod0HArWdbLOqQ+4RO7HBYJxG4GCKvUPhFwI1sLD9DXhwLmvIckT9Q0KREPpF9dI
         HHcprZSzG7KvTigj3Xyxuo37FCUeu7WI/h1yHW9PNcP7QbiSBBqR67JxSsuD7t8CbYXG
         Dp9tyeVMEZhGKSnq4Bh/tsPn0cXto63+zWcT3D4OpYq4pfK5F0oft7qMXwdCiR8po73g
         xpbA==
X-Forwarded-Encrypted: i=1; AL+hErFsvkvETzkINEDZ/vwWsu2JYG84uUNcJD9SXh5OFGuZ3DRfPoyGFRc6TB0Y8yCjpKEinI4I8SCx6Cg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Tm3AGoW4++aTopCXqTrazbYcAgbAZZGLWMzm0fQn1vZbLUvvm
	nX9a4RhJ8lYx7me6lUzyOQdslL8GWaLubuBR5DxMQmC71PMz/ZT7ztfdJ6xRehT03WMLbWcx9Zj
	/A/+17cfiAW1OX64bSJQqTFAAWfKHY4fgM1JY2VPu7jWeTiLq6nOeL5opMu+bvlA=
X-Gm-Gg: AZFdTZcbDBWzbakfnRrs76hLcodOxcTk4TFAHqZfdstztaky187fQFez/LXvOvohmCw
	TwUdMyzCUlJdDWfnc2HYMv/NIRYzqEwNIQkJRvfUdB4m7u27qNZNHUlhWavnMhgNT9enfzqHJvV
	FHaXDtCIMj+hywsvAzyh9RjAyRFC4lrR86TM99lmK/JedygaksMwMzlKN0MDyP6FOtArV6InSWO
	GduOUoI/qIxlmWD45wReSxiwV61qwvIH0XWkmtiND6vltgrRq81V86l0iP5up133zUYG0+WB617
	eu120sDzfsPLL4BKekTTRKt+mNtqm3VFGpCKxFB9eSQQn5ofYtt76U9XJ11B2JC722dUI4VWdKA
	bt9E0vrsNqirQsJsHrd8AEerGbHqh7Zb8XzDOWiwP1e3zAzs0jO2crfvxldkmRTR4/x83KmaZcd
	bNzw==
X-Received: by 2002:a05:620a:a19c:10b0:949:bba7:5708 with SMTP id af79cd13be357-949bba7874bmr4219278585a.56.1796036976958;
        Mon, 30 Nov 2026 03:09:36 -0800 (PST)
X-Received: by 2002:a05:620a:a19c:10b0:949:bba7:5708 with SMTP id af79cd13be357-949bba7874bmr4219272285a.56.1796036976382;
        Mon, 30 Nov 2026 03:09:36 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm166201666b.26.2026.11.30.03.09.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:09:35 -0800 (PST)
Message-ID: <0a64002a-bf12-408f-bfc3-366e0fd182db@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:09:34 +0000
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
Subject: Re: [PATCH v2 01/24] ASoC: soc-core: always allocate default ch_maps
To: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261023171433.820092-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261122161437.5994-2-srinivas.kandagatla@oss.qualcomm.com>
 <87a4mrq6sv.wl-kuninori.morimoto.gx@renesas.com>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <87a4mrq6sv.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: vX3cEek5g_OOBgPFSfIs2KLqwINFuI3o
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d5971 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=HGE-Ny2RMiq9GG7ijjMA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NCBTYWx0ZWRfX3anqzguQFNdj
 zUZ9Zn9rwikIQYAlvdPX+qO+yKY4+jvjgKUiUHUnZTtpSm76ReBL/2Da99gY7sw77ZtlGOiyrER
 0el+X6AcXRU2sB07erIUe6jr9npHccU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NCBTYWx0ZWRfX7hEQUxRiy4aS
 DKVPUoBIuGhP9w0yqFZmUaDREgBtUENxfE9TuUcT6wSfc6MpR24NLQoZtewyFteCpHo7pP1kCr7
 jE50zjfYP1k/XduQEdTCJEUpz3YH4bc+OVmsYv2mJreNQx0Vp3GhYE9s5kGTr6BhfyE/Hj4ToUo
 nufu9qI4XwW4vvAYMR6PHKZPPK19q7yEwze0wfHcyMDv6KAK1Nt6kAluV+SgKO3BFt3sMDjlqwS
 BfxNz9xBeGkcGj4cRfb1ugPNbxf+wa8m0Ej7oskVyqtJQBOhXzaRPsUUMli3dGQfgI+AShY0gdg
 eVjx9MVzKju7Qf9JwqAb98OBvoFIiRhtU5aGxdhF3776DfOboR9q+zh070RBmf4x3HGBOXxZme5
 Dva5wF1K65sYEVsCi8Yi588psl9PefVqnMYKlbafauZPH1QCwP3711Ss3je9EW09qBui4a2C4bQ
 5NligRb0bnGqbR/OkaA==
X-Proofpoint-GUID: vX3cEek5g_OOBgPFSfIs2KLqwINFuI3o
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300044

On 11/30/26 4:31 AM, Kuninori Morimoto wrote:
> 
> Hi Srinivas
> 
>> The default ch_maps come from three file-scope static tables of twelve
>> entries each, and links wider than twelve DAIs are rejected up front.
>> The cap is arbitrary -- the tables encode "cpu = i" or "codec = i",
>> information soc-core can synthesize at bind time for any link width.
>>
>> Replace the static tables with a devm allocation on card->dev sized
>> to the link, and drop the MAX_DEFAULT_CH_MAP_SIZE check.
> 
> Hmm... do we need to alloc ch_maps for each links ?
> Except N:M connections, the pattern is same.
> We can share the same maps.
> 
Thanks Kuninori,

> Current size of MAX_DEFAULT_CH_MAP_SIZE (= 12 current) is no meaning,
We have two choices
1. to keep updating MAX_DEFAULT_CH_MAP_SIZE, in my case for 18 it will
increase .rodata by few bytes. I can get away with changing this for now.

2. looking at the users of this ch_maps from for_each_rtd_ch_maps, all
we need is an entry based on dai link num_cpus and num_codecs provided
by core if machine driver does not provide ch_maps. We can add small
helper to return these value for a given dai_link and avoid the table
and MAX_DEFAULT_CH_MAP_SIZE together. That is something that I can look
at if we prefer this option.


--srini

> just a temporary placement that I have thought enough size.
> If you need to have more size, please update it.
> 
> Thank you for your help !!
> 
> Best regards
> ---
> Kuninori Morimoto

