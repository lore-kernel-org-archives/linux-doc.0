Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797705979;
	b=s/6aqdu8qjOHhFZP3obNAGMsNdtHN/2AdXXe2dRjR4Z+ZSUq5TQAQ2oV+lqPAC2P3Y8E
	 arGg8jXxvrjZU3Tdz8Ex5Ipuw0ek9g/WEDvp0bMVFtR7f5j7JDKTNKFV7iBDqunUWBTXH
	 FLlvpzBI5ljCBQA/att69cTNjXEJBhrsx7i2gGPD/O9NBEV32uTPp31vpQqF5UsKfHrGQ
	 tndU0oFJUZ5u/YRz8HTPGzci2bGMC0I7hpNLw+NTycB0iSDmMzlHgheh7UUNQbWEjWkE4
	 wHPSYF/6hOz+Abm7kfiRiIldmtpyF1oiEQUjeJ91UdNYKmrIab5rTg2QSI9adJtifhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797705979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JLZrvK/+A5zUpi3G0VvLJGH4phHpJDP2tNLQnWf79bM=;
	b=gcYXC/jDuR6ca3lkOyzPKB2XZG0C8N87AlzaYA/q6E7L2WavSJdy8qr6VXhKpnexJD9H
	 8uaObcTat56zx18Dsf2aU7PL3J8C5PQdE169M8J28XZ4uhw+20hKZIqNbwjtQ6p79l/yT
	 y4HeCmsThRT+Gt0Aw4t9MXwLmY9eWj6kOvXJz4lCoWOnq4jn6kXhnFlveV5W/F/wpy8Q9
	 O5sAm993PeQ7sIE/Oz4ulz0SkXe5SfhvdFbCSGTAI85XRnjDG1Fx4DXvpVSwOXnw7Cwxf
	 BOLc9gkxzMDGaFbUQ9ZqOez7abyMrOYYE7e9LfE2p+UVe7NEH8qxYHEEG0mgr+mdx6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="Cix/k1zg";
	arc=fail smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5383606A333
	for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 18:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5383606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Cix/k1zg
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c39cf38c31so1913291e87.3
        for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 10:46:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797705977; cv=none;
        d=google.com; s=arc-20260327;
        b=YvTf/m+d1aZh9MnyI+mRQ/s4MlcSPfsZqcsgmsm2jknkq+2szc3A2dsupBV0WkxdNd
         gCWFT3hgpwZkiB2lWnQQhJlRtR/jS8MWABh1B6nKyIwHUsLSwA616GQcXeco1eraw6aB
         6641uyqV41wEcbkoPt7OSto4OoZUe3gx/0Gxwv6XPD7SmVqbTZmDysmIVuJPXLPnX4WV
         GGW+lq4esLNWA0VVVA0Rw2XctGl4R3nyBtd/lx4yyqLlLLkhiP3YZSg6eec48UZ3azZ5
         vk/zs4ejsMAdj8JdD94t8A9HsZY2YSzxr5qMgjzDcvJAaD/u7ooFjbJWcCqUjHKFpsKV
         PTYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JLZrvK/+A5zUpi3G0VvLJGH4phHpJDP2tNLQnWf79bM=;
        fh=52CMIuoA798lEX++E4VUQlphMaoXdxduZ+YWaRgFJhU=;
        b=UKVrV0+lFeAhROBCvBIQBLEVSIU8zY3+M4pfPQe8MalBNoRz7dfri8nexcsjPI24jq
         Lr7+ewlwX9fBVOQWsF4aK/ayykJVxfqkAni6WBzgYUlRJo9gYDU60g13Gekpgefboqya
         DL3lHVkhF4fS8aXDMNyr723s72n9KaGeAiDAecNz+isGtfKFhgia7sQneojl3Rf8St+M
         jayUsBvCSpnDBpt5y6RFj1bXcQEi+NI4tOXxCgQved3vjswHejLOFFBYUgvQR77qnkK9
         RO2lzC4kPjRf74YNWK6a8uaCMpddRgAgxpJOztxRL2SfwLssV64DezckjTFasUHGy6IT
         O/TA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1797705977; x=1798310777; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JLZrvK/+A5zUpi3G0VvLJGH4phHpJDP2tNLQnWf79bM=;
        b=Cix/k1zgZspKgYJ3FdkKh8RiXm0PyaOXou0EGXvFkD6qwjPjcE6vS56EHMp0izWrk5
         vLgyPdqP0xuUXBKgE+a4XcvDPZ1Tov+Qi2C1jfffi74u3KxlQ7nsgHEI9oKNTMz8NZGZ
         6wJSrBGu0Cx2qDBq4KuW5Kqs3yePrtUq3s+rqgYhe0VG8kCxPXaNwGLx1ZEX4J+RdhU9
         oQgQPm3M6PvMBGwj0Eifu1YbAASypR9fpn8JMkwuApUyLys9Dt6/HlQZIVSjatzxT6pw
         nEShI4jZtwi+9PPmOcEc2UWY6FJ7TNMNsB2m+/fipWCxiHUmeoPgoPUKl1Cb9YBAYKJR
         lmKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797705977; x=1798310777;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JLZrvK/+A5zUpi3G0VvLJGH4phHpJDP2tNLQnWf79bM=;
        b=YpdnBjuRDSCt8uGngY//oMoIKh756S44Cl+wUnsqWQH0PdBLPOBrCU7sYOikTG/kNA
         e56oCjaAzavm9zh8yFdzsnAzHrHTfAMZGKsjwuMkhdVU02PhcbRJQr6o3Kr4gpHQgcpk
         xdyacucFU3et9jnnRQ/BsyIxoDer6KfSRH5nu3o7H9KST3GKehmYB2HpiRNpNmqN1yUr
         3VvOuFW52czF1iue2RVDXGOchjP4Ho4Qn/LcPVnrL3G0d3SryMkUiJPKFT9qTc5KM+bU
         ijovmviWM32a1ZB5oiU4misxQH+v58Obqih4dIsqBbi7A3E+pph883qwwPX1zxHA7iSq
         PeCQ==
