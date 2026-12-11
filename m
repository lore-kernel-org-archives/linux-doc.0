Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797006223;
	b=PkOoHFMigf6RHjyQi7iNKl7flkg1os/1Rlfj7U3+CAe2JFPAqqSHL8l5Ft2m32dJbZLX
	 sb5Gf+hkMpCla5AWcf50tEC/sK5N2lioOP8b5b5KzvpM2lb1WaYu9QJJfAHLeHN9uLkh/
	 bYky4wmiyXVDA1v+tEe5HF67/jLmMcYZg6HHpVRbCv0uYRiRsaDcIvDi9B7opbIYRv5y/
	 NtrcoD+KTYL3xjNuTfYargoDVpgDqnHpep32EV/pre2oRYd40J9ozPNRZWpR371NwaQup
	 liLrzQmhYLyAOrFHQ7enw87IhBQcSWkjJKhvaoxHdaxru4uzeiUO3wN4Rp7xDXmpuFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LxNeoXahhKpUM4XMNpUhz7FHPNwmGMrGhST3HCachzA=;
	b=Oaww/ua4miM/C8mjIaJqwbdI8n/kMXS+GmXDRO3tMNcLY8a5Om5WI0fiXJF5/Y74IFnu
	 BmDadq4JQp3Ise8J2tlQir3t/FD8gKqWKHkuKMsIAPylnIzzt1DN92m3Rej+Jdq1B3d2/
	 uQ/LLbCfsFfWJOmsgB3OCcfMylBpVmvgGdGEFNJLN43R7jy+Y1b3HXdhXuhipWHWCluMU
	 fhayJLinPYNwNRLgVWXCWCmXaGVa79V4ILS/H+aC1ZXyj3W171hxESNKnw7r2dUuAwiQ+
	 OEWBtToNvIqMhm4BzkyH+ChXSlVsrN1GwxK5dmtev9dEcIgbFN9Ra71oeOWZODmq2zQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=AZC1yqN7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F326606A31D
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 16:23:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F326606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=AZC1yqN7
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5588e01920so135159766b.0
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 08:23:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797006222; cv=none;
        d=google.com; s=arc-20260327;
        b=RdfKhuINE9Z5nPm+LieW7EtZQA77lq5dng6E3tpwb2nxua9AK3QzBc4v/gHLJIvoUR
         7snrUhxZYxM1FpPLAMBm7OI+ezPx7A3oIVlGhG279/T6fFaxrFxLyb+fhEZFP8qKbn5y
         9QIghAXUHMTt91PrvaR69Kdj0sFBng6inuu+NTuUkl7BQbLmDquTjxNhQm2csPrdxY59
         sK/oQmGL7cp075Vv5sDtsAiPjSNMPbhsBcwzeWJ1Ua8YogcbmHtd+UU/nIQlbfCExdJa
         i7qYR1V/TPROc/qEqV7fkQuWJBp+7bxcrqOZI6n8ZhbOKzddZdiaotFRudJfVXxKUEzK
         QyDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LxNeoXahhKpUM4XMNpUhz7FHPNwmGMrGhST3HCachzA=;
        fh=4RTuWe2r1oXBOZi8FZfoolhPbER+ysOo43R1lncfTeo=;
        b=mlq6jAx3TYueUihFsHH3XfSI+nOpqXGRn7D3//lLl1oU3Gd8gdQ66OfJrIsW8QkGeJ
         Lzswgtzpn4eRBNBRvZxBNT4AKEjdLdNZ19CiozEFoZe5BCO4BXNbLjfLYo6Y0oVE74xg
         Pv9pc8hqKe8EZstZ95gYULhr37bK683VQ+7O+fK/rmdhh3cDMr2rnvfb3V2HuHO6Gmiv
         Ci5BJpPhH6pNCV4e6pYptQ9AQEIPB/HuY0A/GWOifch4FTkeArYo4HLaMkcVilFnDtt5
         6vUEGZgR2nO2vUqn63Vm5biqd9zSCZoL3XEFjs5dvUzuwN20gaxFB/qY0ciAYEQLzRq/
         xYsQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797006222; x=1797611022; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LxNeoXahhKpUM4XMNpUhz7FHPNwmGMrGhST3HCachzA=;
        b=AZC1yqN75kN8PXWJ92/swGloaASQoz9UbrlSeOgVVoNjNw4wxYkoEt4DXnUr5LZRbh
         Fag27BcN9xy6CIqNskdl962uP6/8HGNfguPexnzATG3NOVzWcbDmBmWRKABSfC8YEGvn
         qQuqL20jAZ4nqYM7ZdFeTx7xQEgj3aax3FBRkTj2P9J4Qx87ILisEr77JBJnijS8wnd8
         OAFmHM1MI1ReZlN6HvN4Qaa7oRMbPGAIOtjKH8SC09mQVHxrhgkJUjrW/vof5y03J20P
         jQdVl51vvusflQ+t8vhL9yS0n+EuIJUkVxodGbKaYOOSFK2293ZYyo6CZwMxbAOnUl4n
         izFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006222; x=1797611022;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LxNeoXahhKpUM4XMNpUhz7FHPNwmGMrGhST3HCachzA=;
        b=RWDuKuOGjfMhMw2XxKWO1Hc+2JQn9bZYJynhj8P9cw7roD90prp/zvP2Se0jPkZNJ6
         IR792sX3ktCn5lVcEfRgRgZPdEYCSVQjj3CM67AJ6NWW06AwwKmImsjdttp3KXDCZ3sc
         jieGvF94tscnw9TQYePApMHdgLFpyZfBrmPHVbK1QuStLjnr95+ukfzzUs23a7uux4Rn
         A+OwxwnciLvepSnH8egkkFfQ1NrzVjJ5r+CksbETiK72lWBPal/bMLWyxn6C5pTAMwgl
         ikY/FcS3moEmRoXXi6TaKNSRmruqtuwJjMIT5/r6iFE7toZZxGqtpFjW7W9u1qGrBARJ
         efHA==
