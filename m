Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797386384;
	b=m6G8T72vHQMuKlSSHTMdYTSji3/VZoRhAh0/Z6DWCqeo4GbrAKdeYZZKfTa2k+75Fxw9
	 lnUgWPQ0QqDEbNJpC6gUvUV1A2peTPn/6dofB+cYkY+6lrJAtECI4OdVwLD2NQPa+727e
	 eOWfoHq/qwqhDJPEscT53wPxa/tKveDPqRSP0oGwv2F7HTNaUIBgmUDMM3XMFJpWlSFoY
	 XsRPPHtkLJejaorafg4OQDUbvuY/uR68ExnLknLHcdANeVSgDp0CjqS5cFoD3sf+fkhEI
	 GXh75aQGjl7KXGLM9Hz37QHubaW2FVQUEX1Za6Nlmcc/rTbuk4EUNRYtH0q4dkl1mrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QX7eAinTemj/SzqXjyITmNPMl5JfWSReSXamu9OwFMI=;
	b=ZcA0kKMpQy425ThHJWzT8BuuzFAUQIItTxMLKNW/gY6n1wL3hjBLEa/JsRSWd9YYJjO8
	 CFizQ8xN6GYh7Y+G6KZPYaPwr30fUx95YFYagKQRMfQ8Zh1RIfNMKd8Qhvbm0bEFC5ugS
	 Zp6ZiTt9BscR+EFjROQ8U83tYYzJFllwBIcjLhrHxYqYgHVrj3JQvkTxTCyyyW58j7qmt
	 RsRK1mTcCI/NdOZ+BBSkQNdltZDOju7kw/abKzsu03sooTdcE/5fe/Dp+/qeCiDi2ffgz
	 rbBhRUhIBfcKOtNOJgcf20BGgIBT2ltVLrbuQUchXkOtHbuWuf7FKOvmxXU2TkIKfxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Ea0TOBKX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBCEA606A31D
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 01:59:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBCEA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Ea0TOBKX
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5578d07096so276803666b.1
        for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 17:59:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797386382; cv=none;
        d=google.com; s=arc-20260327;
        b=KDdGA/pkQxLMqE9xUAdiFttHTwFqJ/tm8/l9LbDbv9Tx/xOe9a7KHjOs0lERoURCv3
         Dq7G916k9XC9wg23pZBJuxZX3LxCCwvhdqgy6Sa/S3hrJG2GUkrKsODI90CBePdtDAQw
         lmj8lvZ2HyFcBZuZjDa4e3G37FDGOGLFZ5CMlprhn+ZJTLtQZITkOy9f6yI9wrX2VKUn
         Ug5Hihb4HeOVNBjfqxv6KiXmaz3EhBbF6U/eg2w/WyM6IiPUhUOIBxZUEw9Ad1mjcjBJ
         8Y1Y9H2+Kf+vVCB6sf/MA5enpBYlHsIiiZZYg3IssnHoqE/ecbCv7tsshoVQkMn3X1cc
         Xmag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QX7eAinTemj/SzqXjyITmNPMl5JfWSReSXamu9OwFMI=;
        fh=QbiQ0llfVn4vwi0gAGM1xCwpRdKTntQyeqf0q7FlS2k=;
        b=BnxWzOGPG0oN6dAOwMqcaQrgLrnytArESf07wspUcZ/I34BnomiJsnrh/BSIMLCzTw
         JvYNU5wjaWdsnuyoRpGNuu8UwREyUvui1W6/b/xLzvXF5Xo1K3KG4JwPLrnit7WSW+Ay
         fcxbbiEncntMyO2pGpJVJUGbrMH4s5hrQlKUp8i0nfqgbwl2dRd4cBVqmaHe/V+L6j1r
         Ml+JT3E4i0L32JkFovoUf12B2Mo2nM7mAXs22hWeob6yjDTaPzO2vW5HX8Vk2EOxl5EI
         mHTrKG/dFO+il8EkeoWyIEip/RbOlJS6Xw8qd4Y6vMaDwFrBTBoriaNYtIIhHvZKqeCw
         Dj8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797386382; x=1797991182; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QX7eAinTemj/SzqXjyITmNPMl5JfWSReSXamu9OwFMI=;
        b=Ea0TOBKXYtBO7KdK8GmF28vgUu2hQ0RZM+HobQQfXJwfWjVxQcaaEtzkvWBh9LYOpK
         POpiYD6YBeG8GRVpBoKCrO67/A528e7Jd5NgiIDddws3S8dgvWZuVfZQWFyGCoSd6d7Z
         C5QmCam+MgDet9a7EBSDPbIiDGg4JErSFgxzUw+rbzVed8a/eyseZ5vwzRukTmyN/aH4
         DIHvz8rWVIZ7o+9TqHltrKkn1qvOWyUVLSRSf/nY2+wE+25aqSfqMt4tBjUt1N/P+23Q
         qY4rQ1X6jBPPz34aMXW96ijjLWeWJIvPMWjI2zdfpVjPS6tEdCYkiMIlL89vr/ddF3Cz
         eLaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797386382; x=1797991182;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QX7eAinTemj/SzqXjyITmNPMl5JfWSReSXamu9OwFMI=;
        b=V8cRUtza9SdrSO+ycK9E71Y83jdYyTYJHCyBxUClbI030wnOJndG3m1B86mVRLmbIf
         HLusc4UN3uomLkOtlSciI3Bthr+T/Bd/kWLSH4Ay2SFj0b/DWTKBNhIvcJhAn8USxhVd
         w9GZZoe8jV4AN/DqihIEmVvnzmm26gi0aSNHritVCLmrEehXDbp23Zh11+yD8NhJfkz3
         7QTNgoBLZU7iQT7OY2ThmBvCt32yZt+g4xxRuxkMpzI3E82i+2JZmKpuIS42yi09T/bg
         i1RIPZod6oluLiy+gcjMrhdaP2kN9kAVbOOfWpc1wAhUhMZQqXmfV6pFzFq31Wx9jQnb
         E3iw==
