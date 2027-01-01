Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798796074;
	b=LZpXJ5S2i63f7SsRnbQqOdODRz7IsA8k0gOls6ZSh8VLvbSBihPWBDINCICFUzsjAyN6
	 tzsq9GXvqb3dVmm7W4OciTHSusxLGgLd2swI/ehHDU6lU7Caq+qRNQyfwf9NXU2QDFJAU
	 axAhSKVFplcYAj19pfxMslggP+SFAHxYbYJGNP8HacVAVJGuyhclGU1vdi3eEePolhVKg
	 tT+D/dshO9WwXI8hd5RC+5KTuP5Yamf9R+4R009jcK2o9+/oLYQlzDbRBKcPNIKr/93aJ
	 jccp/oAmIruvyrQ2UxEEPj6TyLZNAT9nQ5k5ZZExaWNdDVcsulA37jjHRQQc/zROE2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798796074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J3DkZwboIsFsSNygzG6sO9GZqHQc1qqOXc2esJ4mG1Q=;
	b=Cde2HN816rnCurVKqJvRLa0SqRcPGIWXAL7Ta8Ab+Zivs48fXr0ZqVtxMaEJljbb+Jy9
	 5LAL5M2SLXC1+lf06id3GCTr7ty4fG7Lotr75eibGSl2rNEHMjYdQGrIg+4CfmmWcY5xF
	 zTYbu/cFbkCGjsM1F0BKUPMfooWkm2y+Oa2rW2qMu7OQ87V+JSuriFU+yQVY02IRa3Pll
	 I1JGBiFAd8ytj3dwK07qzzrl6kC6a6eAbAFN4ohqLlYmziSLSubniVDCEOOhgrNuEVdQx
	 PDYYxSOuumrqcWxl+QraiQ1MHK+c3QVXijcn08TtL9SHrS2caDJAhvdmzmEX5Hi6TbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="agrV3Z/H";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6398A606A686
	for <linux-doc@vger.kernel.org>; Fri,  1 Jan 2027 09:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6398A606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=agrV3Z/H
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38af265f23cso19193812eec.1
        for <linux-doc@vger.kernel.org>; Fri, 01 Jan 2027 01:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798796073; x=1799400873; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J3DkZwboIsFsSNygzG6sO9GZqHQc1qqOXc2esJ4mG1Q=;
        b=agrV3Z/H3i/EUI88ef1msZMbZy3FGFq0zpLenXqD8YnZxK1vPNst1Y8PlnDpZxzBAo
         FGUct2+1UzAg2iAVhaaurBSr96J3v4zRdtSzXGAMpEL3T5o1tL3/AvRAxmTUMW57cr+m
         eKbhJOPfvVR5vN65Z8rCjIAdv0oBgWqITQZrZqupgIG/WVdjaphVDC8mDgphsuryema1
         NdRnD6+1T3QSmc4008+ozkhC/j4R4jKlQqSSSlGBmTnRsmLveCHSAyo1/CRZG03eP8RC
         iOONHvSYREUBauT2mxOmEEDE3BZI3ybHaCHChY8rO1aFAYgZObdNUw2uDhNUa1Y/bOyO
         fwvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798796073; x=1799400873;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J3DkZwboIsFsSNygzG6sO9GZqHQc1qqOXc2esJ4mG1Q=;
        b=eDzXFq0WI4XZDIHSwOlhw2c0NW9T0o3VyP1c2+sN+US1DJUe7D7HHpV31fbmE6TB+T
         AGp7EGyE3tL4tcqOLgk1I+oqFLd1axYx1IVOKI+vcjlCb93cMIzHe1mmTiO0TgchZSFi
         ITjxH46f294TkjYrUKLQ1NgNgY0jTJKW/e38HRVztIx8eFo6ksgHBeXwEAlQS5XKGL+z
         XCQgqrbxW0nDUcDcArIOuYlLZSc1a1oiTng5O70KwHjAUeKZuQAebmGB7kQXmn8W65eJ
         VrDAfq+xA/2TdhkFhqsM8FWZLUrhQ8y6qj8IVH2/R/Pd4goooaVsvaGVS2OoP838/KIp
         gbgA==
X-Forwarded-Encrypted: i=1; AL+hErEWY7sO7hwW9gudxrTSPN4ItrFkXwzSjU0xXHuhjxk+AXTtn3JucwskG0g4hyAIIIiWK0CT8jlIU/s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAgDG8hm4wllnkF3ko2n4L6RMxAG9ldARsiemDV+vMU0Rh7/8t
	ziTupJbPjmzNnCP6RHTjucuAeFOGNNA02CDtkDbc3zDirTyUoClP3Ll1sEFIlg==
