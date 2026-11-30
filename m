Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043360;
	b=EYng1uJU5jDWx9Hh4JjmOXGA3nHTQMHrqLivV51pw1zW1otfCko69PQC/QFbXT5PGztP
	 PX9a9sGfiu2MUA+1gXLq7R9hBD+mGQYsUBa3Qedn2E50Q1a/CXKxDa5wLZpNipWPj5GY+
	 jIvnkimHburScx269hQgb1rYhtWyldke/aVwcz1+sejFDPN5nDyR2YwIfh2/Oyb06uSry
	 gP7EBLBHk1JJ+RLcCdI6ujmwvXY9P8Np2rsV0P8Eerk5vheX8juRq+Cojkrlq1zEvQRMk
	 dgjSKUjesAAC78878oifPKHc2w9i8FiNsVBZLsQtCVNzjJmNxvoD0aCW7vwii4ZQeMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=9xyj9iqsh+u67HHnguTGNbkx/Szy3ErZ9okVZ/kpqcY=;
	b=JBeBLnmdkMRcC7aGrNN9YqXS60j55sqPxbiju+KaVFrSvlTDTBvgqyE8s+eDFM+aZKJt
	 wno2YoVXyRCa0pY4LGVzu9UYMs1xOm3SUqHyzH578s3iOU+W4+F9A02gjwmI2LFaYhVLJ
	 JoB5FhDs6iATeAv0bPnmFGZmND4CbmZmLZZygfA5kwtY8y8t8x1I/L8l8bOl8AAJ9qv8d
	 Z66fgVpjC5lovbSO5kThPXDhudvEMg4uiuMjkAefYcXt4pCXok0j/wUSMZI742qfq2bGC
	 3WOF8Ikk3fSDKO6BjXDO6yXhzpff/TOXELkk4Comf4bAQbyp0V6ilKZT4m/5PRZ+K3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mnAe1EQ0;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D3E606A32A
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 12:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66D3E606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mnAe1EQ0
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso100086395e9.3
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 04:55:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043358; x=1796648158; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9xyj9iqsh+u67HHnguTGNbkx/Szy3ErZ9okVZ/kpqcY=;
        b=mnAe1EQ0ZsKqo3zjdSVo0jQYE8Xx66riGy/N8w6NlOKgQjrP5AaVNUHkNWpM3QStyV
         40HtO6cnd9l0VugMQu61zxTeLOkBWxtJchTTbnumqNG5tL/Mevw88rH+dPbxjhcORzvL
         NYhrBB4eOTch0lXHkAiNPrSaKldY31zMUazuSqqxPF+Ce4jMB/MxlNviYpMpFHCL67rN
         Wnp5CldPkYjIUTOXbDhVE9c6+alGBLc86vvi6g20LL7ECgQ5uGIZ24HFaeKB197n9pN7
         cTirLQo52IoE36wAXH3pXBw9JZggzeDqeATGsarb+yp9ojB74l7pivInRAeoiHq2yLES
         bGxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043358; x=1796648158;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9xyj9iqsh+u67HHnguTGNbkx/Szy3ErZ9okVZ/kpqcY=;
        b=vhWoe1nxcSsOpFcWDUmg4vjntTcduPp8IiN99vdxJZMSlkDTB1yPXlZKEVg+vhhWM2
         XsDE0oCHwN3MlErNhSAWDOvf4mcxPRbreY7v+MyRLpYWh05jEFvT9CMJvPF9e7vGF2zZ
         1Q/O9VO2zI2QMEKWDVxZkhbBp+OVl+UsVnh5fUxsh4H9hMzqhtbb1CEpBPkprZHJcO8W
         D6DTmPeJK7sAlTeyb8vdCnm9O1ClFTDIXn6FnoZL0OE3MjC4f2Bxfk8GOJN7QTlWjKuB
         QybT9bgmgYXDucdAkzG9nrXstlqxJGRVAWXgEEieZnMnRIPmWLbgnmxKaKCjEIsJOg6I
         uzVg==
X-Forwarded-Encrypted: i=1; AL+hErHeDYZloMI6HqO7XIzZRKO5oE+wMtWjCSsB6LQpu+A6RiTbMTQwGY0nZDr9Cxe5G0KRR8KO+CvgGYA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/54QDLbQ+Xlm9IlzwGai7Rrucv43FWQ78wJWTICYRBNpqnSzio
	rSX2h1pMMdA0ntgqBBNICn1K8gWwieY53g6M2WClu1IvQ0oawPgN/ngczI234GNxib4=
