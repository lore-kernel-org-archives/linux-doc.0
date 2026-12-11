Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983684;
	b=ROceKG3iUrqtk4ZHYQzn9+4+LqNQSPEfFgtGnUMunqae9SIO3JKIaEupL07uH4aVGFhI
	 fJzLscYJcyOtMJnmQgRlGxF+ihlcedJRsjWjjswaz7Iev9wmDZ8clIIjI/Kng7hiL6nOs
	 kmIYbxfW3sIaHfUQv5XE31wsxd/DBqQRXskC6zvdoME45ux49BtlSVj+eQWjL7+0ENDKP
	 n7JJFUU5bhypbyM2Ehh2Mk4YnTVndtuHKi/4PULkl+3WFMppIp94S+yornS1jn5J0fCNA
	 M92yeRlmrbdAaxzOQZ0mcpYkSbh4S/C1dRso72/SBCwR5OqrX9x3GjsJekfXJARhcUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983684;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/leDKMRkU5308iXgwGGQxDkWjPpo3ACY74Xc5FbVDew=;
	b=SO8hOEMg1AckMyrkyhKfQkCGJ5WJVM4fcoNK08slqgmD3HPImlJ5EiWCICQALAtN2UtP
	 mm61mjR3DfINQCpqem7sH0V39Wnp5RhC9gBD9mMtunz6B3aOw//oUl3NIci1wMtBTGb4i
	 vEJJWrS0qIbbVG1IA8/fNWmmsui8OHJhQazJq5YJKr0PKEiAlEnDvlvNOY9+jhUo1ICQD
	 d5RxPNk7T7GffJX6rZ0JBkrC+CFwm/kSpEz9vWGn2+qOARM4yWivQtVVG2FbigtfgXvsI
	 qIPTa+LclCk5VNnjq5/pu6hR+YeHwrKBhDxIX7wt6SjMrBhqlvbxhNamU49HYjXlFmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=muIC+0Z+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ELSsu91h;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B9C0606A32D
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 10:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B9C0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=muIC+0Z+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ELSsu91h
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pZoF2019775
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 10:08:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/leDKMRkU5308iXgwGGQxDkWjPpo3ACY74Xc5FbVDew=; b=muIC+0Z+tA9YmbmX
	fwzYns8mdS/wPpYcCyXJ9IcfbI2nVorXo+AlUPq/19Mxrsz1615/3cT40+3wnR1v
	i+YPQ2Wyb8SGsPm194SgDbJbDfj4SIVNdqu9kfwgqT9BOcjHnMS/cpI/0repRidk
	t5ohlJ/oe7B9DL1i3MpbVoBaDY+qQEQIAdBZHumzuzdTc8ndJGNL3DcoK5t3PICQ
	20ACTLauEUVbI1eN+VZRiEJgac14pcsy6mnlI+HEtuuOlROc9mkDoCTqAgY9bUut
	JLC03Xv5jnW2Nmz7K/qKDjbGYEbS2ixn8aptesshHz2Afi7tKf7QlWM4d1Bkgm3P
	Ww9Ejw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1tuhd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 10:08:02 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so13233485ad.0
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 02:08:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796983682; x=1797588482; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/leDKMRkU5308iXgwGGQxDkWjPpo3ACY74Xc5FbVDew=;
        b=ELSsu91hICJYXRPSXnS0slHB+v+EUBBFltwS7fIrb4/x42TEunnrhdRZKdKaQK8/F/
         X41rn0zmXzjHiPpQN7EdmBfsjnTANaqzgce5VS1KNqUkRHiWQIpc0jeJlwzFiJM0PM7+
         hlvf5Oq+41ZJnsRMG2HoNBTwoP6Mpe148X1HrDaNZgeyY2xQ8330Ze331OiDCFK11lCG
         SLugPXJRiqrucv1SgObQS0aBPCMgxFQdQaGPBHtNdA74qdJyIFy19jzPtVeJGE/tEY2m
         PxddPPNv2GkKCMYf2XCFULF60NUfno60PSQd28PXdFEwY5aehBVkXoZ7897M1iOSu/Tp
         tPFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796983682; x=1797588482;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/leDKMRkU5308iXgwGGQxDkWjPpo3ACY74Xc5FbVDew=;
        b=WUfoFacbo+OZqdf7lTgXTP79vlKkAw8oOjuh8dUNqLKe1S+gMP93lFqzbw9uCOp2KO
         sYzlOQj/Ly0YRVK6/LSc066U+fzqJvpIbho7pUJHBwml84HHX1ZWcTSVCde6xw9G59Mq
         9x8NjWkv+tAr06eyD7sALmupIDb8zqpNslNoOWB6mPm/kb+8In9aC3Ts/G1KxRTBTu3p
         FoqQV8+ztSqsJFOktqvqYK3VzHguujAS/BjXNzgTq4Uo0nftlTEfTP7Tbny8g3rR0Iwg
         IgIb7ITB//ZhEVRoKhfhRfNmqYTqHTThYT/WN4UC41IyOy1W3W/jTk6GfvpjTnY4S+j7
         /dwg==
