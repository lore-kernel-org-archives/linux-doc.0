Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408231;
	b=EeCrMCoBgdDMsmHS7ZTkUq6jc85WSfbDU8fudyQPKRSxv/QofVh7s4Odk04yBhJm5r5i
	 1hTIGTqjLPtCeQpKmQNAO/Z49EEL8yZhaNF8bNHTuaWiGLJc/DDP7IVbkmR4c3BtM+iq3
	 jeQPp44Pdk7mYywcwXjN3egCCVHw43AtJSGDUpXPgqNyN2Gpm0bDHohkVrMcdka4TgGTv
	 8SSQ465ykppdgY+3Cw8Zvo2kpTBLpkcxpSivn9lgVmsmlVkAA05W79SxBVtOW3sb+n/eT
	 E0RtevV/URUjETZnEL1/EAOrlVWuAPe6EQphaRwmw5ANKtP8dZ3758qewMUmGwSckkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408231;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UnvI5gRP6W5+mOM3togEdPtEBHaybySo2wCE5nU7Xco=;
	b=A9lcF+xeOGr76hU8c4z/tkrbBHEzppIRI/s4ezDCbcmjiDcHwkpGQm1bJIAznjhKLzvS
	 SgdXyxR4UPoAA41v50FB9hl4VfcYZn6Mjb0k/wiSa/9XbGBz18ejS80PRF20p6xBWp6Hk
	 lrBNGfu6jcEGa/WhRjP8DAlhmnCob8oBd8eGx+9lkLGWR9gmw8hA0rC4N9RqXsWWOhiNd
	 KvTgNS0Vcs+UQdgz+lv+1lK8/lKzgK2uGRq53dSWkHK/Cl8zkkRXy9ngtdC+pIQGiQNjJ
	 oUdoy2ojyYuJp+7KErgFDEdECpIBuvQ2armx5QM5xKkGDI/4f+MvKipcti9iaoPe58Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FZnoenB0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kQOinfhO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9255606A327
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 08:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9255606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FZnoenB0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kQOinfhO
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7QcbC1744287
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 08:03:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=UnvI5gRP6W5
	+mOM3togEdPtEBHaybySo2wCE5nU7Xco=; b=FZnoenB0SCTdDiQDNoSBQN1PA75
	OCDku3qCEjNvo6JF8L3YL4Cf+zF3RSOZePIomCUqR1lHmwtaegh/wwTvUS8DM7E4
	hov2THMhvRqxjwTfKQ4KhOmEqnCN6wYWejCtkTFgCW4AIm3blRLgI7Eg0SfxZ3aK
	ELxX3kEfbT9qlIIWxHkNaAVILtnLntRuJeXkGX/3SLdhheFrm3D2oCFpW5Gihybb
	s/X/oW+kmtB0YLKjCvEyZkARBvpT0riXJli1A2xZh5pdP1NpkpAljvECP/2dUhwQ
	JTj1Xh2xdWbV4cCClr8wOfZHtlzFJyWjN31pxmLjI6EU1dUB9J7axJJ/3Cw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbcftnat-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 08:03:49 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2ef6a9f18so1228184137.2
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 00:03:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408229; x=1798013029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UnvI5gRP6W5+mOM3togEdPtEBHaybySo2wCE5nU7Xco=;
        b=kQOinfhOISNcUk0VLNFRB1hdTbsk27hIrsUNrJwH7vL2V3fWvjWXJ5fsVGYaE6zuxc
         WZ8UVK2bQ6x4IEEPc+75Nr6bLEOm3y3Vmq0YtbphcWt/ZmwS7E3+Hz5xVbTvPFuVQzuW
         yFJLI6ckge1tqVecF5kNoT/H25n3agYGulPyY9vu2KfshkaE2KaBjLgasAfFP7TPIaOZ
         8+cj1N4sIHuFz5CUIyJy9VTiqov+R7EnlDs9pgHJpVRFrRE7lCehCsVwOWYPOYhBzeKN
         NWZgYso05NUHpkvC1EGRXF7gY6qucYm2lozzmr52DKdCUmforMfLwAwLeIYByNw2lKfC
         DSCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408229; x=1798013029;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UnvI5gRP6W5+mOM3togEdPtEBHaybySo2wCE5nU7Xco=;
        b=GUtXIYEdC4vTSbMYwrVohAvo0+cSFTl6TXs3IlVBPpL9qfqV3YNRl/DnoiJeuUqeSf
         cuNegD1bKl31bau+FLTTXGnhDXsFJo7KprDAzksHUr7GgBSwyxpFRCE50vzmp0ah6PAT
         1o4EW2tW+nUqgDlNJZna5RkzTEwIqNNllJGDulVACWHXTupzFUUUbNvIDTb0eU76c7Ga
         ZH86FV3jLde6ExW2McVzopufjGYDhSbChU2MY67SR63E6CtFj+II9q9mnIVcbhNFQbAW
         oOwxEFKhpWp8uaQIfJNQ/Dal44ia3e7xJhZiOzaU8WUjnb9oTUNMnA6cyU+JrZ2so5Ti
         d7zQ==
