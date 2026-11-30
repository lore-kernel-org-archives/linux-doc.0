Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059410;
	b=WdYqs0cQl9kSpczK4yY0u2N3RO5uU88NQbeCEiWgoyCycSIv2nj8ojTIR0yANhWbl69i
	 yRxELmbtJOaAv4dIF0btyEvADUUOdSAmne+05MCZKjn1lgPks3DtdLptmAIe4Cb90yy+6
	 V6V9AebLB2yRRDRT8SLLNBX0eORkUQDOMihblOxKT6iyz8EeNi8eNAtz/0wsQcvKBPwJT
	 QpC1yOx67cHKoYaa6fXoGd+vvpNhNLJ5pSUfD9dXKo/V6ekWImW79xCaD35QkLV+qHBac
	 EbFTVHY2lx0e2rHUVGcyoLUffxqtR1IWbzC5d/Plos4HNjzlbARkn0eL03lpz7+2wSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059410;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=idAkOwvWNB2Qzr8rlXw8frNuFXogiLb/PGplwvGScBY=;
	b=FfNUp5mPbApRkSoxOD1WIJno4qzMwaYKffeVkXGL3Vgflpp4PhAfS9CVGt9x0U5ZOs/Z
	 xdL+dCjZUfqTqQIOuQY26BanbI247M4udC/V8QLrP11JgFX9jwtQ0rOr/ewgmdTVsyBq7
	 IVhyC38D+R2LdpD4o25lQRiSaFVc2Pc6toDDE/V0Y7YdaVureeHzJ4IYIOL7tKzzd5cxd
	 x9P165pcivzbd3FpvMEo/Y396cYV515215ESsEY18bK34T2na4TxZFPXUBdUt23HTjuPA
	 /nihNNC9DmUdcVDL9u3L9bzUCUfbpCs8lVwNTUw0nEvKORlrphb9bLTdF97DBCzrPBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Knxhi4Gc;
	arc=none smtp.remote-ip=209.85.214.228