X-Forwarded-Encrypted: i=1; AL+hErGftxjvxdAr1Up4HhXje6zA0GtPZnZHW6hZQa3ZY8k5n1pqMSgEiFHSXnBEkUoMMVFj6Gm8FYDHp5M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJXd3jYtu/oNn6Hjc4NmgPKH+BR6qVFRMmbSVZWGnb4jX3NNpb
	Fty4AeOWz38vRpihjXkQLOo+X8x1nr77SRovDQFMPFqKKuRtByft/YDottLa9bUJ/Vj3CY4iqKN
	0q22nBPQv3UXy5D7KJKBJPI/qZxtFEjYpBECNHmASZfluwQpy82etn25ZdrCug08=
X-Gm-Gg: AZFdTZfauo1f67jv/ZoNwdO6q0tdJ7s8JFI2O944Xt6eYRXb8AvzWLOndODhVuq2JQU
	E/IPJ8YzCsZ1cL5e9+ij6bkBkg4hTf0FDQOX4zgfajNSoF7T4eGaE7FKT6R9vhs+gN6T9rpevl8
	CqzIpyi5GYAtQrmw5/eHF7W4YuVNxDQyiRDwR0aX+bbI50gIrYfwWUJsCfvACTv9F0flOGkcp8a
	ZDg6Bp/P2RhxiA/jUhunpZ46dImdqIfs2vAL/vUXec5dm07FXdrRT9WeW3zPXBbFJ1B3Nt+SRgY
	DY78dMlQHliWAH88HPkUsp+7Gh3mJc4QwZYjEaxMH875kR3hhUlgFpDUcIrZzOfWV4fShSIxMLG
	1fX9PpezLmbTol4ypqqzQJHtvWdpbfTMKZzZ8uro0UwuoNT0tYXELdr1Y5GnFZ2K987cnL05/g/
	bm08FXEXk0aLIT8tOtRFlyzbBMPd888CaQaJ5L
X-Received: by 2002:a17:902:ce8f:b0:2ed:a96:8a03 with SMTP id d9443c01a7336-2f47bb3b80dmr24420985ad.55.1796983682017;
        Fri, 11 Dec 2026 02:08:02 -0800 (PST)
X-Received: by 2002:a17:902:ce8f:b0:2ed:a96:8a03 with SMTP id d9443c01a7336-2f47bb3b80dmr24420555ad.55.1796983681479;
        Fri, 11 Dec 2026 02:08:01 -0800 (PST)
Received: from [10.133.33.51] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9b670fsm13746505ad.70.2026.12.11.02.07.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:08:01 -0800 (PST)
Message-ID: <b9ce6f49-02f4-4f45-978b-bd2a28ec4b4e@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 18:07:55 +0800
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v3 1/8] dt-bindings: net: qcom,ipq9574-ppe: Add
 IPQ5332 support
To: Til Kaiser <mail@tk154.de>, netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap
 <rdunlap@infradead.org>,
        Lei Wei <quic_leiwei@quicinc.com>,
        Suruchi Agarwal <quic_suruchia@quicinc.com>,
        Pavithra R <quic_pavir@quicinc.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-doc@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261210193823.1419650-1-mail@tk154.de>
 <20261210193823.1419650-2-mail@tk154.de>
Content-Language: en-US
From: Jie Luo <jie.luo@oss.qualcomm.com>
In-Reply-To: <20261210193823.1419650-2-mail@tk154.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MCBTYWx0ZWRfX1OJbwbsjGre+
 qUXJP56oKhDnP1jE6W+jKDaLfmn7iMtOenJ12HH4tlmVUTVWeGK166vXt0wh0AdfgvEqOoGC5rV
 2ttma5EGCyxjty/DxHtsrkr9Sf5irMVKlJhyIJ7xxe58jLEBM8hcSP8sPO87xOJMEHTbBDXIVVd
 tbP0rUXwsP26uM51GRXKl0UPePz3vs8nDsjUQJfWnwHmlfU2haFS6RiSe1R0QuXsdNvvWJj1V33
 oBzgTYvM6mTIIm1TkkyQKSotctnn3Jy8xbFFs7+WIe/ECoeheMCxTteUa4UC6NHVKERK0CbCUza
 l62COidp0nbLClingSs/7EV0vAl4us0dkL5tlP30hxvX3kfCAUi3LgB0e1PPrmMa5LpCa1tspqp
 +7lvrI12MloeLRR/zlu87XVh3b+FVrI/CnTRY7aowBQSEbXokxttw2AELFT3WzvuP9HWnoLWnzR
 fl32jz/cUYeN81ME9VQ==
