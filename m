Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797332548;
	b=YPKknpnWv5PWlB4CV3pReJRKjDo0Wy9NecpbttjfMbDfMVhAcjr1Gg71NPrhPk4SbB4n
	 enBvJmcdN9PEITYovmUfn/zYyWNJgRaAhFofl4WbW2VhDBfQhR8LI+vGztix/CegOkR4t
	 mpOjLlZu98WF+44Cub11Hc7s28RaZ7l9G6NOrwnXjqYi3N1UiOBRYyREi+AjwLZQdKeY2
	 WxZpKHaOGNztX8eQ9ddwP7ru54bgE12fFxSLPTQC9dki/YznUJbRGk+O0DIE2j/ZpOKnZ
	 Gu2JldF2CMGuBDzd6BN4SI1ZxFvIHp8YfumibQum9/oXlx2EWjPFWoxEEDLT42DZR8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Qp9pEYhOD9JZxmPYgk1bSCF0RkjNBgIk4tOnwkHmdiE=;
	b=OWp4S/pQMFEinr0SNQAG/PJhmcmC7pmSGl3mAprFKiCUwq10EUNoD+QMWffO5crvpcKl
	 OVWzsMqnjVo/z9hwygZiaBlW2UUlEMlIaFqHIi9KrsXstvmsNQvyk7kSThapenWYr8gyW
	 0NDJG6ffrlandf0sb/xNged7qPyEL9YS40TDxZGX1Z3tk+6YHLnHwJhLczEmzRzmVC53q
	 xhIpibi5f4ZyQSUEcXsLIqhp17OjI3Ut+X1hvwaJe2nicQAgMpvUEppJCOO5tQACG+J6n
	 HlUY05FUW8lwGbimg9eBi+WwJBLXABPYozJdyYls7OJwubMBBp09V7fJ9qw9CMempdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=KWevsIiT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 664B5606A31F
	for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 11:02:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 664B5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=KWevsIiT
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-8649a16b503so263026a34.1
        for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 03:02:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797332547; cv=none;
        d=google.com; s=arc-20260327;
        b=maL65VP8Cip0OtXfBH88KhqaULtyJt1SDyNBvBXSPo5ORR2DIU/ddZkzPAx+/V+NRB
         RskPfnLHIuNe89rFSALXzJa74RO9kBaK0w5ZfBpo1FHjquhiVYAPvgGEMe/tR0vO/Ocg
         gozCFjfO9n9fhW0JJW7UUYyQTsJijv0pRlSRxwpksvHgBRFIMEx3bgFZquHxogJcTCsU
         q1HxiEj/LNSAkrak29PqRCxBQCnLBVwx/osDUgysf4J0874WeVo0jG8ZTw0zxy8QHFi/
         qKCab6f+vywBLiSiNEzlurSH80NnEt9KyEojc5oBnT3H2Ct9dyZT2SXdSQDvqsaZ5i9O
         6CJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Qp9pEYhOD9JZxmPYgk1bSCF0RkjNBgIk4tOnwkHmdiE=;
        fh=jE61F9M0qpRaKVlXgoJkbNk5NJeP7XmESO8VaflItJ0=;
        b=d6/Xf410cafOz91ibE60VfeZJuvcrZxeoI9RLHHgk5mnWDRUNwtgLwAU1UX2wtNjuC
         31Cq0wymW5H8qALyNDOcbvbb6lnEdCUwuakx/iUNS2DpC8n9jD4X9uALqfpF0uYDvKRD
         XlM7fisH8mJWu40NoXzQYpNGy/aZtLAHE8N/oHy3JDk2yrjEDhjJEZFvjSuggFJdjNsN
         z45fR1871ua2jceAsZ+zh9Y0DXdsCqBjTsz10DAQqUg/d7sMKu4GWOkaIUQbMS8wfvGa
         BmkWpIOgPoLjCvPNAGjLhfbDAPSx+V1g4k+8a4BZERJYVvpQ4Otk2U3A0pEv0fs26+FL
         dFMw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797332547; x=1797937347; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qp9pEYhOD9JZxmPYgk1bSCF0RkjNBgIk4tOnwkHmdiE=;
        b=KWevsIiTazbG+qQc0cmwnCcFEI4tGaRkMBFogQOfGiZBpQ0FPZ0rpVDhygXNSzmcOP
         fW+fQK/Si5rPb+EdoRcOW1XBClsTtmzd5QF9gk354DKBVneyyMiERpkZeWgglDNuyx82
         Nq5H3ncmFkNYImDeez7ly2YwHMBLArNwYQxFS+02lzH39HEQ1HAk3XTmlyUwhgqdfu62
         xKIsQfzTIbtIXH/Cw4rcCfIAUx6lDCxN8ujE9i/VPPTaKThRinCVQXrxeE5+vzAMAcrU
         WyqWHefmf3KYn2ddcLfjLTVeSvFXa8o61YjgaUOSiql1Dylh6CZ1tp2SaYPMpdXNXJQH
         y7+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332547; x=1797937347;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qp9pEYhOD9JZxmPYgk1bSCF0RkjNBgIk4tOnwkHmdiE=;
        b=SCBHrYCN129pPWYbbOLB040Yc2buxCEwJi7wlZmLUtoTxG3r66iYGn36D+hoRac5E9
         UR+af4KpFL1qk93b0NT2oY/AqoWXHRuvoN2fYZAf222zNkNUGFmkM3NMaidhVp5hk10X
         lV4z5qpz80CztqU9Y7LJi4zvPB21BWck29+k5PVBOl3C99YIuTliXNqujXpGRvQIcWS7
         8eLACSSOrGTLV97DyE84vUjtjY0XEN/Z5MYL8ksED1KQt39376pR74nL1HSaAXuHpHGk
         MWT7EPt1uDx3zAPFwd1CcfO4t1VgOhUq7d9A+s4XPmH/tYYr1Iyg+RjGhMmZw/OmaOcp
         JMIQ==