X-Gm-Gg: AZFdTZc55mc/JWTCUzO/agI020duleKYQ5gapzUlo4Vwb0DZyd+pwA7MehddKc3ywku
	faDZP9Kknqmj0ptglPozP8fxXKEUeyCyMdHx+tJHpnuXyCRy8xD2odP3YJfoKDx6CftMNLkWi2q
	n1tsEtWCJc1Dd/wl2cXo31zQMEM6dSAjemA+E4rEmCh5ZEBQvHIwItiUKO3QQrF7V2937JQ1vTG
	r/AiCqMnudEFgQQZjoE3tj5dC9iI0GWIt9Fue3Z3DGLc0JlIuGydxqa1vbQQnL78sKSzdSJVGR9
	KxHE41ZvQeSbCQ0Y5ypg4DuAryvly0gnWZEXjOg9Cb99K0+Oh589LFmJSIF7bxSFMUVrFRgD47N
	56Nl2DdOd4Vt1F7KoYX740xaQlrOKb/9uwm03ujTup4GzNmojzHY3rsGdtvlIHgkNY8e/oPvykY
	QNnt0yBnyRLDs9Aqf9+684hB3FCMnm5b5NkDkh+sPkpQWRyajleMS13PU6D4LuDfcmhuRRoN/vk
	xU0SZarU1ZtQv0hMFD5ya6nrsfgTvTl8kmMoDZQEgxzLQjBXIb2Xyu6iySrP8GOjE60dnJ/WeFQ
	Ocz0GXgq/qM/wZDz5ywPzRmKvJRLeug6UNfveUl5s7uDEK10Rp1HQA==
X-Received: by 2002:a05:600c:1d8c:b0:4a1:c5eb:b445 with SMTP id 5b1f17b1804b1-4bb88820436mr685374465e9.35.1796043357753;
        Mon, 30 Nov 2026 04:55:57 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.55.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:55:57 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Subject: [PATCH v5 00/19] perf cs-etm: Per-thread mode fixes and snapshot
 wrap support
Date: Mon, 30 Nov 2026 12:55:12 +0000
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIADFyDWsC/43RTW7DIBAF4KtErEs1YDB2Vr1H1QU/Q0zVmBQIS
 hT57iVJVaXKxss3i+9Jby4kYwqYyXZzIQlryCHOLciXDbGTnndIg2uZcOA99CDpp95jpjbT4+x
 j2utS0NEDJlqmhNpRH05UAireaa08IGnSIWE731reP1qeQi4xnW+llV2vd39gbJVfGQU6guxlx
 wYv/fD2FWad4mtMO3ItqPwB5StR3lAAK7wDBcyIJ7T7QxkDvg7tGuqMNWD5wMxonlDxiK6bt4q
 GKiVHBItciPEfutwHT/h9bN8sv6svyw/03jNQ6wEAAA==
X-Change-ID: 20260605-james-cs-unformatted-per-thread-fix-50e723aa7f0e
To: Leo Yan <leo.yan@linux.dev>, Adrian Hunter <adrian.hunter@intel.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@arm.com>, 
 Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>, 
 linux-arm-kernel@lists.infradead.org, coresight@lists.linaro.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Arnaldo Carvalho de Melo <acme@redhat.com>, linux-doc@vger.kernel.org, 
 James Clark <james.clark@linaro.org>, John Garry <john.garry@linux.dev>
X-Mailer: b4 0.16.0

Fix a few issues with per-thread mode:
  - On nVHE, everything looks like guest trace instead of host
  - Tracing multiple threads didn't really work

After adding a tests for those, it turns out there were some snapshot
bugs not picked up by the other snapshot tests. That showed that the
different snapshot searches for Intel BTS and Arm SPE were inconsistent
and I think all tracers can benefit from using the same pointer fixup
logic, so that gets refactored into the common auxtrace.c. Then SPE can
just share the Intel BTS search as it was obviously copied from it
originally. IntelPT keeps the more advanced duplicate data search, but
in the future that could probably be made the common one and all tracers
would benefit from using it (except maybe BTS if it always has a very
small buffer, but I doubt the overhead of the duplicate search would be
an issue). For now this is more of a refactor rather than behavioral
change so don't do that yet.

