Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472882;
	b=3+5VBDwbcTHAm5LGvyYW+lG4woA4esxfLaNITF3gBByWr+US3nKqZ2MtNfey0K1pr0An
	 DUkfGkwSF+R4Prt9fkehJqAH1HC93VtSKGpWgDPcPVRYB62wCnNCx4eZ6kdFhwdN30ZGw
	 hcVHf9i4GavOkNQ9U4Dw7tIknDI4TG3iBiBUacyDO8oKD3iRi9JLAyXBXZVWz8b8gBYb+
	 t23zIPjQO5EB0Odr051yn8E11/oHmxTuZMFlAqa38gQGJxSNtK3Omdq/ZDTEiS8a4s072
	 TzvHW6shpqqxu2nkZrOWbMFU8kzyg1HHwYThMFGHqUDYy9nxyJzvd0kMf8Zc+9XDYCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472882;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yUv6+2UVzXFy+jR1mikUAftwbgGW9JIMoiSSUq35HFU=;
	b=C1+OeW+COgQ5F8zQcHze3KDlupqtHlbn2EKA6GFoevrj0Aupz6EPQAWyW55LvP9q05oW
	 s1DRjuqrbPKcY5Rnkj0CMx+VjMhbvn6ob34Z2+tgzlEDBLJvk/HI39ijAiMJSA/jZWi5T
	 A7zby7v/y5YOX2fAMcPoU69zP2pkuwD88TDWbIXyhwN91hf4qN1u8q6lmLeHTLVczGTqH
	 4AxATkI4XJ+dClgBJXjgTL17YafbDjGEK8JAAIz5bOOgrgJllU2p1Ey21fulfOhuYFYJ3
	 vMYYeDXRNPgOSk30aSLgBiw6yrMIU72LI/IulXDLGblk9aN4i5MuI3U1Dge47OaHT2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wyHkT5Y+;
	arc=none smtp.remote-ip=95.215.58.64
Received: from mta1.migadu.com (out-64.mta1.migadu.com [95.215.58.64])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA175606A326
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 02:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA175606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wyHkT5Y+
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=QGSue9lmnMt3Pv2tNfLhwLP7hhrZgx9ZBUmRY5Iq+v4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797472879; v=1; x=1798077679;
 b=wyHkT5Y+Pb+q6k2qU0lCHxE2h4BilpgKLwPm1Pcc0IsZhC5ukFOjuUmax/fBK79IiYXsiaU4
 B+ANs67QTRCGC+dgD9C5Ghkr3f/zwAXQrp7nRbGVsUu7QiIuAWVm1ryMFYX9pBiqJIrdA1TCkJq
 i30EuL6nJyz9oJQBA2x7N9S8=
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 19f396faab05f402;
	Thu, 17 Dec 2026 02:01:19 +0000
X-Mizu-Trace-ID: 19f396faab05f402
X-Migadu-Flow: FLOW_OUT
From: Daniel Pereira <daniel.pereira@linux.dev>
To: Jonathan Corbet <corbet@lwn.net>
Cc: linux-doc@vger.kernel.org
Subject: [PATCH 0/2] MAINTAINERS, docs: pt_BR: switch to my linux.dev address
Date: Wed, 16 Dec 2026 23:01:11 -0300
Message-ID: <20261217020113.75906-1-daniel.pereira@linux.dev>
X-Mailer: git-send-email 2.56.1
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

Hi Jon,

Gmail keeps mangling my replies, so I got a linux.dev account and will
use it for kernel work from now on.

Thanks,
Daniel

Daniel Pereira (2):
  MAINTAINERS: update Daniel Pereira's email address
  docs: translations: pt_BR: update the maintainer's email address

 .mailmap                                   | 1 +
 Documentation/translations/pt_BR/index.rst | 2 +-
 MAINTAINERS                                | 2 +-
 3 files changed, 3 insertions(+), 2 deletions(-)


base-commit: a0ead7121d71c55e27bf89e312f26903315c3864
-- 
2.56.1

