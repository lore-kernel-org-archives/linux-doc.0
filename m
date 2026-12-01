Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796168213;
	b=yuvy7hOw19o2jn3XoiKnXzjN3czTw1X1x9aHCytLAJNCnc9ZvvoCjUGwFySVtY3dsxgj
	 DmfSODUA9VuxOx2y/xE92pHV7jaZynK/uP4Ow7r6e30r2R2vCvxfd4+EsUqlDQZhkGGU7
	 X+tbQvT9KsOzaiyuvDy5YxkBNF9l9DJbkORlX5pf9F2dXCMJMDpO6ME4x6fsc5hlf67Qi
	 Dizcyu+TzVPzFereGDyZM3Ai5kORVz8jNGL0vyvDZlixNseoZlQ1aoGmWPBMYk/Tnnnxl
	 tvUIILNqrGSiKhfp0MTcJM9Kp4bzgmhqZ+nwDhuaZazbI7bNC2dkDGjt2EiyWBnF66g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796168213;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aXFedIOowDrC9LajYV37sgSIKjojOD1AZ/uOdUDUv1w=;
	b=eltRUy6g4oj4udM7kvdNNrnKkvfds65OsqHYQt7OorC5Bpng9Lj2hf9inahNStalGpVs
	 Tq97CHX79L5txQpniVfkL2vLj66av3zzFWsitJadwjVcGys6EI8Bb7brGh3MzILrg3Y44
	 npEGeJX3dk+gtM41liAHvqhl9IpII5nstIF4MzxzrVRWjY2RnpyhelaxP8ya4okYchjB2
	 jfPdDI7BUTRqq0To2qtBoHiEweniB58mRTNMZQpm10ydMH4vy938VqyHMhQ6bSDKB8RCE
	 Zvua1aPiJ39puQHO8wQrELeqnxdNcWVGweT7F2HOjOHQTLdichuK2Tf5Qdzb8E5JUIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bGHOmIQr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ijo4biIV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74283606A322
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 23:36:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74283606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bGHOmIQr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ijo4biIV
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1NV9Vf1412001
	for <linux-doc@vger.kernel.org>; Tue, 1 Dec 2026 23:36:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aXFedIOowDrC9LajYV37sgSIKjojOD1AZ/uOdUDUv1w=; b=bGHOmIQrSqjZ9lot
	5NPh/4hO4R8i+EgqZ8UUjlYwBJJUIZiTrbD0QckNEHADaVwqEYYGcjzwV9HuTA9q
	lFw1D8nPFGSkmrvCXmhAYPUDwW1V73zhDct++6pfq5DdtxDo1+8SqOemgv1rodMy
	AUWEWARTdSWFL9zM9dptoJC9VpH1Oom/nQULouwxkNObOtMlNPx/HQB4lfGYrCsi
	i7az6j5eIR6XqiFmS7+jKfHAUXsuxvPBOxAA3MIdUDPPzaFEbmQmha/fhb+Q0wEE
	2XfTXkXsU6jFkhrjHW7TF3G2Upk+RzpGPHRZuFncfVCwBNDnVDwmSCbdBk4kEBbF
	1YDjJw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9gh1u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 23:36:51 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93cb7f9bb86so2348221385a.2
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 15:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796168210; x=1796773010; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aXFedIOowDrC9LajYV37sgSIKjojOD1AZ/uOdUDUv1w=;
        b=Ijo4biIVZ6Nm8o0R4V7jGWp6JTwLPwqCS6IA/V9O+NIBBbNHIYl8DwgKGLQwyhDz9S
         8VrAR7BopEy+cIInqaRNzSrloVmYN222PETjXn9wDB1wPRgrPSp1V6+LopMto8o4+Lei
         I4SJLxuYHVtGriGvs4qUHM7HaE2HQ2JWd5YU5lXdQp6ji3XFw1kIhf3i9w58jLJfGGvg
         zOV44huuecFRI+ieLywnO+uiBtkUJoNxfTO1hCLS5wGbmpC8MN9q8ghGxbJMbHq7rVak
         LSToB+4w99a9uFuc4o6j5cqMz/VJ/4vF5CNgbIk+ob7andzmZfjk0CT37FOodkQBlP8q
         9TKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796168210; x=1796773010;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aXFedIOowDrC9LajYV37sgSIKjojOD1AZ/uOdUDUv1w=;
        b=H7Tk+sfB/hBqNMtNFilZm4sBaZYa8RbpYHCTGOIqVCF8Y2YBdy81hBheXyKkWTiSa9
         +nWRM6BExu5zB4AIYqKeEN+CDCRY3paNN/HHF6jb7M08U15JCyczbzydvkzq3WuWLyM0
         e6uJxs6JQW+n8K5jUugCSO+o00IlaT1FozNoZI7Tirpqb6Fa6a3f4bOXotj1Fe61gpVA
         YTj1Dr9vbspNvT328dkyplqkoxZTBr3RqQATZJu5EcHx8oXy57qfMGo4dnBsM6L7F+UT
         fBGj+ecA0/RjFKdZ6y06sVxila0OaeerQbsRGfSWYUhPYaedxQcn8J9ylDIFoocB4vxM
         Mv6Q==
