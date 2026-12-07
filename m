Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643768;
	b=fv09ABiKTvHB58tm15ve9MjI+osz86pKBM60oxS7Bm50yYtZ0n7f9g53MIoTdsyDA461
	 GFyaIWrlZEdOCMOSUr4ZTLngeWvurT1h8ZYtW5WiY8IvfRpz6xkLuPJRHEGOsyuYZeT8s
	 9Vea0UGpERV5j1DqJVneYK1Att//7GMMt5iQiEA68CkTj/v+4Sy5gYxHmc5TAR1A/Ql7z
	 rtYtvvpl8El3t0baKcYAN7wnFfBo+1+XVO6hVjrlbJLv6visaML00AyTHEpacwlQ8CWj3
	 KNth/wP65MEuQtnlrcMBztI6mAM0qSWC+FRtHQ2HydAh8xmYKpCgEmy69jbZLT0KOuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643768;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=chKoR2XPf7AUW8qV4vqbKtaNwc6NHVyTIiv2M9l0V2g=;
	b=LHkZzQFk7iYx85xaNIH9vEbX2AeQEPa+NMHjanCNCRyAM9tAegLdbf6c3e14WrH2JVlK
	 KLVnp61eLPJcP3Crq3AudASAm1LJzUOMk4lZrqM7BwdiuN0268mnklJdaSne669DkVeDM
	 iKJJXsC05oQFeuoN7Tm/a+vqU1nPum35g2zuQOCRjNo3GYwvGzRv5wkyMqlJJYF9I19hG
	 iyUO4swHbH1JQ/KgiNx6xAgumgyCbDlexTGMZ4tr4F/fWBNs1e2faVwSjWxIfGefZlnvZ
	 GpbNydSX8+uwSkfPWijJgbQORLBaYfQm7RhYv2u+ls6ZAGlNDw8raXBUKF1CHrPf5uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XHZiqs3t;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="H2NySs/w";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D74C4606A330
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 11:42:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D74C4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XHZiqs3t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H2NySs/w
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AR7I6840441
	for <linux-doc@vger.kernel.org>; Mon, 7 Dec 2026 11:42:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	chKoR2XPf7AUW8qV4vqbKtaNwc6NHVyTIiv2M9l0V2g=; b=XHZiqs3tfyu3XpFe
	qDD97eaPvXHGBDI+5dlWbwN+fAEm1G/TZ5j7OCiq7i6c7aVHL2pdXzrWiTnetmGx
	3Z5V8jt0+Fgir1JkVItDnUWF5EPbmNVfZQOevcOp6bJGf11lXKC8VH28d9t1NUjy
	m3Zp32PQSdlnSVsu+lUTDnkzFhZn0lQtAOGKcxHJ8z3k6F0kfxQKgiweHL/EoKPi
	Tg//khwWfTrVBp6HuXtZv7338tldF1K6uunfKvJ8P/2wAUCN+6STJE8/5FdngNYr
	MK3JDh84insdBrPV4MwNEdeNtmm0NYqHnCI3HS+PBvdhlkGVNxbA0tFtWQWCYL5s
	ykKzhg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9hapa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 11:42:46 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-920fb8b9859so103062636d6.2
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 03:42:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796643763; x=1797248563; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=chKoR2XPf7AUW8qV4vqbKtaNwc6NHVyTIiv2M9l0V2g=;
        b=H2NySs/wfnidwR5ps/ORyYihZrinIZycOURQugDr5dJJcPIjW8BLQ6eLU3XnNJj6VV
         Co7PI65H3L6Hhvrxlwn2qBNZjHcJakIqdDfACLmXaMku6YAN1udga5qLyM1ZOWzkYjlk
         wR8vGNtzwe6OONuuMBBLtgjyv3MX2LJcBB0GssYTgxKlTcv0jXX2CtCskhKqlTU8oywE
         GUj/sMgedCq+fxe/k/BfTmNmaxD1YxdjAvYHwOlZIBVEu8PsGWN043AOWQSZOfFC37NY
         t/kx4b02oTy5a/j2tVpzpE6sriKcME9gsaaUCfYECsSjeH3pAO97ihSGDYTv55kkLM1f
         97bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643763; x=1797248563;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=chKoR2XPf7AUW8qV4vqbKtaNwc6NHVyTIiv2M9l0V2g=;
        b=ujCwPP0p7kb/2Zm2Q4rJjkkDx8mAnp4yKd+vJAhyFX1dbGb5xC1j2yq9jY/+DKUCrS
         /xMAj8/8Qq/XjanqYmHN7bgKG71quqUfI/lNBlCBIlCxQj995xHEP1sMmojuornzwYEf
         NkTC0hcVkqZPLu/E4aIagspFr95HH81jTMv5HBs5b5NTVG1dd2T0Zm5X5ryrgzsWygyU
         misUBV1lDkSiicYJBVhPptQ+dfwCE4hiDVWSMYbeJOsdB0NSEcdj0MU3TW/jl09uaW/B
         4g8+GXZ1iS6rmfoD5ixeU5KsjsZr+OpOfqHa00pm4LwwhKlJCnG8tQBX2m01AI1XghzQ
         d1Ew==
X-Forwarded-Encrypted: i=1; AL+hErEbARDqxJHUh5yF4ZlFG1AwxEI2Vumq1bit0RjXGf06SAEfBbkqMR9icGHV4BLy0PQOVescomoYgZw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+k6XoAmqNtN6LOpfjSEPAdodlas+xEwxFc2x2WgsqUaTlrAIgs
	zCub+MkVdKyggbWpPTTfmh0csd0hcvAKgG/038qZQCsPZpUdLiw/78hl7hE4J2gyJ+J50tOMn3+
	LIqEtgABY1RLSXHHBNDn6ac4JVcmGOEtO8lM/yZz44Km2ToM7ms7oLe1/7rYb+6w=
