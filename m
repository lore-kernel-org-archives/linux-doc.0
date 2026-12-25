Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218774;
	b=2mAMJqnD7r+VdwFDcT/FqF2KJkhbYglxN61+/huQkpjeXWKLjpaA/oKg09XcQfv+W/Ix
	 8cF9mTErpXcq32iUVtZHO7yfPfpTFtzBO0rw4OdxrxWoO6f7zsKrk0Rck61gweKtXblph
	 o6koahdPJ/3Zlw9lCT9hfXgPcaiQ/9QVYkQd06ksf5ixRDq1r1rvT/F1VnGd6jvpWvFQo
	 2imvoR8C+mTpHTIiRzzRmzI7apTrHKmtbn0imvbHyqRJ+8IUrnFDMBS/r5CfZHGo8oTKD
	 GTqgXJzfMRxjALoNTDuc4Xis4eKDWMk8IUewXp12vaTCO43ENL7zmvgaPMNXmDMWK3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mL0dxf44Yi0g26H+mBjmGowN9GYeOi/DXf2cxSv5Sr0=;
	b=L6CUArvYF0xqYo+E471uQeioHNm8LFvFXUk4nUt5GfXAkMzGIp2F2jGk1p3Mh66uOblg
	 syu3oOhHgJc0iwx/uosDNRDJdasgGgR+qh9dPYUrVKDdDyOUbadACIhRSFEA89m4N4th1
	 Oym0Abn6wKrznQMCDF6L0vtrndpLHIDMdWN9LMck86QKwlPME6TbupxaFXOYIRsCUcpvF
	 mnzsFL53r/JTLO3A6lD2M3GOdJ+7I2nURVWexcNsJTcMxN3kyZaxGgiibMCZHy0co67+C
	 hJdkpNt1FZTYIXfRiafB15UISaDjf/S1J6q3N0TN7xz47wZzs8FyRyTsJpQ+VldYpqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZX3o0XZ3;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4AEC606A320
	for <linux-doc@vger.kernel.org>; Fri, 25 Dec 2026 17:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4AEC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZX3o0XZ3
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b9c5e97dbfso2221762a91.0
        for <linux-doc@vger.kernel.org>; Fri, 25 Dec 2026 09:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798218773; x=1798823573; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mL0dxf44Yi0g26H+mBjmGowN9GYeOi/DXf2cxSv5Sr0=;
        b=ZX3o0XZ3rCH+xCdnwsHJ4SifaaIJtbvyccukGPl2LsTzb6chfrOsQUM+E75BlDF2Uu
         GO94X+U3tDpiVsmhlZYoANfD5sZjdDsFQuHSbPjc3bHiyXB1hTi8OyYFJ9Aux3nHaRho
         QjXBX2GIxRduj2WOlMAOrMOeyYhRV0m8y2OliRiWhnNQgpkct5V7Cj5IYondy1FziqjY
         Eso+9H3UXECAN+JEBuz0ZDE48PFWfZ9B80Eq0IMoFyF9zdYO0J4QHTah8j2tsrEO95gY
         FziaWiatafSnM5eXITJba1w15vGjgxouOwNURBNApkZKjGNSXsVXOAQ+9cCNVlwAt8Ru
         LFHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218773; x=1798823573;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mL0dxf44Yi0g26H+mBjmGowN9GYeOi/DXf2cxSv5Sr0=;
        b=2ZMjQ5a+cYW4/t3sRL01IJa56rOCKFrk47541kop+Qxypicvyh/clFUsoyxKLKoAUv
         vdf3K/bj/ANnYTp0hnAG+JDVgAo616OM46vtMhCSevfstjitnQCt4ZpuVi/tkm9TDD+V
         7GMWWYYUzemRCJ5QxLph/U1CItQuJmEczF2L7iJf/TtjsnoCvSP2aSkYxp9ZMyZs9Apz
         YBwe9lm+nvKMjkjNESsDxJIaClqAgy+oO2a23ZF8oyXCOMSm0LF2InpgdzypOnRA1Twe
         XeZFw8pUjs+MrXZjaN1Wm0Qszzom/R9QVJLoS9xemRZtBIvLSu0TLjxNyYSnbbXE5hz2
         L6dA==
