Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782787;
	b=o9souxnDuJEjiP6Sq9UeOf3HxoWA55Z9nOCX+J5HNRRDHgmR8PXA0l9165Q1Fulgn/cZ
	 30kLNW3PUsiE/TByC0cSdspt6MLmt+auiExHR0rI/qbxg/D/+QkKsCd9y4SkeruZx7Q08
	 i2764tYa2D3D6fmSUFeYhT8uqZeUhL5iNgwVM0sVZSr6H47STTy0ik0f4dVJHso5l89Pz
	 cXVdLODpaeJKf/xHUMNMDij8WhneBh0Us9ZWAm3fjkEgaZUHHJkFQT+lhFZVz18Bd5ryS
	 pF27PEMXanBxz9BoUaAjcVzcrXFf4TY6O71sdUzK2taXFDd/IUSBeVxLy5V0y9Td5fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=QNy83loTxzcXqoJwe1JBL1vxyRD35q9Tj+N/sN0+Ti0=;
	b=yibc/0qRQXU+8gQqDeUf8Dy1pJ9kuj0y8Poany2y0GvUsZ+UeW3ieLKuHeOI3pBgOV2h
	 DR+trL84WNKTxsGcXZxciMfUCQ3B1A4q5p3fQwLptnfIpUoAeyn1aWNrt7pPlS661Ud8Y
	 ZA54kFGkAzIxvqV348aD3gQz/T+wygF43m4nbuinM86Wxb8arKZ3J9RXIfJDpT6XbVn2J
	 jp4Zr2V3Jsq4UxShpen5pwvQwcDglTXRSt78bLelYZTQPiVT97XK0R2QuCoIXfa6c1cjV
	 ZKKVbIRKiR6xpyljpUYq02s+svCSjXebgXsdH+G61SiFiZRJYL89sbc3j7VNcZw15zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RFrL0ESe;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A25CC606A33B
	for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 16:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A25CC606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RFrL0ESe
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efce145bdbso147552f8f.0
        for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 08:06:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782785; x=1798387585; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QNy83loTxzcXqoJwe1JBL1vxyRD35q9Tj+N/sN0+Ti0=;
        b=RFrL0ESeHP7sMYupKvtOc3y0ICr97F40iVHvM48pPFfqjkM2BDdcPyUjftW5Gd5oh3
         N+1Qo52qn/iGxd/oU9xQRvIi+uvwTOaSv6iUJcPH2wi61Hf01S95hM+q1GS1k/h5gqnk
         77MQ8SUOsgIvOIp+KtlHsDfS62o5j+5bzVMQo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782785; x=1798387585;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QNy83loTxzcXqoJwe1JBL1vxyRD35q9Tj+N/sN0+Ti0=;
        b=ryDKfg3fXSOpyyvoAePNxfBuL+6gyUmp//q2liFrqlrDjVbrtxnn3p/oJNtyS4EW91
         /BLmldVhpD2Hq74IcBFoqz2n87DUvmDiuvs5PTeo8I4kpCsm78yjgsFwpoygbJy/vNAi
         9J1aRtcJIw+jj4T7GqqmOw+lmSpqrFlwU3xVIhCNTsn4V9wm/XR8z9Nh1EO3S/ksDDT3
         0C9c3noBJcvgmrEb1FUcHFAAj+35gVsliABW8v+WRgPtCqdGhJj42mUXhlto17oHQ8fB
         ndm1Rkj02RKeajDwBc5rBIp6WE5eZLnG1diCTSHbqaEXiZd77FU8//Dk2AS45ENRZhHS
         aZyw==
X-Forwarded-Encrypted: i=1; AL+hErFQN6fhm1wxrFfZ9Eo5ZDZSxOCvzT0yA6T7vgu4rpYKhiWpMFPIfyzBT4q5gAh9N5yO/CbsqlWYs/E=@vger.kernel.org
X-Gm-Message-State: AB4q+uETIq+RJf2ULjc6NmeQXKUQ7EAjbNVZM18mJ8qWlWxNEd1kElBV
	3aiMGxHlcC1D2ORczhnZOd26DbqcNMO3oDX5wMPejauz3BW8F2SltFVxSTW9Tp67ZP4=
X-Gm-Gg: AZFdTZf1F0BZTFX//oey5xIXM0UnSlt2s8LtADwI/URZjENcVykMFbYrPseZ8MeBlXe
	DfZ5kVRF/AoWjEzueGaUfJmCND7ejfTcMU/PS+8ssJ2sPq1eyjFAke53QD65tl6wy0Uhme722kK
	vIgUp1S8VTBcpHksouXCKQQ8nQcvk8djR4lqEkv9CPmkHjMoU2/aSLaZjRQEBIWfd8uVlkAcgcr
	jR57M9jTIlFCJdfyteF9VBYuiNT5P8wIa0nngT4E/LU1Xg3flgYCC5mXlLMShF/mqtLdVWi5x04
	ZRSNvcThhm41EDMQoy4RJogcXqHKWDGi6CSpTTyKBD+l1nOwOARN7UO9kMm//VoZffEpJtonwz9
	dwaS14ihgSpfYfJa4HfzI45HlRGC2DCiAEkAmcM4vzQZDW8EUDwdflWB3OA80hPHh5BUpaBkgui
	zEQninB1m275WxZvSJp+3nURSI1vtvbH7sc8XBiqfqRG/3C9STrlvVxpEo0dQ4ev+WWCXAxc6YB
	iM3q6HygclyVG7wYMRmOeHpsoXYJokYcyX6ody/KSFlRTVPx0FdtbZox985U3pLlR14EG23x6DC
	HR74K3KSWkeMgmw437tvx9k5tiTTDiU2TotBNoWwwK96Rsy0xJhLpQGyhMPSb+MSFKlJck4UbxQ
	YqNGAWTFw3lDtjGynhb4KdA0RICPFyfFE1YMxYbe71HWbBxG4OPsMktgFanigIm1UECAaahd7ii
	Uzrcz97QvhALdexZS645i8sw1xop2gG7Teru+q6ZuMn0TVDjfoy3UNH519LWRKrJdWMSK3M8GYU
	CgjOvpxbil4gakE08648coRGeO2tZVmUTfzT0wP20Y=
X-Received: by 2002:a05:600c:1f8d:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bdb2545b0amr80963235e9.8.1797782785006;
        Sun, 20 Dec 2026 08:06:25 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40bdsm86353205e9.2.2026.12.20.08.06.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:23 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:21 -0800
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
Subject: Re: [PATCH v4 2/4] mm/mseal: seal system mappings in
 __install_special_mapping()
Message-ID: <ayf8_bweOgjTTgUG@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <3bcd461cc1ad7cf882aa639e601fa1aae878b154.1796862702.git.chris@chrisdown.name>
 <axrVWOMUjMfyyoLi@gremlin>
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
In-Reply-To: <axrVWOMUjMfyyoLi@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Lorenzo Stoakes (ARM) writes:
>Maybe worth saying instead that VM_SEALED_SYSMAP uses the legacy flags API
>and this patch avoid sthat?

That's much better, thanks.

>For x86 though,your series changes things, it removes the
>!CONFIG_CHECKPOINT_RESTORE conditional, which then makes this reachable
>dynamically via map_vdso_once(), and then you do have a problem.
>
>So you need to figure something out for this or reinstate the
>!CHECKPOINT_RESTORE requirement.

Good catch, thank you!

I'll put the dependency back in v5, so that those unwinds can still only
run when exec is failing anyway.

For the help text, I'll go back to the current wording about system
mappings and take out the part about passing the flag.
