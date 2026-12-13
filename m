Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203077;
	b=x8T7VIcaSrIuwugOY1GPSVp3bwddu+2fcY3H6lXc1OntAsFkHKwx3dWC5SIWnbJgISg/
	 Hp1Ze2BcwnZK85R+6V62H1dTF3HRy2O0PQxY9h7UCYiAfkqnUpLMBvIQYCqucskdYNflN
	 wjokWlVhI9trcB1KB4Q6JqD+Jbmr1DnSpZV/HNtTKacqokeIw5YlEPZ4LaEzNdubmauZP
	 0wKj0B+02qbJunlfEBGT219NG3MYF3jdZ/cEQDrkb8QcsmgtEsONkabe8ZIMAG0mvaBHF
	 P75YBFk3Q595+90f5An5KlcCXc/72BZUZBWqHIealaIBb3tnW+zT7l+2EqyDP8irucg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=e21SmqOQ39yGvko4pc1wzPfjR1qlqptmoKhVRuHCfeo=;
	b=eP+Ur6SiDQuTzdlGv1gsTRmcZLo9JoPLEOCx10BnzRjSgfeIMunAHm9D7iBCFR4miT8g
	 OOSn1QHn4uW/DMR/q2rra4kN9/aoL2KYoeJeTllDUAWOjK37nmLc7iDNg7u1qtyFw0yr0
	 DP6VeUWc1lVC9w6cRGZNaNQx8DjeakwgHSOsKzPCQMRJYOr4yxyabWDCz+MoNdanclHAn
	 Z5WyYVgUNK+SS6hK9TXwQR3eP4b86C2/ReTrwqFNzFjcZpwePPXnuNkQWJ0OO//kzRCpc
	 7zNfe9xq/af7x7cbkQ2Nq512egJ6l010f1/sPAxiA5glBsJDq5pn6XRPXH0MIEQRMug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cem9NVCG;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 285B2606A32C
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 23:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 285B2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cem9NVCG
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso19335275e9.2
        for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 15:04:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203075; x=1797807875; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=e21SmqOQ39yGvko4pc1wzPfjR1qlqptmoKhVRuHCfeo=;
        b=Cem9NVCGLWX03L+JlmMI7yTxuYmMjW1IkQmxaBb0ay4cElGZ86f2g6FBVDEEZaF6TV
         cFtiec+EVnUAIL2KwXtKhaJoNQp0QxakqXtT4FVcGOnOLespljijMnBmoj4Cbj5sjH/L
         OP8Xl3NIDx5Bc90sD+ke6wyv6UXqyROODlnI/mrtHLaPGc11vt19gXJBZ+0zybBQbcDR
         7f8du1rV27hfN1/rZgzWXG5l/hq2UaXcRhYGtEcsRerviuH70bXnA1+k9SkChIBauKoQ
         1KyzxWCgBHsZOhFslo4oZSJ876DSmsyOXLje5Sb4EVFfbg9fJrFtKT3bWIBAVXUWACkw
         D+1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203075; x=1797807875;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e21SmqOQ39yGvko4pc1wzPfjR1qlqptmoKhVRuHCfeo=;
        b=Vl0LIS/9farJAVDPLfaBbBhqSQ2BDHJLZVCpJz4rp4MUwP/zND09kxWV6JVK1DASUa
         wmzFXqeHaLoxM+FWuqZiqGzBjEzQJHfLp79crTS6Yi2N4EsU+0SzTF/pDDGCauZYAzrg
         5puzv1q9dUDaF/6c+MvrUwtOMU+xjMtJ+UQw9rGIQqJeUodUH8UAh2ko1R1HTWy+GgJ9
         CVsG/E+fjCZcOYHDGnWDLL/qThN4GMUfNHd4vWyLkEOEznLQ63CQCq+V3M+sgxP2EbHG
         9m7ZnOWVWBJdfC4DPHfou5Tvrcg1kUMsSMB/CzXv9JpFk44Sc33FBl1onj99OFnbbwhz
         vyEQ==
X-Forwarded-Encrypted: i=1; AL+hErHEVpMQFOE1QusEpDJXyP9ct2qR76LWHvFwg1pCx2+CUuBR1W003d+Jv5fCu6D1NLaRZ9rU6NBzdWY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+D494QiSKkAOceiMS9D88tClDHS/xPF2AhJWAW3chxKcdQEAlP
	D/yt9tPPB9zwE3KbN5ygMj1acixDqoQprmgUjaYpMHqxSJOuFt33xG0G
