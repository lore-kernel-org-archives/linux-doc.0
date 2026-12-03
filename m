Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304908;
	b=K4eftcHqJp1+zKEfotZW5fYWPy6zIvu5Wxeg6HXugEn1mfLkjfU0ZJJtEJ9xejqu1mSe
	 BHuRJ74ZeankUk2R5A1bxwT+O7Hy/b8iMNg6AdZRApN2Ppu+enMPrh/MW/MIIlCl43yp4
	 o6+NXUv89aEpYvysk7m/wMaYeyi2cn78kkuejwl/ZhAjYWkbVsMo1cpkrUnHQH2cpS2AY
	 TR+UtlEnhnsD0XFjRNoU5Dm4/N9s76GmnEEJaAhFUJMcr2j3Zto2goPK30SFCzNNviFox
	 7McEFoqGXAm218CtMjPAB6Su+7CCeNTJjOY08bgnp+IqaxqLFXQQ+SN7B/R7DQxJYKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304908;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TdnEnizgMFNSJ4mGmtmDUBxH6HnoguS6HqpvQA39GIw=;
	b=k+Nx/OQhz33g1ZBkY6UmCOt90iSPvFaqG3PXZHfdgAf/moKk3ilswLfF+LXpD/C0DYeT
	 ZDBJV+FFX9lLc1OT57SC4UcVAaNpcheKCw9cbVBAEv5SUL4jicCyg2oHHHTub4ZjNcCty
	 LCKPHS+k7NoyUGMYndFIe+D+oyOnF4I/jC0l1Kj1V89cwWepE0IHXsc1bA7YJC3mMoahT
	 FE56pjwo++gqtgnpnQwbfDurs3oiSUz5rBlrE5TvkD57FYcGGPe0OWmJgZqUmnOO9uPGV
	 fetCZ9Sju5aR/v2lVaMTUgmW20cEtKYhtPo+2ZPNdK0O0dtYNuemnQADwyH8h7oWWng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QPBnA98f;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Id6A8caA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 252E4606A33F
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 13:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 252E4606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QPBnA98f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Id6A8caA
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DG28H185736
	for <linux-doc@vger.kernel.org>; Thu, 3 Dec 2026 13:35:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TdnEnizgMFNSJ4mGmtmDUBxH6HnoguS6HqpvQA39GIw=; b=QPBnA98fgryErJSt
	+5aeBVYSuZCrfCjp+fCX+L/Ts5KoTfYrVhCvH5sbQTNE2uUkt2v170u+q9holzDT
	Lu+HaWfXJUHJmOouqsjeDxJie/H/2u2bmtcb9PkBIBjWHb6mwc3M8wVXH3VyDzga
	nHPSaQL0pTzImfsyJbjYVq6wa0TZIlAzNMV2OlMXBvWzxCcBT1p/Vau5iffhYi8H
	9rgQD86+cItY2gcZQkUuzDZ3SKOxHw4TtucF1TZBPQsRVe4gmQ8OBqU6XCyATIl1
	uRFb9HpCvRI3F9s7ROEVIqTQQxpAcs0EHFbVazvQqHsyk5uwqkJsnDkGkGimlPjG
	g+oEqA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395hra7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 13:35:04 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a75bc3ba8so89140685a.0
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 05:35:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304903; x=1796909703; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TdnEnizgMFNSJ4mGmtmDUBxH6HnoguS6HqpvQA39GIw=;
        b=Id6A8caAeq4fZzGdWgVzdyGn42i/8KeYk3yMD1qdtwr2KQLXdPXG90zmEq8NLZpsP+
         mNMNP1WPLeoso0XNIklnBIDOV1OU8X/uWSWxCKjjPhHXzC4LHqGst4vbOBRkEMtXppXb
         58dtACL6RGf4V/NbVBAZ1m7/ad+RUdJNTnwWPTqDYar+uYL41uVDAajoYgedzECE67gg
         uvV7JO03b6YTgvRsBOKFzeD1ANzsnoO5P6PfJ2Z3DU3HiC0qVvrCPUf0or3UBIrSG+mJ
         hmIQ4FWFGauLyIXsgTXOW0vczpigGBlDUBX+C707rGob+mLHGUSALeUEkwUcXRe4PT4f
         doHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304903; x=1796909703;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TdnEnizgMFNSJ4mGmtmDUBxH6HnoguS6HqpvQA39GIw=;
        b=INmEufPEhuRJHCQnUydDCSi6alkxV0+inqmHq6dhBbjV6oU0eIM/hYWoDKIHSP/qyZ
         ZNfM4yqXVU6TJB+VH8OKTbBjmt4Xblak6zEmaIvmpSGBs26iM6Ie1ZBgv2q31WM5RpMM
         F61wec8/LXrZuKBlsiA/KPEmG6a6wxz40lVydKxA4Gm9SE+TP1CqmhHsqmKXOrb53Eh7
         aMQYb7mNgvgRUXZHfElQHEZJu95tr+XGNOsP9lWKgSpfngdB9hXJ1PURx/Ki8fEuG8xP
         LvMkKhSasWk3MhXlwHL9ZTsbTHKaGB7pBD5kOOo4Z5TIElHNLvx6oEx684ujTMtM4AuK
         9Uqw==
