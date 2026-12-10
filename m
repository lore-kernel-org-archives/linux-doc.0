Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796903980;
	b=2hlYT9baRVhIekJXXVntG2aZBrCaAmg5vCo/HV9Fko92O+GuB1/2jPY5BjECF2tbMrmw
	 EN5SmpmkqIHdoZsfVnHeNNWHWFdtc0Iw/yXY3NpY7+kk0Kyr9iuo2c5aZbAIlObdBJdk9
	 X8cJH4q5rwewWVafvfkZCfRPUBSM7wZqbelahdNriGzDGwrq1HtTMJbSJxp2K7I4xxYdo
	 +09lMHWcgQxUwgF8qAkwWQLPaW+2kNXGa1B60rCakUZi2WJG4mAJ0elnjnhGZeF4tb1rj
	 DLyPuAi/2yX5f7Cn/NX1rc5Z/xR8sQgRMuX4l+ZFjSB4HwuUsjHxAGmIIO/ZmIEsPWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ziRZRKVRwqNntLNOKQokvu6Z6Y4+EaAILMh4BUAbSb4=;
	b=eGYURnJ+kikDgmjpiru31uMNDqxhk3Lhqi3Celem8qn8g+WuiWx79pBIdScCsWv3tKxA
	 mAFHFfYGQj2KarVEReZNLoS1ID+xYePlCOk4qou8W6rJb5ptWGjLuDsU1vMw52va2Gaiu
	 3tDj8v1aD0thV2EjadehyCFy/CRyUJZT28aoNU7DfkRoa19x6ZhzxqmQ5FQMTxapDE9P5
	 bDjpoGBlicbOGmc6QcLe0mkhVwO2CjWURUFkXfty0uSR+Fyqtaf1xl/hduU9c2lUqOnS2
	 YyxGNsl0oNlnjEQ+NOw04wfrkZHtwg1cZfpLcAxMOv3URC5bqWyYU1TbcKyVU1AXpig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b="sWYuCT/f";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.53
