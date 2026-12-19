Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797690403;
	b=POtmajHfxgIHVdWEoh+eZtqvllN5zRfQ+bibCf4FfkEfa4HUHrTITAdnYQgv31YSagho
	 rhbe68SHx39LoPyibUUEmQZTD+tcJrfYFEqfc+Dot9L0KPJ+FTI/jNaDkKNFDt36CV8n0
	 KHHWBb0IHXtGbk3thJs16BptuoDi2kytABat9AK2AXWCMFsyp1859Ilq92X4NVJGNTjjp
	 82KXLkPqSg8MiFjFyYPqX5p9pKz9FYX41PNesiCDyGO0M92DVnriCzDkUbA/tp4TT5h9X
	 3bdONDq4S+ojdz3LF9Ep0nYHn7t/ulgkIHYI50EAsFhEY5lw3C3JYvbbJT1COHj7+FA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dspkqYpy8wmCATkWWqGCkc6VYPpNUqhTm/VuTTTILWY=;
	b=ZTPlC4XiuxpNNYBPG4teo9QFMotMb+d/lj+tsfNh5pY2NpOVc6qPzxDnwAD26+ZNnxjM
	 /iGyt9nlDMCa+AbgHtAiTTkQ9blOTp0oNyvmKQZaYBSP+vze5rp7YqZz/3ThRSs/oobAz
	 Xle5MjFkDv0HU/VksBqt8amb7ZxDGZiLujQlInngLZQDzhHRm66KK/A24e5W5pEU+Bvqy
	 2ztsUCX73CBUmOr56piLU8tQ7VPZhx7I8L6yX9VWgEw+FeAFQqiqYJCVmX4KeVsssVyA2
	 N764qrJceCEbYR5/+gXwYbKUEo4wsTf4s0/H3TrFzUUWxRtcyeVYXTRAZshAfsaa9bQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EYyFw7ws;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B58B606A332
	for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 14:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B58B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EYyFw7ws
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-48eee44b908so1787778fac.1
        for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 06:26:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797690402; cv=none;
        d=google.com; s=arc-20260327;
        b=WcL6kNRFdenwFwQ40XEzlcj9H9qWZmUX/uhp5NafrM5sYngBYBLGwjBokHXl3PKexb
         OmFloCSYbq6+AoeeeTARpU9gC3HFoAMsgaPzFZmem7wvgVmsVcMelR5xqyrhV1TIITkK
         lX2i48MWmNY+F04oeYfZfY0l7xQVwSKPRyF7R39NQIXIiWc56VJzHVPNEu1BK8KOSFC4
         csZG7kRpXR+/iONLgFGZYgMA2W4wQvfIfdystyFQzejJQYyxlW56gNp3tqxBTuFygc6q
         K/OfKOGkt+Vjh9VBkcR+jDFUod82l8WEqcmAmnhl7bBJUiJMNP5292phQkz2nJGQ9Ns6
         brIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dspkqYpy8wmCATkWWqGCkc6VYPpNUqhTm/VuTTTILWY=;
        fh=Bg84YNU7dqmoEDGOdZzSNGi5j2wvMx4IEOtz3wMikcs=;
        b=ZIHfaRoBnb/wIWH6ZtfQymS2TbvHNqRrYRwDEND0AGvnu1+B2Hp3S6Ba2GAMlQ69gW
         QO4UENX/FSJxQugmSIqcu0VBeNWsrZ7UWkUw3WdYj5xhI0UPFVwpuF1PyhmKDrMYaIy+
         U1/2yYFI2HpJy+ux6LiDn/dkWniCXrmLJywdIyfJws4R6Vo7quamHYy1V0/wswjQbNUx
         De80OIoYR363XLNGNFe9bKzxr3BCKreu8a2ac7sWWTxGRcmZ/1bkyMe9P1eaSyjxxCYe
         o8EM+qf55f7SsTO3tvjVgZQ7pidxLSwcTYCQbG6EKKoMzYzH9eyd9+KUGxhLAgy8NyLI
         mO0A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797690402; x=1798295202; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dspkqYpy8wmCATkWWqGCkc6VYPpNUqhTm/VuTTTILWY=;
        b=EYyFw7wsx6OW+ziG5Zu7Np+ZiAGFZN7VkhczDxqD6hmeCf7kR6kvxOtBsZNxegqN0P
         aC0i747L+5pIIZTbHthAdThCvFQhElnpbqfpdozKGhGCzmvk5Ue58b+B0d7VYTp9x3My
         LoZfDjZ/vqGfO+V/2Qvr1glLl6E0s7yP7blK+70AP+BYhyKCx5kk7Sn+74EOr073nV7L
         cLujk9IkFRsUD/D4YJKP1cVnufHQtsuZMUeX7ALiH7ohx5Cvr//rH6CwBNzLmrpyn9cc
         C/fQQciYtNO7IxT+QZiX9/g69mKbETL6RgMnnRCJ2BJHVImbbIoAd1dvKVQmylU7BvA4
         vfyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797690402; x=1798295202;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dspkqYpy8wmCATkWWqGCkc6VYPpNUqhTm/VuTTTILWY=;
        b=P/R6yFiOgDW7FLgsxyJ0tEIx0bXLIHfkOFmf4wka78ZbNH8NY3JZQr/pW4FSDNdm7s
         ctBEUgOQqKo6+smncaDD9QjoMsIJRo3YyBgYfMcfvwpsDJHvoU/VEo7wBaCH7nx6sQFM
         u+Srb853+GV0HcM8WN6w82TsRf9K110D10alJvKFGpATIz+vX9Eq5b1h8W/2i1ABggq2
         YDKG10M0GABkMRGeJX3xRCqGv1qCY4sf2o0lxVvBHAv1jz5Ro1Yq0e5XXlhqMj7Uq9Ux
         qHpMzH4+HnjtmJGQjiYZRNxztBoWhznMnERaiTgPaUCqhM89fUBJN/WVnZtWguOeyvWm
         u05Q==
