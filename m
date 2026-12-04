Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383886;
	b=bL4z0eYTZq+7s6DQcDhLOyHdNgRvMH+Ja6uTASYuxMcr1W8RFlip0Um3DCXE+0jQlkno
	 pUIrJharr8CXo27N5nE4QUfqm6VErGmRyFzacolmJ/Jh3Ygwf/H6xBi12pKQ9oYTGpQlk
	 OZMrCvFmzjKz4Jwu5VggEGpzSm4j207UHiuRdvG6KoVlOoUI//rfg2W3JDGX90+1smexB
	 ZApSn4WNuARe9ujs1BabIV7q89x4cMMPQAr/THs4l/j0v3Cu6QgkKtaBNpamgkJOBf3up
	 1uTbqpD1iOPiQNfpgPzlH6CNGfkvwUqrCasAuATDdmZqXJAjNCUBWovkzUir23Or8LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383886;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dq0MT/nhP9kyrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=;
	b=kgyRFiPC+7/0HtUG2UCmaK749Fbx2VsmmfX1MZmesPDoOpjOnMtosIUlkGB5fqvQ3tuP
	 XSLlyaKuXmJMdM426PBQXavRQxse+48HTMcEOoV6oZkkzh//gwghl8JUJx3pxt316kP1v
	 2dhjFCfZT3nzXYuMw/stzciUzkJ1ugkjGz5zXsFOOxSirJSLIJPSxtM0zV3l3+d7sW4+Q
	 u5AXrsRLAmgPd8Rv7s9LWkihaWL48JV2Evjij36j3dAaCDAgGPBNHgICaLj34y2/MPbnI
	 uArlT3jM6fQ3v0QvgBqNn/CHTvMiE0vGR+m/2dOKdmUFf2X0993E7EUNA1hef5kGbrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BwFv4fjf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eg1wKWbg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F1A2606A337
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 11:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F1A2606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BwFv4fjf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eg1wKWbg
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BIrxn2325428
	for <linux-doc@vger.kernel.org>; Fri, 4 Dec 2026 11:31:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=dq0MT/nhP9k
	yrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=; b=BwFv4fjfVzlW+b8mmcEz5LCR0T6
	rxXzBPdeHk2AVOx/lvWj40iATTLIjAKnGBdR9Z4qXZnajG5P4CXCoAoRjs0E9WOz
	dEGREpBjGaN+pJFgnbJV+o/k5NxUGNJLzHQbZYlLEWcqL9Cnfnj2vN/DxJoyXVS5
	2k01s2cQBD4S2/J7qIbuxZFHjrRBT8cUYZXRjpL2kvHIkPhPMtt2PZRQXoBa1cjZ
	GujUo5KGJ/+BzBB2CVBey4Npr01N6ea3pnMjD0nbRbZmn/aSSYU43Zuj0JuYW42Z
	955RmagcSAlLDoXWxFWsZGogpNlWBqSmD+sdtVChDvB7orv/vDQPB750fcQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq8nh42g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 11:31:24 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d57f6ea49bso142071137.2
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 03:31:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383884; x=1796988684; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dq0MT/nhP9kyrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=;
        b=eg1wKWbgSC0xsK3auwbddGnszTnW2p1Y7wWtJt6i82NwQ7r9bsDjqPhC4pHUnx36ai
         NU0C6L/loVJU7DzCuP8wKp5T56/L4LyFjageSQUk17PFvdBTYnoWBUq0lPqjxvt/0edK
         rXNo5KfPz6sx0ty6+JBnLHzLzbwI/9sW/lc4/ArMxCua/Yi/dMGWq/RPDTeKp31mL9y/
         Il4JmC5zdzBtwa4U1RV3NBqHTXvx7A+nXd6a70OR01Cg+0Nt6k2KLrr1GAYYW4+TAMSE
         GGrzyDwEQEVlxwcCE+jlCpUUDKlWTAHIo3g4VFnsPsemJS7JDni42yd11sFqvTlLwcXc
         NASg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383884; x=1796988684;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dq0MT/nhP9kyrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=;
        b=fc5tuhhGiBwnp9XQnfkZN++IS1uv1lyr8h3jF0eprbt3pMXnzJHW6vyTEuip9PijGL
         nwCJUzGNyBZxNaRBlgIpbXs6FbwuruyjMdwMsoOfRNal+DwPgHhy2UFKf7/L2vK+YvM5
         FvXJf7RnTLyQEEmX2BpkZ5lTqVQrdurpOUess3r02G/k09xu6sDj/RCP2kKz6zOvIMIr
         51FrpVj0n2LzGILZKhlqrHgjEc2rbQSXIw/KppWfPxI+8kdC+9q/LfklzoOrI8SqL7LK
         VoUF1DQ0Mf2WWOkO3QCoZ0dNmXf+TrxMWX65b1aVfgVLY0sHk2pd24RDBW1f5PHbrVKT
         uUYQ==