X-Forwarded-Encrypted: i=1; AL+hErGyyy1KPkXHWmCUl+Bcrjm55pOKD1/7OEnvxJLAfpheC3IfARaT36fil9zTKTC7xAd/2th/88gxVzQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/TjcSILSlWy2XNazhol3msff9cQYmzAfFqZGWSsfeeYQK3nWgY
	4kvU5myALvpKUz2PVhrc4wKbcadi9tpZ/JbrF409aCcQ9s+MhpMEtQBFVT3tJxgJO2XSWSMEktB
	oX+AjCuh8kxeAshbDBbTGZk+5QizSBan+r1p31n1kte6CxA2TX5IMKUwRLHNtR9A=
X-Gm-Gg: AZFdTZfqFDQGTbVoG5wJWPSYt1ohgV1SpsAX6C0TN6bWdt+kcjQpQYM0e7ciw5JPEze
	0qWoxrqD5JHwptQJXjwWejPLcc66E049QTYzN95Po6bIap8MCoFNklLUrJOjYMic9hIf9bjNj1Y
	XDCnf9bXXyE0YgUWNks18ciJqV7pSeCBhUNzSeXDDE8tIwGZ98alsewEyTd9CRqPzHB6TfVwJSa
	yb9G4bxgobKXvb0lilOMw09B2px29ydt2NY4YHZnoOgeChFoEUJz1O624KiUMerJZhBiFluyhj0
	EYdIL16w4KJgzzOVWtHiFzdESsI/tdYMXgL52dIwHLqo3tqPUIwn4A2A0kx0U+JFVbbCoRWs5bD
	M2j8DDDu5SQ09jnFjqtqBehSiusqxzPRZaN4MxR0BD/Yp+F2OsxA5AZ9vU4sDu2oELlZG051dy7
	wt
X-Received: by 2002:a05:620a:2956:b0:949:70ec:7e76 with SMTP id af79cd13be357-949ba80f78dmr6731887285a.1.1796168210483;
        Tue, 01 Dec 2026 15:36:50 -0800 (PST)
X-Received: by 2002:a05:620a:2956:b0:949:70ec:7e76 with SMTP id af79cd13be357-949ba80f78dmr6731882685a.1.1796168209929;
        Tue, 01 Dec 2026 15:36:49 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm1926932275e9.4.2026.12.01.15.36.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 15:36:49 -0800 (PST)
