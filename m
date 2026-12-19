Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797642846;
	b=DcOTFqM45JhUmkMVFgPHZpK4sOmPCnIXUfdu2WL7ywp/kyd4ADko9Fgz2R61ZJvx7C4T
	 alBdpYdyltbDpx/v+j9eEYokNdVLzVbKMF1aV4rz0HZv7meghEcAG9zb1micJ7CANFhBF
	 jHBaoHFyttj2QbkZqDifPCQGGTujI3a3p+SyQP863qRr3Wi//cjBDshblfGzco/WV4a1l
	 G3ZuBoq0vsC9ooUtYWDfRb8Ksa0VBjiHnTZar02k73i8m+nz1FhEfFhxm/WPvlOG8Q5BR
	 eRval5P10tfgdKiqsCeKAkPs3ugr6sYUWaqcGwTwEoH38Shrb7iZWwJQrzzz5nS9C4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pAO02CXV0NzBr1e7DVItKclHFNSMmud1Wz/+feiJUic=;
	b=ms870q4fGsj4GV4bZMJW+pODpkVUwrmq2BlR+1KlyESytG5MIOQ0vNbtusccO6cZRGKL
	 MEv36EoRFtnLPt2c/OjzgkgiOVjQ7qD/Hcw/KCmfKKOcgySRrU2MjtKr5bwT+s+lyLG2g
	 HJwTuw951Nox1Ot6nPPu1eri85N1lVM3C6zT5PGygRTnyruIwvpx/O/AA4/bxZgEj/8+Z
	 4f0Xq1Hc2rVIeqVmYlXHK2v61rljWh2NvfqeMlqfAd0upp33ELUmJojHLHPhHtWYElPwu
	 Nke/uHqwWeC96XLxNY8dtACrUwkTHq7J4YdFiGn+eEBMCoMvWqcuL5lRL/D5y+gyg3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gAicVbdJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62E25606A32D
	for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 01:14:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62E25606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gAicVbdJ
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5f1c50656d8so639427e0c.2
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 17:14:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797642845; cv=none;
        d=google.com; s=arc-20260327;
        b=WyFxyUGuolBRR0Gs2lHg+tE33+GwhrA5MsVyesJiuRPpBHtiK88PWn7wPFaG1GvrG6
         ZUz57JBXFxMTbL56G1vVld5rBzuRWz19FGwZq7FBjS5yAEeuJj5UeaVenUUn+vgqeRAz
         rkt9c2HXVlQIWO9xIMmtJORUvb2Z3ohd51/VHzuwBM3xyd2hPF6RaPjQ8G8L2kvQeiZy
         P7FkHD+zUOGU3hUxg1L3KjhqQq4PSzzCrQQOaofsh3dPn2vBekTgM8dJohIWKCiA7Wmb
         dyW6/FRH7ev0xWc105cAY1MDVtuFnGwSyUBfPPCCzbCcp7kyMkPSds3zAqpUSWGjXHCz
         HJzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pAO02CXV0NzBr1e7DVItKclHFNSMmud1Wz/+feiJUic=;
        fh=Sn071ihBKPD6wTfybITM1NutxOIcGoH7mEA1zRMwyH4=;
        b=IS+JwDjTZpuG5GSFn20J4X64PbSZzXji3Nrzmi5En4D9NG8wpPx0xgpHcRLrZ0Xne9
         Xr2HnY24wmgIU3DkaxLNgu7SZ6Jm2/pAFmEI7vpk/H1voy3PcyFvRvxlK82+94FQnTW9
         jPleCXiSHTHQxwqO3A37NFqQLjAfmxb28uaUbTOTkrTDuPle6gqvNyZrw8GsZ5tF3czA
         4X/i+7uD52aoDSBYgnr45cen41anr6gWa1Vi16MLue2Il8X6wDvdNnPO73q2Q2S/wFOo
         1EVicMAJVaDO9TFXmwnjW1pth2KBKPyi7STi510TUzt5JdfL3lH0A8vo9dPGGEalol2I
         6jzg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797642845; x=1798247645; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pAO02CXV0NzBr1e7DVItKclHFNSMmud1Wz/+feiJUic=;
        b=gAicVbdJkVOaGT9B9JtQN/z4KO+Wbt4f5SR7ML9Frf3kUlo1FdyauxHGexVMj8xP3q
         UU+AaYJtg3S30zA8+jjsWZyz8xxncDJ8wtBnrn+uCBBoloaQLBGtMsK8m1ooJeUk6dFT
         /JGl7w2nRIrJUJIRKoCgCx+cft5ru7DeWpod/UFaJihwa5qEGoYgVyj+cJJzLSnMLO3z
         NpvNcrSKVrbkuAanTClgbtGljI0gnvyi6p4JBKYsMkmtmcI9FMOCm7wtLL+dMZpA82dR
         nknCBtRhTZuVABYSNpr0c70d+YFXItfK7qqzI/oeZGu197BPwzUiNtVljQy5vlDyLKiI
         6dTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797642845; x=1798247645;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pAO02CXV0NzBr1e7DVItKclHFNSMmud1Wz/+feiJUic=;
        b=faaKuw6/9jXgaoen6QhfZBSaU2KIxJrcu7q3LC112HCV9EaDj2FN347tRFJWl3I5pv
         7ituBujO+BAxOWYLx+eLgEzCDgjcJWVo7KJI+wFFmUK/7ygMq0dnT0nzkXfEQ54FtZRv
         b8Vjpcq7aXKPr8h5AKbqGnMNuJ9RYE8wFAhHVzrdUbKxi2q0SpQW5Vr01adAse2m84fC
         fUkykU0FWdoFXe8AljZ1PD3S/AFkNRiRIo/QIW2+P75ouon7zGxgu7K6R6JbTCCQtGE8
         utRj3O3fv6XAjNhds2hQL3KlyAKpbfOOHg2hhrAXptszl1Id7um52TFKN8p5PDinwQ90
         LBCA==