X-Forwarded-Encrypted: i=1; AL+hErGE1BLccxAsDsADZCeq2quH7p2U7ZqXW6h7oH4+yMvoff9f+kRnc9iVsLBHyMdxyGl12k6KGCV6V0Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z/TWB+gy9Gf98K4e1MF8pHIpmxH2rGmV/A8ZkOGZ3xXUYQIt0fD
	EKT3tDcF2iZLz5PG+6i8B7Em6/xeiTvdwqI+hfjclm7Rp1D8tm9hlL8slaMjTuA265TG3Itldet
	vJkckGbXfsM2b8C8YNhn5ZJU3eZcqXuNpravP2gTzb+J0Q50yFO/jQukakqAiYRM=
X-Gm-Gg: AZFdTZegzptoxZ/kryB63O4yNR51oKUQyreq/PiVFCTG22MT8yyHKc2LNWfpP8z2HAF
	ZsDeupu9Eg2b/vpeKrc7RsePIAIvy5DnDyT1LzSQDqWcTxfWuHNfJ+mbrG2OBN8/cOGZXKHv4Cz
	04c5ZZB4YEFhj5EPYJ/N8KyrNwpsY0mhbgB+uZEFonK4JpdyXgnjv7dK6RJAcCVzbNmJzez2ejF
	EjwU7pz68kftS7yeIqJe4XwDuX6/PGT48lThTVnazcOH9H6KIdt9LsxrlPCp9PccQS2czUchsJv
	+KrD7xD1qLk69osyfUspJ9+EHfIlz/tjHjSkG1wWOmqmxRvTJPc1PLMBtrpfDKM4l3pwnDf34Kc
	wm9sxJavUTLaP7tO0k2DDrOVJxN3IBFtY54Rw0Q7C6UDiuV455lrO8uTY0JgvpgZ4Y6lYNqyZJ+
	G3
X-Received: by 2002:a05:620a:4692:b0:93e:4e1e:aafc with SMTP id af79cd13be357-949ba9a05c6mr8077630885a.36.1796304903491;
        Thu, 03 Dec 2026 05:35:03 -0800 (PST)
X-Received: by 2002:a05:620a:4692:b0:93e:4e1e:aafc with SMTP id af79cd13be357-949ba9a05c6mr8077625185a.36.1796304903024;
        Thu, 03 Dec 2026 05:35:03 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bbe005f3e6sm76189465e9.7.2026.12.03.05.35.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:35:02 -0800 (PST)
