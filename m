Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408261;
	b=qDT4sm5XJnWQxeIsocN7qvI2kOfdxtDHN1a/QoCVYNcsYstG7XEg8q/I0HJr7ajZeT+A
	 YG0C3fTQ7BedjaaLc0/1KSv/cAFH+EkwCI9WontGAdcxWqdgejdu2nmqdLLrBSrqqu1hD
	 xfr/j2jXpzuZvK3lfQzhNQ0J/9wkSjJU1ZcZ70WuxNAa8m7/ug1ELQsXewwiWTjxOowrT
	 5gcz3H5rPJG7f1Up6pqK5uRrRG10a/nJpBXhZGan7uZXD5LInr20bf+BBqtkKzyL8XWHG
	 CWVqnNB1Ih75Upx2Av117jQVzvqBIlG4MtIDXhSVEY/p7TW7cAK95rf/q0v0gfNYLew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408261;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
	b=gCiR3PF9TispnWcz6K8OXF+BpaqHbb16qdMyxjXW/FYCFJTm3hphTMe1kuvkAwYEVER9
	 OIlGfoGjl9oxejvUaebL61VxGGKZd356vExtD8xPkTtpcEDqnMLssn4IcmklVT70P1SBQ
	 C1aJAOJXu8aBWHZGrDU4HrXxZiGcpXSJodRBmlAx4HIQp7CLgu6pdmS/PcG0OnFunxgQf
	 mjdxvwBwbb6ukJi632BE65FWCznQhA9V4/cMIrSWUDZ/cTD7/0YeS1x0CyDNkMDEO7Ugb
	 Fw1gITJlCC3LWOasiUGQESDAE4hvkw6brBhDUde9AxHwacCbpJGqAqAWPW4cQpDMgaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AZunjbYJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="boPITin/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C83E860A6F7F
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 08:04:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C83E860A6F7F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AZunjbYJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=boPITin/
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG80hmr056341
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 08:04:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JE6OeoeYruh
	y5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=; b=AZunjbYJmbzOxbG82d5XDFG1Nna
	Sb4ezVmmwqZDNnHNMlgKOJgnZSNQg19E+pabBVcqFTA/Y/wb+aryCK0mFsjlboLk
	+khKaiRfx6I5kxkcYiIa3tYTcNxqq0W3jKsHzeC44mJvIA1QI501R08SGm2lRU20
	9+MpG59wk5UttxJK6m7fWLXMRBRD1C/R0osv6gxFpTeaUJ7z3zkP4Oiz0RCA5pV3
	xj+pUHGOOx/JAoYeO/ZA9QdavQ/B8aeIMPrfkLN3fNTLfZbq2uZ4moVFIlPsh2Cz
	xihF3iQcnArz/0+nkq5vSrM4rOccUT2xlGIY/1ONQf3YnBiOX7a4jzR+1UA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5agb2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 08:04:20 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2c7428eb2so252503137.2
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 00:04:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408259; x=1798013059; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
        b=boPITin/VB1M2lwNzxT9WhA5zE2rf2DpUUX9rFe8JFbTJH9gdiXu/KvQ8nNHrAJBmy
         DtZ2NKOkzaC5nbO2Wq2xeYM3nYJk8mhmBrKdDdpxw66E7FKSOrKwTyrIVYB5IaW3gDoX
         BQRMWrzC4lLFhcWfCGgqI3VbItt2CPrVtpr95b5a9RUhWHLfxYX8E/O2FA+d/oMiRlt6
         dusU/jDl3cHgrbGdbr8psRleRwg4rEak6ijMU4EqlXLJVcHQ5Fpt+tpcnThBihDxryrs
         eUY9nAAaYmY6UYtmm6t7UFwbOFwWi+6/0gAUrkfLhx/e47bCpGOqPvxGwlNgJVJf6wF9
         /7YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408259; x=1798013059;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
        b=X/zCXJGgFql1TrajA+PQw1CrFkPoiwtj/JUJnrRircM3IXo6i7lzsOEuFkKT1OuB8n
         zLy7I+0mvAl4kbDI2jyxOZtm2M+bjdUbHFdz0fz/baVCp8y7yFIxYnknjp/U2JAf9FDm
         M/r8fwu73BINDa7qKW7g/IRvGORjFeazMgmwC9/g9OsZvTHphifeeFz6vuR9pUTQMogP
         uUt4Bfhlpw9E6qHLnVEpx1iJ59IgR3M6vBsGyBzP6ezRBL7zWBHrLI/mUu8EO8Hx15L4
         EZ/LiD880LaeGkaC2Q0dQj2wmmJNESjjF4kciWOED0+bxN3XMuRoh7uPdw0Q85aRg3WM
         Hs1w==
X-Forwarded-Encrypted: i=1; AL+hErE4j4x96x8bbBtVd/59bAvZeFzipWHlnQl5pXzMQ8srMabLsAjaZ0bdW6aZElFZG8MkhzkVywpS9Jg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOQIo7uMEQRRaXshRA8ijWCBZE7+6rK9VZyCr3Mg5fL+JXynjN
	WG7k1+lPF8EiCVLyhKIP/eUHqiSESIR9UiSPVxmSylJXOOz+YrSMDkCHvsMQaEmMxhQtkZjSRb7
	cKI+IC2jJrkgm0QYWw9bmDo+Wmad9n6CzdjF+IavJ/3jtto83QfbSsSMQ4lpXTqI=
