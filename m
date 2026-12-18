Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797620225;
	b=Rr9sp6QFE5/D3cfHLIlawI8h9Ibjsx+axsDdFmuHKjz2XfqkptB4v6W/G6lQUuns+Pdm
	 RWolZSPg7sFI0L2XhhNzLnxvr3qAVJlOxnUF/XqGE3J2tm0DfOV7AxUyJmnP27Bjv0OVg
	 UuliTo+zBcU5Tttf71UsJi4dH1mlvpftyMoKDinoJwfr3kqQxXFlK5QbmSRqFxYJ02Prk
	 ssFSLNg6JSsMbvxeyIIYWEu7hp/hGZLPuCHTiCvhFK7cTlcvUVH5jK+GtMaehHWafxtrT
	 2FxeuX5kWwLdb9TIlEHeQSdOlxmQnGYwrb6y0QWNOXOLAjqRR9li3ukt4/qn7qTF8wg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UTUt7WvSVzwWupbgMb777EwU//WQRg36owBm8PDwW5E=;
	b=2WN/18n6Rsx4zU2A5TO/ORnblCzq0g9Dq5y0ukLaEMz8ZsIEsZ6DKrS3QCm1mKPt2lyA
	 Zes/A8VAw7uFwLjoJkzxxiWcFeC18bwpbhAkKW+Xec5yw3iKhXJdj5CcHam61yHuq3aY5
	 LAYJT4jRQw9Ls6Poc5uUctwaBBrv1BilHIrdHVSGBgAcH7RHQzO3XViwKwOo2Uiuwq5jj
	 5JWvmLrvh+aiF2O1pTVoel+l/AERZ4LOTDXmNrGSOgoDXbSSHrOw1Dy/zL/JM+DPfyT7Z
	 YOjcSfQ9sWl4Wi0RypH+Cpa8UcxX5hkzn1sdhbJe2YyWCBB/mOisbhHN3R6aLh1e52g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGv5K9xC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.52
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com [209.85.222.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D58E606A697
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 18:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D58E606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGv5K9xC
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-99e1b352df9so627366241.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 10:57:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797620220; cv=none;
        d=google.com; s=arc-20260327;
        b=ebvWpYzACDValBR16YQqVxjBZtuQ8jRZiEu4/BwHtK68+KRIAqBPwFzFEmALAoOnyy
         OF7S+Y2kxcBg6G4P6dC5E5CWX15BvlHJpRcj6zABEoFpn+YuLvfdZq6X3uHdRhCoo4pK
         wu2XlVBS5/RAv01icHSbO5EnO/r8dN/XxjxxsuMIjoYIgtn565O70TgGdTLtpo9cCrs+
         4jjoLwHmHh8IQqA8GJC7tqdP480AaMVqabxruEiZzghDb9gYtNoJi+XbbchhRTjOJjpy
         /J5UNr+OfHMGyMKqjrl4+NuqTt8Du6osFq2FfGWI7PYYNlC010aKf+gWNcVyzlPD6plm
         jInA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UTUt7WvSVzwWupbgMb777EwU//WQRg36owBm8PDwW5E=;
        fh=5J7yBZAwdjqSiXnlusnlWawHaxeQpbX3S38NiHauQMM=;
        b=OYBIRoGKiYzrsCmms3ZxFBTBK6kpPXxQH5akwmoeo+ZTLn1wJJhuX3+wuKLVFquHZT
         uVK8lCtpRHGCrqBgJDQUDoDxgogOl626aFpIN+AeX4Upv2JXRNjc9hAFlooFyYgg4O6l
         tsYPSaXoSOYccNa0j+DXJ+ejt1M2cDEpxJ3WgJYF3ABiMUNWg5To5vHUDAxbBvmzbOTp
         rS5wHnjxbPqswlEQ466Ip10x7Me4r3cN6FqkmytHnKAQmCxPAhhwHPj4JptX2+efnk0P
         GflXW1GJDbrKtiEw37lZpPlBKb6jz1GiGTj553o/a/WmqjLn/7fYHVmJnQxaqi9Svwdy
         aJvw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797620220; x=1798225020; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UTUt7WvSVzwWupbgMb777EwU//WQRg36owBm8PDwW5E=;
        b=CGv5K9xCxACcIhAQfuoqi37WNvyi1uybmceIJonkGBWHUmZnnDj27iL/5uym5Xat+1
         wi1AuRuq1Jm7jE1iBRCFSMdx8vmAM8ts4wPHSYODR+R7FcVC7xWYUnRAxYp4UXATrG9L
         hqOT6yWrgBgdn6nTlURiZMd0IDlryYqmvLObEPhtnY+Ddc7FAEeK2yd5lr5s4ypDRd+s
         6z5R81tNnc0wBquuzJrN0e6T1sO1UVIfSla591SewBL/vyyavA51h+xq129jp4ar+UQ3
         SB559KmKq6MsRPNgMi+L3AJVXsOYCP6DpTsUwojwVRiU/nWKSiB9G3tNfQ6YsESUvLRF
         kghg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620220; x=1798225020;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UTUt7WvSVzwWupbgMb777EwU//WQRg36owBm8PDwW5E=;
        b=X0kp2RRf2EHCVotjxpmxOFBakplfzkH3UNuGWwzFpAGgaGud4C3EHYQ+zmAEm6FIUq
         sOxxw/kWVHqqQrf/dL7QBrjBP9Yn619sN8xiVY1bs1UCGm8saerEZ63dt55nbscr16TL
         7VXEh7F2xNzZQcJA/8lFHb7ZlOnuzVuWe5x1Z7mz12uqOb7tVBC5/Q/USybMtHAlhs9L
         WFS+n+SkdXCqjnmfyXL71rRNNJLoNcuxaNrQ0LxIpfjy0XtNBgfdFdtrWEhezaxSLKox
         /2z4L4Kt75qTv/rtHGuXDX4JSRMVqz0LmOzn0pCANbcM7pRFXz+3BqGMo9H3JsMKHaXI
         8ncg==
X-Forwarded-Encrypted: i=1; AL+hErHugo1OH1GGAo9D3m09ZnNbA427OiOZpYWI/3kJlRQlas4QW3tclY3vDmbMt70t2uQist64K34X184=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3vIL6oYG1mf1fwztNOhwQnXNqFryjF9PLtxSUthBSKppBSnqR
	CK2kOvVMlmMfMGPXTxD5XHuaEEdOZpUvOkNFzne9tVf3UqSRh1l3jcOe4nrArrY8hOvnIQ1X1ka
	JnG54CmG2cSKal2fulaVoG155xJRvqd0=
X-Gm-Gg: AZFdTZemZwuByBw4ZRS6QUDebiwOMjo3qJnftCsx0eRDMyVTa9cOI6r1MesTalOkQP6
	2YJp+v60DtKn4YofYvuV4g71uwXQCtmUvGejcwvdLU3m48Owxm//QvPkrF0nKskbEx81227RrpW
	qZR86V4bqV2WwU5v3/iAk71EPOEIvync4ngfrZ1UpY6UrbG4MeZeSkLavV4STkSSmt8sYb0AadC
	XFmsrYZXFmg2ijldwu2wWIvhnU1PzpylSiB8FeF5pEvcvG9spPbP5RWJdNuIiaCsjqto+Zjo9fz
	IXHJe3ZOpe12/eboTgeI7OeNp8rvICUErGk0Y0RgIN+4RrHlvc2lKLSUmQrRjBAvJQOKQ/AMjiC
	0YOGU9xxMvFFz+9mNivp7MrjUtYKCgAyMAhtInZo8wCosjQNs4SeMU95YuGemZQrlZMx1YRSYC1
	SU1G64lPplRv2sJQEFBoz+6OSRanC+DqTEmdsU
X-Received: by 2002:a05:6102:8658:10b0:7dd:7ae2:4566 with SMTP id
 ada2fe7eead31-7dd7ae2541cmr1189883137.10.1797620220252; Fri, 18 Dec 2026
 10:57:00 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAO=70tRTYb+MT-0Z_67isNB_pcH4kxuFTanaytiAKO=mnej9Zg@mail.gmail.com>
 <87y09mmz0r.fsf@trenco.lwn.net>
In-Reply-To: <87y09mmz0r.fsf@trenco.lwn.net>
From: Daniel <florindanielflorin2020@gmail.com>
Date: Fri, 18 Dec 2026 20:56:47 +0200
X-Gm-Features: Aa3M54pJYwLAXAqfmhOZuRaFac91UcG1_UcZUBFO19OtVhnm-z_W6sIUdRSh_Tw
Message-ID: <CAO=70tSh5+0iECwcrNyxwUJsNCMMVoUDERdpBt5DNsXLbsb+FA@mail.gmail.com>
Subject: Re: [PATCH] docs: proc: Explain how overcommit_kbytes affects CommitLimit
To: Jonathan Corbet <corbet@lwn.net>
Cc: skhan@linuxfoundation.org, rdunlap@infradead.org, 
	linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

From: Daniel <whatmanhere@gmail.com>

The /proc/meminfo guide gives administrators only the ratio formula
for CommitLimit. Setting vm.overcommit_kbytes clears vm.overcommit_ratio,
so that formula yields just the size of swap.

Document how vm_commit_limit() adds the fixed allowance to total swap
and compare both settings on the same system.

I reviewed this change. I found the issue, drafted the
patch and commit message, and checked the example.
Fixes: 49f0ce5f9232 ("mm: add overcommit_kbytes sysctl variable")
Signed-off-by: Daniel whatmanhere@gmail.com
---
The arithmetic was checked against mm/util.c and fs/proc/meminfo.c
for 4, 16 and 64 KiB pages. No documentation build, runtime test or
checkpatch.pl run was performed.

 Documentation/filesystems/proc.rst | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

--- a/Documentation/filesystems/proc.rst
+++ b/Documentation/filesystems/proc.rst
@@ -1219,23 +1219,27 @@ WritebackTmp
               Always zero. Previously memory used by FUSE for temporary
               writeback buffers.
 CommitLimit
-              Based on the overcommit ratio ('vm.overcommit_ratio'),
-              this is the total amount of  memory currently available to
-              be allocated on the system. This limit is only adhered to
-              if strict overcommit accounting is enabled (mode 2 in
-              'vm.overcommit_memory').
+              The system-wide limit on committed address space. The kernel
+              enforces this limit only in strict overcommit mode
+              (``vm.overcommit_memory`` set to 2).

-              The CommitLimit is calculated with the following formula::
+              When ``vm.overcommit_kbytes`` is zero, the kernel uses
+              ``vm.overcommit_ratio`` to calculate the limit in pages::

                 CommitLimit =3D ([total RAM pages] - [total huge TLB pages=
]) *
                                overcommit_ratio / 100 + [total swap pages]

-              For example, on a system with 1G of physical RAM and 7G
-              of swap with a `vm.overcommit_ratio` of 30 it would
-              yield a CommitLimit of 7.3G.
+              A nonzero ``vm.overcommit_kbytes`` replaces the percentage o=
f
+              RAM with a fixed amount in KiB. The kernel rounds this amoun=
t
+              down to whole pages before adding the total swap space.
+
+              For example, take a system with 8 GiB of RAM (including 2 Gi=
B
+              allocated to HugeTLB) and 1 GiB of swap. With
+              ``vm.overcommit_ratio`` set to 50, the limit is 4 GiB.
+              Setting ``vm.overcommit_kbytes`` to 2097152 (2 GiB) changes
+              the limit to 3 GiB.

-              For more details, see the memory overcommit documentation
-              in mm/overcommit-accounting.
+              See Documentation/mm/overcommit-accounting.rst.
 Committed_AS
               The amount of memory presently allocated on the system.
               The committed memory is a sum of all of the memory which

base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023

=C3=8En vin., 18 dec. 2026 la 16:41, Jonathan Corbet <corbet@lwn.net> a scr=
is:
>
> Daniel <florindanielflorin2020@gmail.com> writes:
>
> > The /proc/meminfo guide gives administrators only the ratio formula
> > for CommitLimit. Setting vm.overcommit_kbytes clears vm.overcommit_rati=
o,
> > so that formula yields just the size of swap.
> >
> > Document how vm_commit_limit() adds the fixed allowance to total swap
> > and compare both settings on the same system.
> >
> > I reviewed this change. I found the issue, drafted the
> > patch and commit message, and checked the example.
> > Fixes: 49f0ce5f9232 ("mm: add overcommit_kbytes sysctl variable")
>
> You did not provide a Signed-off-by line, though.
>
> jon
