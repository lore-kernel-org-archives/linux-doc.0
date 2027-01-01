Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798796078;
	b=s7LL3f2mtRDWOFgJpGr/MhN9t6oE6GQHcoPY716WrZtuCHUTaxkBUUhpHTx/35xi+dnt
	 qBAZRVj3Z1D9jqhNmPM55/7PGiJQcG77J3tYvd7/uhOHBHEXuvsoBmrItlmOsPKPKDMNJ
	 AvaRVwDg8TbBt9HA+sUoOnMuUPpoQgW0Bds1hL3DOvdD/gCFTCL1WO/Sg4+p3Fb7fU4Ea
	 8yuKrJy6I04ud9/WBruqAeWrKG9eYojDOsm0ciqrAG30CBRGq7aaIV/3Cyey2RbL8x2Sa
	 6ow9WMho3Rf+6gSRY3+89lw/CfzRlFeqqy5sGAoz2xvF6TswOQsIjklt5OBstgpgJbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798796078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V7iEe61UDryFIE1JNxsr5Uo2KRxmCMWloJjWH+/ELn4=;
	b=rfsna9GvCjCbUW9sp5eASv7CfjF0+W93V/dLWCmSSDZmJbH7UziM9C1nxofAY1z/aUk1
	 ag4NzEccO7TFaIWvh7X4CDJDF+en99LeheGrgBwLQG019LnZyVh/KbzOqn+ztmmE6IBkl
	 y4JTR/b99gq03aM33keFXcms5HfiKJNlOwp723ScuNVq6IBM2ak3VvoCAgXAVT0hOoY+c
	 MTjqdr0zP8Bb1ks+2HBEv/gO5jGJeLC09wlUPABT0PRcoSbNis+ZJF3qdKjCeAzU1Eejm
	 ELRrnjkWovTW9DfQRCm2HKeQ1c5JdAex9LKO7NXd9MbdHaHX2xB41hnMtHFlEQSO2Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d7AZA870;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D1C7606A688
	for <linux-doc@vger.kernel.org>; Fri,  1 Jan 2027 09:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D1C7606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d7AZA870
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38aa699ce1cso14860982eec.1
        for <linux-doc@vger.kernel.org>; Fri, 01 Jan 2027 01:34:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798796077; x=1799400877; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V7iEe61UDryFIE1JNxsr5Uo2KRxmCMWloJjWH+/ELn4=;
        b=d7AZA870+vypmOFMxCMfiiUNT5YmY60KT49vT+IDsrLeqXkRJj2VwGp0WE4guZ4Esm
         owqW1CzRIHUeVxwx8nLC4Qbsp8IHNjQMBKeeu2vy8Rm92Pbg8DDMgwW0792l8Emv/asZ
         /iJtHSgDgknfEM3wLCIXPBZp654qwQRFek1WH8JOjtJFSyFPg74GseNYerwSube/aZj1
         onG2yfhMCV97AZT7mtB8TwUkEMC8m28Wsge0A+UGsLK5upgjxr/h5AIPRZTJlPoEY3nC
         Z7aDGbPzFuR6IwXkgxMTFpgy9ZWnGat3djeXPGvSIi6RWDSnK/qedxErYuNME9A+kx3B
         kKaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798796077; x=1799400877;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V7iEe61UDryFIE1JNxsr5Uo2KRxmCMWloJjWH+/ELn4=;
        b=lUw4xGYHusshFbl6IzLZ82302qWyxv0f/BscUVm+CPp3DEAW3bGfxZyOsrKxJkHSz6
         2NZRi/d4dYug3tTiuypEglcYOKuPoPbu8eJZi1dX2USAkIYAezi3RSwIkx0NHYh54Klp
         7v+DWWa3LFLM27BSADvefguTK28oIffgM0xYRj/XHkjQLyylg9RCAXYVMyn/CXHzsMHn
         SwqO2vFl84rJVOCC5crVPF5s0JSqg3LBWeOI+/obWek3aMkKd4Io4SVZ+QwD+4iNRnLS
         ehuS1BnxpQOMuHqjWjSXrrlEw6DE1NQEbGAksHlzRtBvt9tjGBYzORkFH4b14XlMD9LF
         /oIw==
X-Forwarded-Encrypted: i=1; AL+hErE3zuDM3JV7HtMg1+YWhPOMg3nHAC6gqWdwbBswSPhIe5fTtZ0NqK2THaOj+pv+k5dOLX6gaG27TRY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVpQtzwu/n76W/GmS/7aWJn1TAk9wgCA77x3eXT7c00OtzYWqy
	Op/WGRlf6Cg7xG2QCZLEYRD0cjmV5JPyrBzGKbrw6NbI2xcxKdmSzR4PS5HScw==