X-Forwarded-Encrypted: i=1; AL+hErF1ph/XmQcd32SC7OAGPAUK0meIdq+K0UxXfMO7TzX09Bc+moEFA7W6fwwZ1MVkio0AjusY8Aaj2vw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwXkSWEW6H005I8cvT5axIKNF/7vbtmHPC1qovjncYNt4c2/+c
	H8tUB/5sfE8AY3QWNgBlvlFQT8OU9uvPwxdr+wlpb6eSbNsgEu5goVfJHvg5q/jR2nz2UWP53v/
	aYveNHpRskCRjvbiLxBRYV9MvZqFdWwqBY2QYj2gO
X-Gm-Gg: AZFdTZeFyXoHmXvaTBYhpEbhl90t/P/F1TP7Ut2gqxAuZPN5LoGAFK5p8QVMiZDsowC
	dDxeetpd/VHFpaqy1R8zhSBEKlQbFDcMcc+BAott9rmUrQ5kIFOy6VXO/q5/HnxtTOQUa7/4mOA
	IOvIRdpA/NZD+kmTFgTaIFsioNsa4vtHNYLW3TmzOqvPTyV6zAfTfQsuEchVxtHzhUH3uBk/hZI
	t8gvw76EANq5qd4YPmDqv93U/J0rcqTUp1W3fO6UfE2hG7RJDNylUVDyNJeDD+a/wXGkV0ckEkI
	Us1Belh4HPiRTZetp2DFPqu6704rOlaOagKjuBJLOrCpFWOgwe+jrG6P+fDLW0UiL3HwtEU/qXe
	JraSXp5gtpUbI7UNAcxwm4BX8okOABxUrb4F6q+fymosU+76+95F5Ysg=
