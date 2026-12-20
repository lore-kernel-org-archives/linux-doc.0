Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795807;
	b=0j1nXqY8ZQILkOhcOOX4KTOHBgCoTWLkoA33ahQPxS1W30qTgCWNVbTZ7NGy4RTDGs99
	 9iTa348GoOmAo7NqTJhUlh9r2JUQtFShfsOL7oOtVLLP4/mCZBRYWORA/nKuCg/Jbgef7
	 ZYlesUdmevMvhdXHbHKYjQYoLoWRtdQLICjQU2jmk46BsrELZJkDff3SLgAvN4U0Pih36
	 3mFMBVDC2nV+eAKQjOlXrKrvCaWPG5gVQMRJBh2QmXGAymTUfTUFJxx3UQ8cLzXhfHm1A
	 Lag5AEN04zd32JadKR+dC84PGz+BaXKCu44vosJPSrgyNgpZx0/npgeeAWtQcHF0Yyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=I/AAs3YkvKeq6fHGPbuiRsa5OtAD/VZJflMrjPZTt4M=;
	b=qJ6EpsCT6Xs/sf7ySu3jUCEDRe6WfxcE4lUD6OjL+DthcmgIUfEJp0eex2L5r0kzdvbk
	 QMLdms3niiJ49SxDIIy4IHt/o2fmKs/DQuZtoJOVWQ8OmvcKfWP0q/X1ieQ4E4m+/4JxG
	 OMkl+Cj3/weA0ZXZ8iixsanOsM6piFuewMP6+7I0egdwvsZEvQcOIY4eTR1J3Gw44PS/m
	 lldthRt5BV2E/y1eC+Zwe0ishFVq+bPBgG1rupb+fZAAmK2Afu1DAIUWinTatxeOdCjf3
	 Ec8URA6N7crJdl9qvCGAgILgAgLVfirq5H2YOPQ8CdyAjOc3JVfGVmmBkkvD8B9jTrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DHyblJD+;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70376606A31A
	for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 19:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70376606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DHyblJD+
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso240114f8f.3
        for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 11:43:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795806; x=1798400606; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I/AAs3YkvKeq6fHGPbuiRsa5OtAD/VZJflMrjPZTt4M=;
        b=DHyblJD+608BjUAg5NwsNaSurDrHNW7fynrM3PPRw4Df2MseO1irDSXP27u0igm3MV
         OxpHo7/rWm2whjAzmX7J/SKRYwITqvXfMS+LHgIqYs6VE7VsrqzB5kvJPygabzBPNXAl
         YKxpBxd52T5PkpqKk6XFbbnqNJMj1/3kc8SkXR89UrakQPPQl6zuqq7IvPcl5R0ESqfm
         jxF3Dr0dc+IL/2Uvl1O+NPR910vdsTlMrnIvB/3iR8ipzlyeXc89x5sCLvbZLoel1+TK
         RZuyQ3//EIsuAYBr2ZPuI+h/iuFd0j15jw++P55vzEfJtvi2XZaxCfKNUHXsKKuMfl+F
         JpLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795806; x=1798400606;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I/AAs3YkvKeq6fHGPbuiRsa5OtAD/VZJflMrjPZTt4M=;
        b=H2NevO3nG4kytuYRsnPEylJ/oUe7ZFelbYRttO6KzD6Zf1J/66ylJjo58mu5BE3xDs
         LJu8fxvNxroqA01PY7poS3baunv6DPxFbcFQGJOzdf2+xr8gvlBpFPrqnncnUD3eMfmB
         7b5hL5HchS0dzB505BPMa9WVqeomcyUeK9OlN27WbQPU+1lwQVYjw2yqax66voGQeAVv
         djtYkwq1KJG+XnwSNL0JGJM7Hr181hxN6ADqTnjM7mrLIf1NMYruuuhoiqbHf2GPtdrz
         u0PFZ5pLtuVnH6uwOV0xCOMXiwd4ADABMV1xw+JyzNfzWPtWeYWo+Ex0jipOD79fV9Dx
         Et6Q==
X-Forwarded-Encrypted: i=1; AL+hErGv5Jav6XIQDM//Bl+1vMrg2g8s90nXWYN8CepKYWRQJaGsfvqcen8IN6YH1AZgZU/gFxFF++bupPs=@vger.kernel.org
X-Gm-Message-State: AB4q+uENWZNkf5ci7u16vsYmOygKmS2DCliO/jPgOB0krmGC++LqUuab
	ixNg0yRPQinu2B2dPLSZc5f2shyKkLlKih1RyrjtNhqoMXrs+n8+DwVg
