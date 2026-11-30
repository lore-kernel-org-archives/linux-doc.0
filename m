Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796021816;
	b=cIh13onCefB3K7fWszZ8LRjCqKodDdsjQYXs5m5+sSy1lEciIeYj15ba+ssJqhNEF8mY
	 EyBCJE4kvyixEMq2F8IkyzIUBIX71H24r7LMYePxmXEmi3kVPCAa9g0FxbSX/qrwgHj+y
	 Osn29Uf9dFf+WwKDUh2UB8yaa0M1AjCm13svam/34bJbp3lniNj6i/y+vWfasoY6ucGmo
	 4qUN6Y4Qn63vJjxaH4SpnHhuqNl+XpMPSs8dbVl+YFXj8xmmCmW1gdLsJ6tqRFdZtMbWk
	 rms1Dlvk/4YJYtwVQgPNqD9B5Z3NUtUd1Y3enJ/8xf4vMSV0G+uTRnLxiMYtNywepZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZKDzT2VGW/6wMfCFye2BqT0W1v7iiUGk3Q0UHW1aM1A=;
	b=lDLT7iZjSJHp042IAw+SB5KdbW7nOCVcnDBoqIRjVMWHORgoktoijCaWYTJJvHHiFOOZ
	 96am/TglOtl1fECgo84ycKXILwBAM/69p+5LksDHUCUfWnktrWtOvSuRnQyUk9mB7XQ+e
	 8xZ431cRuK2ozOSWWtkIY+onF4aJYeNPJ7TG3tCd2ILOnfj2wrWKc8fpvJ4aZUWZF7ybl
	 fOmJhTDvG5yBRUWnTVIGw3ox9WQ6nnCEIeIqViKcDl0DFUOEyZGMXjHnLBGLkmB0U/OrP
	 5G53ZYzGmi8kFlCf6Lj4Zvlhrmp8ZXYOGivXOL+LUmf08WF9F3ywzyKDFNjRNIOrU4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=KkFNkCX9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3D05606A320
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 06:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3D05606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=KkFNkCX9
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-843b6f8e2c7so9386982a34.1
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 22:56:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796021815; cv=none;
        d=google.com; s=arc-20260327;
        b=JZqD6YJUaXA3BAU8ikOYJ36wIhV1Z/S1eLMoBSyykuP1ZvxkwD0zAMz+DJDGgGc/OG
         dU8oxKtWbjVLReYSiLSwi/OeaKksTvBE1brhXKchcEnJhsi8Q9dT2EBZvr1iOr/x2kc7
         G7qU2GDwA4YPc/fa58O0sBeErYQ1GgwLIe9H8qYl+o/d5GSpYX4HM8jlOfUXBmUGhYgp
         5Gntarg69ZZHXvfey38CqA5/5bVSeWAU6yhQaATd4sYZ67tt7crzOvrl6+tMqKSpRYC9
         /drb4iAVFw40aJ2WlFOz+bq5rRf/VGa5UV1oClpk4EFWWnpp3HJCnNW27Qmpy43Y37LC
         fPPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZKDzT2VGW/6wMfCFye2BqT0W1v7iiUGk3Q0UHW1aM1A=;
        fh=IbiS3XDxORSePT4UzLX+OgmVmHX+aj8MEO2RZAjlWJM=;
        b=M6DX7xMnBzmsNwsAi/o0m0d6yRQjtRaYZ3U4bovXSNRAlm3qdnNHDYv5nrTYSWnyYr
         lYb3F5kxl5TaAQEfOwsc6+QOpMZbfJKyf1XyIP5qM9iGpYad1zKkik10nZMVugb5WwuW
         q+mmGcZmm1uKuEohzh8ENegyBAXYi5bclroP70oOzGyLlFZUl1kpFtiSVDdCd1eSr/V5
         Ss/IIxDH7SIeCac5rhN+0oZj24yFFOQnQCP7u0LRmYNfs7nMLRh4yxQ7cQ+q2qKgUxii
         PyLH7HpiTKETJ7dHwfJoTD9FJsNVFMzKujDIi8yUTWvvL6Y/RWJveXgMoDljgMwcLQN1
         Xzyw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796021815; x=1796626615; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZKDzT2VGW/6wMfCFye2BqT0W1v7iiUGk3Q0UHW1aM1A=;
        b=KkFNkCX96twdjLosvGZt74slRQ6jlvsKzFbagsyUH6L1AdOcPaPIP3osUZ/nDLZNlm
         kkIwcmi2+7WcMpQCLFBeMQ/J0FK/0LuJidW7bO/QFzBBM7LcC8J2jQtZAlDZW4O23EQg
         B/teDRrqWOAV1ceinTFKvvDG7IHzpK/COOzilBU0sa2stxCoY4GphKZW/eILuqGySAb0
         +o6DrN1nHlmbeknpcCdVlXDLG5XPku3o0c7Y2V8C/38+kQtutr/K7Z6Zaj8z+ysbD3T3
         UaBHo+KmW3ODpZhgN4mt/XKXDun/oziMkWEBShgesZUHTg1WsY3qzTKAIkj/6Ktvjrxj
         ioug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021815; x=1796626615;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZKDzT2VGW/6wMfCFye2BqT0W1v7iiUGk3Q0UHW1aM1A=;
        b=nPt/iRM0e7OLaZ4eeDFdYqrAF0lCYL6veST2GKglFtTzOGnXqTtjH76ievKDrWFoYT
         DXAukRaSsVcm4ZyOM2g7rVyU8x7+Vlg9q8WTRDoZbXt0iTL4dcjmX7PDZN8oR5QvUUny
         xU994DLQHqjWhCmj9aW/cBFHLaz3VlHShKv+lOpHfoxEyMXHLwBkz6q2ZMjt3kN6h9Xu
         fySiliUrxsdQ6yb7k3wn7oy4OnediPC174a6Dh0l0kPQ1+aLjcjYcdD4G5QrNO7z62U+
         ex45yjbrLF6F9WJ+vAnvXl6VzPFgYwBE5VBUW6uZJ+mfz0CYwVjXBc6NNIIpnqV42m2C
         zGJg==
