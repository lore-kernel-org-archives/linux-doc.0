Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989993;
	b=q3bSxmOu2BrHoZzHDTptJq4QaGxDfGt5pMBLSc5v3N8KumuGGup//b5ru1pbW6FvCUcJ
	 QzJNnbG94RAnqlLo1yDmAM5F31tiZngXGirzCuYKrh7xBmJtXWaXLUwcrzWL+8rJHJjan
	 1jVbSLkh1bNTq8Kd3IqchU3W36l43idwg2CDtVFRquONc63qgK6HnhFyG6ngpR8/FiUbR
	 rOCnuF8hU+Wd72jVDpK6Xt42UvlSaNSjZTedjrf1WW+muZDQFfPiN7bdhwC41fUbEoPka
	 NMhXVFd2W6c6KMIcaYh7MgNDY0XjDDpCt8aLYcmB2tKbmkwlBTkeu8Xyfew+qLnu4lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989993;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rJUULSJ3SOcYWAuy5zMCZF2pCytRLI3mKhet4r/B0pA=;
	b=hj4U+x8tBFr8gWoqiEV34/CrYGUDSTSHV+X7AY4HaKmohU2R/mcGFkcuUY9iBpV8A71P
	 VCbWzk0jKInzq4dK1GvMyAksDPev3WV8/I18Kctp0bZgByYnnBo/gmlc5062ww8n+/fUJ
	 oL1h6jpBnj5wMLCoG7KRPbUu+XBqA2jJP36NkZ0jni1RNQCum5d5IQtPmXkn9uSW05zAS
	 Rvx1pqc94qxqOiGrM56dzcvHeFH8wBIACzpNqlmtPxdnLpbJ0ehKkLI7wLLMi/qQUR9RC
	 bLc8VpvrXzg+MqLAIY/oIdWit2q+Xxu/8CumUUsTbqkMrOsX2rFtOUumumduJxF8rIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ispdp4Gk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZEGWejNw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D14E606A31A
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 11:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D14E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ispdp4Gk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZEGWejNw
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pRLB3882603
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 11:53:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rJUULSJ3SOcYWAuy5zMCZF2pCytRLI3mKhet4r/B0pA=; b=ispdp4GkcjU+VBJ1
	GeO+VKa6YTpgd0+4NO2ztVabbKOLAZmMwV/dH8cqydEB6yMj5Ip7SicD7zNEYL37
	cfx44egn5kR1MLf6WZ+pbr1ahrwHgvjTZst9hvhi3rlSPrvN91u3UR1KHZB6snoB
	W8kLc5VHrvmbTRxi9h9CLOsEwdXlf/XoGcYJJme4Sq9U7CDo+7Ehe59Fww9oBHbJ
	7pLJDONN7cCBvWQq+VttBA+jEUCGDtI98FB7xE65TUpNT41U43zuB+oPjL4EgZCC
	mneM98wF9qJkqoM/d6QU+EXzl3jACpYFbytOqHs2EVEW1A45fzL04a4Q6aGduadc
	LtM8yw==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv15yv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 11:53:11 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-92110774491so687936d6.0
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 03:53:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796989991; x=1797594791; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rJUULSJ3SOcYWAuy5zMCZF2pCytRLI3mKhet4r/B0pA=;
        b=ZEGWejNwNp9LieGPi+ISBpnPtps2DdVmNCy7Q1THzmzhmFVdpc+HLoFp4msRbAvNoO
         lJ570pBiq/qZEA7WHDaSUtTMki6NWsTUok6n2RnAEjlksadtdAdaZJqgTNU9k6N/lgy/
         1KA210Sb4wx4iCsWIlexsoLlaSRlnQ0cKk1ons6wcYjO/N7tfp6yccShfIDHGP+zwz1u
         Kn9h4/TULxAPX0pcZ/AtV+/r52peDo//rYyw1lt6O4XqGcTlWLc8sLzVhfDWl+3uis81
         Uy45ERn9p+Flyj7tbjExuXdNpb31julLB5DulCsf0VbYD7L6c+CIQ23aaJ1/AGtI7RCn
         l78w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989991; x=1797594791;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJUULSJ3SOcYWAuy5zMCZF2pCytRLI3mKhet4r/B0pA=;
        b=NHSg3DtpA5JDjxUL4RUwwCTqP2NXnZUzBZP/Q6wjj3xTBbiecMzoGlNXA82C5T4deB
         WeQodw9ZL0vxEp4DXEG0SoBkEQjagQGAVHRudJ995HvKmX4WPBErlfpuFU5yiAlWLoX5
         1SROOoFqN3GfJKs45R77QgWxTd2nQnAPe/WpSBOyC7XLG3RG18PwJp0X2Lrct6GsP66T
         Bu2mHFrdTxveapvY76va5nfkgtg4LGlE7BuwaoYYDz2QEUcYv3w62VeHy3SPrtEulsCh
         +9GeDvwFccZAqSbh2mntPNzsBI98Gq+UnVvVQNe2l8IAEmK3GIlKDIwftIUY6lkQoZdA
         qbCA==
