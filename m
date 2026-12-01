Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129299;
	b=uQPRdLzEU+rauzBwZJTaRXngt++0TD8PLLQdehqHvu4eGunfkfHF7/DRX1CDmYkNsXis
	 dhsWNiK1gZGxYIbkHHT/JmgQ248ZbTHoZBsKlY1cJDR0C/DoTiquISsavDhJv7Z+00lJZ
	 cpBMJ9qYvcVtDKHU4hpPD33F+9K9tk940xzAeIJiDEiO4wNT/1Jqjvs89NXDtCgs51ARd
	 cxjwO1JU6FXiNS12eU/FWG5RLWNPO7GAiifEthnuBkyeh9X4wFHgaecsOFV9E9q/ZhqA/
	 sE4ZRcb5fLyKpGl28a4AW5ovx2IBBhuVy8pxxwkJzTijzafjMd6CtOXuSHc8jeFtVpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129299;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VGMpmYFw4UfnxcucMFcKMjnTRYxX2/t+/qg0TbI8UdM=;
	b=37xVJIAmKIaM5XxVmB7C0AJLniqY2ET0yCjKtdtv4RoKJampPpPvODiFrCAFh3DbV3/Y
	 LrMZhxkR/lUaqeo+lPFhxchQfiRmu/HW24sRQthUULcV9JAHOU+Nhmh01fgfL7o8+1nNI
	 8RJqVAqgdKlh09NEJ3PWVUa26laxfrfBC1S6v1PxekdRbo3iz6AeiTeUajrQCUssxq+Js
	 +tQmcCpnEZhmOw7TxwsHmZfkQvqzgKcgB+fW/M66vk3xGkSlAxOLZ+UeAsi/1z96BjTOr
	 QaL/Jh2q/Vqd1rFfNI01C8V4gi0fAwRpY2AwAif/E5LcKyuHUMiTamR5nZfsTBU2sUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ePNuGoN/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U9WLXqpL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59BCD60A2635
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 12:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59BCD60A2635
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ePNuGoN/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U9WLXqpL
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQQVS2313414
	for <linux-doc@vger.kernel.org>; Tue, 1 Dec 2026 12:48:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=VGMpmYFw4Uf
	nxcucMFcKMjnTRYxX2/t+/qg0TbI8UdM=; b=ePNuGoN/YgMzHrM2fzJBmCGRgWw
	PQcus4uL/XfT6B8xvuZImF3DwLm3zfor8GiotAGsFwKsMxee0WKo633EooM9eAIx
	0wEU0T2GOCUXQ0J+NhVchyj+T3q2jIN//a4eBeIFIMXDzsNVm1Pryz/lPfegPEnQ
	A84Eialw5Kn2FdeqSvEH7o+tDWHoCHaxCIKhmzD11xe9a0dEiZgn0ZqayKtHJJWR
	OjTncIoWMe7c1lHFXRfoKXqnUvtv+8GU0UaICvDcBhVyS71Ird3cR1D4HaZLppvX
	j+qKE1t2nHnsmrH3TNWjMXofb2XO270Zuz207LN+OnNa+IgNpcOXc+Cf3GA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb62c55-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 12:48:17 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f6f4fe531so1779683585a.0
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 04:48:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129297; x=1796734097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VGMpmYFw4UfnxcucMFcKMjnTRYxX2/t+/qg0TbI8UdM=;
        b=U9WLXqpLwXH99A6YX5B3UuV0Sx+k/Mn6uJFaDzZBab06KZ4tdivBzH+5gzDQt+5Qmh
         RWXMnqy1Zt7/xQ58yfdc6neIj7Kg7cvqTu4b/zv63rTbuDnmALpnb1EMi6ydTTd/I64e
         CNrQZpoBYzBzGxw1obgEL+yvSCKhA4v1hhS9wzRMgaId3kMyFPDCK5bYpEw6B3E19w8z
         O9Tn7ux1Hh67TCIMaNuEgEyMJfVCNF7bDeQxE/tMTENiF+U3ZUwjhvNfqsmXRSIvxszp
         QQmt+oadoMs+A0sG3CvkEAjiSSFvBeL8kxLWSNfPqCgYuPRNz3PnFZUfvR4jYzB56fH0
         bpnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129297; x=1796734097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VGMpmYFw4UfnxcucMFcKMjnTRYxX2/t+/qg0TbI8UdM=;
        b=DIkkz9RSNOcDD6MOCQaN1rJzGjMAovSFede5L1MUoTcruUNBbbkwExvgG21Bd9wK3V
         NXbznxlyKr3+IT2oFYv8IHONcYIbULGiZZ905rkYZR9f0QbzFXhgbiTRcDULGYxcN+LW
         f3wXJP+JlEIUdVTgTK1u8LCpdNwGqlaPeEHjlMmNofVnfiAtdKfhskVAUIfjUVzscx/g
         Uf37nIdm2RFPQh5n759JTT/VNMQDVFCqnAg0sNjRvtlBE/4lu2hEZupviGFNXYL2BvjQ
         P3xf4JJnFJFp/IsBz/tGRxIGksA97/kZSTyd29P13NtJBD5nkk3vyAVFdab1PxZq1jQs
         WTCQ==
