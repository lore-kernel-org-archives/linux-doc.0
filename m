Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798754838;
	b=5VurYo/kU52GzkoqdGAGn7nhtlHu/q5t1RzZ5ROG8UgF93u3Feh0TsHTqc/rDVeVZcyQ
	 eUoDNETfy0Zq4oybj5t9OBT6eUG8cQy3t54fJ1XXGf7eCBlrxc1D/czPLg2K+fOz21fLs
	 /LK5sV4Fmmte3QZnQgU7HsmQi0z9yuRhyhGB6K7tfv2aSYhTa7eYNcRvJ5zOKy8NlS1YX
	 U0oSBnzCHBo4EYDW9p5RXyRwGZxVecnWFFWsiNK+taGgqn7mtgqOMxCVXUkyQvveaHFkC
	 tKVot666K+bfOuOlCaGAHiznSm6ukQLZnqKCfWczwCeLFxfuDPwuQ3wbMYb2ktuYfXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798754838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9mMW9kJDJsdB8HVgQx0Je1dU6yn60l3NC3uxambt6N4=;
	b=dzCuuXbTc+LheW1aQSB5KHq9karv5QI5RLfTkqkqNJeJb8nsLwDMwga2gxoeq844cs6Q
	 mofAop0xYtspmKpK9coPI2DjIn5aznp6MJx0qLrLz5Av/cLL1p7rFzAy8uUSlBGx9gFu+
	 d9gZWv7vE9NyiEL3J1iXXWDmibUXQXOCo6MZfrfUawMh1nAmnBx1egTojZKyAEXcWukz6
	 kEDFmISvXe2FJIS8z+9PKHs6n+L/JQAYF3hWujy0RLFK06MCi45HMb6/Uv8dpm7am8Q5O
	 5NTEVe5qlrIQWi1r8K11HHw0NJMVsSqoi/0opt2wgXtQA+zZ8NgfV23YoGCnqAXd2GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=KjqZ0ghM;
	arc=none smtp.remote-ip=209.85.215.225
