Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891873;
	b=bNz8jOuwlc+puLcGDux2DAuB2u6qILwoVUp3mo2Nv3juKU/AB0QGCk3eREYamvEw3bBc
	 8zSQzusj+MtT8Uz4PV3DHk4s5D0IWKqintK2TswjYsdnQIPMHHl++/A+27v65x9wF1FmT
	 0OQ9wggiJZSQ6Zpx/vDMpWwmILduR0+Db8sUl0UQlgIvy82/D7p9o2U/EFW1uqx79Kx04
	 o8ZuzjUemXOOIWoEsmQEO0xIiw4CjC+jzbFdLfvf4IUa3zwFKVdLQuO0TyZOCnF/N+8Or
	 F4rwymtw4lilnmJoK/DPFg+VXJBZYClNb0O1r4JmwD3X3V/bOyD2fP7FVHBT0AX/7Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HytrLDcBbdzeEbxbMbc2UcMA/0ajYeKQ5GYKVPmj/h4=;
	b=ILRsetbDolYlhlItDEKpO8sbeBfxd/amRgrTAMVqgZ/rDWHlvXEBBintKN29WbDf+bt1
	 wGv0ClxMprUtS32L2vFPN4hjZyu1YBj4b5VquvtcQaR079oXB3b2Ea0y2tXv3DKnfj+/l
	 v3pi/OQyiuofC560JooVG3fwvFfvTD2MxLv1bZmcckFQIFeNV97oqkcnNQHAtgUGcwS3j
	 Ft1lu3eX+aCD5ijSdg8zno5V5T98HyAt4ef8QVW1kFS0z12BJ2UTP5Twjuk6Dx1aRehvl
	 XEyZgQvH+YamRKQLScuygcj/YXCp+4IShXy8wTcGauAbMNreXgdHHzXjYs85Pp2hcog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IwFd7l44;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD028606A334
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 08:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD028606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IwFd7l44
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce1525052a1so860967a12.2
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 00:37:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796891872; x=1797496672; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HytrLDcBbdzeEbxbMbc2UcMA/0ajYeKQ5GYKVPmj/h4=;
        b=IwFd7l44d7g2sBdWCnIp+GMkOqOyLK/sJRHiIr4dA5PJq0BMs39h4qhqsx63W2FY2q
         gkZnsVlDKeYHOvfR/D+ZHqyge7ruRY2Lu47HAwseSoG0UVJ8EjNytBoBhlhxsQevTNJ5
         xrFrRfceSxl6rdtABVFBfy3e4blxl/6YxavykTXuTdmOFSPG5MmqVg+m84Lz+e/kDhsr
         v5LNQlMl9eogwNkQp6ZaWIi6Sg03XzyYqS3Kkd5mA/Rbi6KM588HwlnJFQEnI4QyJ1Jw
         Wcs0Rq/KbIYc0e+c6s6fj8PSAe+eNM4rFI5b/jcseaP4NceCZYJ7LIIp5M0abEuGQsuH
         l8uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891872; x=1797496672;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HytrLDcBbdzeEbxbMbc2UcMA/0ajYeKQ5GYKVPmj/h4=;
        b=QTI+ytVjS9Fn5y2NfJHvYU5lfKrNBSnB2HGd6QqCzsCBJyfCf9ZBJnFPSg1GvPBim2
         9oOwEx7ZjuuD/h0z+22RUGC0LBeTxxKTnuAosRuKTiDTVqXGaaRVWvp/U1Q2czsRVqwP
         PDfxnJI+YsIAmzfE3o4JGK2v198K38vj3Bv+NfaPogB0I7HipY23HT/AmCTBZWBRYOaT
         v5xCwQ9hQoxkhqeQbC/AK97qZNXmk0Tw8e1bIw3HIKCJXXJD3lpPPSgFF7ECvh+mGHu0
         fSKorOTnzjr0nXkPqIxaw8tM1/OWSAwC5ajVRixqprVuvHle4eA+k0meLDljKfKOC9NV
         wodA==
