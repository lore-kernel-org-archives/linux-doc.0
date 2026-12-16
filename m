Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402089;
	b=NyV5cCjj+XS6AuTldkn83HfCEjOA/7RfkKX4KOCVw1V2skiYuD5L6ZvxKpwlNC/25l0j
	 IVyFgGZB+fHlZQgFs6th1AoYYIJNobl0c7hmY4Y4KyRzYhN2PSbhCo87tOi6ZJMB+Qsa0
	 QsDPNGdDzFc9wHUqhFJzUJngyTLq0WH9CqPQOHOJCiB1PwaU7D5wKZbjnIxahrwna2o3E
	 SyX2Af3uK5a3lrnn5dTok/6MNreTnoZklxjwRLaL5IgmsBLZb3C1TqOoV80SKKH3BnAES
	 eQosqhLAj3L7GS1hIfTH1V5iTjZvbh9jWjlzXjVc9rIeTlD/wtwdJAgDhffbAocwFfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DkHA5KtuSOZvTxNkxOucTy75qz871T7drziBP0yVrTk=;
	b=0wWA4yzAV47HG9JrqKlfVUc/5BiItVJkTiq13VHq4sS7GBHE5bjqcsqw+Q91UyJZEHSA
	 sDDvLNIhNMUskdKydxdGMR3a1uyfcrEOdhsHvJEGWQnbPujD/Xe0P6hg4kKEkl3gmEe2f
	 uXMLHvCbRgfchMS9xDIfYu07j5d1vD58nIOrSaqXlhV2jyrfqAEF/MWOjM8EOyDnB5m9x
	 jd9CDmDduZ8TQfFogxWB1S/WJ256PuN0Y0zovsZPoJqGVX4EgwEU3fmIoXXYQkNdO/IIa
	 LJg+qyerhtWND18pT1/nx8l/k0b61ue1HkpEhpgkbJoHPQX9ANhzFcvSzm0/fA8ppbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DOeS4WHN;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32218606A31D
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 06:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32218606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DOeS4WHN
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so691103b3a.2
        for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 22:21:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797402088; x=1798006888; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DkHA5KtuSOZvTxNkxOucTy75qz871T7drziBP0yVrTk=;
        b=DOeS4WHNkODpRzEECuVSYTVw5Xo8pgCNSnUnWuESCz7IqPbQGFhM6YBTB73t2pOTYR
         xZhhEVUUhKCxrm21iPAPipkItPZeVIOr1fBD0Y255KJC8wRh5Z/JXdP95NhCl/ye6dKE
         xR8JpJoPzws2XGWxe0bRpgvSrKW/pvWLdgBg0aZXlhSMIL3KVsBHxz12WEOzFoitckkO
         Gs4F0rONooW1F4Y6dF3h46VA3S+mp8cnsnXNtfBBfC2CWMo2M/TWHOFNIxM4NrabBTzk
         omyRFrnBl5pHTD3LW/pvyBBwh/n4a+25+noVES6iZblx2DMfJNY2zkYdy9YwUtqtgbJB
         nhDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797402088; x=1798006888;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DkHA5KtuSOZvTxNkxOucTy75qz871T7drziBP0yVrTk=;
        b=X6v399l1vPFbecbSgDKJT9HTs0hTjtFBE9ZZqodoDWazTgGos4YHW4wuXB4/JnFmBJ
         xrfoRLgg8aMB+7tka/Y55In3IwFtDxYNDwnCVHeSMLWIzGqk+ioVEx9NBLBXNk61Rs2J
         dRu01aBg58FmEIFTPo+kTVp/iRKxS8SdW+iBa/YMJqhe+AMbBTc+cwZpyaT4f3oM/YSm
         BZQId9BIHPG8064BddSb1fGlEJputeIgTuMgm+S7FWlDz8qn7MvcQcttfUM/A4ndsxBN
         xGp+ECuq8lo8esmhshlX/YOohgyuQz8dBiw6yhHQyF5n2dodspw6/ZKs2BazbHGkJ3YN
         DlDw==
