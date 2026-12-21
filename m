Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797842068;
	b=EaEjixqg1m76D7kREHCaru7WhNyTJgwPQPREFfPgTbvQlPyRghPUwXCNti8sNwcJupmI
	 /pbzJP7kwMcDTTTki1en7tHwELvG7S1IbOYcbObJJ/YklB4s0k5tfH8zJj6i2GcPag4vy
	 xY2rpEr8bmivHRaEnAlpIHoTkcedubFzrT3VfYYGwEaLYRjRQGoTrBYwUcq/HDQCzQxKY
	 H2bsKXTeoVEpDoEewZgrQoAKavApa9E7feThX88kH5Lrynx8Uiao4RF4SoYlKVAmeCF9o
	 U1BWGp0VR5VLSF7jXA+YhCBmnEkiyDmN1psypXgJrxSuTYBbePBMyV4PqaYIHHZ5NsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842068;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fTl+kQ8hslcblOvni7pT9DnxOQY3KsW9CovyePzPWHE=;
	b=ZhuL+FAT1Sox0uYkWJqK/lJgIGqztfGJ7BB2QWKwsBfs8xwnM6U+mq40r3HDEXN50gaI
	 5wyXeo8TuAir7s4VKYR1mM7xnNnyzZ8MsXwRscCZNhaXi1CruKqaUZNhjX/DydY3HsIJo
	 kO9RO5ZXsrphNurCTrDNdxzPtCIeXV4XtsilPTcDiMOKMTvTHIpaWmjK+jZ05J7HSchXz
	 2JwoCtPrEI4F5ti9gKek0sThLqACF14oHzz/C83FNkCzULpdAHHLr3xI2PafR0zrWJuAu
	 DbVdQzDYWvbqmW9z8+Tt1J1EywqNSHTtzFIfeCQa2dR3dbMecQbL+FSCrBPPLvOZZpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mn+FcWZp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T6hE13X6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A27606A334
	for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 08:34:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49A27606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mn+FcWZp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T6hE13X6
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pBaM1846826
	for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 08:34:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fTl+kQ8hslcblOvni7pT9DnxOQY3KsW9CovyePzPWHE=; b=mn+FcWZpKGG89Wne
	rLXfPRM+FiQDRlH/oQOdsi725kZ6c9UPv2neMDuZCqMfwiQ21IcwSxYKZQ8NiLi8
	av5BBlwZkXiVwOguX/uQh9yBpNGiN31yQiNklmDVCG8jBP3cSwwBhZVMfh1CJZYt
	G20xt6k7Ec6fx58q1s8CtY6olgKzGYOjiYXByF2DZD7lRPsQHQ/qlIeKZwRWVEpM
	M/14kKtPpo7cuhHJxTInNo67yaWYL7/6irh1NhzhaNp+ItBKBRr4COj4UDKWBrBI
	k1lrI6tUtrLNq9sI3rw+wip9yFIcVyseQaKDouXKaeCPcCiVXGxT6Ryfy9X0a8AJ
	gBlyDA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j8cp1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 08:34:27 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-95275a70b81so248518385a.0
        for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 00:34:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797842066; cv=none;
        d=google.com; s=arc-20260327;
        b=GA12HSUecgB2L8ETq3GWJPDWQZi0N6OYFB77m6J8nPJCppgFLnBZ0kjeOpa4Aby3ah
         3T5xyjjSN1qpJyWTU0DK73FS1P1GOtnjv2QfpUcXGjXQjXYsrh797nVLkvLADU2i+Ody
         nMK8ylWLXTaGtKeUL+Gg7DqS2fqbdq6cNT1FVONfmxB0I49fW07N9XeIx5029eBckKqC
         7wfOiTAYYbvxni5k7oj2GTBcOjeFDSt7O/sFe9mgs59V1z/h8kCuhEI9uTN7WVH5L8x8
         V/hCUdZyxM+luEBTWZNTWkdXviCbB8q8Xv0r92i/phEnQtYNgFmI3n+7wOCEAHEMNDpw
         JTCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fTl+kQ8hslcblOvni7pT9DnxOQY3KsW9CovyePzPWHE=;
        fh=fNnZHk9Dxdwk2DUEix5WNJ0GKlRinXPVc/4LMTM/ESQ=;
        b=pWhQdDczGK0kM78FyMNGwkL++qBYt6d4SPVa22UKwE1RUdjYxsfdufZsRwfc99zAX7
         IJt3DcgNUdqoAFsF8PrgzhiDafBT/1eboZPPe4utfDjGMBhlLjc5hccOdvBRIikM8Phx
         8mWDtYXIVdctsS9E5i1zWbejPr8TlicSyIcb+Lhxlbi+wCEAE2Bo3dH3WQURGkPvNxvh
         MLGYIAr1O3NZsKJ9P1LH22mnhgKnT9XhnYqyI+0Wk4252bqWSQdhe9lSf5c4XCg0R0+e
         P31LkI9DEe7PJTmvt6EHnmWdKhTE9j4B+ab8WtSU8aHB2GhL8/gdSTFypqKp0sbbxD1O
         1Zfw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797842066; x=1798446866; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fTl+kQ8hslcblOvni7pT9DnxOQY3KsW9CovyePzPWHE=;
        b=T6hE13X6DfrIPJJ4yra4ROhG6T0Sds6MxWtY3lEc0roo/ZDtysyycYWlIksVB9s5es
         kMpfElvb3oIgEIz5NVApR/oEv5K91peLp4c+ZPjEIzboujJYtwQPKT4QK/bPneAbSOUV
         ZgMNyF8D1IcyUlBhq8cGoI9BrkNE5I+X2hLn5l9gIBHV/T/ZfAMtRxJF6U5y6SaTOK1v
         6zw0IbHJEOL8Jgz/CdDQS/ZV93Vv03jRtbJ+tpvPwyJceBqkbq9LSHaummbSuGqeg1Qk
         sOYqZic7X4mui/5T27vAITPlOnXZcHz7v/ejBPI0reNxJpNm1V1hZUtNTS+Trn7TbiOG
         tNEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797842066; x=1798446866;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fTl+kQ8hslcblOvni7pT9DnxOQY3KsW9CovyePzPWHE=;
        b=HzxsllGsMKaUPBpJyOsFAOs00C6ka11D/O2p4j9DkrRsaigApjwWlCKbD1o7qYMnOE
         vyi+wGH5Z2O9el8Hs0r5sM/3Cn7jb8lN0PftkyLeq4TX2cb+renhUOZ8OOjDfCOqTg/b
         IGjAxleMPuTV7BqxVbArCGhLcFsAB7GzfuNDhWhGKRhoNmPI8UgSQNDGiU2cYwI5u1ow
         cNpPAl51hhtk/CyOFfXVfhbYYnC0Chr88COGaBykLuImtxl+XxqM+rVLflylwW4N950K
         +AgpsjWxpUuVI3p7Ly4cpUBOJ5RuuC0hNcYYwrTin6lk95M9uVH6/K6ci74jvQkZTtfg
         TZNg==
