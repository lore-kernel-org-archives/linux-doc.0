Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988114;
	b=KP5yp70Shz0t2S3ypvhIQvjiHfiREEIYmiKroFBmivN2M41H/MRn6ZWXd2Cbn3pTH5E0
	 6gfKr/dANHOXlONbABfr8N29h5VqCBSFe++GgOSwoBSoiGNO/gg5CqhqvV/HKpJ88XJC5
	 8jWtX/pkE3YAA9HKjEz0zpmqfonKDVa4lQzB70Y44A26MgBOKhAD1xOclPDmhkPo8cz08
	 5JbW0kaDh3/zO8MZGQy8m02bFP7wJUJ5SwKiXruaSQO4uRr5xRT/IJ8ZFYbsTWNVyVMO0
	 6/pbiGkNAbXMZkVdDjepTBRlVdm6XVuQCHv7UAbShkiYvX+m/ABtIGBPLLm/EENdlDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988114;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=80kAeY+KCuNDfbnfBdLJOkjb3i9lImvkdOtJBXUPpMc=;
	b=BYzOOludDnLs6JmXOtSpTb5ABqQfdnt5qVnnVHtJLsDFjo11/5UwTW9KZ0vH2G758L1p
	 kqyTej+iaUFrKdPuwn/U/y//NAvm/0yEG9sNnBycrFbw2bOqhaheNXWxFzzd6T+WxEGm8
	 dbHIEpYw9jKSnRQmm5GLwmhCgsTPorA8bXVF02K5Ing1V0N/Ri4DY8nFb/dm6Z/f1n4Cr
	 qk9sT8wByaUcTwZCAv/uashDOKKZ6NzaIs1w75Sv8783jZaf2fzQZpDGqrJQFUD08Jl9V
	 66TZ9hvXhDUo35O+ZEhyRJdBK/gqHIQRcLBZHOn6WNls+1E9g7DzMjBHA9f1pN4/LJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ecLCgC7c;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ouwchxum;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E15606A31D
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 11:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40E15606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ecLCgC7c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ouwchxum
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pCLs074233
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 11:21:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	80kAeY+KCuNDfbnfBdLJOkjb3i9lImvkdOtJBXUPpMc=; b=ecLCgC7cF58s2qCq
	s1NfWDb2AF2VHa5p63iBX8NWEamSKlGG33MYEupnqNLv736LzUjEDhaag0e3u8nA
	uYqLeCjrOAaohY2lQdjuRFfYp5yykmwZWtbaPKaGhtakk0FrkOWulJBNI5T/PYuj
	1E1sR7fXWmxR6AtjGsMRxXkM7RR/SF+bWIqlGapawDKoDzX4lM34vVjJqkn0bEww
	0bwf0+7UNSV6iif83lEmKRvzHlfSzEwdBKfX8VUB940RmeNhsVonN4iI9X4LyJNt
	IGJ/R6vPp9fAUH39ZQ61sDlN8J0BLKIrjyhnSJyDm/3wHKzbUe76qmx3VH6HX4hF
	+Uklyg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt91368-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 11:21:52 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d53d0bd3dso8709631cf.1
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 03:21:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796988112; x=1797592912; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=80kAeY+KCuNDfbnfBdLJOkjb3i9lImvkdOtJBXUPpMc=;
        b=Ouwchxum3GQHcxN1UC6NH1d8IKY521B7yygUgwUONskQp/AhGnKopRCFWiiw5VrnlQ
         sIz1KMbCaxGGA+qwdjGIBCyO0iNu6++DrGCYg0nqSWu2fy2tEiARTvvEoLHiaPmCdgBW
         bJm2UpCeVfXY5q/j/5v2jVvhcALuGf2lVyqJc0ioxeVOTh0u9OIGvJMT4zsqC/w8k2Nq
         AezGfBb7WXtdG8Wuh4pTu+ncAKqnCYvdbFxfvYe3R3P58JNa9EdWxOcvI+2J1avy2G8w
         FdVEBGecq76X0eNP6fCX1CsJnTfwqBCdb9olZaWnuNUHfTysn48aQV1dGmVzUpVNU+g0
         Ucvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796988112; x=1797592912;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=80kAeY+KCuNDfbnfBdLJOkjb3i9lImvkdOtJBXUPpMc=;
        b=jbIdrKCKctdhxjU4+FXW5rPlmdbCk+HdlGSaPnOHGzGhzjYi4D9gvcJtVTACNAaXp3
         UdvB3hxmjcaTm2aV1Wx2FCWYHBDvzRDzFvKnlURnDW6D8QDDxz7e1pFUBJOJzZvXv6RV
         vM9pXFKFt/Sy+r5EnrJ0pSSFIuetjf6lB35QrNc1NwTYmR7Zq8kp88lLXAo0V0Mh5Y+s
         a2BG/HmEhSKa8tZ05igW51KGZsY0XBkc3A54VjXQt0h4j6z5/YWSSbBRq+ZRUrajWNZ8
         +QGhP3xXCQTNrtclhB/Yp+g/ORNQKuID1FR46stTbzIeQHdCxvvZOW0gfAmdP04FhPL+
         NOmQ==
