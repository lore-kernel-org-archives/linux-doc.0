Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129289;
	b=iIclwAT1hftDvEB2oD+qxo4xh744PpdSN9DhBEFspcGHavgsa29QhZp40NBeYy7PwPIb
	 ylC6KlNwzXdzgHx5bgJpHya1Dzvu6H/LXFJOkCeI1F+z4YQ0Y9nWbS5vWjv5Oc1McAFP4
	 IFAVFF39PyHNc1fnt5yT8oM4rrgbNYpOzAkY92p1m/mBWtV1UJQ01OkAMQDlgOYz2w+0D
	 pob3bxM7amIcwC5K29YiH2reCtVm7O3ys8omiZ1w8Htrh3eDsBQXHYKRs+kLe1glOnsSG
	 Yu8ReY2y7hycnznuB/5jUwmzY2QFK5IQh/IWkkgZCV/zX5s9XfSijUeFXm0ThkaZz/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129289;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dq0MT/nhP9kyrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=;
	b=QkRYb4h23RdNdbHeqyaZdiX6WRVttRA6Y/JFsV9lK8H28RQG+xUh2/DgroqHg7s2zPz9
	 d8FjQuToAiejMj75rcVMmVav6EgxwoIY4bwhtTtchgTgVE52JIfqYnYosYFP3RpickqLQ
	 o4fUpTX5bFG9qy5JyJDoNXlAGPiWQOGeWmVEKxyYir03a5ZmxnyIXfNZmXxNrYyEdAatx
	 0b5Me0gpippOH18n1CJwOf5dTIGR6OIUrz8O6/bpFPX9vPkikfude46qBidE+1oidwlUo
	 eRO/wfA4EJli+Wmq2+ONziXcX7xf7CaecMqdq9aifPSM9oEjJyEP5nBO1ZJWHTcxiTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GOLgXQRU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OF56KjWt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EEE4606A337
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 12:48:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EEE4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GOLgXQRU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OF56KjWt
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQPuk2313338
	for <linux-doc@vger.kernel.org>; Tue, 1 Dec 2026 12:48:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=dq0MT/nhP9k
	yrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=; b=GOLgXQRU3jZYEFjC9cei1dkPzFy
	JMlSg4o1GU3/DsJYpjIWcrPxiIEsOEwvcpYkcwGyAADpcylbiJgb0h9Ljx7mCclG
	DV50vbEnOj8IBQUoF1L0jVf7BAD+qhJpCTsxA3YmDYQV+Ij3fsTIF+2EQrpCJcKt
	63lKeChGdW4OnF6mXOqGer+hFH7RqTrUZY2NaBkvSuqD71aEnJpXGid15CawAMBJ
	aH1D9Yxhqjf8Eif2xOYHmZYON2Jpx4vmtbnFsY6DkvTSUFOI0nX6Nm+5+aQmjdv+
	0St8qr1gR2p8mGHFttA88Ej4AwO10/+kBbXrwvA7h1gOz4HyuNBJfGWChjQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb62c3g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 12:48:08 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f32050e72so2546717385a.1
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 04:48:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129288; x=1796734088; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dq0MT/nhP9kyrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=;
        b=OF56KjWtpYabHCzHUM6ewc/0RLtABlVvohGSXyRmImUFX5MsHXx0JII9e9hWKffjkX
         8yLUzLW39U3fYocuBoyALhwtmRxbFbKVJzNjtKr9DZrfqQUIP4LYv4Zc0mwX9oH1h5/O
         aL/mtTIoFd2D8yZW46Qcgj3q9amAnO+C6bFfdxySy3gfOLvOFtxL9iQJ9oUSV8HWIxKz
         H4SrD1oAn5QibUh9WUAiEZ+A7ANcoZnFkGlEov0WIV/a8YAdc9jWphIPW3ABz4I04++R
         rzPCWn+xUOyAqHs5hmTYOSsEzy10fZLVdRRR3ts/xzSi5xvR2UMO0eYwKYGqHfCeeSN4
         IkZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129288; x=1796734088;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dq0MT/nhP9kyrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=;
        b=PLw0yoDD5Qzywf2vnL7Wscinm53QGAlmMIDjNtRvoPo8HG79C67Q6+X5uGzNCvJzi4
         HmUauBBx/C6ZOi/6MdLu+Lq6rR3c3apTFeszyF+EpSUWFa7bY/JCEiJ/luqCEeuRWtp9
         VR/HEGanr2zd+T08pR0CF2EgpwnruomBFOjiYHcBu3Yyk6c9RF3ICwcFGwbF8ZsSuWwM
         oDirpeNgpv2WUjt9Lwrgm7Q4cBCs3Yh2zuld8K9x1eJzVQOD1btVdznZ4a1R30WUkj5S
         E09ZKxJUFIgtWcX+pLRgZadQLQDNqB0w3ySHWDu4+DozZrq63kQsqhst8eIFgrjZtWf4
         1/zA==