X-Forwarded-Encrypted: i=1; AL+hErGo3dj0EIOT91tj+4TDd4d5i6+2Z6W385p6THb+NnPkTOjfFEZKyEk+ccRUnL2kxbAAqpZ50mBd19c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqmfh5jrcCrPHu9jHvYXBrxYuNw6Y2BPCb+PEKo2/K/CB5DTU9
	Mlurbt3AIHeioFeHkao46xXnuvrGFcmfhxUgoW0gRdzpY8zMFlH03YIM
X-Gm-Gg: AZFdTZcrvcjJ6WvjF4vnInXdbOND8c7RYiqUVCTwdwfc4qbMYXjUvyY4p11PAdfV3oN
	KY3b1wHzFYrnaDiNMGjL2hCizBca9VJ+oVwH5ViAX3623/ZGqkPeJfYgVwh1LfFbsorCdju66nj
	UgdzCaIJDanHH4YZy2y8VlRYqdT8z7Kl40He8zwOixHv30RKGZaBb5cqhk2N8b8EdoZphE3ccFP
	kvv1YGJmHD9rh32d159jaYpdoDkN8oYjrYvYHr3RB22xRLj427KfIdoGZW6LMkXh5YUzk2elfFG
	Z6pt9dG5pJbgfb9F3wnOHjlRB3s+OuxIEwaxv+LYEECeBklBXjW+ksnG7yTSyCPz7qYLSrMom3U
	yVNc5bZj6kmzxn1B31dZ+b+XX9caM8393Tp/tCko64Ro4bmw4or48gNMRGE6zA72j5PFhZ9e3UW
	gn3qvNRG8E3Bb4AhF/ThZx38xkK8aPvh/srGPhMdfY+TdC6ohudQKxY4El2kYfaRZcXWDCKYFCU
	p6uOJ7aXAGKEcGQlhWXDRcWb1JTAnXyoD5BLSuGjYTe07Mj/6Bb2m/MCy/zQdMcrH8K9MTefgzz
	OCfbzqK/jHV8cETmjeqAAhXn+j8ytjk/6qTIgomKRYqv4xKmQZ0WCUaNv80aAuNfSK8Smg+MvpO
	Hc/EH5m+t
X-Received: by 2002:a05:6a00:6ca5:b0:8e0:d02a:bba6 with SMTP id d2e1a72fcca58-8f08cb1bf2amr1156215b3a.41.1797402088450;
        Tue, 15 Dec 2026 22:21:28 -0800 (PST)
Received: from localhost.localdomain ([2001:e68:82c4:9c00:d8:9b5:ffe9:bbe0])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm3903719b3a.34.2026.12.15.22.21.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 22:21:28 -0800 (PST)
From: Daniel Syauqi <syauqicode@gmail.com>
To: Jonathan Corbet <corbet@lwn.net>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/4] unittests: test_kdoc_parser: drop duplicated sections_start_lines key
Date: Wed, 16 Dec 2026 14:21:12 +0800
Message-ID: <20261216062112.72213-5-syauqicode@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216062112.72213-1-syauqicode@gmail.com>
References: <20261216062112.72213-1-syauqicode@gmail.com>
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

The expected item in TestSelfValidate lists 'sections_start_lines'
twice with the same value. Python keeps only the last one, so the
first entry has no effect.

Remove the duplicate entry.

Fixes: eea0d807dbd4 ("docs: test_kdoc_parser: add support for dynamic test creation")
Signed-off-by: Daniel Syauqi <syauqicode@gmail.com>
---
 tools/unittests/test_kdoc_parser.py | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/tools/unittests/test_kdoc_parser.py b/tools/unittests/test_kdoc_parser.py
index 21462a1c391..af7ff39e2a7 100755
--- a/tools/unittests/test_kdoc_parser.py
+++ b/tools/unittests/test_kdoc_parser.py
@@ -487,11 +487,6 @@ class TestSelfValidate(GenerateKdocItem):
             'Return': '\nalways return 0.\n'
         },
 
-        'sections_start_lines': {
-            'Description': 4,
-            'Return': 7,
-        },
-
         'parameterdescs': {'arg1': '@arg1 does nothing\n'},
         'parameterlist': ['arg1'],
         'parameterdesc_start_lines': {'arg1': 3},
-- 
2.47.3

