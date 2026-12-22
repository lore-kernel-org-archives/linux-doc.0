Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980805;
	b=mG1RyYCN2At9I+dCbhuRO9Mfu61lU+hUSqebi9nrT2+v0OiamVb2UMHBJrtSIyd2ln1R
	 yq4rL4ba/ctLaBh3GTV3kV8I1srtgbu+1XucuX7ZlKEUtGSv4Kkya1MXBz+QV0Piu5MRs
	 m6q6sozkq5WAQfLeNh2rbP17o26nGr9oM2c3cFvnYmsI2J88sHMgXNYu5u/TPM168Hn+s
	 W4QJ0XByAyUI/a5aSWKDJnr2gJgW/848r9S+K2xcDdyiCywe3c/iK0mYVv1q35DM5s1Jo
	 QG6ODCjcAkMfTvKfMgMUVgFMM8XApb5u5+p5cZrJJSfKkaujhVqrv6resDoih1++4dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980805;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Type:Date:
	 Message-Id:To:Cc:Subject:From:X-Mailer;
	bh=Y9lkH2cBe1pXhf8iivw815dLkS3JoR/7ug4SAaLE2Fc=;
	b=1gmPVzUSfU7IWEyaUfVsoemqipQp9eGrAwFRGjvANOKqnSSNMpxAlfFd5vns63qRbB6Z
	 17LSw/J8kXvflhUai9pDjRvdsLnQFaQzFwdM3AYNeZkclorMwKhc+SKBSTo1wojyzpgbi
	 PDQ/TcoqIF+6GO6mT+UChMSxIGhD5f4uzQCsKIk/axHRNql1Wsj/yLnLcw1t33fWUZvdk
	 NbJxLe5wKEDhKobntfwOpCg2Nl8K5jmZwwSiG1VKLlp6pf5tSvyXqsvgQwqqjM5+F+ooR
	 D9b9jlOPMQ4XNy8fx0VgFDFy8BhStZLrjSOotyPjnZk44zvWT+bU2zWp+D3AvJPwoGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TnFj4FdI;
	arc=none smtp.remote-ip=95.215.58.123
Received: from mta1.migadu.com (out-123.mta1.migadu.com [95.215.58.123])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C2DF606A334
	for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 23:06:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C2DF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TnFj4FdI
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Y9lkH2cBe1pXhf8iivw815dLkS3JoR/7ug4SAaLE2Fc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797980802; v=1; x=1798585602;
 b=TnFj4FdI6Mekr7aBI3uVcvgtF3tx0hDg1NscRyrr9K81vUgmI7YjIWHwv8gfmAtqbVdmxhon
 acGli17cnGWaMQ0Gk/+qtu/XcY1wHLyYOQczXvnyoIjAvNBSDBxCHMhxDhJS0A7yJ/eLJWVBJHk
 OBG636SAgkcAFyw2JoIFJX4I=
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id bd5aa2cafdb88b9f;
	Tue, 22 Dec 2026 23:06:42 +0000
X-Mizu-Trace-ID: bd5aa2cafdb88b9f
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=bb4f0be0f302b74699beb9a60c3e03b3208633e498bfe2f4170b61b32ede;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Tue, 22 Dec 2026 20:06:36 -0300
Message-Id: <DNRMZZ1UCHDW.1PQ7S26D98T4@linux.dev>
To: <corbet@lwn.net>
Cc: <linux-doc@vger.kernel.org>
Subject: pt_BR tree
From: "Daniel Pereira" <daniel.pereira@linux.dev>
X-Mailer: aerc 0.22.0

--bb4f0be0f302b74699beb9a60c3e03b3208633e498bfe2f4170b61b32ede
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

Hi Jon,

Good to hear you're back home.

Do you remember we talked about a pt_BR tree in the Czech Republic in
October? Do you still want me to have one?

I'd like to ask if GitHub is ok for that. Getting a tree on kernel.org
takes a lot of bureaucracy, and I could have one on GitHub right away.
Patches would still go to linux-doc as they do now, and I'd send you
pull requests with signed tags.

If you prefer to keep picking the patches from the list, no problem.

Thanks,
Daniel

--bb4f0be0f302b74699beb9a60c3e03b3208633e498bfe2f4170b61b32ede
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE0pV0SgpuaEtg7BiSbAWK7sy8enwFAmsrAnwACgkQbAWK7sy8
enzA+A//WSfGqaWIT0M55bNvI3FSDZHrAnFYG5nES/qdLDpcFAfKC1D6mpZ9w2Ez
fv9/CBkGzt8NLVx6HLzM2VwHyKby2w3bdOyeROChYtQGlsVqp3BXXgI/W9V0NM2e
X90Cy9CGsZWMSJYrzKqDFkaaVK9tvEFfIItpWCpk1q5+d9Ual2cpuQBETS/lQahH
+AXyag5zxBN8Yy4KENVDoANfSrtwcc/fbBfeMy04AtflIuW3pm9z7tWlZPr5RS4z
YgNZQsTl2+MF2LTvs3fDVGWafJlfOspuV0ZK0i2Dr06KmlnZgvLphJ5k5zuINVHY
5A4HgJ/K+y3TCnYvileNco3htlcf3ACatSwyMPqDaOgwm50eCPEdP42/Th5FgRHX
tEEww5uawoga4x0uj8fj+CdGbcLgHG9kQA81cNSiLTo35FzVEFo6GO8gw0Kqx0xz
vOZb6mHafkWbszfsv6GbPUuKRS4yFqegENLjdhnicrTllxgShl7UK8Sr8UklblGP
xK2/uAWDrqeIjlfF/dAlC6psOKYBYLQHz95Ulcm55VHt14kU6RHtEI0up1NbzScv
JkrIkxSjwddMoi1WBf75UDMyFBAHbW3StI1YRHZO/yioyFxk29xdRSRlnnap3QyI
Tr/mUv3CzlNhXzodTUDwhPjiy9VPE2shxJuXRm3KLqwB3Z6d1cc=
=Pwd6
-----END PGP SIGNATURE-----

--bb4f0be0f302b74699beb9a60c3e03b3208633e498bfe2f4170b61b32ede--
