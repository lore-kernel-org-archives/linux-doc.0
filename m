Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515257;
	b=ozSoooJyHTnq88shCSHxsh6Lqx1ni0GZEqG+vXNGadmjB1Yi+gcqM3ymEgD42Lyb6n8e
	 c5K+dnKoA+tBG5XgH74i7nfqbBZboYtr/1EA9IOJLTxQcikgByC5Su4ANuUo6lLjtMLx1
	 n8+XhIWFD0Rq6wAc7t2dJIPnz/gv0IiuS6xWwtVdUlhsjuGk/uknW9bZ8MudXa5VH6KQE
	 UTPI01eEWmIlQtcFnkfCmA2qdzr5lBS3/cVMngWYsaTszAf2MPspsfftZ5M9JTNmkR3a1
	 U7s3f0Kl6UHg1L0IMeRLDney2SMWnFobXHez1M/76AlRdwQsnqvG9xTwez2mxx4pvqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515257;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4xsH23yFjyZAK09ntKr3kRtGInPKeiqfzfO7NWmQYbs=;
	b=1mW6wgQISgRMUg1hhVc2QbGTsAPNmJoE4uJd7Kebm2pqQc6kjNhRB7e9je0lPJi6MPmS
	 F+hxYdrfyRYeeu5QUKVJdltnj7pUGIo1D/FOJMV00BNz2qINF/uKwhxGpFzVoJ2HZP1aZ
	 sfjC9llT1rVhR8X2TQvgk91jjm2rsSgEa26E/Nza5ZOvvaMcYfEwJ159FWcY4O2hbd5Gz
	 DfbDOFNVWsYCy+xvDy5AcASqSoK6xVArGPMTbrckuKVS857dNzclKY2VEas3B32rR6Fz3
	 rDKtEQXdraj/6AoeL4qC6kE4mYGozCNX+XPk47bhadhqSi5PASgieA3b8Wmpneg7JSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jC2wZSmO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hdNFIcnn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C20606A32D
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 13:47:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7C20606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jC2wZSmO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hdNFIcnn
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQUBI392362
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 13:47:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4xsH23yFjyZAK09ntKr3kRtGInPKeiqfzfO7NWmQYbs=; b=jC2wZSmOLPB8Uqy6
	9EqF+4jRVh20F9ma1zx4QYds5kFHUhEAZGEPmq9uy918MTweXr2TTrHTzmx4OS0B
	HQW/K/EsSI5IVK9p5fGLzjyTj2gFwZY+zS1+eSLv/J+cvB4CQUJ8J3K2xK37fCtr
	D9gkZQBTWABPrKtBby9xU8z0wpyeHHFpFMujEnR9Xd+k1vlz3tPMcQh3KdRcDtFN
	iX7zaabxAx3kyeLhWizEKRmDxsavi0wLA5bmjnmTWl4xC1+455L/4UBWXFB+A3Tx
	fHVUPkj6SiijVO8KLY6hfuKpFb6gUhhlkUYxn0fAnjdSwNm0FuI4fkNrHmsVl4fh
	n0Rhog==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunrqfy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 13:47:36 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0717e54b0so6972455ad.0
        for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 05:47:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797515255; x=1798120055; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4xsH23yFjyZAK09ntKr3kRtGInPKeiqfzfO7NWmQYbs=;
        b=hdNFIcnnimKiWlBmdZXg7wOdbMTqGDM19aRCcd4zEZU17p6VetNIPH89hsyaxQTqQl
         022elamqvWGo1o+e6+lx2RK7vBjZ0YvHII7/rtlsonnumpZ1QVBAfQhxWZV2TXJKcvHF
         J3FyBYx23RAAyewp+tUfKkzBUs66lp13SGpOQUCtvzk48G11fTaynCTfl/vBfN5faJgz
         l+c/mzpxG7Vax0QBxqz45Xy+Up691awzANRLRSfGxxdu0dVwa9vGtbb1+7hmOt+Fuey/
         RgWuA2WDkyyziKnc+U0umHpwzD/7bL2ZkzH0q4+GZx8cLIq4ldv1rd0S7TiFVv3xVvpZ
         ICeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515255; x=1798120055;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4xsH23yFjyZAK09ntKr3kRtGInPKeiqfzfO7NWmQYbs=;
        b=OwkFWtnbw1gciCSmsUEe8iK6wy8cbT87BCjI7w/PCw9zTOOU62tEOosvc480xp61Md
         ZFt8DSojk++UP2ARFG/yMAKl+XzAdL52x7wiNl92+cgOaPFQRe3R85vUVhHolsl7FQqv
         H1uSlaJiIrEyAQ0fSHFMBjxlfycZlI2gN8zvij007WeTp+d1RIgkn2VquBLg2Z28Zu6n
         NmkWmktFAopcOqnWw/QXcmqGLqGnUy7pUmbrc6aZPMgMfhvAAxOb85GMUPgffOZ2qfYO
         bwf7fQqdWAwotVB1J008gCu7WqmJRcOBx2U2c/grDMDeW3FhCNiR2anYe08cBEyDdwq5
         AcMA==
