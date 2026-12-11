Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989863;
	b=Ic++1PtSKl3NOo2/Uva0U5IOjZldWs87nK6zEQh+sjq2XxBdwtwDjlO86x2PVwwoYUct
	 hAlDklNX0ycly7JRNN2BUIYhIy1166lJ9DxkVIaWmQhkbmlDmgh9LFYxTYllkoW43alNN
	 XL+HHglphOeh0IsSoS7zrNFREMFnM87fZP2Yf01oNHi2nZel9OzxbX9ZLWk5jyrfqj4Bu
	 oL6KCZSeN6b1LDRDNYncG1oWfY3ZKSjZM+s/wB+xuG0FvptLCcZtowPcmpHAb45wynfmf
	 /+yzMXFkuoZnUfsfWqcewH99ftL0psRuOsj5yruvoRKzTk1Fzak8+rZa6LHYuNpGv+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989863;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5Y9cT1UquawuybBi155I1rDeKIAU+xRekS0NqmGP+rk=;
	b=k0LvmVk4lRTpOQj6SOdh21MvyEoEa714EhshRkrb6Lqe0NbK6XtfjO7ySxoey74IN6d2
	 c6uSaVQe/NCur6/sfIJYskWhS3efE8WY5tBd2qnwa1lDt8iYwTPEqoBKW1mP60Vhq5RZo
	 SGOIScAwx2jjndXJbtB+r7JgLXUMivlj8V8pwgIUOBe5A3CR99FQUUbAaiTexrL+A9goF
	 rTUNtBgviF/w7TpYo/E2tgKQnbBlDRteYyu+f5HJ4/jjpRbEPSz8qeC412ciEmt1boVIZ
	 fVjqHkAa8RUXtu2ZfEfQlvjM4ZXval4Lps2sj4TTT2nxNV2Llmsr3oNc6koqLk4TFFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aFD2eXZQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CSXay+p1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC4BA606A329
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 11:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC4BA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aFD2eXZQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CSXay+p1
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pZY52956647
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 11:51:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5Y9cT1UquawuybBi155I1rDeKIAU+xRekS0NqmGP+rk=; b=aFD2eXZQmd2dqmot
	9uFnQYOcFCkWdTijGmTRA0yrQB7o1fDrpi2q6WGTGRgrVQFuJ4XuqDUD7DTriP3D
	LpPNADUvw136L3EGfm2StVuDi/qMNpv7Iylbwec347hqNabDU2Ms3C1Js7oHLmxH
	CEpiKfm+3SGGwkTR54CZIZiba5hwooUAHFEnoGsuGiQTc5fIbYzHdz/qEoKLYfa8
	zboN/H5gc/CRe4NY251aVFreMn2VFo3EekZnWj02OOoco3zFXtV0rRtGXHqThIcj
	6O4bTyuFlREvbTxZkV/5U1hVm6p5MuB6Vj/G9fXjISaWR2tO7qKsHoGubgB280m3
	y3HDbQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw2ug9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 11:51:01 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d2d54356fso2430811cf.1
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 03:51:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796989861; x=1797594661; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Y9cT1UquawuybBi155I1rDeKIAU+xRekS0NqmGP+rk=;
        b=CSXay+p1bMm4dBt8ErhEuIWFLAcqIVSXd+zZ/9ul3ZV6odEiYGIks/vyBfC2oMgeE8
         KoTmyXcMt0MuoVbXViP4ed5wPBsYQyVSM5lgnhp3nsii0k3G9Sq3w5A3yExScq9/nGbV
         cJQMMmyxOLs3z67OOH6cXu1rMu12PmCIhT/+ImH7WGcgZoPV+sHkuEEqcYmtBw0o+45I
         k4ztFItHv7bs5QFKev+HQzIAMD2XI4PvxVirgvTln6FFhf1LDYGC2poHyEiAB7MMyWVn
         RQl7qfXtGwsanZcQ5MsuOaFwIUtTOzMNgvB3a9r0/q9xn1Rn4teJEfjvp+FAEgDqeI7+
         JGkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989861; x=1797594661;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Y9cT1UquawuybBi155I1rDeKIAU+xRekS0NqmGP+rk=;
        b=1yKuDXFo2cpyo9Kh4ylBXmVmf8DUv3y0z1XlVV0PzGfhkQvpYxciPlSmC3kVPKtnYw
         xfE6m/Zg/qxN/C23wmIj9QQL2aTpoC7lfDVf5E2ZNvo92r348Xqs8pcTIU47m0x43pJi
         m5rskU/FLU8kjr1bU3rZem/1NQhf8MItpToV/pa7kKRQwQ/w8U7lxxSAVoNKn27FupBp
         Y7RTX+Ncb6HMgjxe7gMGy35ZF21x8mjtXzJZTrjLiTVXUTJWXwb7cHBVIO9TXNGXPbvD
         GM/JF5Tj8gMKzkOu+86qkVNA+2p28mnbekr2ZZ1UPqCTHL5GvPti8+qDTg/MlieTCBWQ
         YAGA==
