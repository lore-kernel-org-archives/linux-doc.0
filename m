Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408243;
	b=NNtj3LPnQ3SkXGABDUo9dNSNlbWvlFPR3LqSuBq+7loYXECuk9hlnrH7xArJi+t9AkJo
	 iD1UYa1eNQU7Yo65U5s4r2ERPt/JOsBovbn2xxZ1uOMjJu6LAKrhsD5oN3PdY/S6fQehI
	 LqPg2p/LlZbfYOKQ6QFPr0FCZ9KTraOuAv7/gQoLUSFoGtTVYo5fiU6yqWoo2K04o81jb
	 956+Imro5fGxMaF6SaiRgapW5/3RiFDCIddxwYmQh/wrTBCNkY0UlFhf3c5x8Gl40v3Yi
	 7GzyxF58xH1lkHmaBWMNSdZVigVX1689VYi+epg5L/CbxFKufmoJPLFqZnsCJ1eovuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408243;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
	b=mo+0m4euLoqIo7EWKpVV0UPfoZrK2Nir+85dItNR9NsxEjpI8k7kmY9PzeFztLwWzw45
	 3XpfUmS9HyLqK8E//M7IMCnwfsLwQKa+qWOD7tbs2Y5BUHmYJGlhtfLolyv3GxEGo4AQD
	 c5wwmnuIr4go7EBzFyEIAd/TrHLgoU4FVlSVpcVjDbPNV5oOE4wzQzouXfgIFSqcEobVB
	 nHi2ZkcTwBag/grOo/BFYhQva/e23RzhCgKJeB/XQjd2pDuk6UTGPCuvwAPYVn5oTuckp
	 7q0Wxdroe7W4x3g7gimqgxalDOJ1nd0kNx5XZsaVNInyQk+i1eETVO+8JNkl0uYYoSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JbBE6od3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UO5Vsalk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3991A60A3801
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 08:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3991A60A3801
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JbBE6od3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UO5Vsalk
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7b4IT088306
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 08:04:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=1jczA2gdxIl
	RxOZA64AsqdOa6OkN4wEosPPHptQyeyg=; b=JbBE6od3uNtdil6wxVcKS2kYKAC
	eZLoZGLcuW5bfvB80GDNnSdFUTUi6ubZ4YgRmK2DzKYUb+N4HLVZ6Y0qzwtV4ux/
	cn8c1ZA4G3OKZGWmtGAo3RtYq1cjBEeXax3GPRYc9dk+BZa20bn3JUxow3HJGH0n
	uAIWNfYW6pQrZzsSXhcbLN7ZNjI6dczbfOe84ByUPk6RXrqNVN/S+2EApB/qC5y4
	zBx91YuRXwi6XB/1wD6PThOxEYYXO8quwlU3z4ZJaMSz/seMdNvhnYUdrnJD+1Pf
	82q2lhwfmoxyQDwRwBQEwnro811JqAQICH6tc/ltsV2pJUDIbJV+x2p63pA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbqvjjgv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 08:04:02 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-98a9c848bf0so277271241.0
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 00:04:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408242; x=1798013042; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
        b=UO5VsalkxDXaFq1bbzF6cY3e59MLQ6cI2jbZzLO7c1nyBN7UOkAKzOSgFR5YmR9nrw
         qsFxZut24nWflcQJhZk/T2FCpZPshm0bQgu5i1/a5jssieI1S71AP5183WIlHmK/3+cO
         FaQjtE/prEqeV3X1X6DMvFgCA5JexqJDUOHjKX0T8rJkclyw2kRRynamhuA8vid4qaOa
         PxDqO4QdQfXKi7DF57hZ8b8fmJRHwf9FFVyrep18kT1jVng9LDpdQd28tm6yO8lYCQxl
         mycbpmAfVrah/skOYMLuSx0m/dnEuHaaokoEV2VGyLMn4R31/MjTsnSpR8Bnp30Rth5N
         qT8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408242; x=1798013042;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
        b=mkJZbsNtWDtJzcyEU01u7AQaZrqIeNXZ55mqp9WSD2+QuSsKMIkvHuRE1a5GJTX8nF
         IZO3sGb1LkhYArYkXlFGHTBEjmD1LW0mWifDHBmEYe9j8LYkC4MH0JKeAJjZ6MPA/AgA
         a6sUbDGb3G24X/JaeK6d0IqRSxaSjrDgTuXGrm5VDEq5enumGEy2gDa4WegSbt0UAwV4
         +0hu1xWbGV0MdbPX6UbKJ+IRTgDJ/S0R5cxwW+O5w2WFuYX1uiH0rhHs8MRyPhzuztE9
         0Ha6vJ3iGPY2EaxCYgBftCiXNAURpbAMCTJYZhobJENLGok4UsiWSY1l1C1L7PHBK/8o
         4RoQ==
X-Forwarded-Encrypted: i=1; AL+hErHp0j6W810D1TMvXwGMOQuZ5r/UVMMGuPuuB6ffukp1o0+VbU9RDH2UNNeVxeZApyCwuYJICT4JPzk=@vger.kernel.org
X-Gm-Message-State: AB4q+uED0BvB7yhBJaYmK0brtyZhyC52c3owYVKr4evnRzTdoGPe6sIq
	u5c/Ob0d7NTHnIjmks9qn3u7+J/aJKS1YXRXiZIyqz6UrsPpWUkXsFtM626YaSBpEhJD3x2ODc4
	JgyAPnS4L1CrJlQ7l0dGWQuuw9i82bz2InOWS/jP7X5WtoExHy24ACYeIB+5veGM=