Message-ID: <1dbe1208-dd21-42be-a005-f2cf4744e12f@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 23:36:48 +0000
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
Subject: Re: [RFC PATCH 0/2] soundwire: multi-direction stream API
To: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: Sanyog Kale <sanyog.r.kale@intel.com>, Mark Brown <broonie@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130224018.20359-1-srinivas.kandagatla@oss.qualcomm.com>
 <15407490-13c6-432a-80f6-ceb8acf5112f@linux.dev>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <15407490-13c6-432a-80f6-ceb8acf5112f@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0f5a13 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=FRUnuQ5PnN9o9O2sSL4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA5NCBTYWx0ZWRfX7YKUskubomRA
 ajM4gNS/J2ycMEMXTbLWtxxTboeVGeIS3L2OjrO3s2hM3jf4DQB7HjnJb9bGVtYzlhgzJCaiqgt
 RVQovDzkju0v8JKvvn1T8sXz8QH1dt4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA5NCBTYWx0ZWRfX3wHkwZaV4d+A
 rAFuaxx2wbdw/1O7zHKbsbGBVhjEeiI37cXlBB9p9TSVt5v4Hr1Lbvim98ebpi9uBaSRDLAvF7J
 QZQqIu7sxdGwAM61yA8Etb70JVvpa0ko4emw+ChR5ZLVGar+CLg+XAH4+fdDxTGx+sPf0XD5u58
 HwlG2LzuKMv6pV+NPUSkr9HeFK6L5fsMe20rPxF7nDEtnSkn+zmFrzoFdlZRfFu288dJ+7/Z6bT
 W6vUbdaijstfTx9NLddRh+sbSy1o/MMmMomL0dp0FtaEbJxXCZiN9RGjg1H781yimZK2vIMfeH8
 SMZuL3mVANeNZHoGWh4qCvMU5iCgiYIEDIR2xW6N48pNLyLV5igNsHCjE884w0taVZkVkKp/GSY
 JZkVU5mdXeOZAgJrNLTJ6d8xyoUkh0nwgPHDQ0LH205bqs/JVUWq+IMl+eNl33NiTT5OZkuRj4j
 o3iqbNCpEpuJioNQ50A==
X-Proofpoint-ORIG-GUID: tHSQlRroQB3N_q_o29sT0oamt9KCgyfK
X-Proofpoint-GUID: tHSQlRroQB3N_q_o29sT0oamt9KCgyfK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_05,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010094

On 12/1/26 4:44 PM, Pierre-Louis Bossart wrote:
> 
> 
> On 11/30/26 11:40 PM, Srinivas Kandagatla wrote:
>> During Speaker Protection patches for Qualcomm SoCs, Pierre suggested
>> that we should add support to multi-direction in sdw_stream.
>>
>> This patchset is to start that discussion on how these apis should look
>> like.
> 
> Thanks for starting this!
> 
>> Some SoundWire codec-codec links drive more than one direction on the
>> same BE and the two directions are coupled on the bus: they share a
>> bring-up sequence and want to fail or succeed together. The first
>> in-tree case is WSA playback plus V/I-sense feedback on the same BE
>> (DSP speaker protection and thermal/excursion feedback).
> 
> Humm, maybe before we start looking further, can you clarify if the
> feedback has the same format as the playback PCM? I vaguely recall that
> some amplifiers use custom formats, e.g. 10bits, for IV sense. The
> resolution doesn't need to be as precise as for PCM, does it?

For dai links with multi-direction flag there is a fixup callback where
we set the format constriants for VI in our speaker protection dai-link.

> 
> I initially thought that we could combine all ports for all
> 'constituents', but if they transport different data formats we do have
> to stick with the rule 'one stream - one data format'.
Not necessarly because the format for codec-to-codec like in this case
is not necessarily same, VI module only supports fixed format.

> 
> The second question is whether the goal is to only deal with the
> direction problem, or if we want a way to 'link' or 'bind' data streams
> that need to be prepared together and later activated together. In that
> case you could simplify the API to 'sdw_multi_stream' and forget about
> the direction?

Its both. That is good idea.

> 
> The feedback in your example does flow in the opposite direction, but
> for companion amps the data comes from the main amp. SDCA also has a
> concept of a DSP-generated 'enhancement' stream that would flow in
> parallel to the main playback stream.
> 
That should not matter I guess, in that case codec-codec without any
multi-direction flag should work.

> One important point is also that the concept of multiple streams is
> 'hidden' below the ASoC dailink level, where I don't think we can work-
> around the direction. This API would only be for low-level data that is
> not exposed to userspace, ever. 
correct.

IOW the Linux drivers would provide
> configuration capability but no PCM devices/DMA support for those
> auxiliary streams.
true.
> 

