Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.215
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738695;
	b=DPJ8txn7RoA7Mpd4UcTosfaR/Izx8/1syX8RtjAB2lyUJnVDtPdKvRcnNKK9cbSVbSL4
	 ohliBBHsOdLeO3o+duYcpk0FelsjV6eLoWWrnXEPY/NvDCvNqI0Kf3gt6FsXR4tzhzZIM
	 v78OZT5JP+PlBdO8L6QnNRuMsx93S9maK7iY8jp+Dev7LYASbuEGQ4XK+fw84ITzGq/WP
	 +BCXXiNxLJVSdqmjxPd9rW1bl72/6h2hLlvAOgPb8nbfq/3TSyOhbCfKWQjCgdJGflJfq
	 7p2rKL+2i2GXxyV1dYNfGrt49uDlxNMNMunq5ccqQCMixltrLFbPXN93MUqOHU0MSgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738695;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qsZZGPfDDb4P/4ReMRwtRjBxXPd8rKDWwAXHKKlweRA=;
	b=0Z/Kr8NLL+Mur7l8D95wuRBlCQOrx3FjuxGDb40+c5h/qmSgxezbQ9n48SnCgK+N+Otq
	 Y5w/0OcoazrBDz/gkaqmMAd+HWmK9rNURwLpOdoNOF1kkRTUiUS78rqELWlO8420q84g8
	 Hw2Wgxqn3BTVUDiO+2rVCtka/BNKes/vFEUFjXE+G+8CZ6NsqH1TaH5Y7yCQQ4cmJ4fER
	 CXmdVZY4AUlQLtTPJ4bLA4bn1zSdR97UPMScXOQvf7m5+KEBk+nHYtBsCecp0KG/6U72d
	 aLCz63lpk4B5hA0f9guprdMkqfN3jdTSDpdLbX/hG1hiw9s2qMsvgOb3u07W+RYPK2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EsrLjrrN;
	arc=none smtp.remote-ip=95.215.58.215
Received: from mta1.migadu.com (out-215.mta1.migadu.com [95.215.58.215])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD01D606A338
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 14:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD01D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EsrLjrrN
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=YnZsemh9Ge+OGLloKaDMd91qpbSIUmDhPvd5ySj9/XA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796738692; v=1; x=1797343492;
 b=EsrLjrrNbf46rAPHiO4jHJIO/Nmz9JOamul1D2yssQTKuFWK6DxK8mJcXF6bvBvjDi/YiADd
 OHBnEQCItQe+6Ct9gmYQHlsIieDg0qwxzsva95pTWzKLj452XCZri2TAdaTyzXc5nmyO+uXAUYF
 rpafYBEFQFfHws4Z7sMN7qnA=
X-Envelope-To: linux-doc@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 762b5b461a1ddf1d;
	Tue, 08 Dec 2026 14:04:52 +0000
X-Mizu-Trace-ID: 762b5b461a1ddf1d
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
Subject: [PATCH v4 1/2] docs/zh_CN: Add RCU/index.rst translation
Date: Tue,  8 Dec 2026 22:03:47 +0800
Message-ID: <20261208140348.8057-2-xiongwei.song@linux.dev>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261208140348.8057-1-xiongwei.song@linux.dev>
References: <20261208140348.8057-1-xiongwei.song@linux.dev>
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

Update the translation through commit b3eb16109ae1
("doc: Update stallwarn.rst based on RCU Tasks Trace as SRCU")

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
index b52e1feb0167..4488a97934ec 100644
--- a/Documentation/translations/zh_CN/subsystem-apis.rst
+++ b/Documentation/translations/zh_CN/subsystem-apis.rst
@@ -29,6 +29,7 @@
    power/index
    scheduler/index
    locking/index
+   RCU/index
 
 TODOList:
 
-- 
2.52.0