X-Forwarded-Encrypted: i=1; AL+hErEQhE4pjx9MW1FNcxTSUxhdBw8rZlMXsjzFqlmCH9SAE2vaNCAbYLCbNBs0qNuLTytoxRsFscaMADo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/2iEkTWEJqEAQhR2yaMqRu7+E6eY4JVKI5mm6sq98PJdDw8M9C
	pnKjf2ntb74eOEsUseyhdXXjGHgmpGERkQGX4cu71QmURMUzSe/t93RnCsq0BD1j3951l6u2y+h
	n9QILt5OzI+S9RLjeVRiQV/ws6Fp84uQT0vwBbSB6HZrQz57BSJKv6vuB/aC5LNA=
X-Gm-Gg: AZFdTZfCAydYgEnPEmVygshU7I6uzL9H19xZ3zBDf5EJAmuTfcnXJXcfYTEgDhaA9j1
	BBZvBXX7HVVkUUHLWqYc+g4qpTn1tNdcT1Qh1eKvZCGUP5Olj715bG/olmh4PldnkOiS8xF92y9
	6/DJj8fDI8vGLtghg1L4lMVJ5U8FxyZibQuXhYVQf19vu1PgxpMFAuUvoZcLVS5eDz016YM+lOI
	/Fwq96vE8ePwworHo6U9R1yIIRY7+xZU8R3shaYnJ5c4Z8tGzPt/7/96qKUMcyTUdDqfGaEIA1z
	W0k/htpAeQUOx5N4XH7mnnzME02sBIJ/jhgQW8B/3nRABnrJoB/7M4ZCINRCd6a9xHZ8Qub2Vwe
	mQmVh/1UwvyxspSSRmo4/oMOwaOsaaX08yizhdc7fD9x0PMu3zzOlwC4GkWSQR+03
X-Received: by 2002:a05:620a:17aa:b0:939:6de9:4cff with SMTP id af79cd13be357-949ba9b7e4emr6928916185a.45.1796129296623;
        Tue, 01 Dec 2026 04:48:16 -0800 (PST)
X-Received: by 2002:a05:620a:17aa:b0:939:6de9:4cff with SMTP id af79cd13be357-949ba9b7e4emr6928910585a.45.1796129296162;
        Tue, 01 Dec 2026 04:48:16 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:15 -0800 (PST)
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
        linux-kernel@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@linaro.org>
Subject: [PATCH v4 07/24] ASoC: codecs: wsa883x: add VI sense capture DAI
Date: Tue,  1 Dec 2026 12:47:36 +0000
Message-ID: <20261201124753.196748-8-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX1zj1bXv68K7E
 gDyrZyYvpOkj577xga/b7JBsKptzqXWqR5+hj0zHuVOMsCmNPruHHci6DJYQhYiXeO4RJstSd7r
 cEhmxxn5KBBqT8PIQiLr3XwEzLtWpPA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXwtFblh3rk4xq
 KNXQLfx0eiCFw1D6FF81AuUBm8UDGj8UNS+HoQXO4KYECOuuWIeCNKK+H0gVpNCdZuuQ41fgdFT
 TPKqVJPqT3g14OIEBfceck4ekcgJk6ZX3kz20+Ldv+PKeRpoQcgwRjtyJx8rw4uwtt4ZUSVnm6g
 OGo8Nw0b3hcUkNBbY9GOeD0wlfo6zprvOg4FYPdXCX3C5luQP4Z7j56hubReETibN2tJeXwDLsa
 9UiLgjkTGokBRWZvyAYGpcaDkWORmtoWD4o59BDXJ4PcF25ljJhWtr5rDDuG/cu7UJqVP6+S6/q
 LEFkJkfSpCIjTK/JZ5tfQCw7W+DvRk/pe7g+HtB8giDtUeuWnzKWEtBzfQGXOERmh5wxh0DLahD
 7Chtv6YeJP0ZhBHl+dRBCYVz+l8Bk8AbhfKv6d3P1hPlsCrdhj8uTDWkTN1oXUNXmSUggC2C0JY
 2yweN0vFxQQiaU25uCA==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0ec211 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=KKAkSRfTAAAA:8 a=oWCxSNl6vTUgLWVSTv0A:9 a=NFOGd7dJGGMPyQGDc5-O:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: OeLEBrqlYpwAz_SR0y4tTBd_rPlaqtV8