X-Forwarded-Encrypted: i=1; AL+hErEmkPZR1IJo/5wpUKQrrEtpui/tO/iomMyJRz/NNckzFN/e8ZXCg5pHgdmzABo6iZEjl2Q5xhPi+Jw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+s/bhKDlpPM0g3e5MhOSics0vGxOLW4O75+Z1hpTU42xATXWz5
	c9i9Cl0SQmgFRkhr7yRY1NmiRy9CI3l0AnerYMi+zypxSvYoWZQj8ah1KJXOu2dVE/Kfc9vuTjY
	Tu0JNg4ewaiPTj6kXiN1zmFo8ncOwnRTncNTf5DkS0NE/cyUG+7B9vi0lCwPxNSE=
X-Gm-Gg: AZFdTZdiDwrIhzHBSbXWbRQByVkX6VqlOmtfimUeeFy+CDxcL90T9xt8mioDS7zALp1
	1T5yrob9TzxoV/FibKMUV/HvOxWS1K+MEI97Zzp7z1XWJfRSV0SXHvXlXB7dqDPUuVStTMT0vtV
	VEQz8eOHAh3gDB8fLWSQvM+kFbZ7cVEFqtariMP7go/P+TIjloT2TVnsqfmyG4y2PYee+WdotZI
	T6tuPgVHFRVN3YBn+qp9qmOW4OelHImP1bqcIJ6Ch1IlxQ1cCf3ZXHSM+hmavKo9Ymay4ER0VmL
	9uq7Si0mz1czm6gLuAtwqk1m6rjxInKM8WU6hOsSdpl0NY014PcvQkwuQBQ0409PFH0WCKU0lxC
	mWIl81EZj4Pd6BwSOllgYf5+fMT+OaQZzDQC6QxX5SGU3mXGJoMg/h6SzPEQbZa2wWgcW0zMhxS
	eLQw==
X-Received: by 2002:a05:622a:1389:b0:55e:8625:4870 with SMTP id d75a77b69052e-55e9d4f3132mr16511491cf.5.1796988112172;
        Fri, 11 Dec 2026 03:21:52 -0800 (PST)
X-Received: by 2002:a05:622a:1389:b0:55e:8625:4870 with SMTP id d75a77b69052e-55e9d4f3132mr16511251cf.5.1796988111781;
        Fri, 11 Dec 2026 03:21:51 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e3430b8aa4sm5292129f8f.55.2026.12.11.03.21.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:21:51 -0800 (PST)
Message-ID: <cf80422e-d6cd-41ba-b97e-aadb99accfcb@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:21:50 +0000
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
Subject: Re: [PATCH v5 00/24] ASoC: qcom: AudioReach Active speaker protection
 for WSA88xx