X-Forwarded-Encrypted: i=1; AL+hErHbqACGpDcCZikF06di4NTwsH9fnk3OEGgGTd6t+jT/Il7Ohr1j8HRJwQrRKiWUFNBmKxPpgl17iAU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGMl3tTH2KqmOrmUKB5zj3gWq79bSimUGNuJduSHX4lYkYLuLJ
	3YGAST5Qgh3V/Z7R6N413+YBCpJ1WbRSSX7/YAgWebFESnFPZD0Gum9paedLWO8jHcrB2T93Vwd
	cy4c5kUoAcIS+uERqgzB9olKBYkMdWYM4POrH+c80eg==
X-Gm-Gg: AZFdTZeolwnQ4X0y8oUhH8uEWwpimxDibHze4X80AmkfY3wFq0ab5fQYROJf9kGXnFE
	dgUaT++Hcks8TBdKEadAzo1coVjs/3igMaTwXEWZeKgl6i49SO6O80K+fcPHxgakpk6cNZ4VH1W
	WtDQ35gS6cyqPwwsFgTcgyS5F2CDYJdfPLAjVLjRaeic40rad9v1Cd4lDlhXgxZVz70BWw+s3ij
	fp1OsNfdsu2Sf48zEB9Dh5hU9bWqukZrzfqbyw1+t2lRAs1M+/93luwTBnSGBugklHEJZGUldy+
	SZuut/yImLw75XVMH8WOZUWW3Z4WdVs0O3JgGve/VXrlZ/7JBgg9M8aOK2gXGyZs2BkB+C0pz8r
	dzRRHFDt8Oa6GbpQBJQPp7fNcMoasrJxMnZ87A5YIrqPB6l/18QuB6QoVmxOZGFxHqTp+dvA8ti
	A38UDxju4qIA==
X-Received: by 2002:a17:906:4fce:b0:c55:5ed1:4583 with SMTP id
 a640c23a62f3a-c5674bb5557mr43913666b.7.1797386382073; Tue, 15 Dec 2026
 17:59:42 -0800 (PST)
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
 <e7a33d55-a988-4e80-8986-db790e3e2376@amd.com> <CAEEQ3wmfHq6txCtD20Y3PQFe4x2RV3vpyxqM-wNv7GioPi_Yjw@mail.gmail.com>
 <dc392f68-a402-472b-a1f2-9f701b016072@amd.com>
In-Reply-To: <dc392f68-a402-472b-a1f2-9f701b016072@amd.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Wed, 16 Dec 2026 09:59:26 +0800
X-Gm-Features: Aa3M54rJC-G4zWh6Jyhoe91j3oaUoKCHwKNu4VAS6rUYEwnxD3eJIn6sLLKcSCo
Message-ID: <CAEEQ3wkZoifo938XQnARQ2+zO9KXJnk1rRfzV6Eo-UxH4SZpUg@mail.gmail.com>
Subject: Re: [External] [PATCH v7 00/19] x86,fs/resctrl: Add kernel-mode
 (e.g., PLZA) support to the resctrl subsystem
To: "Moger, Babu" <bmoger@amd.com>
Cc: Babu Moger <babu.moger@amd.com>, tony.luck@intel.com, reinette.chatre@intel.com, 
	ben.horgan@arm.com, Dave.Martin@arm.com, james.morse@arm.com, bp@alien8.de, 
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	x86@kernel.org, fustini@kernel.org, tglx@kernel.org, mingo@redhat.com, 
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