X-Forwarded-Encrypted: i=1; AL+hErEDwICpCmU8OVH7fHxApdQ+UAKn0xChIhl+jGPfDNrQEFbzrsAra/szQDrpQLuZwSX2kyTZCVhvh0U=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6oEe+bVPXvZWkdMXQGgTQcBB8Jt19KAgYIJ1afUvAbGu72Gfp
	gWbwnHu7XYPMUz9/6fev16ao4yldm5TgG/GeWpyAmjfCe/OLWRZtE+9c
X-Gm-Gg: AZFdTZcLddJwW2RKe2/ZVcACaoBapx4A5eqX67tWHfPdryZAhwUJJf6/HopYW21TOt/
	bURgjsYWD242FtEQEcOOi8ULytNWOFism/R4YRw1iHcQF/mM+cvMAP+wheiRHuyBlvxId/k+UWU
	rR849/xAAkvV2nyQty+m9NhF8lNmL5WVos6UBvy1bgKyKHXnwwS3H4IsFGQWdcjtBO/ia8AGs/l
	GR2xg6LmGgivO4Ytu7hFdekoV/z6OkkUTHNRVwL/JFWekoAJX3eVE+xtu8823HPED3/Mn/vi7Qb
	2OQ4G9dibZU1skBkvXwpQ/8qLdh/kH9d6157yMRUHVsNVTkviT/maDMEWe9Jmj5J5kvVeuVChiN
	MUrfCIzqF4kd5B8BtFiTGfs1sztpouDRcqDL30SfVdnUTSXjB92cXNuWNzB7W7jdfMMnzVNmh3K
	7OJMYwG0Vq4sriAvc7lairloENB2a5BWmzCISSh2yn95n+DZq4AlPd6NQJinc97zHVk+ZEApukP
	h5TxRB1OQ8FUdw3Q++KKC95OcSdW1ZrCp+JmdNTv9ylaE2HVPlE/qJAfLKQrtc5ZeL+pbRkxVnV
	AG+VbZ53Y4axA3n7Z6BXUqP5hj7mDtFkbrZNPg4h/2UGOlb835Xe/ANBAgs=
X-Received: by 2002:a17:90b:5604:b0:3bc:bb7:43f with SMTP id 98e67ed59e1d1-3bc0bb70779mr5317753a91.25.1798218773026;
        Fri, 25 Dec 2026 09:12:53 -0800 (PST)
Received: from [127.0.1.1] ([2400:9fc0:2:2a2:1510:9536:41fd:7da6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm27902764a91.14.2026.12.25.09.12.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:12:52 -0800 (PST)
From: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
To: Miguel Ojeda <ojeda@kernel.org>
Cc: rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	aliceryhl@google.com,
	tmgross@umich.edu,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	lyude.paul@maintainer.cc,
	jonathan.corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org
Subject: [PATCH] rust: quick-start: document MODVERSIONS interaction with CONFIG_RUST
Date: Fri, 25 Dec 2026 22:12:34 +0500
Message-ID: <20261225171234.91156-1-mubashirrindbaloch@gmail.com>
X-Mailer: git-send-email 2.98.0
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

An existing .config with CONFIG_MODVERSIONS=y hides CONFIG_RUST unless
CONFIG_GENDWARFKSYMS=y is enabled, since CONFIG_RUST depends on
!MODVERSIONS || GENDWARFKSYMS. Document this in the quick start guide.

Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Link: https://github.com/Rust-for-Linux/linux/issues/482
Signed-off-by: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
---
 Documentation/rust/quick-start.rst | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/rust/quick-start.rst b/Documentation/rust/quick-start.rst
index f79aa3c..35698c1 100644
--- a/Documentation/rust/quick-start.rst
+++ b/Documentation/rust/quick-start.rst
@@ -325,6 +325,9 @@ menu. The option is only shown if a suitable Rust toolchain is found (see
 above), as long as the other requirements are met. In turn, this will make
 visible the rest of options that depend on Rust.
 
+If an existing ``.config`` has ``CONFIG_MODVERSIONS=y``, ``CONFIG_RUST`` is
+hidden unless ``CONFIG_GENDWARFKSYMS=y`` is also enabled.
+
 Afterwards, go to::
 
 	Kernel hacking
-- 
2.98.0