X-Gm-Gg: AZFdTZd7EstH0NBLgbkNIOBnFWQ9a3nwN4QFDcifyQ0v+SCYt1/q32NzCcuG7t7oyQ6
	maN2qkfZJ+unAiU6F11Wb6g5PzEkPA7b94WtDqxEPmCtZcuIJnlXPplWzMI4tprtFSEaIkjijDr
	7AYKbM+fN4rgQdLcVbEtt5xPy/V0dRvTzH1donMGJS7QZMh9EJ/8C5n10crvPLdBetuQ+/4xvHs
	UJEUe2nhM+xiMGh3Y20VdY1YrlG0/y0vcGVti0Nge5t3KEXv4ZNMqSmrzk8iHm8EesqIYgsJ1hM
	DFZACaT/m1UDhj+ZQjy5I6Ye1qzypf2dBvngZrim9ReDW7GOqVPh+mJ27032RRr5KuphCaZV2pM
	KRRemHnG9TMn85zRM8ujzUtswX5QJptWmW6I9BwFTTOv0PxMdfzq6KwSdmFFF6zO5XAZIxwG3Wp
	4=
X-Received: by 2002:a05:6102:3e84:b0:7db:320c:8f1d with SMTP id ada2fe7eead31-7dbd25a1d94mr524555137.20.1797408241538;
        Wed, 16 Dec 2026 00:04:01 -0800 (PST)
X-Received: by 2002:a05:6102:3e84:b0:7db:320c:8f1d with SMTP id ada2fe7eead31-7dbd25a1d94mr524531137.20.1797408241034;
        Wed, 16 Dec 2026 00:04:01 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:00 -0800 (PST)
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
        Shuah Khan <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 12/25] ASoC: qcom: q6apm-dai: add S32_LE format support
Date: Wed, 16 Dec 2026 08:03:10 +0000
Message-ID: <20261216080323.19893-13-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX2E4hz4z7z3CM
 I97UIzF4kDqO2NgHYNJhiTN74ZZtqQZGio4lQqymHTTD0qewYvfA/TDa99oM/fONWJVaJZR+T8S
 kXc2yhctfTE9yDPbs+EWNGvkGDlcpF0=
X-Authority-Analysis: v=2.4 cv=bb3+w+PB c=1 sm=1 tr=0 ts=6b2245f2 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=0GeEMZVGUYcv1euD6hYA:9 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: RjQaduSeiJiOWMhSFc9wSRfEjXWVjqCb
X-Proofpoint-GUID: RjQaduSeiJiOWMhSFc9wSRfEjXWVjqCb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXzFMLXkffiFmW
 4ASbYDVc+msK0SKqzec41xeWl8xxzPcBG5rpnnPA/Yz82vq3hW//dwd2QG8XvLinfYoGqe9CBC8
 GjavW6jVE9uM3NKOxv0avffwaOYi+bm98qJ6TWiHrRvXpslZIoev0OG3rCy50V/jhutTAxtqEWk
 VfQXVq0i9VEbQJ+plTJoBFKZRckpa1Rd975BGpDHYLEZxqOxtdNlMoQ7p4YFbYLjqYL59MLpr9i
 c7bbLKI46a/gNji0mIFfl7hZg6aGoxpGbZk6Mb6Klx/fWRjTYkPXKdKkGNBbvQnaNH1pgoCiXkY
 8mDJlYr50VzOqjP1paNXf3LBgaFzd7WDz7u2U9hPFc8YiMgfYttlaH8x6qMUuLHEv7iKlctIK0k
 oEuKI6Sd2M89MNGU1sLeaZUstFffVuId/VyR7GdrUB/RarprIxUNA/mH1KvO/R6Xep86dHczR33
 0v8PCE5wX2ettK+XDpw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 phishscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160031

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The speaker protection VI capture carries one 32-bit V/I word per
speaker. Add S32_LE to the q6apm-dai formats so it is not converted.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/q6apm-dai.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6apm-dai.c b/sound/soc/qcom/qdsp6/q6apm-dai.c
index 3d667d7c612e..f7ac0b455b2d 100644
--- a/sound/soc/qcom/qdsp6/q6apm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6apm-dai.c
@@ -205,7 +205,8 @@ static const struct snd_pcm_hardware q6apm_dai_hardware_capture = {
 				 SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME |
 				 SNDRV_PCM_INFO_NO_REWINDS | SNDRV_PCM_INFO_SYNC_APPLPTR |
 				 SNDRV_PCM_INFO_BATCH),
-	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE),
+	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
+				 SNDRV_PCM_FMTBIT_S32_LE),
 	.rates =                SNDRV_PCM_RATE_8000_48000,
 	.rate_min =             8000,
 	.rate_max =             48000,
@@ -225,7 +226,8 @@ static const struct snd_pcm_hardware q6apm_dai_hardware_playback = {
 				 SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME |
 				 SNDRV_PCM_INFO_NO_REWINDS | SNDRV_PCM_INFO_SYNC_APPLPTR |
 				 SNDRV_PCM_INFO_BATCH),
-	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE),
+	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
+				 SNDRV_PCM_FMTBIT_S32_LE),
 	.rates =                SNDRV_PCM_RATE_8000_192000,
 	.rate_min =             8000,
 	.rate_max =             192000,
@@ -784,6 +786,9 @@ static int q6apm_dai_hw_params(struct snd_soc_component *component,
 	case SNDRV_PCM_FORMAT_S24_LE:
 		prtd->bits_per_sample = 24;
 		break;
+	case SNDRV_PCM_FORMAT_S32_LE:
+		prtd->bits_per_sample = 32;
+		break;
 	default:
 		return -EINVAL;
 	}
-- 
2.53.0

