Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408228;
	b=JW8opUaNGHiY1gwGRFA7MZD96G0z0ZLqfOyoFMip/ky93QUFx0zS1aRB/KkgRthKxD1w
	 STa2A0li5z8e0xlX//OvRnKXI+si0BCS0+T+XHpqKfLPfOXGH7I/aTDp+raSOdCQRRw/Y
	 l78/q/YxCOd9+M7tWB6OZlqLHtDJJ+PUy2NtsDoWS6U4dRIKvsyyy62RZJ917kh2Nyjag
	 4a7slXZF3OBQqaeYnjG1kZeg0cWexoUdpvAP13iBGmwLRHJWgSqe9sGsUxvu85SoRC/cl
	 1pc0J6wb3Xbeg4lJ5IWHSH8XZ1jkZjKVj1F3zxPpnpsOQ6t2k4YqTqHGp1fqSiGhb/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408228;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cvoyFHCkQvOkxv7Ovg6VDr6iqQHbTOYk0QIrVD7JIh4=;
	b=HYvYBjqziCjOAvC6QGg8m9PUTB12hVRgtJdzQWpbKTeE60SlLdwmXThlfpNAh8ff2bsr
	 S4OCkJMjHnR0IauqB2XKTdhgeJA4r7QFCpRCEStdgP4qe5j32QyrBUuNXVrFSlbJFZ+7s
	 a08c0zMEDuAsD7pFs6C406gXhkkpOAXnUcHZgAuofJXLY/mn6VSojiYSHXvaQgrOnRSSX
	 EinLmUkZNcwkIBeQ2n1EuhXrNJepXC0FixXWm7TxCxyj06uQKPMy0Sezlft80DG1OZSEP
	 t8CAqOx0+D8NCY/W/sHBTxDZaDwroq+dvi9BCswbqmJvrXlTzGx5gEDs7zNMMGYvRnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O8nmFVQq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gBVrdXAf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2649C606A334
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 08:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2649C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O8nmFVQq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gBVrdXAf
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7hjNa1573636
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 08:03:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=cvoyFHCkQvO
	kxv7Ovg6VDr6iqQHbTOYk0QIrVD7JIh4=; b=O8nmFVQqQ9lcV2REZ8q1xmov+Ad
	MOu7zKs9se2D6Cx56QjuPmDYyGap/rhpIMd0btBXMdimRYLgtxSrJJFTcBqJk6T9
	yu9guIJfyx61k0Sdezt2e0+lWBj4crCJ5bsBsii5lydPrs9u5p4gRr+ncDXtB0IR
	eMDnIiXWPByz60EY+QHtSopCkGm2ugCScDnkDeHoE16OxaeOr40VSjWpsqwxWs4t
	Dfvd4ReP86pTDvadVw4o25WprHqshWRAb/FVj7T159AB3L+MbZ9jRMnALYa1flWn
	aghVBJ8U/h2paVCW1LXWG0sGVe4LhoRyyo4E5vpFfgmDP35bIVwhAwz4tNw==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8up7f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 08:03:45 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a187274d2eso3522241.0
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 00:03:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408225; x=1798013025; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cvoyFHCkQvOkxv7Ovg6VDr6iqQHbTOYk0QIrVD7JIh4=;
        b=gBVrdXAfypziYGezOafJtVe4FyUPYfnW7pQI8AoxnrTR6CdTlb8WvHIHHLfYgY/W8n
         CIovrHskaA+XwUzI8nQYBaqT6hdhurHZ2yiPsJp15SYHn3Lc47ijYUlXlnJnH8koy6HD
         BPlJD6nlMh1EYm64EzUKS7Ye0Xst79tlb60WeN0k3mePQZMfSGSrJG/jrJTnnywQD8Q7
         gjren/G8PTVKIRToOiUkh8AW7KPb5X6R8pbU+aBgR01sasbjEwfWDthnSTbzsgVrD7z/
         L3/FvdJqqaWh9mH65Bz66IxW9BKZNCog/sCCuqOxh63t3ZT/dsIYU+9JsEbaUuoOsjHI
         x+Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408225; x=1798013025;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cvoyFHCkQvOkxv7Ovg6VDr6iqQHbTOYk0QIrVD7JIh4=;
        b=UTqruvGEB9rBD/J5Uda+DNdFI6dM71yKLF7/Lriuc0nvTdXCDdi14NiJ4NMYo0Vqr2
         MWHnOgYG2XzBW7Sqluu7gEpD60R9k2Rp3Bt56GSSFmIrQfaIGxyZX2M3+esLCoh6x2tB
         lGINPrWe+jTpxAdelVgMnBnSebWRogW/7gRhBlt6bmhKMijjHvUBTBADg5+4tUiNWe+S
         vEgchpfgCeFRO6gdMuStInSQhIWJEq3B8FLptVbNPP2wF4xegm0RaBI7s2pC1teb2Hmu
         EibHuAQ47ik9b4WFHXiWvjeUw4kBn5qTNLYaWr84GvxxtMg7DxPIE/Czx3VEwy71rNFk
         XHbQ==
