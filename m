Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334976;
	b=o+WTFd0Nq0KIH7PutSIGoEsYnTKxcHmmwZ/jTOIrvjmHE01fk13iF8vBdzhcdwS1u8Gc
	 YG+zxNd1BTaIw5HJNxCHAW/4VaoPf4utbWTXrhYKZK2mcHvB4butdpJbvRvduaqAEIt0i
	 pA9hB19Yym6R7i1ypN/ou9rcJNqF7GKhwly+zUAWbiIPWJQvBjPvy3S87iekwQ0BCTx6Z
	 bWmjXx7qCjx2JAq/Q8eFwfg5pJ+rx7G6AVsQAhcAET+in4NgvRQD0/bTkqeSoKJWCxbFS
	 VMdNyyol1b+4zB9FD3N2cm8sUAMiZML7SLzdmTts0FuvZK1g6BuRjbemaB/2x+17FMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334976;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=YzNfc5N01QmQ/BOEvGsAGvt06NRRiUE9yiWTPkT4hnI=;
	b=ghlaGbkPpALj+6t1ImdN4saCIj/WqFwL/l5/uLZLyj9vyFYwtJO1OFC/iYFh/l0hSmDQ
	 kdtU6/QXLdp4FFvVdfaDxSCZBNZWDFsTumCizTYJdjoRJL/ZwdaYRIGMS8GPHTt21RGXi
	 iF8uHZt45DhKCHforCqz9OwCTin5Aa7wDwCYvAnk7yjGXv6WflbUZtM75Hc6nTLFApNxi
	 bbmeFkqVWE3pFFedvin5xoQXqNlka5FsxaTC6zVMOeR00dtvpvP48mBFYs4yejrVs4p/h
	 Q6o0P0JQuF5VipFAL4FFr74kATyrX9qLmwUYfYzw6gUvrFHs9thYbqAkPJ/qa9OD3pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=RBIPZVaT;
	arc=none smtp.remote-ip=91.218.175.56
Received: from mta0.migadu.com (out-56.mta0.migadu.com [91.218.175.56])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4628606A329
	for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 11:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4628606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=RBIPZVaT
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=JxeXlmAZRVT/XC+NRL43mguybtvFXnD2q7p0MyxMFhc=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797334973; v=1; x=1797939773;
 b=RBIPZVaTMhmIxpLQWmxQAHHSlhYdgT82AuznkhUr2/qIfUsjc342xMjcrEjQ1l+VNxG2qsUs
 QtrPjaRIqSZyje7PrNsj0+o9xyjcCJleo8D7/YVpIzfiFjxYpiDG3LZCoDn0jPN1cx+3hn9cNUP
 bQopQnhc1T+fA0MCG+bvO4TncXstNZWwPbvnLRrVDv5lGOMu/9OXcNi0ryZjPT3p620ZJ/ZXwgE
 rav6C+HOLCDftsiCo+xDNvXb9RlmYR1zHcJrMSt0n8NuGXhaxbedE5DDK1a6HulJDwCZw8wqp47
 uFuutXhqLxH72/vonFGoqSA2rQM7DqGTZlo8q30K7vo+Q==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 15e44c77fa993ad3;
	Tue, 15 Dec 2026 11:42:52 +0000
X-Mizu-Trace-ID: 15e44c77fa993ad3
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 19:42:47 +0800
From: Weijie Yuan <wy@wyuan.org>
To: "Yaoze Wang (Yunyun)" <wangyaoze999@gmail.com>
Cc: alexs@kernel.org, si.yanteng@linux.dev, dzm91@hust.edu.cn,
	corbet@lwn.net, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] docs/zh_CN: Add i3c Chinese translation
Message-ID: <ayEnt2lj6Qhxfca5@wyuan.org>
References: <20261115034307.15-1-wangyaoze999@gmail.com>
 <20261206132736.31-1-wangyaoze999@gmail.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261206132736.31-1-wangyaoze999@gmail.com>

On Sun, Dec 06, 2026 at 09:27:36PM +0800, Yaoze Wang (Yunyun) wrote:
> Translate .../driver-api/i3c/index.rst and protocol.rst into Chinese.

Please note that this v2 can not be cleanly applied on top of current
HEAD:

$ git show --format=reference | head -n 1
28ea7058275e (docs/zh_CN: sync process/cve.rst with upstream, 2026-12-04)

$ b4 shazam https://lore.kernel.org/all/20261206132736.31-1-wangyaoze999@gmail.com/
Looking up 20261206132736.31-1-wangyaoze999@gmail.com
Checking for newer revisions
Grabbing search results from lore.kernel.org
Analyzing 3 messages in the thread
Looking for additional code-review trailers on lore.kernel.org
Analyzing 0 code-review messages
Will use the latest revision: v2
You can pick other revisions using the -vN flag
Checking attestation on all messages, may take a moment...
---
  ✗ [PATCH v2] docs/zh_CN: Add i3c Chinese translation
  ---
  ✗ BADSIG: DKIM/gmail.com
---
Total patches: 1
---
Applying: docs/zh_CN: Add i3c Chinese translation
Patch failed at 0001 docs/zh_CN: Add i3c Chinese translation
error: patch failed: Documentation/translations/zh_CN/driver-api/index.rst:22
error: Documentation/translations/zh_CN/driver-api/index.rst: patch does not apply

I'm dealing with dependencies between in-flight topics in whats-cooking,
will get back to here if needs a rebase, which is very possible, I guess.

Thanks.
