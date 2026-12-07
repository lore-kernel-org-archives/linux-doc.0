Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.205.69.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686524;
	b=QrZN7TwEJTxHfWBIU38NKGjp2z9GGAHIhlnjtQDqJQIfahK3affI7EVJ1cfRljWqIRR4
	 jfjHCEf0/uzDYEg7O3q1ENdsJrp/PZHlSSwRM8tVXZeykHX2Dm1TVCrKSyv0uWr7Bly0g
	 /MDV4ZBjuJbqLV6eH+lekWzAU+cFgjE0J31MNObfO9/cDOthvoroWpnUtYOMq6kRJx8Iw
	 RHyJcwgBfGDiHMxmfEzbXMhYv14iNX9v1/YDwsSaCEotYdSHeiQDZhC2VnGRCMg5NrMNW
	 h1Ut3dWnWoFo9piQ8tj9u0bcZIRZBOcHJqwFfjizwiK9z45mBOwp/tGyycS/e2sOU3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686524;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Message-ID:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Feedback-ID;
	bh=IF6Z5fSi1vwiIkw7S4630tISaeAWUTw2XjNKqUCQQsk=;
	b=DxO2YCJ+TwY0v/PWAFQObHkp1kugxRmDC0G++8qVH6cTquACrGIIVUgGY1wy7fMmPP/G
	 jkuDCXFheTXBbvwT1nENgLJVRaPnoYAW7n0C/P9Gt9+awba3swe0QL7V2BgoDLM8bsgDo
	 p0dQT0I71cuXKLhnBDUWa1WQ3JhRnBdfJrOPnI4HHa1fQ7l5QxeN1kVtq99yrPY4YUTjV
	 +KXg3oaXnPQzxBGBwmbXOPnRuG/5hxiv2wgL+iqGW6CIBPJFxHD94njomwdg1rKa83Bsr
	 h+aC+fF7N+Lf8NhE0HsbCD1KSk7MrAlLbzC2xLYP4cD/I3zZ5N4pHmRHmy24dY1hZmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tutamail.com;
	spf=pass smtp.mailfrom=tutamail.com;
	dkim=pass header.d=tutamail.com header.i=@tutamail.com header.a=rsa-sha256 header.s=s1 header.b=jQqKImFr;
	arc=none smtp.remote-ip=185.205.69.213
Received: from mail.w13.tutanota.de (mail.w13.tutanota.de [185.205.69.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A650606A32D
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 23:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A650606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tutamail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tutamail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tutamail.com header.i=@tutamail.com header.a=rsa-sha256 header.s=s1 header.b=jQqKImFr
Received: from tutadb.w10.tutanota.de (w10.api.tuta.com [IPv6:fd:ac::d:10])
	by mail.w13.tutanota.de (Postfix) with ESMTP id CF8FE1B4BB767
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 00:35:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1796686521;
	s=s1; d=tutamail.com;
	h=From:From:To:To:Subject:Subject:Content-Description:Content-ID:Content-Type:Content-Type:Content-Transfer-Encoding:Content-Transfer-Encoding:Cc:Date:Date:In-Reply-To:MIME-Version:MIME-Version:Message-ID:Message-ID:Reply-To:References:Sender:Feedback-ID;
	bh=IF6Z5fSi1vwiIkw7S4630tISaeAWUTw2XjNKqUCQQsk=;
	b=jQqKImFrfwu9ZccCt5wYIS9+rZVZT3fRLH14EFcPka6yc9ri3vPx0odiqBvIsC5J
	bjvUNwrlSd5oqxb3emQHS+BMt6Jbs3GkvFnpy3OH95kY10vI0n0YctZVyMyltEkAmTK
	KsQBBQYSTXNLYKLf3gVL5T6kZwZarxVVkypK+XYaJhKe0j78jNRdsS+OzhA1w84w4Hp
	uBtm1w5nZfVf1YTaLz/BOkPcepU0NgZ4Jyzzu3CMe6FeSQ6rkmWjsOf70DkQj54EJMA
	CnktrZy6/quR6oWbV4YQZR94oOSHDT04ynqtUeANv/R7CGvOlQbQ58UDZu6ooVGe0Ng
	BTm7/Q8zuA==
Date: Tue, 8 Dec 2026 00:35:21 +0100 (CET)
From: diaa.hanna@tutamail.com
To: Linux Doc <linux-doc@vger.kernel.org>
Message-ID: <P8Hr5S5--F-9@tutamail.com>
Subject: Proposal: Initiating an Arabic Translation of Linux Kernel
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

My name is Diaa Hanna, and I am a recent Informatics Engineering graduate.=
=C2=A0=C2=A0

A friend of mine, who is also an Informatics Engineer, and I are interested=
 in contributing to the Linux kernel documentation by initiating an Arabic =
translation project.=C2=A0=C2=A0

I noticed that Arabic is not currently among the available documentation tr=
anslations. I would therefore like to ask about the possibility and process=
 of establishing a new language translation.=C2=A0=C2=A0

In particular, we would appreciate your guidance on the following questions=
:=C2=A0=C2=A0

1. Is there interest within the Linux kernel documentation community in hav=
ing Arabic translations?=C2=A0=C2=A0

2. Has there been any previous effort to translate the Linux kernel documen=
tation into Arabic? I checked the mailing list archives but could not find =
any previous discussions or initiatives.=C2=A0=C2=A0

3. What would be the recommended approach for starting a new translation pr=
oject?=C2=A0=C2=A0

4. Are there specific requirements or conventions regarding translation str=
ucture, terminology, and review?=C2=A0=C2=A0

5. Are there any guidelines regarding the use of AI-assisted tools in the t=
ranslation process?

We understand that introducing a new language requires a long-term commitme=
nt to maintaining and updating the translations, and we would like to appro=
ach this initiative responsibly and in accordance with the project's contri=
bution guidelines.=C2=A0=C2=A0

Thank You in advance for your time.=C2=A0=C2=A0

Best regards,