X-Gm-Gg: AZFdTZcsF0RK8dhOg0KrjK9WKwDCstIEG5bpLm7nZHul3Yhz9SfkVzm4AS4ZtmkkU0t
	oGj5QuycVenfa8tqucVjUlpHsQatemhgJIO3xiVdKdnTPSHecqsOlpLAmKGMWimaqAOM4qeS3v4
	d8ZcQBONZMP+/FuI4dUGQwOtzssUgrwuC/YbrbDOtUXjk+kJT5/udDduqMXkeJweX97BmwOSGeR
	5JeAgFGSBHD6jQm/XGuJ7sJK9qJM2FRqv/H7INW+Z8LnVVuhg3k91ywa3E4gvlV/zG3lRl6gw2j
	jlMomNGYam9IRgMrPR7goGpLnkIUpqLl0encctnEv7G16WQK8xDfj6PwDPtKqgPnhjXMAYMZ9S5
	ImEo9NTzcDGZ6QUodW+Dj/Xdse5WEg5oemsBPE0TvlshUFKb1TfNo4BZIik5zYrYt59jv+QiViQ
	t90othhlt9tzGM++sBIc5d2VzqVJ9TdgNkM5eGnqK2ZjZBmmiVYvoQuRMR/YXEIph9nNth4nMgD
	Cwun+i03d44HEso0AWg17Tt/D0crKW6gr4+dOL3biHPcsOFFlZFe1U8lNgiW2MrE0zrjkmKDb7I
	YnTyq0CxY2R2dHN+7r5dbbY93GSV2q3fdTPeHhX/T9tYPg==
X-Received: by 2002:a05:7301:1691:b0:384:3123:a0cb with SMTP id 5a478bee46e88-38b278ff3camr46139997eec.27.1798796077129;
        Fri, 01 Jan 2027 01:34:37 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm81897232eec.8.2027.01.01.01.34.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 01:34:36 -0800 (PST)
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
Subject: [PATCH v7 2/5] selftests/ftrace: Loosen fprobe README requires checks
Date: Fri,  1 Jan 2027 16:34:19 +0700
Message-Id: <20270101093422.1854878-3-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20270101093422.1854878-1-congnt264@gmail.com>
References: <20270101093422.1854878-1-congnt264@gmail.com>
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

Existing fprobe selftests check tracefs README for the exact string
"f[:[<group>/][<event>]] <func-name>[%return] [<args>]", which causes
them to report UNSUPPORTED once the README documents ":entry|:exit"
instead of "%return".

Match "f[:[<group>/][<event>]] <func-name>" instead, consistent with
fprobe_entry_arg.tc, so existing tests remain supported across the
README update.

Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 .../selftests/ftrace/test.d/dynevent/add_remove_btfarg.tc       | 2 +-
 .../selftests/ftrace/test.d/dynevent/add_remove_fprobe.tc       | 2 +-
 .../ftrace/test.d/dynevent/add_remove_fprobe_module.tc          | 2 +-
 .../ftrace/test.d/dynevent/add_remove_fprobe_repeat.tc          | 2 +-
 .../ftrace/test.d/dynevent/add_remove_multiple_fprobe.tc        | 2 +-
 .../selftests/ftrace/test.d/dynevent/btf_typecast_accepted.tc   | 2 +-
 .../selftests/ftrace/test.d/dynevent/dynevent_limitations.tc    | 2 +-
 .../testing/selftests/ftrace/test.d/dynevent/fprobe_args_vfs.tc | 2 +-
 .../selftests/ftrace/test.d/dynevent/fprobe_syntax_errors.tc    | 2 +-
 9 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_btfarg.tc b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_btfarg.tc
index c0cdad4c400e..30bcd1ab8473 100644
--- a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_btfarg.tc
+++ b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_btfarg.tc
@@ -10,7 +10,7 @@ FIELDS=
 if grep -qF "p[:[<group>/][<event>]] <place> [<args>]" README ; then
   KPROBES=yes
 fi
-if grep -qF "f[:[<group>/][<event>]] <func-name>[%return] [<args>]" README ; then
+if grep -qF "f[:[<group>/][<event>]] <func-name>" README ; then
   FPROBES=yes
 fi
 if grep -qF "<argname>[->field[->field|.field...]]" README ; then
diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe.tc b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe.tc
index 47067a5e3cb0..bed943fe337f 100644
--- a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe.tc
+++ b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe.tc
@@ -1,7 +1,7 @@
 #!/bin/sh
 # SPDX-License-Identifier: GPL-2.0
 # description: Generic dynamic event - add/remove fprobe events
-# requires: dynamic_events "f[:[<group>/][<event>]] <func-name>[%return] [<args>]":README
+# requires: dynamic_events "f[:[<group>/][<event>]] <func-name>":README
 
 echo 0 > events/enable
 echo > dynamic_events
diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe_module.tc b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe_module.tc
index 89660a9adf44..e6acedddb032 100644
--- a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe_module.tc
+++ b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe_module.tc
@@ -1,7 +1,7 @@
 #!/bin/sh
 # SPDX-License-Identifier: GPL-2.0
 # description: Generic dynamic event - add/remove fprobe events on module
