Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061110;
	b=Egcf6p0LivOQ0IXJ9xXPVbD8FMOnlkp2AINE2DEZNR2IGF7Bl8X5it5d22tS4N6K2yrX
	 Ik5NkaFQV2ylxdbJA2MecmfsFWMGOEgLsvr7coBqpyUxby7TtiNj0Gafu9tfeuv10AquK
	 0LKrTSmiEaslwFx2xLoAcCzxhBXwouzPz2DB6dajuwKP1torCfAr3FuouFY6KT45HBDii
	 /hIZrBKVkBfBDHpqYYFHHq5RRC/aoEeo1n+ms+Kx1GnHoVBUOQBrUx8CRNtBQNxu+Fkn+
	 KUpIYiHl47y+5f1WOGQYmen+X6O50y3QbkHK8AF0xSO/59nQ4Z2nuGit7unl6J2oFmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061110;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=K6ZNPOclj7bP1vjQ3B39sCZvJncDlWlGBusTunpO6GI=;
	b=1f3UC0TiXg/JZhxHaBTnyRIrfrL0bbPwm3H0VbYaEE3K+xrbhC2GBWtyBhw+6K9GjMyT
	 JtMiPJatrF5eSeCmLee2pXmgFB3fwgu10qjHgFdbftPf3Zt98rBLysNkTuZzPln7qSlt/
	 J6uJ84ZhNPSijPoGd85hjgMFq8QhSzHNCqh6tFTAUVoQe5QQYRwUSCFJ170+0nryc8z0w
	 vo2LVVlCSoIYaaOlT5cUWjBubCS1P+6GKM6kJF7xMVudOgq+8Baeo9j2LxIkl+d19RSqd
	 H8beM0W6IEIsXLDz3C/Zx7mzC1hmggVgvJvuzN0GqDzvHYTDdFslOKxug+27T0oULtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=JIZTf8GX;
	arc=none smtp.remote-ip=117.135.210.8
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B74606A31A
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 07:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3B74606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=JIZTf8GX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=K6ZNPOclj7bP1vjQ3B39sCZvJncDlWlGBusTunpO6GI=;
	b=JIZTf8GXygWaPcsSitpyY1ezVrSGiGOxMdnZ+42pCG7cPhvPmkPmgVugcmAm0r
	aCkAB+uceIKkHoYGaJE7mx2RBuJkLX5pLEOGe/FzWDBvt3qapApqhJdWOP+TYqWo
	wYQ41vrdLErY2L5dCc3hjvbuQDRbBqnb0wIYR/lfPpmGY=
Received: from peter-desktop.. (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCkvCgD3__nV+RxrIo65FA--.8179S2;
	Sat, 12 Dec 2026 15:37:58 +0800 (CST)
From: YikunWei <YikunWei@126.com>
To: alexs@kernel.org
Cc: si.yanteng@linux.dev,
	dzm91@hust.edu.cn,
	wy@wyuan.org,
	linux-doc@vger.kernel.org,
	Yikun Wei <YikunWei@126.com>
Subject: [PATCH v5 0/4] docs/zh_CN: Add four process translations
Date: Sat, 12 Dec 2026 15:37:53 +0800
Message-ID: <20261212073757.4-1-YikunWei@126.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130103148.3774-1-YikunWei@126.com>
References: <20261130103148.3774-1-YikunWei@126.com>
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
X-CM-TRANSID:QCkvCgD3__nV+RxrIo65FA--.8179S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAF4kCFW5Xw1kuryxZFWDJwb_yoW5XFWxpF
	W8KFn3X3Z2yF13K397GayxJF1fZa1rJa98tr1aq34fJrn5Jw1IqrW3K3s0k3s3GrWIq3Z8
	Xr4rKry5u3WayFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zi4xRDUUUUU=
X-CM-SenderInfo: p1ln30xzhlqiyswou0bp/xtbBlRaVl2sc+daDEwAA3J

From: Yikun Wei <YikunWei@126.com>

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
 .../translations/zh_CN/process/index.rst      |   8 +-
 5 files changed, 1076 insertions(+), 4 deletions(-)
 create mode 100644 Documentation/translations/zh_CN/process/backporting.rst
 create mode 100644 Documentation/translations/zh_CN/process/botching-up-ioctls.rst
 create mode 100644 Documentation/translations/zh_CN/process/contribution-maturity-model.rst
 create mode 100644 Documentation/translations/zh_CN/process/deprecated.rst

-- 
2.43.0

