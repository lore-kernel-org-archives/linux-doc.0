Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891859;
	b=CVcMt+tk9J/Ew9iActrnbLUpTzjOif3/dMW0dPqEkZu9MC3d9aUFGgvck6U0QVLl5Rq6
	 BtQ6LXqKHzQT2Kq8BsInN8iND/u53M282NMNumXyNRoauH7ceXot0xdckzfLi+TYBBLMX
	 m16kuwtC440jluqkXkmE/wUgJm5kDXIoGLFR23VMsHug30BpaSTWu0WigX93De74vBnzH
	 FC8KUn8aexb919W+9iZzRxtfDuFaU7xfpAPSC3s0oLvYUfsgHnh7IS4IJlDt7UiG2UpiP
	 UlY4o97XmxcJ/B+f1d6XV79P8JCiOVZL+BGPfmQYCuKh77Grv53KZYCxEXDvWROV4xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ucx1aGg+oUQRdjtm/exIQ8LW5nxW8b6xLDIObbG4ufg=;
	b=x1EkAaisz8DzNNDV61ZP5wRa+3Rm1TSqQFXvyaoY8iWdgOA15EgAJlKkrYqxCfRbPesl
	 xV8uH7VbEJuMLtIkhkhU4rZBM+AhpU/XLQIG2ZEXq2ywRP0QSpBb1Bp60Jzz5t2NQ2JJp
	 9/Y95sCVRR7etYsWCrIC9I4OrsdmQOIRIJEUW6EDgWkc/01EjZoCcuhSD8QG9q5Ov9K2g
	 vk3fhmaRaVik2Lt6bz0o+WrlN2h3KTAG9l9EetwzfNTmz+1+qT9obBgUv2myoWaK+z84E
	 BvlyzXmghm4ZyP74/zVtDT2n1n2RmRzL/lbHUf5M62xcsc1a1gfx+GsHrLL8MoietQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fJ+XEdiX;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FA73606A31D
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 08:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FA73606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fJ+XEdiX
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce170fb9dd4so1180848a12.1
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 00:37:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796891858; x=1797496658; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ucx1aGg+oUQRdjtm/exIQ8LW5nxW8b6xLDIObbG4ufg=;
        b=fJ+XEdiXJVjzOihtL4/Zman4R1YA8zJqy/kxpgcLSPRqRFIqmQs59PorwRXF0D8ifY
         PWdXbXe7j/36FLV/6r1ACF++ofsXro+4w/sTotm4VUSsOUxxe7ZxlowRQ5sFSeLUA/Vg
         jdL3DuBF3O2LHQ9gLNLfIYseT/vBi3H159YC1cCjj+CSC21WKPQVckkclbcOT7jyT0E4
         LgOcQXMVuH1RhFRkbXGJ3HC+tX8JfDcPELT0oIgdGhebabRww2Q8nPDkRZvEmwKlhcL3
         rebLYkhPt9RtPSyfQNGsilKs+GzDHi7aPUyj1+4nrAPqYOYoRNJoNIDTD58qF0Lt0/n2
         Z89g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891858; x=1797496658;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ucx1aGg+oUQRdjtm/exIQ8LW5nxW8b6xLDIObbG4ufg=;
        b=D1JHQDuva4A4wWAIq37cWhx7kgNPca9QOq56o1qvGLZhlC1ZDdPL03LGuFJ8jd9g6H
         Ji5ArKolHTtz9U2bUlcA6KnmsbK79RaOtt1a9MsDX1dH7ZpDULKJMcuZpy+RiezkSupd
         C5j2IApgt/vD5SqrMnHg1h1c5POaL1XhC5kGyPzDgVk7OqMshDa0zzDgmKHVC91Y+/qm
         KL1/LqnOH8EgSUHO8sqWNHAF+YlrG1/UkNWtmW05tnt3zUxjavQlPDPuB8mrC9bwJPH+
         /kktRlyHUlmnsVHcv52cMD39+rrav8BfKTYfh04TrnN4wO8eNxg1c4tYzYjw5mJZ1L/L
         mkEw==
X-Forwarded-Encrypted: i=1; AL+hErHdOa12uaqVSYHOXGjj/JFoV1Kv//ZPEPaGUpnI8s2oeWvIOtQMwGsRU2wFDuAF+uFewp4bBjckMrw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HRn/pL7k8jR6KjmXPcZngvjLVvOZXVLqL5CiV1HGzMwOC2Vz/
	a6FRslGiWJin1z+mW89n3zGr8+GvxbnHzntIVkX+V/kXmD6YFLxHnQUC++8am1Gfmyriig==