X-Forwarded-Encrypted: i=1; AL+hErHMnukjOr6oiU700eN7WQ2MzMT3g/PTaWod9V+Vxb6y2479z9K0uasAiQooXFY6Ri/R/YUHDmBluEE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8shOH/0odIDQOzv0WuQegZMMZAVq1DbKCDlZCXWfKCoc6ozbMH
	zVbpQhKtGEH2ZJfdNtiBBv9nkyvScWJ2oPVWO2zb1Py1H2ymiCAYsT2S+DvmAEiJtlm45RKjlkQ
	3boxy4vcFG2HIC/FridwMZL3U/mTJuuqAldwCovl1/Ll/COZlNNbW
X-Gm-Gg: AZFdTZeaD3QBmuDxLhqCe0w0fXXevlPC/nRP/szsagCuC0fvtt6SWBvPraC1z7tTaIk
	a9EV6q80PcY++jPa3Z2sTlCJwGG8s0bAE+I8HQficTqBHQkZsanoFIMl8qln5TIojlyGN3eyLDu
	XIErIR+2HZRmfBZ4kBDYz9Gq72SRdbkoFPkPhw5wolqv59JibOOzSYJY8JbG4rlJOVnjpQuzp8d
	wHtSfJ52x5fRdYjl1bzRIfZC1EzJsMRLA/sxKzSZETjEYoupfNxXGv3h2e5elr19VRhwvC3g3jv
	QWsh+6cRvogap62G8wK5za8czQUTODSVM9RDRBUOc8tMR8g4BAf8TUKhrNXhbyLnIavyHU+wdYE
	XuFAyZLexQVbjJT9uelIpBE1o6LG96TQXEyrvlBIMrom6pjgtSWfAa4paoHzC0DTW1l70CLgtAZ
	e8Je91ieqld4yohaY=
X-Received: by 2002:a17:907:2d28:b0:c55:88ad:b5 with SMTP id
 a640c23a62f3a-c55d7025d31mr202233766b.19.1797006221697; Fri, 11 Dec 2026
 08:23:41 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-pca953x-level-reenable-v3-0-5faa8dccbddb@flipper.net> <axwVjG6b-BKj4qwj@ashevche-desk.local>
