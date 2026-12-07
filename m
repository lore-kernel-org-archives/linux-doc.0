Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643744;
	b=0TibfHGNtS8Uzlwa+dKdPp2bY0omyy9IE/jBlPInjHCe3y9ChNfzs4sD8jrA5lmRtcH5
	 D9aJmPjh0jrpstVNR/PqREqKMTtuvr6/19yjsT90b3qbEdxqdDsTiX5bfzaONz6pRmk35
	 SDHokmKP4/+y5pQTpuKRCljsf6zBFyxhF99RKUCMNllEzcQLRN2GIfBpsgo5I3JyO6GAF
	 3tRdFaR8//RAhgLwT7gp+GuDXDUVvu1T0odoy+kj77xP7aVVIkwKBo/hydIta0byvhEjT
	 ZA1JmaA4hAPCYyN+1gWoOy86iimbW2XxZNY3/rTKFrcCAJiTjz2tFYY01vkkT+Bwppg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643744;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BD9VPCSxPzLpjzY+T56TSed1m6V4LvYvKBuwViDDT+w=;
	b=kIC49fMzYSpmhbc5gOax27VN6d94jlLpOOJEhUj6cD/WHdP4MgKuMfF3zsR9Fo5O5DMl
	 VNlBIoblcyZXZ2oAjwQyiRhr/oT3BLB/0HgYvafbMjY1sSfb6gUcy1kK0mifwk9sDNCZA
	 Bh9Ue8O3W4ouf+3qJCs2JNwmoiP/50B5ovmSOQGjo8A2fZvlmY9P0GDYPZzum6U2k3cda
	 5z/ZSZ2ONzjobjoayOQxE5iFSYzm3MGN1FDd0pNtezoWeI7rFsp17LivrJ3MB9LBk8pmw
	 84Y0rXDEiCQuFbA7lh0THctrFiXKOutV5xIRNz+TCn9myu9+cPqh8hVMekT8rmexLjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ixQQi/C+";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kwfWGhH6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 205C6606A334
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 11:42:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 205C6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ixQQi/C+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kwfWGhH6
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7APqvx1527210
	for <linux-doc@vger.kernel.org>; Mon, 7 Dec 2026 11:42:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BD9VPCSxPzLpjzY+T56TSed1m6V4LvYvKBuwViDDT+w=; b=ixQQi/C+iWfEVb/S
	56eaA9cAIvB7htFjoedkwApF8ectWgJjuoFNLclcUtYW8XH15kD9WKKbyJ3aiwHr
	Fdzho4F4Z+5VGCbRid/SbxXWOtyfIv5x+N9QbdfDF3Uu0grsoxhwomC1OB4LEAjr
	PKXoTQomwe7UPJUhyAwiItDXi6yL4IJ2bwLJXkgsEwHXLnq020nToEWBcwU29w1a
	cT7tItbxCe+jHkbZn9q2Jezd2pFrXtec54S4W/eCiMhW3ZklzXVDRCcbMRl2T7Vm
	a9QkjBV5IqugE0lkxAZqhg1ydo0tdHEAg/njIo6Ou/TGrNZacMC1WeY4jw9mDdSk
	Z0wUAg==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsgadd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 11:42:23 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-990c957f129so4143612241.1
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 03:42:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796643742; x=1797248542; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BD9VPCSxPzLpjzY+T56TSed1m6V4LvYvKBuwViDDT+w=;
        b=kwfWGhH6xDPBXQnv1hQd8TsE6mrsXoCUSP03C4llKn/Nda1u2dZRMIQL8RJSr79/6W
         /IlM3lTvlkYks4aPNLLz1FVJkvYrlGRGqj3hzZwWcd5fTWYyv1RX1FLPofLRP6OuOA7k
         ghU89z7IJdvoFszVF6XbEskND4OdZ/O62f+5WGoYolyJ9BLR9Q4iMEHLpS/hdDxlKg+3
         ZG4Wr3gMwVMMMyLocWbSJrypCO3mVBjZe2V42YnmPqgVdKGwkDvRrDY71k2FvWtBA9x5
         +YH4SHBPIwW9+XANTJieK6D9i2Lj14RrnJCAGxWZLB7iS3uv6M5H3G1/cAAawDR8RawF
         QwXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643742; x=1797248542;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BD9VPCSxPzLpjzY+T56TSed1m6V4LvYvKBuwViDDT+w=;
        b=tP0s21vX46eEP4aR99WS/W0Y6MomEwQTAyooO91U3xW+AIe3vHMY7LvRWzRbG/8C8t
         vZWssR4C9afnfQhJrNOLnba7a0DuMdaUvlmHKJ6pRipl6QFsb7RTSRHK7/mWyyQmMdu3
         /3UehUmaF8weGOK8qrt4pWRQc1PDYC1n5YF3akWLMsjO4Aj1C7bZNCYC6tLJosscNnqL
         MRh3VILfyR5K9ITH45wQtfB70sefX3laE1wpr7o8cfB3+7rIYE/m/c3PKOmdnMY++d4R
         Gsq04zHk9F/yHHlLTBbGYfiBBONOKM0Em+wqqpU5esIBRhgpCja7LWYvg2Zg84peGSoY
         HTJw==
