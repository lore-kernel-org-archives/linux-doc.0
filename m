Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861080;
	b=YMQCCX3KrgZasAERHe97CfNUKt5N96jz9+YPzI6r4AXnRaBUOk29wxGVl08u/e/W94FO
	 T3rotX0bvvsN9Ojq9U2yg06Sx2YsX/4C28bSBx1f3OXxNx9oHoLdfsDeWpMke4gxXRILH
	 gn3gJUCGokwUGO9woklw2eXgQOUz4nXTIOwCMu1shwocgnUM6tpdSojAcwijN8sGTGofH
	 ZrIpiG5P9zEEKndO3/yUcAcKUnDtJtY9IVmSQxDfyzRgxArqqNIHjPL0TwEpRKj/XyedJ
	 yaIULbHZLJFoHDi8X0oVnZaOywNzuMANHJOkN+xcvUicKsUV35CypiZ90l2iWorIpEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FCc9GtN9JApPR6rxJNlLRLZkUhr34n8jzqvkLcIZWJQ=;
	b=mwO8GSO2WVQxyoqwm7BS0qqqcfQqHHrAjXaQ0ne0sfkkPLPEUkBU4N/xI88DUUPV2xOH
	 MVsBgI5eln+YH0Hju7GAxnK4sPbe6yIwp2xtKWXcSeLblbxtWoxkOcsiYiG5mJp24dOYz
	 J14VOo5D5aZcXM5XG8GSsc/I0iakP9vTDIac1o73MHHlzcx29HRvB82k+oW6qk79ewFMz
	 79SCnluRR+i6SGhx2WU0yhyIJ4UXabJ3wWmWjkxfeyGac3KgABZQJlPHVpEb+qzIs9KZu
	 NwGGgfQrSXVpcco4oxbgD50QKkzf9mGZLGhgHIOM1QfxHtN41yFpqD51puaaUd5Nw/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0kIc7bb1;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C016606A334
	for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 13:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C016606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0kIc7bb1
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8f23e273f34so1031617b3a.1
        for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 05:51:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797861079; x=1798465879; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FCc9GtN9JApPR6rxJNlLRLZkUhr34n8jzqvkLcIZWJQ=;
        b=0kIc7bb13GlvsFMabp4GZINc8BBlBWvRj6hpZS2tGwc/cMej92SefVTFRk/mQhvFAw
         CxBRdV08NfioFdBPVjXiDqWUmEsqMXWS6e7K4Wv5uQHoAMBMU4UTj9Kmjt3aFoHa4r3S
         2SScE0WPzyWc06IvAmHujYkYClHb+17n4VDTI1ekUrLfO4rOdxH25kjIpspjdO+VfHcH
         4/geyXGM87YelIoJ9rTiMIN5YeO5a0g1tzhJx5IG3C0y+jJlPXLjdqqkG1qaQLwgpeNV
         T87W/HXO64HzvqYa1uG17N2PNLrz3mEv703uspmAPoiLWnDGGAnujnEdi15QRoXmG2Wz
         zMOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861079; x=1798465879;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FCc9GtN9JApPR6rxJNlLRLZkUhr34n8jzqvkLcIZWJQ=;
        b=UI7N6Jc+Yqmj52uOQIgv9XUX3pf48aYECIw1Cuai3zfsz3xmG28L1d3SHaXpLjq5Ta
         lGqQlq+sZ4UbeMG4vTQwZBTmC9ZEwefDqPuP2W8hbKzg7jco3QJbbj/6/6cRadTBJYDn
         lM1mfw7iuGxrCIpRoSjqln+rmDPZyUsYdfbQfjRK/zGIPIUxtPwYWfbSt+ZJRWsKdW/F
         Kmb2hxCCvsmWCeMlkgv/7aF9iC1uMTaKDESnxsVcJ96mGeCplvI3/KP7zBvjbUcjoKrp
         DrlbH7yyojpte+sU6lZ3t4IqRlTKbOlC+lfJnZyl0M5lDeDvFpPeAk4vFdo4SMm7BBlG
         DTbQ==
