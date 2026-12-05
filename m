Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796498455;
	b=dFA+DI5xdy/kECSVDLX9Cv4wCtI/VPYO2CwBQOx8kKwoVpuDvL3/DvvGURq1g5hHp0SQ
	 OQ89bF7eghYpCkJbuReMR6KcPLv3FxmFaNwuVGVcsadjHRF/5I525hwm7TeIPO+tQbO05
	 fwTsR3sKo2vgodrOsYdqU7pxlj/vAS0hNtNMhI3P32OjXqotAvLBSHWY15AHRkp5F5VZD
	 USnltl/R9t1wab+U6UPHF1iVEAoeFehBBpoNJlaNy9gcAg/p/h39OdIuSYuSvLOfd66Cy
	 h7e6XbasSXlPlaW6OcOwTrhR+Vuh2GxvoaWneJavu6MkscfwZpBwoZp1BWo5mb4xDzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796498455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wcxD74BP61X8miCscyLacPy2ncgC2ZYwp5pmJsCTP7A=;
	b=14wph23aC0Iuo4n70XHRo/Ua/l4HcSkTokB2ehDwEpM4RO/dmNwKVXH+7L8Gzozw7B4L
	 J4EDen8SlbM1m8/7O5K4TxCaAk54QtGB5JKebwWFlUw4ZfJ5fjYDwRzKXhqI50Eko1IJV
	 QUVhUBhc28a8DuXAghcjToZVqTQ+5z8ETpGuTAKS+LK2HfRFsahev1kNjG1vyE3NjYKGt
	 Fp/BryEpBBgZgr1N3crBJsm59fWNmXbOOzjuWyMu/Z4dgeDEo5j7WV/eD63w6KMLxVx10
	 +i8A+oAwvLfJtJ1smXIQSt53ah/gnN5oXNvkl3K6yW3TDDO5gdb/0XfS3hiSyfkfDvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pipdrcis;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1919D606A33D
	for <linux-doc@vger.kernel.org>; Sat,  5 Dec 2026 19:20:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1919D606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pipdrcis
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38190551625so2460352eec.1
        for <linux-doc@vger.kernel.org>; Sat, 05 Dec 2026 11:20:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796498454; x=1797103254; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wcxD74BP61X8miCscyLacPy2ncgC2ZYwp5pmJsCTP7A=;
        b=pipdrcisu4c4vzbFakFGj/bvbYBh5eygrrflD4a+YxvwvzwRN4EtKuCw6N6MfzAMZE
         Kwfm/NFgmJY+CTKjbndrfs98zeCaQRvPlM3iV1Q8cBxd9q28JBI0B+517xBB+Er5fo6P
         excySIs99HqbSFoT7ucIrMWDzgNXPlspXTVlxv6b7doZ7jrq7MdlQj4FiOTp+zk621Ln
         jPrQw54gbLGtOug12rspj4nUdCdWTYLazcTXu48C9PupFpEY/HOF8ZMSjOsHHWt1P6yh
         ry16RXSxzZlhBlqdxSxnWt6L6Qo1/jLxv3rzLnSAxKoEDWo75WoLsh2ccgNefcBZVEfU
         0vGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796498454; x=1797103254;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wcxD74BP61X8miCscyLacPy2ncgC2ZYwp5pmJsCTP7A=;
        b=2PEPlX7KS3Z16WY0kK1DuDPwgDkxl/lL6XVFKsK06w8NSICtCRQeBIohGzxXUcDoZW
         G/S6ZSy3fgpdHw8MUIM2BJFKh6W324sCkO0FP1KqzP4k8kr1vQFjLuMMsSvnR8U41jYB
         j2xHiky27j7qhJ0hve3OJC3V9PgrB7ddj+73nrccsG0uTB5yBIIyfTyTkHAQA2rW/yNW
         u1WRq9Y/zNAMjIadB5/nz2lKRo6orI9/hXbZ+AoT+UQVibdoWYfdtiYk2u0CSESY7o3q
         IYLVoa+HpbQlPW2d+0/75rUHgXdK84Yz2jd9qW3P2sikK701QNq+OwNKLrc20r4VdY2N
         gU6A==
