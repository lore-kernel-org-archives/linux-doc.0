Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.59.177.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781058;
	b=2UhvUArlEx5SAYAhwZkN8g1PeaesPOJdEY1uEjEk/ZcXqbB052KYQ9wSS7bhN4DuZU4Y
	 le2t+Zn852weHjjiiiHmKz0X5RpFRUX6tbj1pvM+kdHS3gK78EgLG+EZTmkUQhVjQLc9n
	 H05z338HI7giPB81g3KnAzY90yWlT2SejehjeIsposhXNEC6cjrAxgrBooy4tG5lX7FUi
	 19rX2lvpg6WQwTL0NT8c/hQS9ljg3eDxCan52nvXtvLevJarUB2Xbg2C0Ar1AyljhJGvX
	 oGbJwXwYqIa90GyEYFCeIoc5fxcfJypJmlEUyuOZiJtt7DrUIW5kpNU5aAH2Z3fA9zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781058;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=HWEkDhQ4QyxAHsUXjz9S4QyB6eZ4nRnfNeF48nR2l0M=;
	b=ET2hFy0Voo/JADfDBpyr+zh3xqA7FSO0uOCOYDvxY1X2rOvhXnn36GWiQ6pY/dDw6qwJ
	 VHnSYk5JJ3eQIByk+9Bm8zeGeretBBQdNHuB0VarTOCn4qUK4qwdr1PXJlF0mwgLKKP6a
	 nRa0QucGACLK+Tb022B0DI5OZhEVDG2i50VfGT8UyM8NNPeQ1uzpOQM4gdzN/nrD665Va
	 Yp88PAo9bbq7wR6baYx1gTQUGEuMxWv6ZS4lfhYfLJxHXVFiuhOeRQl5EkBgE1HMp5lt9
	 YbG84MadDT+XIWYh1AynghNzh7Mh7q8QLU3aydggu6HoMYGeAtu9oP7BBC9tQ11kNUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=okL+9OeC;
	arc=none smtp.remote-ip=52.59.177.22
Received: from smtpbgeu1.qq.com (smtpbgeu1.qq.com [52.59.177.22])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B697E606A33F
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 01:50:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B697E606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=okL+9OeC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1796780977;
	bh=HWEkDhQ4QyxAHsUXjz9S4QyB6eZ4nRnfNeF48nR2l0M=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=okL+9OeCPoeMTPAlzgDjEbdw7G7jlfO/sypRC6+hqEOdnv0/KfA0hTQ+wvkWy2RT7
	 NeDeb/EjG78U7AuhgHKwofuKmra/0pBWKKMTSplqgNt0o4/yTBsokCQi2crrMDF5yC
	 TBWUD43+zml2fjARSTJmubirx31u+a5mte2rIuxE=
X-QQ-mid: zesmtpsz1t1796780960t43178562
X-QQ-Originating-IP: kw2VlWoH8RPuUptc/qFPiMYB0k66dL10k9vFShJ2EvU=
Received: from PECI3347 ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 09 Dec 2026 09:49:14 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 17596036031563781263
EX-QQ-RecipientCnt: 8
From: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
To: Alex Shi <alexs@kernel.org>,
	Yanteng Si <si.yanteng@linux.dev>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Dongliang Mu <dzm91@hust.edu.cn>,
	Weijie Yuan <wy@wyuan.org>,
	linux-doc@vger.kernel.org,
	linux-mm@kvack.org,
	Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
