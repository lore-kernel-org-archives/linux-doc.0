Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952830;
	b=2pEGk5mCMHwLhZiq80FdYkKXDYleeKTk0u9mFcLalbMF8LibNElHD8bMR86mpP4FYElN
	 lFdusLylISsbOuUPYDrezUJ3ZfH0gd7vE+W4vC5Yf5cB9utRbb8m+B0PosOQBHV4CXpc6
	 Qm4TItMehnbYfPwPTazwsnIBD26hE2k3TmwjDdNq79V/01hf4njCSY/iR2fpGF+OwwSnY
	 Qe9A5j8Dn07qCT5/8lhjT4oeXIG2zmYPnMV2vmUdXSsG4FiAjxIHe+s0Ls+2ouZtYfo8P
	 aotcM0fp5xfvdFHljP2kqD4g13Mt76QpaCmwtSerYNflUF78cRfy/5P761xOuFKmPiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=A0fdAMKq1h/hDvYBbGi/4o1CzLWnLJDh8W8gB9lINds=;
	b=hRWvd9uuaGOUqvjWRDXQcsL4ofzDER5+rJNV6D758dvDVBvRTZHecSoc+TAT6hLXevAa
	 Ns9TQfSVL0vj8kYlcW3pa3egvJ92isb1m9SJp/k1qVEreJdteYQyvqTfgQUcsBJSt8T0c
	 VgZ466itioEY0fVpxqRGpluWmPvzIFKneVw/J2fnwfSx3wSa6lzl3wNKqBOAxnkeIifEE
	 mtCCduXWH9DBF/WCGSVDDfQVP/yivtZ4GAXc04kJPr8YjDJWtQDJe7Gv7N3i8pH0/mkPU
	 KJiKBxRgGDTfxih8SzqZ3obI9/K7N5lZDh1s3IVmuZzJNaIa5wI0/eDznDwMrkSPF6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aPtIFT4v;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33D8C606A69C
	for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 11:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33D8C606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aPtIFT4v
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c506187deb9so156151466b.2
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 03:47:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795952827; x=1796557627; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=A0fdAMKq1h/hDvYBbGi/4o1CzLWnLJDh8W8gB9lINds=;
        b=aPtIFT4v8EudMnsDAqsBZDz00f3WRODuQqHvSEzlFiYMolIK4DKZmeQrfxqpIWbgiy
         NcmkQAkOyA5lLTD67lpVzdUrh0I6l/ZpOaOAQWwE232pffOTXmYSQDiZ3ErEdzzqYrds
         +ucyH8DZm75DBWxty1Og14Qt5x6tnZz0DiBjQl/9BzGK4iZNY/sthkfpOGYWET+Yg/QI
         NTNuw6MXSLrQinGhCIOv+13jWc9aIhRjmBI2lXi2zh/6NbKRGepnN2F7gMJbTqADdtjf
         pd9WKtbjZlCnLtIDuLq3JlpLG8bukgh0Y+ualYRYjzh05YjUZHt2Y3G7rVC9rsEPTCWt
         d32g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952827; x=1796557627;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A0fdAMKq1h/hDvYBbGi/4o1CzLWnLJDh8W8gB9lINds=;
        b=CaRjWH4gZ6+d6jl33TFoXDyLs6yuXAevtuphaBMIExGKv3f1sOw9BOMgXwZOaHWkjh
         hXS1xuSoD1EFiSjgt1ja+RpBMqAp+3JJj/DR+sBnYXgwoGQsWyjaYN6V0qNK83sofCTz
         FtOrI+0HdNHN+o4CzgNMdB0gIiyoH64dzLyDrKU6sWpBJEtdgFoUy7jVTWnEcnRAITH2
         evsXaCOxSHhMN23RK4MRqG3dr/TaETrJOakzbvsdwKR2iPNNjNyfB7rKHDoE4e4v+00e
         7Xc6hjH0iUjekEqsQFRPO6K3p725nCB/o3g5EXDGoSL/6FBgGPoB9xyVMLgeUCYQCtxG
         +glg==
X-Gm-Message-State: APuU4Z/INOJblGaQs2M6LIMyi2riq7uNNaNpkSG9eEVohn69RcX4c8zm
	H6YinAjsVj6/hFVV8TJvpJwxxLJgFh4dpXWc9qDkLopiQ9lZE56dpka8XTTNl4s9ICI=
X-Gm-Gg: AZFdTZetq3EdEUDf0/KDW8RkBzEYkHc+aT7o4wZ82HHjbzVVj7rlGMikoxbUZQfzxaA
	flvoTLvHgOw6DMR0mfW0Q//mE8M6lZDDqzzEeLXM2e6XpnQC1Ypd6Tfu5iGjbuYm5wT09bQOpZj
	N1RqugSnCgHVZ/zM1sb9Sb3mqIdEAY5Tkuk/0b/939fdtNsbuxmleWD8LRYGGzxq5p55cO7yG0H
	rR+YyergFnIFH7bWkh4xBkjCVwrGMl71Xb7omJTi0VMNx8Di7DJCRV0uwvMYeLlAW7FCl+tp6my
	RKelLvl8YJAdUdv3bFeEZCs2gTYNUUhMvxfkP57He818Azntx8BXOTHg3Qc4ikhLZ9O74qTDEyz
	Q70sgcMCl9GE0ipvSmRqthZZ6DIAym+i78LB8WpaoXpDWR2RN2JB/fjuGju9mdVdtTUPADm+9p2
	0hRKuQp40gIECfjawovh/A2g1+tKWMwtW7kCW1Pja5NyTnfBwC+21pe0b616x6rSqw7TrBux+p2
	HFtaIRORv+gc9dNsvNPi1MGk7y+HYbYIU0cKeyaEtHQrhPvLHqHGQYlhM46eCoVFvrQppCkgSb0
	C77cN2QOj7Rospu6U70VA0UcNAEcro6lvvZ4XEQELb/nuoDIo7Ai+oSTJtlMmhiXlcRwykdSsUp
	Dt4nmjMyvrad19AZl