X-Proofpoint-GUID: OeLEBrqlYpwAz_SR0y4tTBd_rPlaqtV8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The speaker's VISENSE port carries the voltage and current sense data
the ADSP speaker protection VI module needs, but it was described as
a sink port alongside the playback ports and had no DAI, so nothing
could capture from it.

Move VISENSE into the source port mask with its own dpn property,
give it a capture DAI with its own ops and stream runtime, and skip
it when wsa883x_hw_params() builds the playback port list so the two
streams are configured independently.

Each VISENSE frame word carries the voltage sense in its low half
and the current sense in its high half, so this is a two channel
port; a single channel mask would deliver only half the pair to the
DSP. Matches what Qualcomm's own driver uses for both wsa883x and
wsa884x.

Also install a bus_config handler that programs SCP_HOST_CLK_DIV2 on
the next-bank slot: wsa883x needs this to agree with the controller
on the bus clock divider once a VI stream is enabled.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@linaro.org>
---
 sound/soc/codecs/wsa883x.c | 77 +++++++++++++++++++++++++++++++++++---
 1 file changed, 71 insertions(+), 6 deletions(-)

diff --git a/sound/soc/codecs/wsa883x.c b/sound/soc/codecs/wsa883x.c
index 64391d654a08..6de669288d6a 100644
--- a/sound/soc/codecs/wsa883x.c
+++ b/sound/soc/codecs/wsa883x.c
@@ -437,6 +437,8 @@
 #define WSA883X_VERSION_1_0 0
 #define WSA883X_VERSION_1_1 1
 
+#define SWRS_SCP_HOST_CLK_DIV2_CTL_BANK(m)	(0xE0 + 0x10 * (m))
+
 #define WSA883X_MAX_SWR_PORTS   4
 #define WSA883X_RATES (SNDRV_PCM_RATE_8000 | SNDRV_PCM_RATE_16000 |\
 			SNDRV_PCM_RATE_32000 | SNDRV_PCM_RATE_48000 |\
