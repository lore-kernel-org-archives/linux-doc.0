Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016336;
	b=EYbQZg39C0w5KBQHGARSPlN0ZuSmYlpPa4vjDYcZ0JaXsKB5vyjdxT/n62KOmXOk/OTt
	 I0piL4Ux04W4lFl8fR6YWALhtz5hqUG/3uPRgqlGXxy6FSuR9gX8o/YkWC8+AAARRkfvs
	 mpEsOuLPLmtRq2v8HOl3iNCB4I+IUUzxQ37fkeYI5uo6mq0xzTavEu7mwVQPPacrnIT7+
	 JbyGrD8Zj8+4sZtJGIMiiomFmYJC4DoUOQizds4NNGFO14m1LR47At/vJ6XylXNSTrsEW
	 /xT7pIhpcRq6oiQkmDKp5J/MN8ZnHPk9llC2ZYm0EUXZ8PqAnd2ZE8B6KgSg5wKjANg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016336;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=C2q3xRjCtXUDZQDsk3WGN4MO9M6ZMY0NJ6E8oBVXXxI=;
	b=VVBWHCCg1MeNBC4rfhV1tBIYk51xV5gdVmFwEdHBa9PM+QLHp3ADr6hHSu9KraebsiBy
	 HYzExWydw0182FookugVO2gVf5kxbkmBPlfR5aHmMpP27CLj8WvU3/Xm1uI89f2bHImCE
	 xMMTTMTYIIFRPBVEuV7rcuAuEhqNPrK6YizdEIxPBA/GRVnA8rWiV0B4k/vvs/vbLo1WG
	 R6CC44mT5qm32qhCdxh8d5vUUJqSev9JbrnAmMwOPRx+QIJd2YHYUlbiD4lLLmW0Wd2V9
	 o9NozZTXuuvVP2s3eHW3s4HJuBfDMvMnnhOH24/ZC+nwtzwWLMzxiaP2oZKrvX0h+NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NhLrq/cN";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kA49RlW+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B53606A33F
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 08:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3B53606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NhLrq/cN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kA49RlW+
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pZIi872572
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 08:58:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	C2q3xRjCtXUDZQDsk3WGN4MO9M6ZMY0NJ6E8oBVXXxI=; b=NhLrq/cNvQvT1DVL
	qLiP/Om3AIQQJNm8UyS5brg1cVagyjujyDVffs8DW4fwKhuEfAG5awmRfOT0mdlH
	N4C6otpGFjwdLm45LL2LlQko8yD2rbWv3aS3wi5tJYuw8xnZ+q0izSVBJM0bk0de
	6hUHH11rihtlSL0pORYqtNEIaW3HONzQ1C3btWeT/aW5SzLEYvtYIe8ulfQjSC4h
	aQd9VV3z+qgm/GfXkAYSqkelgTpP8PNNwpzE+Gv7rhdWaiYkq57nVNGI3nhHCDu9
	pbBzIYgjrRwt4EJdR1RYXEsQ0juGaKiJXsRAUoi15kE0Xb2xYEI2mHFKYSEU2lW0
	8iCXFg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj3dv5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 08:58:54 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f7607efe98so18595585ad.0
        for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 00:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798016334; x=1798621134; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C2q3xRjCtXUDZQDsk3WGN4MO9M6ZMY0NJ6E8oBVXXxI=;
        b=kA49RlW+8EZkGcT+EL2qHzgstcAaTyq3cJndx3s/5InoOFeKB0Y50mjfAa++ydXsZu
         JyPBuGWNDE1F9SP+7ggGCDblOL7KF9mY/gC8Fq0P3UMuP5rYRDKcAcTKR01Ke2XP7lHW
         bO/Y0t1gONLf/tFhBI813U/n3dr95Dg+GjatWg4i8Y5iaNGMwcruTb6b3fEgTcDQJokb
         BCQnWIHyc/UKjWUOajAXcW0S5kzqFk47oyX7Wl6JvqlpDEp+4/46jg/vuxYJBIqTzTfN
         6RIx/uXcTLig2RpuX+/oweSujHb1v/qpBkXpTaKcQ3ovppr4ddUEM/3r4tzYrQD2zr/T
         tf1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016334; x=1798621134;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C2q3xRjCtXUDZQDsk3WGN4MO9M6ZMY0NJ6E8oBVXXxI=;
        b=eW8a9p6VmHiNNn280Ff9ER4D7pAAPC2sfG44xjd/1Up0x9XO9e3GJ/dHoB7mbWeyyV
         O6fuTTG7gyU8bvS3TghzfWkNdN5hurl67UM419dO9dVYj+3LOJprgC039SJSUTVea4Ok
         k2hficyMnz7iHqRJe3hkYYFYcPz7WKazsULZzPbkoPx/5cQxb0BEOjZ4N6BxkJZVEC+U
         /AzlmsxmC4BkPd+wJF9Y41fyYt8kRHsjPjnsfQlJ52BR9UxqBkMhc5TV0mogUA6QWkgr
         ilQs7thhXFhysinx7LOA4Z7Iesmmyygps6QaoiR8PXHQm178V07qWEYJMI5piaNqqjcL
         Qudw==
