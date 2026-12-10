Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864809;
	b=iDx+jpYBfHdCU+WivqyZRd4IsaoUHU3OVG+Fgybf+fVZ2JZWarFXwAodD7uEZQN1jcLl
	 XZuMDQTyGITbN44JTxtrLP9rKU2ZJvnH5KWM3VnLnSBqqct9SKp5oE14ZiMa90slbaJI5
	 Jtoa6JhbJtoI6CBLrKbjyBZeL5X9O0wqR7tlmM1tuUSYmU9SIEn9oQKruO8aNGJjDDv+h
	 56Ek8DBsRgqPjhg9VgQzgl4TdDjBSLbUCwjHmPNNXgH4FUk04OwQS7A2W3oisgH/w8kcF
	 a9mFM8vY3uLB4Avu8cSym8PJuuvfLgZQtPZiHo8FkwXH1CINKQJXnZV/iGYVZXD4g/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=5WC3qmtWrMBS1m3YSi9IUmEHY1VmaVh1zvVHECa1quk=;
	b=TmGcPY+ormkW75MWbjtlvpLccPnD77bmhG62a/qTppFG8gWKGK1v0IJu1Ja48b/oznTq
	 QkdKZ/T62lHspXE0uhSAjZTYj+uKpu4nOranCsYqQ8oBiwIGs0SoOOLG4VbLmRuZBjb9a
	 qWhr9y1+Ift0ae/AifXpJYBqAPLnwQIzkpCbzIAYwsEgfIZcljMPXnUJUyUOgCX4acEmT
	 u5aarcwFGAlnJ4NjAcfM606fqM9m4RZKtcCE4Prt0HnULSG8ojMpsqIm/0Nm9AE6g62LI
	 khauFrR0NotJZzmf+QQboy8evTnjENcZKTKpncpYBKRirohpJeahVhXd6zeZ+0Uf1JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hf0tY6OY;
	arc=none smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D35C4606A32E
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 01:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D35C4606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hf0tY6OY
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67dabd38cdfso1631519d50.2
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 17:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796864808; x=1797469608; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5WC3qmtWrMBS1m3YSi9IUmEHY1VmaVh1zvVHECa1quk=;
        b=hf0tY6OY7P9od2Qi0C1L0DPtT0SQOcccBCNawD2CUhwqpON6W/uXJWy+qrLu3AdSsx
         F2WubRSiu66liaqNNI+dccFMNl6NlqpEdLyKw/8LF7lEKST4z0KFcsUhR4U8vEeQFstq
         Hs0njz29EhkgMcLpGPvE15TxxcW5rqW62wcu8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864808; x=1797469608;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5WC3qmtWrMBS1m3YSi9IUmEHY1VmaVh1zvVHECa1quk=;
        b=t973qdCLH2v8tUUBXGO8Z+EXMr8HIzQw+2HqbgxxQpMEKhCMAyre+Uh86frUjYZgES
         tTBYil1qjmEjxfZD9VsDf6FcWSWuJn/eXBF02ZUh1hydPgx4uS9D1HsLJL7ZokWLFCSO
         NuyxpPJSNkhzKXWoj8VqoD5muWYU3WVAkultCQU4kw9aLuye8jzGmZN/Ji3lZiWrsDfO
         3vY0ApmHl/z+P/2pjzL/H4QTZpM+IfcnF4yApx8ZMQ/gflhzo7xT9eKLpUhaX+/sVntG
         TZe5P9iGtIaXJYfHmOWwWzqxRPr81vCwja0wg07wUZf6hBYhauvObQPpB6lNjm883SzN
         uSfQ==
X-Forwarded-Encrypted: i=1; AL+hErG+OFT5Iz7QACXosQZvzMjUaz8IUm/XVZSfOs1hb3+R4ZyFMs2BOFqjngbIxATp5lsU8yknXPv8PdU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+265SyiseQet2s9lRpEFdzZSuRvM8uQZ/VXm33PaV+ilpULJU
	dDxXKYRD0k/R4pf88HGj0ZsoXPtJkb7UutXROYMIZmZkTLpXhNxg/GAJyoXBM0alNmE=
X-Gm-Gg: AZFdTZfOFhqiTNj4pAbeH8m7XtfI0atUthYdPt9CiAi599Zby3eso5NjW6w0aKfj+fu
	6nK8vEabtazj7MyS6XsK0yXR+zW9hGO0gboW4JsRxqxx4bM5D2AuzN8dcWeLsZso242E0wz7N/r
	SwvyF+tSunGArqmu5i3/XGJjw90PgzmuTyLQMkAcVhO+ba2J9VwHjVWJpZuK61C34qJIn/2OdEH
	GLgXozt2RUCzxMS3f2Cc8l/2KSkxIQ++6+iKpYy/WW66ABEdQvmIpj57UmPmVesVo/JMZ5BtjAF
	53k36zMlvaRNETSvRAJB7yi7rmKRc0CXRmJQi8JbFVtGt6ysGWBK4NQlD8UOPVz8I98+zmTtl8H
	/vo/ol429YAJ5AHOCicUaS1t5D0BSs14xSXFRJlZ35+CI5EOkvwHz/vxg3ES/+kbfDsZTy8TKLF
	LZVfm4kos49YR0KrdvfjHd64yhe9WJ6nIYkthtyi6soAkhjMJavFx+dwu0VOaSFP1w06rlmip8h
	KE4HTRbQJmcDaWyMFh+cfY2XEFewleYGVt4JSJM9FNL453ogorpWmnjhECpyaeNfrylqnjMvJlM
	Pe8WW5lWb4RweHALTx3dtWrvo4spEm6feYAy0CTCnF8UYDoWuP3fTMsnC3Me0yV/uO2I8/poW+T
	yzOGbns1bmJWPtZXQSofnKbSIivete+nltRrnCBMjZanFozfrUtpZNFQCJDZNN5rTaK1AO4rvRQ
	oTcgnJlcpATlYrM39h038NE3HVRw5Sfxeu8nB/5RkMofY5+c4OZ2VkoZz/Swvtc+8zxsnv6e52G
	gWhqclcD1EuPBCcKACM2GO+IFsOKbK5EJOlZUNg
X-Received: by 2002:a05:690e:408b:b0:67d:d7ec:57f with SMTP id 956f58d0204a3-6802d926e7emr2251137d50.6.1796864807646;
        Wed, 09 Dec 2026 17:06:47 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736674a9dsm17392557b3.17.2026.12.09.17.06.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:06:46 -0800 (PST)
Date: Wed, 09 Dec 2026 20:06:45 -0500
From: Chris Down <chris@chrisdown.name>
To: Borislav Petkov <bp@alien8.de>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
 Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>,
 Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Andy Lutomirski <luto@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>,
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Vincenzo Frascino <vincenzo.frascino@arm.com>,
 Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
 "Serge E. Hallyn" <serge@hallyn.com>, Jonathan Corbet <corbet@lwn.net>,
 Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
 linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, x86@kernel.org,
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org, kernel-team@meta.com, sashiko-bot@kernel.org,
 Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
In-Reply-To: <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
Message-ID: <axn7JSK4riZF-vUz@chrisdown.name>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Boris,

Borislav Petkov writes:
>Please stop spamming!

Fair enough, sorry about that. v4 only changed one line in patch 1 after
Oleg's review, and I should have held it back until v3 had been out for
a week instead of resending two days later.

I'll leave v4 alone now and won't send anything else for this series
until it has had at least a week of review.

Thanks,
Chris
