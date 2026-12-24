Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102731;
	b=4JMfhZh3IU2TppKDb2g6OlZ+rKRvHWOFAOxHv/wvfz52GLZs1wnQuZMyR4aSCcWnU8X8
	 VWwBMItDGRCESXVxxBUQXYpBfO804b9eOl7J4MG8L+mFyQR5GU2G0BhynsC7IOY+4FnfR
	 4iTZAhp6RlESI76vLn9/mMjtIt/UAeVVnFhBsrMnyLdwa4ygdgMjfHX7upX1LZgVlL37V
	 kJjkK1yuo/M2oPlR9bzRSbUhjQCnk3cW2kGYFRXb5SOuWlpWW1wgcgML9HVb4qMU64Enl
	 5alAZMUbqr1wCkKukxgBcT7ibL+kYvuTjeFzJKiJ7wrBx0UQqtSKZIreOS3ry+Op6pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=hIyTetOK/3Hjz2CiMDenH9zDnFNcGBQD/nR5NNwqtf0=;
	b=FDaIJeQve5aw9WzSnilbzuBxr1qnOIx4nPS6TEr0kMb4GoPe+7pO17kFYCF8RV+0SNCB
	 KX04JE7eAtB5kunALAg75FWZVcZHX382UY2H7+hD4M1Uap1CRE9LK+ePZUuO0NKEyURc7
	 gOiqdJIGSf8auEFvc5MD4U94VNF/eotrFf5qz/4yLW1MP2QzdQGZGUk5PK//S6q84HBCB
	 Rb5jLpE5tt0yI2jAmzSydAHGARj2t1QlhY3zZz1Rdev1CvXNIJ5IRcW60hdi0BbjR0C4r
	 3YE2eUBKY/POLYeL5LDwB8oSpkDCSPLZ6CnOlGpTrxC8MTZToUJOj3a6iRGJBk1JRNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=lsEX68xX;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B937C606A320
	for <linux-doc@vger.kernel.org>; Thu, 24 Dec 2026 08:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B937C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=lsEX68xX
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38adbe81e8dso3359584eec.1
        for <linux-doc@vger.kernel.org>; Thu, 24 Dec 2026 00:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798102730; x=1798707530; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hIyTetOK/3Hjz2CiMDenH9zDnFNcGBQD/nR5NNwqtf0=;
        b=lsEX68xX8iZFjxEbDbWaNxF/2P06c3zSo/JgIBRa4bbgSYzMI63E8ToZWS25qc0ARq
         EfEGHL1+2zDaehlJcN9JJ6LDYIV1pfD6XRN2oF+jEiLRE4/T16yxDgLldn7YXhfhhA03
         q3A2KC7z3rTJmfkjOzPZ3wYAcSCRouzcBpFRZQlSb++FYesc7/9159oRyYVeMT0urQK3
         MfrMwApRTGRJM7p22I1fCGQpovmrg9GFiJpKZJ4ysZB549pvZwaGK/kv+I0BttNql5Sm
         /r3Ixztkk51/9P6pPo/iGEMemngb0Dq8+y4/BcMJx8PcaLSqU9qJ8COKTqaXpV5+2hkA
         p79w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798102730; x=1798707530;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hIyTetOK/3Hjz2CiMDenH9zDnFNcGBQD/nR5NNwqtf0=;
        b=Hp0qD44Vug1lEd8RwwftIvQwXPCe2tXJtJpdWrhjDmV8dZHnfp3W6LMa50Az0QNT1A
         kmqRMHr+QIJlBEqIA85nD6OxNZOPzvzRiaVU2lf0/0YE4DUDEr9YSvKe4LLko66Yxwqo
         aRi8g87w3erTTX95s74ch8lk2vdHAiMdoxTl8M0Qh6K0DjMT1Fa6g79c2w4cNoa6eTzv
         3b2mzUAyOXUdmk7A/21btHjUfaR08K3KLBzbNFYmxiRmi6Dz8sVvk/L2E+F2yYKY+NEo
         QWFax+a/bpOSg3FYpDtdEO6sLwENsEu40L05RbKHaiTJ/jXBiWiykK2hmQr7ADfwcUoO
         zjNg==
