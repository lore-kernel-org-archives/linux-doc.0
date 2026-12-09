Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840007;
	b=m794kgpXi8i6dbQywN0pZL2VxnVCj0rg2s4QhrkbKK1SReIbdOgXNSypdzoJPzzQHdHm
	 r3C8Bu3CL3LjJcFAe4BaiE3JzuIhkzZOFpGxPWtjjrDTpeSAYktMVz+wq+3s+kFlC6BIy
	 Aj/VanW8wU9PRY7NPTKFFtQlbF1S7ruJkNp0v2oM1PXI/jDjZpo7K8PrLOWvNJ5OTcbXT
	 Dl1RRzi1wNjU/3P3BH1VwaGQTbqYD7QYrb0VtkD3O1VKok5lxipiGPltn7WRDMowCZxBx
	 WCJ/7Jaq+jjvOOcPnNyJaxQHH5/NnxuZ/cxpUe9pjwHJOuxn8MF0abOataq06Nq6YEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=U6XUo9iynAUYmZxKOEK54r6EXS7BJWxT8enqNn10KF4=;
	b=eQiLmr/6vAea1UfkDGQ0dA6I/S9JuM7fVS0oiMepk9UVcvNuKYTTt4PTp7bIgfi9iTw2
	 mBuP8Ur2f2f7oBX8i0nZVYk9UR99n2PaG9Li8S1vznsC2/JMYe8bgQ1KRwzuafZheA+0j
	 Kb65XGRcaVoZcRicYchuYJRPP0TwW87Ptm/QKwpYAg/vIYiKebtpDie3hPJIJLlkPcEjJ
	 QW5OnpS29NMx3ZXLalMqpMAaMdmoDOTlDrvFKYhddOJfnpVfkwgObeHgbPKKQt6Lq5gpF
	 PpVkjQIts10IPMbbe87uM/1YcULBzytkXk/aWDRgJs6fnXDSeVkq38+lA7tLiZHeTgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bTm8R6S3;
	arc=none smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8660606A685
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 18:13:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8660606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bTm8R6S3
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67db89857abso1413794d50.0
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 10:13:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796840006; x=1797444806; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=U6XUo9iynAUYmZxKOEK54r6EXS7BJWxT8enqNn10KF4=;
        b=bTm8R6S36H14rBUcSPDLRGJldUjHuQjLf92frOxlENSrc647H/fuYtYzIklOnm4kmp
         DkS5oeXeZQmhLLgeRdQWYL8gd5U6qDysW/aHxvJQNJtPGZx94KhQE0VHsmIOTQEI2zmM
         5pvHZ04erTn6DEu9MZl9wJgNmxrn/ghokUKrw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840006; x=1797444806;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U6XUo9iynAUYmZxKOEK54r6EXS7BJWxT8enqNn10KF4=;
        b=lo24xq0aEN+6QKbv3oPpoxZC9/BPolA5BN5KeU1dDWf+Nr6X9BLdqKyWcJW8Ev8OtS
         E0aWNdgiKoihFOfUNpNbuWgusr7VxILUehHCeHVc+DpjTeOJJi4P69aZS89B+uZUF6fp
         xU/+ZizUfsxwfdm1zebHZIzw1l5V6Cz2cd29PKifD1P9nZtXt8CBzs7eknkRtaxLUXS+
         lvqq/A9szrVplV4QZbfOLfzoJUB8VYJs4D/cSoNYnJzjdTTaFDq5yoUW1L2wZj8ddHOn
         hs2JHOqdBuPEBp09YXOu/jLMCh5ZtAgoIgW+MCDeH3Hb03Re7WC9D/sISG2SSAHwdYQd
         /5Ng==
X-Forwarded-Encrypted: i=1; AL+hErF3xmt8SSDcQSWM2C97qEAPWFQSgrkyfi8nkJ0tx0toh114aWqdjzBoH2vgLN7UNtNKlLsI3q42PCI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/bM6/7ishNM5ytXGcc6pEiej1MUZLBEhO753+TgH4arJ7TN1f2
	XuvqIO3LzeSLUKz4Db8QHpw/yPk8j7jAh2UZHE18TvqT+l55dV/1VT/C7ZtUmiuV71s=