X-Gm-Gg: AZFdTZfKXar20nbbJRPGhxf1F/VOW5aYk97cdCk8GRPryvISUbHHmCQGgLHGJ7Oq4O6
	jOIfGV6pN+0l5GbGy+03u7nICacbgL36o7m0bPFQhhnAcnTQ0aFPZfxPclMJa97gYts0GEEkTBG
	7LUSEHd8Q3iqvRzw4MBfKvyKCTx+uGkU6kxb1CiLKhnmFnhFRtLXcJs6P2TcUPMFMXVLcG6A4nx
	+cRQP5Kios9na9rH1rjrOA3xiRIyZeeeiDigQ4jtmHFW0Z8C9ErZo9nvWBpQZtrBpAus4GJBihM
	+eAxhbIPKuxXF7JlxUmOc2L934B1z+PAHQVHmJ2YVwhyZDSWkobtFrFJGz+zu9R3iEXuBIVoIY5
	O3O7NvVsAfu6sRHOmPDMvG6qdUtvB8pq4BY0NADW2LY26H+okhXVRYz2beDSYT/wY4XSvRSKxfq
	GWzv8L5MuFdxFqx8e5ZxfViTmkIr+5/3WiaDmKCX1tTb97pvaZCZ+Vh1nSMZJNAzmjbxzWh+Ymc
	gcCVT1ptSD/G9j5QA0t0LfTTlTiTFomtcZ4J5kSfpqS9B8qC9B5aioylX8eYIPWtIF3XU8A0ZtF
	s0301BXAQtFduWV/m7TQ/sZ64Agshv2ZJg==
X-Received: by 2002:a05:6a21:497:b0:3e1:549d:eedb with SMTP id adf61e73a8af0-41c536cd643mr5925361637.0.1796891858359;
        Thu, 10 Dec 2026 00:37:38 -0800 (PST)
Received: from dreamer-R7000P ([52.141.46.75])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17473f884sm3034572a12.20.2026.12.10.00.37.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:37:37 -0800 (PST)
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
Subject: [PATCH bpf-next v3 0/2] libbpf: Fix CO-RE integer type matching
Date: Thu, 10 Dec 2026 16:37:22 +0800
Message-ID: <20261210083724.1489-1-denghaowen59@gmail.com>
X-Mailer: git-send-email 2.56.0.windows.4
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

This series lets CO-RE match equal-sized integer types with the same
signedness across compiler spelling differences. For plain char, whose
signedness can vary with compiler flags, it requires equal sizes and
plain char on both sides.

Changes since v2:
- Handle integers before the general type name check, as Andrii
  suggested.
- Limit the signedness exception to plain char. Plain char matches
  neither signed char nor unsigned char.
- Extend the kernel CO-RE selftest to check both explicit char types
  against task_struct::comm.
- Rebase onto bpf-next.

Tested in an x86-64 QEMU guest with Clang/LLVM 20:

  ./test_progs -t core_reloc,core_reloc_btfgen

With the v2 matcher and the v3 tests, core_reloc/kernel failed because
unsigned char matched the kernel's plain char. With the v3 matcher,
3 tests and 158 subtests passed, 16 were skipped, and none failed.

Codex assisted with implementing the proposed matching rule, extending
the kernel selftest, and running the regression checks.

v2: https://lore.kernel.org/bpf/20261204065906.1256-1-denghaowen59@gmail.com/
v2 discussion: https://lore.kernel.org/bpf/CAH8Ge91mRo-jSJ4LEg4vs_UwPiwVUX4vQWk2xhizSHpbt8pP%2BQ%40mail.gmail.com/

Haowen Deng (2):
  libbpf: Fix integer matching in CO-RE relocations
  selftests/bpf: Cover CO-RE integer type differences

 Documentation/bpf/llvm_reloc.rst              |  4 +-
 tools/lib/bpf/relo_core.c                     | 42 ++++++++++++-------
 .../selftests/bpf/prog_tests/core_reloc.c     |  2 +
 .../selftests/bpf/progs/core_reloc_types.h    |  4 +-
 .../bpf/progs/test_core_reloc_kernel.c        | 15 +++++++
 5 files changed, 49 insertions(+), 18 deletions(-)


base-commit: a1cee05b9e57ac871fbc20ff7dfc093b22b9923f