X-Forwarded-Encrypted: i=1; AL+hErFA2gPRvu/Qg2XnPv5guRluWBWOSBdJpaNDpBbiwgnhqLsYZ9b1HEOWrTcw1nhqU+pRhqvlt04TJR8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqXMwHiycImJiu55TC4s0ErF+t7XzebogLjcLAmATpTfIoXxXk
	mfTvfPBoDRexcUpbXheae3ldmT3NgDAJhO/gthiDYLN7pYwZZhLiRHDVDiaVgWD/MbtBPy6dVdn
	s0e5mtRY4slLGejcIsr933x2YUnY8jGsUfs0F/FWld7HYlKlO8UAssVy9nfCHkBM=
X-Gm-Gg: AZFdTZeksIe3al4f0fEA+sG3bYkoaL2IQZMm2vpyU/ceAojueVmNaXGBlieBZ6AY4mS
	4wWOJcm3b4M3Fb3nYvuQUtwN9z42CzVC2uQKgoYw1MgPfive5XLVYeeWsYsgkaMipByXIsZCGEs
	icSAwzDwS2o3fQYUmWVLmRKRCVrFLyxyIpD6LEUF+EuPQo5IcyWoxaCOmrCpEOQpruxuriQAYOa
	PCx+ebJlFtW4l5lLdLHu8VdqLVnWa16iEDUDI0qve6W+6gKcI5IGbN26BMYspZ8WCGZf6NRIuVf
	xGQ3Guyf5g+kXxa6tqd/8Znv7X2TQLTwdlq4beNhaK/SoO8gWDw84eeEfRZ1r/6JW4ZZEb3s8cz
	jvQmVyzWJZwiKJ/YHvivyXmj5/Ni4PjiN2fe0r6BzsJkuDsCbei7GUJTAP+3uTbDjrr5CCUeGcj
	fpLqQwrKX+3+XHRcqq4BzV6bpjyC0NuYIkCh/HhGtXBuQ6mXRrMod6dY4CEmHbLQ==
X-Received: by 2002:a05:6102:84d1:b0:7b4:9eba:69dd with SMTP id ada2fe7eead31-7dad6b641fdmr6757725137.45.1796643742148;
        Mon, 07 Dec 2026 03:42:22 -0800 (PST)
X-Received: by 2002:a05:6102:84d1:b0:7b4:9eba:69dd with SMTP id ada2fe7eead31-7dad6b641fdmr6757717137.45.1796643741720;
        Mon, 07 Dec 2026 03:42:21 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm22522715f8f.28.2026.12.07.03.42.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:42:20 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Shuah Khan <shuah@kernel.org>, Lin Tzu Yang <rongh7426@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bamvor Jian Zhang <bamv2005@gmail.com>,
        Jonathan Corbet <corbet@lwn.net>, linux-gpio@vger.kernel.org,
        linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: (subset) [PATCH 0/2] gpio: virtuser: add a selftest
Date: Mon,  7 Dec 2026 12:42:19 +0100
Message-ID: <179664373652.62083.3240730755580026691.b4-ty@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfX1TrVCN/iXEnQ
 PhHyTkz41p/qzDSQ6/YtiYH+gS8J4kY147S71cYmHJ8lZQOra7e9GhQR/NgVSwXlGzAmkae4Vrr
 6y9BjyW8fcqSCFSlOSthTsW2EAmWqi4=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b169b9f cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=SGp9OhRWwx7w_kg9oLgA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-ORIG-GUID: JiU0O-eXWAvPOeftf29RNj3S-sXsjATZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfX4ASRJGdTJwlY
 k9nDaDZxRYjousw8dAY1zk/2BkfGaTtUGbWmt2l8R5jk3+E2+SmnfeIb5RXX6V0swZckFv6os7H
 bGqJTdMmN3m94v06xcTSxCkBjZ+XTsj5M4kWNEW97sX2TDBDnoC6TTfSelKwPlPvN0ZTjQ4VUb/
 inzPxYXVzQcYFy891jSX1NI8x5vKCWBs2fdqQiBl5uRoR9wdOHdvh528U5azzJWD+yv36qEcQRK
 FJ4ltAU2z+2a+5/Y1rzZ5FIhHpQjBYzQDDJC+fKfomxPg+bj8faEBWdt/c5V8NMdHdnR/Y1UfgR
 JT15K3OKDUFC3lZIOX2z4l0c0OA97P0sN+YL3LbOYf1H4W6vpfi/YD8LjzZaxYYudyMDxE+aqDT
 QSNa1woIJp70RxkPao/i7EELubLhWdDO3Eyp10x4CkiNcW4iLiV10nBQqnUK6Iy5ALIyO1dgpZu
 14EmFNYEHu9qMZjOqiQ==
X-Proofpoint-GUID: JiU0O-eXWAvPOeftf29RNj3S-sXsjATZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070036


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

[2/2] selftests: gpio: add a test for gpio-virtuser
      https://git.kernel.org/brgl/c/f3c951d7e36ee62feb2f386916f2f7e1161d97ee

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
