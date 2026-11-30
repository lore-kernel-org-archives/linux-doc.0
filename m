Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796047806;
	b=OtNNAc/SMPUYyGKigXtiW89ek+UTK9ZZ91Jh2jkE6XX4251qyKThJwYearc5Q4Cvol4v
	 fJO9Km12BChDjqnIj0Y0uYc7pVtwFfbbwzv//FedkGnVV5TuLdM85zTPptl3EAC2gypEO
	 H7Q2jtW0QdLnKfHgdD77iaC/ORg+5v513pk1qN4pug2ZzbjC9zoLHJDH6taTr9fbWZJ0o
	 wSyld4x6buEtGiv1ndYl/406vd6+ns/9GjHQuwe7LGgb4fLMe4hK2kKr3D8dL+TZVPpUn
	 WIeEQtR3hnQXDlFZaYyj60hggTgC5FOs/GbC8wl++xK2FuwZJJVUMKUmNM8uqMFVgCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SSwE06Q5bCdNRDKCz0yQZxvN6HocY2elcFOoCwnovr4=;
	b=m9z/K7h5vl0SoQlWJnOcalVTpl71fvpAMG4wrTpk/0MoEEh11cW49fFSJVjNfqNZ7AkD
	 ClfvUxhU29OKceV/MVA0BUsgJpzHBDMrQIlkhsxaxpXjLn5DwTcVPwhEDz1l4DNXbUlx7
	 k5LpLTMP8GhxjGraWdQtU7OZexQnkveYCM1UcQ4+Hah+fhSObYuz0wQYGeb3ggV/k2xbN
	 NXNcddEHFm+6dpYPjA0m3GHSfDmN++5xxdL3D3cDgk2KH0g7FBLSexHM2D88Kwkl63Lc1
	 qJPIVS2CSXQccwjf/jGsjJQ3tN7an2juZIGfZ4NvFsJckYXldac1Ip8I+VU0fWmDfMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Hjhs24iJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ECD8606A329
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 14:10:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ECD8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Hjhs24iJ
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-8470d7d430fso5175528a34.3
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 06:10:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796047804; cv=none;
        d=google.com; s=arc-20260327;
        b=BgStMYTKHvSZXFUjqHwLs/YZqwdepR/fXMiUfoqrNf8NrwGADAsNwho7L2zqFyVzQm
         IbPtOm/jg5y7sNSAGfzzkBKGbrkx90SYKbQz0vJxzu1UV0NUIrJkFJ6GEHsDUA9nzdfh
         htgltBXFDBG8VEew/DwCpA8ouBARD4Vb5CCNCwhS3BVTbjM4mk8IetbXAMikKrvKyUv2
         EJekAFHAhoVDETck5DkHLaPkgB5bkOdaczpC0clQK6QHxHPrq0ceGMToo6S+f+B92jUb
         VqZbeXtiggKvgGZLG+ORlHZfFNxdAyhkShl91x6Axdx19+9Q6Mo0iCjxzIrTZpl9tScr
         /Lww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SSwE06Q5bCdNRDKCz0yQZxvN6HocY2elcFOoCwnovr4=;
        fh=blmigAlqUYIbgyNdgD+n6S1ZpttKw//7Qy+3oZoICdo=;
        b=nyE6HBmYj+gjjH9xn333bC7Ofqlqw4ldfFXYMSsvARvYLBd1AJwOQk1pmI80JRCYsJ
         EX8Q6hq4PeLJw+43zS6ypszVHTHM7xBqjA337X9uwSQJiM9YNCAm14605VnTBjcRveC6
         bzuhc8TZpOssEwtXTUGhcm1+o1+eqkjOzcwmxIkee2Zfy0GoJsHtuIKCP260esIrz6ZO
         NKWmhvgnh23CbOzeK7ThQC6UbQZc5weeBgZCViiOGX+vHX79PYZF+QKqnG4f8JAiydl5
         Zp/v8RyLGLF4lyRpnZvYfAGbwMdKD+0t5MPIkO/phi1/CvJT5NGhDJHDJBAr6IrqmJgS
         nFfg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796047804; x=1796652604; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SSwE06Q5bCdNRDKCz0yQZxvN6HocY2elcFOoCwnovr4=;
        b=Hjhs24iJmSBbAm1WcEAR/q7iDJ+PnNSYIrbdg2YmWwcfVXUGF4Rq0hF9CFyrGUKE4I
         4EJWTrU9jlY6upwBFzhycpl7u+zT47PLvZekhm3wrgXMVC4z6Y98qhNnue2xQG5reuOT
         1z5cdm3k6svpKKWwAgRYgnMP6TcEiUoNNMM3gKRayh9kj9mt0gq/30PFfXmhBg6Hj4km
         K34eYY7TF529qfFkqPqGjcij5l+LEhrV/b0bkhG2lVDmLmOKsp6/4fVkIOoNrBDlTCL0
         kBU/LoV4WjUVjDCan7KE86qRo4dip6hhX86lohdeaBjMd2epyaj5K9kFr6fXRELjcC5e
         MfrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796047804; x=1796652604;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SSwE06Q5bCdNRDKCz0yQZxvN6HocY2elcFOoCwnovr4=;
        b=Hu3Fn5zUuEph7ykDc5SvgFW1oYlmACV7vc55mRQC3fpXpXcmPjROY8cboQ6iN57i7d
         8+xm4k+RREQC5nvHC7oL6GROG+9hj8aDavear8liX/RSCeByWtXAlsAQBArMD4TXMZxG
         b9MKuIvqlJuQLmxAKQJaSkManIKjST+m9BFO6bPRoJUMYD+qSYhhnwT0SV/hIVErzuZ0
         U5d01SLeMjsTQbIDvWphzCrXXNdC12MfGKVW5gJp1FMf3Tbagz5AjuRQ++k08UqBnvRa
         9XOQ3pJijqi9wJCV7pBgPJn0C2qIeJkv+m3To12ElwOCGspwqBHWTAaKp0PLxquKFsx4
         SrIQ==