X-Forwarded-Encrypted: i=1; AL+hErGlj6GQKpCveQO3CqRRu27XC4pctaPPxRQvGiFHQizZaXQu6FV2Cu1rSEFFLX9eXZckEpPodZ6pNmo=@vger.kernel.org
X-Gm-Message-State: APuU4Z82lN+zAOngUllqlL9f/XurrHM0BwAAZjMIfyAxo/4V7CS6NQCK
	RoBaCB0pc3Grq5R1z8jQ8TKqKvUbbU5dTzhAN1QhPNPE1BqMDVmvGOjLkSywvSAS3PmY0fY0QLY
	eXF0TBqTAUBTUV6JjzyHFbE6vypuxaKmX5bho7XFQVQ==
X-Gm-Gg: AZFdTZcQ/V8xjH6DcL4+1ASki140J6ZCv+ZSGzSPrYvLAG5jagtPKc7U3yBrdV619ZY
	YBjLVXX5//xO7ggFkgWGKp5xUAC6OkGCsmoE4TSQWuYpQ0ShkyjtgALrQ7PX/0A0b9DvySXzeO/
	pg7cWMjstmXLgqrXYt0ifB2ZDWRb46KlADRfhDtloLzDHJZEgygBntZVlTPpebp/xtMfYAaLVPO
	GSBQN96NZatWI5vYAcTNAv7MHwCwHyj/LkzxtovWI1enP5uXosm/+DmSoBsSC1vWVYeDtrhge3a
	WrxoUyCD6anAV8dUh56zx+jjOEHWhTpSotbONkwmJ4vRolnarRelzpH7iSc2fxHYZD/kXtBZ4Bn
	O6B9JCkK/mpcsRBHoN66miITv5gJ2gLCc/0nL+55ZKg6X
X-Received: by 2002:a05:6830:84d6:b0:864:c57b:1a59 with SMTP id
 46e09a7af769-864c57b287amr1719197a34.8.1797332547109; Tue, 15 Dec 2026
 03:02:27 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1794437052.git.babu.moger@amd.com> <CAEEQ3wn8n6R8CTxp4Z0ZWL+PZtgThCE4wbEbx6+M4vDqV3+6fg@mail.gmail.com>
 <e7a33d55-a988-4e80-8986-db790e3e2376@amd.com>
In-Reply-To: <e7a33d55-a988-4e80-8986-db790e3e2376@amd.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Tue, 15 Dec 2026 19:02:15 +0800
X-Gm-Features: Aa3M54p03GwtqKS0uun0KL62WJ31fqP_a6pC5vqh2FPaBoxAA89Ag7soMawBYu0
Message-ID: <CAEEQ3wmfHq6txCtD20Y3PQFe4x2RV3vpyxqM-wNv7GioPi_Yjw@mail.gmail.com>
Subject: Re: [External] [PATCH v7 00/19] x86,fs/resctrl: Add kernel-mode
 (e.g., PLZA) support to the resctrl subsystem