X-Forwarded-Encrypted: i=1; AL+hErFNz2ZAyxCi/nQA+sFf0zVLiKA77KyjEFTOEC0At+APHEA/GcwYbOAf3mmp9Q+AkDjkqdFbRIzOGiA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/oRxIOEI99ueOzc2Fut/HuZjcaw/lHCKi72/R+0gkeQFiRPBVD
	Y0R4ad2ILtBQ4Fz8qN0xVUko4Z2lURUYAIuPS+wbMm6NdUmisdFYJbB/
X-Gm-Gg: AZFdTZeLdX8fVsvATL7eKJ7l3CNFc568XhGuZ2EbeloqQX13o8uVkQRuYyw4e3cK1Rh
	Ge0vf4DJAXPjSss8NQCPmJnqJq0OvjM1SfnzoXSEnvr6YCM/7abnuLHYRkeHpcEblIkdqRBhqQO
	rN8XZcZ/PMJY9ZdPBg9EpI1u3Sung/oqj9Sgz7GKFzP3ONtQE9h5MwHw0mlG+Ygo4DyHtzIS/nd
	0hBtzzjx+cWPoHYc2I0dGsTBYjFTAxVofpxD+XxKJ03GWUewNflzj1FUd3wanoQR5OvyevhoBl+
	TX/KjRkqXMEyLbQNMTGHPmPbenGm41rQjbCGfIT6pZNCK9kOc1gpODO96vCjHwJhEMdeMVvaoWO
	0o5Pa2+F3s4yPeQRuedCo0tVDrwXKC7BtYPChYtLDLrjSUKiDB7kBXakTVwes7Rm7ZlJbnR6o6o
	6+ixpH2AXhTHdE5001xtDbRbolZXJMOYpl/EcrVceXj0fhMPBVGNyDPwIJFmC6DvDnSZ3qDoS/5
	qgG8pBVVGo+WTVbiaU4IPxHgUTH56v/2SRio2lVNhvkkXEhR3C8G/fG/aZJH+M61A9ZybR35izy
	VB934Fr9a3U9TTQ4VObLL+DZcv5dd4Y5cnM=
X-Received: by 2002:a05:6a21:e01a:b0:41c:2370:1961 with SMTP id adf61e73a8af0-41c5c0c5eb8mr4309410637.75.1796891871915;
        Thu, 10 Dec 2026 00:37:51 -0800 (PST)
Received: from dreamer-R7000P ([52.141.46.75])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17473f884sm3034572a12.20.2026.12.10.00.37.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:37:51 -0800 (PST)
From: Haowen Deng <denghaowen59@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next v3 1/2] libbpf: Fix integer matching in CO-RE relocations
Date: Thu, 10 Dec 2026 16:37:23 +0800
Message-ID: <20261210083724.1489-2-denghaowen59@gmail.com>
X-Mailer: git-send-email 2.56.0.windows.4
In-Reply-To: <20261210083724.1489-1-denghaowen59@gmail.com>
References: <20261210083724.1489-1-denghaowen59@gmail.com>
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

Clang and GCC can give the same integer type different BTF names. For
example, an unsigned short parameter can appear as "short unsigned int"
in GCC BTF and "unsigned short" in Clang BTF. Matching the names before
checking the integer representation rejects these equivalent types.

Match integers before the general name check. Require equal sizes, then
compare signedness unless either type is plain char. The kernel builds
with -funsigned-char while BPF programs can encode plain char as signed,
so allow two plain char types to match regardless of signedness. Keep
signed char and unsigned char distinct from plain char.

Codex assisted with implementing the proposed matching rule and
validating it with the CO-RE selftests.

Fixes: ec6209c8d42f ("bpf, libbpf: Add type match support")
Closes: https://github.com/libbpf/libbpf/issues/995
Closes: https://github.com/libbpf/libbpf/issues/996
Suggested-by: Alexei Starovoitov <ast@kernel.org>
Suggested-by: Andrii Nakryiko <andrii@kernel.org>
Signed-off-by: Haowen Deng <denghaowen59@gmail.com>
---
 Documentation/bpf/llvm_reloc.rst |  4 ++-
 tools/lib/bpf/relo_core.c        | 42 ++++++++++++++++++++------------
 2 files changed, 29 insertions(+), 17 deletions(-)