X-Forwarded-Encrypted: i=1; AL+hErEqasoKvTlO4fY8CjU3OB8wfqCdfIsmYjKnz36i1P6dpD2FQPDKOO7YdqylDdbTM+uTUqznamcDbM8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUzvDjSTHP4+yRrgM81jKlPY+wdkKyxwAyyZ2RdkPtLoDojVPZ
	yXBA2vY61Nd9tcjswGOVnkCPJTGWhGoRThGwZsfXpVYLVB9+6lmr12S4sbNcyf2AroGLiEIftaC
	S1XEfNkDot3g2qovKiwhw0t9o/+kYe40QQhhsk3RZ6KtCyd8pG76aGq7/7aT/pRM=
X-Gm-Gg: AZFdTZdb6v21C74C9DKs00vuEPiXPHQwW6QAycPqXOEHW+t3zAbxR/cTman2sShmFWy
	IxdcT/WQ1kMf0cWmiVwCwV7i5vOvkCjG0xNJ4r0hkyLXg4Jia2KimLo1ERJMC2XOYNerdrWzFm0
	XbQzXq7FKmdlECsq41sZCUgPVFpr/aEu32RWDPCL8u2dlq+buyHkM9TEgPQKWwaMiGWXRaIr2Hr
	wOVl1vVfpRXYtRjaxAr90nJJi2uWZ5asTjeVhseFH4Jjf51U0zQCN5pL935Zgjgk24KQw72IbFv
	XrCNGzGJzL3lUhOFvv37RQRVs93kxX0lVEdJav+q8dJcm9+OnLdTFpFgU5sIPcejWd1ALdNKpDa
	9BRvYr+Bb7OQQgHfpaHd8ACH1v4dimq38JPzvU/0/ZAORXmediAvDM+T1ImudVL4FL9b3w/M=
X-Received: by 2002:a05:6214:c8f:b0:921:de0b:11b1 with SMTP id 6a1803df08f44-923e447ff5bmr46170436d6.0.1796989990645;
        Fri, 11 Dec 2026 03:53:10 -0800 (PST)
X-Received: by 2002:a05:6214:c8f:b0:921:de0b:11b1 with SMTP id 6a1803df08f44-923e447ff5bmr46169826d6.0.1796989989929;
        Fri, 11 Dec 2026 03:53:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aafa55sm76157566b.58.2026.12.11.03.53.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:53:09 -0800 (PST)
Message-ID: <5bac2bef-d412-49d7-9d41-1b81b465630b@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:53:06 +0100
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
Subject: Re: [PATCH v4 3/4] leds: rgb: leds-qcom-lpg: Add mutex lock in
 lpg_pwm_get_state()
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
 <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-3-0c26c69df009@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-3-0c26c69df009@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 1KZwnmfVKQ8t9O9CozIb1maszUM2_1MM
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1be428 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=sxZLbOfgB03FKy39VwoA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX7+sZxHyr1qKP
 RKfZWeHE8McAD9k6ObsNTdnhnmMbi87d6EnY9JtewNiEdlCe+ACVuBzn3l7jFnLIVZUe6FGsxdA
 C1/fAaYBmcnGHUhbu7BCBj7NXgz+NjVV9341P/4+SUAJL7ojE9kwcxL6nob8SBg76Qg73ixx1QP
 M5FNTJyLsU2Fme17AzNWye5N9xa4GNq8UcHg9YffVViMYRIxR6a1Gma3BDYhyLWx2ig8VZmuDBs
 PlUUfxiqvQGLqX9jEivLXRYcPfIL1FMzWdjV/gvsXjRiZ4fX03D0dUUxiWvzeC6K68ByfEjP2Q5
 NJqdBuYSomxBFpmG2FnDhOPRGy3RrNvzMobt0aZv9lFUe2MhkvGd3tV9AqjXvDB4h5qhPppSBbP
 12KxV2/KdsretGPTiVMSSab5AdMHCBMEzlReJuYtPE4TPupdJQmUR83o5rDSsHfx8Dso2wTKghf
 wA1m4//QcimbUElTsRw==
X-Proofpoint-ORIG-GUID: 1KZwnmfVKQ8t9O9CozIb1maszUM2_1MM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX2lrfINM3eeIs
 xGDDcMrPtZsB2pV7OFND3irDwsd+Rx1+vGS9m9AetZmR1Nx3ooODqhELL93tQpoD+7VCDkAbVnA
 v/DBVrZ644SclvanANEj25EGMQDi0iU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110047

On 12/11/26 7:34 AM, Fenglin Wu wrote:
> Guard mutex lock at the top of lpg_pwm_get_state(), to make the
> register read atomic against the register write in LED callbacks.
> 
> Fixes: 24e2d05d1b68 ("leds: Add driver for Qualcomm LPG")
> Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
