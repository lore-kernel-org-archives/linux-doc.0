Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415887;
	b=JmNZ3+vXfYK5sl2+4igwXEG1O3VrW3Izze/z1oDBEghIVM4HPRd0buGMJsjO0n/P0C2L
	 Y07/d9+MSWKRt4QU5hCv6MB58lj/JilFdWoSIzBqMyL+QpQYwmExmcA6oNGZe/GeGF80j
	 q3Jq7wgi0ZiA876G/a+66eM8jlIERLa0qXW3Fst/wOSEw+GUNuwa3RZFJ9kEDmU9+VDBm
	 w/iiewilPglh9+LS68gPQp9ETVkP58H235gXydaR1ZCDJIUFtgHXg6Q2OThc+JULSDGMC
	 UqRMinFeGfBoF+aWRSV6br/BMtsgJNUBhg69+bLTu2Hx3F2InI/HXouDB01GGZBnUyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415887;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2/5bdymiMnpkjA8wqqkcp5blC0SF8ONiEUL4885NFA4=;
	b=0MdrLkz2j/87gP1a9zugOA6TsWXFR37S0DjcpqgVd8ee7FGcqFtDnimTRCv0C1+C28l8
	 uMWKL8SVTLmNicxJHr3X45dNalMEiO8A/ekGX/bRIzsLbifcnKq182WyDmAAhhdcNbzAg
	 tB4jDxKUJh5fvAoHJoF7w+Vy1p0YdHf0ncoG6a5eYkf68XCo/qfunzB4uemfIW+CH/J+x
	 rIRAANaUpf1CicxKvMHbUM8lWowFVYQD6d18STkBoHjRmoGsXd6l8xCrFRcdS6C9yWaTp
	 4twO3B4DHNB7xw/xXTg2fRtL3GMVSgDWi6ZdV9/Wjv5uXhYVV180v4pkI/8PKFXXx2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k8oQ6UVw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="f/KY/MVE";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C86BF606A32E
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 10:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C86BF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k8oQ6UVw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f/KY/MVE
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BKek3034813
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 10:11:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2/5bdymiMnpkjA8wqqkcp5blC0SF8ONiEUL4885NFA4=; b=k8oQ6UVw9S+eCZSs
	zXANI/WkDUItDJY968Vy99Zi2OOojC840pAnRHYMawCKAlJUvXPoLlTUC4s8zZcL
	YtdDipnO7CaQvntK83K0zZh6CS45La68aOs+IB5N0fXxnjANZfOiq2T9CxNUM+Ho
	TspyhEJAkVsrUOmdP5cFtf779QXfafhkbSGlnbDYok/M1jr4pi9bWKvg25XQCA/A
	rB7BirbcKvy6HaMd46hdGMSaYIgSDrYxaykwhN2tKQ5yRL1rqaI9oxKSZPUOlv4I
	QiqfAhPugEmgoaDKQeVLvFlqJ6CxwAmnlWxKw/q/Eq2Y/FWNM0mMUk3Q++1WYwZW
	qcDoBg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7tb2u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 10:11:25 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e7c8ba388so2372781cf.0
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 02:11:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797415885; x=1798020685; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2/5bdymiMnpkjA8wqqkcp5blC0SF8ONiEUL4885NFA4=;
        b=f/KY/MVEEQfMVgVYZh/5wTOOqvEUWYRRee4NQtWANvaYOtxsEBzcY/FDktZMN87aPS
         +1zK8CTjysT/dFOWYtmo/FMx9il8FTLrp/hnAQqrgT0PnaTu4n7JVSXgR5sj6NX0R7xj
         nS42KnvZ5g2RPmdAS5Fiyw++kNPwlWOIcjhgp4yx9wc1CNG8i1s8rFdzJdUXs78KYdJE
         UFkU01EVAqZ6ptpSU9gTg5mYI9/IhjImd30Igy/IafYrYATjp6kzBkkU+YL6VQMpzoKk
         4xXvWlb42O/h50ePWQGng1leEY3pPogJn0Ij/N5DFGZ8w6ucVStlh+ogwAlKW/uxSuDK
         HMMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415885; x=1798020685;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2/5bdymiMnpkjA8wqqkcp5blC0SF8ONiEUL4885NFA4=;
        b=R47pxAewWP64C58z3QG3KVIvV3Dxce90yLeyGh0fyTvbbouZ8a+uqsuPvtTaew9qO/
         YBkS8V8XTXLMShQC/c95g/etHmTI/+m41TLF5Yq6A0MhXMz08FA4fNYeaaEWCHe0LQ+U
         wAvdx3H/cV+NqoJDZgKqF3XyxRviaAMQl5CS5nFE+ZaHB8yYrc3Zo+ZvM2CPH3O6Sv7g
         uAx5Rs3CD9j9D6qw0li6UaSi0mucesk2pbPDI/ltfk+fNN3qPOGZMb7UiHNCidtrtP01
         nh6KKCa9bRONnt7nZVZ9p5xqWcxlDSXzo1K8obxbq7m8j30l0CmDE+7wWT9JlwnlQNao
         aN8g==
