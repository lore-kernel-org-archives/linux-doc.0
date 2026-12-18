Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797609628;
	b=FFRlHtvT2OfgGUxUqpEayw+vqv8qeTuX47w1TyYZ8bGYAhQQDmc3Whs13nc3F1aoZYNN
	 Bzo8o3DSFvLG3ug2jrG0GkF/f9SmBN7PJQZYt8ZvE6/pJOtfBRgNdQeseRxN0cxQDOEX9
	 DK69yDFGANONyS1MoxtoAqvVOH68tI/dfL6cCp4MZwE1io5cFdy5JZn1QaaHrlaw6kbQU
	 ao3IvYsljAMmiwZmy3Y7orD7jiNnjTglg7SB6TG6kqE6g3PIotLck5UOOwRMx7t+XFuHZ
	 IYHziL4LgFpSmhMvyASPELpzjf5hCaAHlJU9tuxqdNz/7TqLdQ5kZ3xi9pmrQ16Kb9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609628;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FQkwr+nza0yN1JlOMk5zBNEHDcLzFFO8+kbwtGFkOx8=;
	b=jQ9/odyKCbnX512p3XWCCskYuRgOPD/gzxJE93tNbJx3ON9yddd3BorTuxMVAWWT6cZi
	 0H2h6X6xJvbUGCQbvKh4EIr8ZhBVOsbYsQHYsTRTxoy01A6Tfg+VCX3wShWQ053BCZy37
	 VgaU5oI6wCM7+pQJejFa5h/K50br5sabIrPZrb8rrtUNZ2ZwLryktW4+vdsYrVL7yK61X
	 7/dHTsXzEK7gEO2LzjzWY3/g6DrqI3grF8hw1aT8t0IincqAr0/EFN6E6fcDll/SOqWWf
	 BQXj40jlD39upeZ0XUELYF1p/Coos/9XeLXF49oSHDiN7EE/KbGPD+dDI67CE6X7k3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OtqllZ28;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HRAJVgil;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E835606A337
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 16:00:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E835606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OtqllZ28;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HRAJVgil
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFtx1w755592
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 16:00:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FQkwr+nza0yN1JlOMk5zBNEHDcLzFFO8+kbwtGFkOx8=; b=OtqllZ28QEB2j60T
	cgzgxxGz05auzQa1HF0OkBkVXS5Y3/BWq+WEOVAXw5xWyOzx9hihqOVumP6kHLCd
	Y+EUo91UYWFg7fc18Dy+NDIMsn6GN+o3g1UNJqUh/qAu+KXcAIf0H2YEzL4Gsz2w
	ZJyvLsxQ3KQS54I/ms5/KuBQ2UZA6CbFwWwPOUC4bDPTTVmhMC6LcgIVvPKWBWvP
	ajsEi1HqAvip1hO4+GdW+3D6p6++ty4DB6LOp75tzoua32AYavGACH+WJXbUcZi2
	SorRBeMzFMqeFCDZgPf1HIuMOiuegg+wDOZ0b8LAAHCdGy+j8TpDXjz9nckueZCb
	OXSZUg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e0qva-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 16:00:26 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-946038e22f5so505972985a.0
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 08:00:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797609626; cv=none;
        d=google.com; s=arc-20260327;
        b=cO+2hWv81VLH4cwsTXxu9p9dBTwV3icApH8qbeVaek+r01XQio9DquBf5wxZRelyv2
         0mflLfEO2T8fD1Ldgo1PhHkH6U1JRstB4TCPVRoojYvJ4fw9olscHVPpmFJJZ7hXAY5n
         pm7dHj7FLSOFAZu7fH0JMiD9CDMlDqM9+Rut7P/kqkJVQLqMUjfeTvsEPiYLlEeW2tL2
         9AsfkK/dgecjXfGDK6C6bDGj+pP30Z7yM8YVJlJzFL6H54JG/fYQYcsjs+qkTfwQIBPR
         tF+NMs9Bh3sJPki0lPbErN5YutIqmgbYD0KvkNqk/rpxZbS1+2P1vlv4m/eZC72dgkYD
         Yumw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FQkwr+nza0yN1JlOMk5zBNEHDcLzFFO8+kbwtGFkOx8=;
        fh=StnOS9rym8qvlMQjEzWfzQhjKm2u8IkJyy6SFR67By4=;
        b=D8o5Kddex1b3MAJtKz1x33XOlcbiSG5cxDmTqhBVYabY3etpGWlTweWBOQMiPrEdQk
         U6VBpXnmJQcUECxNKURnK8bKfTsyKy8aoEh+ZLbOrbKgX1zk8jXDSElc3YllASSUfGgw
         +h+KEuXlqDaEoP+l1GFbQoIILhqyXSe96+FLePMrVQU9EY4g9ltSZNzpsSQDLnVj0vJh
         2RsAwDVmSXKI8FZxcjYmn6ECTx5q3A7gR1SHjpvP+A4bAODRjXdxx4rNr6OBvM5TviqI
         HIFx+4LmKyo8gbgFadepqDHCPQ1vFeHf3mAB4uOjpg2rb7mDrvFRUQP64m0CsVETKPH5
         G3bA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797609626; x=1798214426; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FQkwr+nza0yN1JlOMk5zBNEHDcLzFFO8+kbwtGFkOx8=;
        b=HRAJVgilTStmEZafs0MS2sl/Pd36Kgork5/+9WP9/Nuh24oza/Tl+MTlpqG06w5Iz+
         +sJfMyApbry1DWtwFZnMZJfTwUMkaIxDL9ELd+sjBOUURY5+tUEfp+/CNUCm+9U62kuS
         pAOAoheokXND4B+tpnM5z5cwCQPyZLHAyxMMrKxkqpmZzTulnQt4Ac1ZMVLEs6O8SDiP
         z1+nq6Dt39ouuu2omjMTYNuMgqkxP43mQa4g6aMDnxZjeNslFBzWjSp/myl9jC9Tw69r
         XcO8w/3v2B1DnEVe0usVdXmPImpCdq0Eajr78ndZ9PoZcZrrQ36a4qDvdHbR/URZYY+c
         xBnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609626; x=1798214426;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FQkwr+nza0yN1JlOMk5zBNEHDcLzFFO8+kbwtGFkOx8=;
        b=B3yKxCh11+r9QutxPcgNRIFrmjgkNY6E1AHpGpDvdKzj5liCUbe5t/99wXSiQDtaZX
         ZI7/QVB0FNUwt6dDnG/h+FiiiEk7jPSQtLzaEo5pft0vYMbgrOqTWcAQEeToXECJfzbV
         MI0xRGi3bCjcLpcLql7+5/G/sNYlrgJhcd1sXrc6vOIOIlcwHTSlulChBdV2ilZUIec3
         hlImiZjsXHt/r9lOzkl5xhGdRiGMT+5gGQqU+gq1Iw8Vo1RaGJt2gmRgAD2T+1ylEnlL
         EZuEfUcwmjatYKBRqNb29nt7nsNcUk0Oobdu2PyCXGmpLZvFch1Ta/Ge+c7DjByZphfg
         Zh8A==
