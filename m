Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796355237;
	b=v6sDm0y2NoOgZZDVwtOHgY03hVATyIHLyUNxVMPcuZ56yXCb/U+GkzZGITvBQEdGtAPq
	 aqSdtfSnQPwO9fTCEPimx6wk+1hHy7rtBa9T7YsxkriRCBrK5J+qc9IEt49+/z422fmjF
	 s79kO/Eu13A/mSwo5jh7RHimc/m7BAeBg+PwSWVYFvuExeHW4khqY0qiwi6KpLHzvKbkB
	 Ybdrrzc9gO+ywVBK7fHdBYE/9kWMYRTGixvte87l8MAMOUMJyDa7xDL0dMXARE4OqtgFE
	 gbV15ygpFZrELwEUn+34seh0V72enhTlo1glWX0lPjyIwAICCPDjkVqiZnYZtZQ/3Vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796355237;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lQCn61Mr0WkCsoPewVPhqWp8zXcYEHX3ysj4VhZYuUc=;
	b=2DSHNxYwl/XyI9XtTdnAap1rexugnuCX/sheYHRUdx0UxIFxkxM7U6juUokNOWAHsuDQ
	 Cpvf09SQ4BqumvrAu6qQmz5eSo6fZ0+tfvpN/rVIPNH3WCAgs4bX0GQE6mTDtTf0Vd4C2
	 5d/2OPwTZV+lqYtzqp4dzDw/ha58TFi5LikjZZwamugONxZkF8QDtd2ryArEXAMtf5mAA
	 b+9hR4YK6ZcmeCvwkJbB5y2+QGNUZNpEgKQHixytK5gaY2Nhzu4vzRnZTd2qGi7RWdhF0
	 I2buFv7Awz64yOjvkQeXbt8pIpXxusNZurtdP3DgMKg3oUaJP9axaA5/MBvxV4kyJiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="a/AZ7z2a";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ABF0606A322
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 03:33:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a/AZ7z2a
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796355237;
	b=FfI/LkDt1EIMwAygRKe6eiqAy/f1ayv3TyWUb5XWR6yqH/jfnjCRIBNgcopvbA1+xyCK
	 CQLm8kD72eXorYR4GnF4Qenmz5xgVzXWZhGhv5CFdT/U6nmw0HHy79o2ROeXHTi1IPjkv
	 ERL/XSHdV9SYm76FsxyP/XM+11TwrqCP8Z7OnEeZHQv1eEZJ1ddIpQV148I48BiCiZTx2
	 FR1z60UFA6YrNFAqUYued5x4thmrOX7/ukODcMrr45mU2pLDiD0cJ3U29mnHlHz8cOWpa
	 fDFFqFXiIshfsjenq0SIPwM1ofFWR2xH8LTxp5tx3jnIKgnmOZaVqDYC3GnO8raRbLQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796355237;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lQCn61Mr0WkCsoPewVPhqWp8zXcYEHX3ysj4VhZYuUc=;
	b=V2eYjrWI4MKECyxZ8Oc/Otk9FZrEnrnJH+XAdyL6L2LAGYMjTUo/A/QALyV38JQzKWUV
	 hfEmLhp3UuYRCVMitUfgU6YYHh4dvb3a5KigVYT4NTIeERj+ymzwzSBC7zhLV9TBgzMKF
	 0XNZ/Pvrfb5kFIYLjPDsHUjBkIU3gS8U1ij7BpjJ5UhqycGJmg0LDYVXQErVbiu+pTF5Z
	 zQ6z4VlS09K2w8e6GDFRxy616E+KC4pUkzuxlNrIvtQUgJJdyaae0rNJHxPbPK4TU7zQn
	 hTOhrk0YFxSgXpLcWkrf7meyAxrnelWdV0ZN0sYrHKU40gJYbpmGd6QzQraefHAkqkA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 69F481F000C2;
	Fri,  4 Dec 2026 03:33:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796355237;
	bh=lQCn61Mr0WkCsoPewVPhqWp8zXcYEHX3ysj4VhZYuUc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=a/AZ7z2aYV27OHDHpBAaplnV7aUCK/m6IyNxXY6I34xRU6oZnljeLVf/dGM/0OpFM
	 ZjFK/D24HXJIX5vssyMEDizlaKGdgTP3WUuNNhSiL+iX2nVTdT79tMM4XDUM4E5vOi
	 WoVsnuXTqjG307VhfhM6gKDO4mKUMox7mSwWEEx+SGlyA99XCi7ixYi57tFGycQdvX
	 HhqnexJCVpx9nnbs+DEbuU9Acv1HLGDuKepWEytKBJoug2ViIVhKv4tiqwZe+Mfb+t
	 WcMN+lBvTkfmhnucZzukvp2LP/XlqWUyIP7ajExmO0mdm+AFJXKNm8xyQUNRwHwWZS
	 928raGoAKL4oQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BE6F24D8B8;
	Fri,  4 Dec 2026 03:33:55 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 11:33:50 +0800
