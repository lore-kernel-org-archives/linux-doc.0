Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686417;
	b=fI5AuVR93FPT3OUR6m9qxIEKA667Kmay6FFHHjOD3l5Zt/8j2GmNheecX+wvVb3EpwVA
	 IlLTA0seaLfQjz1NGMeGT8htDwVEm6S8/hzTEYmmm0azongsV6mkrBaikoJJdfpLzvb8O
	 jtSFKxUCc+KJFQETNg6ibgmKfjiCKrB3cLk/MT3fY809yKYsAWXlfUlYU0YuBC0z+YgDW
	 x5/lupPEghmn7zGBRg5sTBvdIsRtp/92n2QfwIHhksXkVfRxhEH28IsGm+bHjftqSCLUQ
	 Gv/YLuEMg9+USf/u56c0vQ/78QQn/DbKy9zbOnIqFT42kWgG9bmpVRwBuPL9gnkckyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gb3td6mpJZFxUqpzjZQc2nevK5FoM1vMoK96FA61PZ4=;
	b=0f3LBtokub6UOcrlFjNSHJWQFfBd6SRJreDs2wcif3G3xagKj9//gX4hyEfeI/bOt04f
	 TDj4fat3fGhaVHNqFBxa94B0I4oDGeLWX6psjHXd9wyh8F8kxVPhk5Rwv7YxKpSnc6gXc
	 YysAf1oIAfleapLcem7auMrswB30geR/N4oVOyYngm6XfYV/7r4iyr/mdMyrILlppQKqz
	 zU29kj8wDw6T6dEx8R52zfHwPgr2mA8OESIHqPOOPL1EMKlzWaX6+aO6ETpttJBoFUfkE
	 nqTmPgtuPOgTimPW364jxGow15/YVDtUVoJ0opvWgS5g56BxBVu06uEh5InecLAXbsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oK96kVrC;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79DF6606A691
	for <linux-doc@vger.kernel.org>; Thu, 31 Dec 2026 03:06:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79DF6606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oK96kVrC
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8f23e273f34so3489812b3a.1
        for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 19:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798686417; x=1799291217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gb3td6mpJZFxUqpzjZQc2nevK5FoM1vMoK96FA61PZ4=;
        b=oK96kVrCUELgAXN+5Fb6pUBrolSDUqU6H7KSgFJf86QuKsXeBtDNzyp6IG107c+e/Q
         kPN3LxZUfrZHfXgqFsMzYvzldL2l4XIEswjG0v24oFiGUt8XXzfQnY7t+SjjsFbj5tID
         Og6fZ5wPHfiahAbv4cyn+WPN1E+h4j40AkaJ8/5qG3HeQ4JK0UkR2vv5NPvVnXKQeL/h
         +w45O6Aybiksfgg5J+MT2pzzXbGEmuSKSZ7ua36KFrFq5jwuLq7Ww8wRWWfhRREA0zbM
         iKALPv7WnzzuqGUTG0vn4HS029sVdDVIPHJaNwW6i4PgjYVYKTz1Hior+KqUYcPKS3LV
         MDnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798686417; x=1799291217;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gb3td6mpJZFxUqpzjZQc2nevK5FoM1vMoK96FA61PZ4=;
        b=iA91X7QVgDylC9Ngt3TcPMKdRiOrTG58SWIGMuIbLe7OUVUYmcuq/u3ER3J09z6iY9
         Dq5Su6mXv5GtFxdOlCr7g34Czy0/fFHH/99xy9Y6Wt/GaxuenIT2c5cJGKzlEHwgX9YG
         XJjmaIBAv9U8BdPDnBWdCm3ONrAaVIs33u9qyPXT8mp+preTBN91CwGS8Hh4Uod3hr7w
         BV8ftFuNfPIPx1fvFvR9TrF1G16Sa+/woeq/21yhyv4+jPsYktDGYX3adsgKoV/dhQvp
         CHM1Mxn34swA4XcuudWdsri2gSvuJ9xEStHAvyVfpSP+W8zpi2B68C7d1YdYx13K2Vk1
         MEig==
X-Forwarded-Encrypted: i=1; AL+hErE4CvC2qdVXsrTTCckK8/JBToFNaqaHfbpm3LMJNvJLpaQ3LPgzuRRIPVHTJQEjA1HUWdg8PpreHuk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGuC8pssT7PSPDd/b+ydUG8hfJALyD5LFXdOBr0X7pf/eyPH15
	r/gWmd4FZqMf7Dm8DyqoIu0pXNUWGOyBXgCw1X3O+aCgGLHr/NoKkM62
