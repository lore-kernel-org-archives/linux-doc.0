Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068873;
	b=RVvYa3Y4DLJQWbBes5GmDPqinYHZU5qZIH+wUulrXBXTF7w7vHrqzhO3CUZiuymLI63l
	 fjylYsgQzcRJnNmhTeSTgLqTqkSAPKxD8/gpI00zybG66OFYcaLul1r5DxLn+c4T/JvFb
	 sHCHwivy5Tk6VSRLElhTSyFmVOkcl3RoBfyu9ukv0f9i/9XrqFJA8PiOeu3HUoDPJ3Hlv
	 O4FzHRUPS+04iIGzmzEvVV4ftLsHpQyncFE3l5hMuC2W+J+pBjPFHopyLeb4dLFDS/Pn8
	 L1yXGt0Wf/PMvsZIDl1JwJUCgSh8zOYFaYPd+c7wMDhsWG7LFP+YFUe4YbEdHfs0hGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068873;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=Uinz6EmTo87E8lYsryya1drUtGsKalEsi0JVDWOznL4=;
	b=O0Mbpxo01/Ceq332f/R8DuZhau0qRBKAtbf48mzEcaBximzJpHrVW/x60SWXeVAdZkcf
	 vjHavjfnaT8jrGjV8MCJQJ9rVm/gCaXwuW3IASTdxN+HRH8MbLa6QAiCA530aSc1t6VyH
	 4vg9HUu6qOfqbdwklik40wmUHrf/Dfft/sr/FCE8O2pi9FdspFe/S7d3wDS9cjfnciGbY
	 Z+5pEvauySubb/A6Wd/wyYX8iCJVGTIVZi/JnOOTBMpDY49mGCISq6Pd+d3nmbIYs3fxY
	 xCZd5wzwL0kHj5KBuFUQ4p4l0H0mxu26bW2Xlrqlnymmg1mSFO6C2kw42GOLxrFZxqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="fSeE/Knr";
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FCC8606A32D
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 20:01:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FCC8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=fSeE/Knr
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-386bd881d39so4036950eec.1
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 12:01:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796068873; x=1796673673;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Uinz6EmTo87E8lYsryya1drUtGsKalEsi0JVDWOznL4=;
        b=qT9JvhEQQ4todhuLwHnTqh9fiFghg9JlYPVN9D44gFJt1Y8eNHfygYlFAsnOJEmDcZ
         77L34CNZ4d3WjJ9Z2gM6LG12aJhKMfXs2GuazVO+EK0jVIsomMi5trc6TGki+sKzkF5R
         eteibxK3KBA5bTGSkq8Ku4CuJxQh1kKcNTxeTluvghQVuzGNtsm9OPhq6Swqy8Yvbxfl
         0vF80tv7XVNIa+Mt+Kn5DwKnkBopmRY9GXc+LQVzOSPKXBYElDU8TP1yP0l4k0THkvPt
         AdblEkac60jWG6aXbHuQLJyuB3t+rMYdPmEbuQg41ixQbd1FvB7m09GHb1BBVyK8mbKJ
         EBgw==
X-Forwarded-Encrypted: i=1; AL+hErG3z3Qw1nMMrjp0ybnU3sJD/O4c5WoT/SnESv1ImefREuP9FuNeCH0c0xht1vPdu3SiAU731u/r23Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z/CAB8V4kgO9071eMobNUFhWGT/WdtT2hfssFeK45kbQZ91zkpL
	fxhDLFiUFcssPOdFMFTVOR8gTX6S0TQFyoL8F108JbvFVNIdnwCUyLfKbhwCWaBiJJnkVKbwyXR
	+CjDDqR59kqqdjMasjSfLAlykk1PmTSFQAFlYYt/TygkpmzYPwZjxuvWVnavqTD8UNpQd7jJeaR
	AAzTGNywc/EpRZaYiPjZARL117vQbaUow9htrucJiJtn2H1/sCLTRbgcl22tMY5dpWQJpBpLJeU
	5oorEuYX0Ir
X-Gm-Gg: AZFdTZf4oMsOqS1k+mTtdpd3BzCj+rSiNJn98ZgAZxs74Y1MNZRBays8Y6t6RU8jjcp
	dCKOLvT9ozDKschOsHdk3J/6wIxnAmrErMKBJzewmj8tNJYDlfa2J8YVmuw+fHxuiaH8o5Gze4f
	LlW6o+CVapQXFqRnPkr5DgUurrYSLRnwgJ1b4Qqq/Dgp6TOVlfb6V42HFHb+Svvr/No4051vT7k
	Z1hEOvtPTSQf7NynYQ2tkTJazOvY9QG0FOcPYVqupAULYjh17wKH+ocNDluVFcW6x1NI8qSnQhb
	Olg0HVlsN5QUlQm+LiRQFYZtcV78/B/TqNmOKD9rJfyOnSSvgFgl1UG/EZldgRIq2ez/S6YB83X
	ElN7l0zlIOilKqFVsVf/bbjmnVikviaKP+gOF+qj7A+fC1Myh8jEG77WLObO4tGJexD8nGjcpBN
	+4GoJjt+B3BS51ZY4w65CIv5Twseswe8+sD54=
