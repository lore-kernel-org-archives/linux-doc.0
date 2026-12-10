Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796903784;
	b=pzwcRL/SQlIyZeKQja/wuhmmWd9vXW7Nmz6N33pTZMW431qnkhiCHskk+yUlEX06Cmm5
	 YkIXyC36coAqtaBO8UJ+4QZtyg845jlDKB64+rYfC68iUDY7uzQJMc0WmJn+YNAGOJ/KD
	 INYznSC+/VHMKhnEF0odIoMcsT7YyVFuSoifjF1AnkEWLDTJK7H4BZJyCQzdDhGvhMsDo
	 gAdJgFv44ZRFSaJ+6KvUiar301fYTiIDsI4BwG74CEdp9hm+UXUXndN5q7xlem1kx+C1i
	 xPepK6Ppvk06zajRQBzP/TCUMrOebQNurglmMT9cthgWLwObV/CKR1OBrhMYqa6uFkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1efokuGDK+hEVs5tpGo1/OldmB215Bk5czWm+rbQ6u0=;
	b=crj0c3VV22PQPkr+GvGQGLfGxNHxDKIElzkFO96orGboKe/EaqJhDKU9E/fcdAkSwWU3
	 NPchstJo44fa26GT0IR34nKvLwoXkw+CIng5tmFB0Qwfu2z/A6RWM0HhqVwnZpHlS+Il6
	 hD50LOxJ1RTyXS6EAcPulZLQoSE400Jx1kAPWlUqXJbhy1+8z1sD1StiicCflyjr7zjSz
	 yApF8Xylzvv0iOgdzXxOiq0JmAqgD8WBImD3GzvhgJJeqc7bcHVqW1NawbLcbNhjngzT6
	 XMNJ5nhWKVwSw1YmoZmG9UDv2uzWwvdoMjpie2F06BcyDM8+P9XcXOBfgZhdTiZ0mRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=nJ6y4fn1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.51
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81958606A323
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 11:56:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81958606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=nJ6y4fn1
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-7cc53938a8fso383805137.2
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 03:56:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796903783; cv=none;
        d=google.com; s=arc-20260327;
        b=Y63y3JRft7dAKq6VqVqebrn55R2gAPdDW5SrzFaP2jBtt7SdOqGA6UAIZddafk4sv9
         BVP6NZIO9iCSkvTOYcnEhUSZq327x3PZNBJANyKLTM3NWNODzUc0o7qIVgNxHLcRwPdF
         7FQDYoJ7bZfy9JZhNz8y+oQOh295zk1BpL+HXOLBw7tfXl/ijuXt5YIxRJOsFJrocoIU
         nMGFZFQjLIfE/W4Q36c7D0/o+qFHc4hlLNplWIYumE4/rptjSyeko4fz/D0ugye3CoXs
         SMhW7Rg8XKtA7rp2oL2y6jZfSvwCCkz2CRLgtn2FsxU3qxwwDn/kJFekvi2X4xpzW+UY
         yJTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1efokuGDK+hEVs5tpGo1/OldmB215Bk5czWm+rbQ6u0=;
        fh=93LUEaVOfo89TEjMrebKu1N/6dewPmkrhOz1ov3zW60=;
        b=c3x2z4cc7hW2HsSZe/Y+YQmLvZY1DspFvSCGrKH4REe9Xs7nffH3F2UA5cs4xM0fo7
         hTp7Fc4AYaNxpBMUznDZAbYYfsa5APd/xbawJcRxbyhFOSbGQ8cz+HvaFw6qCMXkOenG
         NfE7z03BW4CcLPpEsQYYn/JMuGUgJ2P0yJ4TiNQZ4VgQbR9vQsSpSO6SGkN3ApFc0p5a
         LCDcMXMKnUQ28iCT1pLbjqkXPCRq8GxVxss2Q5xZlm9v2IrGPiHGVt4xxZm+PCao0Z3X
         PHf8XAZYuQOPILNhM+uc+y866GkU8uH3JQFxFLeREF02QzzDqKZ3v8U4k4RN7tlzUMbL
         wl1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=scylladb.com; s=google; t=1796903783; x=1797508583; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1efokuGDK+hEVs5tpGo1/OldmB215Bk5czWm+rbQ6u0=;
        b=nJ6y4fn1T/jWmMzuT95j4JKOaecze1VFAqxCt8P1uvtuDATVU2atpG7E/RWkll33wF
         CD1U2n9/nCNW0tKv4vWeGgd5pzYpU0SESW3f7ml0M24g6mABk2Sr8IR7brRfoofy9eoO
         rNWxJDjTaSP2I4lTheO/ENId1osZvnIfI+bnwkS0gZX4oR041oDZzatVugJu48i1wqhn
         p8edbCmJ+75I/EBYBWXJZDqFMaki7G+5jZulvQeN7fdUxa7GKV3Ksvxs6rWmaVRsFuw7
         Bw+GkrucVgz4q+wAYFtYPEK52jAp+s3WjLRjxl5tge9DiulA0qyAsRL014NdC7ShHcEn
         mmrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903783; x=1797508583;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1efokuGDK+hEVs5tpGo1/OldmB215Bk5czWm+rbQ6u0=;
        b=SdjHwMXEKurB4DiNXjSXjMAU9dVhQEKuVVo8YCKRgNG0Yfx08yXZbKu9n71TDp3teW
         Xc8pK9rY4R+ZkSK/mYbO1qCoTzbGPg+ycZy47wMbaTsO2weAI+uai6uJriP/AkAshEDr
         TiwtLqCHZtcQJhMrDWS3dEg753WXEk4Y2TxuR1rhNxVYxlVx2I3/8O8IoZuHutuGE7yU
         zLQZ1+ivTgyHtm2gjNcMB2BORjwWhjuvyLeatwf+nByfDYvsITbVksPAU7qXCAzQVswQ
         UmN1wIrF8WQXjKWWOSt8971r8v6k/im5sqOx3xen9CupU5aT/CS8R085Ru6aRINQVMxu
         uEyg==
