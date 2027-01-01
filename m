Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798796085;
	b=4sJM3w8mrnXWjDHx6T9m7kPlBkiS6mRko+29bBYE1e9awL/XFQfv8ldF7XtNVSConEgL
	 bTj29poxXbj4GulEeUEqJvu/4ULEw+JYYBW48Izy+lpogo0/qahjdK1eLxLbaks6Qbf5O
	 vHHFKiaZb1o/m4xsCARyiDWA8mVXQ8LEkLqjGTT2eKREug/RlZY/8HRTCvJMhSVA+oOHV
	 QOOqwpSJ799htapONGBjAx7iLftsGIqJhDAgRRz1qd2UI1Omtn7G2400rxcYLRfM8T4al
	 CgjH0ICYqis1sN4mSGh03GRn0Ey8wRpzva+ec3uf0+zbRKzIVMC21WSsMdoFdYdFx2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798796085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TNdwbs4Ek2CLtsm2OGskgD4j7bzpfE5WATrC1zykrFs=;
	b=tn0A3XczmRbBieuh4x89MjmtzqI0ie08sRHtdUGQXgTv/ey7U4VwRS+VvT5ZLUePFwX4
	 MFQL/UDIbIjLlBWzUfRSHrxZ4eDuG9E3Kew6gU33PCxnYD0IbFUQ7ymAYkwR6MdF+prcE
	 CrhqBHxBhQsjNEeo++2vSWEap72rM6M8j6My9HUhgdyhM8+NDmjYDMxUlLTol8ivdyT/W
	 w2HZzBAnF6mrcbCXA4ujkmY5Eo/0X6GMkSohA3cK8jHg40CjBR/zaqh3B2Q3oe72MTEpb
	 mXX9IV+FJ0D9OJMonpD1rkOwekiCQ34JKO5xnw9AP3lBi54JWVEoOJA5a2OqxQ69UyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZssNoGT;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90FF8606A68B
	for <linux-doc@vger.kernel.org>; Fri,  1 Jan 2027 09:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90FF8606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZssNoGT
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38abd922fc3so13851547eec.0
        for <linux-doc@vger.kernel.org>; Fri, 01 Jan 2027 01:34:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798796085; x=1799400885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TNdwbs4Ek2CLtsm2OGskgD4j7bzpfE5WATrC1zykrFs=;
        b=KZssNoGTfLzH8Brq3jkfeHBol2yLqU7fHfwz5GpRMGKx1CNOmZJQpQCsPjdt2m926Z
         qsgvPr2EuJlyf+uZxtnsluN0xWw9cX3tE9wzKBinfGr5I3JiTCjcgyMXX8z/flKBsfVb
         GTm/XsvUcB2HngbCLRilnUcjYe1dwbZQi+4p/rFWF18diM1Ns0kR8ZL+lnadxudGzQhM
         xA1zf1eFGjuUYVN7xfBkLeqkvezi5GXWVjyt9Y6uimRVLIU5vl5OGt0gpGn7qTxP1P0K
         vLMNrWw64kpp8tQC1A6Bv6OmyCxF4i6ebyT21b8XRE5zw9Gfw499UEApOQHFZgLVdC+F
         jgEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798796085; x=1799400885;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TNdwbs4Ek2CLtsm2OGskgD4j7bzpfE5WATrC1zykrFs=;
        b=Z9zSxVUXRB/W6ufJVmbt52rzfPEh8Ly80DW6uKnNfxjcJXThbmKHIVIyTyMCS9avtO
         O/JqsVwtk6zxw1KwSwXuvFxUTBxwje1gyYyntCHxe4SA8qzSi8eaEf6LJJ86WPad5G+G
         cMVafCqBtKc3viVMcjYUunGg9l5ovV3DyhtROR939Mr4qoAtqUG50Wt+cXr3jRjNDRFV
         wPlh9qM3R46+HndJC/Aqc2BFGbwmXxWPL6R4vgMSy05V7OoimGILvCCEqaco8jT03ARd
         MFlRKtCpe3JRu9hjc7iZk1apkrGi7W1j1HGWZmHd1loTil9NA0si4IITIsEY8eSNy/7f
         eyCw==
X-Forwarded-Encrypted: i=1; AL+hErFPYihDiSzmDYRF0fT9zxEFYMOJEaXYY22QLt1/valzpBZpZBlXWDPxWPn64VkXVTniRTKmdTL75bc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeDM+91h00rW4e8HWNGde0DHpk8+qOFOUqCefaA4VNouuMPf3a
	csY1gK6kiiul0kbR/NuF5Nj7CWhKu7t7KgsbmBNdnPD7CjPv8hxKn19X