X-Received: by 2002:a17:906:26c5:b0:c51:3b84:6fb8 with SMTP id a640c23a62f3a-c513b84886cmr2144833166b.4.1795952827283;
        Sun, 29 Nov 2026 03:47:07 -0800 (PST)
Received: from Nuel20.localdomain ([105.117.21.47])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc73d3sm1045424866b.64.2026.11.29.03.47.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:47:06 -0800 (PST)
From: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
To: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org
Cc: corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	mchehab@kernel.org,
	aleksander.lobakin@intel.com,
	aleksandr.loktionov@intel.com,
	tudor.ambarus@linaro.org,
	bvanassche@acm.org,
	takano32@gmail.com,
	Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
Subject: [PATCH v3] docs: kdoc: fix struct_group_tagged() parsing regression
Date: Sun, 29 Nov 2026 12:46:57 +0100
Message-ID: <20261129114700.12614-1-emmaonana18@gmail.com>
X-Mailer: git-send-email 2.43.0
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

kernel-doc reports struct_group_tagged() members as excess because
the macro transformation rewrites it to an anonymous struct and drops their
member names.

Keep the tag and member name when transforming struct_group_tagged(). The
nested members are then recorded as names such as fast.order; accept the
existing unqualified @order documentation tag during validation.

Add a regression test based on struct page_pool_params.

Reported-by: Randy Dunlap <rdunlap@infradead.org>
Link: https://lore.kernel.org/all/0cf8ea5f-418f-45f0-907c-3d1ed4f03e9f@infradead.org/
Fixes: 2f07ddbd5793 ("docs: xforms_lists: better evaluate struct_group macros")
Assisted-by: LLM
Tested-by: TAKANO Mitsuhiro <takano32@gmail.com>
Signed-off-by: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>

---
 tools/lib/python/kdoc/kdoc_parser.py  |  4 ++-
 tools/lib/python/kdoc/xforms_lists.py |  2 +-
 tools/unittests/test_kdoc_parser.py   | 37 +++++++++++++++++++++++++++
 3 files changed, 41 insertions(+), 2 deletions(-)

diff --git a/tools/lib/python/kdoc/kdoc_parser.py b/tools/lib/python/kdoc/kdoc_parser.py
index 80d4245acd172..54b4b7bb32de4 100644
--- a/tools/lib/python/kdoc/kdoc_parser.py
+++ b/tools/lib/python/kdoc/kdoc_parser.py
@@ -635,7 +635,9 @@ class KernelDoc:
                 continue
             if param_name.startswith("{unnamed_"):
                 continue
-            if param_name in self.entry.parameterlist:
+            if param_name in self.entry.parameterlist or \
+               any(actual.endswith('.' + param_name)
+                   for actual in self.entry.parameterlist):
                 continue
 
             hint = self.get_suggestions_hint(param_name, self.entry.parameterlist)
diff --git a/tools/lib/python/kdoc/xforms_lists.py b/tools/lib/python/kdoc/xforms_lists.py
index db23fb650ea85..a4c5b111d191f 100644
--- a/tools/lib/python/kdoc/xforms_lists.py
+++ b/tools/lib/python/kdoc/xforms_lists.py
@@ -62,7 +62,7 @@ class CTransforms:
         #
         (CMatch("struct_group"), r"struct { \2+ };"),
         (CMatch("struct_group_attr"), r"struct { \3+ };"),
-        (CMatch("struct_group_tagged"), r"struct { \3+ };"),
+        (CMatch("struct_group_tagged"), r"struct \1 { \3+ } \2;"),
         (CMatch("__struct_group"), r"struct { \4+ };"),
         (CMatch("context_lock_struct"), r"struct \1"),
     ]
diff --git a/tools/unittests/test_kdoc_parser.py b/tools/unittests/test_kdoc_parser.py
index 4baa78ca02b3f..d31967262d639 100755
--- a/tools/unittests/test_kdoc_parser.py
+++ b/tools/unittests/test_kdoc_parser.py
@@ -444,6 +444,43 @@ class TestContextLockStruct(GenerateKdocItem):
         self.assertEqual(entries[0].name, "debugfs_cancellation")
         self.assertEqual(entries[0].warnings, [])
 
+
+class TestStructGroupTagged(GenerateKdocItem):
+    def test_nested_struct_group_tagged_members(self):
+        source = """
+            /**
+             * struct page_pool_params - page pool parameters
+             * @fast: Fast path parameters.
+             * @order: Order of pages.
+             * @pool_size: Number of pages.
+             * @slow: Slow path parameters.
+             * @netdev: Net device pointer.
+             * @queue_idx: Queue index.
+             * @flags: Flags.
+             */
+            struct page_pool_params {
+                struct_group_tagged(page_pool_params_fast, fast,
+                                    unsigned int order;
+                                    unsigned int pool_size;
+                );
+                struct_group_tagged(page_pool_params_slow, slow,
+                                    struct net_device *netdev;
+                                    unsigned int queue_idx;
+                                    unsigned int flags;
+                );
+            };
+        """
+
+        kernel_doc = KernelDoc(self.config, "test.c", self.xforms)
+        patcher = patch('builtins.open', new_callable=mock_open,
+                        read_data=dedent(source))
+        with patcher:
+            _, entries = kernel_doc.parse_kdoc()
+
+        self.assertEqual(len(entries), 1)
+        self.assertEqual(entries[0].warnings, [])
+
+
 #
 # Class and logic to create dynamic tests from YAML
 #

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.43.0

