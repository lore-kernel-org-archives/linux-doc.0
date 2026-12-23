Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034778;
	b=WIT20wfvytAS3N3zZubYw6zWShJGXcQBOZIeK0zogbrmnImcDLnYB6R4ozcJuKByAjqQ
	 Vn6l/eYM1qw47UtiBNkm6rKWXAG7SqQafDCcQM/6PpydRu+ogXFq7awc1yG9WZeIlvn6b
	 VyuSUz+H2bpxVNrR9Cv8Og0Aj5bt4FquaG6hnHvRJe78XWq6N59OGz7LVTY3kkAlGmsMi
	 8UqBgo9NiJJI70ZR2FQAxeqyKJd4xTyi++nvmnh4KYB3LfMOnjG/oOlV5JfsEtYxbWYg+
	 NgHVATTDsiDjqoSptGkwlIcDRCsoipmiu0OvfInMcf2hAZzBjW5Ax2aC++/gxK7SIAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034778;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=O3tV4h/UU2hHyhH+B6hQ/OB2TaF4Mvgi1Cy11E+7bhc=;
	b=QHANpmei18QVpMozKn/p+qN7oZ7mBpUHB8MxWrtlJq5QVfsCtbjRH3liulHlB23W0QBG
	 gGaDV4+ZE8HztRJhQ51+VUbcV2yd9pp7dqePnCCoGSRsmn7I0CvG7k8EunwyXLk1lbH04
	 1IFdLKuRDwCY8HnfM+mJ9MSQ0Or5c/Aqw7AhWv2Ro73IwOtFyWoyOAyXSr3rcfOuyHhVq
	 oLpvOgpfDv6ZHclW6s4H6aglMLqhSB/OH5DUibfFEsj2yQHLgNKcUZZrxt3fUbb/bzcVv
	 0f+gZ+Hsns8pVAyHZ6RC6A/JDyu5/hifaQvurGmy3/7WocyHEPUr/rZfMZlO5KpcXGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iXmMNwgy;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0523606A31A
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 14:06:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0523606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iXmMNwgy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version:
	Content-Type; bh=O3tV4h/UU2hHyhH+B6hQ/OB2TaF4Mvgi1Cy11E+7bhc=;
	b=iXmMNwgyIqReFqOwY4inbZcIO1K4ZF8B0RvKe1EowhW00lQyecfjZiKt1lvND4
	fqQP4cjCe+SENJ0F/fPsyNIt00c+Gzstj0RNRED1f0whvAHwJ6t6PphoC/s5Yi0B
	kv3Us9+eN0sr7CIG3L5muT8h4tEhAeHbJy8heIjGknGBw=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgAHkJ7_1CtrQcniNQ--.64783S2;
	Wed, 23 Dec 2026 22:04:47 +0800 (CST)
From: Chenjia Lv <lvchenjia@163.com>
To: Alex Shi <alexs@kernel.org>,
	Yanteng Si <si.yanteng@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>
Cc: Dongliang Mu <dzm91@hust.edu.cn>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Xu Xin <xu.xin@linux.dev>,
	linux-doc@vger.kernel.org,
	Chenjia Lv <lvchenjia@163.com>
Subject: [PATCH] docs/zh_CN: sync mm/ksm.rst with upstream
Date: Wed, 23 Dec 2026 22:04:35 +0800
Message-Id: <20261223140435.15195-1-lvchenjia@163.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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
X-CM-TRANSID:QCgvCgAHkJ7_1CtrQcniNQ--.64783S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ar1fZrWUXw47Cr17GFy8Xwb_yoW8uFW3pF
	ZIkryftF13AF1I9w1rGryDCr4ayan7Ka1UJry2gw1FyF1kZ3y0qF4Utr97KFyrtrW8ZFy5
	XF4FvFZ5G3WYy37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUj4ENUUUUU=
X-CM-SenderInfo: xoyfxvpqmltqqrwthudrp/xtbDAR8a1msr1P+gngAA3H

Translate the new "Smart scan" section from Documentation/mm/ksm.rst
into Simplified Chinese.

Also update the structure names in the Reference section to
ksm_mm_slot, ksm_stable_node, and ksm_rmap_item (and refer to them as
structs rather than functions), matching commit 1e1ef39523fc
("docs/mm: ksm: use the renamed ksm structure names").

Update the translation through commit 54dc248a5c86
("docs/mm: ksm: describe how smart scan picks the scans to skip")

Signed-off-by: Chenjia Lv <lvchenjia@163.com>
---
 Documentation/translations/zh_CN/mm/ksm.rst | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/Documentation/translations/zh_CN/mm/ksm.rst b/Documentation/translations/zh_CN/mm/ksm.rst
index 822c7a289..ea3bce3f0 100644
--- a/Documentation/translations/zh_CN/mm/ksm.rst
+++ b/Documentation/translations/zh_CN/mm/ksm.rst
@@ -64,7 +64,22 @@ rmap链表变得过大。rmap的遍历具有O(N)的复杂度，其中N是共享
 KSM会定期扫描稳定节点"链"中链接的所有稳定树"副本"，以便删减过时了的稳定节点。
 这种扫描的频率由 ``stable_node_chains_prune_millisecs`` 这个sysfs 接口定义。
 
+智能扫描
+--------
+
+启用 ``smart_scan`` 后，ksmd 会跳过此前尝试合并但未成功的页面。页面
+ksm_rmap_item 中的 ``age`` 字段记录了该页面处于未合并状态期间经过的扫描
+次数。对于 ``age`` 小于 3 的页面，每次扫描都会检查；此后，若 ``age``
+不超过 5 则每 2 次扫描检查一次，不超过 8 则每 4 次扫描检查一次，超过 8
+则每 8 次扫描检查一次。
+
+检查某页面的扫描轮次由全局扫描编号 ``ksm_scan.seqnr`` 决定，而非按页面
+单独计数。不稳定树在每次扫描时都会重建，因此两个内容相同的页面只有在同一次
+扫描中均被检查时才能合并。由于各周期均为 2 的幂，当扫描编号为 8 的倍数时，
+每个页面都会被检查；因此，无论两个相同页面的 ``age`` 为多少，它们至少每
+8 次扫描就会相遇一次。
+
 参考
 ====
 内核代码请见mm/ksm.c。
-涉及的函数(mm_slot  ksm_scan  stable_node  rmap_item)。
+涉及的结构体（ksm_mm_slot、ksm_scan、ksm_stable_node、ksm_rmap_item）。
-- 
2.39.5 (Apple Git-154)

