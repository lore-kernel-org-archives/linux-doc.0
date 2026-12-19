Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658432;
	b=RppxhFUWkHbUjYt8X7+zRpZJ3k4UNNpyVfCdKIE515O/dFnKAIdMqtzh5J3Far3GU/+c
	 SXr+4GG364YkQQV+O/aTbu18v/fGNwYPP7dwTHBG+b38lTBb4SnqgMjmvKbuxUnEf7mdE
	 st+8P8UDYstaIQNjftgerTUvT1FiqZGOwqGxnj9hClBzz5rLWcu5Di//Qw52yGFgIxqRQ
	 DMfnjHBURzAmmMKJVnLntyWqbQdf9nSAXeA0e6gxq942cjbRLHFQMqxu3IfjjXAMXcFCh
	 D44fph0AdNfslWWBTp+jHMAuGQMCtmEPZYXu/QAiatX9u7wj2/XFJSy68c0Wp/9T1tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658432;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=DCwvhd4zvaYE7LOskFtju0P/LOnl0PZ3Y3irDUBDz6c=;
	b=v19H8qn5f3WjSahuNo1iZXsRX1pkMXOjyVeOxc1JTWmoz3IUbylbG86ive5JhbJQKjmI
	 ZmmTBggrgVdmG3Y9ZO3v6n6RactZfrIgYRvGRFdnbLuT/BgNyh32Xo9P+M2F3L2fgsUmo
	 53KKeARcIxNnxEuFqBFFuDO7WsoNu54y7pLNuLFFs3u4lbyHrmUz5NHf0xZQxR4ru5Saj
	 l5NgpAVnavahAF48xs+xK3kc2s9iSPWxIf01KRkJvGQWBAfDa36zdHur/VGTllESKWJXA
	 yNJ+eI3BF4IU7zc+Bh3ErB4Fu3t+y54a8xUcwTJwGZtkgAAci/coVZlmPHP2ipViYBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=CIaJmZqk;
	arc=none smtp.remote-ip=117.135.210.6
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C4BD606A333
	for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 05:33:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C4BD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=CIaJmZqk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=DCwvhd4zvaYE7LOskFtju0P/LOnl0PZ3Y3irDUBDz6c=;
	b=CIaJmZqkdJtNGraQcT2qKDKdtCdk02idZgHS08B9toNmaNi/hGRacTr6V6KJPH
	RbColOCkQr1tPBfiWouKKUmn3qPQl90tgKDuo4mdwppJczvhxCeeW8TA3rbLiTDz
	M43wHk9uBFQim+8mk+BgLNEvkhrf1hltCJykK4fRDybsU=
Received: from peter-desktop.. (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3_w8gFyZrZcQkFg--.48784S2;
	Sat, 19 Dec 2026 13:33:20 +0800 (CST)
From: YikunWei <YikunWei@126.com>
To: alexs@kernel.org
Cc: si.yanteng@linux.dev,
	dzm91@hust.edu.cn,
	wy@wyuan.org,
	linux-doc@vger.kernel.org,
	Yikun Wei <YikunWei@126.com>
Subject: [PATCH v6 0/4] docs/zh_CN: Add four process translations
Date: Sat, 19 Dec 2026 13:33:15 +0800
Message-ID: <20261219053319.6-1-YikunWei@126.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212073757.4-1-YikunWei@126.com>
References: <20261212073757.4-1-YikunWei@126.com>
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
X-CM-TRANSID:_____wD3_w8gFyZrZcQkFg--.48784S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCF4UKFWrJF1DKr1fJw1fWFg_yoW5Zw4fpF
	W8KF93tan7A3W2k3s7GFWxJF1fAa1rJa98Jr1aqw1fJrn5Jw1IqrW3K3s0kas3Gr4xWas8
	Xr45KryUu3ZxAFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRrMa5UUUUU=
X-CM-SenderInfo: p1ln30xzhlqiyswou0bp/xtbBlAAyNGsmFyBn9AAA37

From: Yikun Wei <YikunWei@126.com>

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

This series adds Chinese translations for four documents under
Documentation/process/: the contribution maturity model, deprecated
interfaces, backporting, and ioctl pitfalls. Index entries are updated
accordingly.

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