Signed-off-by: James Clark <james.clark@linaro.org>
---
Changes in v5:
- Rebase onto tmp.perf-tools-next to resolve conflict with commit
  e48155a1bbf1 ("perf intel-bts: Free the old snapshot reference array
  after growing it"). The new shared snapshot search also has the fix.
- Drop dependency that has already been applied.
- Link to v4: https://patch.msgid.link/20261105-james-cs-unformatted-per-thread-fix-v4-0-7759e0ce2449@linaro.org

Changes in v4:
- Change test snapshot size to 128K for 64K machines
- Put patchset depencency in cover letter text
- Link to v3: https://patch.msgid.link/20261102-james-cs-unformatted-per-thread-fix-v3-0-dbcb0c281b9b@linaro.org

Changes in v3:
- Keep the find_snapshot() callback instead of adding
  snapshot_has_wrapped() and monotonic_snapshot_head boolean (Adrian)
- Add auxtrace_record__default_find_snapshot() for the simple search for
  BTS and SPE (Adrian)
- Add auxtrace_record__snapshot_fixup() for any snapshot search
  implementation to use to update the pointers (Adrian)
- Reword UINT64_MAX timestamp comment (Leo)
- Fix disassembly test after rebasing onto exception sample fixes
- Only take 'perf_guest' into account if there is no PIDFMT_CTXTID2
- Improve decoding of old files by hard coding queue 0 for per-thread
- Link to v2: https://patch.msgid.link/20260821-james-cs-unformatted-per-thread-fix-v2-0-00c4fd0701b4@linaro.org

Changes in v2:
- Remove stale "may be reset to -1 in per-thread mode" comment
- Set CPU when queueing auxtrace fragments otherwise
  auxtrace_queues__add_event() overwrites the queue's CPU
- Link to v1: https://patch.msgid.link/20260811-james-cs-unformatted-per-thread-fix-v1-0-90565318f5f8@linaro.org

---
James Clark (19):
      perf cs-etm: Fix nVHE per-thread decoding
      perf cs-etm: Warn for invalid timestamp option
      perf cs-etm: Turn on context packet timestamps in per-thread mode
      perf cs-etm: Use per-CPU queues for per-thread mode
      perf test: cs-etm: Increase window size in disassembly test
      perf cs-etm: Don't drop previous target for kernel samples
      perf python: Expose sample instruction length
      perf cs-etm: Use instruction length in disassembly script
      perf cs-etm: Increase default timestamp generation period
      perf auxtrace: Turn Intel BTS snapshot search into a generic one
      perf arm-spe: Use generic snapshot search
      perf auxtrace: intel-pt: Use common snapshot pointer fixup
      perf cs-etm: Queue partial AUX records
      perf cs-etm: Don't print missing buffers in snapshot mode
      perf auxtrace: cs-etm: Capture wrapped snapshots
      perf test: Allow infinite named_thread loops
      perf test: cs-etm: Add test for per-thread mode
      perf test: cs-etm: Test multiple per-thread threads
      perf test: cs-etm: Increase snapshot size

 tools/perf/Documentation/perf-test.txt             |   2 +-
 tools/perf/arch/arm/util/cs-etm.c                  |  34 ++++-
 tools/perf/arch/arm64/util/arm-spe.c               | 147 +--------------------
 tools/perf/arch/x86/util/intel-bts.c               | 116 +---------------
 tools/perf/arch/x86/util/intel-pt.c                |  21 +--
 tools/perf/python/arm-cs-trace-disasm.py           |  22 +--
 tools/perf/python/perf.pyi                         |   1 +
 .../perf/tests/shell/coresight/per-thread-multi.sh |  76 +++++++++++
 tools/perf/tests/shell/coresight/per-thread.sh     |  48 +++++++
 .../perf/tests/shell/coresight/raw_dump_stress.sh  |   5 -
 .../shell/coresight/test_arm_coresight_disasm.sh   |   8 +-
 tools/perf/tests/workloads/named_threads.c         |   7 +-
 tools/perf/util/auxtrace.c                         | 145 +++++++++++++++++++-
 tools/perf/util/auxtrace.h                         |  18 +++
 tools/perf/util/cs-etm.c                           | 113 +++++++++++-----
 tools/perf/util/python.c                           |   1 +
 16 files changed, 420 insertions(+), 344 deletions(-)
---
base-commit: 4a7008f739a30ee4c22d9f21af362a5128f2628d
change-id: 20260605-james-cs-unformatted-per-thread-fix-50e723aa7f0e

Best regards,
--  
James Clark <james.clark@linaro.org>

