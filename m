Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796106505;
	b=sTvXcZsFZtnjEty0N4bPWYOz98r6txmLOVZ76XSfTQ2SKrSYksUEd0e0ubEIflfaGe1F
	 Do82JjUmFMDlcCJvaZW3yo8nYLWPs9jvyi2tt5bqB2Yy6csq2E+qk4z97iCh8f3vBbdLx
	 rz7OAS4OsTDvF9GF7lSQIpo7no+jum1BKbxdbFoKGAb8lsRU+EEuK396Oa8AGHWVDozCp
	 ddBcMpUdMQL/Tv3yoP0At3Sq54d+uPem0ysnKUPmMvFY6a76j3oAFu/Gkvp86EfMLuOXK
	 n/rWTiTIMHFvHlvq9mLMGBUYkS531Ssz5ra5Z2vFTrsGj6WoO7vzliq59B0k7Szd3Ig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WGJBvGqDlEWVfX+JeM9nu1amluLQlvsfSWh8ZgDVO4o=;
	b=nAumJG6KwWoPOHTMB3eHbBhYwlZJckCj95UUEtEB1IV65l6c4m/VMP6FhwWn07QL/HPj
	 3rUoMi7tCIXYv7YteBxgfVnKNgbRQnhaluoYJixeaQAC8uefzo1ooO8jCWlFNWuaepvAE
	 JSt8VrRK/BLFQp7S5OXK0hq/6gdxsXgQbqtLYb1rQGGcuqUQbN7YfRvjkDkdMf/A5U+NF
	 qtJh4pjtfSGQEtZzQ3tSG9NbtWx/yhAPhp94YZV+IceJI8/sIJPjoFo6aa0FxBVfe9GbP
	 hBrFrHHrv40lBN1LHXPHqddxLnr70Hl+7lMtc/NELy3KBj/eyrVwJ7iBgg8Ag5AFiyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=KHSMMaxz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B192606A31A
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 06:28:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B192606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=KHSMMaxz
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-844a8bf7e25so6343782a34.1
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 22:28:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796106503; cv=none;
        d=google.com; s=arc-20260327;
        b=ebafkuR0frmmGvHAl/rwEFL/5vrp/fakcx6ngersc6ru0ruY0pC0WVMLd1vVnHPjDK
         v/kRNWDSV+zrqwMeiKX672dMrYAKKtp1AFanX7/QBiXjlsSJY+g4laxDpJA8xGqzEaye
         VGKczRWIPEUUlNXj/A2HZcH88xfZ6d+pFo3ovc3CxYHkC+NufoMlcaE/IvfJzt9GKnh7
         o4Er9xQPyPQOfFZn1c0v9LU07MJuYTQio9wDFnzMujTo6lq+dP1n8/659IuE+scbgzoK
         CTL9kSNxURdQhRxNng3Vh8gF6Wtu9K3EXmSG/J92EAFqQR40QY6XDL/l12Lpgx932I0L
         fFDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WGJBvGqDlEWVfX+JeM9nu1amluLQlvsfSWh8ZgDVO4o=;
        fh=PXqozKFLjGMppqWfvLdhJQ+nxpz969FnccqCIPzZfUI=;
        b=sKTHDQc8zDOMhgkvem6dbCigKUveIYDDCFXpvVBuCmq34WaRuLeQDi5RGj/qaVmrKW
         hqfasQ8rQaM0eIKX+FnYRKHkP6c4KCWelDpJXXU7lANMezuaomXnFurVhZjrZr1i9YZ7
         53tRajGXtKMmYvBGNv64UBL9oc0sEaMB+aF3TFCtPhy7Xs370cdNiEqtv0uV+a6h5KZ5
         COIaV+CiFB0Ml46sy5tiNQk5yuVhWZJkfFh8Q/uPKvNmd/o+Wfr83CJrTrhCHT5p7vJM
         pP1awcWfghCpwrtmiHnVk5lDVTpqkQFmbQ3ClKqa77UtpSSbXQLAtaZi9ScZ5bPiWvo2
         sZ1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796106503; x=1796711303; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WGJBvGqDlEWVfX+JeM9nu1amluLQlvsfSWh8ZgDVO4o=;
        b=KHSMMaxziwuKUmbtsroI2KE8UQvUoEW+dqJzaHw3Dnz5HqWU96BXAwpbDelnq8vFJg
         IdFIOU7PSP3jci8AMGeABblHUAHeU9Q6IudOHgHf+piTTc7poJ2rxrg9ffqVtv7DOxDD
         F9W59AxirptMFihBUKtoWSB6m0b8KLx4R7xjRG2zT65IaqL78MMi2FpxAX4ol6zpqp2o
         RXqxldQ/dhdNHlWkRL7JxXV1+Vk2VUYSgJDIeyo4NElcg4hyLq2LJUFgZCaUQM4Aksp1
         aDjjGY8dLxqrzBXBnBgnK4dsAN/jR/RwNekJxRJGqvnsJWIMxZYJOkB9KXTHF0qitWhk
         oigg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796106503; x=1796711303;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WGJBvGqDlEWVfX+JeM9nu1amluLQlvsfSWh8ZgDVO4o=;
        b=tSKdeLNKy/rO9f8zNP2M1VRFOor2IsHzMzTkqAumqkfgBoTTHtV9bVH0zJdxiyENU6
         OVUfvzMLOMsWV9/2IAWHX+M50483qF0HDUlTMyTiAjWzDfIFS9ti2ShXZ9uGf5gmBRES
         f58bD8qyT/fuhvhvi9eCQDreuMIWRsfBYzMs0dby91KayqTuydlAB4w0ihPw2MSaSSzr
         HBzoOeJQ7FjXkCBKM7UEZRKDaIXvk2MFoeuz2KXcjg+ZWT69/Y/c1INJ1Imq9gG3VCQx
         8jtt5fOOtuyijaTL/xC0g8ls1jC2oJ/cQXnAEkKGO+2x7Z0OO4VroO3fjTQiVbOTr3Fe
         +MaQ==