X-Forwarded-Encrypted: i=1; AL+hErE1hkcOJ6CYqqPP+REoMAonbsYjK3zBOu1CKja7kVo2IXdrs5WmBR+ajznjHsE8M34vjLeqG0BU5dE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+IqylebWOJYt6sqFYR5UATmtaOtz+T7B6/PvsxYMdFC8PFfe1O
	9TzoQuChZwW/MK1ZZiHaaM2DnUf4dnE/bIv333DHYcCGapDVyzzWaFCtiL6R/k1aKfDnD2TfXMl
	ikInE9ZZ2+z+uK7WkEop3RrX+zISKT9E4o+WuhuhnD+cgaIY7Svw8u1qmkw==
X-Gm-Gg: AZFdTZfFL9UZNPoOMsI7IhcGWnofZl+d9lPG+l8xNgFGD/hyDES/aAZt9W8yXi/saGl
	nn9IZp2FGBWNHjskX2wu6VM3vFO44N5+l68BbcuAdIEz/1xuOhRAAS5pb+tJ14gQKTI8a4lVA2P
	duzwrvsLWnLw07TQM3C0bFcURq822QCZfcET1mOkhmHW/4wyM/eztd05LHUl+xoUTiOLFxKCo7C
	ObebSKOvGIy3Neqam0LkjlpGfwBaccIgAYitdry1qM5MXjvIcODUsNyEMzOWG7+8jLmPr7PvJvE
	NKBx3R+XUPOuqUOMZjh5dKOGN/S5sgnlO7fbmxaJUXSQjY1pgb92bmRY4GnG5bWnQCnfSP4dlFi
	TwkQaA1H49ax4V5DdVZYUZIw/uxdC4/imol2p6MsCiFs=
X-Received: by 2002:a05:6830:34aa:b0:862:b979:866e with SMTP id
 46e09a7af769-86315674ddfmr41095171a34.12.1796047804163; Mon, 30 Nov 2026
 06:10:04 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130022929.71748-1-cuiyunhui@bytedance.com>
 <0c2c448b-0726-4ea5-b772-70646d8b51c9@huawei.com> <668e9486-6671-42c9-a2f4-ff1149e40b4e@arm.com>
In-Reply-To: <668e9486-6671-42c9-a2f4-ff1149e40b4e@arm.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Mon, 30 Nov 2026 22:09:52 +0800
X-Gm-Features: Aa3M54pFVx5CxMWArrtKDkrjvHdVuGY-3IqTSY5J80wGedreBnSQIYN9brcSoXA
Message-ID: <CAEEQ3w=LN-Wo98Gqn6mTTbCRCtiwiTDfRZe7VN46BDCqgRFPxA@mail.gmail.com>
Subject: Re: [External] Re: [RFC PATCH 00/13] resctrl: Introduce a framework
 for logical control IDs
