Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798198494;
	b=IaV2v57eTQHcVug3IDHha+fBiEux6JyROc8eXr1fomrNQ9UVNe04P1WE/OhAJj2dPmp8
	 lg6j/Ept22FVTjZTafaUrQyJX/6IhdbfWQ/NI7UULqnIzCLXZloII9cKo/RjR+V78LLr1
	 vM7l9hVfTWE27xyvZxWOQ/QD5NLu6bpSuRAPFtMEcEACRFRatIGRRWKAYyDNypF2TzQAd
	 KlNVkHlatBmsFqNawW78a9qVmy6OB8EZwlYmv0BbpU522zIpJ1AbJNKhDCtGNv0FY260d
	 YuEoglPWA2Y6Q/NmMX4yXA3FoblNaogvy0j6jJy7xUJ9eV5TWwiQZUBFIx9QTICg0LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798198494;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=IHcXcpASjq3D44kwk+rcVs+gw2Ww156Pval30dGuRMI=;
	b=dqjOAX6i5RdiNIzS0FoYn1/8uo9bUMUOxY81vzU/csHOqTDaOZCyaE7pvROq8MTdDrMu
	 KG9+fJhhYbVp5hEI+XJCI5sRdmCGEUqzreFC68WlnG7TvaD17xCarNawCQgSaVDpKF1F/
	 ho0+ktMIwRH1QMQiJ/yB+nK6nSZgVVVtZOxSDwxO3kAgPDMKzwOFTiIp1ry4ajehOyQeh
	 lq1GB6CqvWAgt2johQ8xRFxFPZSgtgq4H1shAlAVqCic3qxuaVilljYXh2iXKr/emHAOl
	 D8v37eyu4SKdPv/8hDE9C93Pgg/L4vJ5R7eRnaPBROxINr7ANX931x7m198cJCRSJug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=Jy2N1AKA;
	arc=none smtp.remote-ip=220.197.31.6
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C56D606A31A
	for <linux-doc@vger.kernel.org>; Fri, 25 Dec 2026 11:34:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C56D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=Jy2N1AKA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=IHcXcpASjq3D44kwk+rcVs+gw2Ww156Pval30dGuRMI=;
	b=Jy2N1AKA1FPsmB1bEC5lhdaUstE99Abi9jJxCH4byWi9LTUhLKmzS7NYBMpzEn
	Y1Oa7WsRLvh++eLW1J8ZPsEy9XByKpqtE+50re+4gByWp18imqTGidzRKgTrwL6z
	lM0vKUx6kdiJrsEnozCAXfuSDnmQ7T27TvB+wkvdxi15s=
