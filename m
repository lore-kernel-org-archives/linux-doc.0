Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203904;
	b=D+7jW91pwQa8qC1ZWAGqtfmCWjHsFxY4TR3Nz2E4SiSlrq1MTCf7qsi3Ip4U4js0vgtw
	 heUx9zsmYbHlj4PZaKrcQuQGujLxpf3mvcUgkxEgVtXvyEO5PANIUh+wHCN3RBev6eKWF
	 9Z705XrNOzJTpK9XDcqwnCXS2zpsdlekTH8Jtj2lAmjbdbO8QkJNrHP+OxeS4iAP5bI5W
	 V+bdsTzG8jh7QkhKmGhR+MyrC2RBS6Pe+/iKkczWjWhzqiN91SXyjgOvb9caRAGtzeYGv
	 DHuZFGKDSbHvfe/Yk0Ev6tw32Y55hjIX4DztqN+VitrmMpDqu7039OHS7+0AjbmH10Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203904;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=H7Z1sHQXruMpsH8+2lYlyAhkxqIp8O6t8JlX1H2PMMg=;
	b=LJAEt1zIMUVlXnJNAgfd/aZrn4scRRfDk3f65zMyKVeBSxthBPkgvKEmvjY2q9TcGpWJ
	 ipUv4sH7MrugKvm/R7Ow0IoMMT+2grOVjetJZNbtB2y2KhisZ9tZt2wXkygfkcPr9Ph8S
	 EJunNd6SVUfAG6oYeW6CGQa83Px60y0SS4HSeO3N6V9GKqaWG5cQMGtSuNSZLS4ONpU7K
	 e8L+73p7afh0g/+Jp5hwdmHDzW9R1RP2F0XoZ3XZ/tfEkrCjCIVDX/Ir61n+MDSBBPFHK
	 Dg4W9uly1CDjLhd+eT8d7iYIYhCtdfrX5gAQva53pod3XnihqNHKnYUUvuCNrd6yICw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="QQAe0/Tg";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="C/88HpUr";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 321B2606A327
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 09:31:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 321B2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQAe0/Tg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C/88HpUr
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p2HA854620
	for <linux-doc@vger.kernel.org>; Wed, 2 Dec 2026 09:31:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	H7Z1sHQXruMpsH8+2lYlyAhkxqIp8O6t8JlX1H2PMMg=; b=QQAe0/TgvNbZNRH7
	MStMkO0BBY1dHgMV7vAFHQC4jIiJDUW9o3OewKFKP0xHgsIOHVyHc2pZgIG/8HDK
	YfZLZ437iB3JznR6U7Nah2l06esY6GPwi/la8CwyT7frURBw/b3jiDZn8+fc1FXw
	SDfdo/ewuvQ6Aa8fCFSeyCECKWKcb5D49KcgDyb5vOzNTYZN2NC/OGszs41BXCph
	fhBfiicLY/Ivqp4z1oxL1f5QoV1iapNQH2RonSG10wklhmJpDhZAYsK6BhFMtbtW
	ffHREb3MbhMpgevYyQxI7LpIrO5Q8gsXpXmkJvVHvYLoTOWrqMcIjOxiBplfeqNk
	OeHI5Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4kyawg4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 09:31:42 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-943fffbc5dbso108058985a.0
        for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 01:31:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796203901; x=1796808701; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H7Z1sHQXruMpsH8+2lYlyAhkxqIp8O6t8JlX1H2PMMg=;
        b=C/88HpUryykhNI8fvugtiDIfdCSUvH9TVdoTOwouoi0MqzYdA2AbXunkoYcyk9iHIq
         xCckcX0ktNBRawCuYVCYSMzaUIkAEeGQkxuSMKdQi4DWAANXzncgwMukS7p9rUgHXKXs
         Eyvrf2CcqkeiWImsmkqfWHE0ci4dZWIoCLfhB4GRxMr18pCU4vn9blrpLZkL2pS6fZZu
         AZxRCdlyVV/s5LP+DZSGCMkQLWdJ6dH6YldW/tK4MFjQtVR2mZYNviiO75mShuRXU4ax
         irYKZxIq/ZOGlAzSIoP8LbeJEliEL/+dKVVM6mQ7atv+Hal+MHv7ym2tHdLg0VgLTziP
         7YoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796203901; x=1796808701;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H7Z1sHQXruMpsH8+2lYlyAhkxqIp8O6t8JlX1H2PMMg=;
        b=vKamtMXDoqo+tSjD46w1WfcqEf9Ovkdq47tOvPRfbpab0zVMNRZKk5p9gBRkyJ4PMP
         4H9DvOIMjgck0gtIfBra+LjzWX8RKNdjezVKEWUXIx3KKBHNe1+GFM+vN6ZPhsYTLG1L
         Ij9A0z0BwUGExgfaWBoVgLjwGEUMvW7iFwnqXMGuB/UEILvnguWpYohcr+cdY6FJuF7g
         +FFfXj+QshFq9YecP8RqnO+g5gpc+4JeC+RHR9wOiUQ7s385KDJyeleUHHYLO/o7wpuY
         V4Yt7OHka9Aojbfkwk2VMqWe2v1UGjApAY6GddFMCdp9J7DnVFA3Df/er1vbEmqhrfnx
         KRSw==
