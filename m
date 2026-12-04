Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796349880;
	b=zRsdw0t70+Bl87RwOOSaFkqxVCBem7FHg1UFTW5VyaDCNJH66C2Syg/KmyxNamReIMQe
	 qZhWlT/vjUZ88AeOuFPi1c9qLM0CENJrQcmHJVy9PfTZ8bxCSTQjYLX/FwJFilIE/EZPA
	 Qk1+dfqcJ+5qmLSnBoVQ4PBhYJKoCtcWJzpuF8Gt7Cm37oq86Dg/OspgSh2c7LA4i7NLk
	 D3RaMA+80CnkwRLILuPttZwcQ4mZeGigho2NSALO3rRcd76UfJGO72bX1Pzd8TU2TpFho
	 kKLeclZUgweW45kNR3UaM/ROsrWRm0jU93qSmKU3H/cub6jedV41LKN6eoDpFwrlDSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rbm9OOuEnaCmEUfpY80IJGLHASiXO4sCuEFkUVJxnb4=;
	b=FnYsi8ixA9tx+r4v5VqXGfoULiCz2PCHgOLU+4EMBsi6DW2yUngY+mdcCwP8nI6zbWWa
	 3f2V2RBF5Cz2dfZE2Eyo6yxa08NXqsw0dJDVdBBFcQmQdfh37q1YK/8ksH4ckf91664KQ
	 svmTmiJM7JnZIf4D/LU3oofdS24eq77v4+fgTO/P5BZtoaObZUSLwvrBSxRljZXmkuMUy
	 uKxmuW38rzXZYjUj7zIln4301/LhribU1G9DTOREwQM4MyP1W0b2ZJCdnP1mPaP7flSMI
	 P2elYJDUV3V7whmP77t4kyD0+8R7ejsoveBuIC1E31S6mBuGt7Nv9G8bdPWCRgq3Jog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dke+lFBp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 568FE606A33C
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 02:04:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 568FE606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dke+lFBp
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8b2f59de176so375718b3a.2
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 18:04:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796349879; cv=none;
        d=google.com; s=arc-20260327;
        b=tBDXRx5vngBZ6QWWmeYWbaBRDaJHyJdFIn8VeyeY05ZFYy1nQ6BUhsgArqfIO5Efga
         mXfda6IMD1LHm22y3Z5hZkJccTWxmjuOMOMEzNV9WYVy4Yc4At7giTUezsJcgiFyVUg8
         VjmSLT7RdV8JcC+u9VcW/+BPPmHzHSxCBHsQ/yzhmALrYUXVtEp2nllNoLnp+wUYdx9s
         GZiNMlXHD+FKlaua3EPWfqUmqr19L7APjOwXD8B92hyUterc8hIGhV9wGumf5BRjY9Mm
         /vf5kNBuXfuM9SsGc6qkKDCJDlbLzxsIM/TwmrmKoA9fXMdP+PAJUT5nEfax4q+OlHtZ
         bUlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rbm9OOuEnaCmEUfpY80IJGLHASiXO4sCuEFkUVJxnb4=;
        fh=rmGt3r0fswiWFxDstDSpnlY9JVXkmWxCMsToeQr1iYw=;
        b=lZ3d3X0VbPz1QUuSTQ77Fw+4gKwpIvKxxaxrDEvzHWf1dJZ6jcphVWPNZZTUnOXNxA
         eVSZUw0hXyFy6FKjYvrqAEkGFypi7pXQcpRmo/gGBrRAsbZSb+GNd7K1g8WbmP1BMayr
         Gt3BXz+FVd6FdSzmGDsWOeFBNnbmm1Atplnb9RdokvVWA39eZoJv5st6QFx4yagHGo1t
         D/y66UWGFcET+9tv8thsw+IVE/YllrbjdSMmHtkVKWlrN0FJw51EgkJUinMByrwn7ZH4
         yFUWNbCbryBvnQ6cuAe/43TD+e5bxRTG68M25w1oWSl5v17EGc4EwcdT9ap5yWEqp4LU
         xE6g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796349879; x=1796954679; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rbm9OOuEnaCmEUfpY80IJGLHASiXO4sCuEFkUVJxnb4=;
        b=Dke+lFBpJqQn8Y+lfn+qyTWcI63WHTtCnFrHN4jgrPOPQvn+kxClgIzd9deeUTCBCO
         AY8bYh/mjSB3KG8Vg5M0uxHt512mC5nhDEIVBk88hOqPynwr6/Qk4uqINaorxXxWzTjO
         95g+fBgYPaMN/iY8249/1BzY+PI7AwEFgQQBJxsKY1MVtVLAnSUC1f+Q12ioZf+TP6SK
         wvuMKQrMGdEx+OyVnZKghan4jr3jx1bvyfl0mPnppTt5ugfddI8/cKSzWwZhEON4cZOy
         eOVjFAy2RSDsWk7NdaoExjG2uUdTaTRne34+R7zxZG/edfV6JncBv5BFT9rIv9+iN670
         AzRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796349879; x=1796954679;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rbm9OOuEnaCmEUfpY80IJGLHASiXO4sCuEFkUVJxnb4=;
        b=dhwsv/CMh5ovdl2duMXLhYqN+73aXEvSsYo7r/eH/zhHEE+jxRuTxUPJFD6gFh2XWo
         hOwWGzNy3VbgaNwiF865YvXXLeBz8TrC08SrNbj3VFIXhrbWCoDCPD0uKa2hNBfiZVf/
         g5KHa78qohuYQu+UhERKWF6s4KSYm/lRNBoEfRHw54fN9DV6HgDafnX/aKjrNWkKvKaa
         mW4syfe2VM69fCV4hcOJBuuO2npFZjkH4G4OOS/BHR7++ANn5YbrvL+dzP1NxOlzCJZI
         s9incvL8jk1JLxL81rEeiEA7JnMdZoBUuZuKJ5t2MVgEb0K6Jo3cgiUvADYCRsYBG7QY
         JDdw==
