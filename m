Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797617471;
	b=gtme34zP1uHEwziasuTZkZc77zFEqo5Tb75Lzs6pjeiYrR68cIqTk2Oc9FijEkcd70qa
	 F4OhjmtAv90wyH6MABQMmW65LR6XRJbzZNpKWNDJgebx2nieg++1Oe2siyzhAs0ih48Yr
	 mKYZyleVHSrU2BRJ3wizwvMeemiP+6bHWXzj4aXnpriLhpwXtfOpQCtAInQ6YjoUFr/f1
	 jK5YuVMj7GAkwJmr1mIqG6Y9iI0NjBJ6U2nlr9RmftaM5sdZ5moWlOlrEjKX2dgVyvmyU
	 DC8wYud/gkzu4Za1b8q8TqMxzkB/NOS+7/uU678tsFRStXO7/8VtunXrTjccVGvAxrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UTDnO3gv8rv28Dk9/ONpNla58RErFl7SArji756p8eA=;
	b=1S0LXKAsctUxxMWPspKdnofH2tG2NXiLAicnrQl6tVmEA8MoP5WkUwuNr+n+2EbKhBZU
	 /AlJuTp0bbq2ML57piB+FCBnXSzTuXmgcCc+Rrrwph2q8acBjH4zNSKU4kVFmYYMpTcr8
	 8cGeUCckwB4loO7I778NGoL4oPrPhXyznf4fMCNyO2MieIyzWyvNYIZPTyKgIyW/k91QH
	 l2WvA624dNEXIBGMfmSz31VsMOsw4RquWGLahASqb7P32LyIT7Xf3LolaMFzR14LKa2Vx
	 v6u4R0j+9KrBL2T/7bpc5pePofEXdgLW+JwoTWRjAF5/gO1d6YWsKDKFxsW1+GNGNGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=a54mOCL4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1554606A333
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 18:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1554606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=a54mOCL4
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c3959a7dd4so1291990e87.2
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 10:11:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797617464; cv=none;
        d=google.com; s=arc-20260327;
        b=IwwFCJ/RWyPpMNGksBHvaN2pdW+H0Un5vSeblEcmB1RY33lpzmVicjGFe2y/Hnko6p
         LREuE9yyA8p6D0H9OCzfn5Oh7yclYJqhWYZ7gankU3PMhDMjeq3twLCcMxFa5+EG0Kqr
         XZCelwqQe0dVdIUAPmV6O9tqzA/JIS0gMpW3dBC4leDG68lgw8cneTInbNdJEqoSluYv
         mx0YfsQIX8SVvVpNqmrlynkGNjWM6NlFsolS/6Ryb/EV/aZh6CcLlR2HnkxUF2+oTyOr
         Ezz/KmzBiTd/sR579Aj2AKYqvx82ZmMA86LUxRthieChB7UCFh/9DapWSpzfNXiZQeB7
         Sovw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UTDnO3gv8rv28Dk9/ONpNla58RErFl7SArji756p8eA=;
        fh=4ELqDKhFRP4ooAfiPZAxjPp18zMMR2YTyF/s9s8ZICM=;
        b=CBBfylwUd1zGN4ahrjuOsbS3phTeCh9Y50/S63feVAU7z1pfVXa6T+XUkAyuDSukiV
         c278eKff+LbJwXK0smo4Mannq9pQ0Rt0C3heqAdXYmOylLSRqLzXqLOKrdkD61PGj2c6
         pGpUMCHPmzOYbWhJ9rc09Ul3wOTNwVCYolFuAVQ6+JQkLhBX6hTqCxi/7jqzNw7ikZuA
         rxts2/cgBNQxqIWNLqwQ6Z0sRivwQEXcLtqL2aVugdABoc+o+0ql+1j/21ejHjMYzqwa
         Lh3O4RoPbthXqRdCnsJwjlgYmIisS3ecviiTOvM4cKIbmCneSPQoeVKZE5P2UzJ5/IHQ
         YtWg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1797617464; x=1798222264; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UTDnO3gv8rv28Dk9/ONpNla58RErFl7SArji756p8eA=;
        b=a54mOCL40CMb7juMpuxsH0jbf+p7rnuE0D/bqJIfo/WfCHmAoH9SHyqopPaTtJVfrJ
         /MoVS+R25O4ZKX0tRF01Q84Xd5Lr486mQB260MOjsybZ/k2SBAyAc2DoOzyFxLSaVdTw
         QWYFpSMF/K9tAJOIp+GvYoI5P2TZmmrqAmRsCnUPyg7BGwFyVQOH3+tjMBvNoeed0eg8
         +kyj1vrt7wZuaPw6yRTH6kR9lM9C+j+Jqdk9Hsdpactloi8ZxtNRsLUl4QphgoSUzgJK
         BmYXnRT+LxYPuXr2/WmI+ShYvlXqjaqoOmdOgJIlg3Rug8QoVe3vDucyNaOZves5R2oB
         UnNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617464; x=1798222264;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UTDnO3gv8rv28Dk9/ONpNla58RErFl7SArji756p8eA=;
        b=HLlfKBHU2djnPoSOEX53vkQ7eNvCQ6MdJozFE0UHLuAEN2nYxjrMsyPO8JLuFln+Lv
         jx3ghuCKNFxSmq2DDjYzjGQKYN+qumGS0mIS80q7teFYYTK1Ydod3RgA4cniezegcPM9
         AEQ1XpqRAVCoEsrgVUHPgS4TZzi9+8LPBB2FPRGLJY71i9UCrsRocOSzoOtjqszx/DUL
         3VB6bcoCdxdsbRTUUSMwZaQU/YCL1TNGCTZ29vUFvPME3KwLxFXfozUikxqecq+Ku+A3
         +4hh96AMhEqzhjI2C5KcW/ylZRsYHY5Wn+MM+xYK0wvt9Y6fesEN67jX+mx8yeWM2o4N
         Esag==
