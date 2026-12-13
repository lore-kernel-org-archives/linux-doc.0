Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177165;
	b=uVyWSfID4VBlQEWDTql93jikp9pqNHCUxJ54bypgLnZABM5rMVKQ1mIWqj2yJEeZhsQX
	 wcA1Ks+eaPybn/T1phyMsPix5hjiK+hsKgWtFaYVaarHHl967+pl3xAibFTBYQAkSCRfw
	 j8O+GwigpkEoOQGtTDVEl7zpGZO6e3SsTTxYhlg02daIvYO+4Sxt61ljo2K1CWmh/DhBn
	 jDoU2o0MpXN7L/UhbOFU11XMu6jUt+GPKhvdHITLob09a8MtydIS3YQm6N0c5rR86buk4
	 fCwGKihSjM/R259bAPn0waQs0dBdvY2T3V5S5aR9Bv6pAeDDLsa9GQSnHG5x8toDu9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RA9uoBAYOosTvczXVMrWqv8LudzQUx80DzjAcp5sFHs=;
	b=Hk9HmNsRxbk+hOGNchdEhYNlgIpDPlXcBDC3qrHHrC7Rceh1Um25FGtq0MJKKrwFQRkX
	 nnTBAWaRTrclzMBzVC6KgK7qL89VH2QbgZd3l4eH90TXLb8Yu5mZo2YiWi7s0dsic5czV
	 fN5cA6cNUJbjn6dLWbWbMOvbPtdWobnCvIwRx8qdBANtrjRu5Weytc0Jv6xTRVLM2qlLO
	 DmPfA1EGQWEPJsP/MSE0WvXR/P7wHDcDE89TwBU7a/3Cujx2i4dt/4ZE1bWfNnAEoFQSt
	 1GBCIZ5tHPSObt7hJb+F8jGDI0C0sGI85ymf5aF85nVu7ilUOBEnfUeDxW5f8N0DkhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S6ZRJuVb;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 318CE606A329
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 15:52:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 318CE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S6ZRJuVb
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-91e7af9a67fso16658206d6.2
        for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 07:52:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797177164; x=1797781964; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RA9uoBAYOosTvczXVMrWqv8LudzQUx80DzjAcp5sFHs=;
        b=S6ZRJuVbr3RA6A/YDhqgfq7K8iYCqO0CEXL+j3JDFrADLbt7PQHXLdQu+naC8Ks6bp
         caJFgBnIIY40VPpkmXnHXzFZn2/+Licbi+3OvvgiiLmY8ALXluk4HR/KDW93c+Ro1SrR
         v2WgGcKC0jOXeCfhNl2Ud+5Rit8kSjZsM1/ZHstE1pRBaFNsk26vNT0BEM+XHxbnfZi3
         56UHuthgTAhhzg8jkK3vLxZjTYD+teDXz8WS53GIxFml9aIJxng6fTSdiefGOQGWOrrr
         WviP40++IW8hEE+AQNIGogxYIVfBtRF97cXYtBuiHg7F65Lajsksn6mnySz9FZmpqlBt
         wLyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797177164; x=1797781964;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RA9uoBAYOosTvczXVMrWqv8LudzQUx80DzjAcp5sFHs=;
        b=leJ6dz0IyIRBbXySr6aDCxPqI0ieWVkjMe69CI/eLEU01Ww6Wv5KmsZ29xENsndzKt
         Epz3vRGc9JJ8WaPCNOBRoaQ8bQ/IrYgxSBUp0YlnMnX6K8znSxRDpnuB74odzhePW8XC
         rVhstxdvESqneT0AwrEv0+NBb3fGhLs0y8eUMnzMZhoqJseHENuJveIUJBfA2gd+3v7L
         RW4DvNp5/B6ZEmlvPvaZ2UUK8AJWgdbHIHoIpi/7QS1Lc+UwPFV0ZFr34LskPSIuP6H3
         l3FlgKDtEa9Ngwy9MemaMnHbTrmthT72+25R+RqN8lKJ+p2YEk72/SthMwEK0E9B88+X
         9ssw==
X-Forwarded-Encrypted: i=1; AL+hErGoGNvgJVIEqn17GTco6MRlr0r1zpkflLuaKDTS8Elv3eYhEvh7iI1TxQGWd8eHX65ehmN7Tgq75bU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxh3GZGunH+t9Kt4m/++ZH/f4k1OWP/EiwT30yRnPiNAFK/hnx
	oOSeI3Eqw7PwntglTlQ6YGKqzVr+qu9etWJTkF5aRaZiPhUZDXiy9YkV