Subject: [PATCH v3] docs/zh_CN: sync process/cve.rst with upstream
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-patch-zh-cn-cve-sync-v3-1-8491e53df59b@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NwQ6CMBAFf4X07Jp2KyV48j+Mh1K2UKNAWmxEw
 r9L8eJNj5O8NzOzQN5RYMdsZp6iC67vVpC7jJlWdw2Bq1dmyFEJ5BIGPZoWXi2YDkwkCFNngCN
 xy4lXvFJsvQ6erHtu2vPlw+FRXcmMyZUWrQtj76etG0Xa/UhEAQKk1AoRS1vn1am5a3fbm/7OU
 iLiPxJMEpXb8iCFKor8W7IsyxuUI0+qDwEAAA==
X-Change-ID: 20261203-patch-zh-cn-cve-sync-02e0f0e0b0b6
To: Alex Shi <alexs@kernel.org>, Yanteng Si <si.yanteng@linux.dev>, 
 Dongliang Mu <dzm91@hust.edu.cn>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Weijie Yuan <wy@wyuan.org>, linux-doc@vger.kernel.org, 
 Pavee Zheng <pavee.zheng@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796355234; l=4628;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=h84Lr19zmvDwW0azgZQu1BWFmmRqXeM6oVX98917T5c=;
 b=QWK5V8+BacqZJVCP4S0xOdIqQ+Byk3DKnnAKai/f83Q2eDMou6k9pASI8jPmCneaPjkr5CSZw
 GuLa7khgILBCgKPgAqoFxMWAfOBlURfCC0cV53rBk21J81WksTw/Ivp
X-Developer-Key: i=pavee.zheng@gmail.com; a=ed25519;
 pk=tKWX/JHvHgKJscWsVefc3+t39eSysVDI8/ZkQl1Rlyo=
X-Endpoint-Received: by B4 Relay for pavee.zheng@gmail.com/20261203 with
 auth_id=1729
X-Original-From: Pavee Zheng <pavee.zheng@gmail.com>
Reply-To: pavee.zheng@gmail.com
Content-Transfer-Encoding: 8bit

From: Pavee Zheng <pavee.zheng@gmail.com>

Translate the newly added "Getting security fixes" section of
Documentation/process/cve.rst into Simplified Chinese, preserving the
upstream :ref: cross-reference targets to process/security-bugs.rst.

Update the translation through commit a0062a099c40
("docs: cve: Describe how security fixes reach users")

Reviewed-by: Dongliang Mu <dzm91@hust.edu.cn>
Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
---
The initial Chinese translation draft of the added section was generated
with an AI coding assistant (Antigravity) and checked against the
English source. Verified with tools/docs/checktransupdate.py (0 commits
behind), scripts/checkpatch.pl --strict, and in a Linux container
(Sphinx 9.0.4) with "make htmldocs" using both
SPHINXDIRS="process translations/zh_CN" (0 RST syntax warnings) and a
root Documentation/ build scoped via include_patterns (0 warnings on
cve.rst; verified both :ref: links resolve to process/security-bugs.html
in rendered HTML). An unfiltered full-tree "make htmldocs" build was not
run.