X-Forwarded-Encrypted: i=1; AL+hErFzx2BuiqLf41OuVfXKqf6zd4eeoqiFvIQmWcJVZ1q+xnAMKUnzE/Xl7iNQRbjh8MAC9IL6D3CAY9w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkbET+fG2uvRGzEYwrLkTon7gXBq9irTaQtXbsDfjZeJD/kYpf
	lJih7ycIo0aUbmCdghJu9mEDxtUE0KZN+mCJqs95yh1HzUObpDvHoC8IRyM+fBdDukw7oGUn6QM
	q4Mp6aJiLmThiCHvS9erBSV6riZNLUonwOMp3lGYdtHEBJned3suAjXPN5cGQgyM=
X-Gm-Gg: AZFdTZcDeF7ffxi7Ld+BDNnOI9Lub/qkRG2os8Qotjv5tj+xOnc1X1qPjw0qbYoH0nT
	hkQLahnjA+ozrRp3wCOx4kkIPi587/WDDbyF0FF0GIPdDu3VXomdrrUMN95oH55ntSDGCoKknMQ
	1+5+BAnk/zwo0H5d8TFOXxUi0Ih6EgJ/I/aw8EMskah8GIp8UWqykUyE0AOOJY0We48ucc2PMVt
	TR8XF3GxI1J6KXJ3jRCSxdZAWBPJJjzXNBqe2iiIBFlh6r/2d1ICFdd1QayzWS7nXgOGCCwm9Wa
	SrlKZKI0Nty6v3utNpZWpHfFurs6BBFBkrYYULoi1vyxwaH1nlWFBfGLyictrJvPkEhknQpI9CN
	Vas4sAy3CYr9z+aeiYtVki1lDthE03steRVsiK1/DnwSgiSam+4bZ4eKxpUPxsIDFfqi7+AANLb
	8=
X-Received: by 2002:a05:6102:580a:b0:7d0:57e3:d480 with SMTP id ada2fe7eead31-7dbd019e9fcmr1050073137.11.1797408228156;
        Wed, 16 Dec 2026 00:03:48 -0800 (PST)
X-Received: by 2002:a05:6102:580a:b0:7d0:57e3:d480 with SMTP id ada2fe7eead31-7dbd019e9fcmr1050055137.11.1797408227749;
        Wed, 16 Dec 2026 00:03:47 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:03:47 -0800 (PST)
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
Subject: [PATCH v6 03/25] ASoC: soc-dai: export snd_soc_dai_stream_valid
Date: Wed, 16 Dec 2026 08:03:01 +0000
Message-ID: <20261216080323.19893-4-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=C9Z8WgP+ c=1 sm=1 tr=0 ts=6b2245e5 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=cE0UM4t--Vybx2cbpv4A:9 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: WyJUF8xkA4F5pk_EkCz3JbwSIC17jwe7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX1DQtLOiRQa+i
 zmG7ub7E2PEFZxEzyRz68/KE8aXcVhpscDgUzyBbEHRPicDXSPuV2oC4PN0K2KSlKi1qE+CjaI6
 DdZXgPJI7/OKR1YhlHawX2vNUezG6NWwNPOiGWydG9xWLWOIiZlIEf2vEx+4TDTSxoIvgY6GIvR
 hU4Pd/OUyh13AEfKLaAKWbV7kMLmjGThCTEycfFBWvZUKRrrevkmpiKSyB/JFHnqHOkQ9Ab0cdq
 fjXGCOEs0Qp0Jc/DsTafxu4Kg1k2n6PUZUKtwMAfMxfjibwlAY/U62OAX23vp59fsN55/c3AG3Z
 bJhdhs6E9UzrycAl6wjVpgdwSbWE+BP3i7Q6HuA9d5t6nciNJ7KrHlhrbfZjSRM5nXAsXZ+H6IZ
 7Ya2pnt7mHiqsTTMK9bCasQCcEvX5Q2nQMMPwEl2I6ZGACiDrsOcYMX0HpnNwjxrSaG73h5Bl+v
 vLEko1vehPhlcus8jCg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX0Ho33rpfydDw
 SmO7Uem7a6eGTDhVUejwpRvT3KsRv0SqJKHl5EyqaB4+utL6KBnNKsXpXh7gAgD7xvWXODc7eQ3
 hr/KpU//LwzCg63sRSojf0nz3Ljqgks=
X-Proofpoint-ORIG-GUID: WyJUF8xkA4F5pk_EkCz3JbwSIC17jwe7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

Modular users outside soc-core need this helper to filter DAIs by
direction (e.g. the qcom SoundWire machine driver, which iterates
codec DAIs on a multi_direction_codecs BE link to handle each
direction's stream runtime). Export it.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/soc-dai.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/soc-dai.c b/sound/soc/soc-dai.c
index 6db677df91b6..9c61efbf1840 100644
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