X-Forwarded-Encrypted: i=1; AL+hErHqskxTaPHd64j6SWAbl/UjS1xrzF8l50o6DccZjluyMsGh4zj1P1U7abFKxUm5U1S96ixrupxxuW8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbiZHGYdWbJ06pjP45tESZkCajlV2Qy0pYilybBSGF0uQu2Beg
	DSnf7x+UtLW5KxltRE7t9gLpxxhq/szTZOD9DRITpA5IrR/agiRt5CwMHnDLZ/L38S4H6Be1u6R
	82LvuhgjRMViDTK34B649wm+mxXGN3BnsOkB8lVihljGB9yGxg+zt/J0TaIEHTUs=
X-Gm-Gg: AZFdTZfv6ztSJot2anlbdAOtebDb4jLsWMhSIHZApmZslXonadbtjZZIH6IyFonXqx6
	4V4PLc0sFPD2TgaLLBIHZdLd7QZMl93ViR0fpKHN0crItqEGQoSnl262/Il+uue/+f/tEMq1lit
	4AZWkHXwOJixCuTXL7qKnAQQl/EIEk/5I9X8YnlbNE0IoHqZY9mNbd6g2kHc+/OVVozeZX5AA75
	rRDtGT1k/+zoWXR8z4+uAhHuPECo4OHK5oYI4SVA2ueB72C0drBrAoz49wTI9OYJdL40qt6JFTL
	RneN+5Hi8yjtgceMGfMrmedlvWAyVBCI43TAxxW3GHEtHPBQ4mIYW42uLclBbRRBAypn6UmNPke
	Lmjd6gGj69f0kYHWpGnNEQp1NdkCbc3UcRUYQ7GVDbcbbfs5fuxNAjq+hzrp2l5POhjx+Hf4Jwa
	g=
X-Received: by 2002:a05:6102:549f:b0:7db:29e5:a6e5 with SMTP id ada2fe7eead31-7dbd03c32f5mr989109137.29.1797408225244;
        Wed, 16 Dec 2026 00:03:45 -0800 (PST)
X-Received: by 2002:a05:6102:549f:b0:7db:29e5:a6e5 with SMTP id ada2fe7eead31-7dbd03c32f5mr989092137.29.1797408224806;
        Wed, 16 Dec 2026 00:03:44 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:03:44 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 01/25] ASoC: soc-core: bump MAX_DEFAULT_CH_MAP_SIZE to 18
Date: Wed, 16 Dec 2026 08:02:59 +0000
Message-ID: <20261216080323.19893-2-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b2245e1 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=yC-0_ovQAAAA:8 a=t7f8eNB_dtoVRbBvnb4A:9 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: vOgaz4DwdMqhiNUMyQWsfi_JInp2IPfu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX39bHpcMvXuIe
 N/LCGGe7D6GNSBgjL7VX0favk8mkFLrTEJ+2P79wFNtZfnBfScvMy6Xwc98bNzKUoainHhyRFkR
 3hZOF94mQsZlDBXoqaQN1FQFlFBSqVU=
X-Proofpoint-ORIG-GUID: vOgaz4DwdMqhiNUMyQWsfi_JInp2IPfu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX25dfyR27bAvJ
 GJH7pjzl9jXxVPFds7IKH1tpY8HlybxdX3DunnrfqWYVznMc5bkpftCuEYydfgmT1yb31yKUOzA
 DAcpL68X0Bqjb5jboaTQQFSqyMEOP7WjFkb02XRXovPHxbQX1J+eMXLEuUtB02Q4CKHJPya557z
 PHFG0AVF/VGWLFXesWcAW2z+JMSME1HC4F8QmaJvO6tMOj4pH1yiBpR/hxbc34kVB+9PK8N2AuM
 9c3lCb5rg90sH7Euuj/Kf/nh36bi8+vUf5JJUm6goYpdUAFh3kwg+yicFbolL6sQWQDM8V1ydsZ
 x/xGppkLKJrnd7eMeRbfPxrALS6bT2lvHeJb24n1xEXK5TcGFDi29b/+XTtvhJDsW617k2XJ1+K
 7d8iC5gCEKQaPTIYW7mikVFbfKxHBNrpwZLgJi7H5JMWna8CFKQ7c7ZRHVFTPyiaczrJULeyZrB
 FH2FPkHZCE03fMEiR7Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160031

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
index f9223f74b001..4456dad17cc0 100644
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

