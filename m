Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796704908;
	b=rBUZ4Diuu4aWEv+D7g+v8DRK9U1QCtEfgmyLfyi8rHSsC7NJLyKBeLt0/7U9seXJP0N5
	 DMvqhaImZ8O1JdWBe0uBSEhPd0lrly7LEhm1e7FKzWvQhARNNcrwZS5Zighq6NaNCu1eQ
	 v6RbFgNcYJTbo4aMpg443T9lD2P1J3t5wZpT4EYWKQ2SjJmZEZKLy5QhAF8FZK1SEB0Jr
	 1ybCJaJuJU+dBulvRNys7/yH5P177HPo/DoH/erhdHk5r4UxQwWV12NL7/a0O3h+DUTgc
	 KXYWSBdN11uT28MEA/p+k1TqwoyoebT1YDxfOJ9fUexO6jl6xIc/w68tM8ZLQ5meQ5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796704908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=a5xk8SswT6HTUYStuUCDegnMMv75GcRVy7YOfID1/2c=;
	b=3n1/4GP/Iish4ccoBQMflQtuSmsQfWSp+Vf7FdE/31iiETD/b3awKpzRQedWhkiKVm5n
	 CC/eHVuV6zgzOEp4bykz/EYJgthTgr1RZQf2GRv8LOf3Inv1PWcFDGXw8HF+jMxaGrnRx
	 lU8BDGAQfPmkVpVulSb40ULI77Io7LnZlS0OE0afu9GZA+7Sx5gr2ESk/N5OaV5w6vHzY
	 bRQM8GAk3LneuqsN1SQE6rE++AJ3ud5tZx2PHOBXgtBPQ4Wby31Qb/MQzW0dRllicP23J
	 CJhH8cJ9uTOXyNs6UUWmgWge8CGzc8HcDAdZTsvldN4Mw6HEpYG+GOTPHgEvbSZNIfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=aFCxcQ4Q;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 723A0606A682
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 04:41:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 723A0606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=aFCxcQ4Q
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4c685c751so33266517b3.1
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 20:41:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796704907; x=1797309707; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a5xk8SswT6HTUYStuUCDegnMMv75GcRVy7YOfID1/2c=;
        b=aFCxcQ4QpY+Pia6N29gLW2rY9g+9yQif6AFk8N/2yjo+8UyjmG/8DYRcWRe7wuVrq9
         zVEVsSn5B/s2w8jCSGC8ZWfNQQ/Q08q9pbQdtCUesF3EC1mlcfgAy2fzm8rHPZb5jTFY
         mKvpG17vCiBqSH6W7TzsaxxP8GTY2e+2+UIvw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796704907; x=1797309707;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a5xk8SswT6HTUYStuUCDegnMMv75GcRVy7YOfID1/2c=;
        b=AZXf7mgTkKrK8BFQ+1ybBVRvdJBNE9Py28m7dDjN8aZUAkIsFReYEUFXwPZgR6DtY9
         /y/ar+7TL32ZbxrF2vPZ9Yxf3rQfPPQneRD9ZDGh8ejGBj6MSr+RB5FHGND4v6Nk3Qzp
         FAn3A7dG2OZWNn32S8ycHETRbdQpTL/t8KrZb0QILYUN5Raomoton65rwFK3crd6iC+f
         o5250X7lB7jbExct+9LmHk6piZlfYVpxa4RQIQ76v5fJtqMgflfhwOuSrhZtFf7b7Mne
         F/AUOhg2EpDrWNyDrbscuBWlJ98rBgXlxoxODCNyBKWqr6YAes54WqokaxPMzZGxAaYL
         tKGA==
X-Forwarded-Encrypted: i=1; AL+hErGOZMlTsMEzNslCCfWTyaObIpn6BK+wj7+UX/P+UukeCn9Qw9RN/ggzXds5ppNdGi9QzXPu2bsfvuo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWKWA567+UQE2ucwppGvRe6P+rxs6drsTRxiHIYFCwScVmL/He
	GXG2fFSOUtWqKsiKzYiLf0pJK2q9XLdf9YnTS4uzDMhJTqYD3GRzkhBRgnVrMqFYZRE=