X-Forwarded-Encrypted: i=1; AL+hErE8O8Zej/zqEFONqemzZ6OaK6Ol6BwIXvG62OBIf6QkuJwKiRT+9Nk+uMOOpT267Uo8b0iIx2E64zg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDbanYeUMMmPhjiZjlsTjoWslHlYH9av9nYfrBEAK1Ep9yQRTD
	VRlIjzCzY6OqltnL/EJjSqS78ylA2h6G/3rCm5wZUVKcIyodvAyueIREGJo0LLLds5gjZY2QiXB
	jeB6W4bh0ELWFzruOUepgaQ2TMejGn6sA+MH+33ieVw==
X-Gm-Gg: AZFdTZe4UNrc/mFeqW+iN2I4k38Y4EoL1SfKTBlECz37EqFpmXktFIbNbVQpmBbPf9D
	janW5SwlWfDgeN49uvHofI3kVI67bWqA3iPajq3s3D2bLstNywdiVeAR3vKxeVaPu74KOHLtXSi
	vkSfMGF8KDAlKHepm3xlz6yS7ujJa17fv+VA+MjfCeYa0l5X87yYc2neg3BddW3Rp5jfj2ZfDdK
	TEy7ZXw7RIZ+gyNA8/5KBDzsTtSOm5T6cfa8Ic6qa3safMyTLdzXkg5JqxXijSP6yg2gEkCK2tv
	QGl5USP+tQWPa636g3HalwjwwAM4VLNLtrULunHS1HZ/JgpXEE/UCzrJA5QjUF3DFN+vjh4EY7q
	3g3V6NFv3+02P6mIHrYwgVMgkmbA2BdP7mu00/FqCN7vXVpd6KwtfljnqwFkT66Nru2nMLDuUF5
	Dj5sIK4Y5stQ==
X-Received: by 2002:a05:6102:a51:b0:7db:1584:498d with SMTP id
 ada2fe7eead31-7db48fc48f9mr3557176137.30.1796903783379; Thu, 10 Dec 2026
 03:56:23 -0800 (PST)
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
 <axqS0Bl-G4h1fyn9@kernel.org>
In-Reply-To: <axqS0Bl-G4h1fyn9@kernel.org>
From: Avi Kivity <avi@scylladb.com>
Date: Thu, 10 Dec 2026 13:56:11 +0200
X-Gm-Features: Aa3M54r3XCjDNGaDbg4lc1NNrn8x_OlMvjPzR5DFdqS8a3PWYCgBpC2iKvQNBz8
Message-ID: <CAF950WLGzeu0xws=AyGgYJb6VL2TUNmNPCrnnuCjZ04M-AfAjg@mail.gmail.com>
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

On Thu, Dec 10, 2026 at 1:54=E2=80=AFPM Mike Rapoport <rppt@kernel.org> wro=
te:
>
> On Thu, Dec 10, 2026 at 01:49:51PM +0200, Avi Kivity wrote:
> > On Thu, Dec 10, 2026 at 1:44=E2=80=AFPM Mike Rapoport <rppt@kernel.org>=
 wrote:
> > >
> > > Hi Avi,
> > >
> > > On Thu, Dec 10, 2026 at 12:33:56PM +0200, Avi Kivity wrote:
> > > > KHO requires a bunch of memory to be migrateable. This conflicts wi=
th
> > > > applications that preallocate and mlock the majority of system memo=
ry;
> > > > they may start, but any reserve they leave for the kernel will be
> > > > shared with this reserved movable memory, and OOM will not be far a=
way.
> > > >
> > > > Since distributions are moving to default KHO to enabled, add a way
> > > > to back off without resorting to a lengthy system restart.
> > >
> > > They really shouldn't.
> > > Which distros do that?
> >
> > Ubuntu 26.04.
>
> It feels more like a launchpad bug to file.
>

Here I can get my patches rejected as too ugly. That's a much better
experience than launchpad where I just get ignored.
