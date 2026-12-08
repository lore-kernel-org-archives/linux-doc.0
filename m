Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796704910;
	b=jBXN4oUCqXxF3OrcrCzU9US6RzyphzH2IdXdA+HykVZnClwWhCB62EVL3ih6vexF//86
	 JtJSdtHPxzfRjQR+oA3QYQWPsC4ikB5FleCp6eN2ytA5nGiLgHPnZYST9pbjWz/UrwWWp
	 8bruTJPUxuMS7f99PP3GujyX4ICRJP7U8n9bUAFitMU+It4BQxEIUC5x/+XH5SJyozn04
	 mNby+MUsYMAq3AWAHUzqBP1N72jRA80LuEB+DsVy82k7Zsw9oBt6+YajcZpcI+ZHcnZrN
	 jfwA78yOncJzuBQuHrciyPnfyT+TbyHXIbFtePaMhn2qadjx+M5TG2Vfw61Fz12G5BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796704910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=1PuDVV5QDmeYs4RZpzuaXdaaIOekqR7Iutq+BF87Rz0=;
	b=BJ+ebBwi1YD4y44GJNw1QftuNxXbVZYIEhS4YWIJs75CFKxgghX2ZDvMKD/PU0SpnYva
	 gReatldRLECxCf6JCVPbEuQJALk2MjT8gc0HUJ34ekpVSGDT0NDjAi7SOw07DJNz207b5
	 wbNQ+n1XR5TUejHnrHOAe7MtK/P8m0KkDuGOmV30uZnG+aw/dLiHUfl/CVSn16iSGLczZ
	 sagwwsMkGRCy3grKWdlabzZP5S7fLpR+/IfRIj5/z6YCcUoMqhncCaHkuF1on+iAwGx5+
	 MqiQAp9ogk8TMPIYDeX/kb4pXiXoLapiq58PjI6+ksTLl9AskoxQH0DNEUaxg8mJ6oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bkf6CWMR;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A246606A695
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 04:41:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A246606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bkf6CWMR
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4ea3c5afaso28372667b3.1
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 20:41:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796704909; x=1797309709; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1PuDVV5QDmeYs4RZpzuaXdaaIOekqR7Iutq+BF87Rz0=;
        b=bkf6CWMRojzepU6nUnBhwhxIrWYHhzR9A7CHu+GeOXF1y9dEJcmptRbRJPZhVOadil
         SOsOz6Shdp0nbV90JpWb28afqoTeUmVh3i3yQHdMJaTQ6RDwGkpAbC0u+G+91zkgTvY1
         JCToO/ayXHUH54zSvMHQZ9jaUN7T2IQa4wnXo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796704909; x=1797309709;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1PuDVV5QDmeYs4RZpzuaXdaaIOekqR7Iutq+BF87Rz0=;
        b=ggYfBoymXNppQlR4o40qJmXZRJutQY6AS1b51bxCM9EnrCCt9uFtPCUIXy5IgXGmmR
         eA576qtOaG96hOQSU1RsA+DoIpJXd/t41KJcJa2RIYfbLXVVZs7xkTRgIPAJW49Q0cNm
         Ft0qJ/708rYP/UnAzG0E0z0BHUHtRtrY/Kt8baDxAkjY4U6OAEASUV0vmI7BIYULuoCs
         FHdl2HY3HL7bsuaNFpf8Na4WQuyuHDx2wLUBVmpj9QhupSIj/J0EKvJFXqcBnvop9Vbz
         mOz6dBf/Pp9pqFV2vR8NrTyLnE3miRNggQhVLEAalaDoIL105bCgbt+EJkisFpbTVypJ
         Nu/A==
X-Forwarded-Encrypted: i=1; AL+hErHPF6LSwscJjAb8SJbWhuBnbl/kw6DqaAFoiWA0Dl3g4RqaJ8qp+GjdTBuZ7UfPcwzIhcBoGYrJun4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFF6PkhUdGPkB0CDBaLOv53NFKLSFrnZ6QvP+yLRbrCYkUFSZYn
	iIhrS0uK1QKUNHjawZHHHK1sssuU9VEis+hlIwIR+M3NHicwkSNjNCOcCMov4aVih+c=