X-Forwarded-Encrypted: i=1; AL+hErF92kfyvlJel9Tuo5DqLOAyKwszBLwwAc8TSwhHvpqUAwRQ5+d6BZHOx7ytx9DkxNA5Sdk7qs9bFik=@vger.kernel.org
X-Gm-Message-State: AB4q+uExeJLS0pQ09a0T0LhxD1wqR7Tv4pgIqg+mYO5YtsSRyPSC/C3U
	atO/71tWDBA0776EqElZHmUEaDgyg+kyhgoWw+5p0xfp3X7eDza25QRPHCfeZ40Bvr3AxvsXJ+v
	egTNE6iKxdmdOCe9VTPQvxT6E35v7lpyLforzzBK60RRukBYyH8Q+SDOYvZxhNxE=
X-Gm-Gg: AZFdTZffFKU7lcO1Zmqs9m/CyerYIZsz7fzcEJ3WR4XqrnHDZFty8cYVVIEy5HamTzI
	35+NIn/l1sNeQJhxR8kYOkUYpuPEGq9SIDCmXC33tKKZLYItZhuMC1bO/Cq2NRnUCifbCNFr7+S
	kUF7YXv6yJJMnQ8ZOc7N4YdG69fXLtcIB1wJsGRdTQ54vx+3l04fBX5E3UBdkVMxwxk4uen50GR
	FIJiw4QOjRH3RnDY5+Bd3OaeKOCgpqXHjJFvLr/NS74IrOSIDlLovWwuBAqOoG2J1PovriOEaJI
	LLPYdT1OU25aDKXkD3Wi0svauf9sEClP3351aK5bzzhKL2gO1shrJznZBJb90hwUqZBuAjZm7Vt
	rvIjFG6znTo3Iqz3+gcTwP8uAs47wCyMdofWKr+36Vjx6gI6d6lCL2SBwdEMEsLXsaWvLDB0JSC
	vxpVqtribu+qpE
X-Received: by 2002:a17:902:f687:b0:2ed:1ef3:9ec with SMTP id d9443c01a7336-2f548eb9538mr17621005ad.14.1797515255365;
        Thu, 17 Dec 2026 05:47:35 -0800 (PST)
X-Received: by 2002:a17:902:f687:b0:2ed:1ef3:9ec with SMTP id d9443c01a7336-2f548eb9538mr17620745ad.14.1797515254844;
        Thu, 17 Dec 2026 05:47:34 -0800 (PST)
Received: from [192.168.71.28] ([114.86.41.194])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc6895sm75258565ad.64.2026.12.17.05.47.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:47:34 -0800 (PST)
Message-ID: <65d768ea-6bbe-485c-a90a-6a6700770c11@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 21:47:27 +0800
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
Subject: Re: [PATCH v4 4/4] leds: rgb: leds-qcom-lpg: Add PWM frequency mode
 support
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Anjelique Melendez <quic_amelende@quicinc.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Pavel Machek <pavel@ucw.cz>, linux-leds@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org,
        linux-doc@vger.kernel.org