In-Reply-To: <axwVjG6b-BKj4qwj@ashevche-desk.local>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 20:23:30 +0400
X-Gm-Features: Aa3M54rgaSutCffNVEDoTfT43lGOyLV7OwrKN8_8dOwwkrDLtvrOcUlHsDi3BIs
Message-ID: <CAKTNdwHJxh+Socb8cx1NTmRCpJ=dXXNiF8ZOUVicgb1tomUS+A@mail.gmail.com>
Subject: Re: [PATCH v3 0/6] gpio: pca953x: Re-check level-triggered interrupts
 that stay active
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, bui duc phuc <phucduc.bui@gmail.com>, 
	Potin Lai <potin.lai.pt@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-gpio@vger.kernel.org, linux-doc@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 7:24=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Fri, Dec 11, 2026 at 12:39:31PM +0400, Alexey Charkov wrote:
> > The pca953x-family expanders only interrupt when an input changes, so
> > the driver's emulation of level-triggered interrupts misses a level tha=
t
> > is still active once its handler has run, or once its consumer enables
> > it again. On a Rockchip RK3576 board where the interrupt of a FUSB302
> > USB PD controller goes through a TCA6416, this loses messages in most
> > USB PD negotiations. With the FUSB302 handling its interrupt in the IRQ
> > thread [1], the driver stops getting interrupts altogether after a burs=
t
> > of USB PD messages.
> >
> > Patch 1 fixes a deadlock that is already there: suspend calls
> > disable_irq() with i2c_lock held, which waits for the IRQ thread, which
> > takes i2c_lock to read the inputs. Sashiko found it in review of v1,
> > which made it far easier to hit, and the rest of the series relies on
> > the fix.
> >
> > Patch 2 splits the IRQ handler and bus sync into helpers to make the
> > following fixes more digestible. Patches 3-5 are the fixes themselves, =
all
> > candidates for stable as one batch. Patch 6 adds a brief doc paragraph =
on
> > what the emulated level-triggered interrupt logic can and cannot do on
> > these chips.
> >
> > Note that the rescan in patch 3 is deliberately uncapped. A consumer th=
at
> > returns IRQ_HANDLED with its line still active storms on any
> > level-sensitive interrupt controller as well, and a cap would drop a le=
vel
> > that is still active, with nothing to retry it for an expander nested
> > behind another one.
> >
> > Deliberate limitations worth mentioning:
> > If an expander resumes while another one sharing its parent interrupt
> > still keeps it disabled, it handles its active levels once, and leaves
> > one still active after that to its next interrupt. A level-triggered
> > wakeup interrupt that its consumer enables only after the expander has
> > suspended does not abort the suspend, and is re-checked on resume. Of
> > the boards in linux-next, only TQ's MBLS1028A and MBa8Mx have a
> > level-triggered interrupt (from an Ethernet PHY) on an expander sharing
> > its parent interrupt, and a PHY clears its interrupt in its handler.
> > Only two Facebook BMCs (ventura2 and rainiera6) nest expanders, and
> > nothing there takes an interrupt from a nested one.
> >
> > Tested on a Flipper One with the FUSB302 interrupt going through a
> > TCA6416: Ping floods from another board at either power role, suspend
> > to RAM woken by a single Ping and under a Ping flood, and USB PD
> > negotiation with an iPhone 17 Pro. With a 50ms delay added after each
> > nested handler to widen the window, v1 hangs in suspend under a Ping
> > flood, and v2 and v3 do not.
>
> It still looks much too much of AI slop per patches 2, 3, and 5. Can you
> rethink the design and try to make the approach cleaner, please?

"AI slop" sounds a bit harsh, but I agree that it's now quite a
snowball of incremental additions. I did indeed react to Sashiko's
comments by adding stuff to fix gaps it pointed out and not by
rethinking the whole thing. I will give it another try, thank you for
bearing with me here.

Best regards,
Alexey
