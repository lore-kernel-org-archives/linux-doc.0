Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378436;
	b=LjehrueqcbymZPisqCd8YXpKShQ1SKJS4mIHF61+QRdIL+S2COCaDmlimEFuNMa08nvr
	 AYN4bi5eGoluisV0QKlRBVs3KOfXDmq6GxTpb6VgyUrDWKQKjLdDtDVjNKR3wxYxSugp4
	 DwBhdx9y7se1uI7OZTy3LJoICXE9HAnLC0opyYJPKiBDioCXkIo0+pobmnEXgugkjhOai
	 mt1iPS1kay6KWAuktHBq5jUTbtF1N3nDsWTYzo4jmXt/OHwGB9xNHYMl4/777ZQOUlpK2
	 xa+BZ9/Jp9p1T76XcsH1313NJpZWbMYgAB6dy8JMY/lPqUeceoalLd7HDGWRDfGzr0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378436;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Ri0WFReus3KzzoCtzav9Oay/XL+msghurQ1OpNI5sqM=;
	b=jvJXdyChNYtrsxAP9NZV3d5c5irs+672PaJVB6Df2tXBgCODiPdrQF+cwm+rYXsIXqnw
	 vgmOCdw4q6Y9LzzNtJCH+DEKGrkXqShaKlcJbScSoT3FQLyjt8Sq/ovEYPJ98R9TIa/0s
	 ACediqGh3Gh7+IVkzU2R35NlhqGNlFbT5XUR2kzLVpLjjICNfAUfmUpo7JgUISqj14TlF
	 b9i4sLRjvogFTa+vl6HG5tvFhlrjJmnfW/kiOn1NqE3XIeDRoSp0KejiReefSxQyJdOjV
	 mI0hYHpMH4ZSHhilM4v+ObmJwOpfHTBwDBCI+Xk/mIo7ihjFMKI1OM3MW/fFfAZBNow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=U5KWH+1u;
	arc=none smtp.remote-ip=91.218.175.70
