Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989937;
	b=FGrssoKevxL9aeDiLtDp+iuCco1OKar4BNafYdm9OliLYgn2TecnrIjrux9VHgaBfeUc
	 cTdDNtvOwDFnWNhC1jPOic5O38NpKukr9cHe2Z8DV35ooPNZw2JbnEVB/VtFh9m8WS9jy
	 B/+DWgRwNVVbfFe9dWqMmX+LJ1HnAEURftQytG996B9MTHxEbCeefD4sYnAQlPadGD1Ul
	 yWwMZ86uYAOvnzZkcbEcI3frWBAr2DTYPkzCD6+lsDF3IG7GYuSuzA5xL5nSr71xkK2xP
	 P8Llcmqdr0dT63Cct+8ehSWuqKSq8Bi+OY5YmtewcBS1pDy8T9f5GdjHjL8HrJdrvgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989937;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=85e0WOyI7iCyhfeHGpsNyWl7v908EnoSIQiP971CJhE=;
	b=AX/Bw50cGoIn7sdwnuZNLDTGwhC4Y77hN6O00HKr43GEOlpe+lV8TA/GuzAQYo+c++O/
	 8TI/5Rj6rXSM5VsUq3z+ji3IuEDaw3qXBiwOc64CnsiYg4LzAoYXcmZ2xj+iPhfX8uLnm
	 8mRBEKRA4C6fCA1IBdmzFQDUq6xRvDnJMrOy0pt+5/orijmImOXf0RYPYBT2Ay/e/f5rD
	 NdbiNzw60/xS/qX5HNPxteo/4gFcr8OFfLZaOlasjFMD+RrrDJnAsn4NYhie0RTaeTwID
	 84wORKw0bboulA1OLmMfMzMCGP84ClNPd484j01OrSVT5GG5MxhCNxEYD8FqwRpoImg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lb9vOPRT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YUsEadOk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF9B6606A31A
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 11:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF9B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lb9vOPRT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YUsEadOk
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p3hH130684
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 11:52:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	85e0WOyI7iCyhfeHGpsNyWl7v908EnoSIQiP971CJhE=; b=lb9vOPRTCFjNJG6w
	yBj4xEYHpiPyOHfVf352dPjF+Y+KqlP8F4DjBZzjMLxsZBF6FnyPQt/OwY+YD4Sv
	QuLXM9ezJKBvJ8/+ab3GlY4NLAjytCWOjGXrnpAIh4lmT60Ue+bV7+XpnnacwZMr
	pD8XnpFDuyElRYOfiSz+z1SzZgU0meBbPvZ+qXhtmbtKYSrfECO6OUC8gYNRkfFV
	SF1mW3bkfSNKoR9hqm2+MAor6XJ7gZIZ/plpqAmdcgdfjNijN27pPDzUbzFmNiwH
	QxD9qfjXB/Ucy/bjFxFybFNxgMHELn/Hc4QDXSdKI+T/05k10e1OpvQeh1TLUqU/
	24E+Aw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8h4ua-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 11:52:10 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53635fe2335so1866181cf.3
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 03:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796989930; x=1797594730; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=85e0WOyI7iCyhfeHGpsNyWl7v908EnoSIQiP971CJhE=;
        b=YUsEadOk55C5s4p2m7f082r/v1ISRRAK/5tu03McsksxDRNXfDllhaMjM6y6dNYN+x
         uQrGT4vfkJoVAAgChOJMpPp8wn+8NRSadS7zFmJ8Eg+2kwo41p+HxdE9epU2Wc4nI9Vr
         tIVsN+mBN1eNOvWWTLzqibWcqV1avgJBKC96KCgUkgyG6q4F3BsaaYRItFSnlYnjcGdy
         GHVjgzQWxudsD20+b+WPTSj6ZVBTQme2BstkGx7LUrvRWJD4YmEjYu4GcQwRWBAsTw9O
         H9RpyIivnR1QYwDKBFhKg/599g/foQeU8gd/Vw/9PWuKZv3lDGGgDY0QptyVGFX4WxcK
         vccg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989930; x=1797594730;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=85e0WOyI7iCyhfeHGpsNyWl7v908EnoSIQiP971CJhE=;
        b=ylWBxctj91AHhDhJ0N7itiENOZAcUdAPlHd9z1laUlKTBA5g3O230VF0SBjjLK4ZtC
         wMVxsswdMiGS9pbRHvvl8fIHH+0MC7/ZFsvmQA1ofJKdNw2f/j6M+D/AV/V4kgl0Sxdc
         aLDYT5Dv6tQODwEew99LBghM8h1HMi09ZuIlu2UC2p5zbY5P85gB+Nw22Z0TYYAnaDer
         aCn72XDLSsUbJ24o4BnBe2olu/1AEL95cfHQFJs5Kz6q8jqJ3X4nF0oKKRgOPHIwE0Tz
         zoH6uzhfpHJkKKPNUz+2vPS7PrKiuWzYAq3zRv6lZ+efOIGW0weSH0RHgeKz/BT6mY7H
         Wg6g==
