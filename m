Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383889;
	b=zGWOh5S9PVIcL8F/Vdlt+4P5IlCtVTWC3DwSVYjbDLMV7qwIM6pOHHzRRqN0g1FHwhZW
	 V8G40ct7kknwnp1Ao7XWg04fK2/EGXHoml5Qh8RsUHbZS1Re5v9CXzohlYndk1x4Liv9X
	 XVGj8OWaEkfRaDKmGpFSaz7by0uhrOGwF++I61httWFVAKN3YP4h5nbtgvQV0pNJPoeHK
	 3ucKG6LDHRVBNqY0J9O3Sfi5krXVJXh2GSpcn2hufNYtU2GWzU2eYXx7l9EOMiQOhdSr0
	 PSwYNQCWni6VLQguLcgQgLugBZD5zhzylUNv7K9slxW0pnHQnoVPsE8HZUbuK0R7TDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383889;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
	b=30BxRsMfE+PQBRJqef+il/HuNTXxEbMhsZP58+7P3ac1CnJ6PNw1XocvnYkw2P0/wyAL
	 1ko8gKt4ou7OE0Euw/MhHvtv22atSr3Jko5ujaRaEsMRCsLleX0+bE5BdhjA9JdZo/wus
	 e9wW1PhfseR5AydXYFZjxWvTjLOmahjv2tURVt5fjRz35rni5EAGP1WfBeXWD6iZ/uqku
	 FjWPdAZZjGzeNvGz1QOHUZuYApqnYZko75BdmbE8Ka9Zm0syk65fjmVsQHiTGMzATzjjO
	 IowoGnlZWqfkPBiEbJDUkSzPwvg2IiA9AMKzfAmsCOUx4AJJ9BHAbRNl+dCtCHiwXLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WmKtAPCV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kO1gL3yl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5523606A682
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 11:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5523606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WmKtAPCV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kO1gL3yl
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJ7pa2325823
	for <linux-doc@vger.kernel.org>; Fri, 4 Dec 2026 11:31:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=HIb9xlJIhjI
	9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=; b=WmKtAPCV6psb4u9Ekm0AdSVgz2+
	I0uwODxmiF/7NAnFqgdlZVMfuA053IEqJyxgxljRXkjoSMK+acZmooomUscl5uo9
	desWVVvT2dtKzy3fW6ez+6vBRrEZbUtF0DQsYeypVou0SdXCLunoHIXsH/H5E0e3
	kNxJnYcSoiE/eLNTfIwxfU/2mzI+CymsJz6w4LJSVFvNHK9LmXFHy6plputIIuEp
	5jpz6SBclQmaXjTB2pQVDte5ClBcOMBEZj/fcQAZ8HX6Xqk2LXcVGIdrB3ETbM6F
	buBwWdHAD6SoImeV84tqasozA9TvalTOXqI+qTNreY6NXpmjGodfRhbQ7tg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq8nh42x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 11:31:27 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f37c94ceeso368207585a.1
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 03:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383887; x=1796988687; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
        b=kO1gL3yltybdvZbFACGnPt6pCN57j+jpKFxneM7GRxZOIA+WqKPErie/atV+t9G5Yo
         a131mLcuszyiv3ObgaOJIKMVfbSnJ0atvCypJ9cWMUtBBda35xR53/nifgx/XRWm9eE9
         L7H5T5DTGX9DRck3Gxjww9aq6E8jrzZX4C9udOXpmprjl9+93AMop+k1s095mSQS7r3o
         ZZp+q3dKkBJyaMH9f8MkWuj/xw9QC5KzcAm9QkL5RmLHue1nrhMYGBy5Y9G0Bxih6w+N
         m2DGFCKOx2sRtRnqGdWIMKTnv39HP3iNy3LcLGs63AyxuzqX7hWAeqAgCsSteieW52DS
         vmng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383887; x=1796988687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
        b=BGGdq+gXv1d4WFt5NHQ56voWmjUApkmv0t5dkrxY8FoYPKfS6Mf4DodzPLIOfCrbtc
         DBqVzV3BP45na3O2678afkFVhW+e1JhGbtfI2Bm+HHQco16upucY01VHpIvoGSfykvG2
         BCLjoMNY9dfEuepFyly+XYEwJtamI37qJs3TxM66ha5lgFvj4zIxNkAtqBcbwAb9QE1F
         MGanwdu3myenjYCSGEfTgJG5dCfnBlndaLHvYMBaGU7c/8fjqDrfWoa672kXmvqlyTKa
         NCZ4nmYPvQoYoFxn4L49sYH15jrxUMH74UVqjH72VfzBcYk12CI7OZstrYL0i1F2sfsl
         Ug1A==
