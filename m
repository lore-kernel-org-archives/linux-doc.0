Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260603;
	b=TFiLSMQKaTVAuas446xMsUtGaZgomvo6kKnRS670o6KzomBauty6R3fsy/d6ZczZBG1/
	 BCSCDct4K63hvm7n8Ik7YfBeciq1ZkgIv8KcVCR8w4EHuiPqBP7X0ejoyG24mRhVNbuPY
	 Ob2FdQV//9nPFfX+dguxJCOC7S0HNLpGB7Uedyv/7uTva/8Poz57n29x4AJYMFcCZNovo
	 7VQjLy/VnRCkmizKUweEbply8pMAoV6gQkHqK+MsKX3BSaeRUYUooxMC73LDSCwOkkqlC
	 qEadQmoHqecZc0Thg3EcALJp1OAZ0iuVg0PYWcpBL7tBri2q/mEtk6YT/IC0h6waa2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260603;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=uBqj3RuhyTLSzd0miN2U3oetLcxoxvnq2jiVlYf5lDY=;
	b=XxqjiqXEgdKbMO0CdM9AxChegTg/YN6NNi7QupcFpq+vnwaI4Uecy2mZiRtskx9cm+Qm
	 vv10jsKZeyjZT4zuMT1gdlmS2qYwmmME6tndaktXoWdblbU3ECStzPDvmp+jLhR7oCo8a
	 cugI8mOxg0l/zDX2NmJ4f28wQ0W+mLwP+V33DtLMsP74rf3qjXKROqjWr2FGUxmVNy22B
	 ww+nmH2g/t5yLlcwoAnpOrT/d5INP7iyWQifcbfa3F6zfLs3ATm6j5Ofc7W0Q+sqI6Q9D
	 1cBb4o2Vwb1QO9/jWBSsLisY31ahlfycBllCH6Xvgyy+ohu97DMJ6GcCAo33xm3g0cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=a1DOqP9U;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QB9LBVqX;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A6C606A33A
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 15:03:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1A6C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=a1DOqP9U;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QB9LBVqX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797260602;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=uBqj3RuhyTLSzd0miN2U3oetLcxoxvnq2jiVlYf5lDY=;
	b=a1DOqP9Utv8SM4kvojvoQKgWeV2XU5nSc7CN8aN/ByzEc0AimDooRVOPrCZtOhpcf/0hRo
	YnA3xQ1Had1OW/wqPxV1iinrk2wThRhT3+aMv2j4zNzwf14XnF+8ulgz+6mzSm7+gwmoz7
	jO8XSXCF7Wajvi880CYBqrRC5zWWvac=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-668-r6CGgrQ2PHK3dgfea4aK_A-1; Mon, 14 Dec 2026 15:03:19 +0000
X-MC-Unique: r6CGgrQ2PHK3dgfea4aK_A-1
X-Mimecast-MFC-AGG-ID: r6CGgrQ2PHK3dgfea4aK_A_1797260598
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4b764ffc014so26723055e9.0
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 07:03:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797260598; x=1797865398; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uBqj3RuhyTLSzd0miN2U3oetLcxoxvnq2jiVlYf5lDY=;
        b=QB9LBVqX236NgemZmh9kg98MIGFPpRa+UrbMboJfkJyLvDr+LOTyWLSEzXz+1i26hh
         o2pJw+K9tJvqA71fzGbS+SeWO7zx14n4vQAnxJtEPr/oQx9gGEZCVtmSM15mbkpjTX4U
         uCWyKxa4BsO+OstF4udbmV2rSWtkxgbJUkMeUOPbA4mEPNv20ugm4++rOnVW1cSznFnm
         dU+in4PnUhrFhXB6vTQfvLZbVP1bko2JKYKOB0c2zrvQHAYEX4h41L27npKkWCHhzrUj
         1zTGc3N5PtvH3K9TVZJaPWnmJsOIS9euh664gO3WTYtqc792dU6y8OMDHKn+fJRoqxy2
         ZjeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260598; x=1797865398;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uBqj3RuhyTLSzd0miN2U3oetLcxoxvnq2jiVlYf5lDY=;
        b=YBIjKP+CyYFuviNths/XkADuclXgRm1GzH+uVRAvRUz400PV+tL1h/oWQDUOs1zXPi
         i/qe1Bt7BiODcWX+MfKU0lazhYJyCi+f62+G73TVw4HdEX67C+6Plje1Ui/4UB27T+0g
         e9JgxAiEFirvw7xlqXc83Gr9U5CtZHV6mkaJ118SUIilR8B7Rp8Y+muTzAruOoNfD1Vn
         qF4pbLuZlPI86kNLXsrxKNnptxrsUggfqIonXbIc1Ng/ng3yyA0IaVexD1237UrYSksY
         yiMaZ/oalsty+/9JMmqIn7eq4bMBeGGs6L9xfPPYz+0tFdcL5M1hLuqoY+1Q9FQLeuEX
         OZ/Q==