X-Forwarded-Encrypted: i=1; AL+hErHFDNwzh/Yogpv9TcHmOwlqokZFxJE2t7TzZgYsgcU3zbGTdlqU0yaHuTchppawhmFlL09VWKX+6Fo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsie4nGTD9gLqibANo3zzUmZDTF7snONFS3F1h4RglHC2TyG9W
	YjxsDYJ35ht4fcusw/+uByvOUazcL8++cUUR5s+clRhEsFvuFJIxCarQxevRV3fSuCSNrsN+g59
	eEbCa7qzNgM1yKhc3nnn6wmulU4utxcQ=
X-Gm-Gg: AZFdTZcnu9EvuT/Om2EufJa3kMQQaiChqoBFg1kd4FeS6MQaDjQAFYYpyvh5IQ5ryhW
	c5PO6KN942NpTm/6EJ1XrP1tthFmCAyiGmSPa7neSNJvqsD40ybjz1FFhLd/X0wlQWBMdqGYNIH
	9vJF80UNph2CCouWVn0gUufhqT+WPkCtTIce/B+u9rtKvg33r/oCAEg3V2MRgPcwbo24Ualfglg
	bs8gT8CopD1a/i1+HsxqznL26kxut0TZL+14/EY4iwitzNXajoDH1erG8EKPbYm8N9Lm1eGcfSL
	K7lD2o+poIJMSR6cAsGQ2pfBtQRv9oYYia9NPQKOTkGb5sxUE4hGnhro/R95kWhoj4GV6pMTEA/
	b1Vj1WiQNvasJgzBa+aaARG1TSrr1i7nhoFwMMJ52oHemL9ye2mPamluYfow0nsubNT6arD+IFg
	qKhw/poW8cnZaLgJoxux5bKByyYWPqIq4OIW4WP2amrKw9ro9+xROCVC71vwl/kzBKCfTgx2lxD
	A6G6McI06WWR7KU6fzvfQxnZEwMkgD81SA220LtC+choq6vnBC+