To: Ben Horgan <ben.horgan@arm.com>
Cc: Jinjie Ruan <ruanjinjie@huawei.com>, tony.luck@intel.com, reinette.chatre@intel.com, 
	Dave.Martin@arm.com, james.morse@arm.com, babu.moger@amd.com, 
	fustini@kernel.org, tglx@kernel.org, mingo@redhat.com, bp@alien8.de, 
	dave.hansen@linux.intel.com, hpa@zytor.com, fenghuay@nvidia.com, 
	shuah@kernel.org, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, x86@kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-kselftest@vger.kernel.org, kunit-dev@googlegroups.com, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ben,

On Mon, Nov 30, 2026 at 7:22=E2=80=AFPM Ben Horgan <ben.horgan@arm.com> wro=
te:
>
> Hi Jinjie, Yunhui,
>
> On 30/11/2026 06:15, Jinjie Ruan wrote:
> >
> >
> > =E5=9C=A8 2026/11/30 10:29, Yunhui Cui =E5=86=99=E9=81=93:
> >> Some resource controllers can accept a wider request-ID namespace than
> >> the number of configuration entries they provide. Arm MPAM PARTID
> >> narrowing is one example: requests carry a PARTID, while an MSC maps i=
t
> >> to a smaller internal PARTID table. A future RISC-V CBQRI backend is
> >
> > We have been working on narrow partid  for a long time. Could you pleas=
e
> > drop the patches related to MPAM narrow partid?
> > > Link:
> > https://lore.kernel.org/all/20261020134239.3921377-1-ruanjinjie@huawei.=
com/
>
> As I see it, there are 3 different options for the use of PARTID narrowin=
g:
>
> Static mapping.
>
> A static MPAM PARTID narrowing mapping. Jinjie's existing PARTID narrowin=
g series [1], is the latest
> posting on this. This is an internal mechanism to the MPAM driver to prov=
ide more RMIDs to resctrl.
> The MPAM driver uses (reqPARTID, PMG) for RMID and intPARTID for CLOSID. =
This works, without
> altering the user interface, resctrl itself or the interface between resc=
trl and the MPAM driver.
> James also has a prototype branch [2] which has some known problems but d=
emonstrates that only the
> MPAM driver needs to change.
>
> At components without PARTID narrowing non-aliasing controls have to be h=
idden, e.g. any MIN or MAX
> controls. The number of controls needs to be sanitized to the smallest nu=
mber of intPARTID in any MSC.
>
> The static mapping is useful for existing systems without many PMG in har=
dware and that don't have
> important non-aliasing controls on the MSC without PARTID narrowing. If m=
onitors just match on PMG
> rather than (PARTID, PMG) as will mostly be the case in MPAMv2 then the s=
tatic mapping doesn't give
> us anything over the default MPAM driver policy of a 1-1 static mapping.
>
> Dynamic mapping.
>
> A dynamic MPAM PARTID narrowing mapping. Again the MPAM driver uses (reqP=
ARTID, PMG) for RMID and
> intPARTID for CLOSID but it changes the mapping at monitor group creation=
 to allow more flexible
> placement of monitor groups.
>
> This was prototyped here [3]. Similar to the static mapping in that it pr=
ovides PMG constrained
> MPAMv1 systems a way of having more monitor groups. resctrl would need to=
 have an arch hook to call
> into the architecture on monitor group creating so that the MPAM driver c=
an create the mapping.
> Similar to the static mapping, the non-aliasing controls at MSC without n=
arrowing must be hidden,
> the same intPARTID sanitization is needed and is only relevant for MPAMv1=
.
>
> User-controlled mapping.
>
> The MPAM driver uses reqPARTID for CLOSID and lets resctrl control the ma=
pping.
>
> To make full use of MPAM PARTID narrowing the mapping of the request cont=
rol ID (reqPARTID) to the
> internal control configuration (intPARTID) would need to be made visible =
to the user. For each
> resctrl resource (L2, L3, MB, MB_NODE)* there could be a set of internal =
configuration, e.g. for L2:
> red, green, yellow and for L3: owl, robin, nightingale and for MB_NODE: w=
olf, dog, fox... The
> internal configuration would determine the actual hardware values, e.g. r=
ed could be the cache
> bitmap L2=3D0xff00. And in the schemata file you would specify the intern=
al configurations, e.g.
> L2:0=3Dred;1=3Dblue
> L3:0=3Dowl;1=3Dnightingale
> MB_NODE:32=3Dwolf;64=3Dfox
>
> *L3 and MB will need the same mapping if they are backed by the same MPAM=
 class.