X-Forwarded-Encrypted: i=1; AL+hErG09/nMC2TdjfKlQQv0O4RG9jYgQRipz0IFzqlOWfGkb8CK8pcxWARLXnQMqDZ03xYcSfcaQSpsiu0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHupSgLGMtyC/lRAK0uAU6ohq9SqsfdPx32sWDxQa+ARCpISF8l
	/ytZSj1IIbESPjUNjvOd5uIXGdFBtC7VWHHmkDklz+Q8VcK2QqczhwpVZ7WhYoj58pkf6VkPCRS
	/UKO3P80of25I4UsEJavA+dDs4MXzPHh+24JfFT84RNl6PseGysMx/+uWXp3ZuIwlJqSOT1+nqT
	2g7XtqGqdIxiuMH0LFE7VcGduNo8kYjLL5yQ7I/Q==
X-Gm-Gg: AZFdTZdFus3IPq+qbd9WerLy4insPdsiQMwsbFzu/pjmVlnaLyb6xxPO4C3D9+44E6F
	vIpGXKRkMojbeED1pL4IqCZez5T6EFcc8t1cxfNXIpLBSnvpH3baCzBP/mCDj2GMd+iGuBHLAlA
	3+jVjl6vbW2XR2knl/CgRrhBjxOZVO47o7nAAnkv7jrgsVOOBGClRTOkChH+dKa4qV3VDHlOnIk
	KyMkmEuQjQmr6vK6OiBnrNdvClEUXr1qudPLwunG1Ojht2W1+TOfAmMIRitPkyavhgwcL5AsMau
	5FV3hvUqdHytwCCzoKRmjra4hUIXU/CwlBj4beQ=
X-Received: by 2002:a05:620a:2989:b0:94a:9a16:e3e6 with SMTP id af79cd13be357-951def4f788mr1188936385a.26.1797842066409;
        Mon, 21 Dec 2026 00:34:26 -0800 (PST)
X-Received: by 2002:a05:620a:2989:b0:94a:9a16:e3e6 with SMTP id
 af79cd13be357-951def4f788mr1188931985a.26.1797842065909; Mon, 21 Dec 2026
 00:34:25 -0800 (PST)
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
 <20261209-t9xx_driver_v1-v15-5-14d1ca382e75@compal.com> <CAFEp6-0n2EZFjyZEqiZgXGNARJYdyNHKto0-y5aPRDPFsawG7A@mail.gmail.com>
 <4e54025ee70546f39babd5004ef03f1c@compal.com> <3c149736a33c4167a79f7075c0fdbac1@compal.com>