X-Forwarded-Encrypted: i=1; AL+hErFojFPjCd3sKVhfBA1epZwpgfmYKbM0LeE685IVptetuVO8QNVvvPQ0ly+WHKtb+LXPHyb8BTc1AC4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kzsJqBicOxohxObWLVV7pZ4e9M/6PPuZsD+4T7aNKhCD5gGri
	hflT5x2tnKzvweRINUvPimzkXuO6eBYT8D4X86gvYFC5ez2m0YUiYt40aO/YPm5Nb4kcvnHHxVN
	1iBpSM/yfOyFjTwkhoXQHMPKS9CESS9XwmQutooLtL/W6LahAhBlA59Zdc2hJW3Q=
X-Gm-Gg: AZFdTZenIjR2AVmJHABLgr9vrLzRZ1nWOv2E/ChBxftGiXdx9tQSzV4VSF3KqmoDu2Y
	tCTBMHoxBlUAt+XPP4HMFLZHTOMTCNxnqi1X8G/CaMghkitW7tfjKQZ7lKyIqhhVOuKHLZvy0/n
	YfE2HnUg3DmSqN0hwitfbhh7WMAAVx0OkwWY4y+ojWhPa8ESrm4hFR0Gwe9qeZ69xrvLNxHG9dG
	Oqq6bKWFqCS5mT+61EOE/SZVkKuprvgohCc8fJ3KCp3l3Lg4LuamRNRrXzZqKdpEVUexb9AQbg/
	UOLlsd8LfLvspUR4TAkgTOAh5lfzSu8/gPxImoM6RQ80nGPsaxmnCiV4iBoPeX1awQeFQWFStGl
	twXsEjzo0R9i4pshG7nS9HJSDru0xYaBy7mIDv95DMjmT71IiLF91SJQbriGEd7Sl
X-Received: by 2002:a05:6102:644c:b0:7cc:1a41:20e7 with SMTP id ada2fe7eead31-7daec740ad5mr1087836137.7.1796383884116;
        Fri, 04 Dec 2026 03:31:24 -0800 (PST)
X-Received: by 2002:a05:6102:644c:b0:7cc:1a41:20e7 with SMTP id ada2fe7eead31-7daec740ad5mr1087824137.7.1796383883680;
        Fri, 04 Dec 2026 03:31:23 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:23 -0800 (PST)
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
Subject: [PATCH v5 01/24] ASoC: soc-core: bump MAX_DEFAULT_CH_MAP_SIZE to 18
Date: Fri,  4 Dec 2026 11:30:37 +0000
Message-ID: <20261204113101.1141644-2-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: CotZYy0jzGq_hEahY_yWAeOybUadBJXZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX+zrBMpi/eqp/
 uudUzIs7LTF8qARL+VJzBXwCeszqIk7vzxUcFGhQj3546tbdlKqmLvjl66STJQ+hLSn8MlTLcGi
 TvW0mf30vu6TA3LEP0YMsfpIJiZiMQU=
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b12a48c cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=yC-0_ovQAAAA:8 a=t7f8eNB_dtoVRbBvnb4A:9 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX3QXs03W2jcaM
 ac5TGuRJmdixc/7Xub+Xfk/6UKeOW+9kbNOgEDQD3CqIC6wH3a2Gq9WF8WGrcNjdsPkE35HrOB5
 pSv2GP/t1bST/Ota1R/OLU2dNg4iYdILLKs/Y/InPuW4OP1AiemQBdu2aiGNYkbZCMuZ+gd/XvL
 v+a0N6+GjtwcYhxz0pj1sueTW3/gtt5vAQ+VnYs0qlOWbrSaggK4KEJ8TCTGd2x6HY0y6UkQdtH
 NyqbMypTtSNIKQ6hL0So2uvJG/roOXKPW76Ei1f9k+xAF8sqF3z1qehi4W4+1h1coXyOeFyAzO3
 Ux8U3d24TsCV7iGwQBx0W0AlYmsfHtgy+tPXyalHZURcdGUsb+pqqhiuAGAQHSM9xUwQRWiy7sX
 /PbEKyfbdirf60L+t1NpwJQtHy4V+5xswruKvyp1uSxAVf6ZxdW2c2wAMXcibITpJjBzVp1enjf
 hSXZKkhaEEbNi8LoFMg==
X-Proofpoint-GUID: CotZYy0jzGq_hEahY_yWAeOybUadBJXZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 spamscore=0 clxscore=1015
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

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

