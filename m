Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854808;
	b=Wi3C9VIeVGby82GTNM+0ppgjj8EEAZXFszzYY3kbvx5WZtm9xcGeQEacjyWr3dsJHnfj
	 vzsh4n7lEqkJKFSwM7O4IPhxagoFArLGB5xfy9ttuNygZQuMMs7EXMqma4inHch11PuZm
	 7C+vFdlYpLzskDF+IDDQ37OG6PiaqzFfYaoQMjdUNabtOiMB6OWe1JpZL3k9rlnaGjOIg
	 II4FIuLxVQcI7MBKHmWfynLP1FxHHtEHjRr9s0eeIBUTjDZoDtZXs5eYV9swWA7uIm50o
	 fs8jaR1kpX7r2Qke+JJqA4GRRWvwTuwveFnv2rPJ/u0GNtXHVilF5F1rn87Wgfteevg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oAmlijqIzLeBBhGuHUP0vuRlBAns1u8GQVgFisGzP/I=;
	b=eRNMCyfERNNMv2+B6k65ZhFQbOLtSu2Fk4bG/uaGkBhkS3xvzaODf5F60Tk2o3n3CoM4
	 N49XkWteOim6DgSToeXgId5neNYYy8JeCvv1w0vayxSTfVRC2L7gEEoGDOPQfJooRJzAP
	 gYXCzURr+BAcnHbca+iuw4rHqSRHbScG6jcoNfmLVITVOiGJhSdE2+3DoC5qL3Y3tXx2W
	 APpbhrhdatylGlst2aDhgMPtRzyI1qKrDBDXrARiFJPEG8f1GkUTDJKoWGL70FGy1e1P2
	 Jv+nTMMnsk8q49ONyc8UxyaoYRme0b5/kr+CnB7UXGDIB8yNNjj3ezGkJfcvrrTEvHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6H214zN;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 029E0606A323
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 22:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 029E0606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6H214zN
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so1212663f8f.1
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 14:20:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854806; x=1797459606; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oAmlijqIzLeBBhGuHUP0vuRlBAns1u8GQVgFisGzP/I=;
        b=x6H214zNKet77Zny0ptVMf1yRf/2rJ1TYO9dsc6eiUWbGltW0p3XWJkuTA3LmtMPXf
         FDz20R8PBJ+ay/E5CnwvzXLo9DtRBIe1SZI/z5Te7jh1OHbuCqnMGKNjtRt13qAHeRyo
         wpIA7eayUFQdqXxoeTg5uQv4MHcMdCGFKEnMpX0SscT0HDvUoAmnNtPv2RGofLfhtxgv
         +MaLttq4ysreX6HUr1AI2QXO/mMh5O3mh9VjyahN9+aoAntYZiH8WIvq5GiXel2laNV0
         D3ixXgBs/1wGq+KA9dINncH4fS/vUx0leb8/Oa/+Hc5fTAWqOwzP22Fmu7s5kf8zknnz
         HbsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854806; x=1797459606;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oAmlijqIzLeBBhGuHUP0vuRlBAns1u8GQVgFisGzP/I=;
        b=bqRl9sAsMv/6GuO2FdF31uxoyVOF8YOwYdWGYOrMeaB7bm6TrYhO6K/v+Ltcn5dH4s
         aWjN/IBrB7pu2/hdtzBB3kV+h3f4r2KxlApxpM6QbgZ5Iya5xk8tQnK1spnO5FcmDhhz
         4CVHFzjo1hrstoRdtKN8qG+ikU2S/Uapt8okOr8g+AdXj7DXXozD2JDLyNlTB/m9n31y
         f7KgFhd3PSpaqXP9cb/znMYaQpoLuvxWw6FZ4rXRU0nhIcaooNKM5Bc+vOzWb7RFQ9AM
         wv9/jmtEtGrnPvMc2KySvITcbrBn9A3uEJoAapqNgKJR0mz7M2F0iZ4joHXX0MhmQwlv
         PjXA==