In-Reply-To: <3c149736a33c4167a79f7075c0fdbac1@compal.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 09:34:14 +0100
X-Gm-Features: Aa3M54rIL9AD0hHV-gAv5hg4-D-DSBgBPk92kY-eeR4Hq-eMvCiHq1lY71rzobE
Message-ID: <CAFEp6-2Qwc6VNKjCSDTVG6u4d3Fr6OWaC-w1VNgjiXNWgcrNsw@mail.gmail.com>
Subject: Re: [PATCH net-next v15 5/6] net: wwan: t9xx: Add FSM thread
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMyBTYWx0ZWRfX8oevWCe9Ty2s
 vlp2qm5Bcyfy0rwl63JdST+44gHSG+KWoYMP8P6tVqqMqvC+7RjnKGV1bPqbXFKVqdCH7WKEE3g
 evJ7SaKhjXCdJaX/RbO0OKq0AwvvIX8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMyBTYWx0ZWRfX5AglycWlYP9t
 lQ17PcT55ic/qGqCQMk5LUnjdnG8Zt2BoReR7P9ZByrkzEVtLZfVWYikZpeal2SK9WytATDHXgN
 BDjvKpg/lrcd+3gXMuEF+fDXbXmEiOWVp7XlZkwkNKj0H5pCJKlGZIKt6bnAsgrh8V9ijrhTYDE
 w7Y2MeCIlLfwZlbIYwD/zqM3Kat8hcOgTuBmcRmnOu6UEp22IEqA7ElcIfYSejZGuAGvo+0P/3j
 +oEMk5TJvDRCVWpbOcYBtMqo5bFvI6Sm6BgSbl3LSpBAjauIZ1jBOUip6tBnxeo41pzMoV9Rl8C
 lY/8qmz/rdIM6bpYOeqb9QDaOBKFVeJDplkJAfS2OHeAcOvTb+Jjw20LbCPBDrsUdMiJmYO00L0
 Ix1rrhsaP22IcnKBlLs2jcX5H1nlC+VjnHV0h309/jpZRZBco5nzQCZKS29OJrC1+t/Ks1n8S20
 LvaubARyHmL1Z//jQ+Q==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b28e493 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=3D83DlupAAAA:8 a=ki05GnRKlmFDKk88b7kA:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22 a=LLo2LcjZcqwTTUQ_I4Ao:22
X-Proofpoint-ORIG-GUID: 1ZW2myBeULo_GnQurxI5wwE0S18oYJwI
X-Proofpoint-GUID: 1ZW2myBeULo_GnQurxI5wwE0S18oYJwI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210023

On Mon, Dec 21, 2026 at 8:06=E2=80=AFAM Wu. JackBB (GSM) <JackBB_Wu@compal.=
com> wrote:
>
> On Sat, Dec 19, 2026 at 9:25 AM Wu. JackBB (GSM) <JackBB_Wu@compal.com> w=
rote:
> > I assume I should address this in V16 by moving all the information
> > intended for Sashiko into that section and keeping the commit message
> > concise. Is that correct?
>
> Hi Loic,
>
> To make this concrete, here is the shortened commit message for v16:
>
>   net: wwan: t9xx: Add FSM thread
>
>   The FSM (Finite-state Machine) thread synchronizes the actions of the
>   other modules. Events from the device or the OS are appended to an
>   event queue and handled one at a time; after each state transition the
>   FSM notifies the modules that registered for it. The states are OFF,
>   ON, BOOTUP and READY.
>
>   The FSM also runs the HS1/HS2/HS3 runtime feature handshake: when the
>   device reports that it is ready, the host opens the control port, sends
>   HS1 with the features it supports, parses the HS2 reply and confirms
>   with HS3. MD and SAP each run this sequence, and the FSM enters READY
>   once both are done (MD alone on an MD-only device).
>
>   The other modules follow the state transitions:
>    - the transport layer is initialized on ON;
>    - CLDMA is brought up on BOOTUP, which allocates its DMA pools and
>      workqueue and registers its MSI-X interrupt, and torn down on OFF;
>    - the port manager enables the control port of the side that is
>      handshaking on BOOTUP and disables every port on OFF.
>
>   Registering the CLDMA interrupt is what makes the TX and RX completion
>   paths of the earlier patches run, so this patch also adds the interrupt
>   handler, the recovery from a queue error and the quiesce step that
>   teardown needs before the queues are freed.
>
>   A modem that resets by itself while the driver is bound is not handled
>   by this series: the device has to be rebound.

This looks much more understandable and readable like this.

> The removed details are covered by code comments or move below the
> "---" line. If this is OK, I will do the same for the other patches.

Yes, that's fine.


Regards,
Loic