X-Forwarded-Encrypted: i=1; AL+hErGxHh+Md4YYxasUlfuz5jhFX/NKnfBO7f0W2aTVglJ5wf7HDccpB/tZSqKnNa6vu3g+05w3GyrtTfM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8eQFSawRaiCm4WpctGqaW4tZkC8DBb8+n4rkF2lJRB7jpJC5cJ
	PNykSYggYZDBhi3x7y+KiUYShKqQu30L3BQMv9YJ6+EsRWHYIcXBgJvDc680rdVUmHUegms6TVB
	wnEdcNYqjU6pwiqiSs7EESf8XYXYBG+cuIEPgle/TGtxQUGsK1T5pP1+kmoC0esIaewmn4gk=
X-Gm-Gg: AZFdTZdmnVh9cQ6SgUfTnjAO+8uX5Pgh2Ri7sTNZq8w462/rDupgmHQAIHx8zdbpEpU
	aGlP0OkDekqmZSbB8vlvmEPR++ecD8ZGZW00OoJRA0xKWo1bPIPliC+DHQzn3oLbP9qer83y2t1
	b929Yf3NFyRfdIQLFGHT2FgIerhokd2VM1wAWcKt3+vAVNfmGq9k2Bjyq4HPmw/ljlSNTD0N20p
	vxg4NrVX+KtWzCHx0u2RYAjONfsgW4fzhOSSyf6PXA1bEJ5ZJHWtnAM/aoHHv3nYHMHQDOy0+B6
	r7if45SSgqN8F+TvbRf9ybBx8etIjHrQeFJLnbqbSmlspaTgU2ZkcOm7e4OFwfL9MLa90BuUnNe
	zaISwMbG5UJyPOKWNmqlektFa/w52+wT+ICNMHItLrgrnlX2a+k928V+/mnjx5w3F
X-Received: by 2002:a05:620a:2907:b0:943:f3d6:8e89 with SMTP id af79cd13be357-949ba99cb1dmr6737493985a.28.1796129287699;
        Tue, 01 Dec 2026 04:48:07 -0800 (PST)
X-Received: by 2002:a05:620a:2907:b0:943:f3d6:8e89 with SMTP id af79cd13be357-949ba99cb1dmr6737489485a.28.1796129287214;
        Tue, 01 Dec 2026 04:48:07 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:06 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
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
        Shuah Khan <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v4 01/24] ASoC: soc-core: bump MAX_DEFAULT_CH_MAP_SIZE to 18
Date: Tue,  1 Dec 2026 12:47:30 +0000
Message-ID: <20261201124753.196748-2-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX/M8JNELp1l75
 eG4Q2el0pYoSuOK3UFmYagLE8io2AC7y0HfaN98IAZu9OXSXTnDVy9nR3fD5yJXf5b2EbhnAq2z
 ELGR0I4kQ7f2xLqJbtereePYsgbGqiQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXw0j7u9owHsuC
 /F3/18p/ZCIyam53l4T8fok+GH9hyrfAdtIdilzvjieV56Lsskbm+SuWQop4uK0+jc7PithHCdN
 Hr8ttjgC4CISPDyyVLbQJoPP8uIQyO8PuIQCpxQ6QyzIaKATyDKmZc8GozVWW0vWZrEfcaWMUbd
 jh2K+iHdLdNPXMj/t5f4ae72rGnaEOcXu+q3ewYqUru9IxNu39JaQuBSnvjMNZQuoPCCUcWWaUr
 JFHPzhD95DNAGQ2/aPNrqgtJHXMP3eFo48ErZRATbHwiURvh19gj8RNSmVdfUv+O4NQlresnUD8
 /MNCaNR+akgidC83ozHkuusARVwVWMUXG556GzT8WxS0shPkvqu/vzP+1pgKGpa+qAWJeDBveO2
 ZPFvZpkDrJu+i8KTPVOg9V2ZgACJy01lFXM8Z67eXE/Lh0D0BUvjcQPIS8fwR6PP2FlDwdm/Ys6
 MPJxputfq66VlNOaFLA==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0ec208 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=yC-0_ovQAAAA:8 a=t7f8eNB_dtoVRbBvnb4A:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: 6vkx9RGqFXsbL01pQ3lEPdx2tGueyJX1