X-Gm-Gg: AZFdTZdsLlgN0gpZ7zOVkpqbjOdwBcByMcr7wg+PXh+Z7lq5ePF7T3vq+Poctd3QjEU
	+F/igkI9SKTQxvmIoydmKPMqSuCp3JMK6eGXc4XcoMLadXbvCWShEMrdjHVzUv5GRl+PonxTiN3
	oVYXXttdEN7Xi6caa0NtRHgxXXI29Yx4L3PRLGLRCUbRsPnkMYrNh7kxIBHSlabUKxeqFwTHC13
	mHVE2qyx22++Zz8hzHbU79yPWHfOXRo83hShCCPNPXLJneZxQ+1V3hPIScW8ZPoW4UW7FW75qv9
	la4AvPC3BdXRpLdSDC+oluW4mFEsMa7+/qKCCE9u9WEE57bfrVCO+/bd0de9f9nQYjjla3nJmFS
	UJbuVVBEoO2pz4VkZBi53LwTxDMDu4Td+A63rAHCT1HqPP58Gk6Q5CERVEyHbyTm+5qwS9Ugyph
	n6xHKUYYjO70i7N9QcusJfj7IPKcEfIsPJUFCyMuFpm+DDsyfCpiOrET3M7oFJQ5UxugSt4mz5z
	lnmgDlWErfy1a08bcqkPvsGQ+4GyysnZcL6it+MPb+cRHwsDX5QrE6hw9TveKdrNTVfiqyr+mp+
	FMkD/ppCVExdDOylQ0h5uHp2WswcZj49RoM=
X-Received: by 2002:a05:6214:4a09:b0:921:91b0:b6b5 with SMTP id 6a1803df08f44-923fc14d81emr67944756d6.50.1797177164157;
        Sun, 13 Dec 2026 07:52:44 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id 6a1803df08f44-92407c9fceasm15977826d6.42.2026.12.13.07.52.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 07:52:43 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Ming Lei" <tom.leiming@gmail.com>, "Jens Axboe" <axboe@kernel.dk>
Cc: "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <shuah@kernel.org>,
 "Randy Dunlap" <rdunlap@infradead.org>, <linux-block@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: [PATCH v3 0/2] ublk: clear UBLK_F_NEED_GET_DATA for shmem zero copy
Date: Sun, 13 Dec 2026 10:40:52 -0500
Message-ID: <20261213154052.eebd759fb7418dfc@gmail.com>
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

Hi Ming, Jens,

With UBLK_F_SHMEM_ZC and UBLK_F_NEED_GET_DATA both set, matching shmem
zero-copy writes trigger UBLK_IO_RES_NEED_GET_DATA and clobber iod->addr
while UBLK_IO_F_SHMEM_ZC stays set, failing with -EINVAL or silently
writing wrong data if the bogus index hits a registered buffer.

Changes in v3:
- Patch 1: add Reviewed-by from Ming Lei (unchanged otherwise).
- Patch 2: simplify skip branches to exit "$UBLK_SKIP_CODE" after the
  echo and add _get_ublk_dev_flags() helper in test_common.sh (Ming Lei).

v2: https://lore.kernel.org/linux-block/20261213140524.2c30e5e4cc5ee07f@gmail.com/
v1: https://lore.kernel.org/linux-block/20261212135407.39d9568643f774ff@gmail.com/

Tested on axboe/for-next (c75841263e0c) in arm64 QEMU with LOCKDEP:
test_shmemzc_01/02/04/05.sh pass and skip-path cleanup exits cleanly.

Thanks,
Peter

Peter Graham (2):
  ublk: clear UBLK_F_NEED_GET_DATA for shmem zero copy
  selftests: ublk: test shmem zero copy with NEED_GET_DATA

 Documentation/block/ublk.rst                    |   4 +
 drivers/block/ublk_drv.c                        |   2 +-
 tools/testing/selftests/ublk/Makefile           |   1 +
 tools/testing/selftests/ublk/test_common.sh     |   4 +
 tools/testing/selftests/ublk/test_shmemzc_05.sh | 132 ++++++++++++++++++++++++
 5 files changed, 142 insertions(+), 1 deletion(-)
 create mode 100755 tools/testing/selftests/ublk/test_shmemzc_05.sh


base-commit: c75841263e0cb922c363806750f22f962f2aa123
-- 
2.53.0
