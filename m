Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289709;
	b=CpcJoJ6d1SdG+I3kwVX8oxRbnMn/kviHVpA02mvYGQOhJsOHdKU5MenRxE1hLnMMUrwb
	 Fo2sdAb84lFQF9tnMZWxn33I+loQn1A3vp2yyBw7rNw+Xpsqdk7vFbJM25New47dXK9Ft
	 bItBEmd1siY5ar7zwk7KaVwu36KsET0uBxH1SIB1+U/4bSVQrGuv2OL/WDQsvtJDVz6LJ
	 ghQ+IzVztcboN5mq5hrKjrKDXudvHqpaqklcvB+YWBBzbq4w89qzrq3J+IJDRPycXiZzS
	 wX6E1hMrplMaI0+4C03m91ApByqaLSuUFe6fEyPtYp3/5zQeV4Ocb5c+jQQKOd75l0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289709;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LfMYZXKbZaxvQi2eDJJThuPgNxcH3N2dR0SRZObyz98=;
	b=fxFNrPMuTvbcKbm8EQIBqnrn3PJ8KqXzwmpHxMIZCgrkh1iRPJpcVD7VpTnPA+wsaNFU
	 iImIrqJDpHJKslT17LkOlS3tP+WpLBu/IaVdt+PLe/YC49waNd23s/RkiRVBdTlXLRGVs
	 57CMqQOUTUb9JXpOnzrh1cHay2fhvNQJuZOgJo1MiBc0cth1sKSAbpU6Njx6QM7DFpydk
	 nzoJ/PZgd4063PCpDRbZIkKEeUeYMRQRKNfOwXsOxgGWXrp//wRX3psR6ierKkQzb6pgx
	 8Ub1LKyeJ+U0f+WhAnpxeq8po7xf1yvYqRSz6REaU+zxSGS8Ugn7DLwprri1ZxMijIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HS9CzUl9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MU6wd0uB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FC70606A31F
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 23:08:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FC70606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HS9CzUl9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MU6wd0uB
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6PSw699125
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 23:08:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=LfMYZXKbZaxvQi2eDJJThuPg
	NxcH3N2dR0SRZObyz98=; b=HS9CzUl95XDEFpe1yx9TxQkiPqwna5gG7fSom5JG
	MukpPxW5MNat+WgqdJI+DJQYsZ/le+8zn8NCQHYWN1zJLTc7hYqC6W2NBQFr5Yuz
	EYLefy/44OVS3YRJ4ogzN6+Vd4PHnYPjpMFfwZrooX3lKKjw5It6HY34qnxSBUnm
	2gSp8Ats3U+/KngpKbWFaWZy0wcWb8ipJrgSgJkB6rk98xpawWRx3DA0LuWIT4uh
	NEH5Khf/SoeDQEZvrmgRbDIiYXegoq4GpDa8EAws2Uu1fxBg+Im9tGR4+EP5qwSL
	0fp8ygZNvSHYaFZurrLEpEIpsY11uxE0r+M27XhmRjn9Ng==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd9ba93-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 23:08:27 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a3b2cd6aaso199422eec.1
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 15:08:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797289707; x=1797894507; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LfMYZXKbZaxvQi2eDJJThuPgNxcH3N2dR0SRZObyz98=;
        b=MU6wd0uBue0aUpcjKEoxjvVeqzo46fzMBpaPxM60devOaJhE/gNSkAo//qmLZgCyM/
         Bi2vke3b2ICeXJLqYDrTy7InsKqmTXDk7Mr8py3Yj83+AEDauV8e1r44YPcFjqhCJKGJ
         pcx0flNAhC2uYpGpBO7Sws8Kr+gj3ElJBXG5Qrexz+3Wl2fA/e720BCUv90TrjoeCMc0
         B6g6mjZnI0iLA+FKFu9XzBr6CkYo7B+HjH5CZHJGMiF6CHtC1/fYmIWQ5Ae8FjHJRskm
         8RcoU2YOxPSZ4iixOh3hrF03qagdoWmBHx5AZKwL4DBw3NUs3jtkC+XUpN11MxiAF3ug
         LOJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289707; x=1797894507;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LfMYZXKbZaxvQi2eDJJThuPgNxcH3N2dR0SRZObyz98=;
        b=VXrM0X4xtv+SA+tI2vf8khqqv5RLORNIveTlDLJQe/VwTw8Hm5RgCC3M2X8oh1VOY4
         vCqz6KJBYf2A3NhPg0Xg+U9scafpnaPw2DqsT9kOkZkxdzcP0YaToIn/vJd12EjmlH/m
         +5Eg/rqzooM94x4B1qasXG7a/6D/gAjIyMJL8sA6uggFHoA9ZPqyRkqQQBmLIs6h9y6y
         X18aKq+HjsGLXEdG+qTRQkoQI20slY9YMtjBe9CkU2jDf8CLNY2TyoHRtgEcpQOeD6AX
         4x7kJAQf8lnKxmwuxXnHeyxdfuTaCWwFxgbusYRwh7EI9CISKdY9hTKxg4NTtcbE++LF
         l45g==
