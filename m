Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797593;
	b=X2LtY5LGH1yng2gAZL3n6Of0jZrbQ5FD8ymGJsml3IPfTvTxQq6EDReamRK/XOVmxHGg
	 fxj5ADJsfuA9TIE7ONlZJGMfcKcg92lAgD/BWJrKUCcYfSj7PyXZk7WW8gq1PEvBz/2/3
	 FoDNKT8gj3yGB5Jlq2DIt7svg8Nq88Bl65tbnZMPqZzxfYmnzbnfFi/e5URyLbS3V1tln
	 HlIkNE5YgH7RDYNWArpcwFefcohkjEG+ISBDXfEswJL4oZcvWOqF0W1Rk3dpJ7vTaVnxJ
	 ZfyGlSJucXABSTnnn18fi8pC9Dqza/2dyv+vjOsNUAqu8LrdFCCIX67xHRC6adV0g3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=xzABmjczCwqMCCEdpfEXDPEc/PLC/ofP7pH6b5yu+Ms=;
	b=R/npoD/I7YiWaGmd6VehpfR98S+r5VGL39whQCmeREGIsGR7pRgbr45kOA7YTNvop/T/
	 V7cOV+s85msIhCwxUAJCEeInYJJb6SRDRtxEAyqCRH3kWpfLzUP9yzBeTwQ2cjtmyGiaz
	 MlG3jh2FusLgsy34waQ6FVQoPARsnbebYzxytJxC7FvWd7d0IoM5FqSM6Np/5jfGUFBbq
	 vvYpIShhh3xOjNrzUp52sWBqXHPl7eJpRjqnpBND/lsRoxgfBCj7Py61D2kJKBgN4cSn/
	 q9KyTdY98giwm8Ijz7ZnTEBxtNroRENSPqb6FPuQyFyw0WbSAZwcA3lZI5qh6r1ziNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=wG3Nximg;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C0EB606A336
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 06:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C0EB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=wG3Nximg
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b30cbfa628so4414687b3.0
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 22:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796797592; x=1797402392; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xzABmjczCwqMCCEdpfEXDPEc/PLC/ofP7pH6b5yu+Ms=;
        b=wG3Nximgo3BKj9B3kdZTX5WeyXnHpTtF6LMvObaZ+i4yw+AEn9LYcKByk3lqhWdA8j
         zaAcrGG3OZs0W7zbOWNFHIVAm/CK3bWXcdIO2SKkItrNyOqdRVdhghjOGjBDoVKontzt
         RlaD1tIysNUPLr5BKu4sJn35Mn5o6CK6aMAIg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796797592; x=1797402392;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xzABmjczCwqMCCEdpfEXDPEc/PLC/ofP7pH6b5yu+Ms=;
        b=lyCyhncrYWLoKQcW7bGkeacENh3090dfn6M5K24AcKVH97Ng2B9v2dLwxU7sYcrERK
         xdFMeB0jy1f9gVi2OhrY0JY2R+9oSf3YhPBKq7FfBTmvgOA+u/0xDtO+ZmV1jV9qxDkW
         WZDeH2yY8RelOqD4CpOqE4jJf87SltATz1OVSr2+i7DBEi2oIL7Mo1PFnFcl0J/+zM+B
         q2+3GXXwjRVvrIarLg+Zavvlqo6S7nJT3gt93s8EHpKNYAUZC2j9u2bJPHl8sm/2Imr/
         9AvObC1Bpd2HIGVYx7A3X5+A34AvcUOZGcMZWDYBSc6llm6a3LUvNxryAw4owiGYDFP2
         b+sg==
X-Forwarded-Encrypted: i=1; AL+hErEcH7sClrk3LrEXeNtAgSayC+5cWYgWWV1HxC5UnzahxoXC+5Pb3IwuuFfaM4qD6u/6HRjRioJWz9A=@vger.kernel.org
X-Gm-Message-State: APuU4Z+885W1hsPE652qKzC3coNZO4RpRhxIqIsumilLUb89IkSq63oa
	/JF6rmKd6cnPUkKy4GETjb+VIXiLOCBYVqd3+ga9AY1u8m6TJYk2Kj9Oa4VIVatUHrc=