To: William Mantly <william@mantly.vip>
Cc: abelvesa@kernel.org, alsa-devel@alsa-project.org, andersson@kernel.org,
        broonie@kernel.org, conor+dt@kernel.org, corbet@lwn.net,
        devicetree@vger.kernel.org, konradybcio@kernel.org, krzk+dt@kernel.org,
        kuninori.morimoto.gx@renesas.com, lgirdwood@gmail.com,
        linux-arm-msm@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-sound@vger.kernel.org,
        perex@perex.cz, pierre-louis.bossart@linux.dev, rdunlap@infradead.org,
        robh@kernel.org, skhan@linuxfoundation.org, tiwai@suse.com
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261210181618.29458-1-william@mantly.vip>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261210181618.29458-1-william@mantly.vip>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NSBTYWx0ZWRfX6VmEMKGzNGix
 3u2pMH0+NTXwaVDJVXOfluyp3Jb3GcE7l4yFCrCRSG6MZE2v5cYrRRB+BBE52uVuyOGk6SbdDaH
 J5KaWNfK8Gp+hJUCBkSWTAF2/AoD3xM=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bdcd0 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=NEAV23lmAAAA:8 a=hoNXsKQCc_rKPoSDKJIA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: ZsumH3kCuuh0PcEdAmdYvWPEe4qHjuvG
X-Proofpoint-ORIG-GUID: ZsumH3kCuuh0PcEdAmdYvWPEe4qHjuvG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NSBTYWx0ZWRfX6H1wWEWkUaef
 KGYd42gkbHHhKcUSDNeskknVQKwApyXWtph9tRyl5iaKQKJBVC5oBHCeXmgL/tLAidvtT9GSwH7
 rBIjVzsjN8zeUcv66u6dEa5EsTk1j9mqqQlM3IqMJmko60aX8UBDyCuN9HcIrHp3hYYu415s2sg
 bnTge9ajGT/I6UQtnO1qVtrPClk6Ih6h7EDYqjLuv3pGfZJLcjWYRUgAzvzQ+PwnvGMWRrv3bYB
 iIR2W/QMyBSxRprYDNGtVbtZevorivZieMTXVKe/ViqF2bUTL9M4GOU8w23fK7OAkOf+P5elZoa
 L5jmMEMU7O95P6+q5Jl1tBTlUBb5pGxaYM0abrp/YKOE5xkGP2AgDouWVDTk35rFlUL8WRKmJt/
 EJkBCh+14RzLqqDIBl/WoRydR5r4YiLBCXh7brsQG5jNQynLWXHvVOY4s04EyiCDMbxnCcoWqMI
 fOcJY42MMMxpus4z8JQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110045

On 12/10/26 6:16 PM, William Mantly wrote:
> Hi Srinivas,
> 
Thanks William for reaching out.
> A data point from a retail Glymur machine: ASUS Zenbook A16 (UX3607OA),
> 4x WSA8845 (woofer + tweeter per side), x1e80100 machine driver.
> 
> Without SP, the speaker digital volume limit of 81 (-3 dB) in the machine
> driver is the loudness ceiling. Even with a host-side port of the Windows
> Dolby tuning, the output stays well short of Windows. Raising
> platform_max to 87 gets roughly to Windows level, but needs a software
> bass limiter to avoid low-frequency over-excursion. That's exactly what
> SP should handle properly.
> 
Exactly, I will be spinning a new v6 series hopefully today or early
next week I can test full end-to-end on A16 including the full tplg
changes and share it the details.

--srini
> I'm happy to test the series on this machine, including calibration. Is
> the glymur branch of your linux / audioreach-topology / alsa-ucm-conf
> trees the right base, and does a 4-speaker Glymur retail board need
> anything beyond the CRD DT changes?
> 
> Notes and configs: https://github.com/wmantly/asus-zenbook-a16
> 
> Thanks,
> William