X-Forwarded-Encrypted: i=1; AL+hErGJaQaUNR+/L0xCz4iWz16pTAN/gmhI86Ti54DG/zeDJrz6ntJB7lZADTpVIesfdtTgoC40FcjwwV4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+f6AZU2EEe0Gk+xNiaX/Dm9dxhcLcQ1LPztBK4Z1+cGaJOwIP
	cEPUJJ5BAzuY8t1KBT5i+3iaMmI7gGqOongTlUNVJ7EfGtm1bny8QeVC
X-Gm-Gg: AZFdTZdITt6M9+edLU1wlnM3WTpjG2beDuK/cqRWqIf+zgpjTmGiw/YOON/uREU4sZ5
	bVbOJj9/v5uJfo+jSHw1GlPmvuveJCmFmEj10pEVyydo5xEb3bByaCpxw67CDy/O9IRHAQvf9wk
	kvT3OdOBXYtUIc31rdOleAz+XR8GG///5zCqeGL7hDzNWWP9R8jt4AHySfN6yStZXYVUwZOevNF
	Tb/fHz1m7HFtLy0YyJAB1OE3FfUMiiDVLaJ6tKKMQPSn67OFI7u/ZUfLxPvUYU+9dwtRUwnBnuA
	kOYThU5OD4BMWHOpAlnML8vLqXOL36GJrOtQjmeW/sfZPdBdh6V/WDr+iCF/Gc+npnH0KFsmi8c
	1kFPcpH6tm9bsaRwRZMTeUg85HNFr19SW9y55AlCSq3A6UyMzIvZFqprmNLr3vRcBhcg0yrmgUZ
	uUXNrdl/4RtEOUjaGAmT4LxjtznII6ltRmZkE/NHdioHAhd27VY8INTgUCwEpN86HQMnV9M8rNS
	wLP1idalkXqoOovwOGyVE7KoL5UJdtjLjA3yzBW2Gm6EWmC9wpwsQ0VmnzN2aIRYooxmjWFmWKB
	B0XZatYVqPzIt6g=
X-Received: by 2002:a5d:5d0f:0:b0:4d3:82e4:74b9 with SMTP id ffacd0b85a97d-4e04940be3dmr7144730f8f.39.1796854806134;
        Wed, 09 Dec 2026 14:20:06 -0800 (PST)
Received: from krava ([176.74.159.170])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm9583218f8f.46.2026.12.09.14.20.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:20:05 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Wed, 9 Dec 2026 23:20:02 +0100
To: Oleg Nesterov <oleg@redhat.com>
Cc: Chris Down <chris@chrisdown.name>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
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
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 1/4] uprobes/x86: Leave sealed trampolines in place on
 optimisation failure
Message-ID: <axnUEjw0j4mLts1a@krava>
References: <cover.1796692823.git.chris@chrisdown.name>
 <8b06a1f7db311994acb1e3836b5bee066bfa8db0.1796692823.git.chris@chrisdown.name>
 <axgFRnzdMGVST4G4@redhat.com>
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
In-Reply-To: <axgFRnzdMGVST4G4@redhat.com>

On Tue, Dec 08, 2026 at 02:25:26PM +0100, Oleg Nesterov wrote:
> On 12/07, Chris Down wrote:
> >
> > If swbp_optimize() fails, __arch_uprobe_optimize() unmaps the
> > trampoline it has just created. The next patch seals all special
> > mappings when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, which includes
> > uprobe trampolines, and then this do_munmap() would fail with -EPERM
> > and warn a second time.
> 
> Well, lets remove the 2nd WARN_ON() then? Rather than add a
> not-immediately-clear VMA_SEALED_BIT check.

+1 the 2nd warn seems useless anyway

thanks,
jirka

> 
> Oleg.
> 
> --- x/arch/x86/kernel/uprobes.c
> +++ x/arch/x86/kernel/uprobes.c
> @@ -1184,7 +1184,7 @@ static int __arch_uprobe_optimize(struct
> 		return PTR_ERR(tramp);
> 	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
> 	if (WARN_ON_ONCE(ret) && new_mapping)
> -		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
> +		do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL);
> 	return ret;
>  }
> 
> 
