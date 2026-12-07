Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.16.66.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663947;
	b=R/01UDRsFo5KDDKsf7wpA/pUDrkHq21K44rByWXibWdtAEORiGiEcdmcOL0J6W1OyYQr
	 Ox2VOgdyYBx08ZM2WguKUncBMlUjnnOYsunlaXMsf3Bi/NdEmeqiZfLLwpWN5TeW6eUo+
	 /CJlvajlA8nOmn5nXodtUlYVawix6su2k5mK9UM+PdBH+hUQ2bnXu0QpTK70rmgAa/nZj
	 0OKhMCtkZvGIsFKhB/xL+QYILNdDcf/dOh+SuNu636C40bCioMl0zSAxzfPiIdQ2y+cKY
	 QHtnsp/dCYVRCZUAzwGlm7kIHw0tAOyH98t9TveUXN70N3/j1FCv1jq0CMqviV9Emcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663947;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Infomaniak-Routing;
	bh=0xwAibg8r8lCTA6qENc6bFq7PtQGjRVbfN/NC80lVDk=;
	b=gJhQpR8lEp9ScNxQ36hgEa7Rc69CxbbumG4JhG/qdHg3ZFT2eARPcX0g8F/2cUUl/7Zt
	 MwDzdgq6dbIYGJ3SklV1uuHELT8aLeTngcVOpJPTJQn2/yITUmheRj9ryAvFIShaTOUA0
	 2I0BsH7yEZbHmbuzpAbYuCXoKDs5V56e2gSh0kVGb9HUjqwPU2oy0sfFXMGyOyUBT6MWj
	 MDrHdPoy2ruFn/iwCcgWHDVktgB5oY4Qwk9FxOGKOsZjbagZOW3pW1FEl//dTb0xLueKK
	 Zp1o3MrmJrypHi0j+U8YhvfdEHXO/uAij+dCub6mYn8rHyw8rAlfq6ceoDE1x+/vzGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=digikod.net;
	spf=pass smtp.mailfrom=digikod.net;
	dkim=pass header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=OF9qwLW+;
	arc=none smtp.remote-ip=84.16.66.175
Received: from smtp-42af.mail.infomaniak.ch (smtp-42af.mail.infomaniak.ch [84.16.66.175])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C398606A31D
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 17:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C398606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=digikod.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=digikod.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=OF9qwLW+
Received: from smtp-3-0001.mail.infomaniak.ch (smtp-3-0001.mail.infomaniak.ch [10.4.36.108])
	by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jjpjY4ZWMz2fs4;
	Mon,  7 Dec 2026 18:18:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=digikod.net;
	s=20191114; t=1796663937;
	bh=0xwAibg8r8lCTA6qENc6bFq7PtQGjRVbfN/NC80lVDk=;
	h=From:To:Cc:Subject:Date:From;
	b=OF9qwLW+ItViY38vEarxckAO91AfvnJ5U8bsconfRoTvKcAEKDhfG/ddvnh6Vfyob
	 lMY9mGqcIoVjdwC7uxGUltl/09Y2kWgdRU14QILW/o08dPixcZOMe2ZbHLBERt/+pG
	 HwRjPLqI1Mx1kB+eL4PgK5N8xRVHR2AeoXQLsIZA=
Received: from unknown by smtp-3-0001.mail.infomaniak.ch (Postfix) with ESMTPA id 4jjpjW1xw5z157;
	Mon,  7 Dec 2026 18:18:55 +0100 (CET)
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
Subject: [PATCH v2 0/2] landlock: Document the threat model
Date: Mon,  7 Dec 2026 18:18:46 +0100
Message-ID: <20261207171850.2666336-1-mic@digikod.net>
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

Whether Landlock should deny an operation depends on the active policy
and the credentials used for that operation. This series documents that
distinction without changing enforcement or the ABI.

Patch 1 follows up on Günther Noack's io_uring documentation [1]. It
shows how a submitting thread can open a file on behalf of a sandboxed
thread by selecting a registered personality.
Patch 2 describes how to distinguish a policy bypass from a compatibility
bug or a limitation. The two patches keep guidance for sandbox authors
separate from guidance for reporters.

The revised text was drafted with AI assistance from the mailing-list
reviews and checked against the io_uring and Landlock implementations.

Günther and Jens, does the revised wording in patch 1 capture the
delegation example and registration order clearly?

[1] https://patch.msgid.link/20260728084509.218288-1-gnoack@google.com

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

Mickaël Salaün (2):
  landlock: Document delegation through io_uring personalities
  landlock: Document the access-control threat model

 Documentation/security/landlock.rst      | 94 +++++++++++++++++++++++-
 Documentation/userspace-api/landlock.rst | 21 +++++-
 2 files changed, 110 insertions(+), 5 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.56.1