X-Gm-Gg: AZFdTZfO88yOjH99DyV+4c/Hy6qEO/jTKKg+i0x9LVaSsSHZDjJvKi9InHLrIWUirZS
	WRB4FMSoa/Wkx7XhbtmBH02/UxNsRs+sWgXhL0DSJGGOAFZaWWviGj5NWmFFeuGojqvkp9XNW8A
	1Pp9bD8NREGTVY7a1hh+fOuJCsPXEk1WC/lWAyZB4rth3+zw1KwiMv1K7uRjuKoNhabr4wW9yc8
	CI1B4VkBx4pRulP3cBOGZWh2UW2Jydsqty38w3miUCcXI09I70pOWMGR9L2wJHRLIKekR0NFW9a
	f6wUSEhMpdlQMzIpj+n0EZGdjKKYFdw1xcBoEqiSZ+LM4bu94dXL3Kmo1rt/RXHC0Gdmc9FUsOJ
	SbyrPraXxXrDF8axs1eXwGV/J0iBKs1+pqcPwxa+1Ty6rSGiziZq6wOAV9qBhjkdswK0jCiCP6Y
	j7EZ4RSAfXhBBqgCexHPNSbeasN1YyF+3r5ma8MlwWyBvCPhSEJ+mTInnQUaQ3aw==
X-Received: by 2002:a05:620a:2913:b0:93f:167e:d990 with SMTP id af79cd13be357-94a82dd7483mr1450831385a.50.1796643763204;
        Mon, 07 Dec 2026 03:42:43 -0800 (PST)
X-Received: by 2002:a05:620a:2913:b0:93f:167e:d990 with SMTP id af79cd13be357-94a82dd7483mr1450827785a.50.1796643762757;
        Mon, 07 Dec 2026 03:42:42 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17d428asm210535175e9.4.2026.12.07.03.42.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:42:41 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Shuah Khan <shuah@kernel.org>, Lin Tzu Yang <rongh7426@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bamvor Jian Zhang <bamv2005@gmail.com>,
        Jonathan Corbet <corbet@lwn.net>, linux-gpio@vger.kernel.org,
        linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: (subset) [PATCH 0/2] gpio: virtuser: add a selftest
Date: Mon,  7 Dec 2026 12:42:40 +0100
Message-ID: <179664375691.62285.11952195811077072957.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201142703.900902-1-rongh7426@gmail.com>
References: <20261201142703.900902-1-rongh7426@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfXwwrXp00RK0b0
 o5CJEhbK0FAWPpB2ulZJzgYC+d3igIATR2RN6EbZYfnjiqdus+EC1SBgIAoRqT0sNodlH2kj7Sl
 OoSGOGfikdwohaCey3a0q4UU/VG2QoL4dTa1tivWXDL2/+FyKn1sLp2q8t58p5YRxQ+wSo+Ud01
 dxdaCYqVByDUYeE2RWxl5eY9+m2WKG6bcitMX+fPDcvbtsvsAe6qzXIRh9INZSyzz0blFBF0WAs
 eCsLyWVZq1syQgSC7zvsYQ8Xly14DTlTTM+xiO+kwaVwZ4MPKd1vlICYY372IMWOf9xykXImJV4
 4wGtchhz2b943NHIUWLq8D8JjUWrSA33nRGsn5ugyJEabJNZXSmBD9xd9vTlD2d6DxSSXry87GA
 hhkO0VboUh6W37W7QQLgCmZyb2E8sjcbCTQ82pAhtBtoqAIF7joANhzSp+CtjjAs2SDIURq4Lj7
 dw+n27zxDLhTb4q+LoA==
X-Proofpoint-ORIG-GUID: UB68aRYAsuHHzNqHeXn2Wpz-b1LWEC5n
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfXx5J3w5HzBHcX
 nbGqVYb2nMtLwFpxgz+MFuX3KKPn5YoVw5nwS+y9RqqBkA+aNY4pgXZpm+K+14aiOztLI9dMdlm
 oh3ynnKmafGVL+Og474YOWpNfI64pm4=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b169bb6 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=SGp9OhRWwx7w_kg9oLgA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-GUID: UB68aRYAsuHHzNqHeXn2Wpz-b1LWEC5n
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070036


On Tue, 01 Dec 2026 22:27:01 +0800, Lin Tzu Yang wrote:
> gpio-virtuser has no selftest yet, while gpio-sim and gpio-aggregator
> do. Patch 2 adds one, driving the consumer against a gpio-sim chip.
> Writing it turned up a documentation mismatch, fixed in patch 1, and
> two driver bugs, fixed separately against gpio/for-current:
> 
> - "gpio: virtuser: fix one-byte overflow in lookup entry key show"
>   (20261201024151.872725-1-rongh7426@gmail.com, sent earlier today):
>   test 2.3 reads back a 4095-byte key. Without that fix the read
>   still returns the right bytes, but KASAN reports the overflow.
> - "gpio: virtuser: report the right dev_name before the device is
>   live" (sent just before this series): without it, test 1.1 fails
>   with "dev_name changed when the consumer was enabled".
> 
> [...]

Applied, thanks!

[1/2] Documentation: gpio: virtuser: list the accepted direction values
      https://git.kernel.org/brgl/c/0c19b9aaa1344cc79766d4cb97ce5688f191c087

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