X-Gm-Gg: AZFdTZftPrRG7hdEioqcJ2W6YyObctrzV4V5qwXOBLsk0KqOBUIR4AF3lBtjeQ3VIGr
	WqEbI6GVMBbUtGOE2ChXmTqKRyCrYlFWaxRkfGCAA8wEMsIq2rF7W0Q3DTdR9utdsh7pBE334EG
	DEGXWsNAKwxvPtK7w+ku6OWfJOgSXOE79EnxgcoMFS5Ib7h/fAkSjYt9StdbVoL9rk9lS4xCAh+
	vEL3xoBW+lMy5mjO3I8Is6DzWq4JhLC21lqAuJV4/Yyu0yKYWcNscOIJ8/uMG0ovAC6XdqCm7Y0
	F/M4NXIRvokawvpxH5XSuukkz81BNBaJc3saS6TL3gET9P4x4sdxT2sBoKJ8Zbg/GltKJWpDuLY
	v4P7F/bDmnWMvk/OK0gjzWrDW7ewNDUmGuBDqvCVKxvIrK7nZ6wH7T6l+6kUNj/FrxujhASUfDP
	k=
X-Received: by 2002:a05:6102:290d:b0:7a2:7ccd:280d with SMTP id ada2fe7eead31-7dbd02f1c07mr837880137.8.1797408258797;
        Wed, 16 Dec 2026 00:04:18 -0800 (PST)
X-Received: by 2002:a05:6102:290d:b0:7a2:7ccd:280d with SMTP id ada2fe7eead31-7dbd02f1c07mr837874137.8.1797408258316;
        Wed, 16 Dec 2026 00:04:18 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:17 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v6 23/25] arm64: dts: qcom: glymur-crd: add WSA speaker protection VI feedback
Date: Wed, 16 Dec 2026 08:03:21 +0000
Message-ID: <20261216080323.19893-24-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX+/vK5b4P086S
 9hxlpXLToeNkz9Yl6OF99mlOmR8v7aFYEwK4fZyJKO0+CKorC5RD9WQbPWelZL7pQgREhg2GgUN
 h39Xoq0jJg7q7RaP8MA1BETt1TuNiy0=
X-Proofpoint-GUID: pKVJfjnGiQGjXzjwAhjM74OnlytUUPmE
X-Proofpoint-ORIG-GUID: pKVJfjnGiQGjXzjwAhjM74OnlytUUPmE
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b224604 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=Iq1yyRatR_DTk_j4oukA:9 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX6Qbe/5tDyzPq
 WOi/6RXXQaH69PdVgGGQpq5qYBevDvQUFWiUxgVbRZUL678bYHIMH75JD3R1Gpx3lmtd7c9DmNG
 w5ZWrUFZkv4R1MvPLuwrVl9tj08KSyA03JKG2IaWj+6D70i8Oxcq4vEnGwn5vf042/eWa8hqc/M
 jNbXrZeWs45DrObnFUzz7s7+0k6okT9B9q/ILpZxJNbJL8ZYEExfPkw+n8pxRbb65vwA43fdcg+
 FQyqSd9ppImCfLFoCl5YgvQFjm0SyMibRzptENytX2fS4srj7OM1X019d0RO3zlN30aSVtgoU4Z
 9sx8F15wmlDIvxj1HOcafXL9HNivUska1A3w2vG/KbyCip4MGn6rmh5Gm9du6RGGD8sUY5Jj/6I
 1mMr4Ym2tFqGgTfeeGZw3EGJimANCJGWXnFLUX1EH7wM/UZkJ3QElc5MNwBhvV9Hqa/PnslaMIx
 fc6q+ymwJKg6zo9Bk8A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

Add the V/I sense DAIs of the four WSA8845 speakers, the SoundWire VI
ports and the WSA macro VI capture DAIs to the WSA Playback link, for
speaker protection. The speakers now expose two DAIs, so give them a
'#sound-dai-cells' of 1 and address the playback DAI explicitly.

The playback-side WSA SPKR codec DAIs sit next to the speaker-
protection VI capture-side DAIs on both WSA (left) and WSA2 (right)
buses on the same WSA Playback link. One MM1 playback open brings up
both chains via the machine driver's multi_direction_codecs flag; the
SP<->SP_VI control link in the topology handles the DSP-side pairing.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
index 58158b51fe29..93bee2a97e54 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -257,10 +257,16 @@ cpu {
 			};
 
 			codec {
-				sound-dai = <&left_woofer>, <&left_tweeter>,
+				sound-dai = <&left_woofer 0>, <&left_tweeter 0>,
 					    <&swr0 0>, <&lpass_wsamacro 0>,
-					    <&right_woofer>, <&right_tweeter>,
-					    <&swr3 0>, <&lpass_wsa2macro 0>;
+					    <&left_woofer 1>, <&left_tweeter 1>,
+					    <&swr0 12>, <&swr0 13>,
+					    <&lpass_wsamacro 2>,
+					    <&right_woofer 0>, <&right_tweeter 0>,
+					    <&swr3 0>, <&lpass_wsa2macro 0>,
+					    <&right_woofer 1>, <&right_tweeter 1>,
+					    <&swr3 12>, <&swr3 13>,
+					    <&lpass_wsa2macro 2>;
 			};
 
 			platform {
@@ -923,7 +929,7 @@ left_woofer: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "WooferLeft";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -935,7 +941,7 @@ left_tweeter: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "TweeterLeft";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -951,7 +957,7 @@ right_woofer: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 13 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "WooferRight";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -963,7 +969,7 @@ right_tweeter: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 13 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "TweeterRight";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
-- 
2.53.0

