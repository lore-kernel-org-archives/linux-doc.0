Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782777;
	b=A86oixebWAgXti1wjusrpldIH9k2g6wXyVEIVERSvHgjeCNKT/dWrhMa+P0CYcZg+l91
	 poGSAv56V1b/NdbYWFig6vafQbY+LYT0NcwJerIGLjB7pPawLUiF6FVYYScz2wWrPGqeC
	 T3IE5UrgRTSjYto/F912okokAJkQ2bGBNY2V+6UuBu81I+ETC3dW25jfjmDfMmvCltvrX
	 MfhAhxPZtA18ryeEmBNG3ZxlLqlRGCpS96DTqn2djFewn4l2DO6Oe7Rjg4GCnmd12nBcO
	 YO214lKa/ZMdfuwnlVsW/PgRM/PQbPB2sf7CkCjID/QUupVHUE3L+fNoCNsIWKTswNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=PYjZMC/foKP+FBeM34ABs9aonOhtqNcc5LR3zr0/sVg=;
	b=a4RRw0HjR7T9nasmak05Uozf1dAoWR+8NotV7nNyneYAzAUrhutmkvA/q9HGMTDIs9Tw
	 IovSUM03gYDQzhrLNb+ofObrzINWkhU+XvBLvwZzDIO/2cJ90Je+EWn4gzZ/Hi3uzLB9N
	 wMROJq1H4+paqta4E2EXepqIwpAR6mWNPGiUPcNjF7/S4yL1GlBM6eQuk+7qEtU5bcyrB
	 aXj+dHGgbZYnzlDIx6AFVNH6FKR/cFMsvYP5Mgsg0Azie3Rpywd/7K0a9flis3q7qS2l+
	 Urj+nKaDApuvMefoDX5fLzLhuQ+0l6a7trK2NABH1BLNNcEINBZTg8quyfQMtZ3Cy9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=GydHCw82;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E98FD606A325
	for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 16:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E98FD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=GydHCw82
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so35464365e9.3
        for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 08:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782775; x=1798387575; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PYjZMC/foKP+FBeM34ABs9aonOhtqNcc5LR3zr0/sVg=;
        b=GydHCw82YDNi73P8CQ5Vg6M1vuqszKCD1iEVNTDPk1F+CJpTJ0XYq7a67qBTMeoHQH
         1e3AKNcG/TI2ucqTAUbOZFAdiiD0xRUzM58lByOJHvwwxq+FKIhTHHzJi7vFqgaRCx11
         rXOBehiayG1IknIMUVR9PZO+qadc9B+8jd7lE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782775; x=1798387575;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PYjZMC/foKP+FBeM34ABs9aonOhtqNcc5LR3zr0/sVg=;
        b=zYO8WR3vOha6ND1sCrQjuWDoYN53Ykgx5Fnn+j4h0dey1D4DafAGujK4LA1NIFF08K
         cwS0B3AoMhTszxnDwnSrfjiQj0lnNusAdrhtZR/6N2CLXk/yXty7d5AGm9oDxv/FGH34
         7/PjwjrXYkyga8eOgTiZfJRO6QENOHQTejsbnX6IL6ruSrWr4slIG5Mn+2waaGG+uI1z
         dWshC17dIvBA/3IkSlOu3GqlecJuA93XnvqqhHrmMPHYbJ7yc2uQkEFD/uExSnixDEJ6
         OQNyqjjEtcU5CU8TRtigdHpbgydEVtViPTqAzfJiQ90ro3VndPQ0p+IrU0z88ks2aiim
         h76g==
X-Forwarded-Encrypted: i=1; AL+hErH5vvAbJXVOK61UaEMsmE2/RK1lJ4pAWwdPY7/GrAWVsIpRXstAmKR09nFNi32Cb0vLLaT73zjuVa4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHchhArGuFiMJmd/18K27euNnaQsVDLsqIaX4khQPNlf3wrKztK
	Ioji8gOyBcF8L+VySOyg41WyXUmYE1EDHJs7KQrlccjzn7e779lwCfxmvx17t0C6toY=
X-Gm-Gg: AZFdTZdbMQx60TD5L2wdzrxL96sbvFuHoJ1qkW7zagHJa6hF7BtSs+hEuOAYtHanLQA
	N8/YprDwPIV5vp5OIZPpSXz7VrxE7J3BUJf9O+dbt5NBJ2Ab5E8abGgpIuc0tmvRurYK8GFvIS6
	keAh1kwkPOfJ4g+SzqPPHcFa/T/y4ECmnXdjwpKB4lAOz9B/Z66Bi2kxUpMzuzBTd7Y1hqWSWor
	PwZ1g5nCEqx/eMPNGaQN2gLxeTK2lL/U2y/Yv3kDBPolgQc0Wdy4z9T3jBT+1oaBMQHqYk1rRfS
	AuoW7UCp7kTurLL0uf1ePtlVA8uJepdzboI06m4G/IEd6eqVdn9v0h21OmOkCkVrvlx4TjAlGD8
	ZLCbZTWYJexGwEo0tt0DyatE2ajLv4K3TMSayZvo1/RuZxS4rZA8EsBsIJao96xUgB2eyRmUMkt
	tWkS8xW+uopseNisvMt3Dq1GZ/70vloP5KUUDXRWMCx6/9H7ejOOYcuPWFdt1VtfsTpddawTJAX
	s5ESRuwBGqf3mghGaskwztDbGjj21zEkGZ1qPvkp8BmuA4eUYUUCaAiHSaRdeV89dRSROcDJmQP
	8lOc7uNLsi/shXSDD5ZPs4Uvvy4T0AYZOphwTG813tMj69eLUc5u8sZPbkGZVG2Q1x4GVP5YJSb
	sfNXtGA8kv7KKHGzF4srfXcTUrV47lHVX1mnEe//rLxMmAG3/FgF/TRxBxEHqEVoBBPY4BdUb2y
	1riphXqK/FRcQeHMgtkkgi61bXAzzoMUKLrkugnrflqvi6MwRRmAXUQnCNuyV/T1htNdf23XtPB
	vGr+N6qj6O/s1sMw32tmyDMmRCxvtpYAzLCLtiNqkRqlVQ7fpPvlp3YH1BeD1KMHQ==
X-Received: by 2002:a05:600c:4e91:b0:4bd:bf11:c3cf with SMTP id 5b1f17b1804b1-4bdbf11cab5mr28171825e9.16.1797782774562;
        Sun, 20 Dec 2026 08:06:14 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056841sm117593885e9.13.2026.12.20.08.06.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:13 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:10 -0800
From: Chris Down <chris@chrisdown.name>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
Message-ID: <ayf88sLKTwsm7NuD@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <axrTVeU4vOf4hM33@gremlin>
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
In-Reply-To: <axrTVeU4vOf4hM33@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Lorenzo,

Thanks for the review!

Lorenzo Stoakes (ARM) writes:
>Andrew? :) I don't see anything on-list about this, so presumably an off-list
>request.

Yes, that one was off-list, sorry for the confusion.

>Can we not just have that change be part of this series?

Sure, I'll put the move back in for v5.

Thanks!

Chris
