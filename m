Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796945999;
	b=Jxr/fNI5XlEwxXXbQPs9SiHGPppjc8xJi7AkoaARcu3XVk88+7VnPAFBkNxM3eZdCCo7
	 oqELa2gn03ud80oYj0Jmy6jAZbaH4n7pVIjwyQWiTkJH3h0LAlsZR5cX5WTY/usWGkQIX
	 19KVCi2rpYvbo7RYnEQSMQ4FTg8f1HUr6QPRG9H0dpxB8NyC/lNqcNaF+g5RbZR3Y0472
	 8J7thbA9O6XjhGlVvTejU5dOtnEZMrTk/Wu7XrNKgO+E059IwNkS/l3pIMvlQFRS6SYZ9
	 5HNOBpkorjb4MFpXVkyQD22oqARy33HktY1hjQVsieSa3vlJ8vjthplv8R+duMTun2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796945999;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WiHcRmN6at929tFZbfGItr1zCBmg3AqkRtBdLF622rI=;
	b=wLrGnUZeZDnDww3Nsvl5m0A/Loo72J13d3RECn2ZbIIcoXTwbDa2v54nVsUonE8PbZSl
	 uAmA1M/xOHShkP0Al9eBdDyep9ZPYTnmiKxrspK7SIOfzDkNRflP2pigk66qvIeEzet+X
	 xaTlAVptPmm7pqLK83wDVOCHWt2Yw2+2tmosKKGmxNoBvtfDfOixb35oKO3rOlgUN+3yy
	 S1SEU99+GEsyOAIb2B+F8ykJLme9/iX/kd7uW0YsA+ObBvQP+BSFmQfd3OYTWuebAYGsn
	 5QPhbwkpLTvam+/5H+kywVMrwf2jRBSyQNOlj1MoLLvMc29DIzn/IJYL2vtSmsUndKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FFj2gR7X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 064B9606A685
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 23:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FFj2gR7X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D83BA1F0092B
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 23:39:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796945998;
	bh=WiHcRmN6at929tFZbfGItr1zCBmg3AqkRtBdLF622rI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=FFj2gR7XtI7uJPefHuopYB/2PRMMHSmSaDx6x7KUl+ELEvwNWY/+r60kbyfAyTRbD
	 O9H2zJBG+4BsmdFk2bb3BpCVWRlZWnVvF/44oEaK174hpf9RAcFi1tiAYghY4mNkFQ
	 l0I3pCSIbIma302hDqS9qfttP4qrIedz19ytnoWfzwYhkADJMWnulADgSpCMFlkVSz
	 0s5R93/tMrryOb3YBuql5JyUbW1AjLFjJmTLUjtjPhmiJNInG6m7rWVhhicXSojPEg
	 JkI9Letnv3yJIdx3uMyI3cFlPdU1jXXRJTrBgEIcHt+26htQ5KLo4Cofq+TKC4jdxw
	 kejIKBPkgsJ8Q==
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5be4fea434bso30536e87.1
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 15:39:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHRqE1jUs2PShZEzeTb8Zi/k8+1x7GfvZzmdcRrc9wO4l/SASlK3P/A0r0AiA6m6cIEYu5UztBQGOM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTwPdUIvm+9knCnxDYvEBBK9v6ISuXOIxa8A81F8SJ3nK3ah3Q
	B4hF5+HLSte/LNUdQGE9EPp2oh+0wsB4dyC6bvfjDD51GzKvQdR/T9WlR0ioXNxkjGlRAbfktpf
	yhG4yM/+3jgw/wkelS9RPYBkEFyuUUtw=
X-Received: by 2002:a05:6512:3b10:b0:5c1:4ede:6fcb with SMTP id
 2adb3069b0e04-5c50739eeabmr33414e87.8.1796945997265; Thu, 10 Dec 2026
 15:39:57 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261015142552.4128028-1-ryan.roberts@arm.com>
 <20261015142552.4128028-10-ryan.roberts@arm.com> <CAD++jLmnVpGm9pG_g777yz6XvbyAgTBCM5moYy=gAeenhjQSEg@mail.gmail.com>
In-Reply-To: <CAD++jLmnVpGm9pG_g777yz6XvbyAgTBCM5moYy=gAeenhjQSEg@mail.gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 00:39:42 +0100
X-Gmail-Original-Message-ID: <CAD++jLnsUEHK4b8+5X4tHru7xdBr30rLSc0OrWeo+7do-ceR_Q@mail.gmail.com>
X-Gm-Features: Aa3M54rsBAhZzji6oE0mr7LwxAtlLUiatNS9rPyMPmQ_GR14ZOs1Z6JbAoOwfBQ
Message-ID: <CAD++jLnsUEHK4b8+5X4tHru7xdBr30rLSc0OrWeo+7do-ceR_Q@mail.gmail.com>
Subject: Re: [RFC PATCH v2 09/15] misc/arm-cla: Add userspace interface
To: Ryan Roberts <ryan.roberts@arm.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arnd Bergmann <arnd@arndb.de>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
	Alex Williamson <alex@shazbot.org>, Jason Gunthorpe <jgg@nvidia.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jean-Philippe Brucker <jpb@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	kvmarm@lists.linux.dev, kvm@vger.kernel.org, devicetree@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org, 
	morten.rasmussen@arm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ryan,

following up on this because I thought about it some and
have something to add.

On Tue, Nov 24, 2026 at 10:40=E2=80=AFPM Linus Walleij <linusw@kernel.org> =
wrote:

> As you mention that this absolutely will not work unless the process
> (task) is tied to the current CPU, this should be verified and enforced.
>
> Obviously the task is running on the CPU it is running on when it
> gets here. What we need to ascertain is that it absolutely cannot migrate=
.
>
> Essentially it needs to execute as a userspace version of a
> CPU-local workqueue or other CPU-bound kernel daemon
> that uses kthread_bind().
>
> You *can* of course pin a process/task to a CPU with
> sched_setaffinity() in userspace and at a minimum this
> chardev should not be allowed to be opened unless the
> process has already done this and the affinity is set to the
> current CPU and the current CPU only.
>
> You want this to be enforced, but userspace does not provide
> a way to irrevocably bind a task to a certain CPU. Interestingly
> the kernel does, PF_NO_SETAFFINITY which is used in
> kthread.c. The only thing (I think) that can affect a task with
> PF_NO_SETAFFINITY is CPU hotplug.
>
> So I suggest that you might want to pursue some syscall
> extention to sched_setaffinity() such that PF_NO_SETAFFINITY
> is set on the process inside the kernel after creation, and then
> cla_file_open() should verify that the affinity is set to the
> current CPU only, and that PF_NO_SETAFFINITY is set.

I realized I have another instance of a similar problem on my
desk: it is apparently perfectly legal to have Cortex-A7 SMP
systems where only one CPU supports hwfpe. The Broadcom
BCM6846 has this.

Now that is a low-end ARM32 system, but it has the same
very issue: if you start an APP using hwfpe on CPU0 it
absolutely must not be migrated to CPU1.

In this case that should be hammered down by the ELF loader
perhaps. But it requires the same very strict pinning mechanism
as you need for your patch series.

Since there exist hardware-dictated usecases that need
"very strict pinning" of tasks, this is something that the kernel
should support and we need to talk to the scheduler people
about this.

Yours,
Linus Walleij
