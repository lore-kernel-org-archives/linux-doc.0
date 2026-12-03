Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796261946;
	b=hBBP9rpTe6xwF2uy22gIzTmI4QJhXe0cH6EKyuX6jcuhaTxz45/9v+rsQFQP10ne1YKp
	 PLcn30VBMBA/GUht1EEB6hKxnPjek3Yf7739bCKAVtxFaCO2YmNqdtJQ1yOq457vRuDxj
	 RZIHOSJx2ns5iFF/wkN/QFZhJ607yZEKcRGdqScF/+zpTaL/qBDiLnisw3vkdFdcfahFZ
	 iNbvEDvqDZP6uKqQAY8yIUkCNOIQrC/6v87Mw2ONO6x/RahcOH0JGjOgT/C/Jy8bsl8O0
	 BUW3HmYPd+elwFHTU+E6eN27FmayiajeUnnhH+rk+1OXGnRTjxyI82751UsmjXl5eJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261946;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=glmJIGUcTAyuxIriCBAjJzFTsc633ppmiuQfOsuy6eg=;
	b=2Fb39QRNkepUOU8cpZsSUtD2Ebt8LEObAbPVXWGcNCAchjiPccpTFHhkPaKybirb8dPI
	 TYcABR+LmR20S1HIfteTRUrvJvASmmiS43jS+1lambnjHyEy43meKnimaJCz2goReoMID
	 STKzZlWf9k/x2fqNWvSp6mrmIwhXX9WMSAw9FVkvM+h3+zIbB8apLpe6Cias+JmEvPuOy
	 BewV1PDjx/0WAqwtZoKWytHnumJULAUnpJAHkXeWj1CTsYrYuvSFJkVmwRfLWhpVXezCs
	 8H/87N1LIC6tCrdcF6lEIIDIUzyB+jjQFbDXtwn9ZRkee0JX5vP9yD2ctXjOTAhzVcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oovJQPlH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 559CD606A322
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 01:39:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oovJQPlH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796261946;
	b=GuafFTIwaAouWUIMK7c86/fvUXtMAeUHSUoch9wjX4sYC8XQNQ3C2nCdij3/nUWPWMTV
	 71a+ddhjWVHr+vnd3xguPnu3H6sYniCUag6rv+l3HtZZkddbE/53hSMHfuBoAcPkxWJUb
	 GK8dhmSHGYgwBB4321NQhIBgQnewEv4Z6V4uC7BeD7/aIYMIgDWiLZlki8ZMHRGITJZ/g
	 CJy0t7LubAHuMAGb1yx1GuNwnglVsnf48OjPPMw9mCcG41Hk/GxzrbJetiRs/8cRllIvy
	 viMLAxfjgzp+aqQqQfsHrIJQYjUP31KSkiY6n0kBkClAwERAUUl5SfLEwpj9HQ+dprw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796261946;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=glmJIGUcTAyuxIriCBAjJzFTsc633ppmiuQfOsuy6eg=;
	b=wnySPo5faPA/mA4CRXmsWDzqr1iTcrMpZvIz4CRVzz3JohgprMcUQafJ0EZ5bcohW13o
	 S3ZLOxIsIV6n0blYigJF9/BED9oc19TjCzgqV0KSAqIxxFf4jipvvYn6ysZB8LY/lAuG8
	 JMtgCvZaKojsX75cfwX91x+KHp386w7qqLa/e+W5lYkrva0RowHqLTDMYS0R7aZTyS+xj
	 kwDTnQ8UonbiiTUBW4gkG1zCwTW8YlFk9DPeJjmT0HRcHFyZ6i51EIl4kmQIG1VocQBBN
	 lR6ZU9shl6HbWur1Ew8BhpqS70UKFtbYQF818zZI9+gPZK8m1l4HzZw0VKtoJE3SCFQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 759E31F00893;
	Thu,  3 Dec 2026 01:39:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796261946;
	bh=glmJIGUcTAyuxIriCBAjJzFTsc633ppmiuQfOsuy6eg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=oovJQPlHCR3SIc+I0xVm/+902WbjQ3I/kJQKZIlpS/G6WMYu97AMuboyGjvYWCTah
	 VmS8941ma+UncruynyIej5zY8OlQqFDvEqlo6hU4VeyTr4tpGSrR7rGm+xyXNJJWjQ
	 1v0gsZDiaI667XBFGme1g15TDojYEFe55ZEzZyzw6rbJ2BPFxw05qXxKFbZh236A3C
	 kverzCCVbBc9zipHFQ1UBi662B7my71JT+akIF/xaUeLNoY53WrCGkPZimhALD4y6z
	 nE3rsvJ4cs0Rx9Um7GSt2W1tAbDrH3ggKk84AwFeyrnOpdS4XZ8bg2sKCfkp7KlCUm
	 +dVguW459MpJA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 052CA4F71D;
	Thu,  3 Dec 2026 01:39:05 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Date: Thu, 03 Dec 2026 09:38:50 +0800
Subject: [PATCH] docs/zh_CN: sync process/cve.rst with upstream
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
Message-Id: <20261203-patch-zh-cn-cve-sync-v1-1-33a62229fd5b@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMMQ6CQBBG4auQqZ1kWBMKr2Is2OHHHYuV7CARC
 Hd31fIr3tvJUQxOl2angsXcnrmiPTWkqc93sA3VFCR0bZAzT/2sibfEmlkXsK9ZWQJkFEiU2FF
 Np4LR3r/t9fa3v+IDOn9fdBwf31Edb3gAAAA=
X-Change-ID: 20261203-patch-zh-cn-cve-sync-02e0f0e0b0b6
To: Alex Shi <alexs@kernel.org>, Yanteng Si <si.yanteng@linux.dev>, 
 Dongliang Mu <dzm91@hust.edu.cn>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-doc@vger.kernel.org, Pavee Zheng <pavee.zheng@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796261944; l=3687;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=Qqi4CTiTpXTyAkzQTi0v+bcS3gDHNlyxNXhurnjZOvc=;
 b=SpJ6s0vBaP8WwjqSkxsCrH+l/zZ1lRj3ST0F/JJyH9YXzJZ0seZKKoKeA3l4XqV2/v31CmdF5
 aq8/D6UuAKGBvLNdux7BED7f3rek4bsK2sfhhQZi9pFyO167Durc22M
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

Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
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
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261203-patch-zh-cn-cve-sync-02e0f0e0b0b6

Best regards,
--  
Pavee Zheng <pavee.zheng@gmail.com>