X-Forwarded-Encrypted: i=1; AL+hErGHi2/sBXdm9mQ6eR9sQHM0kd2GoTxL9eweEn14zyxz0PriNIAiu+8SVdL2XokZRJi7Wkad9g6JEaI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRDXPrql/mAVxu0/rGYRDuO+fR0z/qJuT1iS9f/G4btv3gfdHl
	uaEZIaC3O/I71oXq6yMuiwRFpUc6Pcfpt1rb76yzRVxCLH0sPFmub25saej5cf+9WGAiM+usDTj
	RF6FfQUofF7DzVehtD03ywd9gflZ8+E+v0tHS0j+gufTSFQsHFLr3McsYUmkm9LNJwTq0Fz7UdY
	1/Ohx86vW1qhwe5tio5n842tUzUeSGgy0HE8MqnQ==
X-Gm-Gg: AZFdTZfoHng2a0J0SlqY6aPZlEIUWRMg0EZxKk6iG2ueeH/dQCtSGDxnmkTi0L+cXIL
	2P5uVrJdm/+K3HavKZsrwFj7LTmiZEDln7qseqUOpcHmUYCE5UhPrmoyA/uqdx8DOBtek8gAijD
	eEtE6MLpTeFEuGUDp6TOT/H+ksA4L4MQK5pnQcHlTzSYO48KiULek+GvYy9D8VmFyBwQFPjrhoN
	aGyJw6hROhiHwatq+3n+89LQ/bVNrQ/jGYtIosx/a4+itbUhm/0EZ7VcS4osr5gGBxSBINy/tti
	uspgUMvkHGGH6gEGbnTCwBbwJdBbwFcuIxZvlDs=
X-Received: by 2002:a05:620a:294c:b0:949:6d95:f63c with SMTP id af79cd13be357-94f12e8ed94mr1022369385a.56.1797609625390;
        Fri, 18 Dec 2026 08:00:25 -0800 (PST)
