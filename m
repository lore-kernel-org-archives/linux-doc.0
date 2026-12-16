Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408262;
	b=0pryfB1Lg9etmVhTXBpH1JzWdxjacPO6GVaJVbmz2ERekgbdWPYyL3dYJBCl3OEGx4wz
	 //YDZqh8w42q2L4ivvpW/L4xC57WE3dihSXKOj0O1eUGPkCIhKZC6kn+FNN5MDGQrrX/9
	 80SFuMZODXz1fGiOWDZUwY0V7D90wWcswGzIYfayPH6ZGmtMvc0KdsaAsui9W6LKCDVc5
	 CEfqGO2hUmX59JhsOhRazBAX/huNdJmBQOJY20OZ2oTsq9jv794vqP8i0cCk4VV7F3gE2
	 PmYRGggUSvlZPRgJY24Tr5LGdTCjPBxF30SkdFb32AUo4QiW5SutqTgUXG42sfGeTug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408262;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
	b=NetyyPqCMlx0xs56papkU9wZ1yroQB8IeYem2g0dFqgR4jyA26bet9aHlSaOl3GxjsCM
	 sLpfXGpwgSDv+OduIULLBD2inz7LJb/QZ5+hjjevkeO87GWCgypcdJfFUfCGY+K0r5pXy
	 tYRMDL72NKKfc9kU76/ogDlxVKxtBXEtdZa9YE8XTuRV7mhOcmVXafNatccwDhTueiJ9Y
	 St6BNYc67/7nl4jRvg1X2xnXHB6j0GlX2YKggydfHAS3euCF6J83W0mKACi2qN/AdkAdW
	 x6JGCxh9T6Q5MhjxXMcGBdODK6NUQpLsxqDeUvChF6WO86goVtvTjNFjJ7xmeXNimyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CE1xhZJX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fYe7czLx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C46606C050
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 08:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27C46606C050
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CE1xhZJX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fYe7czLx
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7ups11779074
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 08:04:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=jGkkTM3LLt/
	pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=; b=CE1xhZJX1n92xjjc9X1hxT832+b
	+tIW3cLf0CrWhwERttUUm1rt/A2hytloNrL5+MT8GQ7g7QS7BL7iz1T8QQeI2ptS
	JzY5srdeFuHzMpmBwdM3zlU/meCq6Zl6//CWVqXeyIVloer9py8GnngvLKj1w0zv
	EcHmQK5mnF3UuLwURu5q0O2g2rQIhd4al01nzadVBVZjCB9MHPsxsSMRQqI6vWBv
	aGNGWG1ISjSnQbvbhJHaBTyW7O7LC6EoOiZKUwaSD+pAAr6mpUIUYZSoMq20Y3Fo
	S6STqqdvWo/fi5cFIypfQhtdsmHyVUxGQgnVLEpfLM49DfHfsEM7gZOVx1Q==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbcftnfu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 08:04:21 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f01d5f4d19so702122e0c.3
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 00:04:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408260; x=1798013060; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
        b=fYe7czLxGfRlIG1xnqW0WXRF6qu1STQoJXZTl2cF234r4GXlDa42yVpm7MTQXl+iGA
         U9JNu5Ljr1O8aVx/SJOS8H2FNlY5HOcBwpZPBEkQtfIqigQc5qDxAoID26W5LddXMbva
         h5PTLxxa+verILmuAv7QMVf8qVcaAs0+o2iU2Zr3lzGz36RJdXhi/ukiOPJB0d8n/TTA
         0p4T/4zRcKYrXqQQgchdo7tuen1YEXhKiLx8WsRNM9ZkvCxbAJaNpixEP2e/i2VAkAmA
         767jCusPx7jQp9042XBAML246ugUF1pUQ6ihpaokkFfjNyeE8Huv4O7x1pGMPSCp8c1/
         +bpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408260; x=1798013060;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
        b=OMNcLelBHLLCoSbPihBrmfjmVpAcaPbCPsskrgGT2eDg9Sjl6eidXrTlJiuhjj2qnX
         KUoVlzf9vFYOunXLpmo1NiVIIIjCO3zyF38Qij0M9wEBqRts7lXThzNnUKrzXf3TxhrC
         yNeJyGIuuRo+M9Tb6hvdwF46CSXY8FxQBZCdlK2p6aDjv4g91wURy4NTy1QOm3YWoj0A
         +yN+cOYUrED2EIn/I71TuCEpKSYcKFqovJzzLgl7LplysRT9DT9JJfO7iP/PmEOo7uOq
         EnpfTNg5ebVs7AyMElRaFd+YvubWZN/NNfJN2fg1S5UAO2UDHIdAWI2CyEBY2GSgLy4+
         R/ZA==
X-Forwarded-Encrypted: i=1; AL+hErHy9GV1w+AG+z/KriOXIvYIL+ZjxV2xE6A19lU/WNg6f0VYQDPp9wi352bWjOSjjZbixhcOvGRMaSk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHO6TXc0IVNj0zMjbaW8Sin3bru2Y2zsBqpANO/IReGCiFbNmdQ
	D2xPmmCumn8M/gmcIVrON3zLqrw1tVeMn73wRt483CPG5yaN7purGaMU0FK7i0K2zQi8XJ/wFud
	fW91cMTcPL4ABAhYBYfZZbJXdna238m88llY0KknMsEG3NwM61ueDRO2ryY8pnzQ=