>> Today callers like sound/soc/qcom/sdw.c hand-roll that: call
>> sdw_prepare_stream() / sdw_enable_stream() per direction, open-code
>> rollback when the second direction fails. The branching lives in
>> every driver that wants a multi-direction codec-codec link.
>>
>> -- DO NOT APPLY THIS PATCH ---
>>
>> This RFC proposes a small first-class object for the concept, so the
>> coupling is expressed in the type rather than left to caller
>> discipline:
>>
>>    struct sdw_multi_direction_stream;
>>
>>    void sdw_multi_direction_stream_init   (struct
>> sdw_multi_direction_stream *md,
>>                                            const char *name);
>>    struct sdw_multi_direction_stream *
>>         sdw_multi_direction_stream_alloc  (const char *name);
>>    void sdw_multi_direction_stream_release(struct
>> sdw_multi_direction_stream *md);
>>    int  sdw_multi_direction_stream_add    (struct
>> sdw_multi_direction_stream *md,
>>                                            struct sdw_stream_runtime
>> *stream);
>>
>>    int sdw_prepare_multi_direction_stream  (struct
>> sdw_multi_direction_stream *md);
>>    int sdw_enable_multi_direction_stream   (struct
>> sdw_multi_direction_stream *md);
>>    int sdw_disable_multi_direction_stream  (struct
>> sdw_multi_direction_stream *md);
>>    int sdw_deprepare_multi_direction_stream(struct
>> sdw_multi_direction_stream *md);
>>
>> A group with one constituent behaves exactly like calling the matching
>> sdw_prepare_stream() / ... directly, so callers can use this
>> unconditionally instead of branching on dai_link->multi_direction_codecs.
>>
>> prepare/enable do all-or-nothing rollback: on failure at step N the
>> earlier streams are torn down in reverse order. disable/deprepare are
>> best-effort (first error returned, all entries walked) so the bus
>> always ends up quiesced.
> 
> sorry, I am confused by the prepare/enable notation. Did you mean that
this notion is exactly same as what we have with single stream.

> all streams are prepared in all-or-nothing manner, and separately that
> the enable is also all-or-nothing? we're not combining prepare and
> enable, are we?
> 
> edit: the patch2 does suggest combining prepare and enable in the same
> routine, that's how I understand
that is how qcom side is implemented i guess, that does not mean that it
has to be done together.

> qcom_snd_sdw_build_multi_direction_stream()
> This isn't how the Intel/AMD implementations work, see sound/soc/
> sdw_utils/soc_sdw_utils.c. There are different callbacks for prepare and
> trigger, not sure how they could ever be combined.
>> sdw_multi_direction_stream_init() exists for callers that want to
>> embed the handle in their own state (dai_link drvdata) and avoid any
>> allocation on the PCM hot path; _alloc() is kept for callers that
>> prefer a heap handle. Both expose the same lifecycle entry points.
>>
>> Patch 2 illustrates the shape at the call site by converting
>> sound/soc/qcom/sdw.c. qcom_snd_sdw_prepare() and _hw_free() lose their
>> hand-rolled rollback and funnel single-direction and multi-direction
>> links through the same code. Patch 2 depends on the WSA
>> speaker-protection series for the multi_direction_codecs dai_link
>> flag; it is included here to validate the API shape and is not
>> intended to land through the SoundWire tree.
>>
>> Open questions
>> --------------
>>
>> 1. Future: coalescing the bank switch.
> 
> I think you mean that all 'constituents' of a multi_stream would start
> at the same time on the same frame boundary?
Yes.
> 
> I wonder how difficult that would be - in theory it's a broadcast write
> command that doesn't depend on the number of ports, directions or
> configuration.
> 
> One could push-back and argue that a single bank switch isn't really
> needed, given the internal delays inside the peripherals and the lower
> resolution of those additional data streams. Another point is that no
> one will have a test rig to check if the synchronous start is actually
> happening.
> 
> Ironically I think the prepare case is more complicated. One could have
> a first pass to configure the bandwidth needs for the regular stream,
> then a second pass for the next constituent. If that requires a clock
> scaling or the use of another data lane this could be interesting to
> unroll.
> 
> At any rate, this is a very interesting extension indeed, thanks again
> for starting this thread.
> 