>
> With a user-controlled mapping there is no need to sanitize to the smalle=
st number of intPARTID as
> each resource/mpam component can have a separate mapping. This allows hav=
ing a heteregeneous number
> of controls at different points int the system. Non-aliasing controls, on=
 MSC without PARTID
> narrowing, don't need to be hidden.
>
> The user-controlled mapping still makes sense when RMID is not scoped to =
CLOSID and so the only one
> of these proposals than is potentially useful across architectures. It is=
 however a big change to
> the resctrl interface and would need some good justification.
>
> From an MPAM driver point of view the static mapping makes sense to conce=
ntrate on first. Any
> changes here can be fully within the MPAM driver. After this we can consi=
der whether a dynamic
> mapping would be useful or if a user-controlled option supersedes this. T=
he MPAM policy for when we
> make use of the static mapping and if we need any flags will need to be c=
arefully considered so that
> we don't make future options harder.
>
> Yunhui, does your series fall into one of these categories? I haven't loo=
ked in any detail but it
> looks to me to be a constrained version of the user controlled mapping. W=
hat's are the motivating
> usecases for this series?

Thank you for laying out the three options in detail.

As I understand it, the existing Narrow-PARTID work primarily uses
additional request PARTIDs to expand the monitoring-group namespace.
Please correct me if I have misunderstood or missed anything.

The use case I am trying to address is the control-group limit imposed
by the smallest internal PARTID table. Consider a simple example where
the request PARTID range is 0..31, and both A and B support
controller-local mapping but have different internal table sizes:

Controller A: 32 internal entries
Controller B:  8 internal entries

The control-group ID is currently tied to the hardware entry number,
so the whole system is limited by the smaller table:

num_closids =3D min(32, 8) =3D 8

This allows only the root group and g1..g7 to be created.

Under the current model, g8, which uses ID 8, would need to select
entry 8 in both A and B. A has that entry, but B does not, so simply
increasing num_closids to
32 would not be sufficient.

Similarly, if only B is configured for g1, the desired result would be:

A: g1 -> root entry 0
B: g1 -> private entry 1

The current ID 1 instead selects entry 1 in both A and B. Although A's
entry 1 can be initialized with the same value as the root entry, it
remains a separate
entry and consumes capacity.

The approach in this RFC is to treat the resctrl control ID as a
logical ID. On controllers that support mapping, all logical IDs
initially map to root entry 0.
Creating a control group allocates only a logical ID, and a private
entry is allocated on a controller only when that controller is first
explicitly configured through schemata.

This would allow g1..g7 to configure only B and g8..g31 to configure only A=
:

Controller A:
g1..g7   -> root entry 0
g8..g31  -> private entries 1..24

Controller B:
g1..g7   -> private entries 1..7
g8..g31  -> root entry 0

In this case:

A uses the root entry plus 24 private entries: 25 entries in total
B uses the root entry plus 7 private entries:   8 entries in total

Neither controller exceeds its local capacity, so all 32 logical
control IDs could be provided:

Current:  num_closids =3D 8
This RFC: num_closids =3D 32

My intention is not to expose internal configurations to users. The
existing control-group and schemata interfaces remain unchanged, and
the kernel establishes the mappings in response to policy writes.

Controllers without mapping support would retain their existing
limits. The intended change is only that the internal-table size of a
mapped controller would no longer impose a global limit on the whole
system.

I hope this clarifies the use case I am trying to address. I would
appreciate your thoughts on whether this distinction makes sense.

Thanks,
Yunhui