X-Gm-Gg: AZFdTZcuyp5mg9WalbXG2nz0fOadTZ4a9CcXXx63bKF4kyT3hkWgUw0vW3cUB3TkQvI
	dQVKRvu7XymvBm7VzB7DQ+XSAr8742JP4tAX7S7z/MGJT0CN2cI6QesNzkkOtg/XQezCcI9nCLi
	aKLviWeYKeG5Wv5rOVTgNTF2e2WfpRpHjjtNS0fl07k6fjr5n2PXI/yMPh4MRVdZ1x7k6eKwXuV
	UfpUV+bZnuSK75M9jso7dOh5iFdY5vQd/F+Mkjn9h+mtS+xlo8W5jeyOPHmTnM7yqqT9V+lKakt
	/i1pjhIXdu2s5Q7ZLXJl6SgbDkDSPVYwBq+COoJFzwnta+9zPTeV/AkcJLF0oIhIfXqifCOllLr
	1XQwCA2+v4rRNeKTPCMLpB+Y7fLWnfd0lf0sI+ZtpGDJGODTnpoQdQiLpJ382OP+BYD2wGD0lKT
	k=
X-Received: by 2002:a05:6102:508f:b0:7db:30a6:d8ab with SMTP id ada2fe7eead31-7dbd03a74eamr825172137.35.1797408260287;
        Wed, 16 Dec 2026 00:04:20 -0800 (PST)
X-Received: by 2002:a05:6102:508f:b0:7db:30a6:d8ab with SMTP id ada2fe7eead31-7dbd03a74eamr825163137.35.1797408259799;
        Wed, 16 Dec 2026 00:04:19 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:19 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v6 24/25] arm64: dts: qcom: mahua-t14s: add WSA speaker protection VI feedback
Date: Wed, 16 Dec 2026 08:03:22 +0000
Message-ID: <20261216080323.19893-25-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=C9Z8WgP+ c=1 sm=1 tr=0 ts=6b224605 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=PlqI54VOmiubEWYg86QA:9 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-GUID: Z_-R9bKJ4G3X2Dl2nEcgHyd_EeSRrsqR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX/jAt5BWJ53RD
 N2Uw1POEhNoMERTcgFQnITDyAgx0wqZTMfnVZd5Ld8U+ylViYGEVvENKB660BQN4DM5Il4MosUB
 BPKEi/4jd8bzkui35QrQByBtmzZ7E3pRAgcOh5empxEb0GM2aaKhHAd24pVordPxqdm13pQZ97u
 eF2EzOdhrGdg8dwcnk5o5nNULtoXp+QyiJBggOH/8vNK6pX/rkcrJJavNYWfM4IQ4qXbQsCcEk7
 gg2DMHCQ5GLZdyx4qqfzN351YtH0Dnyqm6aG4SsfenWdWtZXYfPdjnTwjv7BOXpH4ptRJFvx5lF
 DmPq92XRUZLnzpuYrPmDPwCtj17HWa3XeqESw+IeSb3GY8lng3TkgP4AMvfaM7AD9xOv70kLtzD
 x+enxBYT0qev+u4PlMEYISvgfHLSBblQYK9lyXwrS4kJ2JmEWANZM9fEFrJ1R4rPevdpGA0FQOk
 hJYFiW9FCVaxU3+WZ3A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXzWQR6DJ0qA9n
 1T2m5BtX3h8T9zRi7x3R2vw19bham+CYCDhyJ+M9usiUFpAnhYGHz6XfNhzgjulQB1k9shndARl
 OGTq+k71b4m5GqeVBSm+vZ3byuFwEd0=
X-Proofpoint-ORIG-GUID: Z_-R9bKJ4G3X2Dl2nEcgHyd_EeSRrsqR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

Add the V/I sense DAIs of the two WSA8845 speakers, the SoundWire VI
ports and the WSA macro VI capture DAI to the WSA Playback link, for
speaker protection. The speakers now expose two DAIs, so give them a
'#sound-dai-cells' of 1 and address the playback DAI explicitly.

The playback-side WSA SPKR codec DAIs sit next to the speaker-
protection VI capture-side DAIs on the same WSA Playback link. One
MM1 playback open brings up both chains via the machine driver's
multi_direction_codecs flag; the SP<->SP_VI control link in the
topology handles the DSP-side pairing.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 .../dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts  | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
index 26d6d8285e04..35419545d715 100644
--- a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
+++ b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
@@ -269,8 +269,11 @@ cpu {
 			};
 
 			codec {
-				sound-dai = <&left_spkr>, <&right_spkr>,
-					    <&swr0 0>, <&lpass_wsamacro 0>;
+				sound-dai = <&left_spkr 0>, <&right_spkr 0>,
+					    <&swr0 0>, <&lpass_wsamacro 0>,
+					    <&left_spkr 1>, <&right_spkr 1>,
+					    <&swr0 12>, <&swr0 13>,
+					    <&lpass_wsamacro 2>;
 			};
 
 			platform {
@@ -928,7 +931,7 @@ left_spkr: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrLeft";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -940,7 +943,7 @@ right_spkr: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrRight";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
-- 
2.53.0