On Wed, Dec 16, 2026 at 6:20=E2=80=AFAM Moger, Babu <bmoger@amd.com> wrote:
>
> Hi Yunhui,
>
> On 12/15/2026 5:02 AM, yunhui cui wrote:
> > Hi Babu,
> >
> > On Sat, Dec 12, 2026 at 1:18=E2=80=AFAM Babu Moger <babu.moger@amd.com>=
 wrote:
> >>
> >> Hi Yunhui,
> >>
> >>
> >> On 11/26/26 06:33, yunhui cui wrote:
> >>> Hi Babu,
> >>>
> >>> On Thu, Nov 12, 2026 at 6:56=E2=80=AFAM Babu Moger <babu.moger@amd.co=
m> wrote:
> >>>>
> >>>>
> >>>> Hi All,
> >>>>
> >>>> This series adds support for AMD's Privilege-Level Zero Association =
(PLZA),
> >>>> which allows the CPU to use a different CLOSID and/or RMID associati=
on
> >>>> while executing in kernel mode than it does in user mode.
> >>>>
> >>>> The implementation is integrated through a generic kernel mode ("kmo=
de")
> >>>> framework in fs/resctrl, enabling future architectures to support si=
milar
> >>>> functionality without requiring changes to the core resctrl code. Th=
e
> >>>> intent is to provide a common infrastructure that architecture-speci=
fic
> >>>> implementations can hook into, minimizing future resctrl core
> >>>> modifications.
> >>>>
> >>>> The features are documented in:
> >>>>
> >>>>      AMD64 Zen6 Platform Quality of Service (PQOS) Extensions,
> >>>>      Publication # 69193 Revision 1.00, Issue Date March 2026
> >>>>
> >>>> available at https://bugzilla.kernel.org/show_bug.cgi?id=3D206537
> >>>>
> >>>> The patches are based on top of commit (tip/master):
> >>>>
> >>>>     c6279551a44c Merge branch into tip/master: 'x86/sev'
> >>>>
> >>>> Any feedback is appreciated.
> >>>>
> >>>> Background
> >>>> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >>>>
> >>>> When memory bandwidth associated with a CLOSID is aggressively throt=
tled,
> >>>> and a task with that CLOSID moves into kernel mode, the kernel opera=
tions
> >>>> are also aggressively throttled. This can stall forward progress and
> >>>> eventually degrade overall system performance.
> >>>>
> >>>> Privilege-Level Zero Association (PLZA) allows the user to specify a=
 CLOSID
> >>>> and/or RMID for execution at Privilege Level Zero. When PLZA is enab=
led on
> >>>> a CPU, kernel work at PL0 uses the CLOSID and/or RMID from MSR
> >>>> PQR_PLZA_ASSOC; otherwise, the CPU uses the CLOSID and RMID from PQR=
_ASSOC.
> >>>
> >>> Could you please share any available performance data on the benefits
> >>> of enabling PLZA on your platform?
> >>
> >>
> >> This feature helps prevent priority inversions in certain cases.
> >>
> >> Here is the text from PATCH 1.
> >> "When memory bandwidth associated with a CLOSID is aggressively
> >> throttled, and a task with that CLOSID moves into kernel mode, the
> >> kernel operations are also aggressively throttled. This can stall
> >> forward progress and eventually degrade overall system performance."
> >>
> >> Sorry, I don't have any performance data for this feature.
> >
> > In the RFC thread you mentioned "We have seen this happening in certain
> > workloads" -- a throttled thread holding a global kernel lock, stalling
> > a high-priority thread -- and earlier cover letters mentioned a
> > customer-identified issue with QoS bandwidth control.
> >
> > Could you describe what that workload or scenario was, and what was
> > observed after enabling PLZA? Even a qualitative before/after (workload
> > type, symptom, whether the stall disappeared) is fine.
>
> Here is the generic scenario:
>
> While ago, a customer reported significant increase in softirq CPU
> utilization was observed on AMD  systems when memory bandwidth limits
> were applied using PQoS. A network-intensive online workload was running
> alongside a bandwidth-limited offline workload. Softirq utilization
> increased from approximately 10% to 30%.
>
> We identified this as a priority inversion issue, where the
> bandwidth-limited offline workload negatively impacted the performance
> of the higher-priority online workload. The issue was resolved by
> applying the same maximum memory bandwidth limit to both workloads.

Thanks for sharing the customer example. Could you include it in the
cover letter for the next revision, along with any logs or
measurements you can share? The increase in softirq CPU utilization
from about 10% to 30% and the workaround you described give readers a
concrete example of the problem that motivates the series.

Thanks,
Yunhui

>
> Thanks
> Babu
