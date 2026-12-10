Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796914730;
	b=fK9lqAgYNxpm8VjU1wueyphzROtgBWmPRVK8nVPM8XiA+J3PgNysMgNnnsb9CeQOTQnK
	 ku92zZSzmCvZ+BcYUfgiuhufBzUpdo1UfyAh6ubFcr0l1pBb5EIaGhayTYlq3CeINb9vw
	 EfHbw2pAGTxOUSMVFknQfJvWyaAWTasmHqljvOwyjzhp4jjxfYVUbiEzxUbB+AZleq3cx
	 PmOVE64vBznFsTYvrs6DiSSHj6LhuuuTozZ9/me+QNOOtkiEFDonRC24hkSGkBm1P2Tlx
	 8fqvB8n/sajV+0FW+fzjsMK+/uzA8Bal8TQlEj32+0C1uk7/evHGnubfwpkCItkwpzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FJ5eLqW29eWtkogf2bxN1JKlgalGEyjwg8oLBzTLojc=;
	b=YaMt/mhYVgcM6Yp7f4vW8ZUUmi3/q0wmKdDUb9+qXnAjTzAyt2eCWO+tkCTVaBys+7dp
	 1PGbbS8Kl89wEDjllNrMS3syzY+Ebpx6UyP53M/j74AKmpS/1euVt1PuNNQmheoeOx6w/
	 MgkusR2Vxq1Yk3a/PRBZSq6zPEb+9rg6RpubYL/TFLEGIbt2ho+d5n/KxrfxSYVtaXam4
	 w/rPSWeagG/ua/1Zf1cIbokw7YvTyaD7b8v0L4NuRxmOrdYpF5dOM6sUwZinT0kuyi4Bm
	 gzX0O4i2MsUO3//hXQDTdVwpqEyCexTut2CrGPmYD4Mv1P0mZKbOz6PdCuesw125B7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w161y6kZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 133B060A382E
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 14:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 133B060A382E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w161y6kZ
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3b24a1eafso624448e87.2
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 06:58:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796914728; cv=none;
        d=google.com; s=arc-20260327;
        b=il+bwxpQn5mz+1vGWUlRTyZwBa6ijnlK+VwNHK2FvibUlPoNHblRp7saLI+0cSFFE4
         dx0Ki8lR6YXQrZf6I6DNf42+PyYr2PYaP7S1bI5JeCzpZEX0FJgVEm7i2+adIeXYr6F1
         O4wHwVl2tFK1o5q7RAFlLQvVbScI+/NUUWWnVFJg25CqpHFZJU1EnjyshLnOW2V4I3ki
         V/UP/cvSY04Tjd/Uwd1r5dWkG3R06FjLX6Iokn5TqseCTzqscway3Rj8YR9sIJDJC3nn
         a72R4UfTmDKZLgHsQIH43LmwL6ut2+3n2sitNPz54MNeJjQtmJS/ak5pXonuT+p5VVao
         DL1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FJ5eLqW29eWtkogf2bxN1JKlgalGEyjwg8oLBzTLojc=;
        fh=nlNkRFovvKEnIa4gNvywtSOd77VyBz60Xn6pusBQ6AE=;
        b=qbDapEpLC+Gi/wSdw4FSrzR6emgApTrxU5OpCaBKVM9EUt/3ilKy0BRfjfhDDEGfL0
         svwOWZGcd08MxHi1oYhHiwH0UG6eOisAS2NJyk8vm2yELMJH+gtq7jiTYzHaGzh7ktNS
         LYXI742+x6AX3lH2j0317X/eDbtfkJVM3zord+CucsuzvMdV4I7xP2vFD6qSqrIE3FmX
         rcBCeljHHXKzhi6GJ2MK3L5880ekkqkDvEVvnvXPmevaFvJ/AiUG0YAxuNzOAEYubkxD
         uRgqgoIf+YdnkWsy1EYZCETht15SBO1BAtTdDHJaTFIHc1Bj159t5tdyQMFxqP17aJp7
         GazQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914728; x=1797519528; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FJ5eLqW29eWtkogf2bxN1JKlgalGEyjwg8oLBzTLojc=;
        b=w161y6kZxW7mxyWp5cpWys03W/tgqi3z3KNJh8aEwSptHmUYMmgit1go52X9ee9N5b
         rmffIMNZn/mjtTjDZuixEUkTstvgHncxjOeK9zjl8RzxaSZxA4NheGa/dwKLaVrN0f/t
         fAQ6X7jEj/NaEjq51v6QfkqM4LwKIkyAnkLrN1lZ3/O9hYMiduLZ5UZYxNjFuWlFt6ii
         dEM/E7ehpqwIVvPrSsp/iTr6iornb0r/pETqcwHXwQ7xfN8abj2yGnwtxb1xwUwF8Q9x
         CKwkTKossBhT2w0nIweStkkeLEd3fZl1CrLDcFnxs+D3as+0b/NTO8fDwItYcsDoo48i
         5I8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914728; x=1797519528;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FJ5eLqW29eWtkogf2bxN1JKlgalGEyjwg8oLBzTLojc=;
        b=sknoU54PebjDpyB4NhBM/LrZekTjrzNBPAXliTUCQUgam76qGDSxuI+fdGOyAkq4MY
         5B/MB6mXrtOxuqk381FNmMdxwYJihdSrzEtHsUJoxDT7s3rSGj0AmY4g6jjW6cJVdlWc
         RE/oQeukQ2TheObGaIqgXAcav1p7TSdK44rcYCXvsMHSbfqWTSZoX3ImU16l4DiSCv4i
         Jf6Qcb23tlHmJg79dmNvoTbhD0ptizK3imw3BkXgKWKye6D27Rl8TNusCfuuqWJN1aqy
         8As5iDToddK+aGqPuEh1RmgyTijSl1eE6IJh5Lj/O+sCWwAttcNx/YaXy27Hf9uEazHm
         eXEA==