X-Gm-Gg: AZFdTZfGH7O2a4m3OfdmW3Rjq/AOV9yjTXd+CwupBdesK3FyuF3+7TJSFAwnYYRlamZ
	EtJ+wFPg+kIeDBLahOHiPffKkYiJ3X/1jqpYLteblaNyH4dYYnREk/SbDq4yECVSWvuOj4txP2b
	xTEWwiw9air96oafD3OfFg2OX2aNpJnsCrRRwhL64/N6a6tO+YysDUVQok1LmAXk7NqU1/kotU6
	cH08nB3+HZ2dYu9xzdER9vrDT7S/dku9gA25F/lYn5ILtuzJQV62MSYT4RCeIGzqohRYu+rlRdz
	b3K0D/kI8j3+yDoRyuOlKk/GE0u3mMbU8YgmNTvTVxzkgKQzEns5j9lTxwsUNkfeYlTti2Io0KR
	nxCbQ/+tvmLH0x2oNU3KwmOJcVEyBjC8mvjUvIL0YCASiI42MC5hxZWpWuEsszlpQwXXxwIoZ3S
	WYH+sbA+S6+74r86gAVHMD/nFofm22IzBczFzJgJwTgWkxePE3biMwDQF2iiFrsWZ09Y/ia60gt
	W3GeKhk2xy0YFp6JJuwKnVwYMMyCWfwqWtCeLKHU+DcabAgqPWMVl7VQJ2XkD+50YsH6ECYZwJk
	69y8vSULTqi2NLj7oW7jPoJM4DuxoItmo4bixSDd0xjrdM2yP4mL1Kz6EYnnWWu6AgiEETK2b4c
	iDprpRsCQRmbPnl7M656zugjiRVmCROc1iLiV9UPo7EuYeh3zdpfWS1rGyEH1jdjwtEEQ1+KLRP
	79KMZP4Go1PuU2mzBH44v4FVzAFb+/WA61Z9SXiNycNwYmOCWJpwGjd7N2tlWradSy9ndQxnWWH
	VvcJNql1p4UF6MYKBM=
X-Received: by 2002:a05:690e:1509:b0:67d:b08b:efa0 with SMTP id 956f58d0204a3-6802db16fc9mr1064826d50.133.1796840005956;
        Wed, 09 Dec 2026 10:13:25 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cac6da0sm1677767d50.7.2026.12.09.10.13.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:13:25 -0800 (PST)
Date: Wed, 09 Dec 2026 13:13:23 -0500
Message-ID: <bdaf63c4b6e0df3f95fab4ec406813a4b9396a00.1796838321.git.chris@chrisdown.name>
In-Reply-To: <cover.1796838321.git.chris@chrisdown.name>
References: <cover.1796838321.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 2/2] docs: coding-assistants: Tell assistants to search the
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
Reviewed-by: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
---
 Documentation/process/coding-assistants.rst | 35 +++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/Documentation/process/coding-assistants.rst b/Documentation/process/coding-assistants.rst
index 562ebf3114da..cabdd16f6345 100644
--- a/Documentation/process/coding-assistants.rst
+++ b/Documentation/process/coding-assistants.rst
@@ -54,6 +54,41 @@ these steps:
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
+   If a fix for the bug is already pending on the list or merged in a
+   maintainer's tree, stop here and tell the user about it instead of writing
+   another one. If only a report exists, read its thread first. Stop and tell
+   the user if someone there is already working on a fix, and otherwise carry
+   on with the steps below. Link to any earlier report or fix in the final
+   response, so that the user does not miss it. If the archives could not be
+   searched, say so explicitly.
 #. Write a fix for the bug. This part is not optional: except in a few very
    rare cases, an AI assistant able to find a bug is able to fix it. Note that
    fixes written in the same session as used to find the bug will generally
-- 
2.56.1

