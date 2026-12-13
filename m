Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170966;
	b=r7mOG40FyDY75rV8jABxPJXVwhrhOY/CvoioQiHS3zdBvgnwQ7SjjXVMkaE4UreojaZw
	 XvaiETPHSFi+bY5J93+JyUMLIlmWG+KNoaKB3+1QHOJfC6hAGK0VoceVzGJ8YJJs76CdS
	 Jc+IrnMXR+DU52sD0UeJWX0kLyXdjKpCEs0etbzxB8KZQnACbZllpdI9jIf1HGVZ7Pui0
	 0fP35eohYw5NL4UybfPdey5jClAOx/d/xCgAGfnqxXqCJO9ZPJI5lEhCrK3Mk9HcxZCO4
	 y0Y+7fHAUeInNHk8rjp8KBil3U5QeUBc8fTEXLMd+lC9hFJ9T2j5PM/uUSPQHocAQnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xIRxOm2eWExviF2DRwFflLrSVaxeJw+rOIBY655Ut+Y=;
	b=svLIUNZs5RW2WBTbpoaaiIZ65EMH11EMikBo0vPJ7TTODmmQODHNBGzrOjiJ1+70/aap
	 zOydsjBOBQJGQ+QEiZXuGYBJ11ZNFXY6c1lO6nTeiiHc3MLcwoMGoEqd5dk7IxG84LsPI
	 t9rnWnm9oaGt/pNKZIsvvaK5G7O4016DXCTRbblUHkEkm1dmRn1911z2OksCR5sgOhvVz
	 mvP/i0QKLmjlaUjokYFRPLF0lT4VwM2185a6plpvzMGk2BueXgEwE9g1VYpjnE8cks4rk
	 n0GMtdP5KIeuEQCAilIDMTFbG6fB6VBFsvqsGJuMsUTcp/fu/DLEWYDcbSnsFKw8+jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TjHT49g0;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F8F606A32E
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 14:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32F8F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TjHT49g0
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-949dcf80821so262533885a.0
        for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 06:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797170960; x=1797775760; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xIRxOm2eWExviF2DRwFflLrSVaxeJw+rOIBY655Ut+Y=;
        b=TjHT49g0woO4l+zbOBGkUrXNIBRqIVkp9Wg3WScuafEfLSuzf5zpoA07kYwDJw1aAr
         VZMcow3PQ3ru0Fyw+zmvVBgfoCF2CP9yThl8ttkP4WEILAGqkKHH31GCaAudEnKSVzxU
         CuDPSHhAQjcU7h3vU6AdX4u4wTRFUKsOdzDTBoeUI3J/WJ2bE2W7lFFd2s5gwETEVaSL
         pZdc+2zDRTENQFgxv7QwdRvhpvTtbMPGI3KM+QGmkCVh3MsCgD7Hyt9hDYlv4StzpUbr
         1+3FNHAKRUrGI0d0tuvIjQ8j/VCrwegzHxiDstXWAhZWWvt0pPIsIXm9O/61alfjvhl0
         Ov5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797170960; x=1797775760;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xIRxOm2eWExviF2DRwFflLrSVaxeJw+rOIBY655Ut+Y=;
        b=LDyd0ak9a3B4wWwOSeby6AyVsV4ugrkoxs3za9dPFbDR4cxlOM2W+zGx6F7sVqxjc5
         N14cu+eAgoCeZYcb7UQHRFedQPsuPpTNnOntkAjXbDzfuAxmOX9vJlofOxvSv49tiHeq
         YXB8kdRVEbFNHKkZbKRHPfo9WxyQCjWKA9ob/+yVD2ehfQcDzSW+pu7MOnVhkS6BYnN9
         6kzffOXt1RT+6kbsTZG8poNK/onU2Nk2g2Gn/a0Foa90MbONrlb4tN10xb4XHx2qaU5V
         KDPDSMfJoNPNuMya1hqgEGy+r2zh/+I5mIUjJ1Ko5Uj8ziXdE88XshDypfNpcyueqNk4
         ZfrQ==
X-Forwarded-Encrypted: i=1; AL+hErFn2G1YOiqJgUMqHnrxNFMbLrQHEEJqDViLJXig5OYwlcnBiIG/m2GbpomrSeuq/3UclfIheNBUWtI=@vger.kernel.org
X-Gm-Message-State: APuU4Z91KNM35WadmnwJiXs7/lh7N2I254c9kPmKpZ4efGbEui4fmO62
	EuYRYLWvzXkOKW4VvpYhLoiIBKWKh+QF6lEJLmGZfAK8/LrL2otm5ueA