X-Forwarded-Encrypted: i=1; AL+hErHLp7B9vY4KjwMX/IF4hLhxhz89cFAvrpFiCLfRVWqJPVQDwMiIgaCGrLJ3TYOHwnAkg3iHY/seIoA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2ZT3QqhPo/G2xSfsdx1G4POM1X+V9kf6HPP0KhlkTA6K9Ju0G
	arYenmwXey5bC3qru7r0hUBqaZ924idMee1bkUrQwj5Tu6NVE6sLh4KuO8SURm0qSRWlRCh545P
	K5mknwN6YN93GoGTGPvk5656dFHQBHYs5J/+NwScjDs5B5+eWFsL47QLoCnIxfTM=
X-Gm-Gg: AZFdTZemaNKb7Gqmv9asrZMb5wonY/D/bBAmZVMxX0ykxdL2AJFG3vdQBZksTtGMEZd
	cSWMZpZXBfj5Ik2mrvtVp1R+hI1DQ4KYtclTC0sr0UK+lXMZcrvhCeoyA1Kd6iokTP9fwLz91EW
	p5TYiVOwdEMHIygaL12s4FVPIr7oTNnFjIlGSMY/abGadGJGkWcmif4ypyVXaY8vWxutXhrE9Ff
	kcyWmUxq7KrHIkmYadl5UIw+aCHeM8nCt0fbBubLjWsXMtj0bfjBexCTP5EreWC8BvQFx1UIkmf
	RQoKNuYhOmTxbHu1T7u3l1AuvigS9AAH59DX2HyeCsfY3y5Z0GlNohG0XGWme3k29y9ojZr4s14
	DOFHZ8srvHPVTduQr+dipM/PMTYDKvfJCRvGW9EYk5/OjxfHjTkUgTnOR/GHQK8GggC6JDcQoPG
	XMsq6rpdC9zNbxsrAzrQ5aEdlI1F6NP3El/ArHhe9jCPe01WIg1Q==
X-Received: by 2002:a17:903:1a4e:b0:2f7:5ef3:ea5b with SMTP id d9443c01a7336-2f7722ff9d7mr41301415ad.16.1798016333655;
        Wed, 23 Dec 2026 00:58:53 -0800 (PST)
X-Received: by 2002:a17:903:1a4e:b0:2f7:5ef3:ea5b with SMTP id d9443c01a7336-2f7722ff9d7mr41301325ad.16.1798016333213;
        Wed, 23 Dec 2026 00:58:53 -0800 (PST)
Received: from yushli-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm88882175ad.66.2026.12.23.00.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:58:52 -0800 (PST)
From: Yushan Li <yushan.li@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:57:03 +0800
Subject: [PATCH 2/9] dt-bindings: sram: Allow dump-table subnode in
 mmio-sram
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-memory_dump-v1-2-d2c00c463ee4@oss.qualcomm.com>
References: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
In-Reply-To: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Jie Gan <jie.gan@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        Yushan Li <yushan.li@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016320; l=2305;
 i=yushan.li@oss.qualcomm.com; s=20260518; h=from:subject:message-id;
 bh=QAHqdj1aTquMZITrwxW5ahiZm8pnWiTnFn6ruK0qK00=;
 b=YlVXEPmwubjfno+tYWbTItb7TMDnFDpk2S4q+/BmcxE2BWhHIZYiWQdN2fE4sZ245YSa3dPOb
 GcSOK0Hnn/sBdAE5yxivdQNS7OLfZTgJtDEMnC30csBSx1eEK8mp51C
