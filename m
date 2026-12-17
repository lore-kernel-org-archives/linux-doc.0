Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472887;
	b=c76QPjMweiTHEXjyxqa2WW+xYfgeVkM4NVev3t5KZFU5JRrp3FpRgHyPpkysAUA77mUN
	 5UyBCwDnukEzUgVbMJShjgIgV3c1mE415NbwXErMabRV3jHUEMyqhw7Ir/5iYaMaRx1sW
	 eN18a13jCoESzG1QXrZXmDMiTNKc3rLjkpCu4yF0wwS/6AhxV75OjX/HkqpOhxMIkgQov
	 r2OkMEsh4Rf5Lt3GkwG+ivMnMXXtxm41ClqLHmptsZvbom71GsuBAi+n+muJz0cHA27vh
	 L/EwXFG8LPcLPijabxN9fALfOLg40mGCKPk1/sbVk8bK/vZrpNFPcB3zbmTtYCqSMBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472887;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FsT1ROqZfUggdPbVTHZxP4cJgmwfkWlmDvPuWWZL6J8=;
	b=s7D9SlTo23k6Osmx6d4zix2+o9wKE7l/zbxFEJh/bWy6TOD0x7RP0bEQmgGNtgmrJTvh
	 QEomdKsNuytpKz/ofy49GH4MyQ7APdOatVef5KRUiZ2+tE2c4w3/GiMHLzWsCNOLxho9N
	 4IFH+AzOuuvrAAuwfOLRsxGpNkeBPHycYqBIf4CXgHGcbnl4gVs6/bYiVQ1AsdCVapebp
	 wMl1MJMIlKcKFJfYKfMkd74JDtCdMSnq2pcGhxdRN0ZCGx9CbCti1G+uq7wgj+/L7VJIN
	 Z6xmec0MAPiEtvkLrG01G3SX2hko0FULl8uMICORSXgy3F9ZrNG8eFgTz9iNf0GB9Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="iJZE28A/";
	arc=none smtp.remote-ip=95.215.58.65
Received: from mta1.migadu.com (out-65.mta1.migadu.com [95.215.58.65])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D599606A320
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 02:01:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D599606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iJZE28A/
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=yDaPbAnBAAs6OoZ8uoK0clY+bUTrx0UtOlCdA5i0gsI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797472884; v=1; x=1798077684;
 b=iJZE28A/vlZ+HbgqL2akdMbnb00TBIShU6YTxb/yNu6oQ2/o46BqUTnY+zzcucwzqvHY9qBZ
 c10hEDlMGM71f7y2BxCHiJQI0eNJqxPOFpfonbqxMMHVajRBxIAaQjhWLKXNj/VOt50HXAlk0Qy
 gwXES0NWd3eHW1FQGUTXPcqg=
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a8dd94c884d7039f;
	Thu, 17 Dec 2026 02:01:24 +0000
X-Mizu-Trace-ID: a8dd94c884d7039f
X-Migadu-Flow: FLOW_OUT
From: Daniel Pereira <daniel.pereira@linux.dev>
To: Jonathan Corbet <corbet@lwn.net>
Cc: linux-doc@vger.kernel.org
Subject: [PATCH 1/2] MAINTAINERS: update Daniel Pereira's email address
Date: Wed, 16 Dec 2026 23:01:12 -0300
Message-ID: <20261217020113.75906-2-daniel.pereira@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217020113.75906-1-daniel.pereira@linux.dev>
References: <20261217020113.75906-1-daniel.pereira@linux.dev>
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

Switch the pt_BR translation entry to my linux.dev address, and map my
old Gmail address to it in .mailmap.

Signed-off-by: Daniel Pereira <daniel.pereira@linux.dev>
---
 .mailmap    | 1 +
 MAINTAINERS | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/.mailmap b/.mailmap
index 0d05be949eff..8c8713fac587 100644
--- a/.mailmap
+++ b/.mailmap
@@ -250,6 +250,7 @@ Daniel Lezcano <daniel.lezcano@kernel.org> <daniel.lezcano@linaro.org>
 Daniel Lezcano <daniel.lezcano@kernel.org> <daniel.lezcano@free.fr>
 Daniel Lezcano <daniel.lezcano@kernel.org> <daniel.lezcano@linexp.org>
 Daniel Lezcano <daniel.lezcano@kernel.org> <dlezcano@fr.ibm.com>
+Daniel Pereira <daniel.pereira@linux.dev> <danielmaraboo@gmail.com>
 Daniel Thompson <danielt@kernel.org> <daniel.thompson@linaro.org>
 Daniele Alessandrelli <daniele.alessandrelli@gmail.com> <daniele.alessandrelli@intel.com>
 Danila Tikhonov <danila@mainlining.org> <danila@jiaxyga.com>
diff --git a/MAINTAINERS b/MAINTAINERS
index 3ee846e37066..3033d827fcc3 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -22198,7 +22198,7 @@ F:	drivers/pnp/
 F:	include/linux/pnp.h
 
 PORTUGUESE (BRAZILIAN) TRANSLATION
-M:	Daniel Pereira <danielmaraboo@gmail.com>
+M:	Daniel Pereira <daniel.pereira@linux.dev>
 L:	linux-doc@vger.kernel.org
 S:	Maintained
 F:	Documentation/translations/pt_BR/

base-commit: a0ead7121d71c55e27bf89e312f26903315c3864
-- 
2.56.1

