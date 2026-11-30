Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068313;
	b=a42E9H81aT6Kfk3EyrMinTaKNQ/fdmtLnU9TzoGxkCuZvC34guPCGA0PReBgjgEpJ/T4
	 0+9wn5g57L4nJLTD+bsoim7iLxC+yjlXSifD0qIvWKAqWsLqfcR95ogNNFfbG7gyrfotk
	 /3uwsMMOLJtrryI+8oP+/GQMKnQG00vdIRcSbihmtRoVGL5B5Pk0g+kgZRq/1xUCciIG3
	 om3nmmBDWuNV8tRMhH2kGvq1ImTqlTbkFrLLveBmUN2s8nazxJn4T3xVRbZlwnVsiD35k
	 SA48q9dnCneuuYiakBwz6Ffn9kBkbCvbmAOpkP4tIMS31lvrTYmtQCp60j/fepRuBqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068313;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=MJ8IgvZIgS1T+/j9s9oENK1dqp85rYXI3ME+CiOYvUQ=;
	b=ZjPzbF15BOlUgHGuqzGSia7UUVu57VmRLF+Z4KlMdldKCGtF+f2iM53yGqciseQXDaPP
	 vC0e5mfY9gu/sYV9souhObY6dkXEd7O2T0I+KuKIS5Cjwe5Rn+eDFIYAhlT9gpxrtNM2/
	 SOZVD4fGGbp7jY9BYbLsnJrrRiw8YhMJTQI7EmguZLTI/rOz7qjHPxM3Bi5pQYMKVWnpN
	 EzS80Le34c3uI7mcdPyCNMUXYQZll+MOC5KwTtpmy3UfrL/9FysLVvUn7zshpHJlwpZYw
	 TEUZc3YbC7ePAzcr33e3njoIuGHou3UHynv+HWTR+mNy/n0PkLVbxrAjqV0pE9r0tKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Kx417DUV;
	arc=none smtp.remote-ip=74.125.82.228
