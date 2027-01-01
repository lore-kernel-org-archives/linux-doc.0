Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798796071;
	b=TVW00Fmb9Q9rlQS0Nt+H26sfr9IMOkfRTlvc8JdsJ90rpL4b7q+ppPn49C69ZnZmp3gx
	 o6npcQaU5rTBJogfGjCF/q2VeiDQMeOK+B13d9qQexumJbPlBXBVFo7PnItFR13eUL26w
	 223cb0uufIv5bPofo7aJc/b1SqDk58cSZ8aBwLuBXyWXysiCzMpMlrHtpC/OUMFmvc78h
	 Pa4ApxOi3o97MCyuZywsfcpMn1rSyfX9oGIb5AOJlfqCMuVKi5EKPmGK8PDunXjBYKYS7
	 1NmRY5WrEwXPP5z99YH5mZfIS/3MEjtjvKSiyRHSTcG+0ypOP3wA0uUQe0fry0kgJcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798796071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wGUz5PrB9VYZFZBczjRKugXwZLvSgxBQeNWc0rIG67w=;
	b=T1WRntMoj2zHd38nueCzGpGo53UE04cA71pGorRDmKwMqGHO4jIjz4cEdBQ360zCro5N
	 tiPFVnzGzU3cB4M18Zxtoqt5VmAxL5egxKsU6N9slQeUUwQ5KMRtmLrJ06/MqGAOP7+Ys
	 bTWvjwvCsph8qCkM2L88hwQcVYClAsXf/VA1P4QEW0k67PsXseielb8jAGI1wvhhVuWbg
	 PLsNnvZ+hXF0i6vieSknG+6wIhukeaTWWKU4OPCoiwVg4ictag6Y2w5Zs1VWU6K7xaTA5
	 lIx+14bGxSfLrs/jvUvH+ytIXLRAnYHJ35ycG/uqej9SL8F22ZCnZsJMf0Pij/+5Vuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lpKINTNG;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C375606A31F
	for <linux-doc@vger.kernel.org>; Fri,  1 Jan 2027 09:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C375606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lpKINTNG
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1d6231bbce7so6482899c88.0
        for <linux-doc@vger.kernel.org>; Fri, 01 Jan 2027 01:34:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798796070; x=1799400870; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wGUz5PrB9VYZFZBczjRKugXwZLvSgxBQeNWc0rIG67w=;
        b=lpKINTNGY2eemAf7Sg0bN58VE5wUSLFwpd+sQUrAs1+DT/f//X7D4EoQlq76Od2Yuw
         ptiu12mClciIQFQ2Qf53CZKhheO14Gtl3uJJxNWiehbl2uOOsqtgKL0FAVDbkOs9KkhT
         5YAlRJLjxBBf1QVh7J1kWDNTcnXGhfjeYweUe9Vx0b9gl2Po+HLFSWw1XwoLtJn1gDzR
         37Pwk61ML09wDKiBkRrndngKCIoa38kDuBWjaoyc7XM2wZXrW5GnZCWb5bwyQWrHgpFK
         UAuxVsKC5ZLf3/T8IuSJ5tsMrWFyKHEX25dPL7cyasU74Wq6xsqPz/U3dWtfLmSEh6cI
         sLvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798796070; x=1799400870;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wGUz5PrB9VYZFZBczjRKugXwZLvSgxBQeNWc0rIG67w=;
        b=ICZqsdD1KcGA4oVYAMJ3nwpG+5SM3+wTclD1ijGgQFNuQx7AUr8BN58SXu285fjrvR
         em9CvZ+LdfYtT3l3TcusbHj+yK58nZem4kXgRpyUGCR+2Q8hEnAeHkncI2PBc18sPW4x
         swQOKfMOuxNppFduaGnCSq/SWl0bOCGPgx0BCsZhkmRq/8eZ6BvNrwuziDGi4rnbBAsH
         9VAP/8r6N6ZqI0JCdeo7wx4QNfIDJ2Cr4Iv6pYtp/eF7BUL9GseJvMdhmgyqhV0h1Zll
         ReCGeZ1woZFOczx6Cs/MoYx3MFR0v1sVH3GqSStblxIOlSu7NP7fXHNtoyL/IzmuNdHD
         6Nfg==
X-Forwarded-Encrypted: i=1; AL+hErG94X467mTblDnt8uPwnB8G9931PiYvUcO3dn24sk6WrhEd1eRPCpQOsGXLl3qBknoijJpulF9YUeg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrgWzI7TyoARz30lFNwwfOrpZnnn4DhrzVEAo4NfcioL/ZIWd+
	CdnZRlE437WpeBrMCO4QHV/1Vohl96E9q72uUnFw68FA2pMIxeszFoQ5
X-Gm-Gg: AZFdTZeKxkTKrwaK5gif1ukzBPca3QQdOqnj+6OcPqFEufKdj2A/7SN0zjTO8uVKEnD
	bOaPDReQSX0nNwXOXJrz/Qg8a+aEQg3JyqC63M5rQSsbS1lGDQj1dagNi5ZglS2slXKGOqNzWa6
	Bxzhy4SIsgOkW/IiVx9YNVnIGbHEIrzyaPDneICvQM11rWATuG6tH0rIzAVQRuacb3XVzlcr8RQ
	pF6lFEBRQwTdsG/qPXareplN8F7TibIDsxnMM6tTXRns6NGsRzuOSORHbJnBBuR5Pa+PIJqAA0M
	A1Xlokc827ZaBt/B3JdmUPJdqmodJRCViqOIj3r4ri5eqoVySzKa4AlLwRw7c2hUkO7ka1gjLAg
	YCoH0aiguOXbDmnKoQBHdJsaPgsaxzgbVW8zShruopSv5zQVXUOnXg3VTOHvB3gLYC1kx/nm5b0
	TS9MId+Nj/EGUzU+5zSCdm9LJ2KWRag8cTh6mIya4ysLgqsVWkwnxVhLT5kK27R4xiecdiqyW24
	BB6TwwW3JtXls2WKvb11iWclX+lUkArF5aYyKX8xNKwdak/4q3CYUbND8Y9qVZUpXMQ9SWYsC18
	kborLajt5zZun71dPZ5yMU86GPJ2/kwb5Hq4d5U9dcTeWu9wgMd2J+rXwbGjB937jJw=