@@ -468,8 +470,11 @@ struct wsa883x_priv {
 	struct regulator *vdd;
 	struct sdw_slave *slave;
 	struct sdw_stream_config sconfig;
+	struct sdw_stream_config vi_sconfig;
 	struct sdw_stream_runtime *sruntime;
+	struct sdw_stream_runtime *vi_sruntime;
 	struct sdw_port_config port_config[WSA883X_MAX_SWR_PORTS];
+	struct sdw_port_config vi_port_config;
 	struct gpio_desc *sd_n;
 	struct reset_control *sd_reset;
 	bool port_prepared[WSA883X_MAX_SWR_PORTS];
@@ -522,7 +527,7 @@ enum {
 static const struct soc_enum wsa_dev_mode_enum =
 	SOC_ENUM_SINGLE_EXT(ARRAY_SIZE(wsa_dev_mode_text), wsa_dev_mode_text);
 
-/* 4 ports */
+/* 3 sink ports, VISENSE is a source port */
 static struct sdw_dpn_prop wsa_sink_dpn_prop[WSA883X_MAX_SWR_PORTS] = {
 	[WSA883X_PORT_DAC] = {
 		.num = WSA883X_PORT_DAC + 1,
@@ -548,14 +553,17 @@ static struct sdw_dpn_prop wsa_sink_dpn_prop[WSA883X_MAX_SWR_PORTS] = {
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
 	},
-	[WSA883X_PORT_VISENSE] = {
+};
+
+static struct sdw_dpn_prop wsa_src_dpn_prop[] = {
+	{
 		.num = WSA883X_PORT_VISENSE + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
 		.max_ch = 2,
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
-	}
+	},
 };
 
 static const struct sdw_port_config wsa883x_pconfig[WSA883X_MAX_SWR_PORTS] = {
@@ -1125,8 +1133,16 @@ static int wsa883x_port_prep(struct sdw_slave *slave,
 	return 0;
 }
 
+static int wsa883x_bus_config(struct sdw_slave *slave,
+			      struct sdw_bus_params *params)
+{
+	sdw_write(slave, SWRS_SCP_HOST_CLK_DIV2_CTL_BANK(params->next_bank), 0x01);
+	return 0;
+}
+
 static const struct sdw_slave_ops wsa883x_slave_ops = {
 	.update_status = wsa883x_update_status,
+	.bus_config = wsa883x_bus_config,
 	.port_prep = wsa883x_port_prep,
 };
 
@@ -1335,6 +1351,25 @@ static const struct snd_soc_component_driver wsa883x_component_drv = {
 	.num_dapm_routes = ARRAY_SIZE(wsa883x_audio_map),
 };
 
+static int wsa883x_vi_hw_params(struct snd_pcm_substream *substream,
+				struct snd_pcm_hw_params *params,
+				struct snd_soc_dai *dai)
+{
+	struct wsa883x_priv *wsa883x = dev_get_drvdata(dai->dev);
+
+	wsa883x->vi_port_config = wsa883x_pconfig[WSA883X_PORT_VISENSE];
+	wsa883x->vi_sconfig.frame_rate = params_rate(params);
+	/* VISENSE carries the V and I sense pair */
+	wsa883x->vi_sconfig.ch_count = 2;
+	wsa883x->vi_sconfig.bps = 1;
+	wsa883x->vi_sconfig.type = SDW_STREAM_PDM;
+	wsa883x->vi_sconfig.direction = SDW_DATA_DIR_TX;
+
+	return sdw_stream_add_slave(wsa883x->slave, &wsa883x->vi_sconfig,
+				    &wsa883x->vi_port_config, 1,
+				    wsa883x->vi_sruntime);
+}
+
 static int wsa883x_hw_params(struct snd_pcm_substream *substream,
 			     struct snd_pcm_hw_params *params,
 			     struct snd_soc_dai *dai)
@@ -1344,6 +1379,9 @@ static int wsa883x_hw_params(struct snd_pcm_substream *substream,
 
 	wsa883x->active_ports = 0;
 	for (i = 0; i < WSA883X_MAX_SWR_PORTS; i++) {
+		/* VISENSE is driven by the separate VI capture DAI */
+		if (i == WSA883X_PORT_VISENSE)
+			continue;
 		if (!wsa883x->port_enable[i])
 			continue;
 
@@ -1363,7 +1401,10 @@ static int wsa883x_hw_free(struct snd_pcm_substream *substream,
 {
 	struct wsa883x_priv *wsa883x = dev_get_drvdata(dai->dev);
 
-	sdw_stream_remove_slave(wsa883x->slave, wsa883x->sruntime);
+	if (substream->stream == SNDRV_PCM_STREAM_CAPTURE)
+		sdw_stream_remove_slave(wsa883x->slave, wsa883x->vi_sruntime);
+	else
+		sdw_stream_remove_slave(wsa883x->slave, wsa883x->sruntime);
 
 	return 0;
 }
@@ -1373,7 +1414,10 @@ static int wsa883x_set_sdw_stream(struct snd_soc_dai *dai,
 {
 	struct wsa883x_priv *wsa883x = dev_get_drvdata(dai->dev);
 
-	wsa883x->sruntime = stream;
+	if (direction == SNDRV_PCM_STREAM_CAPTURE)
+		wsa883x->vi_sruntime = stream;
+	else
+		wsa883x->sruntime = stream;
 
 	return 0;
 }
@@ -1401,6 +1445,12 @@ static int wsa883x_digital_mute(struct snd_soc_dai *dai, int mute, int stream)
 	return 0;
 }
 
+static const struct snd_soc_dai_ops wsa883x_vi_dai_ops = {
+	.hw_params = wsa883x_vi_hw_params,
+	.hw_free = wsa883x_hw_free,
+	.set_stream = wsa883x_set_sdw_stream,
+};
+
 static const struct snd_soc_dai_ops wsa883x_dai_ops = {
 	.hw_params = wsa883x_hw_params,
 	.hw_free = wsa883x_hw_free,
@@ -1423,6 +1473,19 @@ static struct snd_soc_dai_driver wsa883x_dais[] = {
 		},
 		.ops = &wsa883x_dai_ops,
 	},
+	{
+		.name = "VI",
+		.capture = {
+			.stream_name = "VI Capture",
+			.rates = WSA883X_RATES | WSA883X_FRAC_RATES,
+			.formats = WSA883X_FORMATS,
+			.rate_min = 8000,
+			.rate_max = 352800,
+			.channels_min = 1,
+			.channels_max = 2,
+		},
+		.ops = &wsa883x_vi_dai_ops,
+	},
 };
 
 static int wsa883x_get_temp(struct wsa883x_priv *wsa883x, long *temp)
@@ -1636,9 +1699,11 @@ static int wsa883x_probe(struct sdw_slave *pdev,
 					WSA883X_MAX_SWR_PORTS))
 		dev_dbg(dev, "Static Port mapping not specified\n");
 
-	pdev->prop.sink_ports = GENMASK(WSA883X_MAX_SWR_PORTS - 1, 0);
+	pdev->prop.sink_ports = GENMASK(WSA883X_PORT_BOOST, 0);
+	pdev->prop.source_ports = BIT(WSA883X_PORT_VISENSE);
 	pdev->prop.simple_clk_stop_capable = true;
 	pdev->prop.sink_dpn_prop = wsa_sink_dpn_prop;
+	pdev->prop.src_dpn_prop = wsa_src_dpn_prop;
 	pdev->prop.scp_int1_mask = SDW_SCP_INT1_BUS_CLASH | SDW_SCP_INT1_PARITY;
 
 	wsa883x_reset_deassert(wsa883x);
-- 
2.53.0

