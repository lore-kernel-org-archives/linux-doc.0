Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190292;
	b=CBgRGIhrSpu+Azek6GwaDAh3sgJK9XFQCgKQaQMLAolGJH2+bER0yh+ir6SFXNBi2cOg
	 ZvnTix1vzqe3WRFAq3NpOc/k4ixnvFkceMSs0rvKVRSiqXIqYOYAbCvJHIobRbCpD2fqr
	 D7W6RFsns5RNGVMYpxWuQN471XuOwgM0jP510ntbcMrDsUU3wRRK3YCC8oWEwl/qV52tf
	 W3la6JOy4ALC+K9d9KEtpJRMxVfZ6a4P9KDPpUfMmpcmfuFyMaSepS+wBONJ81R/JvIEB
	 Ei5QsHj8cAMcq+EDnGCd3yDNByqKNq32ubhzqvqVEFXI0zlUnXMSV3HUKWszlvxqbAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mzP2+HO2plhkTZWgsXkpma61FpF+04Zn878DwCauBg0=;
	b=wHJSd5tn8ea6lL2vfbHSje/zIp50F14O5aANViEBqMy72o1CWxT74porQ6Wjh9LK2C9N
	 EzUyianXXxl4DqUnk2uTL42HyWwwiDi792RTHj8WqGkN4vfSQDfXBUqfiz0iPmKnjxkW7
	 tKTqYRnOXaDtcAa87DqpyK+ioeadrE96h8CWnrXM52UNMTJTouqe7APHY1ug31LRRGmaM
	 SrKI1Nhz1J1xZvc8jzyBwMPUzSKHhMhwG8maRUwnxuPnJB3/WaAD81tdUp3AzVIpvkqFQ
	 RlWtShV/bISIRW6AqxSjQEL6LKv7jGdJDR7EPnbdDueu+ygbA+LDTnjkLW64w3QPqLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IUbUZGQ0;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD94606A32D
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 19:31:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BD94606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IUbUZGQ0
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so11213825e9.1
        for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 11:31:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190291; x=1797795091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mzP2+HO2plhkTZWgsXkpma61FpF+04Zn878DwCauBg0=;
        b=IUbUZGQ0bxTD3zwEblIEOqa8kKxPQNe34DeKsmb8E4L7LbRT9sADGh+rY7vbqK5LCD
         iP7XYYmxS04foKKOaEePp4YzdrFF23Gkn/tWSRENvLZoGSXtx6+Smi6amc6n5UOEg2CJ
         kpajuXeg2zchQCkbHhXaTQR/Rp620eqWYgKhM52JNN1bcDys26hyeZfI7FaP3879EiGp
         5GJa3F28lqJP0b5QRyUtfYtNW3uwXoZrcfo5xC23DaslQ0y9pe0cncL0g+rMhZnbRQtT
         zYd28Mn6OulzzXzMGV2Bv1sRSDtlvhIGAGaPBXeO84pH0WrfnKI3r4ezwduF5sh9BnjQ
         dEdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190291; x=1797795091;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mzP2+HO2plhkTZWgsXkpma61FpF+04Zn878DwCauBg0=;
        b=SucDPNko8Rwkf0DKo9eWKm5oe0ikfmsmPtz/pY+P9m9lkFfybTybcg3v0PYD6J+T3A
         /CcGsP+BgC+QkJWvFIQ9IEzCeWdorbbDtyqqMVhGz0VYVhorAvVGU0YshTrz3BAGq6JY
         oBTszUsX87hfDzokDP7PnwQf96d02kwLcYhMqhbqkucEtgsGeOSB3qlvYvv3ns32zbGO
         jV7R3XzKExKRXb2kpGyU6ltMMvTvdfI+9Z80xE5qsP0JBRMoUd2mjeajKk8pctYyP/u4
         3cXOt54CC462VfqzaEknMAjnMMFqZ7WJjBfyoveAADUggn8SdF5kQ7kDqtqYzQatabHZ
         WGLw==
X-Forwarded-Encrypted: i=1; AL+hErGrLEGhVQnCuekPbi4hTU7AzZKIBhYgd2lv/GY3i1yTx4oaNAFIJi7JYGUojfKMzpEa3SbOxpqmlik=@vger.kernel.org
X-Gm-Message-State: APuU4Z8XdzPW8fVTEHtoOpRHUnnU9HDkc3f210gQ94JR5dMCp+lVhxbj
	cQ57OZlrDibd/cSlVbceAwIKiefOlHJf7e2jP3A8VYj96qjWP3g8YO2u
X-Gm-Gg: AZFdTZdKEjSq+DobNmCjjF6s7PJWFjvOlYPFFEzlawVSP4HGaE3g46uayrn4fA14+kM
	tWMhOuvLzWoWnHmwv7n4hwCHu28zP9m0V8l0Ymw8ppjdfIx2TWSMEMTct1HiECQVy53GWfymb3F
	aGki+QxhpS6v1g1ALHLtskb7Vshe2wKxnfvLhH0i/2TbBqkPQzsx34RY9C99Plix5kQT+0HQlAw
	HgfZq5GeqqF3lar9LgpnkEE1FvxzSYv/oLg9EYtPnx8LT4Me/+DmtouHU6Y7nrRiRDaFkpcEww9
	0DljVWhWFBAy8Pn2HIO9lXizTZpBhbn0HK9Wpju+WJ2odIF94EMrCXZCek/cnX9aZS2KqG5C+XM
	WdpPguQ+OeaNB8sU5TpS3IiNiuR4cG5n0bSLEot6ZIxu+xqd9RkKp6UeQ1D6QAODF2UqSSC1zYC
	jr67LPL7kX4W1QEKh1JzqB1LEmELva676ShkOmzn0DIk5NtbDVVnpcFNGceJgkNqv7DMFAp2zr1
	rmKmWeZK4/EsAN4g0mZ4p+2H5YFKjVHr7Y9/tUodwtfZ77d2wwN/YfjxfrcFmtpUX1CxVlE1Y3Q
	9b3Gqb2DIGlmAKupoht+NS1NjQ6xMLfboCudWhM5iQWyG5y3VgbxRKULirJA633NX9ZWQNgpkfb
	aHNe9
