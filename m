Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030272;
	b=SF7OnSitxwba9UJf6dYXQtv/kUc89sOLX6YPQ45UWg/QaFn3+iWQOVe/1dbnfLmdfWdP
	 BsJt2h8zWqY7CZfgzFTUu+HzyP9EDlsfPNlytbwkoz0RzxacFhaFBw91XD0ZDPnkSJbNG
	 eAtl8MMMdqR6JT33JtvA7pUUbxardJzLHyMCQ2SOL0ebSG/Z8OTzkFXezdtVCqaEV7awr
	 SfAfdIMD/c+adkk8qqwy8PSP3qU8bn8DAWI/HPpS3avfgpkqLb2DdxZn4EkWazZNxHN7G
	 rEgGoglexypvFGpaKM6HdF9OVrsBbSb7MJg1gix3tNMvWjc6Lq0JV0JXUp8ggi0oNzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030272;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wHfPa7lJwBFGj9/m5h+OUuv1zXXhk6zD8jt9WgCWj8Y=;
	b=BhOWQlJs2LL2viMM445ZK2QjkIBrhRRU7ZFyYZXwgzImz+cxzalhnsavOlhAUuD9XWKe
	 9z0nchWarbjag7I9kmuJ9Hxj18Cm5LfkM/z+OC8QW6ZY+HergLNX7sabteWoypWi/PtTl
	 tCJdFV4kbk5Mv6uUt2I5Oxygwr3GINnR6WeJfbhlXFmOtTDfYEH3Gh65j0l7iDynI7ruw
	 kJWztktxwaxhzf13l7uJh/MjHJgfDDSHhbZWMCDPtUcRbbbVRVbbA9d0gNxlW6QE56gln
	 mfAJmFefNxBG/8zmv7vUAc26I85V9+1Iz+DtlJiSha3vWdib6VQzIg2+cqgS2jFp/VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pj9diSkt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SP2gr94r;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17500606A325
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 09:17:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17500606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pj9diSkt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SP2gr94r
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GPvO2653775
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 09:17:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wHfPa7lJwBFGj9/m5h+OUuv1zXXhk6zD8jt9WgCWj8Y=; b=Pj9diSktLKFn7fZB
	CascL2vgKRXEHYDFxIKt5AfF89Ho247XV35QOgP/uYz4B4tlMrMsRAOimeVrXMXw
	xHNpqPynNtkFIONN34lNq5AXyz0y3CAJ0+WMKPgXUOQjMmjeJtVB+v+e3oT22BW1
	0py0prm7lurMUp4+ViLW94PuQ+AeesG6yMGv3oNw2phpbP96Gn2CaC0kJuL27cdz
	g7X0Hiz8p3+cxQWgqlc5aw5BGwgdlJbN/Ukgw6UlRXSAINGLeE0VqPcbWVERJsCT
	yeSGYdFOHJUDTStkQeXBAM7pAhwtJPgJP3YL4kEFl8MxcFOEN+yjV7eKWyDNadal
	X4GJ4Q==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnenwe1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 09:17:51 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso8801345a91.0
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 01:17:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796030271; x=1796635071; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wHfPa7lJwBFGj9/m5h+OUuv1zXXhk6zD8jt9WgCWj8Y=;
        b=SP2gr94rtnH0zVU2ES4EfWqTiZCABKTbU/5+NlnRcCV5jVSEhot807Wpi8Kjzubp/n
         HKrZz5VPtBs3qJTPVBcECRUNT3Ex+6FxLaH5i1Dj3jVHGh00DpWrKv6ZRHlL7TceMVgM
         znBSIOFUpwj8N0GqaT+9JHnq/+Fs2FieCDT5ELvBbfj7q0H/GNEFXOjBIUOwmxL4oSXz
         q+oIHAQeMxAXFBgwxBfXGfgYzkzunyJROSpYQIcgHkS7bHsEYllOhFmC9BbFPypaFZAM
         jAsH7pIw2gZHNxEozxi33vfDQ5lth80S2d+uODxIhzHzhGCG5ULX3FY8Lj/wZofCkOpP
         6otA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796030271; x=1796635071;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wHfPa7lJwBFGj9/m5h+OUuv1zXXhk6zD8jt9WgCWj8Y=;
        b=LDOR/lIhwoYeK4uxIe/2gsZPZWmeiDh1ovj0Y602twZFazRQ3PbX6vLrUIFWML4iaQ
         uBabEFO612OQ2TKKHgQ10AfKhK9KwnAF0e/25sKUnaqDh+T7Sgq5dRacErr3dLDwszti
         /RXETMfNmdRzFPsbzkCrqBhFdJpMSc3jvVU/56s2fLftuqnjjeSMt7BM8Ld9KiQ4g5CY
         L90tbJMp8lfALTIQQeWxlpEz/wniA3QYy6OyxP3D39AM0P5j+Gtxkqtsti3iIVJcjInZ
         qrCVYBmV+MQIS0vV5UwZtIV5C1Rcwo2e71GrReKsp78HYw6SZAnz2I6d7183m5UJ0sFo
         YR7w==