Received: from mta0.migadu.com (out-70.mta0.migadu.com [91.218.175.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AFD6606A32D
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 10:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AFD6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=U5KWH+1u
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=8xgokPAINrYaKp8Hf/yUkW20Givbcye1JLO6zaNZ+NE=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796378433; v=1; x=1796983233;
 b=U5KWH+1uCilhhBOZfpE7K93Oot+u4lSEnCTzytyy6kli6PfjJENMnABCYMkxwO4FkQWDYpOX
 JMqLyl48Ybv0A0RffehEIjcY1DtbtzUrgXrz48FIXoFN1CKhXDHjKvFA67xvwWe+hpkNKB6LXVU
 lNqZdH1aMD7uPGAQ0CGEwwewxgbYNuJ1tFXdHh9nZPYGSq69fdx831fxdFQk9cROi9GjKWHyJA5
 1+SdTfTB4TBUesYjeGAOvURLxWAP2nF3Dnk6oHoPt5bgUTQ2QadBNzG9cUkNfzak3n6zcmEEfUf
 5WZIkgcslAA5IerwpwlDme9U/soOsCR5LbDltaJBq1XEg==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3c14896285d2d813;
	Fri, 04 Dec 2026 10:00:31 +0000
X-Mizu-Trace-ID: 3c14896285d2d813
X-Migadu-Flow: FLOW_OUT
Date: Fri, 4 Dec 2026 18:00:27 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Yan Zhu <zhuyan2015@qq.com>
Cc: alexs@kernel.org, si.yanteng@linux.dev, corbet@lwn.net, mic@digikod.net,
	dzm91@hust.edu.cn, skhan@linuxfoundation.org, gnoack@google.com,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org
Subject: Re: [PATCH 01/10] docs/zh_CN: add LSM/index Chinese translation
Message-ID: <axKPO99n2n4Y6XxS@wyuan.org>
References: <cover.1781105672.git.zhuyan2015@qq.com>
 <tencent_EF8DF9217CBE27B90C58FE6419DF3D1EC50A@qq.com>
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
In-Reply-To: <tencent_EF8DF9217CBE27B90C58FE6419DF3D1EC50A@qq.com>

Hi Yan,

On Sun, Nov 15, 2026 at 11:19:57PM +0800, Yan Zhu wrote:
> Translate Documentation/admin-guide/LSM/index.rst into Chinese, and
> update admin-guide/index.rst to include LSM/index in the toctree.
> 
> Update the translation through commit 504f231cda56
> ("doc: ReSTify and split LSM.txt")
> 
> Assisted-by: Claude:deepseek-4-pro
> Signed-off-by: Yan Zhu <zhuyan2015@qq.com>
> ---

Okay, I'm here again.

I suspect you missed this comment from Dongliang:

https://lore.kernel.org/linux-doc/895533d5-99d7-406e-acc2-1f8659075f91@hust.edu.cn/

which says please drop the "Assisted-by".

And then, since the title misses "v2", our automation cannot work well
[*], unless manually applying each.

The comments I observed were generally positive, do you mind review all
the comments again and set up your email config (or change one) to make
an end of this series?

Thanks.


[*]

$ b4 shazam https://lore.kernel.org/linux-doc/tencent_EF8DF9217CBE27B90C58FE6419DF3D1EC50A@qq.com/
Looking up tencent_EF8DF9217CBE27B90C58FE6419DF3D1EC50A@qq.com
Checking for newer revisions
Grabbing search results from lore.kernel.org
Analyzing 29 messages in the thread
WARNING: duplicate messages found at index 6
   Subject 1: docs/zh_CN: add LSM/tomoyo Chinese translation
   Subject 2: docs/zh_CN: add LSM/tomoyo Chinese translation
  2 is not a reply... assume additional patch
WARNING: duplicate messages found at index 7
   Subject 1: docs/zh_CN: add LSM/Yama Chinese translation
   Subject 2: docs/zh_CN: add LSM/tomoyo Chinese translation
  2 is not a reply... assume additional patch
WARNING: duplicate messages found at index 4
   Subject 1: docs/zh_CN: add LSM/SELinux Chinese translation
   Subject 2: docs/zh_CN: add LSM/SELinux Chinese translation
  2 is not a reply... assume additional patch
WARNING: duplicate messages found at index 1
   Subject 1: docs/zh_CN: add LSM/index Chinese translation
   Subject 2: docs/zh_CN: add LSM/index Chinese translation
  2 is not a reply... assume additional patch
WARNING: duplicate messages found at index 5
   Subject 1: docs/zh_CN: add LSM/Smack Chinese translation
   Subject 2: docs/zh_CN: add LSM/SELinux Chinese translation
  2 is not a reply... assume additional patch
WARNING: duplicate messages found at index 9
   Subject 1: docs/zh_CN: add LSM/ipe Chinese translation
   Subject 2: docs/zh_CN: add LSM/ipe Chinese translation
  2 is not a reply... assume additional patch
WARNING: duplicate messages found at index 10
   Subject 1: docs/zh_CN: add LSM/landlock Chinese translation
   Subject 2: docs/zh_CN: add LSM/ipe Chinese translation
  2 is not a reply... assume additional patch
WARNING: duplicate messages found at index 3
   Subject 1: docs/zh_CN: add LSM/LoadPin Chinese translation
   Subject 2: docs/zh_CN: add LSM/LoadPin Chinese translation
  2 is not a reply... assume additional patch
WARNING: duplicate messages found at index 8
   Subject 1: docs/zh_CN: add LSM/SafeSetID Chinese translation
   Subject 2: docs/zh_CN: add LSM/tomoyo Chinese translation
  2 is not a reply... assume additional patch
WARNING: duplicate messages found at index 3
   Subject 1: docs/zh_CN: add LSM/LoadPin Chinese translation
   Subject 2: docs/zh_CN: add LSM/LoadPin Chinese translation
  2 is not a reply... assume additional patch
WARNING: duplicate messages found at index 2
   Subject 1: docs/zh_CN: add LSM/apparmor Chinese translation
   Subject 2: docs/zh_CN: add LSM/index Chinese translation
  2 is not a reply... assume additional patch
Looking for additional code-review trailers on lore.kernel.org
Analyzing 0 code-review messages
Checking attestation on all messages, may take a moment...
---
  ✓ [PATCH 1/10] docs/zh_CN: add LSM/index Chinese translation
    ✓ Signed: DKIM/qq.com
  ✓ [PATCH 2/10] docs/zh_CN: add LSM/apparmor Chinese translation
    ✓ Signed: DKIM/qq.com
  ✓ [PATCH 1/10] docs/zh_CN: add LSM/index Chinese translation
    ✓ Signed: DKIM/qq.com
  ✓ [PATCH 3/10] docs/zh_CN: add LSM/LoadPin Chinese translation
    ✓ Signed: DKIM/qq.com
  ✓ [PATCH 5/10] docs/zh_CN: add LSM/Smack Chinese translation
    ✓ Signed: DKIM/qq.com
  ✓ [PATCH 4/10] docs/zh_CN: add LSM/SELinux Chinese translation
    ✓ Signed: DKIM/qq.com
  ✓ [PATCH 7/10] docs/zh_CN: add LSM/Yama Chinese translation
    ✓ Signed: DKIM/qq.com
  ✓ [PATCH 8/10] docs/zh_CN: add LSM/SafeSetID Chinese translation
    ✓ Signed: DKIM/qq.com
  ✓ [PATCH 6/10] docs/zh_CN: add LSM/tomoyo Chinese translation
    ✓ Signed: DKIM/qq.com
  ✓ [PATCH 10/10] docs/zh_CN: add LSM/landlock Chinese translation
    ✓ Signed: DKIM/qq.com
  ✓ [PATCH 9/10] docs/zh_CN: add LSM/ipe Chinese translation
    ✓ Signed: DKIM/qq.com
  ERROR: missing [12/11]!
  ERROR: missing [13/11]!
  ERROR: missing [14/11]!
  ERROR: missing [15/11]!
  ERROR: missing [16/11]!
  ERROR: missing [17/11]!
  ERROR: missing [18/11]!
  ERROR: missing [19/11]!
  ERROR: missing [20/11]!
  ERROR: missing [21/11]!
---
Total patches: 11
---
WARNING: Thread incomplete!
Applying: docs/zh_CN: add LSM/index Chinese translation
Applying: docs/zh_CN: add LSM/apparmor Chinese translation
Applying: docs/zh_CN: add LSM/index Chinese translation
Patch failed at 0003 docs/zh_CN: add LSM/index Chinese translation
error: Documentation/translations/zh_CN/admin-guide/LSM/index.rst: already exists in index
error: patch failed: Documentation/translations/zh_CN/admin-guide/index.rst:52
error: Documentation/translations/zh_CN/admin-guide/index.rst: patch does not apply