Received: from peter-desktop.. (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3F_XCVC5rNdfqGg--.27584S3;
	Fri, 25 Dec 2026 19:34:27 +0800 (CST)
From: YikunWei <YikunWei@126.com>
To: alexs@kernel.org
Cc: si.yanteng@linux.dev,
	dzm91@hust.edu.cn,
	wy@wyuan.org,
	linux-doc@vger.kernel.org,
	Yikun Wei <YikunWei@126.com>
Subject: [PATCH v7 1/4] docs/zh_CN: Add contribution maturity model translation
Date: Fri, 25 Dec 2026 19:34:23 +0800
Message-ID: <20261225113426.6-2-YikunWei@126.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225113426.6-1-YikunWei@126.com>
References: <20261219053319.6-1-YikunWei@126.com>
 <20261225113426.6-1-YikunWei@126.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3F_XCVC5rNdfqGg--.27584S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxCFW3KF1xuw1fJr13Cr17KFg_yoWrKrWUpF
	ZF9FyfCa10qryrKrWxGFyxWFyfXa4rAF4kXFy7X3ZIqFyfJw1fJr43KryDKrn7WF4rAay8
	XF4fKrWUG3y8ZwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRFD7hUUUUU=
X-CM-SenderInfo: p1ln30xzhlqiyswou0bp/xtbBqAWsrmsuVMVM5wAA3Q

From: Yikun Wei <YikunWei@126.com>

Translate .../process/contribution-maturity-model.rst into Chinese.

Update the translation through commit 10a29eb658b3
("Documentation/process: Add Linux Kernel Contribution Maturity Model")

Signed-off-by: Yikun Wei <YikunWei@126.com>
---
 .../process/contribution-maturity-model.rst   | 79 +++++++++++++++++++
 .../translations/zh_CN/process/index.rst      |  2 +-
 2 files changed, 80 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/translations/zh_CN/process/contribution-maturity-model.rst

diff --git a/Documentation/translations/zh_CN/process/contribution-maturity-model.rst b/Documentation/translations/zh_CN/process/contribution-maturity-model.rst
new file mode 100644
index 000000000000..8f499ebe1929
--- /dev/null
+++ b/Documentation/translations/zh_CN/process/contribution-maturity-model.rst
@@ -0,0 +1,79 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. include:: ../disclaimer-zh_CN.rst
+
+:Original: Documentation/process/contribution-maturity-model.rst
+
+Linux 内核贡献成熟度模型
+========================
+
+背景
+====
+
+作为 2021 年 Linux 内核维护者峰会的一部分，与会者围绕内核维护者招募以及维护者
+接棒这一难题展开了 `讨论 <https://lwn.net/Articles/870581/>`_。讨论形成的一项
+结论是：作为 Linux 内核社区一员的各家公司，应当允许工程师把担任维护者纳入本职
+工作，使其得以成长为受人尊重的领导者，并最终成为内核维护者。为了维系一条稳固的
+人才梯队，应当允许并鼓励开发者承担上游贡献，例如审阅他人的补丁、重构内核基础设施
+以及编写文档。
+
+为此，Linux 基金会技术顾问委员会（TAB）提出了本《Linux 内核贡献成熟度模型》。
+这些针对上游社区参与的共同期望，旨在提升个体开发者的影响力、加强组织间的协作，
+并改善 Linux 内核生态的整体健康度。
+
+TAB 敦促各组织持续评估自身的开源成熟度模型，并承诺做出改进以与该模型对齐。为使
+评估真正见效，评估应吸纳来自组织各层面的反馈，包括管理层以及各个资历层级的开发者。
+本着开源的精神，我们鼓励各组织公开其评估结果以及改善上游社区参与度的计划。
+
+第 0 级
+=======
+
+* 不允许软件工程师向 Linux 内核贡献补丁。
+
+第 1 级
+=======
+
+* 允许软件工程师向 Linux 内核贡献补丁，无论是作为本职工作的一部分，还是利用
+  个人时间。
+
+第 2 级
+=======
+
+* 期望软件工程师将向上游 Linux 内核贡献作为本职工作的一部分。
+* 支持软件工程师将参加 Linux 相关的会议纳入工作范畴。
+* 在晋升与绩效评估中，将考量软件工程师的上游代码贡献。
+
+第 3 级
+=======
+
+* 期望软件工程师将审阅补丁（包括由其他公司工程师撰写的补丁）作为本职工作的
+  一部分。
+* 向 Linux 相关会议或学术会议（例如由 Linux 基金会、Usenix、ACM 等组织的会议）
+  提交演讲或论文，被视为工程师工作的一部分。
+* 在晋升与绩效评估中，将考量软件工程师的社区贡献。
+* 组织应定期汇报其开源贡献的度量指标，并对这些指标长期跟踪。这些指标可以仅限
+  组织内部发布，也可由组织自行决定部分或全部对外公开。强烈建议纳入的度量指标
+  包括：
+
+  * 团队或组织的上游内核贡献数量（例如，向某位经理、总监或副总裁汇报的所有人员）。
+  * 组织内做出过上游贡献的内核开发者，占组织内核开发者总数的比例。
+  * 组织服务器和/或产品中所用内核，与内部内核所基于的上游内核发布日期之间的
+    时间间隔。
+  * 内部内核中存在的树外（out-of-tree）提交数量。
+
+第 4 级
+=======
+
+* 鼓励软件工程师将一部分工作时间投入到“上游工作”中。此处“上游工作”指：审阅补丁、
+  担任程序委员会委员、改进核心项目基础设施（如编写或维护测试）、削减上游技术债务、
+  编写文档等。
+* 支持软件工程师协助组织 Linux 相关的会议。
+* 组织将在正式的绩效评估中，考量社区成员的反馈。
+
+第 5 级
+=======
+
+* 将上游内核开发视为一个正式的工作岗位，工程师至少要将三分之一的时间用于上游
+  工作。
+* 组织将主动征求社区成员的反馈，并将其作为正式绩效评估的一项考量因素。
+* 组织将在内部定期汇报：上游工作与直接追求业务目标的工作之间的时间比例。
diff --git a/Documentation/translations/zh_CN/process/index.rst b/Documentation/translations/zh_CN/process/index.rst
index 01d9135dbd1f..757c0f945bd4 100644
--- a/Documentation/translations/zh_CN/process/index.rst
+++ b/Documentation/translations/zh_CN/process/index.rst
@@ -58,6 +58,7 @@ Todolist:
    license-rules
    code-of-conduct
    code-of-conduct-interpretation
+   contribution-maturity-model
    kernel-enforcement-statement
    kernel-driver-statement
    stable-api-nonsense
@@ -67,7 +68,6 @@ Todolist:
 
 Todolist:
 
-* contribution-maturity-model
 * generated-content
 * coding-assistants
 * conclave
-- 
2.43.0

