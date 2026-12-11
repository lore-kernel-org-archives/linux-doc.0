Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979380;
	b=F/cRQ9AkiMNTYaB8/uXJCZCTaXC0YBN3QM1R2XXqsZvY4QYDaYoPq24o5n0/2AEMtReD
	 uJjPG/R49zdyBlKtv0Y2n+kDcL8dN9PwPscyhEGHdb0V9y9jcd1ME+TJSJaH+Yk0QWwr2
	 Td6IjJyHBHaGRIygji8LJyeoVq7hPS+/Gp3IXw93sUFfagwYuGPDZeFkdbN+GdSVxfTY8
	 5L2BlFBoRQms1JXdjEzcfVwH32qmCAjvBKznhFiSictsvNU+REKJ+0cdm2hm0BmaKKPZn
	 xes3AfqnISxqQ1NiJylnYyWcwc9Vs9yywVr6a1ln4uo1iWF3RXSXY2B8TwP7hWRAKpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979380;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=lYcGBTnvF8PLGwXqaTaS036Gug+kRR7cnnTk7n270A0=;
	b=Sii7L/Bd/GOuC9JK4ommyKwr1hCu+JzjJVczg9TGJijcPGWbXNmup6g4452hZ9yLTH56
	 AfmL6iBX8JrHKoYG6zI5ZSX7fpuh0t5WOFERJ28KcVlkvrO6CXrhMSTL413vKO1NbxHDv
	 QxQq65vK4TIwHcuB2ZV/Zk+XioF7A2bOAVS9SxKg/Zu+m4GH88DiAA5Q1+2O6uKHex3Zl
	 gbt9JCEgq1PQmTVbKnPuRhWGlzKE5jkFmITddxk1HWiS1SAPkBXM0RkZT4roda1rjvQWB
	 Uqv159Qto0zTV9RxqZT+89yjwkDewX2nD+xohDgl0kypx9cMkOWvMC1dIC70s5QATeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=plkwUHcC;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=TdmINxuB;
	arc=none smtp.remote-ip=23.251.234.6
Received: from e234-6.smtp-out.ap-northeast-1.amazonses.com (e234-6.smtp-out.ap-northeast-1.amazonses.com [23.251.234.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C51606A692
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 08:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12C51606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=plkwUHcC;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=TdmINxuB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796979378;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=lYcGBTnvF8PLGwXqaTaS036Gug+kRR7cnnTk7n270A0=;
	b=plkwUHcCTQTUeCXm0xj9LbtOq3FPnAe7ckLZsem0uFT4/o8jfzIu0CavColumv9Q
	mc8MVeKcs3ZMBL24XNwv9hnhDTr+s+hNYRxppZskpP5QIUet+LpusO7dv6cqYbF/rv2
	0oCBCnv6UYQCN6UuCTqhQRL439tBOllSUEI5Ph7OBfUe8u5YZ3cZpcdbKE3JnqopEZc
	1luL6uASIKwvGLd1B4DjxD0Upn34QAne5rpuAnLXuIlwoU5DpZ6IziePPDNA0yfTL1e
	7tasJRG1rJOhIwy2YyKOOFuzmImpJVUwUMbtVKNeCNFJLRHo7tP3dXPwNnPl5RE0/uv
	ci+MHEnNlQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796979378;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=lYcGBTnvF8PLGwXqaTaS036Gug+kRR7cnnTk7n270A0=;
	b=TdmINxuBZSyDqzH1E05sGjXvQwXLsEgKpp5C3BRDeYqcjZmd2hEodKkmBKmv18R5
	ZxA0WxkhtWns677amLoXZAotaodSHkvr5ERIDWu1tzBtSNGZVLg4s9GPMWkEJYWhGJj
	odSjatwfwByIdrcGc9do0Vb+Tl/7GzvWouvfG9Kk=
From: Customer Care <care@chinamailservice.com>
To: linux-doc@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8B=E2=80=8D?=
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
Message-ID: <010601a264514a69-fe9f11bd-4b83-40e7-8451-895f7b58d419-000000@ap-northeast-1.amazonses.com>
Date: Fri, 11 Dec 2026 08:56:18 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.11-23.251.234.6

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-account-notice-4daf.s3.us-east-2.amazonaws.com/account/su=
spension.html
=E2=80=8C=E2=80=8B