X-Gm-Gg: AZFdTZcyHasfrjE6BsTYcfgG007H+9yuyJR5BtSpzG+LxWS+6kIncOpJbXjO3lU91MX
	rWsKQIlLap5k6yrVW3aAaqR+qITPuMmpBh/rpNnBYzPj7kpfQtu6O0NU4KPjCaUXmBixX2ODZtg
	Soo1c5AyYhtu9qBTpLGoQOQJVZHsynIyjW6zoZzGlLT4BwhB3mm8ZPBztLgGMdCB4J7Wp23ZOu5
	pyQOT1Avr6Ptyyx0Ucg3JtImkml7PAIu2l3YG1SW2x7TaBTGyS21vLFbwm45w7jeLDOHFTb38kI
	g2Z0qJ4PwJwwJZvlGc/wCFdsVVLEN9VpE2988axOVNoIjO2PkJFHHW6Jw4jB73ZezrA3TaO5qPQ
	gMeLBnbspHyKCJjRRk90I58VQkzsTysYYPMYyaP2iC94maetF7gaEjUFtStY/09kNxGiiV5VaPy
	f4Nf3CSU7MA24z3IIo7JMP1dyg6zuZZJBl5hp4htNi7ykZ0cM77UyLGl+x3te8laJmDd6t+DIPi
	Ox3cCrCW+hi3+yrmgG/RCfcdNvOIi46LaksbSWVM5FUHgwBLVj3ePKJcLZyt2lGB7815LudrqcB
	2jgE9NgRd3JHPUpMzx08MEdVLVInNO+QljQST3G/XYqLKsQWwJEvvvf0p8Bet654RM3R1lgy9Ef
	8r2J7Pl6znsaTxW0mf0VP9oSLQ0YqxGa1XC46lyYQfNPRNVkqrjb1K1maNieFGbtWlBE+yTgBwn
	aYEsEIqE16YGAiLKJcSb7AWCk9E3Zh7hY4v8MchH9iTfuBnMkTZFOzaMvqO23mf3cgv5wnAwMWp
	YwEldMuYO/F8QBOM+OXQBo=
X-Received: by 2002:a05:690c:d20:b0:8b5:5bd5:e772 with SMTP id 00721157ae682-8b660627274mr46997157b3.35.1796704907334;
        Mon, 07 Dec 2026 20:41:47 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660dc3662sm56309697b3.34.2026.12.07.20.41.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:41:46 -0800 (PST)
Date: Mon, 07 Dec 2026 20:41:43 -0800
Message-ID: <a5f77ca8ab6cb3623cc95e18f4164b0b98c9d0d3.1796704776.git.chris@chrisdown.name>
In-Reply-To: <cover.1796704776.git.chris@chrisdown.name>
References: <cover.1796704776.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 1/2] docs: coding-assistants: Let Sphinx number the bug
 procedure's steps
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

Right now ading or removing a step means renumbering every step after
it. Let's use "#." so that Sphinx numbers the steps instead and we keep
diffs small and relevant.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/process/coding-assistants.rst | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/Documentation/process/coding-assistants.rst b/Documentation/process/coding-assistants.rst
index 509dbf23a099..562ebf3114da 100644
--- a/Documentation/process/coding-assistants.rst
+++ b/Documentation/process/coding-assistants.rst
@@ -46,31 +46,31 @@ Procedure for finding and fixing bugs
 When an AI assistant is used to find and fix bugs, it **MUST** follow at least
 these steps:
 
-1. Before starting, read the whole process documentation listed above, as well
+#. Before starting, read the whole process documentation listed above, as well
    as any other document mentioned in the request. Do not rely on isolated
    parts found by keyword search.
-2. Note the commit ID and Locate a bug as instructed.
-3. For any bug found that is not trivial, verify that it looks real by
+#. Note the commit ID and Locate a bug as instructed.
+#. For any bug found that is not trivial, verify that it looks real by
    attempting to create a reproducer to demonstrate it. Lacking it may cause
    the report to be ignored, as many unverified bug reports sent to maintainers
    happen to be invalid. Stop here if it finally looks wrong.
-4. Write a fix for the bug. This part is not optional: except in a few very
+#. Write a fix for the bug. This part is not optional: except in a few very
    rare cases, an AI assistant able to find a bug is able to fix it. Note that
    fixes written in the same session as used to find the bug will generally
    lead to better and more accurate fixes as the LLM's reasoning context
    remains present.
-5. Build and verify that the fix works either using the reproducer or by
+#. Build and verify that the fix works either using the reproducer or by
    re-running a complete analysis; drop any fix that doesn't work and try
    another one. The fix must not add build warnings and must pass the
    checkpatch.pl checks (see submitting-patches.rst).
-6. Commit the working fix with a detailed message describing the problem, the
+#. Commit the working fix with a detailed message describing the problem, the
    solution and a Fixes tag. Do not add a Signed-off-by tag.
-7. Identify the maintainers and lists using scripts/get_maintainer.pl.
+#. Identify the maintainers and lists using scripts/get_maintainer.pl.
    Documentation/process/security-bugs.rst shows how to do that.
-8. Indicate what could not be done. If the fix could not be built or tested, or
+#. Indicate what could not be done. If the fix could not be built or tested, or
    if no reproducer could be produced, say so explicitly: maintainers currently
    waste too much time analyzing unverified reports and untested fixes.
-9. Read Documentation/process/threat-model.rst to determine whether the bug is
+#. Read Documentation/process/threat-model.rst to determine whether the bug is
    a vulnerability or a regular bug, and leave the result to the reporter for
    review (the assistant must never send anything itself). Regular bugs are
    submitted as described in Documentation/process/submitting-patches.rst,
-- 
2.56.1

