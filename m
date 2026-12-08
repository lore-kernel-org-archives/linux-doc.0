Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.205.69.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759613;
	b=DkV1vN5K/ymqCK8vVWrYkYOFmHlmf33Tqhp8q1aMLba3x4kI8SxMOVgL2Szy6TjzsnfF
	 DVP5T8UG25QsYPRR7PUw/3f5pdHp0s8acXAxfkdHeK4rqmQhBbnX7q96hCUMNfx6H0uum
	 VwXmOOGB4l58Z4CbrlHUDeHhEKTW+fNsNE8IYUMWrT6ARPVKIy5QfbnFcoL8nVJMR6lYG
	 0br1Cq2031KJ1xI3T6jmya3VoDO6w2LvEpv/HiB29PxRlb5JKOtke60o4NlJisnvZg1VM
	 dD+BSbI/gVCSaHQzxEISWzBN7umn5pLB4qwq2HDcFq40G6sc/2y/24cM7VB5vhVq+fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759613;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Feedback-ID;
	bh=CsAzjwkdhSgVwu0FijNAN6HtOVTDof0muxNq+HeNG40=;
	b=YDzXWGA25PnKLEf1kAer0D94MTrJI+wD4F81ztZnBTxOZSYLfgM/xeOzR8fudq6/fqfo
	 d2T2At8EcfGMezerV7snYhxUzkNeJ+pBqcSrcFK5dFgf6MAdhubMdJN7OkOljucVAsY+E
	 yZXzjUtgaNDJV27TF8cOuJ+dOhWAtQajPjR9o43iXPcERWVcdUdxJVnN4eQOmOcywWKgb
	 Cw69drCuT3xTQoRftiMD8Pd6FXj1fSe53TetmefJt982zU4Yp7aP9emAbx9JoIe1pon99
	 Y0uo+irc7KXgCvoaKYEAgx2Zp87poKd8DuLBt8uutJwqj57Cyp8hVXc7UhsmP8EqSPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tutamail.com;
	spf=pass smtp.mailfrom=tutamail.com;
	dkim=pass header.d=tutamail.com header.i=@tutamail.com header.a=rsa-sha256 header.s=s1 header.b=TN6dapHN;
	arc=none smtp.remote-ip=185.205.69.213
Received: from mail.w13.tutanota.de (mail.w13.tutanota.de [185.205.69.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 334B2606A68C
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 19:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 334B2606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tutamail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tutamail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tutamail.com header.i=@tutamail.com header.a=rsa-sha256 header.s=s1 header.b=TN6dapHN
Received: from tutadb.w10.tutanota.de (w10.api.tuta.com [IPv6:fd:ac::d:10])
	by mail.w13.tutanota.de (Postfix) with ESMTP id 931401B55D523
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 20:53:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1796759611;
	s=s1; d=tutamail.com;
	h=From:From:To:To:Subject:Subject:Content-Description:Content-ID:Content-Type:Content-Type:Content-Transfer-Encoding:Content-Transfer-Encoding:Cc:Cc:Date:Date:In-Reply-To:In-Reply-To:MIME-Version:MIME-Version:Message-ID:Message-ID:Reply-To:References:References:Sender:Feedback-ID;
	bh=CsAzjwkdhSgVwu0FijNAN6HtOVTDof0muxNq+HeNG40=;
	b=TN6dapHN2yYDvoIdZ/18px4LE9qMfZp64oXBOaRB9nuC1YBWWShg6hBNjABSHL/M
	H8Vh02pxdrg4TdlVjjAO2KwpjtxvWwxr0+XKch/vwfOR8/43LXPGdnUryKNeC+2w48m
	1FNQ40nm9OVCFsoNtgzGG/vBpZRCHASh2QknXnnrRb4f0KOIektDqqj6QgoDu6XKVVn
	bteRMmuS4+A2RMn9DzeEG18kJFK+CC7VQyPo1pAHmqO8uta9RAdZAY3k07pqbnY6jFU
	4ueVZbr7Q1UINBulAOL+Vyxb2vFaIwQdKEnWOqk3ThUBBHy3vOEhziO8B/BrHgCkVoq
	aZq8fVhZOQ==
Date: Tue, 8 Dec 2026 20:53:31 +0100 (CET)
From: diaa.hanna@tutamail.com
To: Randy Dunlap <rdunlap@infradead.org>
Cc: Weijie Yuan <wy@wyuan.org>, Daniel Pereira <danielmaraboo@gmail.com>,
	Linux Doc <linux-doc@vger.kernel.org>
Message-ID: <P8MCuak--F-9@tutamail.com>
In-Reply-To: <67c481fa-5e3a-439c-b85b-8f5d6a3e3553@infradead.org>
References: <P8Hr5S5--F-9@tutamail.com> <axeWrhBivsMxdEDM@wyuan.org> <67c481fa-5e3a-439c-b85b-8f5d6a3e3553@infradead.org>
Subject: Re: Proposal: Initiating an Arabic Translation of Linux Kernel
 Documentation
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
Feedback-ID: 01cbfbe827ca15556467cfcd75a0ea11f8136bc24c270341993a336c35ba370df0453137136799997e8094fea70d7bf96a2349278b578bbf6f9b0ee8551dde550f:013720079d519a989e805fd4a68fa667fb38541cbedf83969bdb502c32739dedfdc676d739d3af4731031ec2346372c4a2:tutamail

Hello Randy,

Thank you for the reference. I apologize if my previous email did
not follow the usual mailing-list conventions.

As you can probably tell, I am new to the Linux kernel mailing-list
culture and still learning its etiquette.

Was there anything else in my original email that I should correct
or be aware of, apart from line wrapping?=C2=A0 (80 char rule)

