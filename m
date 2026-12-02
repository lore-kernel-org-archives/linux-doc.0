Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796176707;
	b=DUf4U6/tft7u8MixiHCkV0UqKBD3a/YbHy3syNAm+mI2/nRIeuob7QTzMU+jSi74ab7j
	 lz7rghQCZTBOCB91okr04xX9oK91KB5rX8n6lQgzSwzl//O3jJilXs7LSJUo6z1gPhwGM
	 U3eGDVK/fx0EKl4cXzeYcPZIZgGlB73AUZ74RsHb2BDzbpv62Y4Yll+gON+CNQPD+DfV0
	 LioLrr84hHj950P3LYjrq1etU/PnqmBCUXQz2pXU2eGFf6ayHKMwZPNJVMgPgB4gZG4uW
	 WLFBs93Lj7WtcU0jZsafH6rkAKCzT38qzPIdHg83CqPUPOc9D5zBIxwFqNCOLhooZKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796176707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=7IVnEMyK2RrdG0ItosV2qrrOlm1GAPk81FljeLUHlhM=;
	b=Rj2lX+MWyB+hdfTZ/hEpaCEBIRCttRW7+r5mqxxUa6dAs1nFvitUrXBJPRqBXoOPwfgh
	 dboITgCfI5N9RHnLWiWFi5+K0Tg7oqCBqWQYSGfXrRcOvuW++YrcoFzNbWEXZu57H0lal
	 M6sN4SbnPjzKxpeoQggBbltVa4CVtKpSL0dQzNbgnlNuxjeMQPq+lsFx3mgrXkVig7XM9
	 IVUZOXx8LE0+Jd/AsPiTiddSSnemnBErpiaxgjzzm7otkZDIcmfyjYhlJ76UkWW4mNZR7
	 DHI0eExEr38HVAxR6u2Py8EuM1BqgXe4KVRd7g2Wfek6E+tYl2PZkf2r9B00XvV5z5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="HJ3/uIiW";
	arc=none smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A962A606A327
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 01:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A962A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=HJ3/uIiW
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67dabd38cdfso12916486d50.2
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 17:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796176706; x=1796781506; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7IVnEMyK2RrdG0ItosV2qrrOlm1GAPk81FljeLUHlhM=;
        b=HJ3/uIiW8Hm3AGWD5Wa8iM6y70SDU0U2nf7AF2XP5fE327AOZHzwvCOWyEjuXgL7qA
         +/9xeQzqfyMPv+3+/etbT/q0swasoQnviNh7+8cwbXi+XQLHzQt5Dt7uWQK+5Oe3WiSg
         QrV5cFDDE2ZxbiZEwwy8hORuZ78//UkVw8WZk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796176706; x=1796781506;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7IVnEMyK2RrdG0ItosV2qrrOlm1GAPk81FljeLUHlhM=;
        b=Edfv0F+nVdy924ItNOB6XamG9Y/gEQzHaZkAYIviBAZ5OLvwWVywMa/kxdJOaaiYlN
         O2IUA3twoEoa2Ixt2QsCfeZqbkH+uoWhLF+m4UD8mLuSInB2UARcumJM7CZx7hkUbSNq
         I+OPRT5c0stpktDIUcCf2voKASuqozyjjWD3+XHpsASTsUlWCdXazlLhUpKNc1ANjx/s
         78BZRTsHSk+gJ4B3skRHn4u5wroIoI2LicpvL7tAcYf2t/4xWJlJYF1YW6cvlp7Iybmt
         NcC79cVMKSdjXBig22qtJj+RnUECSHsRZ4PUaImElRpN7RNir1Zz9duK5yAwEphdMfDi
         4XMw==
X-Forwarded-Encrypted: i=1; AL+hErHiqsylD1Od6cAN5CyByKdUKrbuHe144w1ocBhxMqNFElItSbk6hmGt1REiySal+GqLKRcEJBPZ6y0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Gh/dBuGfFxhtKSP5bvNK+u+k5df1tdiJ+YyqSDuKbHGbNaA90
	t7/sqABzKD7Dyg0loL6vFM9Oulmi2bhQqGLgNWKsHn4FgbsLJjRcjgOaeRDhawgW310=
X-Gm-Gg: AZFdTZehWiG5HjLkJEuqFS0KDMzna4qp9WMeHJC1drAQsmRDB/yDK0mZM2VCax2IGp9
	HXvyZhlnJSEvBPU4SmlZoPhYiwDP1QTf/d/tOsTndEdX0LzF+KUPZcm+nawaBAPcRHIHapaFPNT
	X/OYOT8JL3kD6VFk+V7CW2D4sssa8lZdssYjoyJCJLjP6RiqrQny9q8FkUqtKkPBi/Dg9dv4hr+
	2zmlhhW8JFf6/lisGEyQAJjeNdw3BC8lpTYNwDF/AeTADXFReQn/jpoFwSZ6hlDvQoeDnlWjOyX
	5UFxVWvUUs6zYwZqxWmVBEuZbRHZmSHPIoa87c7Tt5yQc/JlpWh9F6JAGIgtqFPv1lLkesdoyOR
	HPyLHhmsw52pN+xLKBJDeUWr2gx4ZowyXPWXm4k9hW4fpEJDL2o0aNBDINgfoTQXpvVroWINWOk
	eHmSUmUXJjjZXcbZvL9Kl/LiWxdauyHkye5vtq3GJX7ecew60DOMMMnjMIKheP5bGkngGT+Ui1r
	KVAEKOfpR0txt6uIQlC79xxAcISTc1aipqqUcqtWeiOrRTJAFLh9S8mAJOldMUTvp2C01w1UlDm
	6cm9o+8zsESq3jwT0ocUytpY/XFkp5tAlePaD+hXG/nynsj+qFb4n0wU3ewS22FhrD80qgrn+nI
	ulgkc135KCg9iCkl3r1QbbpRnLfrhkjO10uBUlZhp/HmH99rdc21rv9HGF8WOZXSEbyHwN56zb7
	gbBtIdY3yY8VRI1wj6IVxnFgMA9YnwTlOxBAnhJRhadMUiJFIVzDnsU9MZaYOd+Fwp5+kl3ub0Q
	SPrS453Y9DPAX/OTjdkWic=
X-Received: by 2002:a05:690e:408e:b0:67d:b16a:d97f with SMTP id 956f58d0204a3-67df43cf2e9mr19984330d50.16.1796176705692;
        Tue, 01 Dec 2026 17:58:25 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33b8352sm17207683d50.21.2026.12.01.17.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:58:25 -0800 (PST)
Date: Tue, 01 Dec 2026 17:58:23 -0800
From: Chris Down <chris@chrisdown.name>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>,
	Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>,
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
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
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v2 0/8] mseal sysmap: Choose system mapping sealing at
	boot
In-Reply-To: <aw7kfyJGeLQft7Hj@gremlin>
References: <cover.1793718940.git.chris@chrisdown.name>
	<aw7kfyJGeLQft7Hj@gremlin>
Message-ID: <aw97PxiftNHJG413@chrisdown.name>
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

Hi Lorenzo,

No problem, that's fine, and thanks for taking a look at it.

I'll trim the series down to the core, with the cleanups and the
selftest rework separately, so there is less to read when you get to it.
No rush.

Cheers,
Chris