X-Developer-Key: i=yushan.li@oss.qualcomm.com; a=ed25519;
 pk=GNPNDTyE7g8bLMhurnY05ASKFhtWcXHWQBt4AVdKb0I=
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2b8d4e cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=fSIXLigcwU7_OGwIagAA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: 4-sspgV4ez7qbjetG_AY1aTUlW2vLAQm
X-Proofpoint-ORIG-GUID: 4-sspgV4ez7qbjetG_AY1aTUlW2vLAQm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfXzsFNSjgGSvL9
 gSK8wQ76zGTo4CAJhDgxg4r2nJZ6QmulMDeR/wxVHo0jfzPS9GdoeLO43RBHh3Ig2dBIbhgOHi/
 MhKqxhaewCf0RUiu9oqCW/kWTkueEFk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX819eBSaXuITa
 eGrHGByIjW8fVuU3sORwCKhL74PC2xucqn4vKcqQbVaHwPzrjwEzeg73h8trOZkEStQ6qVH3G17
 UV6fRFTO8zB1NBSGN3MWfAp2wfePtaelWAP0CFOyDFb5cqCiAtxMjh4/AB2S3CNr46S+5QtVChv
 t+wFMDgKJbPir7AE9nw38QOLVov3mc86GS4fTo9m/DusNuvs7sJcoLzxKL0WZ8OCT3OsO3TX2M9
 chHKtMnqssu5A9fj331X97gVvAiICBuR1H77B94UTlQ85WVI7PdIPiuZ2IB+ivdIWd+LRy/lzZn
 OHQRRnnvgXx/ex4djHz3gNPx9b026QYVAmJ3mQneC+OZQqGMYvdDi3FoLAQNX6Ne6udkQtuaFtS
 738IAzBWrOGzyhjmTsJH9VSjofsCEgj1LQsUPGfQxAIEvLzaR3Zyxy8IJn0FYrar/HaK/WaWLwO
 DqJOS3TxiDnewzroGJA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230033

The generic mmio-sram child node schema only accepts a fixed
list of compatibles and a single reg range. The Qualcomm dump
table node introduced in qcom,dump-table.yaml needs two reg
entries, one for the table base address and one for its total
size.

Add the qcom,dump-table-48 and qcom,dump-table-56 fallback
compatibles to the list of allowed child compatibles, and allow
up to two reg entries. When one of these compatibles is present,
validate the node against qcom,dump-table.yaml, which constrains
reg to exactly the two entries. All other child nodes keep the
existing limit of one reg entry.

Co-developed-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Yushan Li <yushan.li@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sram/sram.yaml | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sram/sram.yaml b/Documentation/devicetree/bindings/sram/sram.yaml
index b09a70b3d576..416156c9c1fc 100644
--- a/Documentation/devicetree/bindings/sram/sram.yaml
+++ b/Documentation/devicetree/bindings/sram/sram.yaml
@@ -101,6 +101,8 @@ patternProperties:
             - arm,juno-scp-shmem
             - arm,scmi-shmem
             - arm,scp-shmem
+            - qcom,dump-table-48
+            - qcom,dump-table-56
             - qcom,pil-reloc-info
             - renesas,smp-sram
             - rockchip,rk3066-smp-sram
@@ -112,7 +114,8 @@ patternProperties:
       reg:
         description:
           IO mem address range, relative to the SRAM range.
-        maxItems: 1
+        minItems: 1
+        maxItems: 2
 
       reg-io-width:
         description:
@@ -149,6 +152,23 @@ patternProperties:
     required:
       - reg
 
+    allOf:
+      - if:
+          properties:
+            compatible:
+              contains:
+                enum:
+                  - qcom,dump-table-48
+                  - qcom,dump-table-56
+          required:
+            - compatible
+        then:
+          $ref: /schemas/soc/qcom/qcom,dump-table.yaml#
+        else:
+          properties:
+            reg:
+              maxItems: 1
+
     additionalProperties: false
 
 required:

-- 
2.43.0