X-Forwarded-Encrypted: i=1; AL+hErEUicxz4LSpaGbPVBETi86rKMwEyr2iwIoJySwTJlCE8yGS4/qD+ctyXvbwXeBruMxepIhNI7yALxI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qf64Y09/lRDvXTrzUd5E6DFZpVSSu7vtjqil0fEyymGQNDqjG
	5StPKc/v0SDQ2EOxZm3XhqmFUb2U++X4mYmVWhYQiutyMbaNtCKG6w9yR983xgpVDrGFKe9dqdk
	rdCdh5s/Xhm59HOtafq+OPzoI5uikxjKo9mZYNj3oyg==
X-Gm-Gg: AZFdTZeOp5j4hys9Oj52Oluk6Gwgae/jz7xUq9i8Yu4Dj1GqjPW84FrzJspdrEDjLv0
	mCc6sGrzktO047x3FLyZ//PDDTqVVlkSwNCLhCcb0j2TKtxHhGs6PRSA56EIm/EAgdrAIw/ybe1
	Mqv9gkmpNUAhCZOJfPbheCfKQHrzsfaeTU87Ybefb8ArWoWn7fo7SL200Ozw+A7cqRSD5vg+quX
	X2vEYRdrQaA+Td4DVre56gQf0ppmNe1wogLI3pR96F3IxiqD9aott4FAHKYnMA5OCfvvR4iQ81n
	T67+81jRkFWe3AFABM6gzyhzkNbxJ64rdZPLOegzP5rIcgAXmVypVSqI2TN8rxseP00HVO+qzTJ
	uD3a8LqCjUBnY4PdzjPQzPCgub3gVHsQG8X1kpoRrHiM=
X-Received: by 2002:a05:6830:4490:b0:862:88c6:1843 with SMTP id
 46e09a7af769-8631598542amr36947068a34.19.1796106502725; Mon, 30 Nov 2026
 22:28:22 -0800 (PST)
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
 <CAEEQ3w=LN-Wo98Gqn6mTTbCRCtiwiTDfRZe7VN46BDCqgRFPxA@mail.gmail.com> <86781f35-9427-4584-ac39-8d05881e4b9c@arm.com>