To: Babu Moger <babu.moger@amd.com>
Cc: tony.luck@intel.com, reinette.chatre@intel.com, ben.horgan@arm.com, 
	Dave.Martin@arm.com, james.morse@arm.com, bp@alien8.de, corbet@lwn.net, 
	skhan@linuxfoundation.org, rdunlap@infradead.org, x86@kernel.org, 
	fustini@kernel.org, tglx@kernel.org, mingo@redhat.com, 
	dave.hansen@linux.intel.com, hpa@zytor.com, fenghuay@nvidia.com, 
	rppt@kernel.org, arnd@arndb.de, kmehltretter@gmail.com, 
	dapeng1.mi@linux.intel.com, elver@google.com, enelsonmoore@gmail.com, 
	jlayton@kernel.org, seanjc@google.com, ewanhai-oc@zhaoxin.com, 
	binbin.wu@linux.intel.com, nikunj@amd.com, ashish.kalra@amd.com, 
	peterz@infradead.org, superm1@kernel.org, thomas.lendacky@amd.com, 
	prathyushi.nangia@amd.com, kim.phillips@amd.com, 
	ricardo.neri-calderon@linux.intel.com, darwi@linutronix.de, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Babu,

On Sat, Dec 12, 2026 at 1:18=E2=80=AFAM Babu Moger <babu.moger@amd.com> wro=
te:
>
> Hi Yunhui,
>
>
> On 11/26/26 06:33, yunhui cui wrote:
> > Hi Babu,
> >
> > On Thu, Nov 12, 2026 at 6:56=E2=80=AFAM Babu Moger <babu.moger@amd.com>=
 wrote:
> >>
> >>
> >> Hi All,
> >>
> >> This series adds support for AMD's Privilege-Level Zero Association (P=
LZA),
> >> which allows the CPU to use a different CLOSID and/or RMID association
> >> while executing in kernel mode than it does in user mode.
> >>
> >> The implementation is integrated through a generic kernel mode ("kmode=
")
> >> framework in fs/resctrl, enabling future architectures to support simi=
lar
> >> functionality without requiring changes to the core resctrl code. The
> >> intent is to provide a common infrastructure that architecture-specifi=
c
> >> implementations can hook into, minimizing future resctrl core
> >> modifications.
> >>
> >> The features are documented in:
> >>
> >>     AMD64 Zen6 Platform Quality of Service (PQOS) Extensions,
> >>     Publication # 69193 Revision 1.00, Issue Date March 2026
> >>
> >> available at https://bugzilla.kernel.org/show_bug.cgi?id=3D206537
> >>
> >> The patches are based on top of commit (tip/master):
> >>
> >>    c6279551a44c Merge branch into tip/master: 'x86/sev'
> >>
> >> Any feedback is appreciated.
> >>
> >> Background
> >> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >>
> >> When memory bandwidth associated with a CLOSID is aggressively throttl=
ed,
> >> and a task with that CLOSID moves into kernel mode, the kernel operati=
ons
> >> are also aggressively throttled. This can stall forward progress and
> >> eventually degrade overall system performance.
> >>
> >> Privilege-Level Zero Association (PLZA) allows the user to specify a C=
LOSID
> >> and/or RMID for execution at Privilege Level Zero. When PLZA is enable=
d on
> >> a CPU, kernel work at PL0 uses the CLOSID and/or RMID from MSR
> >> PQR_PLZA_ASSOC; otherwise, the CPU uses the CLOSID and RMID from PQR_A=
SSOC.
> >
> > Could you please share any available performance data on the benefits
> > of enabling PLZA on your platform?
>
>
> This feature helps prevent priority inversions in certain cases.
>
> Here is the text from PATCH 1.
> "When memory bandwidth associated with a CLOSID is aggressively
> throttled, and a task with that CLOSID moves into kernel mode, the
> kernel operations are also aggressively throttled. This can stall
> forward progress and eventually degrade overall system performance."
>
> Sorry, I don't have any performance data for this feature.

In the RFC thread you mentioned "We have seen this happening in certain
workloads" -- a throttled thread holding a global kernel lock, stalling
a high-priority thread -- and earlier cover letters mentioned a
customer-identified issue with QoS bandwidth control.

Could you describe what that workload or scenario was, and what was
observed after enabling PLZA? Even a qualitative before/after (workload
type, symptom, whether the stall disappeared) is fine.

Thanks,
Yunhui

>
> Thanks
> Babu
>
