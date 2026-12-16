Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797437516;
	b=Jl3fcLvalpY8sl85GzX959UroFL2UZ2CXM7VyF99I5e+CYuOQLxXKT6URI3FU9kqVd6h
	 LrtlOc+IOROLmbsdskWKOp65jyWOgTIIIwLgauIIFGE0TcbM9OMfoiar6LxPqYnOuzqnH
	 Bs7Yz+6z8zkAzb39gvXLbTvhWDuzC/OGQEFaUrGkbqMuT3FV4qnLtTkQ84+9J/BaNLbzH
	 N3Z5Atx7IR8FUCFcQWB2ESZZKvc7pgIcBBCeM+lxHYrKu0xnSPcGWQjZ/4ZUWt7UHtSTa
	 t7O+/qOiT21PZ3iPeJCU+83mFXGlFbBoVKLLjvTOGXfI+V4kszgEoJepp3Ni+USB5kA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NBFheaBp/3zCJQ2rEwftp6XbSNRhPj+WEOEJtHtzzLI=;
	b=IpqxePFG81ZyfGSDHdRpRrQhrwMKMNFamj9UPz92H1nwb60eZZ52zj/6FPe5O8nA9Qq/
	 vLsVsQHasJj9rTWJH17RHC6g6/i6acQyaHjfak4APJGg8F0jpK3GpKQkQqTWyHQjeOEMK
	 D1p3j5QfCEzPnIm8ohC6axlPl2WsnhmJFuSJgdm24mNbpWLHZjZkM1jruRgYU1ziw1eEH
	 0ZAcD/onmgctyNjdUeMOtxOL2605QQJ0Va331MSPpdfDqn1dfDAgSDrKPK7G/RsvhCYjb
	 bdP/a2xLfIIBiHcNxRXqWnCFjn9Omwa022WA6nC+v9hxQR9K8BHIJTr/39fy1vhsMkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zVbVro1T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.52