X-Forwarded-Encrypted: i=1; AL+hErHsLbl0Ja0Y32kQp1Oz7ogaV6LDuAVr8Eno76KAAMccwMmbQD1JxRM3q1BI/+GT23mkvfZ5UAYMhzo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vo6ajH+UrDiwFEZm7PvJDESwIEalneoBKDzMNgbMvkN5gsjSu
	H5RrChhurq/b0ztXc4Bu0pgnt6RCOcZkksrehC4jJ9oHosb3/xCObP5csTxpaF/QdlAPfy5AZxJ
	ArUs1xr6mHIfHSg2JK19iZc3u7rpoVzE=
X-Gm-Gg: AZFdTZdHfuDKlILJZCpUTrb0m0ohWKPbP3jyNdPJIo3Rh9V1Ot8FQ+fZeMlC3ELSZBQ
	K4FLrj2KQ+j37WODsC8QCJR6RHvQ/oODkbOPSpe2rabvy8kDcEfd6i2j0KPwIZ/o4niMhwKyTTW
	lkGvL+P6VXRVaP6843zj+HoVPHb69FH3M3p+NEn2Lk9XbTDdDW1ImjlkLTVsVZEkU2pmkzT4kCb
	NgU0DoRuBSbYS/YqBI6vAjOMsytI8FxgJl8QaJVZBaAn4Yntlord9KXG7f6My7Sl4SQvSSf1uVv
	tPEhLBJOIlvhveRvSkyqArzKxHUSe7uG1slttNewoNpzcEZjbbMAg0M/u2Ol4WlSnN9Tv85GTNO
	2yvb5x2Gl9lNHb3Low6KWxvs66FFuitkF/d1KCX8=
X-Received: by 2002:a05:6a00:950c:b0:8a0:1c79:b442 with SMTP id
 d2e1a72fcca58-8de2752b9dbmr763325b3a.0.1796349879389; Thu, 03 Dec 2026
 18:04:39 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20250511204427.327558-1-lkml@antheas.dev> <20260803221614.59324-1-derekjohn.clark@gmail.com>
 <20260803221614.59324-2-derekjohn.clark@gmail.com> <f8b2c85a-2800-c9a3-4e56-7af4c53823e5@linux.intel.com>
 <58a9c644-98c2-47ee-b083-0d5b19fa5053@roeck-us.net> <CAGwozwGdwhE6Sm6oa2uxx_sHfFNQ6fHYnAhYHkEPQcp_Yb=Z6w@mail.gmail.com>
 <CAGwozwFUTagam+dr0SXyziAMz1MJKcYMYUgrogFcmvEaE1X0UQ@mail.gmail.com>
 <CAFqHKTmQ2R-UAP9rAZzoxe=p-T1_JKPU1NaQ2ijrVg0RXZEHUA@mail.gmail.com>
 <CAGwozwGUAEb4Q9pfd_+aXMw2P3qY376F+usPHdUFO5Q6mV_ATQ@mail.gmail.com>
 <baf91d42-13dd-41eb-88d7-d6311ee0d9f9@amd.com> <CAGwozwF00=zMvJKrjMG7mO18zRqSVF_Pz4DDf+og0giC5oSRcA@mail.gmail.com>