>
> [1] https://lore.kernel.org/all/20261020134239.3921377-1-ruanjinjie@huawe=
i.com/
> (Same link as in Jinjie's message)
> [2] https://git.kernel.org/pub/scm/linux/kernel/git/morse/linux.git/log/?=
h=3Dmpam/narrowing/v0
> [3] https://lore.kernel.org/all/20260413085405.1166412-1-zengheng4@huawei=
.com/
>
> Thanks,
>
> Ben
>
> >
> >
> >> expected to need a similar mapping from request RCIDs to controller-lo=
cal
> >> entries. Resctrl currently uses one ID both to identify a control grou=
p
> >> and to select its hardware entry, so the smallest table limits the num=
ber
> >> of groups exposed to user space.
> >>
> >> The framework uses a logical control ID in generic resctrl while each
> >> architecture selects a hardware entry according to its own model:
> >>
> >>                          generic resctrl
> >>                         logical control ID
> >>                                 |
> >>              +------------------+------------------+
> >>              |                  |                  |
> >>             x86             arm64 MPAM       RISC-V CBQRI
> >>         direct index        MSC mapping     mapping (proposed)
> >>              |                  |                  |
> >>        hardware entry     internal PARTID    controller entry
> >>
> >> Without controller-local request-ID mapping, the same request ID direc=
tly
> >> indexes every controller. If g1 configures only A and g2 only B, g1
> >> cannot select its private entry in A and B's root entry while g2 makes
> >> the opposite selection. Each group therefore consumes an entry in both
> >> controllers. Controller-local mapping makes these selections independe=
nt,
> >> so A needs entries only for the root group and g1 while B needs only t=
he
> >> root group and g2.
> >>
> >> This series gives control groups logical IDs. A new group initially
> >> selects the root policy and consumes no private entry on a narrowing
> >> controller. Its first explicit policy write allocates and programs an
> >> entry only on the affected controllers, then publishes the
> >> request-to-internal ID mapping. Controllers that have not been configu=
red
> >> continue to follow the root policy. A same-value write still creates a
> >> private policy, so a later root update does not change it.
> >>
> >> Entry reservation is completed before a multi-controller policy update
> >> and mapping changes are published only after the entries are programme=
d.
> >> Group removal maps requests back to the root entry before an internal
> >> entry or logical ID can be reused. CDP keeps separate data and code ro=
ot
> >> entries so the default policies remain distinct.
> >>
> >> Identity-mapped architectures retain their current behavior, and I/O
> >> allocation continues to address a hardware entry directly. The generic
> >> framework supports both direct-index and mapped controllers. The RISC-=
V
> >> backend itself is outside this series.
> >>
> >> Base: next-20261127
> >>
> >> Yunhui Cui (13):
> >>   resctrl: Introduce interfaces for logical control IDs
> >>   resctrl: Add prepare, commit and abort hooks for control updates
> >>   resctrl: Add a release hook before logical control ID reuse
> >>   arm_mpam: Record PARTID narrowing capacity per MSC
> >>   arm_mpam: Select PARTID narrowing per component
> >>   arm_mpam: Add an internal PARTID allocator
> >>   arm_mpam: Add request-to-internal PARTID mapping
> >>   arm_mpam: Apply PARTID narrowing to resctrl control groups
> >>   arm_mpam: Separate request and internal PARTID limits
> >>   arm_mpam: Map CDP data and code defaults separately
> >>   arm_mpam: Add kunit tests for PARTID narrowing
> >>   selftests/resctrl: Add a test for control ID allocation and reuse
> >>   docs/resctrl: Document logical control IDs and hardware entries
> >>
> >>  Documentation/filesystems/resctrl.rst         |  88 ++
> >>  arch/x86/kernel/cpu/resctrl/ctrlmondata.c     |  38 +-
> >>  drivers/resctrl/mpam_devices.c                | 857 +++++++++++++++++=
-
> >>  drivers/resctrl/mpam_internal.h               |  25 +-
> >>  drivers/resctrl/mpam_resctrl.c                | 288 +++++-
> >>  drivers/resctrl/test_mpam_devices.c           | 619 ++++++++++++-
> >>  drivers/resctrl/test_mpam_resctrl.c           | 172 ++++
> >>  fs/resctrl/ctrlmondata.c                      |  28 +-
> >>  fs/resctrl/rdtgroup.c                         |  18 +-
> >>  include/linux/resctrl.h                       |  17 +-
> >>  .../testing/selftests/resctrl/ctrl_id_test.c  | 380 ++++++++
> >>  tools/testing/selftests/resctrl/resctrl.h     |   1 +
> >>  .../testing/selftests/resctrl/resctrl_tests.c |   1 +
> >>  13 files changed, 2470 insertions(+), 62 deletions(-)
> >>  create mode 100644 tools/testing/selftests/resctrl/ctrl_id_test.c
> >>
> >
>
>