In-Reply-To: <86781f35-9427-4584-ac39-8d05881e4b9c@arm.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Tue, 1 Dec 2026 14:28:11 +0800
X-Gm-Features: Aa3M54rF9z8bwc-mN0Tj731xzYhcVe3GjfM7T7A846o8KNqzn2yarMyzqjEa19g
Message-ID: <CAEEQ3wkp387dd2wzaYcKCF5i5LgVGBUHBCUs9uV8u1jmiVNeUA@mail.gmail.com>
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

On Mon, Nov 30, 2026 at 11:23=E2=80=AFPM Ben Horgan <ben.horgan@arm.com> wr=
ote:
>
> Hi Yunhui,
>
> On 30/11/2026 14:09, yunhui cui wrote:
> > Hi Ben,
> >
> > On Mon, Nov 30, 2026 at 7:22=E2=80=AFPM Ben Horgan <ben.horgan@arm.com>=
 wrote:
> >>
> >> Hi Jinjie, Yunhui,
> >>
> >> On 30/11/2026 06:15, Jinjie Ruan wrote:
> >>>
> >>>
> >>> =E5=9C=A8 2026/11/30 10:29, Yunhui Cui =E5=86=99=E9=81=93:
> >>>> Some resource controllers can accept a wider request-ID namespace th=
an
> >>>> the number of configuration entries they provide. Arm MPAM PARTID
> >>>> narrowing is one example: requests carry a PARTID, while an MSC maps=
 it
> >>>> to a smaller internal PARTID table. A future RISC-V CBQRI backend is
> >>>
> >>> We have been working on narrow partid  for a long time. Could you ple=
ase
> >>> drop the patches related to MPAM narrow partid?
> >>>> Link:
> >>> https://lore.kernel.org/all/20261020134239.3921377-1-ruanjinjie@huawe=
i.com/
> >>
> >> As I see it, there are 3 different options for the use of PARTID narro=
wing:
> >>
> >> Static mapping.
> >>
> >> A static MPAM PARTID narrowing mapping. Jinjie's existing PARTID narro=
wing series [1], is the latest
> >> posting on this. This is an internal mechanism to the MPAM driver to p=
rovide more RMIDs to resctrl.
> >> The MPAM driver uses (reqPARTID, PMG) for RMID and intPARTID for CLOSI=
D. This works, without
> >> altering the user interface, resctrl itself or the interface between r=
esctrl and the MPAM driver.
> >> James also has a prototype branch [2] which has some known problems bu=
t demonstrates that only the
> >> MPAM driver needs to change.
> >>
> >> At components without PARTID narrowing non-aliasing controls have to b=
e hidden, e.g. any MIN or MAX
> >> controls. The number of controls needs to be sanitized to the smallest=
 number of intPARTID in any MSC.
> >>
> >> The static mapping is useful for existing systems without many PMG in =
hardware and that don't have
> >> important non-aliasing controls on the MSC without PARTID narrowing. I=
f monitors just match on PMG
> >> rather than (PARTID, PMG) as will mostly be the case in MPAMv2 then th=
e static mapping doesn't give
> >> us anything over the default MPAM driver policy of a 1-1 static mappin=
g.
> >>
> >> Dynamic mapping.
> >>
> >> A dynamic MPAM PARTID narrowing mapping. Again the MPAM driver uses (r=
eqPARTID, PMG) for RMID and
> >> intPARTID for CLOSID but it changes the mapping at monitor group creat=
ion to allow more flexible
> >> placement of monitor groups.
> >>
> >> This was prototyped here [3]. Similar to the static mapping in that it=
 provides PMG constrained
> >> MPAMv1 systems a way of having more monitor groups. resctrl would need=
 to have an arch hook to call
> >> into the architecture on monitor group creating so that the MPAM drive=
r can create the mapping.
> >> Similar to the static mapping, the non-aliasing controls at MSC withou=
t narrowing must be hidden,
> >> the same intPARTID sanitization is needed and is only relevant for MPA=
Mv1.
> >>
> >> User-controlled mapping.
> >>
> >> The MPAM driver uses reqPARTID for CLOSID and lets resctrl control the=
 mapping.