X-Received: by 2002:a05:7300:4721:b0:386:da66:671f with SMTP id 5a478bee46e88-386da66762cmr14829192eec.28.1796068872068;
        Mon, 30 Nov 2026 12:01:12 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-3856466a037sm5574884eec.1.2026.11.30.12.01.11
        for <linux-doc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 12:01:12 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-lj1-f200.google.com with SMTP id 38308e7fff4ca-3ab20dc2aceso44592631fa.0
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 12:01:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796068870; x=1796673670; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uinz6EmTo87E8lYsryya1drUtGsKalEsi0JVDWOznL4=;
        b=fSeE/Knrn+gJn3IXw0TD+xKIPMofTrBPa8HPMkc5PGgjG4nBF4obixQImYCoP0lO75
         u6iqQ5Os3yTyCnGIXh6lX0SFDabBD9/p/Vjo6s8SzEtQpNXzaBPfSrdbM6qXDbDSlQdF
         sR4QgtDXdePD6q6f9PxsljbliOKDBXz+DLzX8=
X-Forwarded-Encrypted: i=1; AL+hErG2CQpkL5FvwZdgNJEKxwSnxgSsBfu3s97Qo06QbkneF+TgqsCLa7ZG0Ghn6E2fmyXjSde1WaVzjY0=@vger.kernel.org
X-Received: by 2002:a05:651c:a186:b0:3ac:dc93:c80a with SMTP id 38308e7fff4ca-3ae7f7cbe04mr87042611fa.0.1796068869671;
        Mon, 30 Nov 2026 12:01:09 -0800 (PST)
X-Received: by 2002:a05:651c:a186:b0:3ac:dc93:c80a with SMTP id
 38308e7fff4ca-3ae7f7cbe04mr87042401fa.0.1796068869183; Mon, 30 Nov 2026
 12:01:09 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127152730.99319-1-dwmw2@infradead.org> <CABQX2QO40gGGqQEPCqaUmtR=Rv4yyXiMVwYvuHKVTn7Fx1rb0A@mail.gmail.com>
 <64287f89f88e885448bfbcab9e93fc2a9c424ee6.camel@infradead.org>
In-Reply-To: <64287f89f88e885448bfbcab9e93fc2a9c424ee6.camel@infradead.org>
From: Zack Rusin <zack.rusin@broadcom.com>
Date: Mon, 30 Nov 2026 15:00:56 -0500
X-Gm-Features: Aa3M54q-h16CmJrhGNwY6N8DnmAFITd9ypYvFxlZ7z5uZCQ8NbKDLfLYN6wMplE
Message-ID: <CABQX2QPpZXvahSx9SUNjaoBONKOwGeehctG8V=e1aH8yCaaGJw@mail.gmail.com>
Subject: Re: [PATCH v3 00/15] KVM: x86: Exit handling for Hyper-V hcalls,
 register intercept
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
	boundary="000000000000ff02e8066183de64"

--000000000000ff02e8066183de64
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 1:07=E2=80=AFPM David Woodhouse <dwmw2@infradead.or=
g> wrote:
>
> On Mon, 2026-11-30 at 12:19 -0500, Zack Rusin wrote:
> >
> > My unposted v4 drops the exception fields and any non-zero ret leaves
> > the instruction alone.  I think with your numbering, that would give 1
> > and 2 a different meaning for VMware.
> >
> > Could VMware take just 0 (complete if the linear RIP still matches)
> > and 3 (resume as userspace left it)?  KVM_RUN could fail with -EINVAL
> > for anything else, leaving 1 and 2 available for #GP(0) and #UD.
>
> Any reason *not* to allow #GP(0) and #UD? I'd have been OK with not
> supporting those at all, and only having COMPLETE/RESUME. But the MSR
> handling already has the #GP(0) option. Now I'm just trying to be a
> little more consistent.

No technical reason :) Our hypercalls can raise both #GP(0) and #UD,
and userspace can already queue either fault through vCPU events.

I suggested taking 0 and 3 and failing the rest with -EINVAL so the
VMware series stays independent of the 2nd patch. That leaves 1 and 2
free to add once patch 2 is in. If Sean is happy with the numbering, I
can take all four in v4 of my VMware series.

z

--000000000000ff02e8066183de64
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
2SIMuM8/fjS+izANBglghkgBZQMEAgEFAKCBxzAvBgkqhkiG9w0BCQQxIgQgIgpne8iL8P91LfgS
tqUB8bAeanT4rROKF3c0/8xRfSUwGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEHATAcBgkqhkiG9w0B
CQUxDxcNMjYxMTMwMjAwMTEwWjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFlAwQBKjALBglghkgB
ZQMEARYwCwYJYIZIAWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzALBglghkgBZQMEAgEw
DQYJKoZIhvcNAQEBBQAEggEAYHgbRCReHJ9cyV0TxK23w9+HhaHVsPuB6OUTgTSP8NubOqiMKYax
rANzM+jhYUmmeHdPdj+Pj7RNyAacXLyZdGsX2h5oYzPZt5u8NAsFh9g78IK+FTRr7h4XOyOg1Hkg
9l4FT4Q+KuEB1SXqckmE1CYWjaKz04PISALv6SIjMkV2EplQ649vj5+MQ4xOCf50k2F0rrNH3YEn
CaQKI1OuWPnHtQqXHrGw5VyRPuuavOEergKmKeqKkLXW8bvRiAyriBLODX6qBG6DH3BVbgtw2M3W
D+AOVnWPtI4L1trhEPlQD5iehfg8eQPWn9n2FOT0aXKPtdYszbNhsOkTNbFEIw==
--000000000000ff02e8066183de64--