Sorry for the workflow hiccups in v1/v2 -- this is my first time
submitting patches to the Linux kernel (using an AI assistant to help
draft the translation), and I am still getting familiar with the
conventions. Thank you for your patience and guidance; I will follow
the docs/zh_CN workflow carefully going forward.
---
Changes in v3:
- Rebase onto alexs/linux.git (docs-next) as requested by Dongliang Mu
  (the base-commit trailer in v2 was automatically generated by b4 from
  linux-next).
- Collect Reviewed-by from Dongliang Mu.
- Link to v2: https://patch.msgid.link/20261203-patch-zh-cn-cve-sync-v2-1-365f94316775@gmail.com

Changes in v2:
- Move the AI assistance and verification disclosure below the '---' cut
  line as requested by Weijie Yuan and Dongliang Mu.
- Link to v1: https://patch.msgid.link/20261203-patch-zh-cn-cve-sync-v1-1-33a62229fd5b@gmail.com
---
 Documentation/translations/zh_CN/process/cve.rst | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/Documentation/translations/zh_CN/process/cve.rst b/Documentation/translations/zh_CN/process/cve.rst
index e39b796efcec..82486a2812d8 100644
--- a/Documentation/translations/zh_CN/process/cve.rst
+++ b/Documentation/translations/zh_CN/process/cve.rst
@@ -87,3 +87,27 @@ Linux用户都应该意识到，大量分配的CVEs与他们的系统无关。
 说，整体问题的解决方案并不是在单个更改中找到的，而是在彼此之上的许多修复的总
 和。理想情况下，CVE将被分配给所有问题的所有修复，但有时我们将无法注意到一些
 修复，因此某些修复可能在没有CVE的情况下被采取。
+
+获取安全修复
+============
+
+安全问题的修复与所有其他修复一样，都是通过 https://kernel.org/releases.html
+列出的稳定版和长期维护版内核版本送达用户的。这些版本发布频繁，且每个版本都由
+众多社区成员作为一个整体进行测试。CVE 分配团队会在 linux-cve-announce 邮件
+列表上公布这些修复，并且仅在修复进入稳定内核树之后才会公布，因此在对应的 CVE
+公布时修复已经可用，没有任何供应商会比其他人更早得知某个 CVE（极少数
+:ref:`受限披露的缺陷
+<process/security-bugs:Disclosure and embargoed information>` 的情况除外，
+其中不包括 :ref:`AI 发现的缺陷
+<process/security-bugs:What qualifies as a security bug>`）。所有这些都面向
+所有人免费提供。
+
+应对 CVE 的最佳方式，也是获取修复的最快途径，就是运行这些内核版本之一并持续
+保持更新。不再受上述列表支持的内核版本，只有在有人向后移植修复后才能获得修
+复，而这项工作是在内核社区之外完成的。
+
+如果您的内核来自某个 Linux 发行版或其他供应商，将修复合入该内核是该供应商的
+责任。内核开发者和稳定版维护者负责发布修复，但不会将其集成到各个供应商的内核
+中。如果修复送达您的时间晚于您的需求，请向您的供应商提出，尤其是如果您为其支
+持服务支付了费用，因为保持内核最新且安全正是该支持服务应提供的一部分。如果您
+的供应商跟不上更新节奏，有些发行版会紧跟稳定版发布并及时提供修复，且同样免费。

---
base-commit: b8372eaeae0b43aefa81ef2bceadee2d4256a593
change-id: 20261203-patch-zh-cn-cve-sync-02e0f0e0b0b6

Best regards,
--  
Pavee Zheng <pavee.zheng@gmail.com>