X-Forwarded-Encrypted: i=1; AL+hErFCH+PkdpE8oFc25ZviWvxhJ35XuJ+dukXdAZc/d2j2g0Guv9YYCzuaR5eOn3C5AUfCnMEqcMFFpTo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9SOm00JGl7vL2BPpW/PTOciRXZsxG1WCCMWwBuUIQ7LBHw1tQD
	lzPlPzQTkeaoKD91/hFgWrkQR/1Bzs+A3Nfvig9kXT6WFtUM2796I6bRD5t3idv17HwyamHp9ON
	CrKYUdM0N0t7rv/0vxICwXP9hFsTDTLUMwzBZsdBf8A==
X-Gm-Gg: AZFdTZfm0XrsxvxY2UfhJhlUJJpXtlxivXNLCK2Cbdz5ZI16FR9B3RNS9XEX3tMSWG5
	FsSpkhZvC1wCHVieVqedKKTxwYY7y2ddgE9xWL3BxpKUaTp5LQqkq4T2+pdYe4c3wX6gDvih2gK
	JsIFh6e5oPGi9edHFC1PCPmBg0mpOqUx1k1hhHrcYj82DB4RgseSORpu+dW0g1Kq7vznadxj3aI
	YmXK0G1bX3uIPFLl3j7akaq1T6pygo+lnCc58yteHVsNpf7Ty+fKU3WmpU1Jufb1P9IczmeI2+P
	MmRurFrAeHav56o9wGXT/Iliy+ie0/aVl8WPd/DMIbuG2zgt97vvD2jnY2pxEYyMNwNRO8ygec+
	6r2DgxFaXDGQDC9IaYD8lz2b3gIB/h9bJIGT19c/0TLo=
X-Received: by 2002:a05:6830:2b11:b0:862:a48e:24e1 with SMTP id
 46e09a7af769-863159e0b2emr31696005a34.17.1796021814725; Sun, 29 Nov 2026
 22:56:54 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130022929.71748-1-cuiyunhui@bytedance.com> <0c2c448b-0726-4ea5-b772-70646d8b51c9@huawei.com>
In-Reply-To: <0c2c448b-0726-4ea5-b772-70646d8b51c9@huawei.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Mon, 30 Nov 2026 14:56:43 +0800
X-Gm-Features: Aa3M54obQp_U2UsdgYDIe_2iEx-tI5qYZVCcRNBwfWVIIYS16lsNHrBr34E85OI
Message-ID: <CAEEQ3wkhVy1Zo5pW_JMi7tC+CJ0dzwe+v_DscZNVToyybE+rRA@mail.gmail.com>
Subject: Re: [External] Re: [RFC PATCH 00/13] resctrl: Introduce a framework
 for logical control IDs
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: tony.luck@intel.com, reinette.chatre@intel.com, ben.horgan@arm.com, 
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

Hi Jinjie,

On Mon, Nov 30, 2026 at 2:15=E2=80=AFPM Jinjie Ruan <ruanjinjie@huawei.com>=
 wrote:
>
>
>
> =E5=9C=A8 2026/11/30 10:29, Yunhui Cui =E5=86=99=E9=81=93:
> > Some resource controllers can accept a wider request-ID namespace than
> > the number of configuration entries they provide. Arm MPAM PARTID
> > narrowing is one example: requests carry a PARTID, while an MSC maps it
> > to a smaller internal PARTID table. A future RISC-V CBQRI backend is
>
> We have been working on narrow partid  for a long time. Could you please
> drop the patches related to MPAM narrow partid?
>
> Link:
> https://lore.kernel.org/all/20261020134239.3921377-1-ruanjinjie@huawei.co=
m/

