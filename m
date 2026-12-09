Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811453;
	b=Keyxl+hT7ULAnc3xiIZRvC9BwlDoWVxjBbzczLRI9sOlfMgmRaNjwNehrvJz53sN28ch
	 p2mGGgMuDgKeQWRQZbm4Schl5qXfYBvldt4vZK5t1qjqCF8wW+kfsD1+nKDt+YuHxQKua
	 UOLsd7m+C/PnSnkmFX6zFOkTCloALH8Tk4iRZpxph9HTI+q695IljI+nhWHpLeBiGXLKh
	 OcVMHDWEDtxfQ/COGOtsL0dXL3NyGSVbzppCVboDwFanfDXVSIdOQ8al0xePq9RmSIaNX
	 WuFhco+xQeZxH1N9Dic1BA4c95cZMkc+0BAh/8IgoIg1fqcxl04W4Bt09wC2ApwGkMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811453;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=6ySAKuXgBzIt6qj9kBNL2M2tWrx5eaPVgLCTbAnu0TE=;
	b=Exnu3mT9O2BnVy0Q0KmYboJqBKL3xfIN5LPiQfNTtKZOu4mWbuTAotucI2q51X/2grnA
	 H5BSmpVDN4nPZ7mJz6YiZcNVrLvre053pl8rqBl6N++nzCOXuaKCCvw+5oQPlwHztuD3B
	 kN6bRfFmbw2P6G2Nf0fpyKWN+9K+NtnV29NdJPGxsuxtDRGFWP4skfIUvrS5ycIvQvM5u
	 M+PWl4A0bcXGvteXLyn2vTAgC0R3utqHIYFZeblsfmUDbMrbRWOhLmlcdbudgyge7DKSn
	 tVSC5z9GO/WdtBQddUTRaaMjTfUfEbyKz3HS1Q1U4V+x5BOhjf93TIkCVHQ3Ta6/6cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=QKl6GMB2;
	arc=none smtp.remote-ip=54.240.8.57
Received: from a8-57.smtp-out.amazonses.com (a8-57.smtp-out.amazonses.com [54.240.8.57])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A14606A31D
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 10:17:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37A14606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=QKl6GMB2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796811452;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=6ySAKuXgBzIt6qj9kBNL2M2tWrx5eaPVgLCTbAnu0TE=;
	b=QKl6GMB2Ns3Ygfz7QOoUsojpd5bjdRoD4ovY8t7w6+iCLHeuwuAP+S/tmvKRCpJS
	XAGkoAnb/+dLAQhDL9Kz4attBWumbrTArgaH7830Za0Q6M+Y3TYMjXtC0BH/NkVmf0V
	IJptWzcS2q++Z2DTJMOO2AU7lPaOBu/17GxpUvs0=
From: Customer Billing <support@mslogicmx.net>
To: linux-doc@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8B=E2=80=8B?=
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
Message-ID: <010001a25a4eef9a-84c58c31-a321-492a-b46c-56ccc015bfb0-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 10:17:32 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.57

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8D=E2=80=8C
