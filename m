Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383919;
	b=3H6SmZh2/waae+mQz6QsRpGLk0Q+ZSHH8WvhwaPZI/iKjgS+ho8HeKipqmCYzCiTV6nK
	 86FiuaTa0FBaFjdejLYzMJTlagICDaaUVwV0BA2E8auwNIPdU8OVlVv7q+X1EkPitDBCS
	 HuXlHGjPwfV1jwWZ458mh0DY7AYKMmv4hJKk3fnMNUBM168VdQ+EmhA8aBvjyhJUP2mIx
	 CrqdYXySBSzPn+j35G4zZJorD16b2CGiF1HPkwgaFZTm80ffZ8Wqfe4c29SbSMwc4y43i
	 CGyTDawdaKwlLbvoKUSrsBUU98YaSmv6d/QwZipTQtSkoyTRLIQ3tsEA/mhhCElWcQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383919;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
	b=lCUhIACgKjcErApuItU4/mLT1vecNp0Orjktk5vEGIlwhTvMnt2Wl+PVNF4SIm149YQ2
	 NivCJ7PlYddI3ugbeHiTCpA8CrMlrZXvrQjDpusF83x6K8ZkURTO8ChERDYt/ukDpSkt+
	 Zf3OEYm9z7C2BhvsJGVvT/2uvgAqiqHt7D3qkdqklZjTsFL/OzjWbjMgHcI7IVZLcMIcL
	 OwL60PVjOXJHSq/iyWQ6CqffBqMGYCFN5e0fduyNRuijePBpOtNhqfkIgTebRpnuIvT3k
	 J1kjCF0I4fuUnquEXVurSv0Avwdi2xcuU+bTSajYs8mXXyWhHuH70v4D0aJsVzMLGgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oh3oM7KH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fjmyr5NN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 517C8606BF0C
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 11:31:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 517C8606BF0C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oh3oM7KH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fjmyr5NN
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BI78N1011407
	for <linux-doc@vger.kernel.org>; Fri, 4 Dec 2026 11:31:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=jGkkTM3LLt/
	pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=; b=oh3oM7KHSflWmy4EXqoPaNLcXtS
	/Km9XnooQcsX1ZaDPHX0LBmD9Ibcy+dLQGXYHS6eaDquvZdJZ+qWodyaVGuYXUoh
	gMerCSGOztgSJFgo9ljONYMMsxW8yqUlGn9eA6A9O6XUtFm+SVIrQ3TURGYo7ieO
	CQzsoTdfdYPwRyd8IN/D3VILkRv6semY4GbEWUxe5unIer55lvbtDzZ2udCf3m86
	YlO0AWNEBxZcuWRawCWrnVMEUNm2ZbE1OxiuMrr1H+IeLIvSAGGM4K3DWmHdOWhl
	2sAA1JILk/0M/0yvWnJn4VXeLzys7L0O4ymIfRdfUV1/5eAkRCCUpRjxVug==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7r12w6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 11:31:58 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9495c71055bso167083185a.2
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 03:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383918; x=1796988718; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
        b=fjmyr5NNR/fDxSJ2pNtf/ZWP8k/9heNmDuFjqex/afJH6tyQOpthWGHWGFCdK2kLMC
         Sw5Nu2Bc4SKY6E3s1e61ErZUiCS/bw8eL7E/NkoGTcxtraSaJsu51CmZ1PU2MN7gfJ10
         Bn46ZVaNh5wpa4RtibxVAfGlCQb2lxxbrCWfkARKZ0WkrZ2ZcJVigDUJ9ABIJVuGdNAc
         yS0sv3IxpI/H+btQax4y7hkQ1+glOlR49bZKSh5rgaOtVGhYcgpUb0REz377juhz0yBK
         4A2wWobM22Ylxb/uYaghy7L0BvSEULQP6pIWbrHTwdvdRgWZu+34cBOoW76feHYOhc8C
         92zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383918; x=1796988718;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jGkkTM3LLt/pkOZfvU7EmHj8OsPB8aJ7Tsh4UyDzAkM=;
        b=s75msDIw5EXFKU3nXrYdMqqoli6zTAjHsTF0sofOisVAdQ0f0LLuulbb4uJiRFIuPo
         YpQILsiqGR3rX3KR7DKMlzmSPEWJ62g/IjhEnqyc6BZEfCwf8L9eTm/Aqe1sY65F73kJ
         4D2EZKHMnJuTuGTVsFlJz6+i6MvO1cnWcFQtbj5FVh+3Ss8sVfzmOo8oDDehwk48pcue
         velu7yhpLSH+nBOch3bIfa5JUkQFpW5H8QGHPbe0I3vSO/K5Rh5nB/X59qSp9hl0afB5
         Sq3pmUYivZN4QQNPNWewNBZfRak/roReu9HpcA/saOGdXKUGWjJDnZv2bLSrge2P3pQC
         m50Q==