X-Forwarded-Encrypted: i=1; AL+hErFIL34Vt7bZi/4FozjKQvBmpxw7NkgA6265m85IworFn8giTsR0AE/JeRcrqL6yQ9O5eqTCE2pibuQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYlSJ88kSnaqD37pwqOKSoyDAUuK6CvfygdQFcK5rg4vEbXSQM
	c2elAp+96VqFw50QB2qJ+mTO7mYYL2cKWJr51wt2PDbo+1qM+KtKsMTAISXMiI4tVgHTLZbB3mT
	VYp3hTS0G2cSlZewF9NbjZbwKT+AQxiblLyxsyUdJFXSFT3Zzip0WP7RLeFUwrno=
X-Gm-Gg: AZFdTZeMhfU1GztNnZrcAV+bvZyHboS0maz9lJM+XUpxhcAsLFQO9x+RUVXUWo6w5Xc
	BNq9Izpu65BrAGB9PpntOcmdDSCI4er5ejzGmDAIgB0dgv7ghJ+Ye/k6jW8IdeVVPBf6aRXkxVN
	qrR0ZMBMPXXYzAvvIbFbLqlFT2/6fXLED95T3zYP8siLSq20H8jDlhkC+Lqg24uc0J2QKqQBlqN
	dcv1pCtDxondouj+nrrwClKxMmrs5qAEO2uHeMeuMzeiMo5mc+2QdNWl6Gdkv1QV2wIh5jCmY5R
	3Fi0mjHtBC9T7FMws8vcYKiTpXcZf8MTe91iAKi9sOZbIqeWbJHePby/ioxMPOtfzRerKsMpSyA
	oLvPWbD1lMKXUyvU9lL/LWYvOy4TI0hQxe/xqCatNPtED0XwlpVTLt81EXO6P0wlSO8i+2TJN/6
	APKH6Lgw==
X-Received: by 2002:a05:622a:8b17:b0:55c:c4:1f20 with SMTP id d75a77b69052e-5603ddde5f6mr38769771cf.4.1797415885097;
        Wed, 16 Dec 2026 02:11:25 -0800 (PST)
X-Received: by 2002:a05:622a:8b17:b0:55c:c4:1f20 with SMTP id d75a77b69052e-5603ddde5f6mr38769231cf.4.1797415884529;
        Wed, 16 Dec 2026 02:11:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef6cbfsm63867166b.80.2026.12.16.02.11.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:11:23 -0800 (PST)
Message-ID: <2ce79e46-62e0-473a-bc04-726d6c2a59a4@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:11:19 +0100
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
 <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261216080323.19893-24-srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216080323.19893-24-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfXzrlxvnvECOFj
 wCnbNVPbDYuIRZ/uRLxv4aWksH+9UfLf1cmVgt+2ZRaGc9LL9wMHwV+/hstEIQ4n+YZtmsE+0gN
 lkI0ETPmSa8mL5b5jXYlTlLYIGT/3W7MZK21WT4kV0VeCTTCnf5A0nI8DSzPSah5EGcN+elCq4D
 z/Af2qJd2cwusW0v7d2TqmXS9f+VsprJh+MCr2/puftlQXkbkd4if1wLyWYE5+qyKaARTDMkw2q
 xArSB6oGaxRP89weo4hrApGEoJQnJ+sWyQkGVD5P3+9Wbt+CVXheP4Gx0mKHYDYD8LkP4RJEUYq
 H4fD3evjM8HN0z9EIF9xuROy3G1jUPV+xDkyl+GyzFXsDJDrzW2Zx/tzAsiVWqGZ21Uh2CN5okw
 qb7SZkqxMKlOyYkWxzd78E+rg/NB+zCrS7I+uMDfAIn9zGh22TIAoh4MTL+zYqJESaKwNV/0AR+
 /a/iVcEeFKTwVuQlfCQ==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b2263cd cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=S_RkyD8Rk7zy_3mzJ0gA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX7SY/R1VS5Zh/
 koF2KEwbVCLe6zYGLEuUDGl52rJv4PSPG/lTNHbQRc1tdDXf3BK0MOyMxQk6T8OYYxJXib5BUNb
 KsrZiiHtGBsrqEjWF16ls095QIV7/dw=
X-Proofpoint-ORIG-GUID: afI_LRT6-6khNdKersklAlZG4wFrBqOT
X-Proofpoint-GUID: afI_LRT6-6khNdKersklAlZG4wFrBqOT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160040

On 12/16/26 9:03 AM, Srinivas Kandagatla wrote:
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

Sashiko has 2 concerns for each DT patch

https://sashiko.dev/#/message/20261216080323.19893-24-srinivas.kandagatla%40oss.qualcomm.com

Konrad