X-Forwarded-Encrypted: i=1; AL+hErEkvggVJJ+/dzs8bnCk+FbYmpIvihnh0EUBX8GvPRB5i96kQp94s2SAIhSE9EBMJqabcJ5LA6uqhwA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWGyqBxhHwams5hM6GjlOFVOzqT9oxfqiIIGewQFJ0F+eLm/4p
	WSNtOXxGVRhMrr6y5XVQ5yPgWiwj68u9FoaprZnyP1PU3+o8UlDkgt2tFI4DWHCllj9kzBFDaIt
	X0PAeVdzbmh/hae6N5pJ0UWAJOaxLJzeHOVMa+aCU
X-Gm-Gg: AZFdTZd/HAy4QKXRnKLRmG34jFcP1pjLqVbSaHlFEm5D+XNzWCkyJW2Kn+O2M9VcsSY
	/ZCEfSsSL6rcp1gmbK2+CI9RSpZxC8p07e4kh37JrddvF2Ff7M9o49hX/brzjla50b69oXU94Ib
	wKJFqSOY0szr/DG+xHdqkLPLbdXz85w13GuIGQSjbemvFoOseIoGmLLVJ0L/QkWYMXCxqCQb4WB
	IzzAztwpm73rQK859TFlfzA2jF4TTGzzmqvE6PlqipQL6HW8rPzdEilZaqi7x8wAWQidDnXhcfM
	nxJ2VQExh3iPTnoXEZo08BizlbRpi8v/HFE7xsd0e2JvKMK3mfzCWHTSbf0wSZqvRyatMxcc3R2
	cg8ij7RK/RpNmGpHgEFspaam+Hk95KJZgtl/LQaPJGc8rpw/pvR2kBSYS
X-Received: by 2002:a05:6512:65dc:20b0:5c3:b41c:dbdc with SMTP id
 2adb3069b0e04-5c55aef5cd6mr1405640e87.17.1797617463787; Fri, 18 Dec 2026
 10:11:03 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-winkt-yuppie-angezapft-4e63c719dbba@brauner>
 <8FC90E7A-1B1E-41AA-BE43-F4FCA330A65C@amacapital.net> <20261218-kernig-ringt-alzheimer-d481a59dfc60@brauner>
 <D9B2E81F-03FD-4661-88B0-DBDF7971C52D@kernel.org> <CALCETrVfvf6-jBAvGT=you0ccD+0kbpdWS1N4XT+Nm5tneinfw@mail.gmail.com>
 <1797613639.94342a57146408d7@kernel.org>