X-Gm-Gg: AZFdTZdRbEB9Iy1o6sqeLJ+omN2MobhYscFqpLRYDob9NmQyRY6+4ItubvAKbX6D05T
	eEdlOtu/+Weoo7CcPenpIPTD/3z4FR46j4vsDVU7qui8WRzd/beB50LYSCHDx0dkW3swrW/gsG5
	C8DagKx6ZeghRt8v8I8UvLgedcKSA2UPVMwg8jD3s+rSkSYkkMYnt0ypJW05kTxYCmKpPOgZPHU
	8vn9AK3bk81erAcTTL0JKAhPybAsqzXwIPD0vKLUdwWdu6esyeKxzIflKSjTDD/A9U5lwzBo4bf
	mZBNh8b0dbKx/6APTodfhjw61NnKj3nhYWvP9FGXKtlGNI6cNAvDSSxUYrPASFHsIZ3BKLmR2EL
	fFlP1PqO6ijr/K1Mcu0aD44SHQeEAO61XfqGW+GQOs5hbdYhqNkjw5uzWdzR5jYWFWdnfYvBo4N
	Qg9vnE6u7S9CjEK2OMO/1mWQSHaOswiteDGgv+aiZGi3FRdSLUcZXpVFMOGIQ1CjuxSdUFKWhnO
	2xvF14E8r/ng694tA/U6tZ8feEceN0KN/5YvFFlP8BU+G8UqJHOj/cf1Vn9ehSNjV5JJ6RM9Imy
	+WsgKbsLVvJ/GEwWLhSj7kc/kUGHraAt/j0bt55b+Rop0e/g6xqqQEoUEjZ34Y6U
X-Received: by 2002:a05:6a00:3d0b:b0:8f2:2d0a:c739 with SMTP id d2e1a72fcca58-8f274c655e4mr24211482b3a.13.1798686416594;
        Wed, 30 Dec 2026 19:06:56 -0800 (PST)
Received: from localhost.localdomain ([112.10.199.210])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628eef4sm25741952b3a.46.2026.12.30.19.06.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:06:56 -0800 (PST)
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
Subject: [PATCH] tracing/boot: Support nohitcount in boot-time histograms
Date: Thu, 31 Dec 2026 03:06:51 +0000
Message-ID: <20261231030651.509145-1-xqjun0315@gmail.com>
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

A histogram that shows hitcount.percent also displays the raw hit
count by default. To hide that column at boot, users currently have
to write the entire trigger as an actions string instead of using
the structured histogram options.

Pass the nohitcount flag through to the histogram parser so that,
for example, the following reports just the percentage per PID:

  ftrace.event.sched.sched_switch.hist {
      keys = next_pid
      values = hitcount.percent
      nohitcount
  }

Let the histogram parser reject requests that would leave no value
to display. Emit the same flag in bconf2ftrace.sh when replaying the
configuration through tracefs.

Made with an AI coding assistant, reviewed by the submitter.

Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Tested on x86-64 QEMU with sched_switch histograms. Compared structured
options with a raw trigger, checked numbered and paused histograms, and
replayed the command emitted by bconf2ftrace.sh through tracefs. A raw
hitcount alone with nohitcount was rejected as expected.

 Documentation/trace/boottime-trace.rst   | 4 ++++
 kernel/trace/trace_boot.c                | 5 +++++
 tools/bootconfig/scripts/bconf2ftrace.sh | 3 +++
 3 files changed, 12 insertions(+)

diff --git a/Documentation/trace/boottime-trace.rst b/Documentation/trace/boottime-trace.rst
index b366559bb1..d91fa8e849 100644
--- a/Documentation/trace/boottime-trace.rst
+++ b/Documentation/trace/boottime-trace.rst
@@ -154,4 +154,8 @@ ftrace.[instance.INSTANCE.]event.GROUP.EVENT.hist.[N.]values = VAL1[, VAL2[...]]
   Set histogram value parameters.
 
+ftrace.[instance.INSTANCE.]event.GROUP.EVENT.hist.[N.]nohitcount
+  Hide the raw hitcount column. Specify at least one value other than
+  the raw hitcount, for example ``values = hitcount.percent``.
+
 ftrace.[instance.INSTANCE.]event.GROUP.EVENT.hist.[N.]sort = SORT1[, SORT2[...]]
   Set histogram sort parameter options.
diff --git a/kernel/trace/trace_boot.c b/kernel/trace/trace_boot.c
index 2517759e79..c65c236ddd 100644
--- a/kernel/trace/trace_boot.c
+++ b/kernel/trace/trace_boot.c
@@ -416,4 +416,5 @@ trace_boot_hist_add_handlers(struct xbc_node *hnode, char **bufp,
  *	keys = <KEY>[,...]
  *	values = <VAL>[,...]
+ *	nohitcount
  *	sort = <SORT-KEY>[,...]
  *	size = <ENTRIES>
@@ -451,4 +452,8 @@ trace_boot_compose_hist_cmd(struct xbc_node *hnode, char *buf, size_t size)
 	if (ret == -EINVAL)
 		return ret;
+
+	if (xbc_node_find_value(hnode, "nohitcount", NULL))
+		append_printf(&buf, end, ":nohitcount");
+
 	ret = trace_boot_hist_add_array(hnode, &buf, end, "sort");
 	if (ret == -EINVAL)
diff --git a/tools/bootconfig/scripts/bconf2ftrace.sh b/tools/bootconfig/scripts/bconf2ftrace.sh
index c8fe37e205..1f4ef0f174 100755
--- a/tools/bootconfig/scripts/bconf2ftrace.sh
+++ b/tools/bootconfig/scripts/bconf2ftrace.sh
@@ -142,4 +142,7 @@ print_one_histogram() { # prefix
 	print_hist_array $1 "keys"
 	print_hist_array $1 "values"
+	if xbc_has_key "${1}.nohitcount"; then
+		echo -n ":nohitcount"
+	fi
 	print_hist_array $1 "sort"
 	if xbc_has_key "${1}.size"; then