X-Gm-Gg: AZFdTZe1xhuAjD5vF+1vp3rwM69bmCxzjGYA4U6iBXru8td/NdGhoXWE6QXgPHjJrFC
	QhUR8mYV9Nzx4xbSqATV2ipK1dk6UtM8PZrXbwUPuhOg9xmwweTswRyqmht3diD1ZJBor9pZnjH
	1GLRlJZ1UiN+ohX9K6k75MgTmhXJtWvsjZroRzZO8AI2uuKTqQvwQAgBzFoikH5rkjNM2vwizwz
	KBMAEKrdkh91MDi1EB6ClLdOzkbBDc1wl/W5W/PC8w1KEIjg5+WqisEYbfCPAEmm8jhxlqWO4Wo
	ULe+lmjSqvIIYoYqyLziScCLSJgfNyrZoCGwqft6KcaFE0KinlwS6Oey1Sin2zkO+kH5uCJ5QcN
	YxmcXRPwhNQfOJpcXNjHO7wvuandrm28aBIHv7LzE4eTz5YX8/XHX+bivFeZdcpkawL/HjaJBnF
	T1aMk4Sfpv9dAzFv/DIETKvTaJcDZnqdh4GXdFENgYDdSUOyFGIVhCXAtqjPi5T2RDcGzTINGSN
	DrUX9Wnja2rdxSdQCdjt3mFwjokm08vged/yAinxIccTchw/iAUq/0kw7tIyyl/N7EuuwxcJYR7
	+YSODcuM4GFHW8oM1VIq33lpt0vZS4ESWEGYNVutsVwCimXykXyOlDsggHJwffBTSI11bX+Svic
	bayEyxTwdjVqemdkB24trTqVf4tYPXJAwvM4sgpLIY0I6H6M2GLWdGZ9CyphkfIqQQVzMyPx7fm
	b2DkkTDpyfTG7neHvIp1u8HDR5vFRnGKEKu6eVOMiIwWplj9k1uCW8v/3/RFyCUtbe1qAUJvLyl
	ogk3DjnBfP/UAmQOCUUTY3kvFIAitaeq4BaC7yU5vkh
X-Received: by 2002:a05:690c:4884:b0:8b4:d91e:cb44 with SMTP id 00721157ae682-8b660df8d55mr46264267b3.99.1796704909173;
        Mon, 07 Dec 2026 20:41:49 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d36a34sm54825437b3.11.2026.12.07.20.41.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:41:48 -0800 (PST)
Date: Mon, 07 Dec 2026 20:41:45 -0800
Message-ID: <f538b63fff4c976a2d33d35d9986743e21568d6e.1796704776.git.chris@chrisdown.name>
In-Reply-To: <cover.1796704776.git.chris@chrisdown.name>
References: <cover.1796704776.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 2/2] docs: coding-assistants: Tell assistants to search the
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
---
 Documentation/process/coding-assistants.rst | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/Documentation/process/coding-assistants.rst b/Documentation/process/coding-assistants.rst
index 562ebf3114da..95ee1d7a1a30 100644
--- a/Documentation/process/coding-assistants.rst
+++ b/Documentation/process/coding-assistants.rst
@@ -54,6 +54,15 @@ these steps:
    attempting to create a reproducer to demonstrate it. Lacking it may cause
    the report to be ignored, as many unverified bug reports sent to maintainers
    happen to be invalid. Stop here if it finally looks wrong.
+#. Before writing a fix, search the mailing list archives for an earlier
+   report or fix of the same bug. This is important, because patches that were
+   posted but not merged do not show in the git tree. You can use
+   ``lei q -I https://lore.kernel.org/all/`` to search for them, and use
+   ``b4 mbox`` to fetch a thread. Search for the names of the functions
+   involved, and for the first 12 characters of the ID of the commit that
+   introduced the bug (as this is how it is named by the Fixes: tag). If an
+   earlier report or fix exists, stop here and tell the user about it. If the
+   archives could not be searched, say so explicitly.
 #. Write a fix for the bug. This part is not optional: except in a few very
    rare cases, an AI assistant able to find a bug is able to fix it. Note that
    fixes written in the same session as used to find the bug will generally
-- 
2.56.1

