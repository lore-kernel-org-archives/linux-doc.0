Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686204;
	b=OPCrN9JK7fSYIW7q7gExRnbUsoFFloh/ar4ld5QvPEJaBFVLh2s8+bo4oHVjYw612QeV
	 H4YtkvG2XgYj80sHkBCgqylZUXV21IE9Et5hmihVHkMSbTPKWxMgQNwyA4rwPHHeOI8kO
	 iBK2zYPnvtJv78o5LL6eQLYZPeB/U0ghUdOykF2VphdA1Trs/EogfhRrZt3tc5/49fZjr
	 1yFfBEmGSZQzXg5bpcYkzhplc/rWeZljUM0X5akg3sNliXMYTyNz0ZgB4u951VRRo3q3P
	 kKWDbfPrh7HGvpXaZnx0G4rqyr9wcDo4MOrwvXjRmlyrPpXL7liKQgICXssaxCRZUDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fAPX0A8UZyu/vJI9jV1z9bJVpBd/DleRPvnOFxR1MEM=;
	b=S2L7+rSiSVzgRg1RdWy1hyW0vHIeiqSriXe7cEbJX2xRaJgrhMA+wgkhmFv5m37c2pyJ
	 3vIoTSwNos/oWi/DWj3eqvSWT7PRltxb3krYVQtCmzj12gqlkgaoxGJXUg0PBLsGmdX72
	 7CZtuixQD1H6BsiGGbHYe8wES0k5ljUUVHMNycTkUsWEfP8faV0MuW0YmEEBfZyK3FujI
	 amr8rG4BTIqu1XyFGdE5h3V4BG7P/JSJ8wmHrNwqID43V7KYmNl2OD111KViAFOQVfCXS
	 eMNUz5ricjMCpYe1Ydl0QBfUjb6suZVVu2KQgd6VZ/Nd5z7YOvV43gH8WoSj1xjUaMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEr9HSQw;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B13A2606A683
	for <linux-doc@vger.kernel.org>; Thu, 31 Dec 2026 03:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B13A2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEr9HSQw
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so4334344a12.1
        for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 19:03:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798686203; x=1799291003; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fAPX0A8UZyu/vJI9jV1z9bJVpBd/DleRPvnOFxR1MEM=;
        b=KEr9HSQwG0HJrBZX/i8YoUkEDewzZev4H5F640tnx+37CTkCtC9Eupa82v2UaBKH4e
         sw73v3Bv4QNdj9obEAOOnsN4C0SW3IjobQG7kLZuzERnh25TPIU2F2RQ33l5VE2xlq88
         oi/6cC0w7SiYzdCLfqnbkWOT8JP+e0b5PzGyRgepB9jB2yjZ/Ar87Le3FHZ4bYSxXzHk
         D9BAM+NcngDKubsBHXxTUAdTMAxX1G2zyIYt4iaiZ5W9sIGG106D4lcPtfB3JP0QkVv/
         DQmUNWMTqhyYr0EQW/+N2DkpMBNHvvyjQxRh/58RXh4qWbdRABPfzEAB/O92B3/18D4e
         IgUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798686203; x=1799291003;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fAPX0A8UZyu/vJI9jV1z9bJVpBd/DleRPvnOFxR1MEM=;
        b=kC5BDE/sIh43OYxzKITcbHiX6cI7ZRRd9KjzA+FQ0CzhNWVLcslJ1oo0Dju8OxZqLT
         rW+lk89BpsgmszjGugN2+G65Jh+udqLZhd1jjtfzxqjDKZl5LvkuubNZ6Br6WYI4qTcg
         DXjxWbiJQLfAAfMInmOMLLgkAlBVgda9IEgwuQkUeSU/bT9FvHVUqVWGz47B8u4FTlFD
         Wlgxh5DvBZwBSi3eLWrsLFNkVk+SElsL1G9EzBlA2mP8FxlGX9EewL9g03v5uBn7/E3G
         Y7bQAn1fQx354QyX2CgY+3JfrX6b618z/qP0nhtlUM2JK3Vm5YkzbiZ8zkl5+pNR9zVL
         BmeA==
X-Forwarded-Encrypted: i=1; AL+hErF9oxY2u8FBxMEmxExBypJF5fotgKFzQcBmIGxtiha1eOjlrIuc2L9iL3LABM4mhErsQvoQ1iIrsxU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3o6pwadcxBe68VNhjx8wBEOstzsrKdtTzaOFMXvrm4RD1XiF8
	k7w8KUXXNsMRHLvK5D6Z3hXKLpjUcta5EEZoE6dbZw1Rm54SkiDlTjUH
