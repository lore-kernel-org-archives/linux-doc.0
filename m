Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797125749;
	b=jSifuAFJ81TrQwyUrtQUsXXNKZTevgPjW/Swr6NKhSZ7+g3OaqCphyQxKwx5FIC3tbMq
	 ti/5agWZS6c2rbB1eIMouE6a+PWzfV+kCc9FqgnP+PjA0+KWc28cjC4M9+xka8Dzn/q8t
	 4ru/Gp8O14GegMbW7/oQwPkbFSpFZxa5y9mXyx5y6SEQg/E+nPy/GqLuEHkhbNDr9Vald
	 D7gmdG94w/7wEAU/UcullxkMoN80YRFo+ODKxEplBAbgxp63mhWWDUnhhEQG3Qumn55ZR
	 JWXjdu4SBWREUh8DQ1erSjjQlB9HWbmyM8B5CGbfyQ98c8qg48qY+qfDdV5sCprekQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797125749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=40Qh8LEJctfgxQL/1EeDRj+X8cDMnzRhO94LLzJnp58=;
	b=gUUKW3YmH09G0wYKJ1poFmIUtlcI04KeRYLcfcNZetTjFYRl01khjUYUr2WMeUrfa0Mm
	 9TpDrTrjwdZNlJIMiV36J/hHziAdfY3BxwKaror4iT9/DiNJdafHmyuBxpOmQlX+r+1XM
	 yvBMfjgDTp7KCvoR9fO9ojR7pthLz0TWiMXDlVGlyPcrDiFahTFVgC0k0Yls0KN00apE3
	 FyyialJN+9ZMKazzLZX0x9gHyZk036qZ6gQklpIEUvyK4jh7K8PDMJrSE4bdbrljL/Qtr
	 w0SXV781KJ3L5h6n/13VtKrCkXh1/tVZ5MRahmBvjO92grbQ+spOP063lblhCV3gXyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ks5eScxU;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91F2A606A327
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 01:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91F2A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ks5eScxU
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-862b952fb06so1774118a34.0
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 17:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797125748; x=1797730548; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=40Qh8LEJctfgxQL/1EeDRj+X8cDMnzRhO94LLzJnp58=;
        b=ks5eScxUlpulZezsAMM3DolryENOuGk6DpmAbjKpp3cMiGNjSWP9XSa+S5CHisyqFS
         L0zZZTbsCslyejTApXYgGR1IWPqczSPhhFqIVhCgkgSu9YIfmMkCyQvE0kec20PPqcNj
         ny9L2/qzajf1kcArKgS6DbQrFwY7lVPwFrlYPPCkt35XqPAeY9gWBjY9sNylejRs3q/P
         I0DtqNU0sUpuAHBCO9zCYesgRuJtO7AFAi/myXYmdgULVJn07gcoqi6vPHVDvx1n45Ec
         HixclMl63QMTd8PcSn8S3b2WQalVTpm724f8Cp0hFz9t/Zpbu0w1SypeFc9gxelERv+8
         2eOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797125748; x=1797730548;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=40Qh8LEJctfgxQL/1EeDRj+X8cDMnzRhO94LLzJnp58=;
        b=CcLFRXdJe9z/M9kFEaG4/cgYtUQIk1KSWSWXok3XxkVErYDGdeuRCfu46Oh7EMhMwc
         1OXUz6sSB/fXCqaKyNwRBhJLJkZ6UCT1sQG8ED13oN5nEhcXC/DVg3WgdBwKKDxg53J9
         PNzvKw4eH63qPSijb+wlKxJbvp2ie6CSPCR2Lm528TAJwO4DgtVmtxVdV623DhMo9Olk
         3ok8YF0Jjr66nk24NBVkZZ0okNR+KX5XuEVgunFYQqWONm5p2OcdlADWSoe0A8u1ajeM
         pwHD/JF9g5qnyJ5hYEVpnU0tr4J0RtffgmRK5tXMVsBgcSZ8N4/7mc7Xh5DIrxOuYD8l
         bxaw==
X-Forwarded-Encrypted: i=1; AL+hErFG4Up6IYfOcbc8r66D9UDlawVyzahrhCctmlPkzXt40UdjmiueGk7x1HAVOccAjX5Qmm+Sai/O7t0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/bYWUFajuQC1VuSe7IUCIFZ8wntLnH6y3QbC5/l4c2wmLXThyj
	Fb6PbRKtCslEbZ+P6bGw5UOiMr8tE8bn8v/oUP+FU0CbcX7n+6QhOmLJuRkXLbUEHEjfH3q2i7n
	KKL+vR6tu6o7huSraV0pQMaxV/U/tzQ==
X-Received: from jabms3-n1.prod.google.com ([2002:a05:6638:e043:10b0:624:3ec6:d2f2])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:3203:b0:572:61c7:bee2 with SMTP id 5614622812f47-57fed871c87mr3043435b6e.1.1797125748156;
 Sat, 12 Dec 2026 17:35:48 -0800 (PST)
Date: Sun, 13 Dec 2026 01:35:44 +0000
In-Reply-To: <axmHJo52PkPPLXV8@lizhi-Precision-Tower-5810>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208002704.2542659-1-samagazaryan@google.com>
 <20261208002704.2542659-2-samagazaryan@google.com> <axmHJo52PkPPLXV8@lizhi-Precision-Tower-5810>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261213013545.3361716-1-samagazaryan@google.com>
Subject: Re: [PATCH v6 1/4] i3c: use actual_len for read transfers
From: Sam Agazaryan <samagazaryan@google.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Sam Agazaryan <samagazaryan@google.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org, 
	Frank Li <Frank.Li@nxp.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Meagan Lloyd <meaganlloyd@linux.microsoft.com>, Jonathan Cameron <jic23@kernel.org>, 
	Asutosh Pathak <asutosh.pathak@linux.intel.com>, Vitor Soares <vitor.soares@toradex.com>, 
	Oleksandr Shulzhenko <oleksandr.shulzhenko.viktorovych@intel.com>, 
	Bart Van Assche <bvanassche@acm.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Jorge Marques <jorge.marques@analog.com>, 
	"=?UTF-8?q?Przemys=C5=82aw=20Gaj?=" <pgaj@cadence.com>, Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, 
	Jeremy Kerr <jk@codeconstruct.com.au>, Matt Johnston <matt@codeconstruct.com.au>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, netdev@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 09, 2026 at 04:51:50PM +0000, Frank Li wrote:
> On Tue, Dec 08, 2026 at 12:27:01AM +0000, Sam Agazaryan wrote:
> > - * @actual_len: actual length in bytes are transferred by the controller
> > + * @actual_len: number of bytes received on a read, valid only if the
> > + *		transfer succeeded. Set by the controller driver and clamped
> > + *		to @len by the core; 0 for a write
>
> 0 for write is not what expected, suppose it should be the same as len for
> SDR. after support HDR, some target may reject some data, which may less
> than len.

Makes sense. In v7 the core will set actual_len to len for a write
before calling the controller driver, so a write that succeeds
reports len unless the driver lowers it because the target accepted
less. Reads still start at 0 and are set by the driver, and the core
still clamps actual_len to len and zeroes it on error.

svc writes 0 back to actual_len for writes today, so v7 will make it
copy actual_len back only for reads.

I'd also like I3C_IOC_XFER to return actual_len for writes, not just
reads, so userspace sees a short HDR write once a controller can
report one. Does that all match what you had in mind?

Thanks,
Sam