In-Reply-To: <1797613639.94342a57146408d7@kernel.org>
From: Andy Lutomirski <luto@amacapital.net>
Date: Fri, 18 Dec 2026 10:10:51 -0800
X-Gm-Features: Aa3M54phYbgC_XV8kvwHnpgMdhO1iN39LHQ1Wjmxa7nRzzptm7g2pBqcb4QKuaE
Message-ID: <CALCETrUbmDupjCDdCOAXYoOShnkygZu0zpWM0zfQa5+F8OVi9g@mail.gmail.com>
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
To: Kees Cook <kees@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>, Andy Lutomirski <luto@kernel.org>, selinux@vger.kernel.org, 
	apparmor@lists.ubuntu.com, "Hallgrimur H. Gunnarsson" <halg@google.com>, 
	Serge Hallyn <sergeh@kernel.org>, Paul Moore <paul@paul-moore.com>, 
	James Morris <jmorris@namei.org>, David Howells <dhowells@redhat.com>, 
	Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	=?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>, 
	Linux FS Devel <linux-fsdevel@vger.kernel.org>, 
	LSM List <linux-security-module@vger.kernel.org>, 
	Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev, 
	keyrings@vger.kernel.org, 
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, linux-kselftest@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 9:26=E2=80=AFAM Kees Cook <kees@kernel.org> wrote:
>
> On Fri, Dec 18, 2026 at 08:16:21AM -0800, Andy Lutomirski wrote:
> > It's useful because people want to run entire host systems with nnp
> > set but still run non-nnp containers on them.  That needs an escape
> > hatch.
>
> I'd really like to do this without an escape hatch. What I like most
> about NNP is that it's easy to reason about for mere mortals: once it's
> set, neither the task nor anything it ever starts can gain privileges by
> exec. Nobody has to know about user namespaces or LSMs to understand
> that. It's also what we've documented since v3.5 ("cannot be unset"), and
> others build on it. systemd.exec(5) calls it "the simplest and most
> effective way to ensure that a process and its children can never elevate
> privileges again". With CLONE_CLEAR_NNP, all of that gets an "unless",
> and I really don't like it.
>

I do have mixed feelings about it.  OTOH, loosening the rule a bit
might help with adoption, which is a good thing.

> So CLONE_CLEAR_NNP isn't even enough here. Docker and Kubernetes don't
> use user namespaces unless they're asked to, and "docker exec" would need
> a way to clear NNP in setns(), too.

True.

But giving Docker and Kubernetes an escape hatch where the whole host
*except the container manager* has NNP set seems even worse than my
patches...

Would it really kill Docker and Kubernetes to get with the program and
start using userns?  Could we find a different solution?

>
> What's left is rootless containers, since the user's session has NNP. But
> setuid programs only matter there if more than one UID is mapped, and
> newuidmap can't do that with NNP, because it gains its own privileges by
> exec. So the session has to ask a service for the UIDs anyway, such as
> systemd-nsresourced,

True.

> and a service can start the container, too. In the
> test, a small socket-activated one did that: it takes the UID from
> SO_PEERCRED, creates the user namespace, and starts the container in it.

But that requires a sort of outrageous refactoring of the whole
architecture.  I think it's entirely reasonable for a container
manager to delegate the uid mapping to a service.  I think it's not
especially reasonable to delegate the actual creation of the container
to a service.

I wonder if there's a middle ground.  Some ideas:

1. Have nnp-light, which is like nnp except with an escape hatch like
in my patches.  (And maybe this doesn't even need LSM hooks.)

2. Add CAP_CLEAR_NNP_USERNS or something like that, and require that
anyone who wants this feature propagate it to their process that
starts the container.  I don't really like this.

3. Have an actual nice daemon-based escape hatch.  I'm not quite sure
how to structure it, but I can imagine a daemon (with nnp clear)
issuing a token that can be redeemed within the same userns to,
depending on token type, either clear nnp or to create a userns with
nnp cleared.

But I'm still not convinced that my patch, with the smack issue fixed,
is actually a problem.

>
> If it turns out that we must have the flag, then Smack is
> still missing.  It also refuses to change labels on exec with NNP
> (smack_bprm_creds_for_exec()), but only AppArmor and SELinux have the new
> hook. With your patches, a task labeled "Sandbox" that runs a program
> with SMACK64EXEC "Service" gets -EPERM with NNP, but runs as "Service"
> after CLONE_CLEAR_NNP.

Indeed, good catch.