X-Gm-Gg: AZFdTZdmUqIafFVj7TcEYI1+sFu2gQNQAoJGM10xkT1GbSAhuI3fykRLe1Y4isCduoO
	fNNWX9NYFaR5jmqAR6RubZHfpoI4tbuOCJ5WafOkSSyFes8XQzF89gWuWAvedHNvGeYf6xuqEtn
	p+SR5pJhKB2azNJTM1FJOvNONZ3E0RxABaRrAhHA2vb2NVjyTyBJJN4dO6/lUL14nu7wfOwuQxc
	X34BWrhG48njxSMGJiUsR6ExvlokpLV0Z+ekASMbmKLPP4+EtVLRXzRkQcXAWDZqdWO9Nb7+giW
	/ZdABz1PUW8xVsiyqtC5UQOaqYC2xpa4jyYCo7pvxyJCbcIDExvyUOyCzneccVlxXGgVKHAYjbm
	i7uy0IJVKxA+VDl4b1H4TuwuRuzMwXf11eXzW/Y4RnxhUM+ZpJ2G296SklfETqcHFqh7419xLnC
	IiZ7eRRueO3bqzk5H8qSLu52zRREuxhQfRNk8s42QlkL680ZMPlQ3xAnAbX7EIpQUwDfANDObab
	d/MrtZXyCfSvolUz6oaGVwcKTzIPayjPN/ccepDwFSxeXfeei0b8jgzgFI1lgY68FWKsYRpcnpn
	dbiGDxPYEnFrKuP0d59NSi/8USllZTIjVly78nyw5Hit2hdBgTw34aFfisbz5XwH7vUFkYc=
X-Received: by 2002:a05:600c:4e91:b0:4bb:6b6b:fbaa with SMTP id 5b1f17b1804b1-4bc34d25218mr87882735e9.16.1797203075264;
        Sun, 13 Dec 2026 15:04:35 -0800 (PST)
Received: from ?IPv6:2001:8a0:c4c6:f00:de41:3df6:1bb3:e360? ([2001:8a0:c4c6:f00:de41:3df6:1bb3:e360])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27beed39sm264575385e9.1.2026.12.13.15.04.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:04:34 -0800 (PST)
Message-ID: <72c5cb3c00c0970eb6c82f22dbaab540659bc1e8.camel@gmail.com>
Subject: Re: [PATCH v6 0/4] i3c: add i3cdev module to expose i3c dev in /dev
From: Vitor Soares <ivitro@gmail.com>
To: Sam Agazaryan <samagazaryan@google.com>, Alexandre Belloni
	 <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Frank Li <Frank.Li@nxp.com>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>,  Andy Shevchenko
 <andriy.shevchenko@intel.com>, Adrian Hunter <adrian.hunter@intel.com>,
 Wolfram Sang	 <wsa+renesas@sang-engineering.com>, Meagan Lloyd	
 <meaganlloyd@linux.microsoft.com>, Jonathan Cameron <jic23@kernel.org>, 
 Asutosh Pathak <asutosh.pathak@linux.intel.com>, Vitor Soares
 <vitor.soares@toradex.com>, Oleksandr Shulzhenko	
 <oleksandr.shulzhenko.viktorovych@intel.com>, Bart Van Assche	
 <bvanassche@acm.org>, Miquel Raynal <miquel.raynal@bootlin.com>, Jorge
 Marques	 <jorge.marques@analog.com>, =?UTF-8?Q?Przemys=C5=82aw?= Gaj
 <pgaj@cadence.com>,  Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
 Jeremy Kerr <jk@codeconstruct.com.au>, Matt Johnston	
 <matt@codeconstruct.com.au>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>,  Paolo Abeni <pabeni@redhat.com>, Jonathan
 Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,  Randy
 Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, 	netdev@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org
Date: Sun, 13 Dec 2026 23:04:32 +0000
In-Reply-To: <20261208002704.2542659-1-samagazaryan@google.com>
References: <20261208002704.2542659-1-samagazaryan@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Sam,

Thanks for picking this up and carrying it this far.

On Tue, 2026-12-08 at 00:27 +0000, Sam Agazaryan wrote:
> Note to Vitor: the original i3ctransfer commit in i3c-tools has no
> Signed-off-by. If you're OK with it, could you reply with your
> Signed-off-by or Acked-by for patch 4?
>=20

Sure, for patch 4:

Signed-off-by: Vitor Soares <vitor.soares@toradex.com>

On patch 2: v6 is a rework of what I posted in 2020 (new binding model,
new UAPI, most of the code), and I have not reviewed this version. I
think it should go out under your authorship (From:). Keeping my
Co-developed-by and Signed-off-by is fine with me.

Best regards,
Vitor Soares