X-Gm-Gg: AZFdTZdszYRkgLwPkeBbTAswX3VD0jwABmIe6UIFi55wIn095KJwJ0TPtLU6X9TDzMI
	smIkCMr318ZGs205LsrBt/ywwmP9DoOmOWWJ6CUFWJA8BG6DRc+FIK7j1jSF2JqvacW4Vc8nwT0
	6dEc19QlCPlUg+bAP9B2XNuXk1npPlM7OScv54EMYkqLr/4bxtiNm9VtUUPfoj4oRHBd0GPZfDk
	u4AE+FxrnLv46TZ6jBi1fJG/or1VFg7WsVJKz+ZiQRD3TW+A4oCCQ7IipETSTaybr2HHqj/cQtB
	8Rt+otzf0iCeh+woONNOwb32wpInYx/20ZA3RLAbeNZkbbNg1HCyiJRIHuqNjhADSrzNItAAT5v
	0dWxwAsXdToUmhiRbmQHAMv+FLs7zLtgdx4AogiabQYcT0nXcTg0BKlQBbyAG4LsfeZsiBEqMV4
	DuK59fMwaPFhPjiu/+AkH3XcqhL+0sFeSYF9wQTELPk7pfzU9bRPJ1Va/LnfA4hb7acjODg36a6
	/i83Oo4z1WKZk4f3MQLGUT7mk3Ub0XPvyD4l09eEHbTSuQXKSnm8CtXVZAuvEHCya7e67cUHoA9
	0r2lYPfgfDtUQbO67IbHwoL7Uv9iNfnM9uB2tTlSt7c2R2iSOl1vXKoZaQMjyw==
X-Received: by 2002:a05:6000:40ce:b0:4eb:b9bb:6c48 with SMTP id ffacd0b85a97d-4eee3e77722mr8866367f8f.33.1797795805675;
        Sun, 20 Dec 2026 11:43:25 -0800 (PST)
Received: from foxbook (bfi180.neoplus.adsl.tpnet.pl. [83.28.46.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19de66esm11751940f8f.39.2026.12.20.11.43.23
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Sun, 20 Dec 2026 11:43:25 -0800 (PST)
Date: Sun, 20 Dec 2026 20:43:31 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: =?UTF-8?B?VG9tw6HFoSBQcm9jaMOhemth?= <tomas.prochazka1884@seznam.cz>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Alan Stern
 <stern@rowland.harvard.edu>, Nikhil Solanke <nikhilsolanke5@gmail.com>,
 Ishaan Dandekar <ishaan.dandekar@gmail.com>, Jonathan Corbet
 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, linux-usb@vger.kernel.org,
 linux-doc@vger.kernel.org
Subject: Re: [PATCH 0/2] USB: read strings before config descriptors for
 ShanWan pads
Message-ID: <20261220204331.6228ee1e.michal.pecio@gmail.com>
In-Reply-To: <20261214011221.850592-1-tomas.prochazka1884@seznam.cz>
References: <20261214011221.850592-1-tomas.prochazka1884@seznam.cz>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Mon, 14 Dec 2026 02:12:19 +0100, Tom=C3=A1=C5=A1 Proch=C3=A1zka wrote:
> Certain ShanWan gamepads have multiple modes, each imitating a different
> kind of controller. Experimentation shows that they decide which mode to
> switch to based on how the OS interacts with them. Specifically, when
> plugged into Linux, the controller currently ends up in Android mode
> (2563:0526, where rumble does not work) and when plugged into Windows 11,
> it ends up in Xbox 360 mode (045e:028e, where rumble does work).
>=20
> USB traffic captured on Windows 11 shows several differences from Linux.
> Testing shows that the relevant one is the order of the descriptor
> requests: Linux reads the string descriptors last, right before
> SET_CONFIGURATION, while Windows reads the device and configuration
> descriptors again after the strings. The rule appears to be that if a
> string descriptor is the last descriptor read before SET_CONFIGURATION,
> the controller falls back to Android mode.
>=20
> I initially thought, based on USBPcap, that Windows 11 does not read any
> strings before SET_CONFIGURATION, and delaying the string reads until
> after SET_CONFIGURATION did make the controller switch into the right
> mode. However, capturing Windows 11 in QEMU showed that, at least once
> the controller has switched to 045e:028e, Windows does read the product
> string before SET_CONFIGURATION, but also reads the device and
> configuration descriptors again afterwards, still before
> SET_CONFIGURATION. USBPcap does not show all of enumeration (see also
> commit 152f174a1361 ("usb: core: Add quirk for 255-bytes initial config
> read")). The host enumerates the controller before passing it to the VM,
> so the 2563:0575 stage could not be captured this way. More detailed
> testing with a custom kernel build confirmed this: the controller falls
> back to Android mode with only one of the standard strings read between
> the configuration descriptors and SET_CONFIGURATION, with the strings in
> the same order as Windows reads them, and with GET_STATUS sent before
> SET_CONFIGURATION. It ends up in Xbox 360 mode if the configuration
> descriptor is read again after the strings, or if the strings are read
> before it. Thus, I chose to add a quirk that reads the strings before
> the configuration descriptors, which is the simpler option: it only
> changes the order of the requests and does not add any extra ones.

Hi,

Honestly, I wonder if it wouldn't be more productive to do the thing
that Windows does, i.e. re-read descriptors before SET_CONFIGURATION.
Seems to have more chance of being useful for other devices, similarly
to how we made the quirky GET_CONFIGURATION length 255 and not 9.

And I have to agree that doing something which is *not* the default
behavior of Windows (nor Linux) for all devices by default may not
be a good idea. In theory, devices respond to request and the order
doesn't matter, but we have ample evidence of crazy devices that try
to fingerprint the host or expect a particular enumeration sequence
and simply break if a different sequence is used.

So reordering string requests before configuration by default doesn't
seem wise. And issuing dummy requests by default is wasteful. So it
seems that allocating a quirk for this is unavoidable.

A single mega-quirk to enable all the "pretend to be Windows" hacks
at once could be considered, but then it must not include hacks which
diverge from Windows in any way to avoid regressions.

Regards,
Michal