X-Forwarded-Encrypted: i=1; AL+hErG+56208b8TLJn6CWTVie6NTdXuEu8d4zAYJX0T4Xp6cspxsHXeI3dByRs4Xq0aAfxyjpR4MvWmC7g=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HvarIRnC5u0ZTYFaqivCHZIlSFxd8DFgo6bJ7Qwn0zIR3KUYr
	OgmJpn/Fnv2o1+3EvKFtu0dfX0TKbMuDov5WBfCW262Pj4Lc2cettXadG5jQnvGomPdhn9LujHq
	GXpKgM5OE76xlBoLnCT2wDZnqwt8pi7xYtwOy/cg1SCHhqdaduDC6Imv1/2rtowg=
X-Gm-Gg: AZFdTZf2AYtryKxZbjLblQmEEqOU0kYM7uCdpHoijJdWQOX03GHuD1rRblLExUDHug4
	9tDXv/8qOiKYrXQu17qZI7mT88cSRU1RsWMrHE9RG2XLwmjU6kPnVS5vWv8tPLRkOIzkQdTdTh5
	ysFLas8vkm7opgco9uAHs3raWB91iDXAlqtosaP6Q84Y5X8DKghpvTJsw3yYc9f8nFQwcmb/uPR
	g7KP+DNZQOFDmtgNoTjRD9gUeBIFD+fL/cuoMx5P/YubbqgZX/YtGPhoQmcfQDq3728XYtch/GZ
	HEiR7XY6Dx+w51lEV0SBvNy1u8D7OAh6rI01+PPN8MzzEN4KrVBD/hopSfO4KaSYkizr8ENYIvH
	V1lEc5ahZ8PLs0OO3szn/OZ9G2bn00/281S09BX5+xluDo3ElHJmQXAm0M5Rzhtrx
X-Received: by 2002:a05:620a:46a9:b0:949:72c3:def2 with SMTP id af79cd13be357-94a82e19051mr255097985a.69.1796383917572;
        Fri, 04 Dec 2026 03:31:57 -0800 (PST)
X-Received: by 2002:a05:620a:46a9:b0:949:72c3:def2 with SMTP id af79cd13be357-94a82e19051mr255091985a.69.1796383916964;
        Fri, 04 Dec 2026 03:31:56 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:56 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v5 23/24] arm64: dts: qcom: mahua-t14s: add WSA speaker protection VI feedback
Date: Fri,  4 Dec 2026 11:30:59 +0000
Message-ID: <20261204113101.1141644-24-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX5O3ZHKtQtGsg
 mwdGUF93wAaJgsBguc+MjO06GZA6Q22BpJGaR/vU03I2bcjllMovxx8Od719A2l38/sT9LWmvom
 YCiMh9WYadFR/BtMjmQ9q3EzWSrvlxQ=
X-Authority-Analysis: v=2.4 cv=bIaDs/+Z c=1 sm=1 tr=0 ts=6b12a4ae cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=PlqI54VOmiubEWYg86QA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: H8faO7R081whoiNuWRvkEfX2SNt1u0Ss
X-Proofpoint-GUID: H8faO7R081whoiNuWRvkEfX2SNt1u0Ss
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX/wx6GN6r3VnD
 uboBECRhwibr0EQ6FzUvjZY9UgC1uab0MkSXhNStEQHrBAOfG/7VkLJ9Gjzih1JVnNoTlcmQxNZ
 Cx75UoQp0P89qx6ASYFfeTv4aca0TNrpvx9uBPhpX9W/LAYLsiA6IfByJDMFcRi7j2EGKJkPG3v
 MCR/z9U/cRVmUUJFl3HOD1ueF5uNWhxPLDaYAPG0rlFbVhySOm4LKw3GQ/SU2RRFElvFpgq3gYK
 YxyY5qU8sIf8ynUoqxSy/QruqmPh9udlXXXv3KctOkeimKu6hwe/OQV5TZ8NTBy54Pah8hkW1OB
 5AaQr9iMIK7zbDwHIYJLMmE+nOnLJvLLOTfx/ygGhAUHQ/C9qzwtidPGKOv48j8NgfZ6SSBUxZg
 nLFpU4Rt+Gretu2dlEk2892TjhIcW99MNlg8FZVwwLgdxkq2XM5uFvKKEgPZJ9NBzEmEM+T/fjc
 ksqqKjcHHgg1lGLl5bQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 adultscore=0 priorityscore=1501 bulkscore=0
 impostorscore=0 malwarescore=0 clxscore=1015 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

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