X-Forwarded-Encrypted: i=1; AL+hErEmmvXwNBZduOx6PsSdUo3IbYRoMiaAakUoqL/PuQynnTlE1owvOwt3c6UjrJ5UIjn/PAFylxiAZIg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGl8YtDB3agQFYmPYQW4rBPcrmLfZBug+1fEY9QyYn4P8bB+MzB
	g+eLBtAyBG2KxfY58Ad6F1Hy9xUQ9AfVWzNXVngyeRtir9D3GWfcGfswbi0vOUgGqzVq8S8ymN+
	KhYwNmyahXSlVNUBQoVlbgGT7vH/VZlM=
X-Gm-Gg: AZFdTZeWNoOIn8+tbgqEg796CziZsbPkNgZl6bkfJsCQU1QjFFZ+gN/tu3DyIUln4IQ
	HC6GCEEvJa8YD9zQ/bUWPzSMQ4FrS2coE2H0rHNU9LjsHRSI+wfeAyy+9oaeIsCMyru6ZabrVjv
	4Gm9TVFusMFCQj4oJJYxHhG7iYtPwyknoz6+8ofB0xakl35R1bHjlUIU64fBfJHDGezd0cT7aS1
	/82ykvhC42dXzWF5xFbLaqiJiU+50oEHY++FbbNej/i5Ps6/Arpwx5kJPxxAUIxM+5rv2wik7Du
	UgtJ/oZrtl0N9I0ZGWwFJIYQrTkWGRtsZY1g7GcG0h+cuYQy9FBa1t05lqa5SLrU4XUBGfOZ+6P
	W9f0I2B0f+cb/67ubdCUcYwhKXbaHGkwAq7iUqkbnlXng4SLJ2imiUHVgMXU4T0tTN6DRlwD5G3
	Eu/efuraKDmgA3
X-Received: by 2002:a05:6512:6d3:b0:5c3:a142:baa2 with SMTP id
 2adb3069b0e04-5c3b4b31b16mr1561327e87.14.1796914727906; Thu, 10 Dec 2026
 06:58:47 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203122416.425770-1-maimon.sagi@gmail.com> <179639014981.3146.9403418067907555460@kernel.org>
In-Reply-To: <179639014981.3146.9403418067907555460@kernel.org>
From: Sagi Maimon <maimon.sagi@gmail.com>
Date: Thu, 10 Dec 2026 16:58:19 +0200
X-Gm-Features: Aa3M54qoXY5GS9gIlRF9989nqNkMNAXJLfz0VJr4NOcutStZOxESxFyC-qDZsLY
Message-ID: <CAMuE1bGHvTH4uMyDyFMsOGdDd=ysh2kwym4RgU6y0Y3cgrueng@mail.gmail.com>
Subject: Re: [PATCH net-next v2] ptp: ocp: add support for the ADVA TimeCard X2
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, vadim.fedorenko@linux.dev, 
	richardcochran@gmail.com, jiri@resnulli.us, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	horms@kernel.org, willemb@google.com, corbet@lwn.net, 
	skhan@linuxfoundation.org, rdunlap@infradead.org, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 3:15=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wrot=
e:
>
> Thank you for your contribution! Sashiko AI review found 7 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 6
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The commit message says the new `!bp->spi_flash` check in
>   ptp_ocp_devlink_flash_update() only matters for the X2: "The CPLD=E2=80=
=A6

Thanks for the review. All seven points are addressed in v3, posted
separately, except the NMEA baud rate (below).

