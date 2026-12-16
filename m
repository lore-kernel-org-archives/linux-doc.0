Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402082;
	b=ROPj0EwG1GZVYq/xB2iZaBquF1vQtfsLw9XhHkHK3cYUNPRP6lbQ1bj36fXcLYyJW3gG
	 RoB9lBKmo3G5hg/Q2/WnsECiJyo04xKJ39OClb/4cnnRszqN6guw147Q4TZAomRAFbbmF
	 PKpYPeA4RP//O4m3mtCbe4Citt7W5G5RQ+c4DYE8CZlBqG6IN7HMux4EYTU9SVKxxwpA9
	 hycrRIrL5HgdaTHoLFPtkJkeknnmgpvRReVIylSAp+TQ7lVv4uiw9gzoYDciyO4d5LnEU
	 DN3lQFb8oqTXxYbvNSelZUeHEO97KvNJnR0xHRNTlIk06c1/R9+TYduCjX5eZ8QUcNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ar1voU5cUerQVz+1pCNH2fmKM1ijnnslT2hqjTRsER0=;
	b=vI61Mffzh1WJfzc0G/fPdUfcu94C7l8IMqsv/hXljlqNGE/5RWMGy/ZQcmpuCNmknm2H
	 /cZEx3ptIhSyYAd6UEYKk9eX52RwTV96ho6QWfPGQNCxMyDOM+EwKYxjbsdVIkjR9BUjG
	 lkfLrDvrjbtGeXRsRgVdRMjbhedXMmBwZhgVxNFo3Hv4+nrIpjQSJkQoclaqxLNHliv4L
	 a2XotzOEo/mld1NImSUjqTurDtIr0EZiYvCtQsMZfmT/zBPrOnLOjIe/aIeUbGfxqJ5hc
	 7nR91QOtctt3q357VhclOcNMET+pmhUMHwX9Y21L0YKhLPhLr5zNBxsDEOuAcOqInFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r0HM6UiC;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C940C606A321
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 06:21:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C940C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r0HM6UiC
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b439e37813so1004029a91.3
        for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 22:21:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797402081; x=1798006881; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ar1voU5cUerQVz+1pCNH2fmKM1ijnnslT2hqjTRsER0=;
        b=r0HM6UiCrtTI2f+VjU2KmE2K5orhwbg6xKb+MjXlz8lWHBs2MVXxzgfPuwsNfpB3xc
         7ts8RxsoDjRQqQnkm5cYgrlyUHHgzAF3sQjjc+8wJ3pTDy1iYdRUZ7cCxxRJwGwQ5HT2
         xRBUauFQHWUSgzEPOi5xTHBNyzkmxuoVtQdhq3vswFhaiewZSFMcp5ZkCfo/7FjxbHWY
         mDKMn6H9PJvRRYxZosWPu4PKHTT23QVXGY8pU3TOZhVMS+VrFqcBGF7kXszgxfEyfpuW
         +LxqJfs//CZnFI9GqrfPPYx5Q0W//rv3LP7s73Q8gaQO06Cb9XeRakRCN9eggU8WP5Kr
         29zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797402081; x=1798006881;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ar1voU5cUerQVz+1pCNH2fmKM1ijnnslT2hqjTRsER0=;
        b=nwLnA6ev3c4bjaLhC06xFp1Qleqo6EnDFh8dR2CmvV0qI32kJQzMG67wcTGLehXez9
         dmqZjfJfBMhkyKymd5sB3PQ8uY68iaVa1XlN05WT0CzYdmArweG7Aqf53630/Eb1zLeI
         k5NjCCoHqgXgWYXlAQFfwcNhRiXsw1Y6JVATgQkHhRJurDFWJ0GBDhvsiAIrjC0jHPPk
         MmeWm4FBpNOWRQDjXXfvDVR07vErcnPgeDA9mP7kRHaJTQsSgpeWlXO4lq7+1xgBFq6k
         EMxSTAfxyfIQ22gzdPNrEEGd87nvrXNDulOSEBYNzwSUdBk/+KBjOkYpBn7JjE7BFrWP
         edfQ==
X-Forwarded-Encrypted: i=1; AL+hErEcj4QicVf+a8cs86v7sHmZlxxTL5R/qQrpZc8WUC9DW57O+enlGN47FIAsgAqKemV41Mf3A41yp/g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdFS+nUM9lYKAhsIKf1VVcRnO7dz7zZSL9zekj1Val4VSppkLf
	1ru/L5G9oLmtzLIL/qOJS4GN/xSRnra+OVIKo/NtNHiKU4isEvZGjf28