X-Forwarded-Encrypted: i=1; AL+hErF7BaFG4aba3xEpxtcPAFtJ3Ch5ol0hN9jFC53B7/eZWKcC1pV99wVDERSuf7WE4QdkxkUKpZ7Vogg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHjbQpP2S/CZSDQ3NbpQQoLIvHETk1AytGZx0RWA0d7w3Vo5u6
	zspFqRpAooWlY+CTv3e6KaxZlevKnBG2vPyxPn03azTS2vKTYSuYoSU2M+0TsWO2SJA=
X-Gm-Gg: AZFdTZdAos844WXFrCK72mrJWN+XFkuHCAf3aWBCl4RQwCWMDyYk6juHnDUPDB/iBAc
	PmvM+5YsMvZaXAs4Qj9P1mLUqivqZkvwTCQFlZUsNLjPpyVvdk7WnPVAnAIO6rGJhpqWbFkYx4v
	eVQNXT6VDJ8Y0Ns/PJFmmRmKZorPj4DWuXrtyZc/T783Q+pnmRUMqLtHoHKHieSlUS2jDaO8zIX
	tWwJGRN7YeVHRI2eDjSENpnJ2wMJJ5gzwEMQYmVl7uhHUIC8c2hEE+5yWd4kmiUuZgcUyLEXa+f
	JlOruoyM6UBw2i66wtGL35o1YM/K6HGO603/TbEKVYXAO70OL9ejWzSaeUQg1PXwpof8UOQjtp4
	4wdT0hZ8NKhH/uk/xFwkTnAIsHv+7kzzGEndextFjVSDjt/SCsbi4hErmhtB4iZCHMwNy5IQWKR
	X714mIU10rpcuFybFT2PtW+S2uMRkerNuaKDH3ZnkKrnRdKSyYCX89vAOrAYSomuAVd3LYm3dwV
	t3bAHSkzXCC4bdn5rNOzHHwjh4FG8bmHo/SDfQC9J/vdx5LxsfXeSj7gbdulGpd/ITQBUGmNd95
	/eFIju9yBjK4bppXvS3n5DvT1mF2JrH72FYn7StXl7mgrn1/jbORuOpGLaIGNEtQwRGQ8yzAoD4
	Nbm6NGHmcoGbU
X-Received: by 2002:a05:7300:5b83:b0:36e:b3e6:ebe7 with SMTP id 5a478bee46e88-38b2787add3mr11142547eec.26.1798102729752;
        Thu, 24 Dec 2026 00:58:49 -0800 (PST)
Received: from sw07.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm49602768eec.18.2026.12.24.00.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:58:49 -0800 (PST)
From: Nylon Chen <nylon.chen@sifive.com>
Subject: [PATCH v3 0/3] riscv: Add support for vector misaligned load/store
Date: Thu, 24 Dec 2026 00:58:44 -0800
Message-Id: <20261224-riscv-vector-misaligned-v3-0-ccfa4e10bff0@sifive.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAMTeLGsC/3XNTQ6CMBCG4auQrq3pDxRx5T2MC2gHGKNgOtpoC
 He3RRe6YPklM887MQKPQGyfTcxDQMJxiENvMmb7euiAo4ubKaGMlKLiHskGHsDeR8+vSPUFuwE
 cL/Ky1O1O2No0LH7fPLT4XOTj6bPp0ZzjX+LSRY8UjdeSDjLdfSvSrFaC5IIbm7vYqUTRlAfCF
 gNs7XhlKRPUL1SuQypCQhrtqlxHTP5B8zy/AWj83CQaAQAA
X-Change-ID: 20261109-riscv-vector-misaligned-54773f80ca6b
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
 David Laight <david.laight.linux@gmail.com>, 
 Nylon Chen <nylon.chen@sifive.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798102729; l=4254;
 i=nylon.chen@sifive.com; s=20260310; h=from:subject:message-id;
 bh=BSuv1yHNY0kT6oEQr07I0gQSCpRqKm8nfo5fA4PJ/Rc=;
 b=IZgzm/WW9qfhBTPXUCb71J82shCIEoeLnGNAmbNStaEtITBRRfvoC4rfaGshWE6ir7Tj47ywV
 Bcr4CVDXyAqBOs0X3j8S0cAKwozSdBDAcQPYTPZFPI1mhtkE7fnhnw4
X-Developer-Key: i=nylon.chen@sifive.com; a=ed25519;
 pk=+xtFLLbXfGd50d5UhR9oBzLTh+JLft7T60t3u7YMZPI=

If the hardware does not support misaligned vector accesses and the
firmware delegates the exception to S-mode instead of emulating the
access, Linux has no fallback and the task receives SIGBUS. This series
adds an opt-in emulation of misaligned vector loads and stores issued by
userspace.