Received: from mail-pl1-f228.google.com (mail-pl1-f228.google.com [209.85.214.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FD64606A320
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 17:23:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FD64606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Knxhi4Gc
Received: by mail-pl1-f228.google.com with SMTP id d9443c01a7336-2f0481b35c9so62134125ad.0
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 09:23:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059408; x=1796664208;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=idAkOwvWNB2Qzr8rlXw8frNuFXogiLb/PGplwvGScBY=;
        b=2mDyHD+amUsZ6GLZCrbbX1IUNTXP304Szbp9/+/vveg8hxBMKMfeo08RqXXKniADTo
         X/RGjRY7F9LaJzi6+SVZENNYFZBNG1GjtJnQbCFRSXZMXorMowYwIvU8OKyt2Yp0UNx0
         e7Jd5giut85/C+4ditaKwUFM+Bi5NbciGNetqT8ParNjYMUc1opXLnXixhYNm7DGMEAf
         kAz6Qoav9pyDGV0uenj9NvulHbPp5gFUTLbp247eQCHdwB7W75XI96UODKBH2BEPeuXZ
         zipZbWX6r5lRoe/X2DIoWgK9mUlp/YOZIXbDzgHLnJddp7RC9bU392E8i1xuJd9O2Y1k
         1hmw==
X-Forwarded-Encrypted: i=1; AL+hErFkUhV+iDlicFSwbXWNM+MmIt0htiBYl/Y5qMZOr59ZcvjhEGJ0BCkDYzt88uE6OWJyr5lJNKWgXAQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9W4A6Ed/IojVyA1stBMDfGSO8aRc2iqVLzTDQDmzCmTVf+VhYt
	/PbwKBV1CQIkVXUVLcQoLDWe0OOaxHus1YYSMD44Q66NX9+wcOzDwgOnu5bR+7VI0RQ46FSbqz4
	1JhY6UgegDbUMmKMEeUK7weciGGPlUnzZ3n1uW4sxRtafF6ENXAPgCu0X17TpPFZUeKQOGfjYF2
	wZ9T0y2ZAryNwAjLUlQuRNyrkghGGT7tOnriAAdvf8luqKkcCIxVKSCq8FXsLjo/nwT11AxEPl/
	NmlLsPmDmE8
X-Gm-Gg: AZFdTZeXLiCJqrZP5DltusL1vPvqmWpj2DGf1ELpNO4VbqmR93nW+KO6sJt5zKPPK5Q
	EKcXxTHbfJEz4A84hkRsG9QWM46vQkQFpMks0c3oHl2bY9mjStKaCqm8vfB6dDqj6MSqNXBYHwj
	r9TflT5gAcLC6hsNT1I/cdQO3SbKRIbYXnoquM9Ck1xEXM7PW9bAVWYRPImHRiIyP7Nk1eIfKve
	mcML4lrHDNpDCcskkESfa+WR+hy7UHoVJ2VO0vZMzyCYLrim3h5L0/9ZAQr+M2QoCIpkgiU7R3D
	aWx/KEVBMtaxk0WUZYIpfkxG55HDGGKVAHHEDUTQ6y2jD3wwo2r+o4odcVNNDw3+YMaX+xbw1JR
	XSGlZKJ7YKOZGlhdc9/aKZeRKgNRYqhkhXZIFTG9hnjFDN/lLO3BdQV4x4XGayQt3icqWU7IlSv
	zeuQMUpQ2pv7camOEhFqQokR16AAAEAvvT8zI=
X-Received: by 2002:a17:903:acb:b0:2f0:25ea:8fb7 with SMTP id d9443c01a7336-2f03f0c19f1mr327069685ad.3.1796059408197;
        Mon, 30 Nov 2026 09:23:28 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 41be03b00d2f7-cde6d011c43sm222425a12.21.2026.11.30.09.23.27
        for <linux-doc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 09:23:28 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-lf1-f69.google.com with SMTP id 2adb3069b0e04-5c319d442b6so3415868e87.3
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 09:23:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796059406; x=1796664206; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=idAkOwvWNB2Qzr8rlXw8frNuFXogiLb/PGplwvGScBY=;
        b=Knxhi4Gcf4fyfo8xmh4Ya3D1VLVIE03WFErFAFlTukmlWlH5Pa/wsMEOh0U9Iam7Rs
         K4aQGsem1L5oxu156pxPZhyDjftBCAPoPWkK7PwHM79SjSBHPiAb0c2NeoG5zrC9awrE
         7iKT6pVLaHPPZc48BJRjz/CJ7gphokMGNtJys=
X-Forwarded-Encrypted: i=1; AL+hErHxwtgVYkoAwvcQm45otWLgmI4F7/jaPfrHfeat4uvybPn4oQHb/mu4LpDBOd5MGCaayFVy/mfzeLM=@vger.kernel.org
X-Received: by 2002:a05:6512:401c:b0:5bf:cf80:dfd8 with SMTP id 2adb3069b0e04-5c1bc7bd74bmr10865726e87.23.1796059405672;
        Mon, 30 Nov 2026 09:23:25 -0800 (PST)
X-Received: by 2002:a05:6512:401c:b0:5bf:cf80:dfd8 with SMTP id
 2adb3069b0e04-5c1bc7bd74bmr10865701e87.23.1796059405145; Mon, 30 Nov 2026
 09:23:25 -0800 (PST)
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
In-Reply-To: <20261127152730.99319-3-dwmw2@infradead.org>
From: Zack Rusin <zack.rusin@broadcom.com>
Date: Mon, 30 Nov 2026 12:23:11 -0500
X-Gm-Features: Aa3M54pVa9oOdQFimRGAJXZSMDHqKt8j1pFWXYwwZdPecHTTKGB95zG7oMvGmk4
Message-ID: <CABQX2QOCgjK6iBWhetqYELxecJVERUp9=2k3aCeXeH4e+2QcCA@mail.gmail.com>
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
	Liran Alon <liran.alon@oracle.com>, Arbel Moshe <arbel.moshe@oracle.com>, 
	David Woodhouse <dwmw@amazon.co.uk>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000e497ad066181aa62"

--000000000000e497ad066181aa62
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 10:27=E2=80=AFAM David Woodhouse <dwmw2@infradead.o=
rg> wrote:
>
> From: David Woodhouse <dwmw@amazon.co.uk>
>
> The KVM_RUN after an exit which left an instruction to complete retires
> that instruction.  Only MSR exits offer anything else: their 'error'
> byte asks for #GP instead.
>
> Define one set of values for such exits: complete the instruction,
> inject #GP or #UD at it, or do nothing and resume the guest as
> userspace left it.  Add the x86 helper which acts on them; a guest with
> protected state can only have the instruction completed.  No exit takes
> them yet.
>
> Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
> ---
>  Documentation/virt/kvm/api.rst | 50 ++++++++++++++++++++++++++++++++++
>  arch/x86/kvm/x86.h             | 32 ++++++++++++++++++++++
>  include/uapi/linux/kvm.h       |  9 ++++++
>  3 files changed, 91 insertions(+)
>
> diff --git a/Documentation/virt/kvm/api.rst b/Documentation/virt/kvm/api.=
rst
> index e95c9cda085d..d15dddd79e5b 100644
> --- a/Documentation/virt/kvm/api.rst
> +++ b/Documentation/virt/kvm/api.rst
> @@ -6976,6 +6976,56 @@ to the byte array.
>        to complete pending operations without allowing any further instru=
ctions
>        to be executed.
>
> +.. _kvm_insn_action:
> +
> +Some exits which need completion let userspace choose what the
> +completion does with the guest instruction that caused the exit.  Their
> +descriptions say which field takes the choice, and when.  The values are
> +the same for all of them::
> +
> +  #define KVM_INSN_COMPLETE    0
> +  #define KVM_INSN_GP          1
> +  #define KVM_INSN_UD          2
> +  #define KVM_INSN_RESUME      3
> +
> +KVM_INSN_COMPLETE
> +  The instruction completes: KVM writes its result, if it has one, and
> +  retires it, i.e. moves RIP past it, clears RFLAGS.RF and the interrupt
> +  shadow, and honours single-stepping.  KVM sets the field to this.  RIP
> +  must still point at the instruction, and RFLAGS be as the exit left
> +  it: userspace which changes either retires the instruction itself,
> +  with KVM_INSN_RESUME.

Our userspace returns arithmetic flags as part of the hypercall
result: a successful VMware hypercall through VMCALL returns with them
cleared.  Could KVM_INSN_COMPLETE allow userspace to update the
arithmetic flags that an exit defines as outputs?

> +
> +KVM_INSN_GP, KVM_INSN_UD
> +  The instruction faults: KVM injects #GP with a zero error code, or
> +  #UD, and RIP stays at the instruction.  Every exit which takes these
> +  values takes both; userspace chooses the one which the CPU would raise
> +  for the instruction.
> +
> +KVM_INSN_RESUME
> +  KVM does nothing for the instruction.  It writes no result and injects
> +  nothing, and the guest resumes from its state as userspace left it.
> +  The instruction has not retired, so the interrupt shadow and RFLAGS.RF
> +  stay as they are and no single-step trap is raised, neither a #DB for
> +  the guest nor KVM_EXIT_DEBUG.  What the guest sees is up to userspace:
> +
> +  - with an exception queued by KVM_SET_VCPU_EVENTS, the guest takes the
> +    exception at the instruction;

One thing I'd mention is that queuing a pending exception requires
enabling KVM_CAP_EXCEPTION_PAYLOAD and setting
KVM_VCPUEVENT_VALID_PAYLOAD.  afaict later KVM_SET_REGS clears the
pending exception, so userspace has to write the registers first, or
mark REGS and EVENTS dirty on the same KVM_RUN.

z

--000000000000e497ad066181aa62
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
2SIMuM8/fjS+izANBglghkgBZQMEAgEFAKCBxzAvBgkqhkiG9w0BCQQxIgQg0JuQfWVwIDYNy7bn
AlXQNT9cUQioT5dEEK5C71OTZ6AwGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEHATAcBgkqhkiG9w0B
CQUxDxcNMjYxMTMwMTcyMzI2WjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFlAwQBKjALBglghkgB
ZQMEARYwCwYJYIZIAWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzALBglghkgBZQMEAgEw
DQYJKoZIhvcNAQEBBQAEggEAzKYnL14mEssPPDE/eEQEevOSCZ4DlKWT9kLttSNUJclqr0obt5RJ
5/y4vDjtfCgNgwbqhdJsBtalowywI6XGrNKUT3zkv4i9KPvUrPpOtsygZzsSfxAAEHcWkXQikaNq
kl5OB/NaMJgVfMF5f2iJsCJiWEkRM+tFzMnGxnBpRevOlbGhPodFLNARvQzwLsJL4bS5KBYf66fN
JDIbv+cgrhj9WUqnXEGvWsi2UYO8qA4/AHfjrRMBqow8tU6lWWXpihJJSSVmXgM9hZPaqNLl6gbm
g08aO3rSYRnAuUSzGOS32JtR4sMcpPs7N8RlNQKS0QpTpggE6lf5w+qc3xpkPg==
--000000000000e497ad066181aa62--
