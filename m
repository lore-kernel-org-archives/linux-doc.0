Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.60
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600111;
	b=no2GdkGXxkUbNNFVmz1Xvsix9nqPGElyYLdgTaFbY7UDy96UPP7QO22d9hsvKaM2AIFY
	 WojvAM7A/nQpdIVXii2sNi5MPglS8aw1vEKHnQMWdto06+YzkVyh55YFvBK+rRqA3tYS7
	 4MrDSblJ9TATez68YlO+pIuY/wilfwWaKZp/Gm/Voi+B/gKLGaH/8+FlD6edcM3dUWNrA
	 /4UYJ+snh2WNLPTHsQ2cqbITBc+YIZ68xe5bnoDzJCJOFYV8kNPcIRfr1dlqMAEC/73N8
	 hp3IvMzp8x/iUcAFjr2aqplattxg/Vs6Er8xfkquQvFAHWs0+Us9WFVKI8ILxglfPgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600111;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zkl/V7CGuMNiczRASKKrJGJJRjj6pnFa4MNhuNakXS4=;
	b=XIcYeiNQ7cBFL+Ivm8U4Ap1JIuAJ4BTd7+7LHQUzAVETBqafEA2c+nkdZEUV12Bntb/w
	 g+QMmZglwpTp16ih0QkoJpfM+8fp3R4w06lvTRnf/j7y81h+6tFHlm/2wbxmGAJt7xZbt
	 l/Be7oSl4mztv4mKgtQXK1g1umKOfNv321t7JcsNSZZLgOJRPmOXIL2ie/9YrX9qgfZ08
	 3kWLKmA91yRoYx8tuKOZt5V2hR+3pc+fGFuef8/P9tMQ0/hemrUCtZmlWDZrpLhIZtr/l
	 n07opU5reOfSqMBMihrP4qNZ3QluxrHpeCngaPgY+b/5wf41XXP0NCjyDoM5j4spWQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=draBSIWF;
	arc=none smtp.remote-ip=95.215.58.60
Received: from mta1.migadu.com (out-60.mta1.migadu.com [95.215.58.60])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D465606A333
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 13:21:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D465606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=draBSIWF
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=hH8qNicGlr6zvOsyjg3BNu+RrlMC6kyuO5q4n+WMfNo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797600108; v=1; x=1798204908;
 b=draBSIWFxwd35/ZsKb17WpopKwvKgxXbypw/v/L9zOqSfyG8EifSjW86d+AdJ6iNq2KHKkdy
 emoKyNtKfBtd23t+3Jg0513Ec+TFB7vIeLtt0P6ZBx9ZWoMdifsX7gyzgL26KUM+TqMp4Hg1+Pc
 EUhJukkdTyt5pnwbdkcicj4Q=
X-Envelope-To: linux-doc@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 6abbd22042e81ee2;
	Fri, 18 Dec 2026 13:21:48 +0000
X-Mizu-Trace-ID: 6abbd22042e81ee2
X-Migadu-Flow: FLOW_OUT
From: xiongwei.song@linux.dev
To: alexs@kernel.org,
	si.yanteng@linux.dev,
	dzm91@hust.edu.cn,
	wy@wyuan.org,
	boqun@kernel.org
Cc: corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	paulmck@kernel.org,
	linux-doc@vger.kernel.org,
	rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Xiongwei Song <xiongwei.song@linux.dev>
Subject: [PATCH v5 1/2] docs/zh_CN: Add RCU/index.rst translation
Date: Fri, 18 Dec 2026 21:21:03 +0800
Message-ID: <20261218132107.5357-2-xiongwei.song@linux.dev>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261218132107.5357-1-xiongwei.song@linux.dev>
References: <20261218132107.5357-1-xiongwei.song@linux.dev>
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

From: Xiongwei Song <xiongwei.song@linux.dev>

Translate .../RCU/index.rst into Chinese and update subsystem-apis.rst

Update the translation through commit a592a36e4937
("Documentation: use a source-read extension for the index link boilerplate")

Signed-off-by: Xiongwei Song <xiongwei.song@linux.dev>
---
 .../translations/zh_CN/RCU/index.rst          | 43 +++++++++++++++++++
 .../translations/zh_CN/subsystem-apis.rst     |  1 +
 2 files changed, 44 insertions(+)
 create mode 100644 Documentation/translations/zh_CN/RCU/index.rst

diff --git a/Documentation/translations/zh_CN/RCU/index.rst b/Documentation/translations/zh_CN/RCU/index.rst
new file mode 100644
index 000000000000..6e4fc7919b82
--- /dev/null
+++ b/Documentation/translations/zh_CN/RCU/index.rst
@@ -0,0 +1,43 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. _zh_cn_rcu_handbook:
+
+.. include:: ../disclaimer-zh_CN.rst
+
+:Original: Documentation/RCU/index.rst
+
+============
+RCU Handbook
+============
+
+.. toctree::
+   :maxdepth: 2
+
+TODOLIST:
+
+* checklist
+* lockdep
+* lockdep-splat
+* rcubarrier
+* rcu_dereference
+* whatisRCU
+* rcu
+* rculist_nulls
+* rcuref
+* torture
+* stallwarn
+* listRCU
+* NMI-RCU
+* UP
+
+* Design/Memory-Ordering/Tree-RCU-Memory-Ordering
+* Design/Expedited-Grace-Periods/Expedited-Grace-Periods
+* Design/Requirements/Requirements
+* Design/Data-Structures/Data-Structures
+
+.. only::  subproject and html
+
+   Indices
+   =======
+
+   * :ref:`genindex`
diff --git a/Documentation/translations/zh_CN/subsystem-apis.rst b/Documentation/translations/zh_CN/subsystem-apis.rst
index 62680243e799..515a2708cff1 100644
--- a/Documentation/translations/zh_CN/subsystem-apis.rst
+++ b/Documentation/translations/zh_CN/subsystem-apis.rst
@@ -25,6 +25,7 @@
    power/index
    scheduler/index
    locking/index
+   RCU/index
 
 TODOList:
 
-- 
2.52.0