X-Forwarded-Encrypted: i=1; AL+hErFWi7Lq8yGhJ5VifeW+KPiTNiQkPqaLcACnETuVI+hXCb3Vn36CDgpH4sEbw8ubEUEC2a4nTQjIZ/I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+rn+blxiyK8kVwQQkUb3kiEf8KgeicQfWKRCs6xNcBinvqNEkq
	TM43Io7XbtUyroU7L4ZOiBQzAEWZKUw3HDTzo5PmwR28X9j0BpiJ88QNvxg/EQoFnWyKueKZ8zp
	l/n6HTyJbvZqZd3OdlS2NQVAM3Br3UlaLjEgSK5nCQK3HF77dCXr/QGhzH3lFdu4=
X-Gm-Gg: AZFdTZc51xDId+gpQ4fGJAOlRSP/L7xVpV0+Pt73eiZ83cR+CQbNlI96jnpB+jCiMPQ
	9mr4oKa9PChuBUK7ZVVR1lPO1tULMYDnirCys/cKtxdSIrvaWJKQ9AvsVnzuxjkntz40Vgv4L+e
	LhzKixeUmZCeYmAIoVQyfjg68IEGFygOFQjarGicTPBrOO399+H8ptaQSDGpyjI547I6QvUwhuh
	rhwCNKT1h2yGZ0i3buqvFdIGKwsLBxw9R8t4qdbdWxZqGoHdYZ1CmJzs5qU9gMZHDyk4t7l4B78
	kimZ+BF94xZuswJmVy9a7S5gJLUXVq/aN102fwj2kqLMz2t64uAOMT0hs9O6HnsYaqy7aPg3nLw
	U3EEynm/RjKOcE5iqTZh09A1Ud2aTAM5l7YQJ8Lp4ED38Ep+Ijx9ZOnFRYJDuwL3621SrDjgE1b
	JP
X-Received: by 2002:a17:90b:4a48:b0:3b4:1884:984c with SMTP id 98e67ed59e1d1-3b41c7b573amr32266908a91.6.1796030270580;
        Mon, 30 Nov 2026 01:17:50 -0800 (PST)
X-Received: by 2002:a17:90b:4a48:b0:3b4:1884:984c with SMTP id 98e67ed59e1d1-3b41c7b573amr32266866a91.6.1796030270097;
        Mon, 30 Nov 2026 01:17:50 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b82e624sm23391073a91.4.2026.11.30.01.17.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:17:49 -0800 (PST)
Message-ID: <50b71f96-a8a8-4d49-935f-2ca66205878a@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:47:38 +0530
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
Subject: Re: [PATCH v4 00/25] accel/qda: Qualcomm DSP Accelerator driver
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Cc: Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap
 <rdunlap@infradead.org>,
        Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>, dmitry.baryshkov@oss.qualcomm.com,
        andersson@kernel.org, krzk@kernel.org, rob.clark@oss.qualcomm.com,
        jgg@ziepe.ca, lingtong@qti.qualcomm.com, cacar@qti.qualcomm.com,
        sandheep@qti.qualcomm.com, Bharath Kumar <bkumar@qti.qualcomm.com>,
        Chenna Kesava Raju <chennak@qti.qualcomm.com>,
        dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        Bharath Kumar <quic_bkumar@quicinc.com>,
        Chenna Kesava Raju <quic_chennak@quicinc.com>,
        Ekansh Gupta <ekangupt@qti.qualcomm.com>
