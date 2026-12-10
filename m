Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796903404;
	b=ADN2+mFIFHDnM4CDbLJNCmnQT5ipYVRCYYr13/DjMNM3hNiBb5hFKGY8Uf7FvTjvPxk+
	 QLIi3N1/trA30ftgsxSpDaQWVm+PS6FMJxQ5OMUCPP3MGV3fp1htZs0Le/AHv2rG9SO88
	 n/2htGiYG+1WWbRooitaAo2O5j8BDmS8IZOq6JgHzmdlbZ911vk1f9pnu4h0flfkghOaC
	 L6dKRzVp6w5SAjCkISa9PXMSqAphq+96i+oCoFk/IKdJXMDTegM7Sp2I6nm6rs6VYFA8g
	 zLaZPLIZG4hGlYj0S2sgOX8gedCQGBp2p2gALv/JfsvaB9j8Uv74dnUmXKf6lC/iIxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=v+UL2VklzEdHIgLUQwOV/jOYsTM/QsS1rlBshp9qPqE=;
	b=nzO/A8UiUHGZe2uwIOxAaqBGnCoZAk4mXRek8VpQIwRyk8PBBPUfoZ+tEJoB1h/+RfMW
	 onEAKt3XcatmFS2QkaOQx8pvl3uw93NLx5C7oYrYSyhK8+uPYDf77P7QLAW7+mjSSLHaa
	 4eVbshG64KydxaV61FbCQYIziJUWx1RH+80gatKJETABHSXY0X5xea6rS2aL/jsGRJSf8
	 TSXtFyzrHGg5uY3DW7OlNsUD/fK8T/lPR2OOKaO0Vox56cSPtR0YNxybWHvptGU+Lq6il
	 M6SNGz5fUG97BhTgere+1GI9lJlel+ZT7zjWnxCExNWu7KWhTwEtshS1lsZVI6tYDlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b="UHpIU/HP";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB92C606A31D
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 11:50:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB92C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=UHpIU/HP
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-99075306daaso322989241.3
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 03:50:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796903403; cv=none;
        d=google.com; s=arc-20260327;
        b=pwLMT0WYkJs/ygSDVb7pQ6+6Kzbqm4zCHuZFUTf2QV4sPKM3hry5KiXW6oysI/t9Pz
         uB2JC8dp96qPHm4mTOXjwHnA35DnGb8jrK5ZkGoV1lDPfCamjFrjmCyb3lN7AYzFnXDs
         /6lZefkEAC/StrgqHJSvm4NH3gUxJ/NJ/la+87wJLj4CtRDW0Zdmh7NZv4kn551irzr2
         1OEhNRC6j1Jwdb9tM4r8iRZMngz+Wuq+Q9uSzyIbFpCU6mU/FczF0OVArT+4uH8gdT9D
         L0mfVyUm+q1nAt17dwLAjhT1yjmxg4x248VdfyzqYSyxR8ygxRicsm3Hazky60wR9KQz
         FdAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v+UL2VklzEdHIgLUQwOV/jOYsTM/QsS1rlBshp9qPqE=;
        fh=EySiXbD1JovuNr4J8RuPQVRTBi3GvwR4kX0IQHUrZeU=;
        b=Fr6QJLZhgT1MTX0f1xxBaA9lJyz2QO5FkyvIpGgUYC2Fy2bBBqj8A4wb3pUVCqtoxb
         WvvWDx5FwO+6WEXdU6l/D1aLBlFvbiIV8solca4az59BmD44GAIFXF67ZbxbUJl18Jwm
         wIZWROLtT13ojHC6zaq7mhZ61HWq14ZEqwFU058F1H882AcCK3wTeeOBtQ9SYKP7pFYU
         1qyS7p4fGe6/GAM7XgqHiw6jrndlJI0O1/nQ4M4V1hSmvrerrePKApmCd9RSXHJJkDcW
         ix1UOokPQWK9aRgCBKjSPc8Dv2BXTvjWrifuSYY9ZtmrsUHyZG07jL7k5+IcSSfyGaLJ
         Q4Ng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=scylladb.com; s=google; t=1796903403; x=1797508203; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v+UL2VklzEdHIgLUQwOV/jOYsTM/QsS1rlBshp9qPqE=;
        b=UHpIU/HPElO3DB1COrX4Aoj84UGW3umLNaByDadB5ROl99BZqy8ZqLs4Byy0UxF4Ot
         rAahvzO0GvqohHpKnY//M288HhEGhD21ISIIAKNK6BugMmCQGB4lDs19sb0xGyfT7G48
         cwSkuGEueGtWvfGV3ZV8JOA3v32SXohC1VdWofF+G/5tUHTa+HXIwdNlhEKoV7dvOEpC
         JNpI8xIINzfwPFxVBTn52xKbVrd21YfrsyJzvX0Dt9YNeuw9IpQXDVlCEsFWunKs48GR
         S8SZxiI3dy1yLpsUdF7y1LIs4YmMAzXm9hKxE7NtrGcK4JoAiQc5vIefDqQsRzRfz5Mx
         8BkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903403; x=1797508203;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v+UL2VklzEdHIgLUQwOV/jOYsTM/QsS1rlBshp9qPqE=;
        b=nvEyrZKzZ4rn49OoWwHRcfbFk5wNgEVFnBAZcJ0HDOIxWnEWD0mJkaCmk1Nnbu9qe5
         c9WZvEE1PVydTh8kAp19BbMXhpLwJcbqkUD4Hl4Sw7TF1jPTj6bH8sutUxBkLS0Tl+U2
         jgZ2LY0ittd4ltimkorfNW7qWNMZRPQ5UHJSTHhNqG/vQdbK3Q7i1SmOK8KJqvm1hyFj
         udK+AJV5urQHqE343Q+5KALvjJW1FI9J3itdvyCRVuvx1tLYza/EDnyHshbywo2IPBfL
         iBmDDvArusg5/Lfm1s/Al7pmhx3ZOpIDAPJcIUQFsuTPb74n5qtdlk8dhJuYYfDw+frA
         /2gg==