X-Forwarded-Encrypted: i=1; AL+hErGRwzEVqPdD61MMM9eIyS2swTVLaY8zVAjjIa2Mnn1C7ylTCT4rY6/3WK61D2Ho07SPsjs0Xf6/afM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9raeQ++oqKeIgiilVLUbFBUAlQMFAitRYx8FlXgL0EPpbo2JJt
	IIgIpnQIq9vONjr7Z1RM3A0wVU7TpkBp5/uqTIClWM5KYdU31HHHjMsRYJKyJfOhI/QEqNw7YrU
	9CB8Asi2Gz6oLGnW73rT1x11Q2vuI20qt4rC25295F91toA/4vmJS1QzY2Tve7D0=
X-Gm-Gg: AZFdTZcaw6822eJ6xLf/I4gPoRSHNvjVzOMdnKJMFl8elV3hLH9ma12kopC/ICCmgYf
	+slZNjte/5FsBEXMLwxz1mNPJi0SkHaVlSf6yzq+Ho5CvG0O5IXxMQTjkdnjeiIHnF62E92fGp3
	oM3Kw9zojr4i4baFNfMLodXy1ekEGOo//mU3sJ31TA0BiI+HPwuKVNiJ9uRKcQ9wWWm+s36Qe2v
	VNKCPO3mGSR6ybYsOtHekLVgt8CbaXq5tVgZF2zn1nky/dRKyKAe76nEkzJ6/rWmsiG4ojnzu8o
	Kwe1j1F1CBRbsaElbT52q7A8WERKgJ18opLB1rDa9NdypX5Qo6Q8/vWiOG5qiXhQoqfJB7A47XD
	WIRur7j6I2+DDLW+aO/uq5BoKlRrVBhodYT4UdzhVHof0r+xT5KQ7DpJd6+g630/q
X-Received: by 2002:a05:620a:6191:b0:949:70c5:c0ce with SMTP id af79cd13be357-94a722d2df8mr827719885a.19.1796383887280;
        Fri, 04 Dec 2026 03:31:27 -0800 (PST)
X-Received: by 2002:a05:620a:6191:b0:949:70c5:c0ce with SMTP id af79cd13be357-94a722d2df8mr827713185a.19.1796383886681;
        Fri, 04 Dec 2026 03:31:26 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:25 -0800 (PST)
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
Subject: [PATCH v5 03/24] ASoC: soc-dai: export snd_soc_dai_stream_valid
Date: Fri,  4 Dec 2026 11:30:39 +0000
Message-ID: <20261204113101.1141644-4-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: DMQBaBOQL_bzqCsKrbOg6TqCbria645l
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX7bTlIqXJPKMZ
 17kTw/JqIRhxjRZ0Fe/HrqPq/tff8ErWMV9nV6B7jsTlwjjYkbeoIIUnLRjW4q/+UXsm0xSDUU6
 Wm5T/Rofo1yq4JqsSlYw2eiBt6yrSMw=
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b12a48f cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=cE0UM4t--Vybx2cbpv4A:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX8GKiNXHKSU0W
 SQyBmCyb8GzW5o9/EQoEras9INmC4vS9nFkwLVWb5dP4DrpkP7EdnQTHJYQhbfDakghhAYvATdd
 a+kHgjQQxau/FoluBBeq/K61QieKG5LhpSRjD0tDQxIWkQEkhBFSTwSpwVh54oyxeGl/LTfDkQb
 jU33Yvqr/yc+FMABm3u2NhvugM8QkwgRtGrXxZS7wsIyb2sJjARiP79dcQutE10FkGbQdJ3zWkY
 3+iFB+PAB1PZAVwerA/RH8y9bep6QnEleilFNrciVhLT4oCr15wRoWKfgB2tZv1EOtNTHfaOdUO
 KzvRDXx78VEgGioQREQnPLvjTjCFanbMwY+SUqIAHLS1BCdEowuS4pTu87nuHczi3yLkvSRItjy
 Zioi6a3jZaBtCs+WsyZ/RUJUbCeNevcGGI7tq8KQ71nPtiy/uKAvRgaJi5+1KmzdzuYEeXUqRfF
 ViZc4Q0mfM9goR4xOAQ==
X-Proofpoint-GUID: DMQBaBOQL_bzqCsKrbOg6TqCbria645l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 spamscore=0 clxscore=1015
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

Modular users outside soc-core need this helper to filter DAIs by
direction (e.g. the qcom SoundWire machine driver, which iterates
codec DAIs on a multi_direction_codecs BE link to handle each
direction's stream runtime). Export it.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/soc-dai.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/soc-dai.c b/sound/soc/soc-dai.c
index 73aea7291fa7..8224f12d0fb1 100644
--- a/sound/soc/soc-dai.c
+++ b/sound/soc/soc-dai.c
@@ -706,6 +706,7 @@ bool snd_soc_dai_stream_valid(const struct snd_soc_dai *dai, int dir)
 	/* If the codec specifies any channels at all, it supports the stream */
 	return stream->channels_min;
 }
+EXPORT_SYMBOL_GPL(snd_soc_dai_stream_valid);
 
 void snd_soc_dai_active_update(struct snd_soc_dai *dai, int stream, int action)
 {
-- 
2.53.0