X-Gm-Gg: AZFdTZcoUmQqYUwM8Y9D9CNjiUutsrhspR9l/Rd74bMfBGjOfoEkJ0pnkh1y0WRD83I
	4iRBm6lwrnkP+bS1eQ59rUhw2Ix5kwmbaN36FHqsY5gjKRL9cUGoItwMAmjGPjZerMQvzYEiTCL
	vrnPE7bnmB6XF4UPwKGZPmLhLZQ3oN2yGiXUrknJXXkWNgA25ROsM4VSS8QVZzbanoJwpejoibq
	WnMG5ZFwZx8w9QvFieJM8GnpJvYL3jdvggIG47LttTrME46vb+f8J/+g4SEFDgJ+xT2G/dGAVLC
	4bmcwWCSC+yIIqR3GcPXtxMbqOuCgAn81DcU2RJWyj3VJrnpkB9879VGFI+sJ5scPIg+AWpu+9d
	8flUUMHJ40CYonmmIwrPKjK/U58/1HAkkvwLZRGyEu7JrRkmbl65FJP323JyUjQOOo/XK9CJNTY
	kM8xFApaEn8i8l2VNGt0B/BQN3qSVRde4zMp7KzgqEXtjxioeCRt/5/iIED+NxUs8nOXnL+ZVGO
	hDsJUOHKmPUrRjv6xK9voyeFwKS5OPIx1IjSOC5XJ3yL+lHJAa8ky9u8dlW9tVzG6svEa4qIV90
	5Acn0z3zbr578vytHGdNYvFmejUwX7qoLVc=
X-Received: by 2002:a05:620a:3944:b0:949:5872:be1b with SMTP id af79cd13be357-94b003b1b95mr644840185a.39.1797170959878;
        Sun, 13 Dec 2026 06:09:19 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id af79cd13be357-94c229b7133sm160444385a.4.2026.12.13.06.09.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 06:09:19 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Ming Lei" <tom.leiming@gmail.com>, "Jens Axboe" <axboe@kernel.dk>
Cc: "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <shuah@kernel.org>,
 "Randy Dunlap" <rdunlap@infradead.org>, <linux-block@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: [PATCH v2 0/2] ublk: clear UBLK_F_NEED_GET_DATA for shmem zero copy
Date: Sun, 13 Dec 2026 09:05:24 -0500
Message-ID: <20261213140524.2c30e5e4cc5ee07f@gmail.com>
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

v2 (per Ming's review):
- Clear UBLK_F_NEED_GET_DATA in ublk_ctrl_add_dev(), note silent wrong
  data in the commit log, and document this in Documentation/block/ublk.rst.
- Add test_shmemzc_05.sh (loop target with -g, ZC and fallback fio verify).
- Fixes: now 08677040a911, which enabled UBLK_F_SHMEM_ZC in ADD_DEV.

v1: https://lore.kernel.org/linux-block/20261212135407.39d9568643f774ff@gmail.com/
Review: https://lore.kernel.org/linux-block/ax6KXbBCvkezCJIq@fedora-laptop/

Tested on axboe/for-next (181ecfccae89) in arm64 QEMU with LOCKDEP:
test_shmemzc_05.sh fails (-EINVAL) on base and passes patched
(test_shmemzc_01/02/04 pass); standalone repro confirms silent wrong data.

Thanks,
Peter

Peter Graham (2):
  ublk: clear UBLK_F_NEED_GET_DATA for shmem zero copy
  selftests: ublk: test shmem zero copy with NEED_GET_DATA

 Documentation/block/ublk.rst                  |   4 +
 drivers/block/ublk_drv.c                      |   2 +-
 tools/testing/selftests/ublk/Makefile         |   1 +
 .../testing/selftests/ublk/test_shmemzc_05.sh | 145 ++++++++++++++++++
 4 files changed, 151 insertions(+), 1 deletion(-)
 create mode 100755 tools/testing/selftests/ublk/test_shmemzc_05.sh


base-commit: 181ecfccae89a50d97cb56ff263bc89a30507c4d
-- 
2.53.0