Message-ID: <67b8c4bb-82f4-4085-ad47-08e40212cf0c@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:35:01 +0000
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
Subject: Re: [PATCH v4 24/24] arm64: dts: qcom: x1e78100-t14s: add WSA speaker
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
 <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261201124753.196748-25-srinivas.kandagatla@oss.qualcomm.com>
 <4d876f7c-7e66-48e6-ad72-8ad858070560@oss.qualcomm.com>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <4d876f7c-7e66-48e6-ad72-8ad858070560@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b117008 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=qbwID_QRwwrUub8pYvkA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX79ccPZpcpBAU
 tAsR5YU55KJw56UR9lx7KfojfEl3bWrrcJH32FuHZRMgG4XWGNClV8ypfSVhvG1/GHnE2XYJ+la
 IbZXmyJA55Cl2X0DBg15pIlmBlIPzhEvH3/QZflfEFlvyiFcHKkI+hl824AolWNaohn2QM9rwnw
 zHtvdmsplakEBPapPL4aQIBL/da+hUQor3zHFk0btPq8eaIXUp/RyGpE9mMawGuUDecGLpdWJ4o
 yi02531q2VCpx7juWD9XioXaAKmrchP9XLx/W5AG3qvcpNOP8eNRY+46bypE1cBWnZqIb2gnjgK
 VttufT9A5boewy7UWT8KRswTro5ukGgldcEa3xX1mOXa7l3UWojnMlwWvioGYnJn3iVQWAgCxLy
 K2XAYEBXgerAIZX2ahdyRVF5xJjerT4iQWFDf0CKV0Bv1PdP6+ZH1N82RThXOjQyHptbKK0S7vh
 zNF/we79eCKE2xBfRQQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfXwNzFymDewdJK
 qD88k3LDWeg4I3cntSF4kWQyvxBP/cmEp8H1Ef4c5QUWCeMrtLeOw2tnSwe2p1B8DT3dnI5TXYe
 w4tkq8EnIqfcfZnFtPchcuX7NjM30DM=
X-Proofpoint-ORIG-GUID: 1ipkcF4u8D_NGTLdqlRZFhB8Af2UhJ-l
X-Proofpoint-GUID: 1ipkcF4u8D_NGTLdqlRZFhB8Af2UhJ-l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030053

On 12/2/26 9:31 AM, Konrad Dybcio wrote:
> On 12/1/26 1:47 PM, Srinivas Kandagatla wrote:
>> Add the V/I sense DAIs of the two WSA8845 speakers, the SoundWire VI
>> ports and the WSA macro VI capture DAI to the WSA Playback link, for
>> speaker protection. The speakers now expose two DAIs, so give them a
>> '#sound-dai-cells' of 1 and address the playback DAI explicitly.
>>
>> The VI sense master ports (10 and 11) are picked up from the VISENSE
>> slot of the per-speaker qcom,port-mapping, which differs from the
>> mahua-t14s Gen 7 layout (12/13).
>>
>> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>> ---
>>  .../qcom/x1e78100-lenovo-thinkpad-t14s.dtsi    | 18 +++++++++++++++---
>>  1 file changed, 15 insertions(+), 3 deletions(-)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
>> index 93c7e3a02041..c5fb20ef9f1c 100644
>> --- a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
>> @@ -477,8 +477,20 @@ cpu {
>>  				sound-dai = <&q6apmbedai WSA_CODEC_DMA_RX_0>;
>>  			};
>>  
>> +			/*
>> +			 * WSA SPKR playback-side codec DAIs plus the WSA
>> +			 * speaker-protection VI capture-side DAIs. One MM1
>> +			 * playback open brings up both chains via the
>> +			 * machine driver's multi_direction_codecs flag;
>> +			 * the SP<->SP_VI control link in the tplg handles
>> +			 * the DSP-side pairing.
>> +			 */
> 
> Other DTs didn't get this comment, so I think we could shed
> it from here as well

Will do that.

--srini
> 
> Konrad