In-Reply-To: <CAGwozwF00=zMvJKrjMG7mO18zRqSVF_Pz4DDf+og0giC5oSRcA@mail.gmail.com>
From: Derek John Clark <derekjohn.clark@gmail.com>
Date: Thu, 3 Dec 2026 18:04:28 -0800
X-Gm-Features: Aa3M54rrUfoMDhMgP04cVSa7uZfNTtVUeHwTlWjiOnGXbmFw4DATopiU7gsPmUM
Message-ID: <CAFqHKTm=iJrLzHVUma1djb2W6AUF+B_1oNK16GdmM5nJN4-haw@mail.gmail.com>
Subject: Re: [PATCH 1/6] platform/x86: msi-wmi-platform: Move guard out of
 switch in platform_write()
To: Antheas Kapenekakis <lkml@antheas.dev>
Cc: Mario Limonciello <mario.limonciello@amd.com>, Guenter Roeck <linux@roeck-us.net>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	W_Armin@gmx.de, corbet@lwn.net, jdelvare@suse.com, kuurtb@gmail.com, 
	linux-doc@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>, platform-driver-x86@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Oct 26, 2026 at 9:44=E2=80=AFAM Antheas Kapenekakis <lkml@antheas.d=
ev> wrote:
>
> <snip>
> > > SimpleDeckyTDP uses a combination of RyzenAdj for AMD and RAPL for
> > > Intel. When set to 7W, users report 25W power consumption when using
> > > the kernel driver and 15W when using simpledeckytdp on A8. 15W is the
> > > correct value for a 7W envelope on an X840u APU.
> > >
> > > STAPM should not be required to use or deviate from STT. Both of them
> > > should have equivalent behavior and match ryzenadj as the underlying
> > > DPTC hooks are the same, ryzenadj just accesses the mailbox directly.
> > > Using STAPM is a workaround for buggy vendor firmware that does not
> > > control boost values correctly (SPPT/FPPT) and is what the first
> > > generation Lenovo Legion Go did as well before they fixed it.
> > >
> > > STAPM as a workaround works because it uses timers to control boost
> > > values, so they decay after 2-3 minutes to the steady state TDP set b=
y
> > > the firmware. STT boosts for as long as the device thermal envelope
> > > allows. STAPM is deprecated by AMD, only STT should be used going
> > > forward. +CC Mario
> >
> > It's up to the OEM to decide whether they have programmed their firmwar=
e
> > to to use STT or STAPM.  They should not be used at the same time.
>
> On BIOS configuration, not on runtime! The patches here based on RE
> configure STAPM on custom mode on demand. I did not even know this was
> possible.

Antheas,

The DLL is a bit opaque, but from my reading of it the expectation for
1T8K is that STAPM (They call it AMDSTAMP) will be off for all custom
writing. That is what my A8 patch reflects in this sub-series. When
setPowerLimitAMD is called it checks Should_ResetAMDSTAMP, and if true
it sets Is_On to false and clears the bool. This is human readable in
ILSpy on the API_UserScenario DLL that comes with m center if you want
to check my understanding. Another read on it would be good to clear
this up.

Thanks,
Derek

> The purpose is to make the "custom slider" behave. Lenovo did the same
> thing on the original Legion Go because they were not setting boost
> values, and STAPM decays to the correct value eventually. Should we
> bake this in the driver?
>
> > If their BIOS/EC is using one and reverse engineered software is using
> > the other, you will expect problems.
>
> Correctly implemented ACPI should 1-1 match both modes, so we do not
> care what the manufacturer did. Caring means their boost values are
> not being properly set.
>
> Antheas
>
> > >
> > > This points to a BIOS firmware issue. You should consider getting in
> > > touch with your MSI contact for feedback and to plan a fix. I do not
> > > have an MSI contact. And yes, I am not happy my users have to rely on
> > > third party unvetted plugins for basic power controls.
> > >
>