> >>
> >> To make full use of MPAM PARTID narrowing the mapping of the request c=
ontrol ID (reqPARTID) to the
> >> internal control configuration (intPARTID) would need to be made visib=
le to the user. For each
> >> resctrl resource (L2, L3, MB, MB_NODE)* there could be a set of intern=
al configuration, e.g. for L2:
> >> red, green, yellow and for L3: owl, robin, nightingale and for MB_NODE=
: wolf, dog, fox... The
> >> internal configuration would determine the actual hardware values, e.g=
. red could be the cache
> >> bitmap L2=3D0xff00. And in the schemata file you would specify the int=
ernal configurations, e.g.
> >> L2:0=3Dred;1=3Dblue
> >> L3:0=3Dowl;1=3Dnightingale
> >> MB_NODE:32=3Dwolf;64=3Dfox
> >>
> >> *L3 and MB will need the same mapping if they are backed by the same M=
PAM class.
> >>
> >> With a user-controlled mapping there is no need to sanitize to the sma=
llest number of intPARTID as
> >> each resource/mpam component can have a separate mapping. This allows =
having a heteregeneous number
> >> of controls at different points int the system. Non-aliasing controls,=
 on MSC without PARTID
> >> narrowing, don't need to be hidden.
> >>
> >> The user-controlled mapping still makes sense when RMID is not scoped =
to CLOSID and so the only one
> >> of these proposals than is potentially useful across architectures. It=
 is however a big change to
> >> the resctrl interface and would need some good justification.
> >>
> >> From an MPAM driver point of view the static mapping makes sense to co=
ncentrate on first. Any
> >> changes here can be fully within the MPAM driver. After this we can co=
nsider whether a dynamic
> >> mapping would be useful or if a user-controlled option supersedes this=
. The MPAM policy for when we
> >> make use of the static mapping and if we need any flags will need to b=
e carefully considered so that
> >> we don't make future options harder.
> >>
> >> Yunhui, does your series fall into one of these categories? I haven't =
looked in any detail but it
> >> looks to me to be a constrained version of the user controlled mapping=
. What's are the motivating
> >> usecases for this series?
> >
> > Thank you for laying out the three options in detail.
> >
> > As I understand it, the existing Narrow-PARTID work primarily uses
> > additional request PARTIDs to expand the monitoring-group namespace.
> > Please correct me if I have misunderstood or missed anything.
> >
> > The use case I am trying to address is the control-group limit imposed
> > by the smallest internal PARTID table. Consider a simple example where
> > the request PARTID range is 0..31, and both A and B support
> > controller-local mapping but have different internal table sizes:
> >
> > Controller A: 32 internal entries
> > Controller B:  8 internal entries
> >
> > The control-group ID is currently tied to the hardware entry number,
> > so the whole system is limited by the smaller table:
> >
> > num_closids =3D min(32, 8) =3D 8
> >
> > This allows only the root group and g1..g7 to be created.
> >
> > Under the current model, g8, which uses ID 8, would need to select
> > entry 8 in both A and B. A has that entry, but B does not, so simply
> > increasing num_closids to
> > 32 would not be sufficient.
> >
> > Similarly, if only B is configured for g1, the desired result would be:
> >
> > A: g1 -> root entry 0
> > B: g1 -> private entry 1
> >
> > The current ID 1 instead selects entry 1 in both A and B. Although A's
> > entry 1 can be initialized with the same value as the root entry, it
> > remains a separate
> > entry and consumes capacity.
> >
> > The approach in this RFC is to treat the resctrl control ID as a
> > logical ID. On controllers that support mapping, all logical IDs
> > initially map to root entry 0.
> > Creating a control group allocates only a logical ID, and a private
> > entry is allocated on a controller only when that controller is first
> > explicitly configured through schemata.
> >
> > This would allow g1..g7 to configure only B and g8..g31 to configure on=
ly A:
> >
> > Controller A:
> > g1..g7   -> root entry 0
> > g8..g31  -> private entries 1..24
> >
> > Controller B:
> > g1..g7   -> private entries 1..7
> > g8..g31  -> root entry 0
> >
> > In this case:
> >
> > A uses the root entry plus 24 private entries: 25 entries in total
> > B uses the root entry plus 7 private entries:   8 entries in total
> >
> > Neither controller exceeds its local capacity, so all 32 logical
> > control IDs could be provided:
> >
> > Current:  num_closids =3D 8
> > This RFC: num_closids =3D 32
> >
> > My intention is not to expose internal configurations to users. The
> > existing control-group and schemata interfaces remain unchanged, and
> > the kernel establishes the mappings in response to policy writes.
> >
> > Controllers without mapping support would retain their existing
> > limits. The intended change is only that the internal-table size of a
> > mapped controller would no longer impose a global limit on the whole
> > system.
>
> Thanks for the explanation. If I've understood correctly, please correct =
me if not, you're always
> creating 1-1 mappings between reqPARTID and intPARTID except for when you=
 are mapping to the default