X-Forwarded-Encrypted: i=1; AL+hErHGgj0wiGfQC/XqIcYpU2qaSzvm1sMDN3Ey4gRzCYoRL+xLdnuiCpYC8pd3CT23i2VclZnEHon3OJ4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BbTYAgvcZ2FXTGPwtGTNGql0xkzbxEDZlGSpvpMqoyQ6iF87A
	IU+05gfM1vwp21QiOK7W5dLTDR95cAJLWZsRxDXXH52yTWvNj8hCzCILFghXRqSFkUDCW1eNX5j
	7zA8EFzJcAWNljByI++ybfJeuoQV0jmesGb97ihcyKrGAeXfvJD7pb4XAn1wuHAI=
X-Gm-Gg: AZFdTZdRERH4ioZUU/GnAx6jdRviQiyQ6fr4R9d8InLc4Oefq+95dGjXSo7HkgkJNva
	/IE6FyGbBYnTlvPmdJQtV/iK3fg8ui0GPL4/V/TIA3kEGc6cqgVBdXWuc8/+pFatgORJcnSqL8J
	skRM5C8LBWAZRLC+Ew57IdbRqnCdHWMddqiUy8TVhsixNu11/e5w8P98Wvm1B11WHo0LQOLpgLf
	RgjzFyqFBBDLfDn9WS39SHmOBLZ21jT3nK5vSyIqLVz/sweJtDWaicgpGpeVY5Hftm/DVVZ7T9n
	KjaoRkabEkoEsDwwB2YCMKeqG/0XOqhnk121nAAnv7cQKtSrB2Fep6z9+wbbsoSrhc0vlZO2Vq7
	q5NzKIB8g+PU2SHlGvCQvRrXkNF8TJspiW6qplpdYMU//qs/uEbIEXo12MSCbCQB3GnMHNZM=
X-Received: by 2002:a05:620a:44cd:b0:949:a1be:c22a with SMTP id af79cd13be357-94aef31e3b8mr164522285a.3.1796989860708;
        Fri, 11 Dec 2026 03:51:00 -0800 (PST)
X-Received: by 2002:a05:620a:44cd:b0:949:a1be:c22a with SMTP id af79cd13be357-94aef31e3b8mr164516485a.3.1796989860198;
        Fri, 11 Dec 2026 03:51:00 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0656a80sm72073566b.8.2026.12.11.03.50.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:50:59 -0800 (PST)
Message-ID: <0bf45919-d96f-4142-aac5-d202f69ebc71@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:50:55 +0100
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
Subject: Re: [PATCH v4 1/4] leds: rgb: leds-qcom-lpg: Fix single-entry LUT
 leak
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
 <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-1-0c26c69df009@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-1-0c26c69df009@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX8DtFohQeDZz5
 LNfmsYAc47eNn0jK7JYjcVJHVwnpMcDh2QrL3iEzRfeWe3QQ+uJ0rYFgg5VkmxXoJB7b3mMSwA4
 oedJQ8ND7WNH/a30hSosBe8yWJr7OLLdmXdS1F10lty2Clqjj7HRSrs8T0K5DHu6kL7Ze0GAV53
 PmJPVm88K/kjWgtOCLyLTnjBwp/W+bsN78gHyZUlxhqsgvYbqvU+qut/bC4VN7IM2RdeT5l5Jxb
 Ujp/bWy3U9xoJiw8hIutmVzPyWPaOsz6JTPtL18eFXssPdSyTE4jigU67FpeuzLFvYeSd/Moe+U
 24YNH3PXjaa5TohBjzQLVzTNJbB9n877zzWSKZ+/uYBggSjk6jM0q99tiF4sEgB59caGKVH2YKF
 IgtcVULpmFInNFfX0/+rjo9gm6Xm/bnG/uENDpd+RiQwsweeXS65XlGmiSRGq/WAFWbu6txGu/p
 YqU7+BauBZsBCJiPQOw==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1be3a5 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=TNBR2Ax_Vb6X5Hj9ytUA:9 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: p1XMYibB0im3XG2Jp49ZphZMItEYe99W
X-Proofpoint-GUID: p1XMYibB0im3XG2Jp49ZphZMItEYe99W
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX2a4/Q1q1nrur
 MkBWmQTy/wuuCjtUweWNczO/cf0+fs9+WNmMUDKlZK+3zIak/vr6PyGtI5FhVRMfkwxmN5hBwMw
 tVn+R/HTVi3V8ol+YApFSF/E3qARu+s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110047

On 12/11/26 7:34 AM, Fenglin Wu wrote:
> A 2-step palindrome pattern is compressed by the "ping pong" detection
> to a single LUT entry, so the high and low indices of its allocation
> are identical. lpg_lut_free() treats identical indices as an
> unallocated range and skips clearing the bitmap, so the LUT entry is
> leaked. A single-entry LUT range is also something the hardware must
> not be programmed with, which is why patterns of length 1 are
> rejected up front.
> 
> Avoid ping-pong compression for 2-step patterns, so a LUT allocation
> never ends up as a single entry.
> 
> Fixes: 24e2d05d1b689 ("leds: Add driver for Qualcomm LPG")
> Closes: https://lore.kernel.org/linux-leds/7e474cdf-fcb2-468d-844d-f8afb5976d16@oss.qualcomm.com/
> Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