References: <20261102-v4-v4-0-88f2f24a5f0b@qti.qualcomm.com>
 <20261106091121.3958523-1-tomeu@tomeuvizoso.net>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261106091121.3958523-1-tomeu@tomeuvizoso.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: VzwgzdFCssAqh4QbLzsUEj9npwP5k0Cf
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0d3f3f cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=CBu-naLjRPz7VT7zxqUA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNiBTYWx0ZWRfX06rLL6hmZz/l
 XbqsUeZSVU1QHzj2IHxlI6Vx+UpAtALKVX+9Ku40NumiywFu0rK+j0rteDxEvaeQdSIuR+Va/8q
 5RYHt9nTRznDIu8SyM8+E3MzXdx/O5m/iipfYGsPgNIZIyDIL7syNMq3Ni0iJtEZKppn3mPuduL
 JXa4A7TBdv8Wj2yn2NyITvTkDb2X9+v+lmyy80gIatNyJrIx1HD9iHZEZEPiQrk9klXIU+bhr6G
 fb6tOgM5UwwhpjfcfphNtncxvIP/vS5jeJmYA7DULK7IJOj7f2oRnqBBo5/xNZfBo6NtUpmW3yP
 OK40q+OSRL4wNLqGP86F+bvrbEfEtEYJ85pTI+go320GczDbdT+kMmHbj/N06H7myHpHve00Npa
 HSidFcwfo+C6JGaoYt/hw2d4PpNgNhlfu11EZ5BnsCAnz/FFA8SrNB1fKkCGrqRX/8p1tUhdjge
 2Httunq0gtz2+aGDdZw==
X-Proofpoint-GUID: VzwgzdFCssAqh4QbLzsUEj9npwP5k0Cf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNiBTYWx0ZWRfX9Dz8XIOPf/+V
 Y5aLRH5tKFZI9HJn0nQuf7APP113ZPMAQK8iivnNywRNQ8suEmEDvMyrgnW9g/3XQXu28jdHj53
 clHjY/i4jvdx34BQCjE45QB4+e2PB/w=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300036

On 06-11-2026 14:41, Tomeu Vizoso wrote:
> On Mon, Nov 02, 2026 at 03:51 AM, Ekansh Gupta <ekansh.gupta@oss.qualcomm.com> wrote:
>> User space
>> ==========
>>
>> - FastRPC library: https://github.com/qualcomm/fastrpc
>>   (accel support: https://github.com/qualcomm/fastrpc/tree/accel/staging)
>> - QAIC compiler:   https://github.com/qualcomm/QAIC
> 
> Hi Ekansh,
> 
> I'm still confused on how userspace gets to execute its compute kernels
> with this uAPI. Let's say I have a compiler and have compiled a function
> that reads some values from a buffer and writes to another buffer. Could
> you explain to me how should I use the uAPI so this kernel executes and
> I get the expected results in the buffers?
> 
> Regards,
> 
> Tomeu

The driver doesn't take machine code directly. It carries FastRPC calls
to a Hexagon process on the DSP.

1. Open the accel node (find the right one with the DSP-name query).
2. Create a DSP process with
3. THe signed or unsigned Hexagon shared object/ELF is loaded(a "skel"
containing your function).
4. Allocate input/output buffers with GEM_CREATE (mmap them via
GEM_MMAP_OFFSET) or import DMA-BUFs with PRIME.
5. Run the function with REMOTE_INVOKE: the remote handle of the loaded
module, sc encoding the method and argument counts, and one (GEM handle,
offset, length) entry per buffer argument. The DSP reads and writes the
buffers in place, and the call returns when the DSP replies.

So your compiled function runs on the DSP via the module-loading flow
and the QAIC-generated stubs.

Srini is working on opening up a minimal example that can be built with
complete open-source tools.