Thanks for pointing me to the v10 series.

This RFC focuses on the generic resctrl logical-control-ID framework.
It is not intended to modify or extend MPAM's Narrow-PARTID
functionality itself.

The idea is for generic resctrl to provide a common lifecycle, with
each architecture backend integrating according to its hardware model:
x86 retains its direct-index behavior, MPAM implements the
mapped-controller interfaces, and a future RISC-V CBQRI backend can
use the same framework.

The current series is based on next-20261127, which does not include
the v10 patches, so the MPAM backend changes are implemented against
the current code. In a subsequent revision, even if v10 has not been
merged, I can use it as the base for the MPAM part and rebase this
series on top of it.

Thanks,
Yunhui

>
>
> > expected to need a similar mapping from request RCIDs to controller-loc=
al
> > entries. Resctrl currently uses one ID both to identify a control group
> > and to select its hardware entry, so the smallest table limits the numb=
er
> > of groups exposed to user space.
> >
> > The framework uses a logical control ID in generic resctrl while each
> > architecture selects a hardware entry according to its own model:
> >
> >                          generic resctrl
> >                         logical control ID
> >                                 |
> >              +------------------+------------------+
> >              |                  |                  |
> >             x86             arm64 MPAM       RISC-V CBQRI
> >         direct index        MSC mapping     mapping (proposed)
> >              |                  |                  |
> >        hardware entry     internal PARTID    controller entry
> >
> > Without controller-local request-ID mapping, the same request ID direct=
ly
> > indexes every controller. If g1 configures only A and g2 only B, g1
> > cannot select its private entry in A and B's root entry while g2 makes
> > the opposite selection. Each group therefore consumes an entry in both
> > controllers. Controller-local mapping makes these selections independen=
t,
> > so A needs entries only for the root group and g1 while B needs only th=
e
> > root group and g2.
> >
> > This series gives control groups logical IDs. A new group initially
> > selects the root policy and consumes no private entry on a narrowing
> > controller. Its first explicit policy write allocates and programs an
> > entry only on the affected controllers, then publishes the
> > request-to-internal ID mapping. Controllers that have not been configur=
ed
> > continue to follow the root policy. A same-value write still creates a
> > private policy, so a later root update does not change it.
> >
> > Entry reservation is completed before a multi-controller policy update
> > and mapping changes are published only after the entries are programmed=
.
> > Group removal maps requests back to the root entry before an internal
> > entry or logical ID can be reused. CDP keeps separate data and code roo=
t
> > entries so the default policies remain distinct.
> >
> > Identity-mapped architectures retain their current behavior, and I/O
> > allocation continues to address a hardware entry directly. The generic
> > framework supports both direct-index and mapped controllers. The RISC-V
> > backend itself is outside this series.
> >
> > Base: next-20261127
> >
> > Yunhui Cui (13):
> >   resctrl: Introduce interfaces for logical control IDs
> >   resctrl: Add prepare, commit and abort hooks for control updates
> >   resctrl: Add a release hook before logical control ID reuse
> >   arm_mpam: Record PARTID narrowing capacity per MSC
> >   arm_mpam: Select PARTID narrowing per component
> >   arm_mpam: Add an internal PARTID allocator
> >   arm_mpam: Add request-to-internal PARTID mapping
> >   arm_mpam: Apply PARTID narrowing to resctrl control groups
> >   arm_mpam: Separate request and internal PARTID limits
> >   arm_mpam: Map CDP data and code defaults separately
> >   arm_mpam: Add kunit tests for PARTID narrowing
> >   selftests/resctrl: Add a test for control ID allocation and reuse
> >   docs/resctrl: Document logical control IDs and hardware entries
> >
> >  Documentation/filesystems/resctrl.rst         |  88 ++
> >  arch/x86/kernel/cpu/resctrl/ctrlmondata.c     |  38 +-
> >  drivers/resctrl/mpam_devices.c                | 857 +++++++++++++++++-
> >  drivers/resctrl/mpam_internal.h               |  25 +-
> >  drivers/resctrl/mpam_resctrl.c                | 288 +++++-
> >  drivers/resctrl/test_mpam_devices.c           | 619 ++++++++++++-
> >  drivers/resctrl/test_mpam_resctrl.c           | 172 ++++
> >  fs/resctrl/ctrlmondata.c                      |  28 +-
> >  fs/resctrl/rdtgroup.c                         |  18 +-
> >  include/linux/resctrl.h                       |  17 +-
> >  .../testing/selftests/resctrl/ctrl_id_test.c  | 380 ++++++++
> >  tools/testing/selftests/resctrl/resctrl.h     |   1 +
> >  .../testing/selftests/resctrl/resctrl_tests.c |   1 +
> >  13 files changed, 2470 insertions(+), 62 deletions(-)
> >  create mode 100644 tools/testing/selftests/resctrl/ctrl_id_test.c
> >
>
