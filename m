Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241218;
	b=wM1JIgIsEYhIvf2rbz8ME/AOzxa5iYsX1eo/qhpBHq4TBAG/+WKCEi5lv2g+q/c3aNb0
	 idSC37TRVdkYPNPZQvKYHNVV3aB7I801T7LVLwVZL9YVm7ND6TKWG/FvZi5wNtZ5nqqPq
	 d496f83PdzrcdOuX26PDf+tFX2B2h8pMZ16dz8aAg2udEgeOdVySfOKHrycL0P0+Pl6Hv
	 47fscqE+Ln4iE0w2geyGRLJL2q+17nrBXlBsK04EwniMrLJxNT1XCTkw118tzI1Qbvjfm
	 bb5F8djBM9ChbEJBeBWZjifkkYBh2hTwXKvE1E/BPXQ1UPB2LAwmt2dsHMSHs146y2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3vLBYcY7ojIJYjWsY1IZuPmHkzjQHXyv3vShLSTsO5s=;
	b=cWUIPsYhIsBjl1EudYgGKV1MJ4nxN+TqxHKiTReFo/ceuv4J15xrvzcoXxFI1NlPIr+7
	 9b0VFvrEg3O83RaqR3JXlsS1olKWrJu7YsBXiZ0FwYaSCUqwJt26srlyfJTZ1kSWjmlWe
	 vkm40ZYAjxwDJ27DGCgzQDsNNMsq6dOktMAvMMRfAeKWlEqnM4Ic9pgyTrwpbJE2UcgaA
	 Z5Yh8p6NHeTAge7Zd9QDzPMxhOSBxvabccMu0e66UyzSKewfG2v10u2d6AUWxkS2xj9o4
	 lnZbXbnMCYL+cRWVRlbfBN2xP16SOaWPS33JCR3XAXlvedz8NhyaA3QjZ0ac+MAqbRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bro/h44Q";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B345606A32E
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 09:40:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B345606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bro/h44Q
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso1627933f8f.1
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 01:40:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797241216; x=1797846016; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3vLBYcY7ojIJYjWsY1IZuPmHkzjQHXyv3vShLSTsO5s=;
        b=bro/h44Q7nOn81u+8e2cYFNHK3pBxq/9PKM7O/HDjLXIGzkj0G+ufO8ZUlK4MVD/nl
         Z2tbTJ7vc9DprN+mmZxzYhxwqX7YOg52q9Avu9pK3m4SaeuoujOZTlU+MIvIlqrDsbsx
         mCCe1sequKkM9KAILzAprsSr+K5EK941BVEeU1K8f9Ma152G0glDvzRGQvBqBVV6OKHK
         M+gcBCk5YRReu75mSAxWZTXiFRl5RaCRfgVDgkEpzBiYf5MwSBowFxJwE6q5PMPA67oy
         ZIR6e96h3+MEIjSCP4c9pMfz0meyNDtN+RwnDgtk6R2gtWXWkyL1YRlGL/RhRX4SUTrb
         H0Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241216; x=1797846016;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3vLBYcY7ojIJYjWsY1IZuPmHkzjQHXyv3vShLSTsO5s=;
        b=udGBp20s/+ZdSy0eWugWR/ooYOSuxydYNeWrHaQ0VmEw11UMMnn/fiywuEssdzSAbj
         /rmPaBvI3Dj2PGgGNTGk2ss3qWBP48afcW18D8vvCEUQpCpVbj7Snt8H2thfonj9+Apr
         wsq/e1utbxOG/ZJMhhvYfEMQUQTXWRAoGmm9rO2ooSPHxOX5EJfR/FzAztaeL1eK6OA2
         pN3fxw66bYdlf2Wxrpo8hHfaM+UsjSlLVv3ZO2meMVopX/MtDQ31csn2VyOIxYTHGa1Z
         4qP4HwF68ceVfjBdDBHuRBQQgz7l9viReBhgL2KqI/+tXhhdSBOPeYpi89ApQ5oPx/ZT
         tgcw==
X-Forwarded-Encrypted: i=1; AL+hErHxr8DEzjPouRm0UrNx8JHh+sDOAX/wyVce1EhBXHrVZOUP2b/lj1saHalNQFt+SQJBGb7A4D7QcnA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYMhS7PDg/OKevmoRDwF1Y8/brvY3gOZ7R3P9JVf3CPneiDAR1
	+x25DsKZ52UZQ1a+yCIcuH8XUP4SB3PbMNB6R9EP1RRdoEms550gwpGo