X-Gm-Gg: AZFdTZc77WtJlouJD6ffPhxC4g/14qMMtuFpRVtxaD9rno1cyKiUL01T4G1TJpHIncT
	ptoaWlJ6LtLxSbApSIbK3EhX9lU2+th5vGZ1lzvEj1wVnQcLZSU2LPmRp8cpB9RT28ygXqaswz1
	ZSC0L6ySM0TqeLs31jucNSY0njWLjTSybwK0Vofbqzrw4lZ4HPVjhXwGz6l8yeX3RHAkNpZVI4i
	BDBYtqUtPKkKRDGBsjcn7PzWUxOPnlTtp6lqox12U9l0UYIzTQ2yvstQ4rCBb/JsiivddE55WLY
	0fPIyOww/0lcma3ZCiRiCk3ozm9l2iiLpot2UR6VP0FPMA3mVR77o3zNyjcXRQJrPbmZxxwMDLH
	F/a83joTlr+q/2p1QUieTgJMoiyWv4T9gl2YRVxH9e0seGBINia6kMyRzcsZ23DvlmYg0Vs3pYg
	/nxsw3dfcbm7GaJgfkxaV6pNcdNH7w2Hw+DQXLIMvl07c1nXyewH1QvsZk6jd9hWz7mf9Stu8/n
	juiJRbd5to2v8OSrzayotJi3PAuYX4SsMbAKHqHcCUJgHjg50b5qBNVJifW4rOowQGC7JswIrUW
	S70RvFaD2xTJqrLDnkDpSrAbs864peopX4SnXG3nK1mgJssN3rP/dHkPxdViJ1uDeUfr9QvZ/cR
	d5EvTUeuAcw==
X-Received: by 2002:a05:6a21:8a87:b0:428:329a:5bd0 with SMTP id adf61e73a8af0-430dabefd61mr24921887637.1.1798686202809;
        Wed, 30 Dec 2026 19:03:22 -0800 (PST)
Received: from localhost.localdomain ([112.10.199.210])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4a091b852sm4847823a12.1.2026.12.30.19.03.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:03:22 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-trace-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] tracing/boot: Allow disabling events in the bootconfig events list
Date: Thu, 31 Dec 2026 03:03:16 +0000
Message-ID: <20261231030316.481940-1-xqjun0315@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Tracing a subsystem except for one noisy event currently requires
listing the events to enable individually. For example, writing
"sched:*" followed by "!sched:sched_switch" to set_event works, but
using the same entries in ftrace.events leaves sched_switch enabled.

This also makes boot-time tracing behave differently from replaying
the same bootconfig with bconf2ftrace.sh, which appends each entry
to set_event.

Handle a leading ! as set_event does and pass the remaining selector
and the requested state to ftrace_set_clr_event(). Process entries in
order so a later entry can re-enable a previously disabled event.

Made with an AI coding assistant, reviewed by the submitter.

Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Tested on x86-64 under QEMU with lockdep enabled, using:

  ftrace.instance.demo.events = "initcall:*", "!initcall:initcall_start"

The demo instance recorded no initcall_start events and retained all
231 initcall_finish events. A control instance tracing initcall:*
recorded 230 starts and 231 finishes. Also verified re-enabling an
event later in the list and cancelling a pending :mod: entry before
loading trace-events-sample.ko.

 Documentation/trace/boottime-trace.rst | 6 +++++-
 kernel/trace/trace_boot.c              | 7 +++++--
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/Documentation/trace/boottime-trace.rst b/Documentation/trace/boottime-trace.rst
index b366559bb1..939263b424 100644
--- a/Documentation/trace/boottime-trace.rst
+++ b/Documentation/trace/boottime-trace.rst
@@ -79,7 +79,11 @@ ftrace.[instance.INSTANCE.]cpumask = CPUMASK
    Set CPUMASK as trace cpu-mask.
 
 ftrace.[instance.INSTANCE.]events = EVENT[, EVENT2[...]]
-   Enable given events on boot. You can use a wild card in EVENT.
+   Process events in order, using the same syntax as ``set_event``.
+   Prefix an event with ``!`` to disable it. For example, to enable all
+   scheduler events except ``sched_switch``::
+
+      ftrace.events = "sched:*", "!sched:sched_switch"
 
 ftrace.[instance.INSTANCE.]tracer = TRACER
    Set TRACER to current tracer on boot. (e.g. function)
diff --git a/kernel/trace/trace_boot.c b/kernel/trace/trace_boot.c
index 2517759e79..7578e22da8 100644
--- a/kernel/trace/trace_boot.c
+++ b/kernel/trace/trace_boot.c
@@ -89,13 +89,16 @@ trace_boot_enable_events(struct trace_array *tr, struct xbc_node *node)
 	const char *p;
 
 	xbc_node_for_each_array_value(node, "events", anode, p) {
+		bool enable = *p != '!';
+
 		if (strscpy(buf, p, ARRAY_SIZE(buf)) < 0) {
 			pr_err("String is too long: %s\n", p);
 			continue;
 		}
 
-		if (ftrace_set_clr_event(tr, buf, 1, false) < 0)
-			pr_err("Failed to enable event: %s\n", p);
+		if (ftrace_set_clr_event(tr, buf + !enable, enable, false) < 0)
+			pr_err("Failed to %s event: %s\n",
+			       enable ? "enable" : "disable", p);
 	}
 }
 