X-Forwarded-Encrypted: i=1; AL+hErHnv16XIJNpJvkRL7s15rXzwgJzEtLggHxTwqDsHbF0cYwqEPx1oqfHeTQ3gUapFui6MjsKIMk4fP4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHf06XWzotBLqPoUeCM6a0ku1UBXASonAUg1IhCJo/XYKuQkkVY
	a0mM0U6XWIghCR+RzHWIrfIA4eMmZ4mOMDRajs42tZQbEtnzHBAB/drsxdbdbik/V8mQDR/CGoG
	n9TrAvfuEf25QOskVvPBgPrHLKVHkMp19bYnPPXZw5iEWGAB09jTwQ1eVUpaIZFo=
X-Gm-Gg: AZFdTZeG+CahN3m5iAzZMCqY39cRhaurE17+lRXkd9HN/8unSB3C/IdsA1vhRPeWH8y
	Ng3QMnHb4ziFUS9WVC1ltGURovdwjP8lM2IzSzQ51aHHNTZmdhF0cYIBfIIV+oFiT4YQE8KLKoo
	Wr1M5+z2nJgaNBJvPhap3KWfJZh+jZ3OjnWvVWAEUaXyl+kxQMlQ/BY7YiMNiOzembbbH1llk0Y
	n1j6oPKfrIQ9+pVSE+cdQGKHUsHKtzib0lrSo+hLSgovCIKPAME8gsDaVTFLCMOnjZt0fg3Hfzi
	v93+iqHqaDOT5rhKL6KibKbiRxGfEa4RxVQO/7m1Ns99qOKTOX7y+5MCVckjWMp2aU5FuEgeiNG
	1ZRxclsb2LJAx7aaWSepF0k8RcBAD77GF0XGLIUuCMpX0IPDDiDe3qYO87eTEXcZ9vL5kP8t3Dj
	yjM3W0nNaZR4lZxXawXBOQYw==
X-Received: by 2002:a05:7300:8182:b0:387:49ca:50e5 with SMTP id 5a478bee46e88-38a40ad6d11mr289702eec.20.1797289707033;
        Mon, 14 Dec 2026 15:08:27 -0800 (PST)
X-Received: by 2002:a05:7300:8182:b0:387:49ca:50e5 with SMTP id 5a478bee46e88-38a40ad6d11mr289668eec.20.1797289706545;
        Mon, 14 Dec 2026 15:08:26 -0800 (PST)
Received: from hu-ashoraj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9fa2sm177009eec.9.2026.12.14.15.08.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:08:26 -0800 (PST)
Date: Mon, 14 Dec 2026 15:08:23 -0800
From: Ashok Raj <ashok.raj@oss.qualcomm.com>
To: Borislav Petkov <bp@alien8.de>
Cc: Shiju Jose <shijujose2008@gmail.com>, rafael@kernel.org,
        akpm@linux-foundation.org, rppt@kernel.org,
        dferguson@amperecomputing.com, linux-edac@vger.kernel.org,
        linux-acpi@vger.kernel.org, linux-mm@kvack.org,
        linux-doc@vger.kernel.org, tony.luck@intel.com, lenb@kernel.org,
        Yazen.Ghannam@amd.com, mchehab@kernel.org, jic23@kernel.org,
        linuxarm@huawei.com, rientjes@google.com, jiaqiyan@google.com,
        Jon.Grimm@amd.com, dave.hansen@linux.intel.com,
        naoya.horiguchi@nec.com, james.morse@arm.com, jthoughton@google.com,
        somasundaram.a@hpe.com, erdemaktas@google.com, pgonda@google.com,
        duenwen@google.com, gthelen@google.com, wschwartz@amperecomputing.com,
        wbs@os.amperecomputing.com, nifan.cxl@gmail.com, tanxiaofei@huawei.com,
        prime.zeng@hisilicon.com, roberto.sassu@huawei.com,
        kangkang.shen@futurewei.com, wanghuiqiang@huawei.com,
        Ashok Raj <ashok.raj@oss.qualcomm.com>