X-Gm-Gg: AZFdTZfyt2ficq5hXzXPwtVQ0x38uXDQjat4rZJ7t0fTEZrdHG3i5VjCQeT0BB/6QMw
	bOQUsvphYIBDsj6lzIyLbaZYI5fSPa4t+fLBQsb57zOz2CDdSNFRaQGOAP96e0av/Qf7eJgvtcM
	im4suz+RMMo/0vVvO42bkxr0+eIDQQFO+QI7SlC/yT+aQmZegJTCndHkZaZYCGLt9KMFaLJ73/R
	sliucZpczp/6vCQaR/QPX/qn1l+t/D2jPnJkuYTzrf6TAartJDLiO0/+wZ/86WKq/FEFXhsx+HQ
	qOua+GioYf9jNTd8D637/1P3TyR2KP2pWCbxTulBNxcEdXH/7bNxQUvxbeGwgDTY0J3Pfz7G/bX
	TT4JWOhs8MSgwYQ2DYvCHZ2A06+2MTtWy7GlqiZzQRmFI7jRnnbrazDIAz/fOpRv8T6nzUCckSc
	7Tlq1QcTWG01kgqSrbEA0AKaF2PjIg03xm4UGTO9C1HW6mfzOERCaQDm2sRqvBKDKOidud1fo8R
	fDZK3o9ZgBUYYYmUTgI1QltMd6yFTqfhhwvZtNZysFjO5z3Cq0EEFldfu5vVIrBFUWjf0tzy9Hv
	mSCHBbDnj/4cXOyHsXDXqgYfLQfkD6C6DTmWRFz1+xsu0zfBqxrQras66nfqyvQ6kjuDaffIUFq
	uir328I/c
X-Received: by 2002:a17:90a:1596:b0:3b9:461a:788a with SMTP id 98e67ed59e1d1-3b9461a7c4fmr1224929a91.41.1797402080944;
        Tue, 15 Dec 2026 22:21:20 -0800 (PST)
Received: from localhost.localdomain ([2001:e68:82c4:9c00:d8:9b5:ffe9:bbe0])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm3903719b3a.34.2026.12.15.22.21.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 22:21:20 -0800 (PST)
From: Daniel Syauqi <syauqicode@gmail.com>
To: Jonathan Corbet <corbet@lwn.net>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/4] docs: kdoc: parse_data_structs: fix undefined name in exception messages
Date: Wed, 16 Dec 2026 14:21:09 +0800
Message-ID: <20261216062112.72213-2-syauqicode@gmail.com>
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

apply_exceptions() reports problems with the exceptions file as
"{name}:{ln}: ...", but name is a local variable of read_exceptions().
Since the two stages were split, any of these messages raises
NameError instead of being printed.

This also affects the warning for a replace rule whose symbol is not
found in the header. Instead of printing the warning and continuing,
parse-headers.py and the kernel-include Sphinx extension crash, for
example when a uAPI header stops defining a symbol that its
.rst.exceptions file still names.

Keep the exceptions file name on the parser and use it in
apply_exceptions().

Fixes: 9e4173432eec ("tools: docs: parse_data_structs: make process_exceptions two stages")
Signed-off-by: Daniel Syauqi <syauqicode@gmail.com>
---
 tools/lib/python/kdoc/parse_data_structs.py | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/tools/lib/python/kdoc/parse_data_structs.py b/tools/lib/python/kdoc/parse_data_structs.py
index 9941cd19032..7d10088d741 100755
--- a/tools/lib/python/kdoc/parse_data_structs.py
+++ b/tools/lib/python/kdoc/parse_data_structs.py
@@ -157,6 +157,7 @@ class ParseDataStructs:
         self.namespace = None
         self.ignore = []
         self.replace = []
+        self.exceptions_name = None
 
         for symbol_type in self.DEF_SYMBOL_TYPES:
             self.symbols[symbol_type] = {}
@@ -170,6 +171,7 @@ class ParseDataStructs:
             return
 
         name = os.path.basename(fname)
+        self.exceptions_name = name
 
         with open(fname, "r", encoding="utf-8", errors="backslashreplace") as f:
             for ln, line in enumerate(f):
@@ -204,6 +206,8 @@ class ParseDataStructs:
         Process exceptions file with rules to ignore or replace references.
         """
 
+        name = self.exceptions_name
+
         # Handle ignore rules
         for ln, c_type, symbol in self.ignore:
             if c_type not in self.DEF_SYMBOL_TYPES:
-- 
2.47.3