diff --git a/Documentation/bpf/llvm_reloc.rst b/Documentation/bpf/llvm_reloc.rst
index 44188e219..d83669029 100644
--- a/Documentation/bpf/llvm_reloc.rst
+++ b/Documentation/bpf/llvm_reloc.rst
@@ -323,7 +323,9 @@ Notes:
 * The ``BPF_CORE_TYPE_MATCHES`` queries matching relation, defined as
   follows:
 
-  * for integers: types match if size and signedness match;
+  * for integers: sizes must match. Plain ``char`` only matches plain
+    ``char``, regardless of signedness. All other integer types match
+    if their signedness matches;
   * for arrays & pointers: target types are recursively matched;
   * for structs & unions:
 
diff --git a/tools/lib/bpf/relo_core.c b/tools/lib/bpf/relo_core.c
index b54227faf..166aaf221 100644
--- a/tools/lib/bpf/relo_core.c
+++ b/tools/lib/bpf/relo_core.c
@@ -1550,7 +1550,9 @@ static int bpf_core_composites_match(const struct btf *local_btf, const struct b
  *     enum64 (see below)
  * Then, depending on type:
  * - integers:
- *   - match if size and signedness match
+ *   - sizes must match
+ *   - if either type is plain char, both must be plain char
+ *   - otherwise signedness must match
  * - arrays & pointers:
  *   - target types are recursively matched
  * - structs & unions:
@@ -1585,6 +1587,29 @@ int __bpf_core_types_match(const struct btf *local_btf, __u32 local_id, const st
 	if (!local_t || !targ_t)
 		return -EINVAL;
 
+	local_k = btf_kind(local_t);
+	targ_k = btf_kind(targ_t);
+
+	if (local_k == BTF_KIND_INT) {
+		const char *local_name, *targ_name;
+		bool local_char, targ_char;
+
+		if (targ_k != BTF_KIND_INT || local_t->size != targ_t->size)
+			return 0;
+
+		local_name = btf__name_by_offset(local_btf, local_t->name_off);
+		targ_name = btf__name_by_offset(targ_btf, targ_t->name_off);
+		local_char = local_name && strcmp(local_name, "char") == 0;
+		targ_char = targ_name && strcmp(targ_name, "char") == 0;
+
+		/* The signedness of plain char depends on compiler flags. */
+		if (local_char || targ_char)
+			return local_char && targ_char;
+
+		return (btf_int_encoding(local_t) & BTF_INT_SIGNED) ==
+		       (btf_int_encoding(targ_t) & BTF_INT_SIGNED);
+	}
+
 	/* While the name check happens after typedefs are skipped, root-level
 	 * typedefs would still be name-matched as that's the contract with
 	 * callers.
@@ -1592,9 +1617,6 @@ int __bpf_core_types_match(const struct btf *local_btf, __u32 local_id, const st
 	if (!bpf_core_names_match(local_btf, local_t->name_off, targ_btf, targ_t->name_off))
 		return 0;
 
-	local_k = btf_kind(local_t);
-	targ_k = btf_kind(targ_t);
-
 	switch (local_k) {
 	case BTF_KIND_UNKN:
 		return local_k == targ_k;
@@ -1643,18 +1665,6 @@ int __bpf_core_types_match(const struct btf *local_btf, __u32 local_id, const st
 			return bpf_core_composites_match(local_btf, local_t, targ_btf, targ_t,
 							 behind_ptr, level);
 		}
-	case BTF_KIND_INT: {
-		__u8 local_sgn;
-		__u8 targ_sgn;
-
-		if (local_k != targ_k)
-			return 0;
-
-		local_sgn = btf_int_encoding(local_t) & BTF_INT_SIGNED;
-		targ_sgn = btf_int_encoding(targ_t) & BTF_INT_SIGNED;
-
-		return local_t->size == targ_t->size && local_sgn == targ_sgn;
-	}
 	case BTF_KIND_PTR:
 		if (local_k != targ_k)
 			return 0;