X-Gm-Message-State: AB4q+uHqMm3DfRWb3cALJyxkmKmrmhB1lSfWIZ882oXPGMxMxEBIETwr
	CmVc/EYamkEA0g2cK/7PsfM+bT/su4OE1pLgew4NSCzJbtuMw5JOTmk9
X-Gm-Gg: AZFdTZcCfC5cvIqDCfMFOlaoZM9VvuoXnG7XtalOi7tQg89RPq8kzs5UzHMfdsvu3yf
	+41M1XaVaylmd8PwjsXdylKsV80Ns4k+G58WCWMj9O2dvVM3cLytN2pBNWFo7ja9K/Sy7RCxMhg
	GaNp9uZmqlt8HmesT4KQ8nnH1AXKGAY3xQ7VeA2MhsxuXn60Q7yhECLjQFydoVfolb9Tvndilv3
	qJhiO+C6bVvGSCizBdw43ydcgTD/W+on/98zNTP7VIzCuVu3ysT6wV0HqYYq588BATVZANcf2T/
	ZhdUDLmhi3fa8b3wKRD1yC64EhEu52/lz9Mcx0rBSplg/DKSBU/pAVHnTTKsTlCUxvTgXK5Og2W
	pL4nX34Rz5L7f2QXap9oB18/8+jjLEeyC4ZxhMZuD49BARMtc0vbr6e59T5XIilkYJlZy/6KrLl
	A/5EDj/XN4Kr+72i1De9WbtuiInBzgb3LS/ni9C0E/LSAM94R0gFy/M0T6Z7lEOf276m0Q9sNi4
	6wGfJBSLeDYe4E/x9q4lTbOus0o83P+meT80gG20cDx1lWLffXlu5CrlyONtJ+Vr2xpF/zM1+T/
	9D6WyCbrFMkGg4a6Zvjgq58GV98SRqPrGc7xJS8UUbWlop6gHJ6JRQHvLilJbOf9/9n/Q3lwHxj
	2Tzn8Xqh1305+omY7M10Ra0+kUlgpbzqSnn2EElQzu097jNjfMxICjGOvNiXHTAELe+igHGNeCo
	0leW5gMczT9Q==
X-Received: by 2002:a05:7301:5158:b0:386:f868:8caf with SMTP id 5a478bee46e88-3875216043dmr4909254eec.8.1796498453961;
        Sat, 05 Dec 2026 11:20:53 -0800 (PST)
Received: from Daniel.bbrouter ([2804:6a90:c:620:b243:562e:3cc5:327c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c102esm22438963eec.13.2026.12.05.11.20.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 11:20:53 -0800 (PST)
From: Your Name <danielmaraboo@gmail.com>
X-Google-Original-From: Your Name <you@example.com>
To: corbet@lwn.net
Cc: linux-doc@vger.kernel.org,
	Daniel Pereira <danielmaraboo@gmail.com>
Subject: [PATCH v2 0/3] docs: translations: pt_BR: wording fixes and plain process index
Date: Sat,  5 Dec 2026 16:18:58 -0300
Message-ID: <20261205191901.59602-1-you@example.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Daniel Pereira <danielmaraboo@gmail.com>

Hi Jon,

Rebased onto current docs-next, v1 no longer applied. The only conflict
was the new researcher-guidelines entry in the process index.

Changes in v2:
- Rebase onto docs-next.
- Patch 2: list researcher-guidelines by filename too; drop the
  indentation note from the commit message, it was wrong.

v1: https://lore.kernel.org/linux-doc/20261116115605.174735-1-danielmaraboo@gmail.com/

Daniel Pereira (3):
  docs: translations: pt_BR: fix wording in index, disclaimer and howto
  docs: translations: pt_BR: use plain filenames in process index
  docs: translations: pt_BR: use "branch" instead of "ramo"

 .../translations/pt_BR/disclaimer-pt_BR.rst   |  2 +-
 Documentation/translations/pt_BR/index.rst    |  8 +-
 .../translations/pt_BR/process/cve.rst        |  2 +-
 .../process/embargoed-hardware-issues.rst     |  4 +-
 .../translations/pt_BR/process/howto.rst      | 14 ++--
 .../translations/pt_BR/process/index.rst      | 76 +++++++++----------
 6 files changed, 53 insertions(+), 53 deletions(-)

base-commit: dd862f032271cf0d8af68f2ae6e1bf513418f1f5
-- 
2.56.1