X-Gm-Gg: AZFdTZd6UUZmWoQ2hv7zk7LU6s409uLGJZumnIwf28eYTO1u6uD7oYCpsdOxEpvVHZ5
	bJrRQ8vj4wYAWzsFHfcnRMWK2AUwSBrPxnenneVX3seP7g/mhE4BjJc9Pk8Xj5+iuPIrMqXpUVI
	O7FMetlytQFxb1dWBjYvavxYu0alCCa+pkOdRl5lBC00bh5AsINfISUojzHStmHxm1O2VrQXra4
	Wc+bsKd9bLF7ezW2hBV6nMTJTfcBioUbsGIJp7xKoDOgEpSpPY9oiLNJBOGWdYsSsySl/h1PTFh
	J06O42nyvToMdKtTpqlxPi+6dUQYIISeTcNQad5m58aLyj+RubUtT9tob9fTtAiFr5PigU3V3jY
	UdtySCgU5m6kPrm/r7Oq7lhp3G3VCgZYWqh43WFinuGbo/W9akaHko5BF5SPo5hhOzdESdcD87C
	tLXfo7qfpr3XyOOQCn6n9GK+ygOW5d5lYwfK4QddsUl+5zKKtHbzI6yEer4ntgI8I5SJ1w1piFj
	Yd9CiBE49Vwfg3LhNK7VT8WzB4IluJZz/VD33ojW4bYZF4sbIjZjHJ8sZn9vPBDPTamSgaRNdYe
	Obm06nB/GAKkouMzEW6NFSnUwES+NtSrYjY03rcpppFs/Q==
X-Received: by 2002:a05:7300:7486:b0:386:a8de:2bfc with SMTP id 5a478bee46e88-38b182d1fc9mr44880603eec.6.1798796073346;
        Fri, 01 Jan 2027 01:34:33 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm81897232eec.8.2027.01.01.01.34.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 01:34:33 -0800 (PST)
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
Subject: [PATCH v7 1/5] fprobe: Support comma-separated filters in register_fprobe()
Date: Fri,  1 Jan 2027 16:34:18 +0700
Message-Id: <20270101093422.1854878-2-congnt264@gmail.com>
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

register_fprobe() passes its filter and notfilter strings directly to
glob_match(), which only understands shell-style globs (*, ?, [...]).
Comma-separated symbol lists such as "vfs_read,vfs_open" never match
any symbol because no kernel symbol contains a comma.

Add glob_match_comma_list() that splits the filter on commas and
checks each entry individually with glob_match(). The existing
single-pattern fast path is preserved (no commas means the loop
executes exactly once).

Signed-off-by: Seokwoo Chung (Ryan) <seokwoo.chung130@gmail.com>
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 kernel/trace/fprobe.c | 30 ++++++++++++++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index 7b34a0fc8e6c..b2c039ef8b7e 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -816,12 +816,38 @@ struct filter_match_data {
 	struct module **mods;
 };
 
+/*
+ * Check if @name matches any comma-separated glob pattern in @list.
+ * If @list contains no commas, this is equivalent to glob_match().
+ */
+static bool glob_match_comma_list(const char *list, const char *name)
+{
+	const char *cur = list;
+
+	while (*cur) {
+		const char *sep = strchr(cur, ',');
+		size_t len = sep ? (size_t)(sep - cur) : strlen(cur);
+		char pat[KSYM_NAME_LEN];
+
+		if (len > 0 && len < KSYM_NAME_LEN) {
+			memcpy(pat, cur, len);
+			pat[len] = '\0';
+			if (glob_match(pat, name))
+				return true;
+		}
+		if (!sep)
+			break;
+		cur = sep + 1;
+	}
+	return false;
+}
+
 static int filter_match_callback(void *data, const char *name, unsigned long addr)
 {
 	struct filter_match_data *match = data;
 
-	if (!glob_match(match->filter, name) ||
-	    (match->notfilter && glob_match(match->notfilter, name)))
+	if (!glob_match_comma_list(match->filter, name) ||
+	    (match->notfilter && glob_match_comma_list(match->notfilter, name)))
 		return 0;
 
 	if (!ftrace_location(addr))
-- 
2.25.1