X-Forwarded-Encrypted: i=1; AL+hErEunfm3jJG6RCMTWz0eNiIWhTSViyKt3kT78icGuLl/XGiy7E+EJEgYityfm5RBKAPberQLN7vpaYI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+swzNN2T37q2saZpRtXxZ1E7OgIn9kkTOyxggoW1x8aZXCfIyG
	/HSHzzgdGDgucy8vbwr0eW6pIFlBXTDkloVKOU/wMe8cI2NhiIxACikq/B/owmdWcGinN4Cilkv
	MwWMDiXyStHXqFiu/LewKgxf7XhrBWj6SAfWupRiHEs7NJVGT6ib4TaL9juELvA==
X-Gm-Gg: AZFdTZcIdaot4wijpI1XuyRac6U7NW+O9afmYLZrmrSpplNbLQ3oUjpSqIBIfwHfP9x
	uSEYEDqzOQNtJfImQ5QibOH1k6CBaD85VyS25BZb6gP97RpDQ1RDdOOqKO2v00v5E8+hLOydolO
	97tmgFoi8uiKS1V+U28ERVd7uphSoeJY4F0cTarLI8w739gzleOIbQLG5e+LsHg5zHXSZBlqoXP
	yuHbBT98Vq2fRjXMpgDUaV7PfmhhSVv0/Th7d4a9YBLzonjewJGMYbYRtKMnMOB2kjN+tZPTwXL
	iJ4DkfDG/Aa49Jsfco8Q/PbI5PGj5UR6o19t2MoQuFUIxBRuDmal7R7lZGeg+7kpMDIS3ntjqXI
	lJReIpykRH24LqjwNRDOr6AFoBK7VhENcrVHSkZN8H/t4ofTnPd0/Lj0Ou8G+DeGlcZar62CWOU
	3c
X-Received: by 2002:a05:600c:310f:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bc368a4f9fmr117201745e9.22.1797260598106;
        Mon, 14 Dec 2026 07:03:18 -0800 (PST)
X-Received: by 2002:a05:600c:310f:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bc368a4f9fmr117201245e9.22.1797260597682;
        Mon, 14 Dec 2026 07:03:17 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.133.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm5938395e9.15.2026.12.14.07.03.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:03:17 -0800 (PST)
Message-ID: <89bf05723f0b0f61e83523e91c3f106a9b274be9.camel@redhat.com>
Subject: Re: [PATCH v2 4/6] Documentation/rv: Document the enable and
 reactor states
From: Gabriele Monaco <gmonaco@redhat.com>
To: Wei Li <liwei1412@hotmail.com>, Steven Rostedt <rostedt@goodmis.org>, 
 Jonathan Corbet
	 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
	 <rdunlap@infradead.org>, Masami Hiramatsu <mhiramat@kernel.org>, Mathieu
 Desnoyers <mathieu.desnoyers@efficios.com>, Nam Cao <namcao@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	liwei391@huawei.com
Date: Mon, 14 Dec 2026 16:03:15 +0100
In-Reply-To: <CY8PR19MB7009066D2F393B3646619C4DB7502@CY8PR19MB7009.namprd19.prod.outlook.com>
References: 
	<CY8PR19MB70093467ABAEF18BCAA4E953B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
	 <CY8PR19MB7009066D2F393B3646619C4DB7502@CY8PR19MB7009.namprd19.prod.outlook.com>
Autocrypt: addr=gmonaco@redhat.com; prefer-encrypt=mutual;
 keydata=mDMEZuK5YxYJKwYBBAHaRw8BAQdAmJ3dM9Sz6/Hodu33Qrf8QH2bNeNbOikqYtxWFLVm0
 1a0JEdhYnJpZWxlIE1vbmFjbyA8Z21vbmFjb0BrZXJuZWwub3JnPoiZBBMWCgBBFiEEysoR+AuB3R
 Zwp6j270psSVh4TfIFAmjKX2MCGwMFCQWjmoAFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgk
 Q70psSVh4TfIQuAD+JulczTN6l7oJjyroySU55Fbjdvo52xiYYlMjPG7dCTsBAMFI7dSL5zg98I+8
 cXY1J7kyNsY6/dcipqBM4RMaxXsOtCRHYWJyaWVsZSBNb25hY28gPGdtb25hY29AcmVkaGF0LmNvb
 T6InAQTFgoARAIbAwUJBaOagAULCQgHAgIiAgYVCgkICwIEFgIDAQIeBwIXgBYhBMrKEfgLgd0WcK
 eo9u9KbElYeE3yBQJoymCyAhkBAAoJEO9KbElYeE3yjX4BAJ/ETNnlHn8OjZPT77xGmal9kbT1bC1
 7DfrYVISWV2Y1AP9HdAMhWNAvtCtN2S1beYjNybuK6IzWYcFfeOV+OBWRDQ==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, 2026-12-14 at 10:49 +0800, Wei Li wrote:
>=20
> =C2=A0**monitors/MONITOR/reactors**
> =C2=A0
> =C2=A0- List available reactors, with the select reaction for the given *=
MONITOR*
> =C2=A0=C2=A0 inside "[]". The default one is the nop (no operation) react=
or.
> +- For a container, every reactor used by its nested monitors is inside "=
[]".

Looks good, but I would make it very clear by adding something like "Each n=
ested
monitor has still only one monitor selected".
Or "every reactor selected by at least one nested monitor is inside []".

Thanks,
Gabriele