X-Gm-Gg: AZFdTZcSida/mNPomDPRHIABuYYYgQ3ndYkOlIoZ9gRHmes6gKioMn0MjiS2WPoqmp9
	7/KR+CI04XkFw11szmD215VeE2yjjFCedrO6AnhIAp6xxF+aLOVnaPFKI7A5tlxrxubi1i1iohY
	46ffDqifsH3LxaWgOQ7cVHWdfFxGtuJ31Vj+QMaTNvvqT+NxM+4hzBDUg5zTDQdpjPyxJtLIgIj
	1iVwuVXF45d7mj0VCFQUVjyk9eeTXJSVDuHDH6FTmoiKo7PKlb+Bo3LYYQnq4lPCOnBAVhKGbx9
	1k6kVdTWCdduXciWrLlMFkMet7z2A32F2b46bHuk9FgBJ0JK3yicMO5ItNMg5nsI3EgmPJdZeKJ
	wffjI/z12QOmPWjYNqOJ4bnZ+S8L2mqwzwfni2pTBN/yh3cIlGdNfzfFDilNUUVF+o8aEw1zZzL
	XwvsMRU4BY0bfWMHDtFsZ2xTFFQ3N8LpYnox0c4Dt+JTDnJDvk9CxGoaCuaKerI5njamG45W3HO
	rM4jEeTkyudLESPtzydoYuMhq+jbHXgM1mQg1gdLLUSVySXo1bLMskThfPVXv3RMBdNyhoA7QBK
	CwzNfhmVcF8TWhbmUn9WfU+hL7O3ohZkGyBYysABLTje/o2MbMUzF9LhP8hgW8FDr/Eqh5ZkCnz
	bPcDrfae/aDyC5hbNNdPKsgRa95OhAunSYoLcrQ5rTolMHd21mnow0w89oHn/AiyxfF3H6DNKaO
	Poi1RA1Jogc14j4zpYUhsJqMndoDvHMOE8J3yAG2NlWuuchMxAQmcGukDYBbu6YFbwmTBo4KcZL
	83ASrMYgbleCh8Q/7g=
X-Received: by 2002:a05:690c:4444:b0:8b5:94b8:a17 with SMTP id 00721157ae682-8b735af338emr7200977b3.37.1796797592111;
        Tue, 08 Dec 2026 22:26:32 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73670192asm5986427b3.42.2026.12.08.22.26.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:26:31 -0800 (PST)
Date: Wed, 09 Dec 2026 01:26:28 -0500
Message-ID: <cbfafb59e6bbc9a272cf03df5d227502f929ea0a.1796791543.git.chris@chrisdown.name>
In-Reply-To: <cover.1796791543.git.chris@chrisdown.name>
References: <cover.1796791543.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/2] docs: coding-assistants: Tell assistants to search the
 lists for an earlier fix
To: Jonathan Corbet <corbet@lwn.net>,
    workflows@vger.kernel.org
Cc: Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    w@1wt.eu,
    sashal@kernel.org,
    arighi@nvidia.com,
    rostedt@goodmis.org,
    tj@kernel.org,
    konstantin@linuxfoundation.org,
    ljs@kernel.org,
    laurent.pinchart@ideasonboard.com,
    kernel-team@meta.com
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

This would have helped recently with a sched_ext fix [0]. In that case,
the LLM checked that v7.4-rc5 still had the bug, wrote a reproducer and
fix, and the patch was applied shortly minutes after it was posted.
Unfortunately it then was backed out shortly afterwards because a fix
for the same bug had been on the list since May and was acked in June
[1].

Obviously this isn't really deterministic, but in my tests with a few
existing pending patches that aren't in the tree, this does seem to
cause Claude Code to notice that it is doing work that's already on the
list.

Link: https://lore.kernel.org/r/20261204093507.424049cf@gandalf.local.home [0]
Link: https://lore.kernel.org/r/20260624091648.271891-1-quzicheng@huawei.com [1]
Signed-off-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 Documentation/process/coding-assistants.rst | 30 +++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/Documentation/process/coding-assistants.rst b/Documentation/process/coding-assistants.rst
index 562ebf3114da..53d669f6581a 100644
--- a/Documentation/process/coding-assistants.rst
+++ b/Documentation/process/coding-assistants.rst
@@ -54,6 +54,36 @@ these steps:
    attempting to create a reproducer to demonstrate it. Lacking it may cause
    the report to be ignored, as many unverified bug reports sent to maintainers
    happen to be invalid. Stop here if it finally looks wrong.
+#. Before writing a fix, search the mailing list archives for an earlier
+   report or fix of the same bug. This is important, because patches that were
+   posted but not merged do not show in the git tree. You can use::
+
+     curl -sG -A 'coding-assistant/1.0' https://lore.kernel.org/all/ \
+          --data-urlencode 'q=QUERY'
+
+   which returns a short list of matching messages. Keep the ``-A`` option:
+   lore.kernel.org may refuse search requests that use curl's default
+   User-Agent. Combine these search terms:
+
+   - ``dfn:path/to/file.c``: patches that touch a file
+   - ``dfhh:function_name``: patches that change a function
+   - ``abcdef123456*``: the start of the ID of the commit that introduced the
+     bug, as used in Fixes: tags (keep the ``*``, because tags may use more
+     than 12 characters)
+   - ``d:YYYYMMDD..``: skip messages older than this date
+
+   To read a thread from the results, use
+   ``b4 mbox --minimize -o- MESSAGE-ID``. If b4 is not available, fetch the
+   whole thread as an mbox directly::
+
+     curl -s -A 'coding-assistant/1.0' \
+          https://lore.kernel.org/all/MESSAGE-ID/t.mbox.gz | zcat
+
+   or a single message from ``https://lore.kernel.org/all/MESSAGE-ID/raw``.
+   MESSAGE-ID is written without the angle brackets.
+
+   If an earlier report or fix exists, stop here and tell the user about it.
+   If the archives could not be searched, say so explicitly.
 #. Write a fix for the bug. This part is not optional: except in a few very
    rare cases, an AI assistant able to find a bug is able to fix it. Note that
    fixes written in the same session as used to find the bug will generally
-- 
2.56.1

