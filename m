Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203861;
	b=X8+KnsBQCLmRs1wi8Q6u0zPUh1AHx12wPLWfIT17xLISTYWpQbOFvHoxJloSHnUPN9UA
	 LSC8mt8hqmWObjQ00VjD8ftlW0r+hntxUtqSwd7JamgOug/ytaXz3YcyrXqsA/Dx3Sfvs
	 rf44RHX9DLpR2zzWCmX8kpRamJ9MDAHUZ11wo4ldiYM18V8FHtvWEnibYBoEIezz8Dsgi
	 cYvTmr8247N7Ked1jmlRBKBpeX2SiyTKkPCKLiWPSBXfJYCM2+W9yhePCVtziLDmftS21
	 lJzRUGtqQ8zVMneD6U/J4cGFT2YVUlumwy/5vEO9tpYC2OTVB9XNspmXhAj4ynxBIQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203861;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=828qCG1QZzyTy882M6RKTo4nunDd5/AsCkqgvlwK3F8=;
	b=Q/AFU8dTxCU0Q75ZURGcak+T726Bw1BSUqI1Wcd75Eua/V19zeNlbHctl6QT3wa9hzh+
	 DH2eOUqwEMUa7kDxVSRb79+9bvEnJ4twApBTn+PQjDgcDzvAzIVkQm4zPXDcPwZIkWgw7
	 ran02FT447YN1j1tgKAci8JiqgIdtk0K2ipLktW7vlIdaWIvBP3I8f+xx99sywsjeuSSf
	 zdnxcFdd9VIrICIFp9Mp36njjVnZ34ylZffFI4uPB0p9+lBiTVAVJt0gW/msz9gSxj8w5
	 /eXA72Fl6udmEknNTuuwLz0637t6B65LYEcYb0/GCes2hCkJ1vAOjJrYAkM1UC5DlCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K68jRlAS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H9oxvkKK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BA39606A31A
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 09:31:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BA39606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K68jRlAS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H9oxvkKK
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26ot0X267556
	for <linux-doc@vger.kernel.org>; Wed, 2 Dec 2026 09:30:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	828qCG1QZzyTy882M6RKTo4nunDd5/AsCkqgvlwK3F8=; b=K68jRlASPpMijqyJ
	rhA6RgB7UGyFCIGm15zhSaeCjnFGmLdJO3ed8phXWl7sQUuGMsXLu3T9N/xUt/SR
	5xm5bDNdiddQntOh8D0pmm07Kfd5TxeCuKksMP1oKKDtIA43KMMw9RpB66APrc/l
	77BVVo9xMQTIZou/l+mTKhx3+PEHKR8CL4Rba/bONPgjYB/Hkh4b++8UmVL7ZheI
	i7kW9rJMqBiHugyMUqo/3ouNI5kBwnFVl6yJ5M0N9dlPi8noBX2KOtOzG5+eIz4l
	0/H89hdbCdynarsOhm13nUuACGmcTKg9JUkHDrcZMn4RMUtLjcuIMXDMoPVrDb84
	LS5BPg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3ax389q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 09:30:59 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-943fffbc5dbso108050785a.0
        for <linux-doc@vger.kernel.org>; Wed, 02 Dec 2026 01:30:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796203859; x=1796808659; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=828qCG1QZzyTy882M6RKTo4nunDd5/AsCkqgvlwK3F8=;
        b=H9oxvkKKeSGHy2TJ4X0ZsbCgCZLpB6vXndPWoXrejH58kKXg+GF1bJSFgbNXQdZ1cW
         ozxaftFdaPUm/yT8ciZpl+LSybED1U0/CO55H94B1+QPKBGB8ylF6tMTQ7nwLiYjxuyJ
         Y6QRtFDT2Vdphtkmg8DJfqRwPNQ5KtI8qmlwDCnkhg4eR+H6ho6wzs9v80111ZTv3Xxa
         f3VcNAuDsG8SV7SpWhfJF9OO3o73SYMXrwrIHpe+MjZYsfJJ54w9MlVfQzYCZ6bJdCEA
         HYoIV/ZFqlbyS9Ep8rrk9/CXN7I4OEzzZNLuTXKywflLi5tDLXn3FMuxsEs0sGE8hN03
         4+7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796203859; x=1796808659;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=828qCG1QZzyTy882M6RKTo4nunDd5/AsCkqgvlwK3F8=;
        b=vBhts2GsQlERKkOs0mZrMHxmCLEu3aFjEas0FoZ6dvbHKT2GibO8h3dita5iv1X+KW
         m1OVLk3xe4Jm5wjsAjxYtAklvCmBRTcX7WxymJIBV5iZkDPj0nKv2/1hiMIIUePLCCGK
         6jgPWfJhVC93cT5xCs2OVOEl+P3XxnvPlN0885DVca3RUhPtUMUxIQE8+/PvSM7ZcrXE
         W6OpdyoZFb0cJ046dj/avyr6DcqRRq95BBYtfswYSsiKEGq0N+AOESn9NFuBjluAVEOO
         DjD0z35Ui7Kvr4So8dTgSqPIzAaiSg2YWZDIEgXIf/qmqcCdT9viO43KAo0WI5DezNKE
         pZ0g==
X-Forwarded-Encrypted: i=1; AL+hErHJLFFh/BkH/p+7Q0pQMB/pZDdvU1o2qDVy4z+z/Rpy1++JkUvwl3DKQrTJDpqWNVZg4uwOt72qf4A=@vger.kernel.org
X-Gm-Message-State: APuU4Z/mOaU3da/1HSe9GMemLkAG637AMXjNb81tVBWyFEpvgPS5CHt7
	3xJB7VI1wDCNP9OWgmzCqfoHDgkDNvPnM3Mc9cq7CuSSG765kCzY/oak9f3eH5HmCXE3o2A5XII
	qU10uDjWApfFSpZqFyxTxmt1xJFTjzdbHCLTjOq6pWGFWC1spop7TtbyP0rMI1Es=
