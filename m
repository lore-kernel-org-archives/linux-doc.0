Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798198499;
	b=F8U7WHIkRkeOHHUyJZ3q6jyJ2UO6cm4qaqO0dNDsiB2YpJ//ObOatVKDk5KCFFtByaIK
	 HnhnF5GjlZVyjSBETyxe6dypuEMNZs6ELpGmqcd5LbyaIUv05ji1R2bM33QPECJF6UCym
	 BL7lUn6Vp3kFAooJ3FTgTYlFLic3hlFY7sDj6/YjXGbQUuGBjJUDArgRoLifc79zbB4t7
	 nByLlw8z02gDhOThhTRJ5oW0n797ubCO/DCJxpVynzWtRIlKLBC/+OhLwfi0n1I41slyJ
	 J2iJaXObIta0Bp3lDX8KmTeetwJB6fA8vrsAl4AIfwn5Ngik9EiCoGkpQqbn+y6DxAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798198499;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=KCXg9cg64JxSZ75iNsABAK3kM3wksE7JbD9VawiZOa8=;
	b=Fjlh35k6sL4LERRne4XDGBqoWnhJ1duz6SWzYFTIX5ghUkChiaYmsrLNDZgNTt1ZH9ix
	 ZOjwhF3pURizCdUjPfkDSoZpYt0XWn2v1U2KvD/w9/Tg6gp/qs2ReSfL3GOF0mPPhs6Jz
	 DZixI+jO/Vt+5ShUKrA2bCQyU2MlC4Gf8xnY+UuRu6b5eV6qUbRIL91DddGvMKPDeeb5k
	 U1Sc2HXgfm/zdaItoogu+piXhj8F88PkIwThBdP5EaLjq7RgoDOWCGZZNmN9eILTQZ14T
	 SLH/jAMNbdTD7Az0e5sPvbUIsw4tjGdiDBPOduC0Vp45ETLMIS6HJsoYy+iwwH9h/WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=UKfwin4n;
	arc=none smtp.remote-ip=117.135.210.6
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC1F7606A320
	for <linux-doc@vger.kernel.org>; Fri, 25 Dec 2026 11:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC1F7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=UKfwin4n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=KCXg9cg64JxSZ75iNsABAK3kM3wksE7JbD9VawiZOa8=;
	b=UKfwin4nLAm5bWgetOQ1PlzEpNq1s/UBuCBALBaKNbrFoz32geoIHHC7dqMCNI
	I/tyG5JxsUr9GsggLc2bRQAgUat2zGzjEB/ME7A5dzgREWHF0+jebiX1gkmNjfuo
	pGjbWg6CFKGYE0g4g7IRh00jz3omfOQnJQ3CXjCfgBt0w=
Received: from peter-desktop.. (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3F_XCVC5rNdfqGg--.27584S2;
	Fri, 25 Dec 2026 19:34:27 +0800 (CST)
From: YikunWei <YikunWei@126.com>
To: alexs@kernel.org
Cc: si.yanteng@linux.dev,
	dzm91@hust.edu.cn,
	wy@wyuan.org,
	linux-doc@vger.kernel.org,
	Yikun Wei <YikunWei@126.com>
Subject: [PATCH v7 0/4] docs/zh_CN: Add four process translations
Date: Fri, 25 Dec 2026 19:34:22 +0800
Message-ID: <20261225113426.6-1-YikunWei@126.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219053319.6-1-YikunWei@126.com>
References: <20261219053319.6-1-YikunWei@126.com>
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
X-CM-TRANSID:_____wD3F_XCVC5rNdfqGg--.27584S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWFyUuw13uFWkGFyDAF4rGrg_yoWrGF4fpF
	WrKF93ta1kAr12ka97GayxJF1fAa1rJFW5Jr1aqw1fJrn5Jw1IqrW3K3s0k3s3Gr4xW3Z0
	qF45tryUu3W3AFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0ziF_MfUUUUU=
X-CM-SenderInfo: p1ln30xzhlqiyswou0bp/xtbBqQOrrWsuVMNL+QAA3M

From: Yikun Wei <YikunWei@126.com>

This series adds Chinese translations for four documents under
Documentation/process/: the contribution maturity model, deprecated
interfaces, backporting, and ioctl pitfalls. Index entries are updated
accordingly.

Changes in v7:
- In contribution-maturity-model.rst, render "conclusions" as "结论"
  rather than "共识" (Weijie Yuan).
- In deprecated.rst, point the struct_size() note to the Chinese subsection
  "零长度数组与单元素数组" instead of the English anchor
  "#zero-length-and-one-element-arrays" (Dongliang Mu).
- Add "Update the translation through commit <hash>" to the commit messages
  of 2/4, 3/4 and 4/4, following the translation how-to (Weijie Yuan,
  Dongliang Mu).
- Put the series description above the changelog in the cover letter.

Changes in v6:
- Rebase the series onto Alex Shi's docs-next (28ea7058275e), which reworked
  Documentation/translations/zh_CN/process/index.rst. The index entries are
  re-added to the rewritten toctrees, following the order of the English
  Documentation/process/index.rst:
    - backporting and botching-up-ioctls under "Tools and technical guides
      for kernel developers"
    - contribution-maturity-model under "Policy guides and developer
      statements"
    - deprecated under "Other material"

Changes in v5:
- Drop the ":翻译:" field, including the translator name and email, from
  all four documents. Commit logs already credit contributors, and the
  translation header template no longer asks for that field; see commit
  644fa4ac41156cd9724363974bd96f8040dbdd67 ("docs/zh_CN: remove
  Translator field in header template").
- Keep the v4 fixes: remove unused custom ".. _cn_*:" labels and align
  document-title overlines with their underlines.

Changes in v4:
- Remove the unused custom ".. _cn_*:" anchor labels, as suggested by
  Alex Shi.
- Fix the document titles whose overline and underline had mismatched
  lengths (69/34, 35/22, 33/22), and recheck all headings in the series.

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

Yikun Wei (4):
  docs/zh_CN: Add contribution maturity model translation
  docs/zh_CN: Add deprecated translation
  docs/zh_CN: Add backporting translation
  docs/zh_CN: Add botching-up-ioctls translation

 .../zh_CN/process/backporting.rst             | 458 ++++++++++++++++++
 .../zh_CN/process/botching-up-ioctls.rst      | 180 +++++++
 .../process/contribution-maturity-model.rst   |  79 +++
 .../translations/zh_CN/process/deprecated.rst | 355 ++++++++++++++
 .../translations/zh_CN/process/index.rst      |  12 +-
 5 files changed, 1080 insertions(+), 4 deletions(-)
 create mode 100644 Documentation/translations/zh_CN/process/backporting.rst
 create mode 100644 Documentation/translations/zh_CN/process/botching-up-ioctls.rst
 create mode 100644 Documentation/translations/zh_CN/process/contribution-maturity-model.rst
 create mode 100644 Documentation/translations/zh_CN/process/deprecated.rst

-- 
2.43.0

