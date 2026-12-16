Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402079;
	b=MVRuIYl8P3HtzQa06Ew2vgxDGWv1lNsx+62yJZGHDtGkaGUUZfmQpWBm/OjE9LC0LuSZ
	 buMjnXidfc99umz1VcSndVYUrNJkGeaLdXNN/4yPU/y7WVtX7ieImDlzNcPJSx0k5Tde7
	 kcexixU7PzyLh5B/9IoFLkSA9c/z/8qu4VR4+QuK7oA83Q4V4vKhcSASjBjn9RR3OoMwk
	 i11kNKKEHkLw0XwmyKQkrwrkbhO6VxE5XAKwzs9EA7/cnNA42Q8bpBV0R5K6xoOCKUBPG
	 Y2BI3qCeso93NFhkqPd3i5gFpWHxoUnjb5hQdAgD0LLMMdoiJqmY0crrbDJ3gTdIZrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UmxgPj3TPeQ+tN07Hua+/YzdKUDhChDUQNr4tVGCNtI=;
	b=Rg9SFfdp2I22ZGH94sGnPm/YK68zal+xAkRMd5aTQEjRzLHzdrVyDKrVBJpAfCqpe7Rz
	 rwBRUuoONtDuZZZo3/bSkvbgZ9OEh6vGk9ADXNzUAPhpl+5i5+a5LDQmLmZSkypC6BuU5
	 3qpLWb1mJLhE8djrjaP7Zh+/lxXswAsedhj83DbhrRp6jnuT0KB3t0omsWkxbnQ/UKwQw
	 qjFjvizGiP+9yDrNQG3EFv1a2j3XMJO2q4LdWZ7+P9tRH6R14ZDd8+hg+oq0Ph4g0JcnJ
	 xTq5cMzIIJvSFIsglBgy9oBT1HxiJb+DBFP4NKMWwjGce5YGTsT0Qu5mH+syBYlpatg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w6doQJu6;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 435AD606A31D
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 06:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 435AD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w6doQJu6
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8dfd7870927so900451b3a.1
        for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 22:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797402078; x=1798006878; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UmxgPj3TPeQ+tN07Hua+/YzdKUDhChDUQNr4tVGCNtI=;
        b=w6doQJu6gkXzCEvFZQvtolLzx97NGvkWe4XlUr1HFoFloJyCoeV+KO1ZoVvM8bxSyk
         2L6SPGBNz2D0UR45u1sZB8RX1E7yGP0NZOKPW4LdTlJZfC0dIsIneCnm3qIN5tm2wd8/
         xNdc/XCs6cZuTODZQLvDbrMmA8HmXEQB3OlhFRrSCfq/OJKhI/ykeg41SGVdKF6SPcqp
         TNYzb6PgOxSylimppou23FpIbF2usCIwLIy5mTtlvljVCz7jdBc7F5eIkV2rZ76G5s00
         2Jal9bl9Nzb409lIO86STBx0BTzgj1QU6AJsc0I5jpSJQl4NXsG171hlekfZGSWN+ug2
         WJYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797402078; x=1798006878;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UmxgPj3TPeQ+tN07Hua+/YzdKUDhChDUQNr4tVGCNtI=;
        b=eUPIDOu/e9lWKtiJYzWGzi6aF38zAHsOM0lXXlEf4UMklnkDJCYS0MQ7Uj526rLE61
         M5SZufz706JRSYBomDBYMvpbYhNh7/2fqHWJ1v1JWCJHoMcQNBN7biQ45c2lODlsxaRn
         DCe9/U5uSSTZB9/nIeEpwRY40W4YhBZlkkOgOXkXjQuSud1ZHy2gWK5ssh8yfq7nlTfM
         Jla0oI4u/hypB4ZM1pZIvEWi7IQG66i6SUYT4eG9lc2GoFSztivPZQYMYbAcS/ryDj3x
         SdvEixFASbjDeEk5/PIGHkjmR2s9dElEn7iuymnD+pwI+Oa+pw8EerFshnZWE+LGNz+y
         O5pQ==
X-Forwarded-Encrypted: i=1; AL+hErHuRDKTSbxbRTwmwN1ybrPwp3CSf7seXx+LtgngERg+Cnk2W6XduspdU7nayMDPO2CtbGToEZ1LzGw=@vger.kernel.org
X-Gm-Message-State: AB4q+uENKlkkNGl8GOzEn6rsbGwSFcA1JYqK9yZMP/nnFDWNQbSwgRrn
	g5cMeo5YZkrqRP4NzZvnJzuwgx+6KaO0s4WaDoLe7FXwJNX10ZmDhGC9
