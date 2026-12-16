Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402087;
	b=fqmplrqnd9vY66z36eYR5nodWczbUE0DAz+Lnzs/04qio4dzxCzdqENsXrzuZrNSdyez
	 elVtxURPqXpAC88ILRhk7O4aCl+2LLgcA5gcQtrCmPq1u5SHWvqNyHtixfcWwtRo/7cnT
	 tvvwThrmdsEAltodfSRrtKk7xrnoYnTmiRwQSmv3j4nj1DKw+iI/xlYnmzboq9sQCoROa
	 deA0dUdJXIuNuGOQh1f+DwZ3RrvnAz3EJcO4QwUVCZVJ8z3uHTAo0HRS3dgUD6+8zhR+c
	 7Ohd6t7PvqRk51Ir+Ksnl3kjN/JqkTpmHkgXp3U1QJhmo0psl8iG3OosAsmsKPy2z6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tLkdXDeNkgeVTHWHAoThjfDF9y6ix/zQFJ3eU9cUXGY=;
	b=kpOB51Cm9Z3dvbZd+6uDNL4sa36ZhSJ4WBD9ifVAA0SjAe3s1bn/1awnpcDMXdW2ugPD
	 2JpH1ENPPL1/rDnOkBDmhI7+hqXI/O2QeBAXXyfXD8q+c1GCTKF80f/9kSNDIOdEB+6Zm
	 DMMHNo+kPkulKdJQnZ3G5PhsfN2YgoHSbhLY313g+/JCO3BjKEB3IZ17qSs21i+g/xxu0
	 Siv8kBH3sSWFmzFN90YWetAYXvfu1kuTnOxMyPCz2fVxAN4+79ckzp3axSVaXbc9VNQaC
	 iXnzBdH9DmTRoICSwLR7bpFmcbe/s/GVjVpkCMw34AtUMXyBtPBEwBHhQhnb5FXTC2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=coY86PZ6;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E52EF606A333
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 06:21:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E52EF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=coY86PZ6
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e0efd1bd5aso743355b3a.3
        for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 22:21:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797402086; x=1798006886; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tLkdXDeNkgeVTHWHAoThjfDF9y6ix/zQFJ3eU9cUXGY=;
        b=coY86PZ6eFXhrIclbTxIeLiBamBkej8/JszhEtgNekA51p9L8Urhy+MHTX1EbwruGG
         vQB9UQOOCLdZ/ah85vkpuk9BzN+KFdbYwN7XuL3LQuM82c7ShDVnZZyNbFAWUKsxv2th
         xhQrGVnNWvOAOuRwH9xcGaabhpiKW5W/lJrg2sJt3ItLUDvCJ8HIcp0FGIR1dDU2YXOH
         +8Hh7+P+KaU53S4ZGwct80jUdJMW4Bv33HcQt58eHYB6dNQlcFJzYH6KWDtqgnCUH+KR
         BY1qppyYnfuMPBsQSZiPIpz8FrV4YTgEfa4zQVIGUAiRtVmGcSIBVSy1fXcETwSYO+06
         wySA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797402086; x=1798006886;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tLkdXDeNkgeVTHWHAoThjfDF9y6ix/zQFJ3eU9cUXGY=;
        b=uROB/ReFvXLR2QmZt5O1jLFRKh3noxnplDp6ENXwhMDF7zN2VJK2vWanlYLkiVS2+v
         deZ/6MD9oF5WBMbs3HM9bdML2QYb4CXeY5J+MOfGDStEzgHQjSC0tsZMfPm4JAxYBg4+
         5jWfUFCKBE9gHIOSDcC1l05uFP97r1OgQAcNwtyajMzWah0rsrqxu0qo3Z9ukBcdldqY
         BXejh1tUmpsK/lyfrpJTTfXXXVQofa6ONlRHTTIK01vX+e5s/gcliTE8BcqIVyUrk7RH
         Bj5xe+lb1B98d2D1DiwMYdlTMnw1gf+pd//5Y6RlsOXW5pxl32MWWOrTr3HGwjbCJUlX
         YLWA==
X-Forwarded-Encrypted: i=1; AL+hErHXfEVhRpvuBzT8U5ohDw/hHtn+P4Gee3MKNYn+T7wMTHhxOGU/LyfSWamjru2HXbTwH5X6UVnQOmg=@vger.kernel.org
X-Gm-Message-State: AB4q+uECJVXr1MJESNHBUZqYIFqi9K5R+kGNNHKQ65ZZVYZ3IVQieOvZ
	mhBkTeLgtvVpKZBneJWC5ZnzSVwquah2u/mxO8g9Or86byk6GYAVoMfTMUS34A==