-# requires: dynamic_events "f[:[<group>/][<event>]] <func-name>[%return] [<args>]":README enabled_functions
+# requires: dynamic_events "f[:[<group>/][<event>]] <func-name>":README enabled_functions
 
 rmmod trace-events-sample ||:
 if ! modprobe trace-events-sample ; then
diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe_repeat.tc b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe_repeat.tc
index b4ad09237e2a..a5f63c22588a 100644
--- a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe_repeat.tc
+++ b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe_repeat.tc
@@ -1,7 +1,7 @@
 #!/bin/sh
 # SPDX-License-Identifier: GPL-2.0
 # description: Generic dynamic event - Repeating add/remove fprobe events
-# requires: dynamic_events "f[:[<group>/][<event>]] <func-name>[%return] [<args>]":README
+# requires: dynamic_events "f[:[<group>/][<event>]] <func-name>":README
 
 echo 0 > events/enable
 echo > dynamic_events
diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_multiple_fprobe.tc b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_multiple_fprobe.tc
index f2cbf2ffd29b..51e8ba6bc27d 100644
--- a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_multiple_fprobe.tc
+++ b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_multiple_fprobe.tc
@@ -1,7 +1,7 @@
 #!/bin/sh
 # SPDX-License-Identifier: GPL-2.0
 # description: Generic dynamic event - add/remove multiple fprobe events on the same function
-# requires: dynamic_events "f[:[<group>/][<event>]] <func-name>[%return] [<args>]":README enabled_functions
+# requires: dynamic_events "f[:[<group>/][<event>]] <func-name>":README enabled_functions
 
 echo 0 > events/enable
 echo > dynamic_events
diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/btf_typecast_accepted.tc b/tools/testing/selftests/ftrace/test.d/dynevent/btf_typecast_accepted.tc
index dd5552727054..741759a030da 100644
--- a/tools/testing/selftests/ftrace/test.d/dynevent/btf_typecast_accepted.tc
+++ b/tools/testing/selftests/ftrace/test.d/dynevent/btf_typecast_accepted.tc
@@ -9,7 +9,7 @@ FPROBES=
 if grep -qF "p[:[<group>/][<event>]] <place> [<args>]" README ; then
   KPROBES=yes
 fi
-if grep -qF "f[:[<group>/][<event>]] <func-name>[%return] [<args>]" README ; then
+if grep -qF "f[:[<group>/][<event>]] <func-name>" README ; then
   FPROBES=yes
 fi
 
diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/dynevent_limitations.tc b/tools/testing/selftests/ftrace/test.d/dynevent/dynevent_limitations.tc
index f656bccb1a14..46f4bdf1b998 100644
--- a/tools/testing/selftests/ftrace/test.d/dynevent/dynevent_limitations.tc
+++ b/tools/testing/selftests/ftrace/test.d/dynevent/dynevent_limitations.tc
@@ -48,7 +48,7 @@ if grep -q "kprobe_events" README; then
 fi
 
 # Fprobe max args limitation
-if grep -q "f[:[<group>/][<event>]] <func-name>[%return] [<args>]" README; then
+if grep -q "f[:[<group>/][<event>]] <func-name>" README; then
   check_max_args "f vfs_read"
 fi
 
diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/fprobe_args_vfs.tc b/tools/testing/selftests/ftrace/test.d/dynevent/fprobe_args_vfs.tc
index c6a9d2466a71..ceedc0099e72 100644
--- a/tools/testing/selftests/ftrace/test.d/dynevent/fprobe_args_vfs.tc
+++ b/tools/testing/selftests/ftrace/test.d/dynevent/fprobe_args_vfs.tc
@@ -1,7 +1,7 @@
 #!/bin/sh
 # SPDX-License-Identifier: GPL-2.0
 # description: Fprobe event VFS type argument
-# requires: dynamic_events "%pd/%pD":README "f[:[<group>/][<event>]] <func-name>[%return] [<args>]":README
+# requires: dynamic_events "%pd/%pD":README "f[:[<group>/][<event>]] <func-name>":README
 
 
 : "Test argument %pd with name for fprobe"
diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/fprobe_syntax_errors.tc b/tools/testing/selftests/ftrace/test.d/dynevent/fprobe_syntax_errors.tc
index 70751573e8de..2ca3280a883a 100644
--- a/tools/testing/selftests/ftrace/test.d/dynevent/fprobe_syntax_errors.tc
+++ b/tools/testing/selftests/ftrace/test.d/dynevent/fprobe_syntax_errors.tc
@@ -1,7 +1,7 @@
 #!/bin/sh
 # SPDX-License-Identifier: GPL-2.0
 # description: Fprobe event parser error log check
-# requires: dynamic_events "f[:[<group>/][<event>]] <func-name>[%return] [<args>]":README
+# requires: dynamic_events "f[:[<group>/][<event>]] <func-name>":README
 
 check_error() { # command-with-error-pos-by-^
     ftrace_errlog_check 'trace_fprobe' "$1" 'dynamic_events'
-- 
2.25.1