X-Gm-Gg: AZFdTZeLvWpojatWZkJHhdCIl4ChmK2zQ8OH9naFHzh90dBX7bb3nfJtGcP8HoGFkyy
	1WRfr5qFWJvGmBzFLDyF+EEnq1VecLc6jqTQTo5GlIVeEZD4iF+47/rTlcDu2pt76j6yzBntAgr
	45zmTknHi6DZ6A5dNHR+hswhI69dQo+dFqn1uEi/ywwOWbrLUWCRd6O1PtM45mYzluZFi0cta1T
	w/uFE94QyiKUlPFB/xggAFZRS4s1b6AfWrvlrSjiw+2FIeu0+NA+YQ4Nb/fEezKzjmrM0EuPeOX
	9nX9k0CgF/Dmp3qOUAK8biI1+myiGqv5XXNxpy0n2cTZ1OC+OMrOu2Fwc++vMbb/bLezjuoyf+r
	9nI3Ox6C7KvjyQvTxvaD1mxFd6x8/rLyuvxDVBV97I7iSosGWUWm+KF1Krgw1bfaJ4z++NYfNrO
	WPqEZyCuQQiQjO52mZQNNm5EDxwkr38mi5c6SFwdftS44QIe6/IlxMhZpLntauIWBC/yhSWNGHc
	/H1M5BegGY+MRV1nC5R29P3buFMEIUec/N7wmdSTNj5m8qFLKAaqYBPIFxooreidN3vPl7sJ0SJ
	Dmk8dLzCqQfIR+O7766I2faI8avRmRghjZSSws7TbwSM4g==
X-Received: by 2002:a05:7300:6da4:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-38b2783baf8mr40886786eec.6.1798796084629;
        Fri, 01 Jan 2027 01:34:44 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm81897232eec.8.2027.01.01.01.34.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 01:34:44 -0800 (PST)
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
Subject: [PATCH v7 4/5] docs: tracing/fprobe: Document list filters and :entry/:exit
Date: Fri,  1 Jan 2027 16:34:21 +0700
Message-Id: <20270101093422.1854878-5-congnt264@gmail.com>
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

From: "Seokwoo Chung (Ryan)" <seokwoo.chung130@gmail.com>

Update fprobe event documentation to describe comma-separated symbol
lists, wildcard patterns, exclusions, and explicit :entry/:exit
suffixes.

Signed-off-by: Seokwoo Chung (Ryan) <seokwoo.chung130@gmail.com>
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 Documentation/trace/fprobetrace.rst | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/Documentation/trace/fprobetrace.rst b/Documentation/trace/fprobetrace.rst
index 3439bc9bd351..96e62eaec53f 100644
--- a/Documentation/trace/fprobetrace.rst
+++ b/Documentation/trace/fprobetrace.rst
@@ -25,14 +25,17 @@ Synopsis of fprobe-events
 -------------------------
 ::
 
-  f[:[GRP1/][EVENT1]] SYM [FETCHARGS]                       : Probe on function entry
-  f[MAXACTIVE][:[GRP1/][EVENT1]] SYM%return [FETCHARGS]     : Probe on function exit
+  f[:[GRP1/][EVENT1]] (SYM|PATTERN)[%return] [FETCHARGS]    : Single target
+  f:[GRP1/]EVENT1 SYM[,[!]SYM[,...]][:entry|:exit] [FETCHARGS] : Multiple function
   t[:[GRP2/][EVENT2]] TRACEPOINT [FETCHARGS]                : Probe on tracepoint
 
  GRP1           : Group name for fprobe. If omitted, use "fprobes" for it.
  GRP2           : Group name for tprobe. If omitted, use "tracepoints" for it.
- EVENT1         : Event name for fprobe. If omitted, the event name is
-                  "SYM__entry" or "SYM__exit".
+ EVENT1         : Event name for fprobe.
+                  - For a single literal symbol, if omitted, the event name is
+                    "SYM__entry" or "SYM__exit".
+                  - For a list or any wildcard, an explicit EVENT1 is required
+                    (group name can be omitted); otherwise the parser rejects it.
  EVENT2         : Event name for tprobe. If omitted, the event name is
                   the same as "TRACEPOINT", but if the "TRACEPOINT" starts
                   with a digit character, "_TRACEPOINT" is used.
@@ -40,6 +43,12 @@ Synopsis of fprobe-events
                   can be probed simultaneously, or 0 for the default value
                   as defined in Documentation/trace/fprobe.rst
 
+ SYM            : Function name (or entry in a comma-separated list).
+                  - Entries prefixed with "!" are exclusions.
+                  - ":entry" suffix probes entry of given symbols (default).
+                  - ":exit" suffix probes exit of given symbols.
+                  - "%return" suffix probes exit of a single symbol.
+ PATTERN        : Function name pattern with wildcards (You can use "*" or "?").
  FETCHARGS      : Arguments. Each probe can have up to 128 args.
   ARG           : Fetch "ARG" function argument using BTF (only for function
                   entry or tracepoint.) (\*1)
-- 
2.25.1