Received: from mail-dy1-f228.google.com (mail-dy1-f228.google.com [74.125.82.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED90F606A330
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 19:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED90F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Kx417DUV
Received: by mail-dy1-f228.google.com with SMTP id 5a478bee46e88-386d1859e1cso4988779eec.0
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 11:51:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796068312; x=1796673112;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MJ8IgvZIgS1T+/j9s9oENK1dqp85rYXI3ME+CiOYvUQ=;
        b=AMVZv8waRtO9iiT7be6G+z3fdegNwl7of5wy2xMFXsKcvp6l3DlDlC+GddKuczcTKU
         39C+LrW4QEonO2rAXyrOxXAva1ALFiyqxF5mswr149ldYCKya0KPHwYhttaCwkZfRu2q
         jceMD2PGFJDfCvhD2ZinLLAlRiV76BKrou4+yIJQkp1yDAkngGfax413jYZ4oFEFC3pj
         yVJqowbqGHbPIcjgvPgvad87RvKDA8jCNqp577CKsyGVxrey4m7cyh41BWg/L7rw2OfH
         pX0qZjXhmfvG+5gOsAcXOOc1H8BI2FkXrmHy4HSXZFQQCL6sNdoGoyY+ffHYF9OaysZF
         mk/A==
X-Forwarded-Encrypted: i=1; AL+hErF4DO5dkO338Z0b5pQYrou2bIO4acRrexDWmzCpnSr3R0wACIh0R5A3fp2NbLf1NBGI0NZX1ka69HE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8prHxoc2r0E9U/Th+6BK0oR/S80ezx/o7mNQU2POtief8wR+3c
	+HBEu8BgL2CgAv5okj0um/lrMFCAuXye5hcBe8OwjDvyAkngVN2IWLe0QwBqxL28ZC1EkLLL6l5
	nXNJov7rPa7/bPfelAnyevIf+pCSnEMufbq7263SliaGvH/f4gmNX32I4CZi0wIykU8synlWikt
	xanGgTuHuS8hgDULoxXb760bGBLka/jILyDCsmQ5ZsGkREDjuYwp6LsLpNz0K9lnyV3VmKq+TH5
	KOk4yEldqOa
X-Gm-Gg: AZFdTZcvH7JLvYgdLOi1GkE0OmFvy6cxfsQl2US9lVuyadCdzScEVp4X+6otaMYkXN4
	sdLZdkA5/AeCPEWMv5XtLsbQ9T9Z1TUNcK9iGDcQS8WGOVuis5WM743Cfxeixj+o5cTnoJ2ZYs9
	7AVuY1qx5qVsapJhwA9fLSnDmLbFwP3IBKmmqpjbSNiGtWBGiu8op3XMwUNr61DnCb9T5sYDzQv
	nRiF5wHrF1Z2JZivc5GPJqlekBuxX7MhHdNO1Mn3/MrWa3XGPR2PRJbQ8YHkFWQC8Gw9FfwKGLd
	oiOkbrbPdISjKTyJYg7AC/67WO+POQK/tutOXDsYPGZL6+TQzIbzGRI7lw87b0+yIdzU0yGS2DE
	Xtc7q7fk/3hZepnAY8Oi+15IE2inwyyaIZr2OoeNZfFKs7KRq4IvjfzZBeZfXbVkLeCLjX8Qui+
	4Gs4jocSl+8o/b1adRXgF1bf3/BRPIkazT
X-Received: by 2002:a05:7301:6490:b0:386:9618:309c with SMTP id 5a478bee46e88-386961832eamr33526748eec.22.1796068311524;
        Mon, 30 Nov 2026 11:51:51 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-386c22c9eaasm3576837eec.10.2026.11.30.11.51.50
        for <linux-doc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 11:51:51 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-lf1-f70.google.com with SMTP id 2adb3069b0e04-5c161813a6fso3909887e87.3
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 11:51:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796068309; x=1796673109; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MJ8IgvZIgS1T+/j9s9oENK1dqp85rYXI3ME+CiOYvUQ=;
        b=Kx417DUVCCPCQ/4wNNatwk5ycxtXJLOWvCisKUPI3Icgecv2tCGWhbawpbYEpgIvuf
         BVi49vaV/tG9z6RcCkjNIyVCwqXpdN3kxxPI30KUbazbnoz77qa1eNG5iPKLvRInrk6M
         eX2aEm4U5PDPE8dhUPHMy+mg6rrhkHpS4XQLs=
X-Forwarded-Encrypted: i=1; AL+hErFe1xLGUS+57Mt3fIdb5Dvoh4dxAzwmKfpatZgXQILmaGUgfjioybP0XILKAVLDtxt8S3nHP25upmA=@vger.kernel.org
X-Received: by 2002:a05:6512:3baa:b0:5c0:169:2787 with SMTP id 2adb3069b0e04-5c1bc806f97mr10270192e87.14.1796068308498;
        Mon, 30 Nov 2026 11:51:48 -0800 (PST)
X-Received: by 2002:a05:6512:3baa:b0:5c0:169:2787 with SMTP id
 2adb3069b0e04-5c1bc806f97mr10270149e87.14.1796068307994; Mon, 30 Nov 2026
 11:51:47 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127152730.99319-1-dwmw2@infradead.org> <20261127152730.99319-3-dwmw2@infradead.org>
 <CABQX2QOCgjK6iBWhetqYELxecJVERUp9=2k3aCeXeH4e+2QcCA@mail.gmail.com> <f8048aeb500567332c8b434bc695996eca764dc9.camel@infradead.org>
In-Reply-To: <f8048aeb500567332c8b434bc695996eca764dc9.camel@infradead.org>
From: Zack Rusin <zack.rusin@broadcom.com>
Date: Mon, 30 Nov 2026 14:51:35 -0500
X-Gm-Features: Aa3M54oGO3Viar70BzIpiaR74F-bM1DiCTYwHcSc9jhw41TZLAJ-QEQbX8Zo5mE
Message-ID: <CABQX2QPxMBJ6jT6t+sWOZCyia-fNaBf2YnEubr_=x97QCo6ngQ@mail.gmail.com>
Subject: Re: [PATCH v3 02/15] KVM: Define what completing an exit does with
 its instruction
To: David Woodhouse <dwmw2@infradead.org>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-hyperv@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, Paolo Bonzini <pbonzini@redhat.com>, 
	Sean Christopherson <seanjc@google.com>, Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Marcelo Tosatti <mtosatti@redhat.com>, Joerg Roedel <joro@8bytes.org>, 
	Tom Lendacky <thomas.lendacky@amd.com>, 
	James Bottomley <James.Bottomley@hansenpartnership.com>, 
	Thara Gopinath <tgopinath@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
	Michael Kelley <mhklinux@outlook.com>, Nicolas Saenz Julienne <nsaenz@amazon.com>, 
	Nikolas Wipper <nik.wipper@gmx.de>, Mushahid Hussain <hmushi@amazon.co.uk>, 
	Sriram Nambakam <snambakam@linux.microsoft.com>, Doug Covelli <doug.covelli@broadcom.com>, 
	Jim Mattson <jmattson@google.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H . Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Paul Durrant <paul@xen.org>, Xin Li <xin@zytor.com>, 
	Francesco Lavra <flavra@baylibre.com>, =?UTF-8?B?UmFkaW0gS3LEjW3DocWZ?= <rkrcmar@ventanamicro.com>, 
	Liran Alon <liran.alon@oracle.com>, Arbel Moshe <arbel.moshe@oracle.com>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="00000000000090051e066183bd72"

--00000000000090051e066183bd72
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 1:42=E2=80=AFPM David Woodhouse <dwmw2@infradead.or=
g> wrote:
> On Mon, 2026-11-30 at 12:23 -0500, Zack Rusin wrote:
> > On Fri, Nov 27, 2026 at 10:27=E2=80=AFAM David Woodhouse <dwmw2@infrade=
ad.org> wrote:
> > >
> > > From: David Woodhouse <dwmw@amazon.co.uk>
> > >
> > > The KVM_RUN after an exit which left an instruction to complete retir=
es
> > > that instruction.  Only MSR exits offer anything else: their 'error'
> > > byte asks for #GP instead.
> > >
> > > Define one set of values for such exits: complete the instruction,
> > > inject #GP or #UD at it, or do nothing and resume the guest as
> > > userspace left it.  Add the x86 helper which acts on them; a guest wi=
th
> > > protected state can only have the instruction completed.  No exit tak=
es
> > > them yet.
> > >
> > > Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
> > > ---
> > >  Documentation/virt/kvm/api.rst | 50 ++++++++++++++++++++++++++++++++=
++
> > >  arch/x86/kvm/x86.h             | 32 ++++++++++++++++++++++
> > >  include/uapi/linux/kvm.h       |  9 ++++++
> > >  3 files changed, 91 insertions(+)
> > >
> > > diff --git a/Documentation/virt/kvm/api.rst b/Documentation/virt/kvm/=
api.rst
> > > index e95c9cda085d..d15dddd79e5b 100644
> > > --- a/Documentation/virt/kvm/api.rst
> > > +++ b/Documentation/virt/kvm/api.rst
> > > @@ -6976,6 +6976,56 @@ to the byte array.
> > >        to complete pending operations without allowing any further in=
structions
> > >        to be executed.
> > >
> > > +.. _kvm_insn_action:
> > > +
> > > +Some exits which need completion let userspace choose what the
> > > +completion does with the guest instruction that caused the exit.  Th=
eir
> > > +descriptions say which field takes the choice, and when.  The values=
 are
> > > +the same for all of them::
> > > +
> > > +  #define KVM_INSN_COMPLETE    0
> > > +  #define KVM_INSN_GP          1
> > > +  #define KVM_INSN_UD          2
> > > +  #define KVM_INSN_RESUME      3
> > > +
> > > +KVM_INSN_COMPLETE
> > > +  The instruction completes: KVM writes its result, if it has one, a=
nd
> > > +  retires it, i.e. moves RIP past it, clears RFLAGS.RF and the inter=
rupt
> > > +  shadow, and honours single-stepping.  KVM sets the field to this. =
 RIP
> > > +  must still point at the instruction, and RFLAGS be as the exit lef=
t
> > > +  it: userspace which changes either retires the instruction itself,
> > > +  with KVM_INSN_RESUME.
> >
> > Our userspace returns arithmetic flags as part of the hypercall
> > result: a successful VMware hypercall through VMCALL returns with them
> > cleared.  Could KVM_INSN_COMPLETE allow userspace to update the
> > arithmetic flags that an exit defines as outputs?
>
> Yes, I suppose so. Although I think we're inconsistent about that,
> aren't we? For most exits kvm_skip_emulated_instruction() will consume
> what userspace sets, but if the exit is raised from the *emulator* it
> doesn't. Should we fix the latter? Or just keep quiet about it and let
> it continue to be inconsistent?

Right, I'm not exactly on home turf here but it seems to me that when
KVM completes an emulated MSR or register-write exit, it writes back
the decoded next RIP and the emulator's saved RFLAGS. Neither exit
defines arithmetic flags as outputs, and the hypercall exits don't use
that path, so I'd leave the emulator alone here.

> I think I can fix the Hyper-V exit to check the RIP, perhaps only under
> the new CAP as it's strictly an API change?

Gating the RIP check on KVM_HYPERV_HCALL_RET makes sense to me. If
userspace moves RIP today, VMX advances the new RIP by the instruction
length, while SVM can use the NextRIP saved at the exit.  KVM still
writes the hypercall result on both.

> > > +
> > > +KVM_INSN_GP, KVM_INSN_UD
> > > +  The instruction faults: KVM injects #GP with a zero error code, or
> > > +  #UD, and RIP stays at the instruction.  Every exit which takes the=
se
> > > +  values takes both; userspace chooses the one which the CPU would r=
aise
> > > +  for the instruction.
> > > +
> > > +KVM_INSN_RESUME
> > > +  KVM does nothing for the instruction.  It writes no result and inj=
ects
> > > +  nothing, and the guest resumes from its state as userspace left it=
.
> > > +  The instruction has not retired, so the interrupt shadow and RFLAG=
S.RF
> > > +  stay as they are and no single-step trap is raised, neither a #DB =
for
> > > +  the guest nor KVM_EXIT_DEBUG.  What the guest sees is up to usersp=
ace:
> > > +
> > > +  - with an exception queued by KVM_SET_VCPU_EVENTS, the guest takes=
 the
> > > +    exception at the instruction;
> >
> > One thing I'd mention is that queuing a pending exception requires
> > enabling KVM_CAP_EXCEPTION_PAYLOAD and setting
> > KVM_VCPUEVENT_VALID_PAYLOAD.  afaict later KVM_SET_REGS clears the
> > pending exception, so userspace has to write the registers first, or
> > mark REGS and EVENTS dirty on the same KVM_RUN.
>
> Makes sense. How about this:
> https://git.infradead.org/users/dwmw2/linux.git/blob/exit-insn-v4:/Docume=
ntation/virt/kvm/api.rst#l7075

Looks great, thanks. Just wondering now, should we also mention that
exception.pending requires enabling KVM_CAP_EXCEPTION_PAYLOAD and
setting KVM_VCPUEVENT_VALID_PAYLOAD or is that obvious?

z

--00000000000090051e066183bd72
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
xdExxGNLq9uxbP924CHmyEC4CbxC51I9mrAXPS9lHdlU6xAddGvOsgF70Bl9qdvgqAzj1EpTpjqu
U64W+0sU72yqJX/gmuisptReYZIRQz6Pycuv0o1F6x8Q1ZABN/MYRSNGjuoNo4dwWnjiLlAUUBBs
/2Rq/kW1NPtxWyYb2m/6a9T+JXOO4EG9g65Va3bk1hg6QDZhrL1jSlov0AjpAl3PYyONtYcNPfvS
QOAqrLQIhWcCl/shEIMZ1qxZlnYGH4cCAwEAAaOCAdswggHXMA4GA1UdDwEB/wQEAwIFoDAMBgNV
HRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDovL3NlY3VyZS5n
bG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5BggrBgEFBQcwAYYt
aHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUGA1UdIAReMFww
CQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUFBwIBFiZodHRw
czovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDagNKAyhjBodHRw
Oi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwIgYDVR0RBBswGYEX
emFjay5ydXNpbkBicm9hZGNvbS5jb20wEwYDVR0lBAwwCgYIKwYBBQUHAwQwHwYDVR0jBBgwFoAU
ACk2nlx6ug+vLVAt26AjhRiwoJIwHQYDVR0OBBYEFI+Az1XxL634aylecqemNI8B3e1QMA0GCSqG
SIb3DQEBCwUAA4ICAQCnVvUwRitxjbMAX/hy7ILE7exPOp91wk6BPgeQ33wyzdNUH87fGgWfp9e5
QseH4a6v+1k/d/UfSZnAmaQ02+/l9iqVqPxU8UN+DCcajAOXFUUDgT/04Klk+ZyaaK9XP+I/qdeC
0vOrZoBIOeVrjknPk+H3Vibtgz5TZgf1VVkzYVSbtxzgFmb+qnuGX3uF5gCxLpUzveLjzVxUcQRi
140uDh2gT6r7wD85MiSP4NWzwyBoCiGoecapUSOGBmIH8OLPeFNSu0tm9oMTdmP9pRd1U8vJ8KXi
HEK2s+G90bCBWKbDUYIPtNEGaNbYHR+39bfkhKh5MW7QcjY8Lps1AMg6o57ZpUzKoBaQvJDSapDE
CxGWyl+LhwqayNSyN2YJ9xdfJ/px9KWz5aQck3pcn6Btf2knvlsBwup/Bd4U1WGPtvaalI6EqTlB
5PjUxGUky8Z9HPhrAxmgC7RVpUQfyCeUboYBlq/w+ZF+bW0R65ITuJ9FLcpfvS78Byfe4k0bBnJl
SNd/GwH7Eum7lKVRYQfV6r6kBfOCH1KcOboYxFZzGGvijaPBSZK5tajkpnccTtuYB+rAqwhcSHJG
acn3OxGYi9WPM3V3cyH7C54e0tCDhade9Igbt9wJiaoGF8lUxa7fi13bsQXD2DXxoKNDBLD1skfa
ud69Jmnvttt7sZyhhzGCAlcwggJTAgEBMGIwUjELMAkGA1UEBhMCQkUxGTAXBgNVBAoTEEdsb2Jh
bFNpZ24gbnYtc2ExKDAmBgNVBAMTH0dsb2JhbFNpZ24gR0NDIFI2IFNNSU1FIENBIDIwMjMCDCqU
2SIMuM8/fjS+izANBglghkgBZQMEAgEFAKCBxzAvBgkqhkiG9w0BCQQxIgQgLSSru7Z25cZrHLAP
wGVEYsrUz77qBW5NC4ZVnqfLsAMwGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEHATAcBgkqhkiG9w0B
CQUxDxcNMjYxMTMwMTk1MTQ5WjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFlAwQBKjALBglghkgB
ZQMEARYwCwYJYIZIAWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzALBglghkgBZQMEAgEw
DQYJKoZIhvcNAQEBBQAEggEAK5nwTMfk73eY4fz9Nh31ubg18opLFSk3bxz9WQyH52Vf0OOHrJgt
VlU2c5Vj1FFCPNKVW/4MDWdfK0O/UlFzBy7jJ6vdQ2gZ48JBGwyco2wCKw1Rv/CusagWRWwow/PW
7e+XXh94ttEh2aibwn6ihokBVnf+18Rd8x2MAxelRQyMuNj4OCiO4+VyVZ+EpEyUwedelnQ/V8i5
Qd06ZMyDXHA4gA8T0wIMQoZkwkl9Dsj5qyK0YpW05jpXMLwQmZyO9mRJ5EGXht4DYXVfs35fH2qh
r7wx4WShEyGtUdQpv0k2e6jmvIltgOyzF/PXdlqj722ADFO8iBazE3HmSWdFpw==
--00000000000090051e066183bd72--
