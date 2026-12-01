Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796153348;
	b=Ob2wwlSiavJO+zTnm6QxMZMuAqk9pJA03IL6kP534TWc7NSagaGuWNFDizeGm1NP/xP3
	 3I76F/V6t5QGc8gDhGsE+D3HbbP9RMcDIT3Q7aD7vkLPzrrxYVT/Vszz+Z/eo2mFaPuHv
	 D9T9BYZlgcYSkC4IwHKIVrj7SN4IdTbqJ/sthv6tbfJkGNT49FCZYEZC60jXul228yjAm
	 SGEXEPckmVwvdvOwPaK+PrcsqG1kKRbsJMBX5kzgO6P+IX9/xMEallBH6dMz/LgMAeOSW
	 0CsM8AG3q+sqNHIZmKCCVWvySpn2QFLAk6Wz4qdnnuK6xdX1J13RUCJFtlDjeRheRMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=d/xDY22x6Doe6qo8gFh7IfqqgueR1cYroUFE/zdKOB0=;
	b=nXZK/gJeROAZ0Quu2Vph+MF2nUN4Sz7x9+wCEFdAbhOSdWEWwuuwiyXyhG48K2SGVDBW
	 C/azemEG+iTE0o/iL70tEcOYMupLdkzToinQbLQonfkjELFzbAPM4SVoUBzb7etd/RLvz
	 dsLAXQqLD9S18kvUIJv9woG10Xv2zOjmlvzVhKfR19qh8TbucigmmH8f6lUcGq/hEADD5
	 mEE8prqbwrM20jpcl+vTTBzmoIVmaTA1UoLLvVMRdm7uUWuIGgCKYKcO3e01j4ylbR6Mt
	 P7cvq2aSgLOZYcU+pRe+BT/MYw6YpPNn3WddkW42XKDrOUIGN3cRngGhSAqWFK1Vr+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Sa12MEvR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60705606A327
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 19:29:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60705606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Sa12MEvR
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6ba2bd43dd8so1265a12.1
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 11:29:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796153347; cv=none;
        d=google.com; s=arc-20260327;
        b=MCXv5TzzsW8ugmJFF8AL3wnPw8pUNoX7FRv8HWu7pYQdk/1UvtNhVWMINdmt/U0eU9
         lwt0u8BxonFbscvtPqHbASlNEdetS4hdD4msL6vec+7vL/2ObCpoauq4pP3WUATH53p1
         Gptsf3RhnFT0CVw/wgsY530KQ8GlzkOgvz/RM9xJrtHzLgdEH/pw3+/aYlFDE9TNDfsv
         tAIPLAPm7dXCVLePTQg6oUOMrl3z+hIRU9FJCxHfgkshmQhIIAnBD/NY2OfKDQBRKJAz
         9mogx2SkeJkaTljTZ8/wLUEaEr8EM0KMaSM/bDg/jdRKvNuTqqs7f3mK6IetyndwrE9N
         crKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d/xDY22x6Doe6qo8gFh7IfqqgueR1cYroUFE/zdKOB0=;
        fh=Ze/3fXS1k51bd4ffpNGxPE3fDJF7REa2VsNDJkEufl4=;
        b=cLRkgPoUZ5DOZYB7fauaYNb3NJcf6lb1xxRYH+Cl1LVANBw0RPJNWH1bpynwamOkZK
         oxeXhhFeHpCNXZiIq7ZkSz1zjvktyFN0qCseSD0J/mnsxWtH6cprH1MlEBIReBFCIVkh
         lBF6+WYYJKQ30Umg//dPTYPy/ZQodjiB6mlpyW/NRO2pBIHSYZTvcb+ko0qPCH870bO4
         oXhreZcINwGT4T8aDUPyvr2ltdYI6szsXGdT60qwHCIskQSG6Kj2TxpSjFMpr92bR79u
         Jo9bwova70eEwAiymeHpSdnt0cpz7YuFuuxgq7lhzPhQnBzgiwVCzJ6JIZsoUhHPo6Xf
         zcGw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796153347; x=1796758147; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d/xDY22x6Doe6qo8gFh7IfqqgueR1cYroUFE/zdKOB0=;
        b=Sa12MEvRDLGHyYlsij3DRdZEMOfVzQzpyAPgJ98FF6nHjA9twssF/DebK2K6rF6Edu
         cg+3LGA4g2J0VQK2gdj4uKJbu4E4zZGJXty8N0Q5I7gGgZs0uDzpaSJqlyEinrqMFKh8
         8UkSaglb/OOKrub+tHf/MccKxqZoSFPCWiZTihil2xxr8tnDoYx34NSOuDbLQKyqOPPe
         CZxyk05HuZPAHhey2q3hgerAMnaO2BEXY1btj/eCmiWrDFsm9/55hHQ5oNSdx3kLa9Gj
         ZlQWSYHtIeAF0qKz5u0RRV6X5M++ZD8/VLMVghFsxcZA5xdu5/uC4kQaCHjXZqQEYPCI
         H7bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796153347; x=1796758147;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d/xDY22x6Doe6qo8gFh7IfqqgueR1cYroUFE/zdKOB0=;
        b=0+4FysZU6f6S0l9CSAA/ykm06t1IQOgMCsuLhHHd1/CixSTdm9fbFYl3wJEg2S9/6c
         m9utYHwgt5WtNBopDNCmmfpNrdGHkJXFgx3VfjdVn2wEJbpKsgvAUVxx59RpDVbn2YrE
         F8waO/zfR8F5YDrb+/RMFRyUnz7u8KmKMG8Fiy+/EfQbNn+Y2fZNyfr3zlvnMHiIAv7J
         nJXYn7FUUPzC59M44ZolZ0TZxGrh0Br+Aa5tny++lzQZUZ0Rfo4rWhJkY7fh3mbVkae2
         dsb716VnueTsac+rCeMXsYqhdQdrx6LmNHcMgpZGZZJe4u5SO5E6BfwJKJndBSF3hA2Y
         TQNg==