For the Medium one, v3 corrects the commit message to say the check
also covers existing boards whose SPI controller was skipped for lack
of interrupt vectors, and uses the neutral extack "No FPGA flash to
update".

> - [Low] On the X2, the 0x70000 window is mapped into bp->pps_select so
>   that adva_x1_bus_claim()/adva_x1_bus_release() can reach i2c_bus_ctrl.
> - [Low] The commit message justifies the new NULL-TOD guard in
>   ptp_ocp_tod_init() with "Every board so far has a TOD block, SMA=E2=80=
=A6
> - [Low] The X2 uses the shared static ptp_ocp_clock_info (`.n_ext_ts =3D
>   6`, `.n_per_out =3D 5`), so PTP_CLOCK_GETCAPS on the X2 advertises five=
=E2=80=A6
> - [Low] Several comments still say the TAP CPLD is X1-only, although this
>   patch sets `.has_cpld =3D true` for the X2: - `struct=E2=80=A6
> - [Low] Documentation/ABI/testing/sysfs-timecard documents
>   /sys/class/timecard/ocpN/cpld_status as "Only present on ADVA x1 TAP=E2=
=80=A6
> - [Low] ptp: ocp: ADVA TimeCard X2 logs 0 baud for PORT_NMEA in
>   ptp_ocp_info()
>
> --
>
> ptp: ocp: add support for the ADVA TimeCard X2
>
> This adds a resource table for the ADVA TimeCard X2 (PCI ID ad5a:0420)
> built on ptp_ocp_adva_board_init(). The board has no TOD block, no SMA op=
,
> no SPI flash and a reduced sysfs attribute set. The patch makes those
> three optional and adds the OSA image version layout.
>
> > Every board so far has a TOD block, SMA connectors and an FPGA flash, s=
o
> > allow all three to be absent.  ptp_ocp_tod_init() dereferenced bp->tod
> > unconditionally; it now returns early when there is no TOD block.
>
> [Severity: Low]
> Is this accurate for the Orolia ART card? ocp_art_resource[] has never
> mapped OCP_MEM_RESOURCE(tod). Only ocp_fb_resource[], ocp_adva_resource[]
> and ocp_adva_x1_resource[] do.
>
> The ART card was never affected, because ptp_ocp_art_board_init() does
> not call ptp_ocp_tod_init(). Its only callers are ptp_ocp_fb_board_init()
> and ptp_ocp_adva_board_init().
>
> Would it be more accurate to say that the X2 is the first board whose
> init path calls ptp_ocp_tod_init() without a TOD block?
>

>
> [ ... ]
>

>
> [Severity: Low]
> This isn't a bug, but several comments still describe the TAP CPLD as
> X1-only, even though the X2 now sets .has_cpld =3D true:
>
> struct ptp_ocp_adva_info:
>         /* x1: TAP CPLD present */
>
> struct ptp_ocp:
>         /* adva_x1 CPLD I2C (internal use only) */
>         ...
>         /* x1 TAP CPLD present */
>
> This patch changes the nearby gpio_reg i2c_bus_ctrl comment to adva_x1/x2=
.
> Should these comments be updated to match?
>
> [ ... ]
>

>
> [ ... ]
>

>
> [Severity: Low]
> With this window stored in bp->pps_select, ptp_ocp_summary_show() only
> checks that the pointer is non-NULL. It then decodes word 0 as the PPS1
> source selector:
>
> ptp_ocp_summary_show() {
>     ...
>         if (bp->pps_select) {
>                 val =3D ioread32(&bp->pps_select->gpio1);
>                 src =3D &buf[80];
>                 mac_src =3D "GNSS1";
>                 if (val & 0x01) {
>                         gpio_input_map(src, bp, sma_val, 0, NULL);
>                         mac_src =3D src;
>                 } else if (val & 0x02) {
>                         src =3D "MAC";
>                 } else if (val & 0x04) {
>                         src =3D "GNSS1";
>                 } else {
>     ...
> }
>
> Does gpio1 at offset 0 of the X2 window mean the same thing as on the
> boards that place this block at 0x130000?

Word 0 is reserved as a PPS1 source select on the X2 too, but the
current firmware ignores it and behaves as if MAC were selected. v3
therefore decodes it only on boards with SMA ops.

>
> The new sma_op check in gpio_input_map() covers the SMA case. The MAC and
> GNSS1 cases still come from this register, though. If the layout is
> different on the X2, the debugfs summary would report PPS1 routing that
> the hardware does not have.
>
> [ ... ]
>

>
> [Severity: Medium]
> The commit message says: "The CPLD component is unaffected, and all other
> boards have all three and are unaffected."
>
> Is that true for existing boards that get few MSI vectors? Every existing
> board registers spi_flash with .irq_vec =3D 9. ptp_ocp_allow_irq() skips
> that resource when bp->n_irqs <=3D 9:
>
> ptp_ocp_allow_irq() {
>         bool allow =3D !r->irq_vec || r->irq_vec < bp->n_irqs;
>     ...
> }
>
> ptp_ocp_probe() accepts as few as one vector through
> pci_alloc_irq_vectors(pdev, 1, 17, PCI_IRQ_MSI | PCI_IRQ_MSIX). Its
> comment says older FPGA firmware only returns 2 IRQs. On those boards
> bp->spi_flash stays NULL.
>
> Before this patch, a devlink flash without a component then did:
>
> ptp_ocp_devlink_flash_update()
>   ptp_ocp_find_flash()
>     dev =3D &bp->spi_flash->dev;
>     device_find_any_child(dev)
>
> This dereferences a pointer near NULL. The crash itself is older than thi=
s
> patch.
>
> So the hunk also fixes a NULL dereference on existing boards. Should the
> commit message say so? Should it also carry a Fixes: tag, so that stable
> picks up the fix?
>
> On those boards the extack text "FPGA image update not supported" is also
> misleading. The update is supported there; the SPI controller was only
> skipped because there were not enough IRQ vectors.
>

>
> [ ... ]
>

>
> [Severity: Low]
> This only changes which sysfs groups are created. The X2 still uses the
> shared ptp_ocp_clock_info:
>
> static const struct ptp_clock_info ptp_ocp_clock_info =3D {
>         ...
>         .n_ext_ts       =3D 6,
>         .n_per_out      =3D 5,
>         ...
> };
>
> So PTP_CLOCK_GETCAPS on the X2 reports five periodic outputs and six
> external timestamp channels. The X2 has no generators, no ts0-ts4 and no
> SMA connectors.
>
> The commit message says "so the X2 advertises neither". Does that still
> hold for userspace that queries the PHC?
>
> In ptp_ocp_enable(), PTP_CLK_REQ_PEROUT index 0 with a 1 s period returns
> success but has no effect on the hardware:
>
>         case 0:
>                 /* This is a request for 1PPS on an output SMA.
>                  * Allow, but assume manual configuration.
>                  */
>                 if (on && (rq->perout.period.sec !=3D 1 ||
>                            rq->perout.period.nsec !=3D 0))
>                         return -EINVAL;
>                 return 0;
>
> For indices 1-4, ptp_ocp_signal_from_perout()->ptp_ocp_signal_set()
> stores bp->signal[gen] =3D *s before the request fails with -ENXIO. It fa=
ils
> because bp->signal_out[req] is NULL.
>
> Should the X2 advertise n_per_out and n_ext_ts values that match its
> hardware?
>
> [ ... ]
>

>
> [Severity: Low]
> Documentation/ABI/testing/sysfs-timecard still describes cpld_status as:
>
>         Only present on ADVA x1 TAP boards (PCI ID
>         0xad5a:0x0410).
>
> After this patch, cpld_status is also created on every X2 (0xad5a:0x0420)=
.
> Should that file be updated the same way as
> Documentation/networking/devlink/ptp_ocp.rst?
>
> [ ... ]
>

>
> [Severity: Low]
> On the X2 this NMEA port is registered without an .extra baud rate,
> and the table maps no nmea_out block either. ptp_ocp_register_serial()
> only fills in port.baud from r->extra, so bp->port[PORT_NMEA].baud
> stays 0.
>
> ptp_ocp_info() only replaces the NMEA baud when bp->nmea_out is
> non-NULL. On the X2 that lookup is skipped, so ptp_ocp_serial_info()
> logs the port as running at 0 baud on every probe:
>
>     NMEA: /dev/ttySN @      0
>
> This is cosmetic. serial8250_register_8250_port() does not use
> port.baud, so the UART itself is fine. Still, the probe log is the
> first place people look when a card misbehaves, and a 0 baud rate
> there is misleading.
>
> What rate does the X2 NMEA UART run at? Could the resource carry it
> in .extra, as other serial resources in this file do? Or should
> ptp_ocp_serial_info() leave out the baud when it is not known?
>

The rate is configured by software at run time (typically 9600) and
there is no NMEA generator block to read it back from, so the driver
leaves it unset, as on the original TimeCard's NMEA port. The value is
only printed at probe and does not affect the UART.



> Separately, the commit message says the X2 keeps the NMEA serial port
> of the X1. As far as I can see, ocp_adva_x1_resource[] registers
> PORT_GNSS and PORT_MAC and no PORT_NMEA. Is the intent to say that
> the NMEA port is new on the X2?

Yes; v3 says so.

>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261203122416.425770-1-maimon.sagi%40gmail.com

pw-bot: cr