X-Received: by 2002:a05:600c:4ece:b0:4bb:be79:2d with SMTP id 5b1f17b1804b1-4bc34d4ee9dmr95059915e9.12.1797190290441;
        Sun, 13 Dec 2026 11:31:30 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aef2adsm133560905e9.4.2026.12.13.11.31.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:31:30 -0800 (PST)
From: Eli Gavril <eli.gavril@gmail.com>
To: Dipen Patel <dipenp@nvidia.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Kent Gibson <warthog618@gmail.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Alon Bar-Lev <alon.barlev@gmail.com>,
	timestamp@lists.linux.dev,
	linux-gpio@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-api@vger.kernel.org,
	Eli Gavril <eli.gavril@gmail.com>
Subject: [PATCH v2 0/4] hte, gpio: HTE timestamps in CLOCK_REALTIME on NVIDIA Tegra
Date: Sun, 13 Dec 2026 21:31:23 +0200
Message-ID: <20261213193127.2934478-1-eli.gavril@gmail.com>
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

HTE supports the NVIDIA Tegra Generic Timestamping Engine (GTE), but
only in the GTE's own counter time, not in CLOCK_REALTIME, so it cannot
be used as is to timestamp a GNSS PPS. NVIDIA instead uses its
out-of-tree nvpps driver [1], which reads the GTE through HTE but
reports through its own character device rather than the GPIO API. This
series adds CLOCK_REALTIME timestamps to HTE and the GPIO API.

Patch 1 renames the HTE line flags, patch 2 adds a CLOCK_REALTIME
timestamp that a consumer requests with a new HTE_TS_REALTIME flag,
patch 3 provides it in the Tegra194 GTE driver, and patch 4 returns it
when user space requests HTE and REALTIME together, which is rejected
today. The series applies on top of the fixes in [2].

Tested on a Jetson Orin NX with a 1 Hz PPS, with this series, [2] and
eba302268a01 ("timekeeping: Provide ktime_get_snapshot_id()")
backported to 6.18:
- The timestamps matched CLOCK_REALTIME at the edge within one 32 ns
  GTE tick, and within 80 ns in a run where CLOCK_REALTIME was slewed
  by 100 ppm.
- HTE alone, REALTIME alone and no clock flag still work.
- A request for HTE and REALTIME fails with EOPNOTSUPP while the
  clocksource is not the arch counter, and an open request gets zero
  timestamps until it is again.

The code and messages were drafted with an LLM coding assistant (Claude
Code, model Claude Opus 5.5) and reviewed with two further models
(Claude Fable 5.2, and GPT-6.3 Astra in GitHub Copilot CLI); I reviewed
and tested all of it.

Changes in v2:
- HTE_TS_REALTIME and supported_flags: the consumer asks for the
  realtime timestamp, the request fails with EOPNOTSUPP if the provider
  cannot give it, and the provider computes it only for lines that ask
  (Kent). An open request still gets zero timestamps while the
  provider cannot correlate, as when the clocksource changes.
- New patch 1, renaming edge_flags to flags.
- Tegra: fail with EOPNOTSUPP when the arch timer is not the
  clocksource; pass the GPIO driver only edge flags.
- gpiolib-cdev: toggling REALTIME on a line using HTE restarts its edge
  detector.
- Based on [2].
- Dropped Linus's Reviewed-by, as the patches changed.
- v1: https://lore.kernel.org/r/20261130142435.1292201-1-eli.gavril@gmail.com

[1] https://gitlab.com/nvidia/nv-tegra/linux-nv-oot/-/tree/jetson_39.2.2_GA/drivers/nvpps
[2] https://lore.kernel.org/r/20261213192910.2934104-1-eli.gavril@gmail.com

Eli Gavril (4):
  hte: rename edge_flags to flags
  hte: add CLOCK_REALTIME-correlated timestamp to hte_ts_data
  hte: tegra194: correlate captured timestamps to CLOCK_REALTIME
  gpiolib: cdev: report HTE timestamps in the CLOCK_REALTIME domain

 Documentation/driver-api/hte/tegra-hte.rst    |  7 +++
 .../gpio/gpio-v2-get-line-ioctl.rst           |  6 ++-
 drivers/gpio/gpiolib-cdev.c                   | 47 +++++++++++++------
 drivers/hte/hte-tegra194.c                    | 30 ++++++++++--
 drivers/hte/hte.c                             | 11 +++--
 include/linux/hte.h                           | 24 +++++++---
 include/uapi/linux/gpio.h                     |  4 +-
 7 files changed, 100 insertions(+), 29 deletions(-)


base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
prerequisite-patch-id: b7e0cefa0178cb82e92cde8e4e25a39ada2ab5c7
prerequisite-patch-id: 5e6254bde2935fdf181aea315d6a4ad3d001a53f
prerequisite-patch-id: 7afc0a150dc624594fed8d499bf2a2544222283b
prerequisite-patch-id: 5d74bddbc002ea4bc98603a459c928b2f2d00dc3
prerequisite-patch-id: f9d918a8534885720f694a8ef65a561d404160c7
prerequisite-patch-id: 247b6aca75fc0337bf49601f9a74d029753c6d9d
-- 
2.43.0