X-Forwarded-Encrypted: i=1; AL+hErH4G9JbZZ1C0ERUdo87MSGRISF9Aw6yIwYc4OsVpcbLpAlB9U+CljxUw51J2ip/oeDHq2U71b/cOK4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9jLMh5BlFgNA99JlRw/u2Q3dUTqJSB7j+ckPpTau5rn8w3iduS
	/g4jyFYwLG3QGzUSgpMuOjjQ8ZOO0stF7LRFopt15Vd+0GzM3xwT9vJ6b9ukNVPx7J1rAqcoC2u
	JZTOxxH8+QEprE4708E5zOTIQHFEq4aFPie0xtUHWv19zP8V/IvovV9nDm0MbHX0=
X-Gm-Gg: AZFdTZcOdmxQkaeQGukEzG8iUbXHhocAxwx0KJmyeRw2dJ/4H3itsVu18m8Ld6H63eH
	vNNFdvFTC4s6zBOE1FjotHUNF0DX2FCPLUqOKsq4JjtRzXef3BVrlxER2GqjAjeWwCmjreruwHs
	s0UlLOqQon/+4SGiuBOK2x0cK6bW79YsdCQJ9T5BJq7M1BKGdfzztn0fQasnt6LwKPoETKnZLF/
	QtZthJwMR8bLiHBpmu+Lkm0XKYDd1dlTNhvlWyYMbu6qZRa3XvYcT/Jv1n8vpUg0owtkf1U8p0h
	MZghia+7fl9rShedBtalA26U4ByScLUpjJUbuKAFR8+B2cGJaIFC0wzJbcPG2Bu1gBkehkyZzvw
	cGjgT/BZ+l4No8Op7zpJ/cqjPfNjiM51Rmg7S5KSdoNpeB34vrOfs43ZMjNIcbcOQPWxLkwc=
X-Received: by 2002:a05:622a:94c:20b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e99144fe9mr38329241cf.5.1796989929837;
        Fri, 11 Dec 2026 03:52:09 -0800 (PST)
X-Received: by 2002:a05:622a:94c:20b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e99144fe9mr38328971cf.5.1796989929341;
        Fri, 11 Dec 2026 03:52:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d098560bsm72353566b.43.2026.12.11.03.52.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:52:08 -0800 (PST)
Message-ID: <2dd48696-ad11-43a1-a873-5d06707c97ad@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:52:05 +0100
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
Subject: Re: [PATCH v4 2/4] leds: rgb: leds-qcom-lpg: Fix LED color balancing
 in HW pattern mode
To: Fenglin Wu <fenglin.wu@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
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
 <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-2-0c26c69df009@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-2-0c26c69df009@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfXxTw+lY8xbplX
 qiP7cQlBc5RNp4w5uTtWgy76gr4Tq7wkDeaDt1BZ5P50ob1Fa7wrFjB8/OgnJBbpcooyZnxOITf
 BXLfFmm/o2R4OICYlacmJ2YOwcbcmp+afGTLGRY0EZn/A1WLGu/0TYKI6OTBDm5EMb2enPcUmyg
 2NBYSiEARun08GqjvVESvg2GbZIymTRjUTacAV0lxNkX+7QVi3u9StcUS9TgyMV8h3pJBr/Ulf9
 thrqIbA8sWUdF5rDTLpCGn8egeccfCYunLz5DrO4UebU4G8t3RVYAnoh0OCmzp4NLyPcoM5HlwH
 OxKQCWagdIvsAeiNqzKuJILAJI30u1XC/Glq0nyPbLRs20ateFzXq6423d1uTApJ2S1A/IpT9b4
 tKStd2N9ZGavbbDoIdd+ClSrUC6wsUUbda3t+xNdfLD1Pyd/BqlMQYAMUOfKPJ4g0R6sW+ZDeB/
 CVMKdUo54zCxWNRzS0Q==
X-Proofpoint-ORIG-GUID: 8u3XHxM2YwzLPav7Ylh_rw2_u9tC7uV9
X-Proofpoint-GUID: 8u3XHxM2YwzLPav7Ylh_rw2_u9tC7uV9
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1be3ea cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=TquoZpFQlUlflV0ayeAA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX34cSS3gzyeAW
 nrHhhjDtGc8WCe85SghUYvFYLiCQK3LIMS6tAMW6FenNmnDU7oRnOyVwaLYNoOExMdelVYjqM/I
 ZhrjW7wpt3zIZ2KfgDNHkfczkt7zLoA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110047

On 12/11/26 7:34 AM, Fenglin Wu wrote:
> The multicolor hardware-pattern path has two related issues.
> 
> First, lpg_pattern_set() programs one unscaled LUT and assigns it to
> every LPG channel. RGB and multicolor LEDs therefore replay identical
> brightness values regardless of multi_intensity, making the output
> white-balanced rather than preserving the requested color.
> 
> Fix this by normalizing the requested pattern once, scaling its
> brightness values for each enabled sub-LED, and allocating and
> programming a separate LUT range for every active LPG channel. Stop the
> channels before replacing or releasing their LUTs, and roll back all
> per-channel allocations if an update fails.

Sashiko points out some lifetime issues

Konrad
