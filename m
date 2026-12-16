Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.25.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417917;
	b=ixOajkwcHCqnX8fgFN/3pw7pTjh/1WFw4ojoxGssaAbq8VHVg8975ZbStHcP0hOuhMbb
	 Rd6XFQ6X2JFVq6rl4LC1K2kwz0PwfMbZ+6aP6M2PbVnooUy0FSarW5FRvQVJLI35kUsT1
	 t6A96OalHaiMcBk6l3CWtxhOpHTZz/dYV5NQdedC9V1wTdAbXzhGSGbuCpNGlElFIoVJV
	 2gjZ1Iw2fGgQAL6nX4quigM6r0lp8M8eqzTJxu0768/0tIGl+M6mGtGsFQ2cLAIkOVFyr
	 fDbeGNiUyXfGe9CQpYBQndtJnpZ4Z9dWPHPfmrLohVs/lAkQ0wHkk8tfG4xtw0bGH7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417917;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Infomaniak-Routing;
	bh=hW2REcXDJOtD+X2zbl54E/H6VRiE+zDybC7ruQAUvEU=;
	b=Z6KzC5ObNZ25xAr1iltmgTOeAlFw6058yvN4sMesdyobTMu7lTUB0CIf2maqYeIb6tYC
	 ePkSuVIVTFLFbfVfR1Hh26H9BCIMZWZXUS3pZEjj3uggQ41GkW11La5dEsp5I4xpMU9if
	 8DkNl2KIZNU9D8frdot/Av9/SL+L1GZ9Hr6qcTCo5WRKJC4Hbz72U+Vn+0qbU1i0V2d7b
	 H2N4bUGtwaJeHGhUuYK2J2YB5fWICRaXKQrWtgSNj/M10bi7eGQcReitUh3SPwpUPGwIO
	 AIhlZZs5xyV8S0fw/N3TWzNJFv+VQ1MIFbb9Wv+oZYsQ9RimxVlKgFWXUGr/d3zhFTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=digikod.net;
	spf=pass smtp.mailfrom=digikod.net;
	dkim=pass header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=BL1gtANy;
	arc=none smtp.remote-ip=185.125.25.9
Received: from smtp-1909.mail.infomaniak.ch (smtp-1909.mail.infomaniak.ch [185.125.25.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D296606A326
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 10:45:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D296606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=digikod.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=digikod.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=BL1gtANy
Received: from smtp-3-0000.mail.infomaniak.ch (smtp-3-0000.mail.infomaniak.ch [10.4.36.107])
	by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jq9Y10Jgnz17X9;
	Wed, 16 Dec 2026 11:45:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=digikod.net;
	s=20191114; t=1797417908;
	bh=hW2REcXDJOtD+X2zbl54E/H6VRiE+zDybC7ruQAUvEU=;
	h=From:To:Cc:Subject:Date:From;
	b=BL1gtANyzbs5MLdGCgziFUbVTvJ/BbcQ3f55YmJyIhaMnZmDDIhaskixU6UBb+3Z+
	 hJGYzr8UTvLKxiXxH7kCaULp1IcxUC3a5gBZWe5S6xh32vUrrzcG+hPzDWQ2G8TeZJ
	 ctta34wlzNBYgm+ezAyT5cPmeOE2tH2I7ApG3oTs=
Received: from unknown by smtp-3-0000.mail.infomaniak.ch (Postfix) with ESMTPA id 4jq9Xy2YQmzD9j;
	Wed, 16 Dec 2026 11:45:06 +0100 (CET)
From: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>
To: =?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>
Cc: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Bryam Vargas <hexlabsecurity@proton.me>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jann Horn <jannh@google.com>,
	Jens Axboe <axboe@kernel.dk>,
	Jonathan Corbet <corbet@lwn.net>,
	Justin Suess <utilityemal77@gmail.com>,
	Kees Cook <kees@kernel.org>,
	Konstantin Meskhidze <konstantin.meskhidze@huawei.com>,
	Leon Romanovsky <leon@kernel.org>,
	Matthieu Buffet <matthieu@buffet.re>,
	Mikhail Ivanov <ivanov.mikhail1@huawei-partners.com>,
	Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>,
	Paul Moore <paul@paul-moore.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Tingmao Wang <m@maowtm.org>,
	Ubisectech Sirius <bugreport@ubisectech.com>,
	Willy Tarreau <w@1wt.eu>,
	landlock@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH v4 0/2] landlock: Document the threat model
Date: Wed, 16 Dec 2026 11:44:53 +0100
Message-ID: <20261216104457.377718-1-mic@digikod.net>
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
Content-Transfer-Encoding: 8bit
X-Infomaniak-Routing: alpha

Hi,

This series documents how Landlock applies policy to the credentials
used for an operation.

Patch 1 follows up on Günther Noack's io_uring documentation [1] with
guidance for sandbox authors on delegation.  Patch 2 helps reporters
distinguish policy bypasses from compatibility bugs and limitations.

[1] https://patch.msgid.link/20260728084509.218288-1-gnoack@google.com

Changes since v3:
https://patch.msgid.link/20261207202349.2805999-1-mic@digikod.net
- Clarify the ring-sharing warning and warn about thread-only
  enforcement in the ruleset setup example (patch 1).
- Explain layer checks in terms of attempted operations and clarify
  how to classify a report or request missing coverage (patch 2).

Changes since v2:
https://patch.msgid.link/20261207171850.2666336-1-mic@digikod.net
- Clarify what authority sharing an io_uring ring can delegate through
  registered personalities and SQPOLL setup credentials (patch 1).

Changes since v1:
https://patch.msgid.link/20260707210336.2060040-1-mic@digikod.net
- Classify the documented operation under the applicable domain, not
  just its effect. Loss of inherited restrictions does not require an
  explicit domain transition (pointed out by Günther Noack).
- Distinguish intentional TSYNC policy replacement from unexpected
  loss, and clarify that userspace chooses best-effort fallback.
- Shorten the model, drop the sandbox-construction guidance and avoid
  repeating limitations (feedback from Jann Horn and Günther Noack).
- Add patch 1 to explain io_uring delegation in the userspace guide.

Regards,

Mickaël Salaün (2):
  landlock: Document the risks of sharing io_uring rings
  landlock: Document the access-control threat model

 Documentation/security/landlock.rst      | 104 ++++++++++++++++++++++-
 Documentation/userspace-api/landlock.rst |  47 ++++++++--
 2 files changed, 142 insertions(+), 9 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.56.1

