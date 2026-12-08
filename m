Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744800;
	b=Uig+QCWn6l+eYauVGdXLd8x5fKXfVoItl+c5zQcDCabGubXrvnMaj3Eom5bLabPZh7AR
	 ePhZovgm1Wb1URrVfzNvP1LWN/KUC5+wJkr1eg+gBqQ8/m3+twKzsp+ixDzGJimkYihMI
	 bbVF22wjLWrSzDCpShAFem/jsmRH6+ddHHZgawJy/nx39Agib+m0WqV9bgA+cgCQYyf0A
	 pR2LT8glYNFu63CqKQx304D3SdhxsR7d8N+wseCr4wqgnFw22HIx9bUDs0PCOmyTtJ+zG
	 1latkA9jST4DUOPm99sUqDgaUMvE8Je8gequSAIxeDb6wtit84EbmV5/VUJaquhBvZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744800;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=E8jJ/Q8nLMlr61e7nVEc9rNIYHnB9xJqueh/2oyt6Cw=;
	b=GROI+r5Yw+2k4bfuD/pNgUJyViuUYT9dVpkNLT4mw5J+00HLak8kQbyq68/CwXlLGAwZ
	 64SiBNJZKCPKsmW/gFT0rPQvre+5clM+Q4LNwPy7w3t4CtlPgpMvN592L5z4LFvHyTmKC
	 A/EFtIBYF9XN4WV+cPWde9KS30oxtXEknJtzROYRJ516E7lMJSwMhc9rhzruKX8cSh6XX
	 H/EWpiwRYBwXAmIcWYzVdS/44Oecx2gcE8y7cd5rRIbx5jMv2edPO2pX9A8+rSkomKUu2
	 BOfhf7drPShrmV0V6ZMmd2tKAbhVb+tWnGOVjCLiudYPz3tdHIuw90gmdfky78NEadg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=TyBaQfpr;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BEB2606A330
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 15:46:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BEB2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=TyBaQfpr
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net 3ED1C4065D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1796744799; bh=E8jJ/Q8nLMlr61e7nVEc9rNIYHnB9xJqueh/2oyt6Cw=;
	h=From:To:Subject:In-Reply-To:References:Date:From;
	b=TyBaQfprtjP0RC1Oek1DA2l7zA0nnRAdMw1grgA9ZDRwlCdeRiUGxp2rXpcCQuE80
	 4Keeunqa4DAC2GoQ1g2t5wKgtnZ1yBcjMuPBd3oxPtaeuYN0djq1E9HDW+Qadh/GvH
	 4Fj37kWpjGkxxJo8w0nK20DQIG96zxep5CVw0JMnCOXRqDLslbOGe75D7sB0qJ2WbA
	 CU8KahU+Ge1GlJIKMkI7JZJUbC5Mo/dMD4m5aOqvWRsqialhTowdvKR23rDRtBypIs
	 Xas1ULbaiw2qKwQFabRIi/Bg6VciiCqK8zR8DWtohdPEFAoG9aDf7rVbuZrEZugwzU
	 HVyEdAxGJKyrA==
Received: from localhost (unknown [IPv6:2601:280:4600:9f::1fe])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id 3ED1C4065D;
	Tue,  8 Dec 2026 15:46:39 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: diaa.hanna@tutamail.com, Linux Doc <linux-doc@vger.kernel.org>
Subject: Re: Proposal: Initiating an Arabic Translation of Linux Kernel
 Documentation
In-Reply-To: <P8Hr5S5--F-9@tutamail.com>
References: <P8Hr5S5--F-9@tutamail.com>
Date: Tue, 08 Dec 2026 08:46:38 -0700
Message-ID: <87ik1322sh.fsf@trenco.lwn.net>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

diaa.hanna@tutamail.com writes:

> My name is Diaa Hanna, and I am a recent Informatics Engineering graduate=
.=C2=A0=C2=A0
>
> A friend of mine, who is also an Informatics Engineer, and I are
> interested in contributing to the Linux kernel documentation by
> initiating an Arabic translation project.

I have to admit that I am somewhat skeptical of new translations at this
point.  It is (relatively) easy to launch into a translation project;
keeping it current in the long term is, however, a real grind.

You mention the use of LLMs to help, which can be OK.  But we live in a
world where anybody can already obtain a translation of the documents
into whatever language they prefer.  An in-kernel translation needs to
offer something more than that; it needs human effort to ensure that
translations are consistent and accurate.  If a translation team is not
willing to put in that effort, it is almost certainly better to just
tell people to use their favorite translation service.

Also needed is reviewers.  I am poorly equipped to review Arabic
translations, so I would obviously need help in judging proposed
changes.

For further information, see our new documentation for translators:

  https://docs.kernel.org/next/doc-guide/translations.html

Thanks,

jon