X-Gm-Gg: AZFdTZfBL5ZKYo9s7ooAcZmKs9PEXunGuCkwXaaKDlrYFJLJQz7ThraSKq89Nvahxgj
	k5F9/SZSpHucV4X3wtdgFezt04vjhZU9yrbdlgeC8dYBurHvQy+Cv7maPeiyv/DwIvvMVweTUwW
	oteIv8uMTSKk8nyOw0Rq2z2cCJde/ndVLIH7/nnHeJZvbF9v5/OsiUz/oObGuIdkT1vAlZGvMmZ
	XA2WE9FOEcpUOPZxYOnElgMVOecYWFTb/4v+1emOHKY9xqbRJm5jB2NFHQo31106BbPomoVOtoi
	XUK9/DM1uH57+HeiAjgcSxpog5H61DErUxJhwisMAL29X1E/AQDiUhxhGBKa9ODaC1BYVt033Wi
	spq7T/sieZnp7nFJsDOaZrlNm8X6bn0jnFcb4B+m584oHej4vv/wWoNPxAEVdPl3YjiY2AWz0Ok
	vQcrgZKCgDf9LWjZXsPGKJ1Zwt99w23s39JMcgt6dyn6lFcMEb68VRrlDJNe+3nCDFARA8qbBqe
	lQsuAQBXjEKQmuvp4TEkcCmXzfbUkCmoDaXRAaKdF8DkRwZzZVRToND8J9BDmOO5hE6GM6epPLW
	f0R2Iz+xb95UteSNd88ISlujQlCOyFPgF5sgmbv3uM3KR2ZNlXgHY3csh1vPP9l9IELGtKXwjEJ
	u7gBA7AkIO1EbnXVxcdSIaIotZFCj0A==
X-Received: by 2002:a05:6a00:2992:b0:8e4:6e7d:3555 with SMTP id d2e1a72fcca58-8f08d2e1ab4mr1315150b3a.32.1797402078486;
        Tue, 15 Dec 2026 22:21:18 -0800 (PST)
Received: from localhost.localdomain ([2001:e68:82c4:9c00:d8:9b5:ffe9:bbe0])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm3903719b3a.34.2026.12.15.22.21.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 22:21:18 -0800 (PST)
From: Daniel Syauqi <syauqicode@gmail.com>
To: Jonathan Corbet <corbet@lwn.net>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] docs: kdoc: fix crashes in error paths and duplicated tests
Date: Wed, 16 Dec 2026 14:21:08 +0800
Message-ID: <20261216062112.72213-1-syauqicode@gmail.com>
X-Mailer: git-send-email 2.54.0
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

Some of kernel-doc's error paths crash before they can report the
problem. The first patch matters most: when a .rst.exceptions file
names a symbol that its uAPI header no longer defines,
parse-headers.py and the kernel-include Sphinx extension raise
NameError instead of printing the "can't find" warning. The second
patch fixes a similar crash in CTokenArgs. The last two remove
duplicated definitions in the unit tests: an incomplete copy of
test_struct_kcov that never ran, and a repeated dictionary key.

With the series applied on docs-next, parse-headers.py prints the
warning or error for a bad exceptions file instead of crashing, and
all eight header/exceptions pairs used by the documentation produce
the same output as before. test_cmatch and test_kdoc_parser pass at
each patch.

I used Claude Code to find these bugs, draft the fixes and commit
messages, and run the tests.

Daniel Syauqi (4):
  docs: kdoc: parse_data_structs: fix undefined name in exception
    messages
  docs: c_lex: fix error report for bracket back-references
  unittests: test_cmatch: drop incomplete duplicate test_struct_kcov
  unittests: test_kdoc_parser: drop duplicated sections_start_lines key

 tools/lib/python/kdoc/c_lex.py              |  2 +-
 tools/lib/python/kdoc/parse_data_structs.py |  4 ++++
 tools/unittests/test_cmatch.py              | 23 ---------------------
 tools/unittests/test_kdoc_parser.py         |  5 -----
 4 files changed, 5 insertions(+), 29 deletions(-)


base-commit: a0ead7121d71c55e27bf89e312f26903315c3864
-- 
2.47.3