X-Forwarded-Encrypted: i=1; AL+hErGs2rO/D4A724Mbta9IRWy7gLoYPrGRJAsLvsLOD/YPec649xf2VG4I3pLenpxi26i7EmLOjQ7KhRg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zQnV5nuxUUs8iJXBwM/55ZS/39h7MxhhrC/5b2wFY44HwcFtr
	NaijyHi3/IDCVX/CJGfhyQcnEAYEMFtOu+QL8I+pfwyAuIgCO3Mswt4taEihvL5mJuYfRVuboRa
	vYX5RlYPAEQ8GfGrk1KE2r9cCTTOq9IkqFGZ/li+U
X-Gm-Gg: AZFdTZcZxnzYDNtQZqd3RsaAalAa8M3Nji4iaEdA+dP6vbJdK1KbWb+S/mCCaVvqXvQ
	n3MjVqnfkwBvM16GmfR5cOR2HwQz0ikfEYq3KE8pvO07m9Qn9RmZpHLrd3UIxKNqZeUoGMjR+J0
	OvQM3u/kEBVaTmHyUep7Xlq13CRhJXrDA+uohSCU6/HWrucY51JHD0Q44Qtjj9TtNBvuDOpUEzv
	mUfJACotT06cQ55ScKMWUKOcVjRCLZ4FU5fLKyaP+BzfzbBq0Werk1pRS6nLjfWKglldRXNZuY9
	COZlzwMDuKfoJOiwJcZMpBblf0N/0EaVZ0NPhzvAmriEYCJBJwe6OpUgYnVf12Dzq2IMdvo2O/i
	pBCI3cw83DQA4wByE2qT4BmzfEgpTm1lxsoCUjqlVOGpkt06vDOAnLHI/BWnomg3I8XBncNemyx
	4kOA0qm5ofqgm6gGMmZRtR6VhgVOg=
X-Received: by 2002:aa7:d841:0:b0:6b5:65ef:440e with SMTP id
 4fb4d7f45d1cf-6ba6edd314dmr633772a12.12.1796153346015; Tue, 01 Dec 2026
 11:29:06 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129202203.1183277-1-surenb@google.com> <cb268962-c353-4bb8-9f07-7569042a3342@kernel.org>
In-Reply-To: <cb268962-c353-4bb8-9f07-7569042a3342@kernel.org>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 1 Dec 2026 11:28:50 -0800
X-Gm-Features: Aa3M54rUQgmXSqlzzdQy3_By1AolAevrwMKQbYZJlwBZEBAnZOKt3EjOImQmDOc
Message-ID: <CAJuCfpGoBMP_+KyNHmgKWFJnah2_vcE3qAMmoVo3ZGyCcCakwg@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] mm: separate the fallback to mmap_lock from VM_FAULT_RETRY
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: akpm@linux-foundation.org, willy@infradead.org, ljs@kernel.org, 
	liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, jannh@google.com, 
	ziy@nvidia.com, baolin.wang@linux.alibaba.com, nico.pache@linux.dev, 
	ryan.roberts@arm.com, dev.jain@arm.com, baohua@kernel.org, 
	lance.yang@linux.dev, usama.arif@linux.dev, kas@kernel.org, 
	muchun.song@linux.dev, osalvador@suse.de, dave.hansen@linux.intel.com, 
	luto@kernel.org, peterz@infradead.org, linux@armlinux.org.uk, 
	catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	chenhuacai@kernel.org, kernel@xen0n.name, maddy@linux.ibm.com, 
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, 
	ritesh.list@gmail.com, sshegde@linux.ibm.com, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	agordeev@linux.ibm.com, gerald.schaefer@linux.ibm.com, corbet@lwn.net, 
	skhan@linuxfoundation.org, rdunlap@infradead.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 3:08=E2=80=AFAM David Hildenbrand (Arm) <david@kerne=
l.org> wrote:
>
> On 11/29/26 21:22, Suren Baghdasaryan wrote:
> > VM_FAULT_RETRY is returned from the page fault path for two different
> > reasons.  Usually it means that the fault handler had to drop its lock,
> > typically to wait for something, and the fault has to be handled again.
> > With per-VMA locks it is also returned when the fault can not be handle=
d
> > under the per-VMA lock at all and has to be handled under mmap_lock. Th=
e
> > architecture fault handlers can not tell these two cases apart, so ever=
y
> > VM_FAULT_RETRY from a fault handled under the per-VMA lock results in a
> > retry under mmap_lock.
>
> I think having a separate return value makes sense.
>
> just wondering, whether something like
>
> VM_FAULT_NEED_MM_LOCK
>
> would be clearer while we are at it.

I'm open to suggestions, hence marked it as RFC. To be clear, this is
not urgent or critical. I just wanted to post it early to get some
feedback.
Thanks!

>
> --
> Cheers,
>
> David
