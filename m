Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796034744;
	b=ypTfnZynsseEzorVSz66HHHbQalUJD09Q6Kobub2nsz73iCH0Uziwy63vv1zOBRyQzQr
	 GmNaW6iYkNTxiYuKEqJndsqx2n/S0vRSydIjZR+tWhvJOE5L0WhgZy+o01uy1U8v76EUZ
	 CWIQ4vuGJ1quUQZjmCeNoTvDizLoQOXkebY3f9mzRUp//qDVQNOBVzk8vk9LLkfSDbKFu
	 SpdYJ3mkAy3Q/rh2aZ+oWf+dCmBRNcjIifeX/vmjEjGoX0u0UF5x2Pct93qED1pm22tTr
	 LvQXNrPYD5uJNQXD7tNZt2xr95F6857P7OrpoOyVgl64GZlw9H1S4Jt4GyQvK54ofMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034744;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=jIRixalhCnigcfZ4aD+NRE3bkpliqILMig/FYzbYt4c=;
	b=VfPrdU8WKFdRWH5lzhaseKcnCl3T3sQQbS4NtO8R25zbJv+edkxpW4XpXBwn/xmxwSlz
	 D02PjblhhrzVCQkWYsLECokA2UZw/7496N/DRV5shSkrJIc9YIbU4rtdfj3COLgwcwODm
	 uO9WuQWmVELCgWTzMdohzPHoDYt6S6K4RDUe5j2EI/koV3z8BiiMV9c4wCJKUG/5RlSlL
	 ySMrHmJzsdw7VwBrc1eOFsb8h+H+GFKrrPZuGFuS/sTBoOxK04uVtlZ9c4lrmd1oKAcr5
	 LFOI6/E2y+FiZuw88ckSW8d2hEKcr9l2GhVAysDw6FNFgb8byECpDG54GGMndiqmLng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=XoFUfSIx;
	arc=none smtp.remote-ip=220.197.31.7
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 019D9606A320
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 10:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 019D9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=XoFUfSIx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=jIRixalhCnigcfZ4aD+NRE3bkpliqILMig/FYzbYt4c=;
	b=XoFUfSIxU6TDnpKh2LmI7dDnbI8euLIBuOgqUphQCyrjsZANq2hPv9K4gjVwVz
	J1hEO5fffmmr5IiJI1Ud1vg5y5xuT+g7EFDP4AZQl2VzDlUxG/6RpL06lEUHzPUP
	FnViuKsAAxDakvoGCBTGp/fSmpHz8SHnkU69sIQmYnh24=
Received: from peter-desktop.. (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDX32yVUA1rfwe_Ew--.29068S2;
	Mon, 30 Nov 2026 18:31:49 +0800 (CST)
From: YikunWei <YikunWei@126.com>
To: alexs@kernel.org
Cc: si.yanteng@linux.dev,
	dzm91@hust.edu.cn,
	wy@wyuan.org,
	linux-doc@vger.kernel.org,
	Yikun Wei <YikunWei@126.com>
Subject: [PATCH v3 0/4] docs/zh_CN: Add four process translations
Date: Mon, 30 Nov 2026 18:31:44 +0800
Message-ID: <20261130103148.3774-1-YikunWei@126.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wDX32yVUA1rfwe_Ew--.29068S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kw4xuFWrCw4xXFW8Wry8Zrb_yoW8Zw47pF
	W8KF93Jan7CF13K3yxKa1xJr1fAa18Ja98tr1aqw1fJrs5Ja4xtrW3Kr9Yk34fGr1xua45
	Xr4FkrWUWr17AFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UJuciUUUUU=
X-CM-SenderInfo: p1ln30xzhlqiyswou0bp/xtbBqBVXWWsNUJUuhAAA36

From: Yikun Wei <YikunWei@126.com>

Changes in v3:
- Fix all "Title underline too short" warnings reported by Sphinx in
  backporting.rst and deprecated.rst by matching the underline length to
  the title's display width.
- In backporting.rst, use the more common translation "向后移植" for
  "backporting", render "changelog" as "变更日志", and replace the unclear
  "偶然补丁" with "非必要补丁" for "incidental patches".
- Align the overlong document-title underlines in all four files.

Changes in v2:
- Reformat contribution-maturity-model.rst to align line lengths with the
  English source and restore the link to the 2021 Maintainers' Summit
  discussion, as pointed out by Dongliang Mu.
- Send all four translations as a single patchset instead of separate
  patches, since they share dependent changes to the process index.rst.

This series adds Chinese translations for four documents under
Documentation/process/: the contribution maturity model, deprecated
interfaces, backporting, and ioctl pitfalls. Index entries are updated
accordingly.

Yikun Wei (4):
  docs/zh_CN: Add contribution maturity model translation
  docs/zh_CN: Add deprecated translation
  docs/zh_CN: Add backporting translation
  docs/zh_CN: Add botching-up-ioctls translation

 .../zh_CN/process/backporting.rst             | 464 ++++++++++++++++++
 .../zh_CN/process/botching-up-ioctls.rst      | 186 +++++++
 .../process/contribution-maturity-model.rst   |  83 ++++
 .../translations/zh_CN/process/deprecated.rst | 361 ++++++++++++++
 .../translations/zh_CN/process/index.rst      |   8 +-
 5 files changed, 1098 insertions(+), 4 deletions(-)
 create mode 100644 Documentation/translations/zh_CN/process/backporting.rst
 create mode 100644 Documentation/translations/zh_CN/process/botching-up-ioctls.rst
 create mode 100644 Documentation/translations/zh_CN/process/contribution-maturity-model.rst
 create mode 100644 Documentation/translations/zh_CN/process/deprecated.rst

-- 
2.43.0