> intPARTID. At control group creation the mapping is reqPARTID to 'default=
 intPARTID' and the mapping
> for a resource is changed to reqPARTID->'private intPARTID' when the sche=
mata is written. Once
> you've exhausted the intPARTID for one control then that control can't be=
 configured away from the
> intPARTID. Assuming that is the case, this breaks the user expectations o=
f resctrl of always being
> able to write to and configure the schemata file when its there. I would =
consider this an ABI break.
>
> I do see value in supporting different number of controls for different M=
PAM components or resctrl
> resources but I think we need to be very careful not to break the ABI her=
e and to create a good
> interface.

Yes, that is how the current RFC behaves. At control group creation,
the request PARTID maps to the default internal PARTID. When a policy
is first written for a controller, a private internal PARTID is
allocated for that group. Once the controller's internal entries are
exhausted, the first private-policy write from another group returns
-ENOSPC.

I think your ABI concern is fair. Although this behavior is introduced
only when exposing additional logical groups beyond the previous
global limit, changing the default meaning of num_closids and schemata
could still be surprising to existing users.

One possibility would be to preserve the existing behavior by default.
num_closids would continue to reflect the number of control groups
that all relevant controllers can guarantee, without introducing a new
failure caused by controller-local entry exhaustion.

The allocation of controller-local entries only when a policy is first
written could then be enabled explicitly through a mount option. In
that mode:

- num_closids would describe the logical/request-ID namespace;
- a new group would initially select the root entry on mapped controllers;
- the first private-policy write for a controller would allocate an
internal entry;
- if the controller's entry pool were full, the write would return
-ENOSPC, and last_cmd_status would identify the affected
resource/domain.

The default mount would therefore retain the existing behavior, while
users who explicitly select the new mode would also accept
controller-local capacity limits and the corresponding -ENOSPC
behavior.

Would this seem like a reasonable way to address the ABI concern? Do
you have any suggestions for a better interface?

Thanks,
Yunhui