X-Gm-Gg: AZFdTZfUPMfX8GiSLgQBFKNZNMGZQpGscZHpYXLgH9GdBlpiUug23lmWfm6sPR8s/PV
	ba6j312a8pF60JwNGZjIaL+6SByJfETdxYbDfCaerNoKU28Ww/cK4D9cWeABJoD5op1epAvdwLF
	pX0ULvwQ61L2WH/JX6mc/BVUF+6/StuxTGQ5Bv1bWiMm1Unywrw03/YVnfqnbQFzfrI93s3lbv7
	JOckmPyHBdbFcoG0JmZzlE/v1X6yksqejlf2NsIsEWSCw0bhHqOq5XCj6DC9P6sa/qKdpuXxBtB
	9nAahRHddvqB1GhJWm3gcn7iLOUlzl4LFDcqHhiR2bpOGOxq7/au7GATZe0g3XA12S0AxR46Jxt
	wYgdEubxeftc3pmsxwyKiDGA3EQsqDTxgAbuy2CPOzVqEzVUv7D+bbRy3/jw2OtG0i3u/qA==
X-Received: by 2002:a05:620a:a786:20b0:949:6e6a:e85c with SMTP id af79cd13be357-949ba997457mr7485696585a.4.1796203858687;
        Wed, 02 Dec 2026 01:30:58 -0800 (PST)
X-Received: by 2002:a05:620a:a786:20b0:949:6e6a:e85c with SMTP id af79cd13be357-949ba997457mr7485689585a.4.1796203857985;
        Wed, 02 Dec 2026 01:30:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8d0dbsm1336742566b.31.2026.12.02.01.30.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:30:57 -0800 (PST)
Message-ID: <6771c9ca-a0fa-4a90-94a2-5ddf7983f382@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:30:54 +0100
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
Subject: Re: [PATCH v4 22/24] arm64: dts: qcom: glymur-crd: add WSA speaker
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
        linux-kernel@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261201124753.196748-23-srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201124753.196748-23-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNyBTYWx0ZWRfX3c4fZ4vxdO+H
 RUiofFYKXpEgNUK19wPFFq3zLc2TheSV50LylAm+uTJZxq5XD4VRVOvIL2app/XD1ZP4Cd34r6J
 THquFKgwNFRfzM14xt06pdYHWANWxb0=
X-Authority-Analysis: v=2.4 cv=J5s/fwnS c=1 sm=1 tr=0 ts=6b0fe553 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=S_RkyD8Rk7zy_3mzJ0gA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: F4pZQNrTSFrA5OOroJVOOdT4xwolI485
X-Proofpoint-ORIG-GUID: F4pZQNrTSFrA5OOroJVOOdT4xwolI485
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNyBTYWx0ZWRfXxVFPxXqIzfAi
 Td9lUeGczIcGcesDR9UgZQ4lokbOznFWInZCeA5jGMsWM/+EPeYqC8AX1Dj90V2gK/x+vsCENbn
 blKe3Dz6rVJWhK5ZPtAwGxwMMLAWw7rZctU4QPRmwkF4Fn4xJfffqAoNusEWO/VZ2Ck0X5FpKPR
 HgKKpVlolkzDvN/obfEBZKKcWzylUReQp0kmIW5AbbDLwRtfzISq559EPF/J1Wz3vCzcFROsXli
 zHnDfpm7smwUTAWIkAVnjC/HlO72/+Xscyxg3pS7qJnYBUuODfrpRgD9mHNlW9lzH481hriKpCz
 JMDjKKRYFJZgCUG0vz5HUCy93re8PFC8brzQpf42rP60ZVSmwOIk9q+aRdt9lok7YiWqePYLn2g
 dk0R2uFcd+Whpyyfueaa6o4tZIK2wwzT7U7/uOez0i6dZvt6dJUf7T49EIAhlmf2v455SNPy5j+
 s+5UMxyMVXyK6XkHpnw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 spamscore=0 clxscore=1015 bulkscore=0
 malwarescore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020037

On 12/1/26 1:47 PM, Srinivas Kandagatla wrote:
> From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
> 
> Add the V/I sense DAIs of the four WSA8845 speakers, the SoundWire VI
> ports and the WSA macro VI capture DAIs to the WSA Playback link, for
> speaker protection. The speakers now expose two DAIs, so give them a
> '#sound-dai-cells' of 1 and address the playback DAI explicitly.
> 
> The playback-side WSA SPKR codec DAIs sit next to the speaker-
> protection VI capture-side DAIs on both WSA (left) and WSA2 (right)
> buses on the same WSA Playback link. One MM1 playback open brings up
> both chains via the machine driver's multi_direction_codecs flag; the
> SP<->SP_VI control link in the topology handles the DSP-side pairing.
> 
> Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 20 +++++++++++++-------
>  1 file changed, 13 insertions(+), 7 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> index 58158b51fe29..93bee2a97e54 100644
> --- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> +++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> @@ -257,10 +257,16 @@ cpu {
>  			};
>  
>  			codec {
> -				sound-dai = <&left_woofer>, <&left_tweeter>,
> +				sound-dai = <&left_woofer 0>, <&left_tweeter 0>,

I think we could use some bindings for this, perhaps 0=AUDIO_DATA
and 1=VI_FEEDBACK? (the names are very tentative)

Konrad
