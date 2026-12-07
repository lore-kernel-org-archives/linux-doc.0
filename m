Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.16.66.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663947;
	b=KZAykbJTq6QAhwhUnwViuak6PUHja6V/ZCqeZjhU1nETuLJpxkB17V2GDePxMn/OkjX3
	 9LMdMlw/rn2oe71t2Z9Dvy8PzTwt8Y8Mntu+QX5tObSW4OOfV+Cv4DkeKN8RdkjKQNeRE
	 X8qOxQP9Bs9lRB6NTZv4H9rBHYfePfq7GanuQn9u39rbm+QsIyzzKv9hUDa+5kcN5HQnT
	 pHiqHWbSGWjvNK2bVVYF1tBPJO2RpNZXe/XD2VnoP7YgKfhYFFfSiAsesUD1Frek2vYH8
	 D+TE29dJhIfCuoaDvfih4ZjJKSc0CdahB6NPkfZ198H049przmGTxF9LLkjuUgDd1pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663947;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Infomaniak-Routing;
	bh=bZJduCjNQgBhdxa2IE58yN0zg54C1vXFE4F0W9sGSHM=;
	b=F3UotQqIvFXxfsVcC/97gIqGmRTAdlTxL4VagnjgM7EJkh37sfQ43k8A4lXUNrgM4x5I
	 nMi3YMREm6dG9I/RZS0aL/31I7U15ja1EGozdmhNNe+6oTDCiJv6NPY1shgrGAJmxyOpK
	 Cd7Pl7HT8ewwpZN9j9tlZVvXKF6uiLAb6+NR17jHGg3POmd0+rSFydqS3vSnShor4XQDf
	 OdKK6F4KtEd6iw8v49/6cy4WjpNc7bHsbNSQ9nzNHOZNb6WYcQqIGhqd0ubDrC2sBloMz
	 s7wnVhqAJP6yCoopIc7j2ONa35F1mG2WB4eQn7+AW+FQ6m7Qqzz819UG3TuWfLOIPrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=digikod.net;
	spf=pass smtp.mailfrom=digikod.net;
	dkim=pass header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=Ljupt9A+;
	arc=none smtp.remote-ip=84.16.66.175
Received: from smtp-42af.mail.infomaniak.ch (smtp-42af.mail.infomaniak.ch [84.16.66.175])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26108606A32F
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 17:19:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26108606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=digikod.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=digikod.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=Ljupt9A+
Received: from smtp-3-0001.mail.infomaniak.ch (smtp-3-0001.mail.infomaniak.ch [10.4.36.108])
	by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jjpjb2YYzz2g6y;
	Mon,  7 Dec 2026 18:18:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=digikod.net;
	s=20191114; t=1796663939;
	bh=bZJduCjNQgBhdxa2IE58yN0zg54C1vXFE4F0W9sGSHM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Ljupt9A+44VwH5+V+rfJK+8akJwlkteLu49qspNEU0Qu0MuO1dWNwtH2tPiIDPV9U
	 Ac5O4oFIdVHAp4qkwrSLz1u4Nj1YwCNdU8Rs8BFUHqzfnSVw3d2Tai6qrzuaoaiVp8
	 9AJEoEWaHDgJIEbncgdW5+yKuFkwV+QTKhddgSyk=
Received: from unknown by smtp-3-0001.mail.infomaniak.ch (Postfix) with ESMTPA id 4jjpjY5jryz159;
	Mon,  7 Dec 2026 18:18:57 +0100 (CET)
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
Subject: [PATCH v2 1/2] landlock: Document delegation through io_uring personalities
Date: Mon,  7 Dec 2026 18:18:47 +0100
Message-ID: <20261207171850.2666336-2-mic@digikod.net>
In-Reply-To: <20261207171850.2666336-1-mic@digikod.net>
References: <20261207171850.2666336-1-mic@digikod.net>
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

A thread can select an io_uring personality to open a file on behalf of
a sandboxed thread.  Applicable Landlock checks use the domain saved at
registration without changing the submitting thread's own domain.

Document this delegation next to file descriptor rights to distinguish
it from passing an already-open file.  A personality retains its saved
credentials, so enforcing a policy later does not update the domain used
for delegated opens.

This follows up on the standalone documentation patch by Noack [1] and
the discussion of delegation [2].

Link: https://patch.msgid.link/20260728084509.218288-1-gnoack@google.com [1]
Link: https://patch.msgid.link/20260617.aeNg7Aeseez4@digikod.net [2]
Signed-off-by: Mickaël Salaün <mic@digikod.net>
---

Changes since the standalone io_uring patch:
- Narrow the credential discussion to explicit personality selection for
  a delegated file open and explain why registration order matters.
- Place the subsection after "Rights associated with file descriptors"
  rather than under "Current limitations".
---
 Documentation/userspace-api/landlock.rst | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/Documentation/userspace-api/landlock.rst b/Documentation/userspace-api/landlock.rst
index 7cc5fde48262..5a1b99e89e31 100644
--- a/Documentation/userspace-api/landlock.rst
+++ b/Documentation/userspace-api/landlock.rst
@@ -8,7 +8,7 @@ Landlock: unprivileged access control
 =====================================
 
 :Author: Mickaël Salaün
-:Date: November 2026
+:Date: December 2026
 
 The goal of Landlock is to enable restriction of ambient rights (e.g. global
 filesystem or network access) for a set of processes.  Because Landlock
@@ -688,6 +688,21 @@ both before and after the enforcement.  It is also possible to pass such file
 descriptors between processes, keeping their Landlock properties, even when some
 of the involved processes do not have an enforced Landlock ruleset.
 
+Delegating io_uring requests
+----------------------------
+
+A sandboxed thread can register an :manpage:`io_uring(7)` personality
+with ``IORING_REGISTER_PERSONALITY`` to let another thread open a file
+on its behalf.  The submitting thread selects the personality in the
+submission queue entry.  Any applicable Landlock checks on the open
+use the domain saved at registration.  Sharing the ring FD does not
+select a personality or change the submitting thread's domain.
+
+Register the personality after enforcing the intended policy.  A
+personality registered earlier retains its original credentials;
+selecting it does not apply Landlock restrictions added since
+registration.
+
 Compatibility
 =============
 
-- 
2.56.1