X-Received: by 2002:a05:7300:5b83:b0:38a:55e5:5aa2 with SMTP id 5a478bee46e88-38b27893c5amr47221387eec.13.1798796069576;
        Fri, 01 Jan 2027 01:34:29 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm81897232eec.8.2027.01.01.01.34.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 01:34:29 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Seokwoo Chung <seokwoo.chung130@gmail.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 0/5] tracing/fprobe: Support comma-separated symbol lists and :entry/:exit
Date: Fri,  1 Jan 2027 16:34:17 +0700
Message-Id: <20270101093422.1854878-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

Take over Seokwoo Chung's fprobe list-syntax series [1] per Masami's
suggestion, rebased onto probes/for-next and updated to address all v6
review comments.

Extend the fprobe event interface to accept comma-separated symbol lists
and wildcard patterns with ! exclusion prefix, and :entry/:exit suffixes
as an alternative to %return. Single-symbol probes retain full backward
compatibility with %return.

Example usage:
  f:mygroup/myevent vfs_read,!vfs_write,vfs_open:entry
  f:mygroup/myexit  vfs_read,vfs_open:exit
  f:mygroup/mywild  vfs_read*,!vfs_read

Changes since v6:
  - Reorder "fprobe: Support comma-separated filters in register_fprobe()"
    to [1/5] and drop the forward-reference paragraph from its commit log.
  - Add [2/5] loosening the README requires string in existing fprobe
    selftests before the README update so bisect stays clean.
  - In [3/5] (trace_fprobe.c):
    * Place filter right before nofilter and keep struct trace_probe tp
      as the last field of struct trace_fprobe.
    * Remove list_mode (use filter || nofilter instead).
    * Rename parsed_filter/parsed_nofilter to filter/nofilter.
    * Move the $retval check back inside parse_fprobe_spec().
    * Report NO_EVENT_NAME (instead of NO_GROUP_NAME) when event name is
      omitted for a list or wildcard.
    * Pass filter/nofilter ownership into alloc_trace_fprobe() without
      extra kstrdup().
    * Preserve full symbol string in parse_fprobe_list() (parse on a copy
      so dynamic_events shows the full list), reject exclusion-only lists
      and empty tokens after !, fix error offset on trailing commas, and
      preserve BAD_ADDR_SUFFIX error reporting for invalid %/: suffixes.
    * Remove stray trailing whitespace.
  - In [4/5] (fprobetrace.rst):
    * Document (SYM|PATTERN)[%return] for single target, require EVENT1
      for multiple-function syntax, clarify EVENT1/SYM, and add PATTERN.
  - In [5/5] (fprobe_list.tc):
    * Add wildcard pattern with exclusion test (Test 4) and drop the
      obsolete UNSUPPORTED note now that [2/5] fixes existing tests.

Testing:
  - Compiled kernel/trace/{fprobe,trace_fprobe,trace}.o with W=1
    (0 warnings).
  - Booted an x86_64 kernel with CONFIG_FPROBE_EVENTS=y and CONFIG_KASAN=y
    in QEMU and verified all 25 test assertions (list entry/exit,
    explicit :entry/:exit, wildcard with exclusion, legacy %return,
    dynamic_events output, and all negative/error_log cases) pass with
    0 KASAN splats.

[1] https://lore.kernel.org/all/20260205135842.20517-1-seokwoo.chung130@gmail.com/

Cong Nguyen (1):
  selftests/ftrace: Loosen fprobe README requires checks

Seokwoo Chung (Ryan) (4):
  fprobe: Support comma-separated filters in register_fprobe()
  tracing/fprobe: Support comma-separated symbols and :entry/:exit
  docs: tracing/fprobe: Document list filters and :entry/:exit
  selftests/ftrace: Add accept cases for fprobe list syntax

 Documentation/trace/fprobetrace.rst           |  17 +-
 kernel/trace/fprobe.c                         |  30 ++-
 kernel/trace/trace.c                          |   3 +-
 kernel/trace/trace_fprobe.c                   | 209 ++++++++++++++----
 .../test.d/dynevent/add_remove_btfarg.tc      |   2 +-
 .../test.d/dynevent/add_remove_fprobe.tc      |   2 +-
 .../dynevent/add_remove_fprobe_module.tc      |   2 +-
 .../dynevent/add_remove_fprobe_repeat.tc      |   2 +-
 .../dynevent/add_remove_multiple_fprobe.tc    |   2 +-
 .../test.d/dynevent/btf_typecast_accepted.tc  |   2 +-
 .../test.d/dynevent/dynevent_limitations.tc   |   2 +-
 .../ftrace/test.d/dynevent/fprobe_args_vfs.tc |   2 +-
 .../ftrace/test.d/dynevent/fprobe_list.tc     | 116 ++++++++++
 .../test.d/dynevent/fprobe_syntax_errors.tc   |   2 +-
 14 files changed, 332 insertions(+), 61 deletions(-)
 create mode 100644 tools/testing/selftests/ftrace/test.d/dynevent/fprobe_list.tc

-- 
2.25.1