Patch 1 adds the emulation behind a new Kconfig option, which is disabled
by default and separate from the speed probing. Misaligned vector accesses
issued by the kernel itself are not emulated.

Patch 2 lets hwprobe report that the accesses are emulated, so that
userspace can find out why they are slow and avoid them. It adds a new
UAPI value and can be dropped without affecting the emulation, but then
patch 3 skips its tests on systems relying on the emulation.

Patch 3 adds a kselftest.

Known limitations:
- PR_SET_UNALIGN is available only if scalar misaligned accesses are
  emulated on all CPUs. PR_UNALIGN_SIGBUS is honored for vector accesses
  in that case. Should its availability be generalized?
- Documentation/arch/riscv/uabi.rst still states that misaligned vector
  accesses are only supported with Zicclsm.
- M-mode/no-MMU kernels have only been build tested.

Tested on QEMU only, not on real hardware: with Zicclsm disabled, so that
misaligned vector accesses trap, and enabled; with VLEN 128, 256 and 1024;
with and without RISCV_ISA_V_PREEMPTIVE; and with KASAN.

Signed-off-by: Nylon Chen <nylon.chen@sifive.com>
---
Changes in v3:
- Only emulate accesses from userspace, drop the kernel mode emulation
  (David).
- Add RISCV_EMULATED_VECTOR_UNALIGNED_ACCESS, disabled by default and
  separate from the speed probing.
- Honor PR_UNALIGN_SIGBUS and the unaligned-trap sysctl, and count
  alignment faults for perf.
- Report the emulation through hwprobe (new patch).
- Decode the instruction fields instead of matching every encoding. This
  fixes indexed accesses with 8-bit indexes.
- Fix strided accesses using x0 as stride.
- Reset vstart after emulating an instruction, and update vl when a
  fault-only-first load is trimmed.
- Fix out-of-bounds accesses to the saved vector registers if the
  instruction is modified after the trap.
- Do not access user memory in atomic context, which caused spurious
  SIGBUS without RISCV_ISA_V_PREEMPTIVE.
- selftests: Skip if misaligned accesses do not work, survive unexpected
  signals, and cover the issues above.
- Link to v2: https://patch.msgid.link/20261117-riscv-vector-misaligned-v2-0-0163d9430ca1@sifive.com

Changes in v2:
- Fix riscv-allnoconfig build failure reported by the kernel test
  robot: build traps_v_misaligned.o under CONFIG_RISCV_VECTOR_MISALIGNED
  instead of CONFIG_RISCV_MISALIGNED, since the former already depends
  on CONFIG_RISCV_ISA_V, which declares the kernel_vector_begin()/
  kernel_vector_end()/riscv_v_enable()/riscv_v_disable() helpers the
  file uses.
- Link to v1: https://patch.msgid.link/20261116-riscv-vector-misaligned-v1-0-6c4d0ca905b7@sifive.com

---
Nylon Chen (3):
      riscv: traps: Add support for vector misalignment handler
      riscv: hwprobe: Report emulated misaligned vector accesses
      selftests/riscv: Add vector misaligned load/store tests

 Documentation/arch/riscv/hwprobe.rst               |   4 +
 arch/riscv/Kconfig                                 |  29 +-
 arch/riscv/include/asm/vector.h                    |   2 +
 arch/riscv/include/uapi/asm/hwprobe.h              |   1 +
 arch/riscv/kernel/Makefile                         |   1 +
 arch/riscv/kernel/sys_hwprobe.c                    |  30 +-
 arch/riscv/kernel/traps_misaligned.c               |  75 ++-
 arch/riscv/kernel/traps_v_misaligned.c             | 318 ++++++++++++
 tools/testing/selftests/riscv/vector/.gitignore    |   1 +
 tools/testing/selftests/riscv/vector/Makefile      |   5 +-
 .../testing/selftests/riscv/vector/v_misaligned.c  | 424 ++++++++++++++++
 .../testing/selftests/riscv/vector/v_misaligned.h  | 550 +++++++++++++++++++++
 12 files changed, 1411 insertions(+), 29 deletions(-)
---
base-commit: 05441d697f7f9a927264f4058cbbc6a03dfcac9d
change-id: 20261109-riscv-vector-misaligned-54773f80ca6b

Best regards,
-- 
Nylon Chen <nylon.chen@sifive.com>