>
> Thanks,
>
> Ben
>
> >
> > I hope this clarifies the use case I am trying to address. I would
> > appreciate your thoughts on whether this distinction makes sense.
> >
> > Thanks,
> > Yunhui
> >
> >>
> >> [1] https://lore.kernel.org/all/20261020134239.3921377-1-ruanjinjie@hu=
awei.com/
> >> (Same link as in Jinjie's message)
> >> [2] https://git.kernel.org/pub/scm/linux/kernel/git/morse/linux.git/lo=
g/?h=3Dmpam/narrowing/v0
> >> [3] https://lore.kernel.org/all/20260413085405.1166412-1-zengheng4@hua=
wei.com/
> >>
> >> Thanks,
> >>
> >> Ben
> >>
> >>>
> >>>
> >>>> expected to need a similar mapping from request RCIDs to controller-=
local
> >>>> entries. Resctrl currently uses one ID both to identify a control gr=
oup
> >>>> and to select its hardware entry, so the smallest table limits the n=
umber
> >>>> of groups exposed to user space.
> >>>>
> >>>> The framework uses a logical control ID in generic resctrl while eac=
h
> >>>> architecture selects a hardware entry according to its own model:
> >>>>
> >>>>                          generic resctrl
> >>>>                         logical control ID
> >>>>                                 |
> >>>>              +------------------+------------------+
> >>>>              |                  |                  |
> >>>>             x86             arm64 MPAM       RISC-V CBQRI
> >>>>         direct index        MSC mapping     mapping (proposed)
> >>>>              |                  |                  |
> >>>>        hardware entry     internal PARTID    controller entry
> >>>>
> >>>> Without controller-local request-ID mapping, the same request ID dir=
ectly
> >>>> indexes every controller. If g1 configures only A and g2 only B, g1
> >>>> cannot select its private entry in A and B's root entry while g2 mak=
es
> >>>> the opposite selection. Each group therefore consumes an entry in bo=
th
> >>>> controllers. Controller-local mapping makes these selections indepen=
dent,
> >>>> so A needs entries only for the root group and g1 while B needs only=
 the
> >>>> root group and g2.
> >>>>
> >>>> This series gives control groups logical IDs. A new group initially
> >>>> selects the root policy and consumes no private entry on a narrowing
> >>>> controller. Its first explicit policy write allocates and programs a=
n
> >>>> entry only on the affected controllers, then publishes the
> >>>> request-to-internal ID mapping. Controllers that have not been confi=
gured
> >>>> continue to follow the root policy. A same-value write still creates=
 a
> >>>> private policy, so a later root update does not change it.
> >>>>
> >>>> Entry reservation is completed before a multi-controller policy upda=
te
> >>>> and mapping changes are published only after the entries are program=
med.
> >>>> Group removal maps requests back to the root entry before an interna=
l
> >>>> entry or logical ID can be reused. CDP keeps separate data and code =
root
> >>>> entries so the default policies remain distinct.
> >>>>
> >>>> Identity-mapped architectures retain their current behavior, and I/O
> >>>> allocation continues to address a hardware entry directly. The gener=
ic
> >>>> framework supports both direct-index and mapped controllers. The RIS=
C-V
> >>>> backend itself is outside this series.
> >>>>
> >>>> Base: next-20261127
> >>>>
> >>>> Yunhui Cui (13):
> >>>>   resctrl: Introduce interfaces for logical control IDs
> >>>>   resctrl: Add prepare, commit and abort hooks for control updates
> >>>>   resctrl: Add a release hook before logical control ID reuse
> >>>>   arm_mpam: Record PARTID narrowing capacity per MSC
> >>>>   arm_mpam: Select PARTID narrowing per component
> >>>>   arm_mpam: Add an internal PARTID allocator
> >>>>   arm_mpam: Add request-to-internal PARTID mapping
> >>>>   arm_mpam: Apply PARTID narrowing to resctrl control groups
> >>>>   arm_mpam: Separate request and internal PARTID limits
> >>>>   arm_mpam: Map CDP data and code defaults separately
> >>>>   arm_mpam: Add kunit tests for PARTID narrowing
> >>>>   selftests/resctrl: Add a test for control ID allocation and reuse
> >>>>   docs/resctrl: Document logical control IDs and hardware entries
> >>>>
> >>>>  Documentation/filesystems/resctrl.rst         |  88 ++
> >>>>  arch/x86/kernel/cpu/resctrl/ctrlmondata.c     |  38 +-
> >>>>  drivers/resctrl/mpam_devices.c                | 857 +++++++++++++++=
++-
> >>>>  drivers/resctrl/mpam_internal.h               |  25 +-
> >>>>  drivers/resctrl/mpam_resctrl.c                | 288 +++++-
> >>>>  drivers/resctrl/test_mpam_devices.c           | 619 ++++++++++++-
> >>>>  drivers/resctrl/test_mpam_resctrl.c           | 172 ++++
> >>>>  fs/resctrl/ctrlmondata.c                      |  28 +-
> >>>>  fs/resctrl/rdtgroup.c                         |  18 +-
> >>>>  include/linux/resctrl.h                       |  17 +-
> >>>>  .../testing/selftests/resctrl/ctrl_id_test.c  | 380 ++++++++
> >>>>  tools/testing/selftests/resctrl/resctrl.h     |   1 +
> >>>>  .../testing/selftests/resctrl/resctrl_tests.c |   1 +
> >>>>  13 files changed, 2470 insertions(+), 62 deletions(-)
> >>>>  create mode 100644 tools/testing/selftests/resctrl/ctrl_id_test.c
> >>>>
> >>>
> >>
> >>
>