X-Proofpoint-GUID: 6vkx9RGqFXsbL01pQ3lEPdx2tGueyJX1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

The WSA Playback BE on glymur-crd carries 4 WSA speakers plus their V/I
sense feedback for speaker protection, which works out to 18 codec DAIs
on one link (4 speakers x 2 DAIs + 8 SoundWire ports + 2 WSA-macro
DAIs). The current 12-entry default ch_maps reject the link up front.

Grow the three default tables and the cap from 12 to 18.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Acked-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 sound/soc/soc-core.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index 894a81b2d983..29b1e7254f90 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -766,7 +766,7 @@ static int soc_dai_link_sanity_check(struct snd_soc_card *card,
 	return -EINVAL;
 }
 
-#define MAX_DEFAULT_CH_MAP_SIZE 12
+#define MAX_DEFAULT_CH_MAP_SIZE 18
 static struct snd_soc_dai_link_ch_map default_ch_map_sync[MAX_DEFAULT_CH_MAP_SIZE] = {
 	{ .cpu = 0, .codec = 0 },
 	{ .cpu = 1, .codec = 1 },
@@ -780,6 +780,12 @@ static struct snd_soc_dai_link_ch_map default_ch_map_sync[MAX_DEFAULT_CH_MAP_SIZ
 	{ .cpu = 9, .codec = 9 },
 	{ .cpu = 10, .codec = 10 },
 	{ .cpu = 11, .codec = 11 },
+	{ .cpu = 12, .codec = 12 },
+	{ .cpu = 13, .codec = 13 },
+	{ .cpu = 14, .codec = 14 },
+	{ .cpu = 15, .codec = 15 },
+	{ .cpu = 16, .codec = 16 },
+	{ .cpu = 17, .codec = 17 },
 };
 static struct snd_soc_dai_link_ch_map default_ch_map_1cpu[MAX_DEFAULT_CH_MAP_SIZE] = {
 	{ .cpu = 0, .codec = 0 },
@@ -794,6 +800,12 @@ static struct snd_soc_dai_link_ch_map default_ch_map_1cpu[MAX_DEFAULT_CH_MAP_SIZ
 	{ .cpu = 0, .codec = 9 },
 	{ .cpu = 0, .codec = 10 },
 	{ .cpu = 0, .codec = 11 },
+	{ .cpu = 0, .codec = 12 },
+	{ .cpu = 0, .codec = 13 },
+	{ .cpu = 0, .codec = 14 },
+	{ .cpu = 0, .codec = 15 },
+	{ .cpu = 0, .codec = 16 },
+	{ .cpu = 0, .codec = 17 },
 };
 static struct snd_soc_dai_link_ch_map default_ch_map_1codec[MAX_DEFAULT_CH_MAP_SIZE] = {
 	{ .cpu = 0, .codec = 0 },
@@ -808,6 +820,12 @@ static struct snd_soc_dai_link_ch_map default_ch_map_1codec[MAX_DEFAULT_CH_MAP_S
 	{ .cpu = 9, .codec = 0 },
 	{ .cpu = 10, .codec = 0 },
 	{ .cpu = 11, .codec = 0 },
+	{ .cpu = 12, .codec = 0 },
+	{ .cpu = 13, .codec = 0 },
+	{ .cpu = 14, .codec = 0 },
+	{ .cpu = 15, .codec = 0 },
+	{ .cpu = 16, .codec = 0 },
+	{ .cpu = 17, .codec = 0 },
 };
 static int snd_soc_compensate_channel_connection_map(struct snd_soc_card *card,
 						     struct snd_soc_dai_link *dai_link)
-- 
2.53.0