X-Received: by 2002:a05:6512:3a87:b0:5c5:5c16:db84 with SMTP id
 2adb3069b0e04-5c580a0cb2cmr470525e87.10.1797705976594; Sat, 19 Dec 2026
 10:46:16 -0800 (PST)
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
 <1797613639.94342a57146408d7@kernel.org> <CALCETrUbmDupjCDdCOAXYoOShnkygZu0zpWM0zfQa5+F8OVi9g@mail.gmail.com>
 <1797617882.e1a12170592c97ac@kernel.org>
In-Reply-To: <1797617882.e1a12170592c97ac@kernel.org>
From: Andy Lutomirski <luto@amacapital.net>
Date: Sat, 19 Dec 2026 10:46:05 -0800
X-Gm-Features: Aa3M54oiUfucSXUsPVqN6_WFiFppeSDe_F8zDqjCV5sePv-v2tSkSyHVu-V7w3c
Message-ID: <CALCETrUK3=i1cpdDyUFYNoP4te=uqGnWbjEVrGT3hn6P09tpOQ@mail.gmail.com>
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

On Fri, Dec 18, 2026 at 10:58=E2=80=AFAM Kees Cook <kees@kernel.org> wrote:
>
> I think you're right about the hooks. NNP needs them because an LSM polic=
y
> may rely on it, but nobody can rely on a new flag that's documented to
> go away with the next user namespace.
>
> I'd want two things from it:
>
> - A name and a prctl() of its own, so that nobody takes it for NNP by
>   mistake. PR_GET_NO_NEW_PRIVS and "NoNewPrivs:" in /proc/$pid/status
>   would keep reporting only NNP.
> - It doesn't count where we ask for NNP today, as in seccomp, Landlock,
>   and io_uring.

I think this latter one may almost completely defeat the purpose.

I thought about all this yesterday and overnight, and here's a sort of
philosophical answer in the form of a counterfactual scenario:

Suppose we we back in time (or had enormous staffing or, um, enormous
LLM resources) and we designed a spiritually Linux-like system from
scratch.  And we wanted to get the security model right, remembering
all the lessons from the last few decades.  I bet we would settle on
something where exec (or spawn) just starts a process and does nothing
that that a process couldn't do itself.  The evolution of a task's
permissions would be strictly downwards except to the extent that
another service actually hands it a capability.

IOW the result would look like L4 or Fuscia or even Windows :)

And any task would be able to ptrace its children or seccomp them or
run them with full syscall interception freely with no interaction
with the system's security policy at all.  (Okay, if we went back in
time, the debugging API would not even slightly resemble ptrace.)

And the system would have /dev/kvm or something like it, and it could
run a whole little bubble that runs actual Linux, because we brought
all of Linux and Github etc through our time machine, and doing this
is useful.  And, inside the bubble, no_new_privs starts out as zero
(because that's how Linux works), and ptrace has all of its warts,
etc.

And it would be really useful to run non-VM containers, even
containers that work *exactly* like today's Linux, because, again,
there are terabytes of useful software that want this.  And the outer
system is enlightened and even formally proven correctly implemented,
so completely unprivileged outer tasks can run a little bubble inside.
(Unless their parent turned this off via seccomp or whatever.)

And here we have a choice to make.  In the outer system, we would have
a fully strict rule that there is no such thing as privilege elevation
on exec.  (It wouldn't be controllable -- this hypothetical outer
system would simply not *have* file caps or setuid bits or even LSM
labels that are consulted on exec for any purpose than asking for
permission to read/exec the file in the first place.)  But: to the
extent that the outer kernel views the inner tasks as tasks at all,
and to the extent that the outer kernel implements exec for the inner
tasks, what does the kernel do when an inner task calls exec on a
setuid root program?

I think the correct answer is that the outer kernel should honor that
setuid root within the scope of the little bubble it's in.  And that's
what my patches try to do.  Modulo the obnoxious LSM interaction,
since we don't actually live in greenfield paradise.

--Andy