Subject: Re: [PATCH v23 2/2] ras: mem: Add ACPI RAS2 memory driver
Message-ID: <ayB259sZuh1Jpho8@hu-ashoraj-lv.qualcomm.com>
References: <20260726212812.89266-1-shijujose2008@gmail.com>
 <20260726212812.89266-3-shijujose2008@gmail.com>
 <20261203063345.GBaxENSUIBMDf1JfvL@fat_crate.local>
 <CAG4KcRLnr1ULtpoP+1SiEBZYfj71aMxjbGdM9+24f3ZNtufPjg@mail.gmail.com>
 <20261204220446.GBaxM4_pbBnrQGJM5N@fat_crate.local>
 <20261214190721.GBayA-aZFdxZeTvuRi@fat_crate.local>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214190721.GBayA-aZFdxZeTvuRi@fat_crate.local>
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b2076eb cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=uuYq4WzTRrhTXX7AyMUA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: iz9higyNMkqgIHUsdeag-sRXiSHGg6gR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA5MiBTYWx0ZWRfXyPBaCPjpeTeQ
 HctcDqrSdPz9q68M+VF90ZloBScjN1A8w6L4dFleRY4ke1plUvUv2Smb3kKD52ujU41zWd4D2fh
 +rvgmtxTpMuT8cqIDBxfKe0PF1tgD14uKLQAxUMY44YWZDXteQQPRhO0oKmZB5ADkz85dTqGxPR
 yacllFXyONH2CcAEpSduObhvhLFZwKgun8LOwpPRzxC8Xs+prl06uAuGyrIISXlcpW1KELalV5f
 PX1OClDZCObwRHvTK4aHxkSthalWPbj0IjcUZqBsmdbIrOcWCTK3tlu11KcPKS/fDDWRbEWu1kd
 wzMtMV/Zlgck09/nX6doC39fHHc8pZcxjqsuN8+GeI2aNzTyPlak/LCJDAGiRBz6lTqOlniukcG
 80b4gReUzyBfKb8UOxHEvCSrPm/O8+Vp9SlJ+LBfC+proZ+DtnnBNmbj3LYngp50ZAZmCq7bbKg
 EkQjga2ImRLh9pbuW7w==
X-Proofpoint-ORIG-GUID: iz9higyNMkqgIHUsdeag-sRXiSHGg6gR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA5MiBTYWx0ZWRfX+FbRQAHJ7pdR
 RduZT7pdXhw3FiDhvIkS6a2AF9egY5oYrX2uorHNiv5X9NDhPnei81fA7nAiQfXQj/v2XlZn1qK
 AzEI4KtFwOzE3F5YoFCWyNZEK9VQzj0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140092

On Mon, Dec 14, 2026 at 11:07:21AM -0800, Borislav Petkov wrote:
> On Fri, Dec 04, 2026 at 02:04:46PM -0800, Borislav Petkov wrote:
> > Sounds overengineered and not really necessary. Lemme take a stab at
> > simplifying it.
> 
> Ok, first question:
> 
> both background and demand scrubbing are initiated from userspace, AFAICT,
> either manually or with tools writing into the respective sysfs nodes.
> 
> So, how about I rip out that scrubbing monitor thread and all that silly logic
> around it and let userspace handle that? Userspace can poll the sysfs nodes,
> it will know when demand scrubbing is done and when that is the case, it can
> restart background scrubbing. The kernel driver is simply executing commands
> and reports status - nothing else.
> 
> Any arguments against that but for keeping the ugly logic in the kernel?

Thanks Boris!

I think it makes sense to simplify as you propose, if something pops up
we can address them later once we have cleaner code. 


-- 
/ashok.raj
ashok.raj@oss.qualcomm.com
Qualcomm Inc