Received: from mail-pg1-f225.google.com (mail-pg1-f225.google.com [209.85.215.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25B84606A68D
	for <linux-doc@vger.kernel.org>; Thu, 31 Dec 2026 22:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25B84606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=KjqZ0ghM
Received: by mail-pg1-f225.google.com with SMTP id 41be03b00d2f7-ce4b5e2cc88so891232a12.1
        for <linux-doc@vger.kernel.org>; Thu, 31 Dec 2026 14:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798754837; x=1799359637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9mMW9kJDJsdB8HVgQx0Je1dU6yn60l3NC3uxambt6N4=;
        b=KjqZ0ghMx2ZynbkFYdBenGH+TWUxaCnnfm/3nBXSyKxO/kklJ1kBo6BQrnysm6hQYX
         8ywRyalkP/skfh+B0vp3AvppZvbhrGhGj7JmyrkznHJVzu6LKex/UhVGkv6sAjYrOrRL
         AbaxNhdB3Mw57f+RK+1XDGiop0qnHxGVBMKmpZAKhXI8MM914qDO7geHz7ELxQC21cGC
         kJx8fgBIhdmypwYXajxdqsq+IjcG7dQbe99VoItz9t4vJjBCk2XZtzTwPHt4XIUzKsIR
         Zrymzb7/A2zITDjN5OvC398xfj+d1nYZUInStlUidZZpznmdbIWL6cbn701IXti0BHlB
         MktA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798754837; x=1799359637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9mMW9kJDJsdB8HVgQx0Je1dU6yn60l3NC3uxambt6N4=;
        b=klHqSxKJ40gu4QU8MK80ss9VbIumd2hRujf7jUQRaW2jC8UzfeLKIejdSFyDzDKyQd
         g89zApDf//qLyF+AciaZjzSjQ1gbRwVC110y0afE32gxSiDQ6uryq50fsRUFvMb2m5iI
         E+Oq79y4Qvbo/Zvywh6bOtALGsaV4auC28jPcXnitl8J6zrrMl1I9ODW3K8HeG2m3PnT
         wAdNZktG7m2BZ6QIqtxtT3LE3keAJUJ29N1wBrJvHHas9tf9ScUEYYeHlMovlxBqgW8K
         pG+xlT6OgGLrl2P6YYdELjSzvCMUWfT7NK3Tzp4af+nsD6ubES87uMR6k4Dtu5s9iD/0
         8Xsw==
X-Forwarded-Encrypted: i=1; AL+hErH9JYqQK/tuL2z5VDspBaKFVE9CjZuiS1ntsuv2GpEUWGmsmvLJL0iasDtly5lga0XR5K+a+x3hEMY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRMEJioDpIvFxGQMeHxHIgFLot/ZsrmuexOOb4MRh+SKYLqZSG
	wqG7JGc+aMpMLSILsuGLGTcLqn/bWZUhl9ahjphCd3WpE8Y0pYxmggBBY/DAlsASaeUI7YVtJe5
	+s17HXpjQFwQRw4jiyGaAQCbd+SU7l1U3tFdBl8ylO5v+NiQcriD3
X-Gm-Gg: AZFdTZcXw4QlKg4noFN7aIh+cM+DY6lCjmpB0MRR5XOfiYyJA0GkPAuYwp8BNa7QCgQ
	Uh+rWszUgskndgnqCrN6s4U8pt4GKGdtseT+WNf5nUbQWkwAk/YFsrdkSUM5Y3Y+/FvLKHpiFBA
	bcQvsNWdbw7NsWtvDEAOvVaFIcsd3cNyRhIt5I4OUAl1ATqQISVEYEMWTtkSD+n7j+aD/pfesN9
	No0qsupKnbv6pN4fFIx2HWrUQ958sqkMFZRotawvwcGQBBzuYqkw+wb+Mzy902dD4Ln9BuTP2m1
	xwoM9Hdxa25CTFJTcZ5OnhQMB3KyVPgFQuEm+tzASNGYW9pcOvkiwVAn5VxtDYXrxo57Es+NWkZ
	VR/P94PQMGkY2SnHgwF5cxu5T+d7AhA==
X-Received: by 2002:a17:90b:48c7:b0:3b8:adaf:3cbd with SMTP id 98e67ed59e1d1-3bbbb7d40cbmr16612708a91.37.1798754837407;
        Thu, 31 Dec 2026 14:07:17 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([2620:125:9017:12:36:3:6:0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bbab8b4abcsm21841082a91.6.2026.12.31.14.07.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 14:07:17 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 89A7240576;
	Thu, 31 Dec 2026 15:07:16 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 86C70DC08EA; Thu, 31 Dec 2026 15:07:16 -0700 (MST)
From: Rishikesh Jethwani <rjethwani@purestorage.com>
To: netdev@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	John Fastabend <john.fastabend@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Willem de Bruijn <willemb@google.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Joe Damato <joe@dama.to>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Rishikesh Jethwani <rjethwani@purestorage.com>,
	Shuah Khan <shuah@kernel.org>
Subject: [PATCH net v6 05/10] selftests: net: py: make the bkg() exit timeout configurable
Date: Thu, 31 Dec 2026 15:03:42 -0700
Message-ID: <20261231220634.2990932-6-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261231220634.2990932-1-rjethwani@purestorage.com>
References: <20261231220634.2990932-1-rjethwani@purestorage.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Link recovery can exceed the 20-second default.

Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 tools/testing/selftests/net/lib/py/utils.py | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/net/lib/py/utils.py b/tools/testing/selftests/net/lib/py/utils.py
index b022a53cd26d..5cd798d569d7 100644
--- a/tools/testing/selftests/net/lib/py/utils.py
+++ b/tools/testing/selftests/net/lib/py/utils.py
@@ -240,11 +240,12 @@ class bkg(cmd):
     """
     def __init__(self, comm, shell=None, fail=None, expect_fail=None,
                  ns=None, host=None, exit_wait=False, ksft_ready=None,
-                 ksft_wait=None):
+                 ksft_wait=None, timeout=20):
         super().__init__(comm, background=True,
                          shell=shell, fail=fail, expect_fail=expect_fail,
                          ns=ns, host=host, ksft_ready=ksft_ready,
                          ksft_wait=ksft_wait)
+        self.timeout = timeout
         self.terminate = not exit_wait and not ksft_wait
         self.check_fail = fail
         self.expect_fail = expect_fail
@@ -260,10 +261,11 @@ class bkg(cmd):
         try:
             # Preserve the exception unless the command already exited.
             if ex_type is not None and self.proc.poll() is None:
-                self._reap(kill=False, timeout=20)
+                self._reap(kill=False, timeout=self.timeout)
                 return
             return self.process(terminate=self.terminate, fail=self.check_fail,
-                                expect_fail=self.expect_fail)
+                                expect_fail=self.expect_fail,
+                                timeout=self.timeout)
         except (subprocess.TimeoutExpired, KeyboardInterrupt, SystemExit):
             self._reap(kill=True, timeout=1)
             raise
-- 
2.50.1