Received: from mail-ua1-f53.google.com (mail-ua1-f53.google.com [209.85.222.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1598A606A325
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 11:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1598A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=sWYuCT/f
Received: by mail-ua1-f53.google.com with SMTP id a1e0cc1a2514c-9907a58f14dso416869241.2
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 03:59:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796903979; cv=none;
        d=google.com; s=arc-20260327;
        b=sZHhDac/q3P65z1rvETl/95x7MgFZjyOdL0hmAIOvRJsD8J5L7IzBLoQrBvUFURIrc
         CL9SgMC4lgNwgiupgfN0Efql/CiKSW92LEFfEWR5Ylm/QwXXSdw68M9CJWd3x5ZnNIiA
         DrCmK7/SUYqrHjp1HB+CYVS+3pkbeEFawCPT/lvC0jDB77A859BQYeuPkkMWrI2SpYN0
         v2oGeLQaKjvC/r2rdam5EkhS6oQHSbDyX51NipYvQi08KcAOup3MZg+CGR0zm0VmzOTK
         fZO/4bPDCP68lraBK6N339jZyvQeASMXBGekrgnIxP5gjovMcMX6jAErOnFhXWmRY8+6
         t+5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ziRZRKVRwqNntLNOKQokvu6Z6Y4+EaAILMh4BUAbSb4=;
        fh=HDYzYQ1Ha759UUi1TCEy3yOEs35Lh9/fVFGAQp6WnEc=;
        b=opgMj6LaOp/vbQfXFkBxyhK1RurnVs3U7QZQ+uGAfmFvtvrQqG6d6KsHKVmKTfQFHe
         9GQrgEdTjgD6RqQZIXtifhviTs289ceU5kYZISze7eUKDIuaCYnr60/WwOGJt2Q4ITNl
         H88BZFx7Jlr785OfVIQWkoSTirxLV/RfD54yln41mWhDuiN76dnTpUzJWktiW/19bu5Z
         S9RKarMDlQibNhfqTR77Nk98WFfx4KJ25uT07gnAhABweuiPuK9gHLLrfM5HDnJ1JK3a
         ggVNeE33Zd3dANIukCMTaq1eorwYLmz9WnebZTCXAXhtVGLKj49YSUmQXPT/xoVSjWbB
         LzDQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=scylladb.com; s=google; t=1796903979; x=1797508779; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ziRZRKVRwqNntLNOKQokvu6Z6Y4+EaAILMh4BUAbSb4=;
        b=sWYuCT/fNznitNgR8oZhVJpqFbFsE7rbfTtwXNPOJMOhdE9HImLZyGfs/omdGMKSp1
         9POaR3uIeYAKr8G/vDH0e2Fus9YKedbUtGSx/3LsivFK0FSokE1oUmgbEt0ZVBmuJngj
         wXZPj/Nl/Fd5wIbCfqDc1VOhoBvUZ0dV/PT4j/dGh9V5lGhB//I2BFiUZk0oQGiJVunC
         ISndtVl1j1l5JSTZ5ruSzO8s5oR04qsNRPOIPfNvrAXsTkfe9j5u+AD0aAo9B0HFWmi7
         nzVeZ00uOGe3DEl0xV0Gc8WrpMTvJPSy0BihmAO5+5D1BfDME6lCHNdXZxJWc9a/IhBV
         +/EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903979; x=1797508779;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ziRZRKVRwqNntLNOKQokvu6Z6Y4+EaAILMh4BUAbSb4=;
        b=tI+HjTEM7YMHZ0Y5PbAYeirXql9X6+IGxKHUkJVAggsHNRtRf/+ItobZZ6sQSn0FnL
         X3P50clSVT7e3e6yZ28/+MDslwGZo3FDHDVPWPUpwA3UEra+yH95zXm9ivWXC645br9X
         htpLtTfZOscI2JD/tTa1xW1AJwnv3c0jB5qOAfnZU4x+YAqCIw6JgFbwkfAjp6ACd79Y
         BC4ZCI+hocNtrdiLcoFzEqsOQqHPacpXQgEvXaZVUT+WdUTRotkHII5z/zA9Am8P0f0U
         NQuPw0kX/gl1tbVsPuuNlNbMqN7GC+sjZieOS5rTysElBLbJAImz7o0VBa4nA0eJewVZ
         NX4A==
X-Forwarded-Encrypted: i=1; AL+hErEfX4/7dlarN23paImGDSFmnxPQUv5PCOmD6kn32Qm3jWNy7QlkALiZSVfJHaLmLK1QFZodI243SgU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHu5nldqqpX9P9AbdMt/FByifg670ZPBE7E4HcKgPWLKF23fSGi
	SCChuTD/zVAvfGgMJWBCvHQuK2xgp1NNT6BZowZMm2wHS4/iJJy04ggnBwnyPoWEl8o/xjQO37Q
	imJKrWYUAdLf24LzI+kPa63NQQiaeaKLDuHs/5qIffg==
X-Gm-Gg: AZFdTZeiJ6qiPB2Uobnna94Udv/OVEMEEZQec4EwUEm0gt95+bn/jFTicX1J3UV8P5B
	i7Rnk690QRSBa6rQ8nXLApWRiL0xAD/KKaN8yAgnVvsp8cduscfT8TZiTYU6McNqcuMVwG2EQ7W
	+2VwmTMt27ZLwjUSzuAJWXzZk2AEF4544pYdp9JkyL0+tcF87l6PF3jBAls3yXWpdxjOSalkJ4t
	NQcssKEr9GDhTyrPNTjyRff9NLEiFk+b4MNwgRLcfmIlDzesk0Td+MtvEHzEMRZt4R9CJEzcQxt
	hvEquLWgr0dM+AB0kt4x3tRaGKNqXfmMt+ibJIkm5uyeoBeYAtDqCenvmowccRXz6uoX3p0m9aS
	iAnNjTwmlrZ6qoYz2GK9nIT5Fya0/+8hdEC3xW5ovYszmob9ge7wFrDbZ6p+xoqMfp+2LtkoKT9
	EqK7mNCZ00/Q==
X-Received: by 2002:a05:6122:e16c:b0:5f0:4596:8a1e with SMTP id
 71dfb90a1353d-5f0532f61e3mr2982556e0c.8.1796903979003; Thu, 10 Dec 2026
 03:59:39 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
 <axqQpqETfz0db_qO@kernel.org> <CAF950WJk0_qx8NOVmMzcGeP9K8Rtnhw03JOg=fJqaa-G4_1Nyw@mail.gmail.com>
 <axqS0Bl-G4h1fyn9@kernel.org> <CAF950WLGzeu0xws=AyGgYJb6VL2TUNmNPCrnnuCjZ04M-AfAjg@mail.gmail.com>
In-Reply-To: <CAF950WLGzeu0xws=AyGgYJb6VL2TUNmNPCrnnuCjZ04M-AfAjg@mail.gmail.com>
From: Avi Kivity <avi@scylladb.com>
Date: Thu, 10 Dec 2026 13:59:28 +0200
X-Gm-Features: Aa3M54rKECSThFLD5zpKh94qNbV7uJqwtYYM9-P1t_X9hLw3dyQgIO-xUOuoPmY
Message-ID: <CAF950W+kz_-OLRD1Q9UcJsK0LvPo5BAwDU-FO6zg8xjY0KBddw@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] kho: allow disabling at runtime
To: Mike Rapoport <rppt@kernel.org>
Cc: linux-mm@kvack.org, kexec@lists.infradead.org, 
	Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 1:56=E2=80=AFPM Avi Kivity <avi@scylladb.com> wrote=
:
>
> On Thu, Dec 10, 2026 at 1:54=E2=80=AFPM Mike Rapoport <rppt@kernel.org> w=
rote:
> >
> > On Thu, Dec 10, 2026 at 01:49:51PM +0200, Avi Kivity wrote:
> > > On Thu, Dec 10, 2026 at 1:44=E2=80=AFPM Mike Rapoport <rppt@kernel.or=
g> wrote:
> > > >
> > > > Hi Avi,
> > > >
> > > > On Thu, Dec 10, 2026 at 12:33:56PM +0200, Avi Kivity wrote:
> > > > > KHO requires a bunch of memory to be migrateable. This conflicts =
with
> > > > > applications that preallocate and mlock the majority of system me=
mory;
> > > > > they may start, but any reserve they leave for the kernel will be
> > > > > shared with this reserved movable memory, and OOM will not be far=
 away.
> > > > >
> > > > > Since distributions are moving to default KHO to enabled, add a w=
ay
> > > > > to back off without resorting to a lengthy system restart.
> > > >
> > > > They really shouldn't.
> > > > Which distros do that?
> > >
> > > Ubuntu 26.04.
> >
> > It feels more like a launchpad bug to file.
> >
>
> Here I can get my patches rejected as too ugly. That's a much better
> experience than launchpad where I just get ignored.

And what will I write in my bug report? I don't know the reasons you
think distributions should disable KHO.