X-Received: by 2002:a05:620a:294c:b0:949:6d95:f63c with SMTP id
 af79cd13be357-94f12e8ed94mr1022350785a.56.1797609624413; Fri, 18 Dec 2026
 08:00:24 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-t9xx_driver_v1-v15-0-14d1ca382e75@compal.com>
 <20261209-t9xx_driver_v1-v15-3-14d1ca382e75@compal.com> <CAFEp6-0_k21HmvWbGbLCGh6+RfyHb-MuzHf=2P7Ns_X-v-dA6g@mail.gmail.com>
 <90b01206d7754a3aa45c1978cbb45f8c@compal.com>
In-Reply-To: <90b01206d7754a3aa45c1978cbb45f8c@compal.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 17:00:13 +0100
X-Gm-Features: Aa3M54qH8fVtYXIo2-0QgjZGEPcmJHI2BA6a4qrM2UrNv-ExNXYeXIOdCG3OgD8
Message-ID: <CAFEp6-0whC3MU_c2bFLDrBnU_MgRbQNYMBsscT7VpeW+SbGSnw@mail.gmail.com>
Subject: Re: [PATCH net-next v15 3/6] net: wwan: t9xx: Add control DMA interface
To: "Wu. JackBB (GSM)" <JackBB_Wu@compal.com>
Cc: Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Wen-Zhi Huang <wen-zhi.huang@mediatek.com>,
        Shi-Wei Yeh <shi-wei.yeh@mediatek.com>,
        Minano Tseng <Minano.tseng@mediatek.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        "Yu. Robert (GSM)" <robert_yu@compal.com>,
        "Chang. Jeff (GSM)" <Jeff_Chang@compal.com>,
        Eric Dumazet <edumazet@kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
        "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
        "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>,
        "linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b25589a cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=3D83DlupAAAA:8 a=EUspDBNiAAAA:8
 a=BNOLbXI2znTtrP9slawA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
 a=LLo2LcjZcqwTTUQ_I4Ao:22
X-Proofpoint-GUID: FBE_RPyBe5KPRKVpyl3TAz-XLHcNNQXW
X-Proofpoint-ORIG-GUID: FBE_RPyBe5KPRKVpyl3TAz-XLHcNNQXW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MyBTYWx0ZWRfX6EsYC2pyRx8o
 YGu4YrY4N/PO0Emn5wi4B7BtAdCQQWTBlHzL3JoCtAXgM5lEZKsG+GKrCZVosfGlL9ZDFCUG1f1
 n09GkilaKU4yBZXxCodojI41zjpQqRiIn70WXnf4vZU02sJM4NTj+Bd3fDkPJXkTrj1tws1nG8v
 j1YEljKGwtcGZgcdaiF5PLZ/Bs9sWtLnTQa/p/HUuEYKDUv1JwMdDV6fYoauP1/WC3JC5dxLl0h
 U6TPCsP29kV1u5zZQkdEJQ8uOJUV4oQ+mBHxskumUeI49wvZp8YoVWaF/htnbVYBRdqi4mQ1fkA
 9Ulsy1zdz+mk9LqrH2CxNDwWOKveWYU79KrDwoKt1JvS5jRFGPLm+AYoI6Js1kKhGlIo/S7La7R
 Vig3H63ePSEfSr4snWF/ni0O0ukjzYrcGU0Wx6BAODYYOyIrLGQclg0bAoSMMstZ9+HseA3q1vG
 PHZyMUO/7vKVp63fDCw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MyBTYWx0ZWRfX+ldYPXSYFGui
 qprqrbTW2BpoDJ+a5jCLZ5RvaH7LXPL2Uk0I+1AxRnx96KrgVidArQQoQkaahHG6yS1mqPS+HeM
 RVOn/ytgXkwbhZPDkMAkjJtvQYpTIhg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180063

On Wed, Dec 16, 2026 at 2:43=E2=80=AFAM Wu. JackBB (GSM) <JackBB_Wu@compal.=
com> wrote:
>
> On Tue, Dec 15, 2026 at 8:20 PM Loic Poulain <loic.poulain@oss.qualcomm.c=
om> wrote:
> > Took me some time to review this, and overall it looks good. One thing
> > I'm not entirely sure about is the need for the intermediate
> > cldma_hw_regs table to store the register offsets, but maybe you
> > expect some hw variation at some point.
> >
> > Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
>
> Thanks a lot for taking the time to review this.
>
> You are right that the table is not strictly needed today: only one
> chip is supported, so there is only one set of offsets. It comes from an
> earlier design that was meant to cover more than one chip.
>
> I would prefer to keep it for now. It does not change how the driver
> behaves, and it keeps the offsets in one place should a variant with a
> different layout come up. But if you would rather see it removed, please
> let me know and I will do that in the follow-up series.

You can keep it as is.

Regards,
Loic