X-Gm-Gg: AZFdTZc3dbhD9cGFuWIa1vLm5xhAonMMmmVHrdt99kVyFFuF1vvFvCet/v0MKFPd11Q
	FV8jVDdbgbnWlcu79Rdt3BpvcRqj18l9xwtH2l3vLnxuZ1k7gm+6cOvWKpuOp729XTbVCL7JiMe
	hutNKu1XY2adj3UYXzzwniwUUwdm1G3FTtHLqmIuxCt3wm80LkgBxY5TpRgLLVCkP4BqLZWNjOM
	FtzyftDI+1GStObHdt51Yyrhjnu3SiKqz0b2R2Ho+QRG9XbT97aIOwk5AHg/VrmmFG5ZSLloDTr
	P7vlbPySYOLO9dAl716CNXncnub+QBsDifWnm55Fa5VsuI4uB2pzesPFOT+o3yW2Db1eSk7H3Ae
	u9e8Bv0Ep0gzEdxEnSmssSRRsB3ow6/79ctIx7Ia37QBDjFaFYsDmd8M9HeY57S6+Z7t6qR9Ch5
	reGQLMI+TgTz2+nldJj2xVf/m0jMfyzrNXWH5th6wjzfCRneVN9jReKTYkIdKUqzsz8CTyd93hT
	HSO7lpObNHPqwumCjrqKYlTp6cUPk7D/RDDajLQmHny4bRttYrQx0Ix3FDeBOA1MkcGqPEsBJjw
	zdj6GkKSkyCeANpqef5I2OCcyNVt0zFFntLVQMGEV4gE7meCOJUV0f8Ci7/n6OviHjKvzkBbdMi
	yGAuyAmFm
X-Received: by 2002:a05:6a00:4b4f:b0:8e0:e493:ca26 with SMTP id d2e1a72fcca58-8f08a4355a6mr1093365b3a.4.1797402086183;
        Tue, 15 Dec 2026 22:21:26 -0800 (PST)
Received: from localhost.localdomain ([2001:e68:82c4:9c00:d8:9b5:ffe9:bbe0])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm3903719b3a.34.2026.12.15.22.21.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 22:21:25 -0800 (PST)
From: Daniel Syauqi <syauqicode@gmail.com>
To: Jonathan Corbet <corbet@lwn.net>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/4] unittests: test_cmatch: drop incomplete duplicate test_struct_kcov
Date: Wed, 16 Dec 2026 14:21:11 +0800
Message-ID: <20261216062112.72213-4-syauqicode@gmail.com>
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

TestSubWithLocalXforms defines test_struct_kcov() twice. The first
definition has an empty docstring and an empty expected result, and
the second definition replaces it when the class is created, so it
never runs.

Remove the incomplete copy. The remaining test covers the same struct
with the expected output.

Fixes: c22aa12c766f ("unittests: test_cmatch: add tests for sub()")
Signed-off-by: Daniel Syauqi <syauqicode@gmail.com>
---
 tools/unittests/test_cmatch.py | 23 -----------------------
 1 file changed, 23 deletions(-)

diff --git a/tools/unittests/test_cmatch.py b/tools/unittests/test_cmatch.py
index 02d63a51c05..2589a1890c4 100755
--- a/tools/unittests/test_cmatch.py
+++ b/tools/unittests/test_cmatch.py
@@ -681,29 +681,6 @@ class TestSubWithLocalXforms(TestCaseDiff):
         result = self.apply_transforms("struct", line)
         self.assertLogicallyEqual(result, expected)
 
-    def test_struct_kcov(self):
-        """
-        """
-        line = """
-            struct kcov {
-                refcount_t              refcount;
-                spinlock_t              lock;
-                enum kcov_mode          mode __guarded_by(&lock);
-                unsigned int            size __guarded_by(&lock);
-                void                    *area __guarded_by(&lock);
-                struct task_struct      *t __guarded_by(&lock);
-                bool                    remote;
-                unsigned int            remote_size;
-                int                     sequence;
-            };
-        """
-        expected = """
-        """
-
-        result = self.apply_transforms("struct", line)
-        self.assertLogicallyEqual(result, expected)
-
-
     def test_struct_kcov(self):
         """
         Test a struct from kernel/kcov.c.
-- 
2.47.3