X-Forwarded-Encrypted: i=1; AL+hErH7C0qKqvBoJEolWD+KWZhmD8caLOtcd64mi9/Dz8dreDxqZ/9fJ6L9irwkdfJMN+Oaj9gV2D64JcA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1YjAlbeBlUgOGSSoaFrnyuh52UcEBQQSaEFgyrcvbDjP53VRE
	fdweNkZREzdwpez0d26epyxuRTEDvZqZNs8HvEYlz/QqSEsEe6JkZDqe
X-Gm-Gg: AZFdTZeDrXOq03zP7FqyTc/VR/Ov+GgHOXNys/gqUmzKMwuy16sLK3v46vKjU2Et533
	qANWx0xjDPSMgVzwc9SpSLGUoQN9TPr37yuMZmTLs0Fm3T+WMObnE725cpdV8NtfMjiKjFTUH+h
	HAdFREiauOAC8emf6TOD0luE1dpyDDo8vpYh8yYf0XCGMcfq+pVio4zL6vRuFnHoUCxdVDY5wBx
	VtcjYqYRvjd8gUmJAgOihbcJtKnJiH3OG9h14eWArilNpL5cwl8t4iMro/AujHYu3xW2ALbFzQT
	Czu2oeeuwtfCx/F+cgOhOYQapXGsz9zMDLSBeygRrYarKtl8ECKJE2PXyVr7UAa1Iz/c31NoaB2
	2DT22MUSH3SznocYabf4hY47O/sRvqYXOU3HYfkkLnk8i8dpVH34W+UpfJaWW76CetuhY2JrDv0
	Q6edczsXYRdqjLPKSy/lZNpq/HE/uFLmh248LKRLylXXTeMOqMywUo3vE6TKtxArgexV9CzAm3X
	naMLXnuDqJdohlDgd+Lb244PCbc04MphX/hIhu8hjM/pUkMH+zKams1o47ZaDAKFhdoCcSLKl0F
	8PDJZlgqRchheK5PNNo6djSQ5GMm54Zh/S77wxWYrp27ypyhQDvN6Wixqy+WkmMk0nCIpA9WSfg
	w9V+qhjULJH22oVkFHYdiEvjM/OMosyHvlwduBkuELpVQNpdsFSYDFH6J0Dkp/WpqOUVVM4c5jn
	x0j/CI202lb78Ui4790iLLwJGdCotHxbdnUw==
X-Received: by 2002:a17:903:98f:b0:2f5:34d5:54f3 with SMTP id d9443c01a7336-2f590d44603mr60173135ad.16.1797861079456;
        Mon, 21 Dec 2026 05:51:19 -0800 (PST)
Received: from MSI ([182.253.151.235])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212449sm46403945ad.25.2026.12.21.05.51.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:51:19 -0800 (PST)
From: Elvand Lie <elvandlie@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Paul Moore <paul@paul-moore.com>
Cc: Jann Horn <jannh@google.com>,
	Marco Elver <elver@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-perf-users@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Elvand Lie <elvandlie@gmail.com>
Subject: [RFC PATCH 1/2] perf/core: Require PTRACE_MODE_ATTACH for user stack and register sampling
Date: Mon, 21 Dec 2026 20:51:00 +0700
Message-ID: <20261221135102.1770-2-elvandlie@gmail.com>
X-Mailer: git-send-email 2.50.0.windows.1
In-Reply-To: <20261221135102.1770-1-elvandlie@gmail.com>
References: <20261221135102.1770-1-elvandlie@gmail.com>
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

When perf_event_open() targets another task without CAP_PERFMON,
perf_check_permission() checks PTRACE_MODE_READ_REALCREDS unless
attr->sigtrap is set. However, PERF_SAMPLE_STACK_USER copies up to
~64 KiB of the target's live user stack into the caller's ring buffer,
and PERF_SAMPLE_REGS_USER / PERF_SAMPLE_REGS_INTR expose its
general-purpose and SIMD registers. Because Yama only enforces
ptrace_scope on PTRACE_MODE_ATTACH (and SELinux, AppArmor, and Smack
likewise distinguish READ from ATTACH), an unprivileged same-UID
process under default kernel.perf_event_paranoid=2 and
kernel.yama.ptrace_scope=1 can bypass Yama and read a sibling
process's stack memory and registers even though ptrace(PTRACE_ATTACH),
/proc/<pid>/mem, and process_vm_readv() are blocked.