X-Forwarded-Encrypted: i=1; AL+hErEm5WWnAztdTBSs5F3Navt1jFqTOy9a8rBAQj4X1aL0K5gn7TVzw7fGUypfQJnYKzw7ka2NVzkyrF4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+mqtg7Wd/K3QZ81zJlLjxWbMF5gCG53TPUPr0H77DvHF3QUdtL
	706SlNryRuDJY5ld0St1pAtR6tCJwIkKKqx4Eeg7Piu8L5SA2lV9RWySbUarLFqzDo2WgKvkuZb
	0Rw9/MpGcwJBA5i7ANutpa975POdYgJyvYlDbw7ejNmdGgPizR7KgqGFCy9nWpjs=
X-Gm-Gg: AZFdTZdM9sFHJDs9dumBwGXyVlSCahjax8IOLUStqg2xdcSbkHNIAKcbDTHWguwq1aQ
	wC6opsls2zhxk4xCKuPPyBXLpoxs9GJKSf9PgYh9/JNDkokRd24lIsm+Yu9mhYgmwSqhdnxirDW
	ZljUbWbf3Sg2iZBhVed5OAMlLLSBEJV9eWKgr7sdndUNkGka2VzJFIm2gmA3uAa+mHvL/snIh/H
	RvpD0Q+MenWJiNvz8O7iv4voqbQY6aquCmwMTLQPjgmoICt5L9x8OviffreUlx9EIvjU1jOzg8c
	z+DUvbn/dEO/tQi1ZFHptjzs8dOgUCCanVxh7/iZ4zmAWWJjRGLKYmRSsm1lzLuMJ/2F6VmO9zu
	9raOMMwj/Jdns9CCWVP5LuUpAwwUtRtLZmacIuH4rHQfUfPpIu4cvkBrglL0lekXyEw8OMg==
X-Received: by 2002:a05:620a:8f0e:b0:949:95d6:4038 with SMTP id af79cd13be357-949bab34d21mr6234448785a.5.1796203901361;
        Wed, 02 Dec 2026 01:31:41 -0800 (PST)
X-Received: by 2002:a05:620a:8f0e:b0:949:95d6:4038 with SMTP id af79cd13be357-949bab34d21mr6234444585a.5.1796203900968;
        Wed, 02 Dec 2026 01:31:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm349959166b.26.2026.12.02.01.31.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:31:40 -0800 (PST)
Message-ID: <4d876f7c-7e66-48e6-ad72-8ad858070560@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:31:36 +0100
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
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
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
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201124753.196748-25-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0fe57e cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=7ERdoP64vwSu8KGZOMAA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNyBTYWx0ZWRfXz1kyKqKQaahK
 YFMgzztyGApb/kq/Um8mRT8Gr4Nsaln2mwbwg4OOEwOyJ+JE0wDvs9bR/fSkWELvQxxWKwHHtcW
 SU4QyiNIJz98RVpHfIYfMRTetAkUAoU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNyBTYWx0ZWRfX60jk3mlqSzO4
 xxrUte/8oStfLXXU0r2FYKQMdtQj217vYvz5z5pwj1pAkjfAqp6uE5TYx7EwvwqtbzHYZYQxc0U
 gpgx/lJINEvsSBAVadATv+nJFFWwdWWKLkT02kr5e0Dg7UIdmkBsoGp7tMHjWoBWLXyaBkDvHRV
 2GUUDZphwZ+qAl5ctjV5Is0KaVskn5QJ2W/wtLfoEZoV0dLVTFRn7bsjg+nogRSmbDpE255nujP
 oku1wCIgMCzSmmcExAcq01liSKyqJVQbTculEU+5212I18SZzWK//9Syhhv8qy2TftX6FoFxoAS
 SqK0bVxNEjgonRoMfSA4f0azjqQ6Ha1eMPedD3wuc+9Ck0bpSK6fDanqKBfykT2GqIluDhmVRsB
 +TtLbjOQJWejGeE2FExyxx2xlDzhlQPcz2HVLTqIxi12EuNKgrYSLpCvLm7IUNA/oR6uxngm+jS
 aHPrma+ezystoPH4cRg==
X-Proofpoint-ORIG-GUID: 7nl4sDmbNqZvLc-nPUTVYi6HI26ElGNI
X-Proofpoint-GUID: 7nl4sDmbNqZvLc-nPUTVYi6HI26ElGNI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020037

On 12/1/26 1:47 PM, Srinivas Kandagatla wrote:
> Add the V/I sense DAIs of the two WSA8845 speakers, the SoundWire VI
> ports and the WSA macro VI capture DAI to the WSA Playback link, for
> speaker protection. The speakers now expose two DAIs, so give them a
> '#sound-dai-cells' of 1 and address the playback DAI explicitly.
> 
> The VI sense master ports (10 and 11) are picked up from the VISENSE
> slot of the per-speaker qcom,port-mapping, which differs from the
> mahua-t14s Gen 7 layout (12/13).
> 
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> ---
>  .../qcom/x1e78100-lenovo-thinkpad-t14s.dtsi    | 18 +++++++++++++++---
>  1 file changed, 15 insertions(+), 3 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
> index 93c7e3a02041..c5fb20ef9f1c 100644
> --- a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
> +++ b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
> @@ -477,8 +477,20 @@ cpu {
>  				sound-dai = <&q6apmbedai WSA_CODEC_DMA_RX_0>;
>  			};
>  
> +			/*
> +			 * WSA SPKR playback-side codec DAIs plus the WSA
> +			 * speaker-protection VI capture-side DAIs. One MM1
> +			 * playback open brings up both chains via the
> +			 * machine driver's multi_direction_codecs flag;
> +			 * the SP<->SP_VI control link in the tplg handles
> +			 * the DSP-side pairing.
> +			 */

Other DTs didn't get this comment, so I think we could shed
it from here as well

Konrad