X-Forwarded-Encrypted: i=1; AL+hErGgaVc5c831TxbVOO4KI5Zls0vGVjgOcTuE40nGZSZ2gad/V0P7yetJOV0KJq/NAmbQEbhQbmmOlf8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPiVnVb71rfjTGoyZVGlnFGIEH8DO35GvVsnIfYnGDMnPu2KSL
	ORI+N8gsQtfwaFmfYkQNLVQAkhgtlRTAv8PFWzzZ/+BsY79NqwvdI/eq+ynZNpzpTEbXJ4NOOEv
	YB1tAUSVtnBfvsHrjTXc/fvrfWU6osls=
X-Gm-Gg: AZFdTZcUppbkiZFurIHy9mdK44+TZaOQI9iSGm+S0cf/+epPIv6tiu9ui49oJLLkIv2
	5uy7EPqicz6314cbS/vVCjr+ncyo4ULYuP8ExsI0jBzbd7XSuU8KZsZT2Vy3ePrn6qo3iwvQw+O
	ii+fxxB0JShVGOtmXmtP+jpgzqrS5T2dZD9UA5K0VDpqc9R+FPn7lwfqT7nNujG3OWqncU8NBYS
	7TLxM5sEUUSZY6OLFRy3Dceb3pMEvZWCCm/ebZoUq6p5ISi3mFkR4AO98mODleX74NwUuXiX572
	/W8BEHv9nZqSmFvCxxiyoWgk9DnXCcF3Ij2oZRQ8PfGQlcqeChxMC8qEk2V5eg1LcBIzGSsODuh
	SAiqkLA5/59oBR1G7zggekDS3PdePlxiOfkT3O0EZwwjMH1nsi8BXob0vhno7
X-Received: by 2002:a05:6809:20c:20b0:57e:78df:c210 with SMTP id
 5614622812f47-585429f24b7mr1014810b6e.29.1797690402145; Sat, 19 Dec 2026
 06:26:42 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796862702.git.chris@chrisdown.name> <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
In-Reply-To: <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
From: Andrei Vagin <avagin@gmail.com>
Date: Sat, 19 Dec 2026 06:26:27 -0800
X-Gm-Features: Aa3M54oF53VOT94qogUKbY8b1PyMaclSa4TflS0HHn0lBwsuB_TVCv24L1K6SAs
Message-ID: <CANaxB-wLb6LLNz6rhTRVdr6bSVCNX6uxfyzsydOqyQ_MA-jLMA@mail.gmail.com>
Subject: Re: [PATCH v4 4/4] mm/mseal: add no_mseal_sys_mappings boot parameter
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Kees Cook <kees@kernel.org>, Alexander Mikhalitsyn <alexander@mihalicyn.com>, Shuah Khan <shuah@kernel.org>, 
	Oleg Nesterov <oleg@redhat.com>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Andy Lutomirski <luto@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>, 
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>, 
	Sven Schnelle <svens@linux.ibm.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-mm@kvack.org, linux-hardening@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	loongarch@lists.linux.dev, linux-riscv@lists.infradead.org, 
	linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com, sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 4:33=E2=80=AFPM Chris Down <chris@chrisdown.name> wr=
ote:
>
> CONFIG_MSEAL_SYSTEM_MAPPINGS seals each process' system mappings, such
> as the vDSO, when they are created. These are read-only or execute-only
> mappings which every process trusts, so sealing them means that a memory
> corruption bug which can pass a bad pointer to mprotect(), mremap() or
> munmap() can't be used to make them writable, or to move or replace
> them.
>
> However, sealing can only be chosen at build time, and it breaks
> software which moves or modifies these mappings. This is not ideal,
> since hosts which want sealing and hosts which run such software then
> can't share a kernel.
>
> For example, at Meta, we build sealing into the kernel for our VM hosts,
> and we'd like it on as much of the rest of the fleet as possible. The
> problem is that the rest of the fleet also runs things which it breaks.
> As one example among many, Reverie (which our deterministic execution
> tool, Hermit, is built on) patches the vDSO of the processes it traces
> by injecting an mprotect() [0]. So right now the hosts which want
> sealing need their own kernel image, and this option is one of the
> things which forces that.
>
> So, to improve this, let's add no_mseal_sys_mappings. That way one
> kernel can be built with CONFIG_MSEAL_SYSTEM_MAPPINGS=3Dy, keep sealing o=
n
> by default, and turn it off only on the hosts which need it. Kernels
> built without the option are unchanged.
>
> Since sealing can now be turned off at boot, MSEAL_SYSTEM_MAPPINGS also
> no longer needs to depend on !CHECKPOINT_RESTORE. The option is off by
> default and already documents that it breaks CRIU, so let's drop the
> dependency. For the same reason, the documentation no longer needs to
> say that it can't be enabled universally.

If CONFIG_MSEAL_SYSTEM_MAPPINGS=3Dy defaults to enabled at boot (with only
an opt-out via no_mseal_sys_mappings), major distributions will not be
able to enable it in their kernels, because they can't break existing
userspace tools (CRIU, gVisor, UML, rr, etc.).

I think you need to add another config option to specify whether sysmap
sealing is enabled or disabled by default. The default value of this
option should be 'n'. In that case, we could even change the default for
CONFIG_MSEAL_SYSTEM_MAPPINGS to y or remove it completely.

no_mseal_sys_mapping should be converted to a boolean option
mseal_sys_mapping=3D[yn].

Thanks,
Andrei