Upgrade ptrace_mode to PTRACE_MODE_ATTACH_REALCREDS in
perf_check_permission() when attr->sample_type includes
PERF_SAMPLE_STACK_USER, PERF_SAMPLE_REGS_USER, or
PERF_SAMPLE_REGS_INTR, and document this in
Documentation/admin-guide/perf-security.rst.

Self-profiling, descendants and PR_SET_PTRACER under ptrace_scope=1,
basic counter/IP profiling and frame-pointer callchains
(PERF_SAMPLE_CALLCHAIN), and CAP_PERFMON profilers (which already allow
CPU-wide sampling without CAP_SYS_PTRACE) continue to work unchanged.
Unprivileged DWARF unwinding (e.g. perf record --call-graph dwarf
-p <pid>) or register sampling on non-descendants under
yama.ptrace_scope >= 1 will now return -EACCES, matching gdb -p and
process_vm_readv(), and confined SELinux, AppArmor, or Smack domains
without CAP_PERFMON will be checked against attach permissions.

AI coding assistants (Antigravity, with Claude Opus review) assisted
with auditing perf_check_permission(), drafting this patch, and writing
this changelog.

Link: https://github.com/KSPP/linux/issues/117
Signed-off-by: Elvand Lie <elvandlie@gmail.com>
---
 Documentation/admin-guide/perf-security.rst |  8 ++++++++
 kernel/events/core.c                        | 12 ++++++++++++
 2 files changed, 20 insertions(+)

diff --git a/Documentation/admin-guide/perf-security.rst b/Documentation/admin-guide/perf-security.rst
index 34aa33432..f85a4c6cf 100644
--- a/Documentation/admin-guide/perf-security.rst
+++ b/Documentation/admin-guide/perf-security.rst
@@ -93,6 +93,14 @@ CAP_SYS_PTRACE capability is not required and CAP_PERFMON is enough to
 be provided for processes to make performance monitoring and observability
 operations.
 
+When targeting another task without CAP_PERFMON, events that sample its
+user-space stack or registers (``PERF_SAMPLE_STACK_USER``,
+``PERF_SAMPLE_REGS_USER``, ``PERF_SAMPLE_REGS_INTR``) require
+``PTRACE_MODE_ATTACH_REALCREDS``, allowing LSMs such as Yama to restrict
+cross-process memory and register inspection. Events with
+``perf_event_attr::sigtrap`` also require ``PTRACE_MODE_ATTACH_REALCREDS``
+unless both CAP_PERFMON and CAP_KILL are held.
+
 Other capabilities being granted to unprivileged processes can
 effectively enable capturing of additional data required for later
 performance analysis of monitored processes or a system. For example,
diff --git a/kernel/events/core.c b/kernel/events/core.c
index 466f76ba5..2a3874cae 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -14112,6 +14112,18 @@ perf_check_permission(struct perf_event_attr *attr, struct task_struct *task)
 		ptrace_mode = PTRACE_MODE_ATTACH_REALCREDS;
 	}
 
+	if (attr->sample_type & (PERF_SAMPLE_STACK_USER |
+				 PERF_SAMPLE_REGS_USER |
+				 PERF_SAMPLE_REGS_INTR)) {
+		/*
+		 * Sampling user stack memory or registers exposes target
+		 * process memory and execution state, matching interfaces
+		 * such as /proc/pid/mem and process_vm_readv() that require
+		 * PTRACE_MODE_ATTACH when CAP_PERFMON is not held.
+		 */
+		ptrace_mode = PTRACE_MODE_ATTACH_REALCREDS;
+	}
+
 	/*
 	 * Preserve ptrace permission check for backwards compatibility. The
 	 * ptrace check also includes checks that the current task and other
-- 
2.43.0