X-Proofpoint-GUID: DcugL23yUa_0nIxpi8C37tbX1ICbRI9R
X-Proofpoint-ORIG-GUID: DcugL23yUa_0nIxpi8C37tbX1ICbRI9R
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MCBTYWx0ZWRfX3MaIbYXA0xl/
 XaulrZfGEGYq8msQL/QxCXwkaoutf6iuvSyuQvvkyWbx+/XnKqWr4n7Tvy9SCfeJbR3Ld4KVkt+
 QqX29JLhpO9kWh4+t9n/ZbEJJSROvLs=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1bcb82 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=nSWylTmFGROYY2x7j-oA:9 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110040



On 12/11/2026 3:38 AM, Til Kaiser wrote:
> IPQ5332 uses the same PPE architecture as IPQ9574, but has two front
> panel ports instead of six and four interconnect paths instead of seven.
> 
> Add the qcom,ipq5332-ppe compatible and constrain the interconnects
> and port nodes per SoC. Apply the port-count limit to both container
> and port naming forms.
> 
> IPQ5332 also needs the GCC IM sleep clock. Keep the shared EDMA sys
> and apb resets, and constrain the PPE clock counts per SoC.
> 
> IPQ5332 EDMA has 24 TX/completion rings, 16 RX descriptor rings and eight
> RX fill rings, so the full EDMA interrupt set comprises 49 interrupts.
> Constrain the interrupt counts and ring names per SoC as well.
> 
> Signed-off-by: Til Kaiser <mail@tk154.de>
> ---
> Changes since v2:
> - Dropped Krzysztof Kozlowski's Reviewed-by: the reviewed binding used
>   positional EDMA resets. This version uses the named sys and apb resets
>   already in net-next.
> 
>   .../bindings/net/qcom,ipq9574-ppe.yaml        | 91 +++++++++++++++++--
>  1 file changed, 83 insertions(+), 8 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/net/qcom,ipq9574-ppe.yaml b/Documentation/devicetree/bindings/net/qcom,ipq9574-ppe.yaml
> index 96e9b9420892..f3708a33ce47 100644
> --- a/Documentation/devicetree/bindings/net/qcom,ipq9574-ppe.yaml
> +++ b/Documentation/devicetree/bindings/net/qcom,ipq9574-ppe.yaml
> @@ -74,6 +74,10 @@ description: |
>      +------->|             QCA8075 PHY             | | PHY4  | | PHY5  |
>       (clock) +-------------------------------------+ +-------+ +-------+
>  
> +  IPQ5332 uses the same PPE architecture with two front panel ports and two
> +  UNIPHY (PCS) instances. Its Ethernet datapath has a CPU port (port0) and
> +  two GMAC/XGMAC ports (port1 and port2).
> +
>    The IPQ5424 PPE reuses the same switch core, but wires up only 3
>    front panel ports (GMAC0-2) and the single EDMA FIFO interface; it
>    has no EIP FIFO and no ports 4-6.
> @@ -81,6 +85,7 @@ description: |
>  properties:
>    compatible:
>      enum:
> +      - qcom,ipq5332-ppe
>        - qcom,ipq5424-ppe
>        - qcom,ipq9574-ppe
>  
> @@ -88,18 +93,22 @@ properties:
>      maxItems: 1
>  
>    clocks:
> +    minItems: 4
>      items:
>        - description: PPE core clock
>        - description: PPE APB (Advanced Peripheral Bus) clock
>        - description: PPE IPE (Ingress Process Engine) clock
>        - description: PPE BM, QM and scheduler clock
> +      - description: PPE sleep clock from GCC
>  

The GCC IM sleep clock is not for PPE, so it should not be listed in
the PPE clocks, please remove it.

>    clock-names:
> +    minItems: 4
>      items:
>        - const: ppe
>        - const: apb
>        - const: ipe
>        - const: btq
> +      - const: sleep

Same here.
