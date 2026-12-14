Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242255;
	b=nHgDKp363zoTI31/SnrVjmZtAbrw4xKPDWccWGokpTxNX1y4+vVdQYrrR6t/5ZxWLz96
	 A0JV9sM9ixxBoNhVK2WhNtq0h1CLG0xC4OLzqqWdSAFudsYu/MZbhYCuTKWeUQJV72SN8
	 uvKgn6bT72KrIRi7yiSiYPgMgucl11Q6iwwNCa07azsjob/HAOUaopX1DBgnsnt8dGVym
	 bwVg+ymb31XcKLERutfX24GzmbOsID1sf4aOozIkn1F4oUK7JJ/7EaDXkMISUwjamsKD/
	 pFYQuPW5pJN+C24yhUuFlvugi8MaWlyw+dgZafgKmHqK1+yiHq6RFm+1Di9d6SKt7lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242255;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=wAsF5xXZEyUxVwpt27BZHpkSPtV+0k8mMzNtcaDYqYA=;
	b=q6u7BwZPZueZdqX4veGnZKojfr7sg9oyAdL9ynpsesGYKUdwMdVhHRl36f2BNv7Ait6Y
	 K7Xi6FfuHVynR+8dKFBNFc5hjn1kjPKqwpyslXADB2zYK1xZkHs6CaK00YEs8moDLtZUi
	 CbGQcLHf3KSSI0IL7/yXZi5uMMVKFMd/Evi9lqkC1P7p+8eiZ6o9Q3VzNbaikiF2mekt9
	 rQpxL06PUa+CAHAESecmUaxY/a6BokwYPz61a3Bh3wKmLMWRKLrKfFpA3NYuGlA7Hut8o
	 qAWeHkaiONWIskUp7CNxXgLqLMXTagGBL2tdC18XN0bwqwNx0yhSq1gsndWgiCfxGgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="aRXt/QAS";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2EED606A330
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 09:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2EED606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=aRXt/QAS
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 2DE324E414E0;
	Mon, 14 Dec 2026 09:57:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DADAD60223;
	Mon, 14 Dec 2026 09:57:31 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F158611ED2C00;
	Mon, 14 Dec 2026 10:57:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797242251; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=wAsF5xXZEyUxVwpt27BZHpkSPtV+0k8mMzNtcaDYqYA=;
	b=aRXt/QAS7+uAn3x2kqpekJnRy5099C1N4lWhogolyy/fP4YjTK+3XA5mF2bcEsUPFQV6Ap
	HTCS03EsFkm4P48m/a8CIdcFERcAcLwsHV0zgijspGmtBD+EfnN5YGC3tG3m160GzfqzWX
	LPQi6e1HK8bfqNqg4fIKokoXEnv3QRhEAsZz2g1jwd3HOz6kDWIbaSGLxwKuXmEX8YwnW9
	bOFcHefeBKmsSYSMD62TE0LzNHlN9rn+NF8DgcpNxJ5G9mTD9nwEWIB6kPRbFo7n44tIHi
	fR0rAWOLmNmHwNCsllGmymY1Ezgo9ekzpVbJJkd7QSDBxDo9CqnjBxUzcVcKlQ==
Message-ID: <d2396fec-ddf5-4c69-a53c-ac061b7e9a0f@bootlin.com>
Date: Mon, 14 Dec 2026 10:57:28 +0100
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH net] docs: networking: ethtool: Fix the C33 PSE substate
 list
To: Carson White <carsonwhite060@gmail.com>, netdev@vger.kernel.org
Cc: Andrew Lunn <andrew@lunn.ch>, Jakub Kicinski <kuba@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org
References: <CAMrKeeFe7BYfWAecjC+adkWZtB=S=N0Mvc1b_n7gerVH2Uk6zw@mail.gmail.com>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <CAMrKeeFe7BYfWAecjC+adkWZtB=S=N0Mvc1b_n7gerVH2Uk6zw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/12/26 04:50, Carson White wrote:
> From: carson white <carsonwhite060@gmail.com>
> 
> The kernel-doc directive for ETHTOOL_A_C33_PSE_EXT_SUBSTATE lists
> class_num_events and pd_dll_power_type, which have no corresponding
> substate enums in the UAPI header. It also omits mr_mps_valid, so
> the generated documentation lacks the detected underload and open
> connection values.
> 
> List the eight substate enums in header order and remove the repeated
> introduction. This leaves the PD_DLL_POWER_TYPE state unchanged.
> 
> Coevon indexed the enums in include/uapi/linux/ethtool.h for comparison
> with the directive. Running kernel-doc -Werror on the updated list
> produced all eight enums, up from seven. Codex assisted with the
> comparison, the edit and the commit message.

Reviewed-by: Kory Maincent <kory.maincent@bootlin.com>

Thank you!
-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