References: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com>
 <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-4-0c26c69df009@oss.qualcomm.com>
 <416a4b5b-a2ea-4354-b34f-d48a4d31c4a5@oss.qualcomm.com>
Content-Language: en-US
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
In-Reply-To: <416a4b5b-a2ea-4354-b34f-d48a4d31c4a5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX5Go8LyGvW45f
 DjmwIuZA1GNmqxRRPQv1EsjJQe8GXKKrTEKFjFLdVNXmrO/UH8DFFWZVFhpUZtPVmbXFORy/t2z
 E2g32RSgei0ens/ic2s7BBJrW92e/aA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX99X0RVku5QFQ
 uaZxCbqE4s7vrYZL81BKBSpShfdfMEvszpSpFdzclt2LpQRO2YPY8sXDEeBfFQ/Kuo+u8L9WRKt
 hfPjJwW8TNG38OUWSUMn9W8Pj0UlwM6tZbOrQrxn6Cm4Ss6N06RMjP8NMkfkRtwjEK6cuknpPBR
 b50SkQupppAYnWu7cNeL7xbgT9Avhfc83jEFlUGyoTpl3jG7hM96aOkCDg+5HY4V2Ru+A2sya3g
 WjfsPi80PWMdJFZMSaHFJo+4yp50yi7fEfsqWQYLRVWKoxlkcjyzvfMKCQ65QZoJiJ55dW4XRbU
 L2oUOTqjFu9tTAxzIShtYL377NXY79sbgGE3qJpcMJ8+Ymebvzx9LTgRGomeJewJTVNxNqjE1kU
 xZ46LUDwtsCTHl0SNgfDZfF1X87RcMZinVtpseNvlnqe5jNRdpbstI3LF1ESYXxH+uxQHPUVZPY
 lgJi/mSSlm/eNrMlfrw==
X-Proofpoint-GUID: dt29LlYv6-ZOSqy-wRra83dxuSxsPfpj
X-Proofpoint-ORIG-GUID: dt29LlYv6-ZOSqy-wRra83dxuSxsPfpj
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b23e7f8 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=14Z+uvjUFvAVHm3tEJatig==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=i9ofsdO374xpHJJDMUAA:9 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054



On 12/11/2026 7:53 PM, Konrad Dybcio wrote:
> On 12/11/26 7:34 AM, Fenglin Wu wrote:
>> Certain PWM channels on a PMIC (e.g. PM8350C PWM4) support a Frequency
>> Mode (FM) that can generate waveforms with more frequency points than
>> the standard LPG PWM mode. The trade-off is that the duty cycle can
>> only be fixed at 50%. Add the FM support and try to use it when the
>> PWM channel is requested to set a duty cycle to exactly 50%.
> 
> Sashiko warns about issues that CONFIG_PWM_DEBUG may surface
> 
> Konrad

Thanks for the review and mentioning the Sashiko warnings.

I will drop this PWM frequency mode (FM) patch from this series, as I
don't have a good approach to fix these concerns.

So selecting FM by comparing its timing accuracy against the standard
PWM mode has some negative effects which couldn't be addressed.

1. The period is no longer a monotonic function of the requested duty
cycle. Lowering the duty cycle below half of the FM period at a fixed
period might fall back to the standard mode which has a shorter period.
And the output duty ratio maybe not monotonic either.

2. Any request with a duty cycle at or above half of the FM period, up
to 100%, would be rounded to 50% when FM offers a longer period than the
standard mode, so a "fully on" request may produce only 50%.

3. Switching between FM and the standard mode would disable the output,
and caused the signal glitches.

I will drop this patch and merge the other LED fixes. I will revisit
this and see if there is a better approach, maybe only selecting to use
FM according to a devicetree setting when it is used for a fixed 50%
duty cycle and frequency-controlled consumers, which is the original use
case when the Frequency-Mode being designed in the HW.

Thanks
Fenglin


