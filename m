Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287236;
	b=sjTkQeIvmff7eA7RWZnwTMB9vU7d4Pal+/ciFg+oF0Eit/Laggko7v0h8MakbAt6yXzT
	 w/kSE5rvGzqOFQG21fFhSkfAKdOuUAXT7rfFWT++Jdf3nA6Q3cVF9RuKQrtNnEp2LhkUx
	 Q2TNoLsKK0kjBBf+BSvqroBoZlsWuVYAzU4/Ggse7LCXhpzA4sIs2uO/ZJR1YsCL9Li6j
	 gQ4ZZ/f4cJ9FKCtVrWRj7nQHG3khMxZ/mmfDUd1+pGXz8U8StyAT+CmZxn1DtlrRPmMt9
	 lMlZn6cnQm7jirqK0d+x7MH6pIDLXJVy856WLDtUBTV1jPUkUIAue2NtMCmEPLGf1Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287236;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XL45Wv5pB5BO39wM4bHCbsxqrNrtL4otphCDB1BRlyk=;
	b=f/R/olSzZejxJoLVCCIJ5gYil9iZ7ka/VJLoE7M8hz09aLd4ElivH+YuUUvJuI+WwLku
	 4txTsuUmqQciRa5RYKCUOHFzhw0bF1wO8XTWq+2P8w3Ju+HWWdNDLnvsiu1898cISt1gR
	 pDD+fwCIRD1E9eNmkEyn6i6RoKGqW2ECxXx5xW5ulE6iCvrqgfNw/dDL9nKFuY9zsf9Eh
	 6Eju7H/ftuBHvxNU+XjVatz5z2IiGoSGca2IZT7nELZ7LOGnWpT2LeRB4slOgPDBGaobw
	 94mMuGVGrlNUA5q3jTMh0RuPuNUsd6POjGtpCZQHU9YnkT4MmwLpFvUqSz5C/t4GHPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mKpangjh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5814B606A333
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 08:40:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mKpangjh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEFFF1F0093B
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 08:40:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796287236;
	bh=XL45Wv5pB5BO39wM4bHCbsxqrNrtL4otphCDB1BRlyk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mKpangjh5NUM5LLxUcTlmipnWpVRSaEGphHJBNqJuA4nK5W8SsiWnmoVw+QpPWdLi
	 sCIo4K2q2k25qHAnhSfCm17IefZspuahYn8iuR89NgalX3TBUo3YCJDiXQ0EJBE55d
	 0J0nCQPEdptKo6o495UEsgfEJXTUHfBjZfs3carCxYO07ip9GbcqPM5AnKAJfQT7mj
	 vSQUvE5JVbj6mf0zUdaF50dQLf3cSaCR4ntQy+QIOe7CMXVSHOQGWn0eiBojl1k+HY
	 EBEFz/L5MIrsdWHam62FdF9ya3oJ+i1BbSWmq6oDF4Z0xNCwDakkteFdzP+xO7Tp65
	 alNgVwhE69C6Q==
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3aff2ab0808so3087271fa.0
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 00:40:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEUqbLPnfxtqZAdfOtle642/ICYbc9guqv/4gLB6QC0+vIA8btQ4uFZ2C626j3wstpN6lyWmBedqIg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9kI9TYW+nx1bA79N8asVVEFgB6tNjei4p0EB01+RfL3B0riXzD
	+cB74omnQ5kPoDf1ieMJoKhtovPcbjkl2J6I5C98SNs2H5Ko3HESw+VmaQe1upyydfxaoFZOCRe
	NujcfzpR2IKBq7o+xHoF+A62eXpkczaI=
X-Received: by 2002:a05:6512:2342:b0:5bf:f39f:cfc1 with SMTP id
 2adb3069b0e04-5c1bc800ad8mr12623670e87.31.1796287234698; Thu, 03 Dec 2026
 00:40:34 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-almondplus-offload-rfc-v1-0-703175c6340c@gmail.com> <20261125-almondplus-offload-rfc-v1-5-703175c6340c@gmail.com>
In-Reply-To: <20261125-almondplus-offload-rfc-v1-5-703175c6340c@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 3 Dec 2026 09:40:21 +0100
X-Gmail-Original-Message-ID: <CAD++jL=Jz=nZj8Sb3gWbt2UqzD8F+Nz_Lf8GNiXk2mXkSx9-fA@mail.gmail.com>
X-Gm-Features: Aa3M54oZcU-EeQaD9e3crPc0rtw6mY_vxxPM0jQ2BifFhC4MKmhDlv6AnBqJUZE
Message-ID: <CAD++jL=Jz=nZj8Sb3gWbt2UqzD8F+Nz_Lf8GNiXk2mXkSx9-fA@mail.gmail.com>
Subject: Re: [PATCH RFC net-next 5/7] net: dsa: qca8k: select the four-byte
 format before port activation
To: filipp.dunsky@gmail.com
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <f.fainelli@gmail.com>, Simon Horman <horms@kernel.org>, 
	Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>, 
	Hans Ulli Kroll <ulli.kroll@googlemail.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Russell King <linux@armlinux.org.uk>, Christian Marangi <ansuelsmth@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, netfilter-devel@vger.kernel.org, 
	coreteam@netfilter.org, linux-arm-kernel@lists.infradead.org, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Fil,

On Wed, Nov 25, 2026 at 9:50=E2=80=AFPM Fil Dunsky via B4 Relay
<devnull+filipp.dunsky.gmail.com@kernel.org> wrote:

> From: Fil Dunsky <filipp.dunsky@gmail.com>
>
> Select the requested format from the CPU ports before DSA chooses its
> tagger. Stop packet actors and verify the switch header state before
> opening user ports. Use MDIO for management and preserve both conduit
> MTUs.
>
> On teardown, retire flowtable lookups before changing the format.
> Restore and verify the two-byte baseline before releasing the format
> hold. The initial supported topology is the CS7542 dual-conduit QCA8337
> arrangement; unsupported topologies remain rejected.
>
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>

Over 1000 lines of code added to the QCA driver?

Just to handle daisy-chaining this with another tagger, or something?

The idea with the taggers are to work independently of one another,
not to incur enormous patches to handle this or that special case, they
should be re-usable independently of how they are chained together
so this patch is just one big warning sign that something is off with this
patch series.

Yours,
Linus Walleij