X-Received: by 2002:a05:6102:292a:b0:7dd:8c0b:ba05 with SMTP id
 ada2fe7eead31-7dd908c41b7mr94284137.32.1797642845292; Fri, 18 Dec 2026
 17:14:05 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-submit-acx00-phy-stats-v1-v7-0-d32bb6de5669@gmail.com>
 <20261210-submit-acx00-phy-stats-v1-v7-2-d32bb6de5669@gmail.com>
 <2d96ae6c-8e91-43b0-9a20-1d5887273737@lunn.ch> <20261218165645.3d0311dc@kernel.org>
In-Reply-To: <20261218165645.3d0311dc@kernel.org>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 18 Dec 2026 18:13:54 -0700
X-Gm-Features: Aa3M54qcrg_K2lAoYY2As__-EMNVO8InXFt6vvWXNYYxQkOZ-txpBJRYf6NsvpA
Message-ID: <CADvTj4oP5Qn2OBghSo2B9+3hQvXqLGc48r=BUSWfzinY61M=xQ@mail.gmail.com>
Subject: Re: [PATCH net-next v7 2/3] ethtool: document PHY-dependent receive
 counter coverage
To: Jakub Kicinski <kuba@kernel.org>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, Willem de Bruijn <willemb@google.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Oleksij Rempel <o.rempel@pengutronix.de>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 5:56=E2=80=AFPM Jakub Kicinski <kuba@kernel.org> wr=
ote:
>
> On Wed, 16 Dec 2026 14:23:35 +0100 Andrew Lunn wrote:
> > On Thu, Dec 10, 2026 at 05:17:56PM -0700, James Hilliard wrote:
> > > A PHY can count a frame with a bad FCS in its receive frame, byte and
> > > error counters. In particular, a frame error count does not tell us h=
ow
> > > many bytes were in the damaged frames. Describing both rx_packets and
> > > rx_bytes as successful traffic implies a guarantee that these hardwar=
e
> > > counters cannot provide directly.
> > >
> > > Document that RxFrames and RxOctets may include errored traffic and t=
hat
> > > RxErrors can overlap RxFrames. This also covers PHYs that count only
> > > successful frames, without changing the values their drivers report.
> > >
> > > Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> >
> > Reviewed-by: Andrew Lunn <andrew@lunn.ch>
>
> "may or may not" sort of definitions are pretty useless for the
> consumers IMHO. The commit message talks about how hard it
> is to subtract bad bytes, but the documentation now adds:
>
>   +Do not assume that adding ``RxErrors`` to ``RxFrames`` gives a total.
>
> So frames.. AFAICT there was some back and forth on this topic (why not
> subtract errors in drivers which need it), but I think we swung too far
> back.

So, doing subtraction like this is somewhat complicated when
it comes to correctly handling edge cases, the values are polled
separately which makes things somewhat complex as you don't
really get an atomic snapshot of both values at the same time.

We can do subtractions for frame counters but not byte counters,
in fact it's AFAIU entirely impossible to do for the byte counters
since the hardware does not report error bytes.

Since these are likely rarely used diagnostics I think it's probably
good enough to just report them more or less as-is from the PHY
registers.

> In my mind the definition of "success packets/bytes" should
> be what was passed to the next layer.

From my analysis, that isn't possible with this hardware as there
are frames which affect the PHY counters but appear impossible
to forward to the MAC.

> If we truly can't do the
> math that's fine, let's add a small asterisk. But let's _try_
> to have consistent definition across the devices.

I mean, we can't do it with bytes on this hardware since the PHY
hardware does not report error byte counts, and we know the
bytes it counts include frames that increment the error frame
counter.

I'm guessing precise behavior will vary a bit in practice between
hardware so a looser definition is probably the most practical
option.