Subject: [PATCH v2] zh_CN/mm: fix a typo in memory-model.rst
Date: Wed,  9 Dec 2026 09:49:12 +0800
Message-ID: <78B5A9319679B446+20261209014913.1253574-1-zhaozhengzhuo@uniontech.com>
X-Mailer: git-send-email 2.50.1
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz5b-2
X-QQ-XMAILINFO: MILDwNfFwYfBX/okIgyIr4TpgAQ7OYlSw/wdoUfBvMJIPNke4FXT5a6g
	TJM5MCIfE80wdzOkKXc1DPMMSFAabFcY5EiiIuR2pV1sSN7BPZ+pBNfi4zr0tCWybFnrgMT
	OEyLbeNvYmVojCaZ7Ml2WhWkkZY9cW7KRjP0izVYruZZKNHWEhm9U5UxxtdW6wUc/8BJKxc
	7XpudAVPvabbf7mTeJndNyPqNNn6jBRNooB1R04tP8gEew9Y+FXl7Zlk9hiywa069rY+IQR
	M3fzJYJj7zyfzTyJbXWX2JBxuTJEBqcvGaOtp2HFF2b14TYP/wPUORciNP6Qq6CVxUJ2OnM
	aLmRZ6X2HB7mi6j4NS7xKf2ry3wAfB6yhl+le4BxSnkt0jagkjeDkZutkYH/2uzaLL1nvmw
	alCu7cM8orhYxYTS37djMxvkK4AV/krObVmolxcxNRu6ahU7UAYl8Rvl3okCDPBEAfCJHJN
	j05ufaKiP47owYA9M3mbxlnAXO5C9qjzHy01so85+VGwRhQ7s4LL0nWJBgpg7hSPCqPTSLO
	O9vqi672wLjRHPlDf7O2nzfvenxQWhnoIsL7KSCYsIZ3EhGOWR09pdOwPC/MicaiK4LkawK
	u4nVum61u+GMeOpMz1cf4pycCohBVeQnsEPePAzRj0UYFIQ42Sm3Tvo2ZOWq6lIvYDnakj4
	ngZnB8BGUoIrsJpwiT/U0XgpuvjkFWaDcRoBH2isHv4JkH8b2WI4WkdTJA9QrlqhkwFopwd
	esDC4shw5GEwqncZSkXxfMrMDV7qYbRlqCUBSO/CIPts+UmggjxBb+ZFv6/4dBhrpDMkn6X
	ta3atq2zm8ne533JybmygF0xVFJBc1FkjDG9SVsJHbgfkxKwOnjvSCIFZRdGPfTC5UXw4ff
	23/djM0ZNQK+hmYablzhnZP0723OGbOOstXNDPVpB9TiiUjqZUkAoDpSENn1WCBiRdm2Xv5
	WFLXTByM5Wgy2Q7Xs7EJ68lkbqabuPJww5jSCX9vQSrTypoCpCFE+vdV4r/M5EC/nsz6F8g
	SllcG33MKIdA94GZkIS7b6mppNuJ4LxgCUNn7nudHvhtr22m2y
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-RECHKSPAM: 0

The config symbol is CONFIG_SPARSEMEM_EXTREME.  The translation is
missing "EM" from "SPARSEMEM", so it refers to a nonexistent symbol,
while the same paragraph already uses the correct spelling below.

Signed-off-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
---
Changes in v2:
- Use the full name in From:/Signed-off-by: (Zhao Zhengzhuo).
- Shorten the subject as suggested.

 Documentation/translations/zh_CN/mm/memory-model.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/translations/zh_CN/mm/memory-model.rst b/Documentation/translations/zh_CN/mm/memory-model.rst
index c0c5d8ecd880..2f3627bc3dca 100644
--- a/Documentation/translations/zh_CN/mm/memory-model.rst
+++ b/Documentation/translations/zh_CN/mm/memory-model.rst
@@ -75,7 +75,7 @@ SPARSEMEM模型将物理内存显示为一个部分的集合。一个区段用me
    NR\_MEM\_SECTIONS = 2 ^ {(MAX\_PHYSMEM\_BITS - SECTION\_SIZE\_BITS)}
 
 `mem_section` 对象被安排在一个叫做 `mem_sections` 的二维数组中。这个数组的
-大小和位置取决于 `CONFIG_SPARSEM_EXTREME` 和可能的最大段数:
+大小和位置取决于 `CONFIG_SPARSEMEM_EXTREME` 和可能的最大段数:
 
 * 当 `CONFIG_SPARSEMEM_EXTREME` 被禁用时， `mem_sections` 数组是静态的，有
   `NR_MEM_SECTIONS` 行。每一行持有一个 `mem_section` 对象。
-- 
2.50.1