X-Forwarded-Encrypted: i=1; AL+hErFQP4NWIQepZqEJe/SxH7pq7NzRy76VdmaDpITMi5k7YI1Tb1PwrCjIUN9Srq7+tYDnU0AG+bkcS2A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEcCc+7rywrGJLvko9ddTZ8CIgRatfbBfWDDAGV5dHnVmgsz6/
	cN+0/lg0rO3yJi+QZVZT1MYwpKfvU88oKQuOir9+rC4sorz2XH/S5GFeUQMEbSSNZeewYEEvhKN
	Lvix02qOQE85w9jgEpY41S2DGSzhxj+J310BHQTsKsg==
X-Gm-Gg: AZFdTZe95ggemtNYYXac+tSUswEBbJ544jS0FjD0OWQkGcnPlMBXv0KSMXQGHuYKvp3
	exLZl5rql3mxu0TAB2PeTys3VfbY4Vtn5ODYLsEg0J8jLsvuL2+Preb57p+GZvg7Hj6rxEatVL3
	sCdZWSXKoqXVHujCChFCEeQ4N30tiEnUwrP/qUIB41dEomg4wsFyGjQW22E0xP808Xyfy/cXGjB
	K0TG4g3IocrrMqFa9isWzBy7KDHgo+M+sldjqvLts3Je0wddStkE55DZJ9EV6HME6bFwocHScM0
	9QyO8H8GaEEEdMfYZqwqQJMGXLBfJ2SeEJd1fsgflCqnRQ19iemwrxzWROgnT9L+sPjc0ZRjyZC
	Nt0A6YqqYsh1vc/GZKfk8vkP+h+IZIZ/VX9AN0FBa0ScV76GFO3sJwNhsxM6VTptb4c5XTEMTZi
	A/x78Shjw3Zw==
X-Received: by 2002:a05:6102:32d2:b0:7db:2cf2:cf07 with SMTP id
 ada2fe7eead31-7db4902c82amr3247063137.37.1796903402488; Thu, 10 Dec 2026
 03:50:02 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com> <axqQpqETfz0db_qO@kernel.org>
In-Reply-To: <axqQpqETfz0db_qO@kernel.org>
From: Avi Kivity <avi@scylladb.com>
Date: Thu, 10 Dec 2026 13:49:51 +0200
X-Gm-Features: Aa3M54p3KWAdgkR2CjxDFp9rvkQ5NKV9iewijG3h6_mZkTNe9TB3fgXvq2_VbnI
Message-ID: <CAF950WJk0_qx8NOVmMzcGeP9K8Rtnhw03JOg=fJqaa-G4_1Nyw@mail.gmail.com>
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

On Thu, Dec 10, 2026 at 1:44=E2=80=AFPM Mike Rapoport <rppt@kernel.org> wro=
te:
>
> Hi Avi,
>
> On Thu, Dec 10, 2026 at 12:33:56PM +0200, Avi Kivity wrote:
> > KHO requires a bunch of memory to be migrateable. This conflicts with
> > applications that preallocate and mlock the majority of system memory;
> > they may start, but any reserve they leave for the kernel will be
> > shared with this reserved movable memory, and OOM will not be far away.
> >
> > Since distributions are moving to default KHO to enabled, add a way
> > to back off without resorting to a lengthy system restart.
>
> They really shouldn't.
> Which distros do that?

Ubuntu 26.04.

>
> > Best regards,
> > --
> > Avi Kivity <avi@scylladb.com>
>
> --
> Sincerely yours,
> Mike.