X-Gm-Gg: AZFdTZd3nwZHocNbZfTnzZinIV2RCGlVN++Lxrl//yaH8cGn1yZZrp8zdC3jgJx75KK
	T3EKOwXGeTNmQtbsn4zYV+VX7bhCLn7h97NJGRrCxD6ft077u63rqa03b01jWtTdE8STCubmIvr
	AdlHSrWIlRS1JUg0rbY21wdSoc2z47i1lh+QFmevXUFPGKb7XOuRtFLROxjqK+PQ6B1TUZs1IS3
	9RXKja8mT2X2waTZ9Ljj1wdm5F1qB3gYScFiR7PA9MJFrlQ31d6dVfEDXdLpkqTVImTc3PlgPx3
	udZt8AVw2NO0w51fJDEv4t/irdUPABp1YcDAUwyDMs2/d7BQIDRs+t7XEyCwcqGcgKqEiOoGiIt
	x7umCYE0DJIdnfY7iHBJi+YtNj/xFV0ZmUiVEodTQWy1BwLbIYUzr066I7UbvM1MJ8m+NXGRy99
	F9bRYt3V9u9MqURFlHsYOOteDx4uXOiXRG06El0GvKzzJD6Ok8aAEOeM9EdeRWYlQG4I1DF55u3
	bCndtAP6Vfzx4ARfDvoJEjRU4IgkUfTxOQEKSiw2+2ZtvXPZHKVhTULVoPfSY5EV+CCcTmTb/Cy
	9g==
X-Received: by 2002:a5d:5c81:0:b0:492:20e0:f200 with SMTP id ffacd0b85a97d-4e4e472a57fmr9512794f8f.14.1797241215436;
        Mon, 14 Dec 2026 01:40:15 -0800 (PST)
Received: from krava ([2a02:8308:a00c:e200::25dc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm9237747f8f.51.2026.12.14.01.40.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:40:15 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Mon, 14 Dec 2026 10:40:11 +0100
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Chris Down <chris@chrisdown.name>,
	Andrew Morton <akpm@linux-foundation.org>,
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
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline
 can't be unmapped
Message-ID: <ax-5e60hEViZVZSn@krava>
References: <cover.1796862702.git.chris@chrisdown.name>
 <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
 <axrwVvcMM0ROzTFG@gremlin>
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
In-Reply-To: <axrwVvcMM0ROzTFG@gremlin>

On Thu, Dec 10, 2026 at 06:39:47PM +0000, Lorenzo Stoakes (ARM) wrote:
> On Wed, Dec 09, 2026 at 07:32:54PM -0500, Chris Down wrote:
> > If swbp_optimize() fails, __arch_uprobe_optimize() unmaps the
> > trampoline it has just created. The next patch seals all special
> > mappings when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, which includes
> > uprobe trampolines, and then this do_munmap() would fail with -EPERM
> > and warn a second time.
> >
> > Nothing is really leaked if the trampoline stays mapped, since
> 
> Really? The commit that established the WARN_ON_ONCE() is commit 07c308eb2bcf
> ("uprobes/x86: Do not leak trampoline vma mapping on optimization failure")
> whose whole raison d'etre was to eliminate a leak.
> 
> And this seems contradictory to the documented requirement of mseal sysmap (even
> though it's already incorrect in practice) that you're not allowed to remap or
> unmap special mappings over their lifetime, but here you now are in fact doing
> that and just hiding the error?
> 
> That seems broken?
> 
> > get_uprobe_trampoline() reuses any existing trampoline which is in
> > reach of the probe. The failed optimisation has already warned as
> > well, so let's just drop the warning on do_munmap().
> 
> But the warning is now a direct product of this not being sealed?
> 
> This feels like a lazy fix - honestly I think the series must actually establish
> the invariant that mseal sysmaps was supposed to have, i.e. figure out a way not
> to unmap if you really want something sealed, or if it's sensible to unmap, then
> don't seal.

ok, I think it's better to keep unmapping the trampoline when the
optimization fails.. is there a way we could seal the mapping only
after the optimization succeeds? from that point on it needs to
stay mapped anyway

jirka


> 
> >
> > Reviewed-by: Jeff Xu <jeffxu@google.com>
> > Signed-off-by: Chris Down <chris@chrisdown.name>
> > ---
> >  arch/x86/kernel/uprobes.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
> > index fc07bcd0f462..f3e99ec2c635 100644
> > --- a/arch/x86/kernel/uprobes.c
> > +++ b/arch/x86/kernel/uprobes.c
> > @@ -1184,7 +1184,7 @@ static int __arch_uprobe_optimize(struct arch_uprobe *auprobe, struct mm_struct
> >  		return PTR_ERR(tramp);
> >  	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
> >  	if (WARN_ON_ONCE(ret) && new_mapping)
> > -		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
> > +		do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL);
> >  	return ret;
> >  }
> >
> > --
> > 2.56.1
> >
> 
> --
> Cheers, Lorenzo