Received: from mail-vs1-f52.google.com (mail-vs1-f52.google.com [209.85.217.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A526B606A326
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 16:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A526B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zVbVro1T
Received: by mail-vs1-f52.google.com with SMTP id ada2fe7eead31-7d2b25786d9so1095439137.0
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 08:11:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797437514; cv=none;
        d=google.com; s=arc-20260327;
        b=gjSNXAYkpQEUL3OL9IxFfkOiwPZt02CpXODYPWvLqFGJFMuITDeIC1ouSYXSVnbONS
         kRvalQcngBeZGjprVgmzQv+1Vmdd+66sGkc9OIPf6CSV3BLuQwxeaye6J88zuVHJVE3W
         9Sp0WVvAKIoswmh3OQhHb1m2QHinKe+8ZR0s/OapLMzkhRjEn4oV4v1vl7N6KFTB063J
         TQc3hI3ob2Rbkwp40uYoK8hmTifCjO07qOGClxLVj7WqEv0EE2fxJSFrXglHWRM+REhR
         yO4aVqVWlUIEmAvI7a/KWk/Q3TmAi2GOzueGO1tmKkfo0QC4drV3jP76bPXi5MOVauzw
         Dwmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NBFheaBp/3zCJQ2rEwftp6XbSNRhPj+WEOEJtHtzzLI=;
        fh=mFqN/xf7nEhOMsxNVBH7S7c2VrW3ApfDXFwz2jIJO3s=;
        b=NwAR1Xe2Y/K1/PCmspPWxL0fTHWmoGEArtVTW4wBd2cOw/GoEQYGoDRIupoZN2BHym
         ayExG223W+k2y2XVFSV3mBvfzqpZ12XHrN4cS+K4uDHqO+mih6s1oBATqx83WAQgnD/1
         q1JP3zmXgVbLpvQb9EX5u92m0zr8ZvFCWtlXaW7C5FtH0LBaAxd+ZUoJGlNyQgNZUD2B
         fV7/DE/jv0E5mTb8bxGmHq6zuSmpCKAFmVw6alevBxW3fnST8N9h50OADfLwvkOFjE+I
         LN8sUF8+Hsu9CWXmgxKGOjS4jBLvPSTi7kFQMm6B8afwjoXCx4t3rLrUcKebhPFhJCVK
         rUDQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437514; x=1798042314; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NBFheaBp/3zCJQ2rEwftp6XbSNRhPj+WEOEJtHtzzLI=;
        b=zVbVro1TLhc9MeUXgLZIX22mDGfTrkeVklqmEzkY1LLmg/qVcYqWK4EMXq6QHhLJVU
         +E5LV3yt3dnwiZq78ZWp9R/Q7gd4OlZOyykM2B+Q4Qe7LCx9GpdP1oIr6FPN6sQ3NNsA
         LKZiPMHNBvLfk3Fhox1ad9GNz8IJdbBm3S7f+Qr79M2roAgYzfg3dzoDOhUMFDXAnkpA
         MUI9gExBSlPS1ejYbCxaC9HW8mMtrnhrzmVhp5QBIqaWURlShDyVr30V/l07uslP8wke
         4ef9bG6UeEvja+Dof9gcokf5hRfoDug7sLQIxldZHnYsyLnH7mXeURVsFUAe5y/+3OKN
         0AuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437514; x=1798042314;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NBFheaBp/3zCJQ2rEwftp6XbSNRhPj+WEOEJtHtzzLI=;
        b=NzPDWZxxK+uTAbBcJ8SvCZHdTKe1NcrXsKXAmBU9YqXUML3tACjBrwynPFKmORLe6X
         eiGLpjmUAm0iNlIUhww6Nkup+A1cO7d9qEwbA3DkIuQ8cwsLAhQNS3oxttCEhZ9lhJ3l
         Y1zfq34o8uj1Kqvs+LoRnlNxD8SC266EMyNuFQ4bE3x8XFM5totR8WQJ5ZuSehEKcmOp
         sMm9J8wqEuWb4x18IAH2YjNYn1uXQ8s2aF0IGe3T8raKx0r8a01GUuWot7lswV7X/Wpz
         HSF9GvzSH5ytM+ZR+nRj73NBBMOgjxWjOJY9C/txv8W2h5rCQygPiIrSyDVMxGUPKh7e
         pBnA==
X-Forwarded-Encrypted: i=1; AL+hErGraIBVb/uEznEXa7VGDPTaj7SgqtZuIfe2pQFfdebqAFFchB4wiZQ/yyTcqbqzKAiHm10UY3KkD8I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHd+jZesoQ/JpTrDlpLyNN+gr2nlmHt4MWXVN224xoDuOBzxet2
	glPq4EPi0nJHYQxuPz9l1czmYZ3Bek4ETsQNClwMuVisThBHG58iA3l/c3qA8+D+2c9w7Ny6ups
	h0I/FK8S0x6gCyE+xTR4SGLgRXSPpJJg=
X-Gm-Gg: AZFdTZfmwtAKfaeXixM2qYFjaQlcQA7VlWiSRfG+BVdnNAai0aANmt+nOBqJn5PwkM+
	Ccr1uWCn9G7hAe6dQhldgG6sr62bNgZYzb2mZbXpHFZi0kmgGYL5q/asF5GZeaySKXDZ06reCeq
	nJFqyjVVYybg9mKHTSoJiv3Tr+X3tYvgI/iPg1De40MrwzzLzx061aO6a9F3tXQVpUVtATBzWts
	ia8Z7P2FwDxFC0F8RLGlKZc59qxx57lmHpM4CpiYFypZCyxA35SMqspduDH0inlPOOHpjKXwNoe
	UV3zbZbW4xC5RsX88QjBG+l3IDCRf9qPvlGWIJUOGzVTzJeixN7+GwCHa+pvZUBDU5Vz/9i5FMd
	xWKenxUo9knQsnO8Qkshc+9TspRNXDI+UMuxxL9YimSxoXl5UqMFKc9aI+7nJfAdVLKsYFC25v/
	CgTGAENryp6F4pV5EZlcI1QcryNml1uEtqYxKZqtml9ToQRb1JTusRhEJGXznZMgNyNfsjeqkUM
	OhsvU5cY47w0eROGguiRv/eK357zl/HaTiquzNYByxAC0QA/ecLE3lQjGoxR/jg4apZlCvFqQ==
X-Received: by 2002:a67:e7c4:0:b0:7cc:26a8:e726 with SMTP id
 ada2fe7eead31-7dbd2622c4fmr1208306137.26.1797437514493; Wed, 16 Dec 2026
 08:11:54 -0800 (PST)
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
 <20261210-submit-acx00-phy-stats-v1-v7-3-d32bb6de5669@gmail.com> <8454f306-8224-49fe-83a3-e30460462090@lunn.ch>
In-Reply-To: <8454f306-8224-49fe-83a3-e30460462090@lunn.ch>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 16 Dec 2026 09:11:42 -0700
X-Gm-Features: Aa3M54q3YTOX-okNYLS95h1e9VsbKfq-RRF0dJYcm30Q3gIfrfCTDGGyCvcPclg
Message-ID: <CADvTj4qJHTZ2ZLdYda4wDqENgt46TUw7PEjARsRjPovvpQGFcQ@mail.gmail.com>
Subject: Re: [PATCH net-next v7 3/3] net: phy: acx00: report receive statistics
To: Andrew Lunn <andrew@lunn.ch>
Cc: Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Willem de Bruijn <willemb@google.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Oleksij Rempel <o.rempel@pengutronix.de>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 6:33=E2=80=AFAM Andrew Lunn <andrew@lunn.ch> wrote:
>
> > +static int __acx00_ephy_update_stats(struct phy_device *phydev)
> > +{
> > +     struct acx00_ephy_priv *priv =3D phydev->priv;
> > +     u32 counts[ACX00_NUM_STATS];
> > +     ktime_t start;
> > +     ktime_t now;
> > +     int oldpage;
> > +     int valid;
> > +     int i;
> > +
> > +     lockdep_assert_held(&priv->state_lock);
> > +
> > +     if (!priv->stats_active)
> > +             return 0;
> > +
> > +     start =3D ktime_get_boottime();
> > +     oldpage =3D phy_select_page(phydev, ACX00_PAGE_9);
> > +     if (oldpage < 0)
> > +             return phy_restore_page(phydev, oldpage, oldpage);
>
> I guess this is LLM induced. You should consider that
> phy_select_page() either works, or it does not. In general in Linux,
> if a function fails, it should clean up before returning. So either
> the new page is selected, or the old page is selected and there is an
> error. Just return the error.
>
> The LLM currently does not understand fatal errors, there is no
> recovery, the hardware is dead, which if phy_select_page() fails is
> what has happened.
>
> In general, don't make the code more complex trying to read with
> phy/mdio read/write errors. If it happens, the hardware is dead, there
> is nothing you can do other than return the error.

The phy_restore_page() call here is needed to release the MDIO bus
lock. From the kernel-doc for phy_select_page() in
drivers/net/phy/phy-core.c:

 * phy_restore_page() must always be called after this, irrespective
 * of success or failure of this call.

phy_select_page() leaves the MDIO bus lock held even if reading the
current page or selecting the new page fails.

When oldpage is negative, phy_restore_page() skips the page write,
releases the MDIO bus lock and returns the original error without
performing any additional MDIO transactions.

Returning oldpage directly here would leave the MDIO bus locked.

>
> >  {
> >       lockdep_assert_held(&priv->state_lock);
> >
> > +     /* Even a failed power-off can have reset the hardware counter. *=
/
> > +     priv->stats_active =3D false;
> > +     priv->stats_valid =3D 0;
>
> How can a power off fail, in a non fatal way?

For example, both ac200_ephy_ctl_disable() and
ac300_ephy_ctl_disable() can successfully shut down the PHY and
subsequently fail in regulator_disable().

The existing acx00_ephy_suspend() error path attempts to power the
PHY back on and restore the link configuration before returning the
suspend error.

If that succeeds, the PHY is operational again, but its hardware
counters may have been reset. That's why the previous counter
baselines are invalidated before attempting to power off the PHY.

>
>         Andrew
