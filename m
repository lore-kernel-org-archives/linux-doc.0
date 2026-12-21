Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831368;
	b=YAQm/tiuhsCSOmSDU4+S1pPYUHgO5UKaiOfNg70TtjLY3CfzGzjX5dHQN5Fz31YFb+xE
	 4TKkhpMcs1Y7XUjjtuEGV8LqLaFfrPJD8Zfy2P18kD59OE38n5+Z5DkYm4hqdzmJdve7P
	 VMIgCWFEX19ZkcyTEwdgeVvud5EFdwAASPn1RpDo469foqGelgtlEHdkiU1p3Zi+tms+F
	 x2dFEEHjOZFiag6hnZVTMGAG2lgm8jDRcz/OwJAZe5CKb/8p7Kvnyv1h+x9mOULC/9xim
	 AWsD2JQHEVEoVswOezxpkGiYGL69WGaeDe69UcTmxcHzI8ECaUhKl0Ap6DIX/nHPz2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831368;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=huUiN5QrtLgs0CwjUCvPr9z7GdmgVz49N1zi2vDjr5I=;
	b=c+r5DnsqwFgBjtMKWCS7KZ701r8mj4xl7juCjdYKKNO1CKPAyVvpfg+UxEfJfomor0aW
	 KjwMNGwIZGDmks6kxvxEhcBLdGa13h91bjzUe6S3Bqh4GQeF+LJtWSUfaSUhctWplqLFZ
	 yt8YY2i/EyFi0p1JhHjQj4x2glUkzwlRN6SCzYTCAopsV+Y1ogr+0enteHGVYpJMFV/kc
	 pw/CADrCwD3m51pefK40A6DCPVLTxpt6AgKdGBzp+V9rRqjWJyePyGTI7qccCisF2oWpm
	 Z/RdPkCvuT27SlAbLkToQ3jkP4OUQRfd3xwEG0GYWKO7uRV9OmKTlWCWIxEBQAD3dBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=BLcKvLr0;
	arc=none smtp.remote-ip=91.218.175.140
Received: from mta0.migadu.com (out-140.mta0.migadu.com [91.218.175.140])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D92CD606A31A
	for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 05:36:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D92CD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=BLcKvLr0
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=sybIb5nnlmZ0IToxSgo8kOL4v+gei/Nh4Bg6QELLShw=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797831364; v=1; x=1798436164;
 b=BLcKvLr0M2q8JNqVYdh5FJcEz45FwrMIPXK/buPC5rILPON+9U9N10E/CaN4AMUkLzvTjeKV
 2m5FKMHyrcbkhk251txx9Pw3jKbnIN/TrwAvGfEMjWP3B/F7VUg1dM1ui1KjGoI0ts4rI0MCHN+
 3r2UnLS+d0uaCcdwyu2bUxfVo92wP+Wzss6rPo7kgawBAfjWiy5C9+5J5t8QVw1UHgXzdmHgfCu
 DX/czcR63qI7jClt39/4zHrQthXuAYASoAvruUuXjD3VUD6AJ/iw1jgjttR5mp4C+WNYzUXeHeP
 +wfAZqHQoZQIUHkTBaccN0p54Q9E+kyFoFp3JfcZj6mZw==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9d33b69b71705ff5;
	Mon, 21 Dec 2026 05:36:04 +0000
X-Mizu-Trace-ID: 9d33b69b71705ff5
X-Migadu-Flow: FLOW_OUT
Date: Mon, 21 Dec 2026 13:36:00 +0800
From: Weijie Yuan <wy@wyuan.org>
To: YikunWei <YikunWei@126.com>
Cc: alexs@kernel.org, si.yanteng@linux.dev, dzm91@hust.edu.cn,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v6 0/4] docs/zh_CN: Add four process translations
Message-ID: <ayi6wOjUxbyNKByl@wyuan.org>
References: <20261212073757.4-1-YikunWei@126.com>
 <20261219053319.6-1-YikunWei@126.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261219053319.6-1-YikunWei@126.com>

On Sat, Dec 19, 2026 at 01:33:15PM +0800, YikunWei wrote:
> From: Yikun Wei <YikunWei@126.com>
> 
> Changes in v6:
> - Rebase the series onto Alex Shi's docs-next (28ea7058275e), which reworked
>   Documentation/translations/zh_CN/process/index.rst. The index entries are
>   re-added to the rewritten toctrees, following the order of the English
>   Documentation/process/index.rst:
>     - backporting and botching-up-ioctls under "Tools and technical guides
>       for kernel developers"
>     - contribution-maturity-model under "Policy guides and developer
>       statements"
>     - deprecated under "Other material"

Hmph, please wait.

You didn't add "Update the translation through commit abcdefgh1234" in
almost all your changelogs, only 1/4. Any particular reason?

https://docs.kernel.org/translations/zh_CN/how-to.html#id13

Please read our how-to carefully, or at least ask your agent to read
carefully :).

> Changes in v5:
> - Drop the ":翻译:" field, including the translator name and email, from
>   all four documents. Commit logs already credit contributors, and the
>   translation header template no longer asks for that field; see commit
>   644fa4ac41156cd9724363974bd96f8040dbdd67 ("docs/zh_CN: remove
>   Translator field in header template").
> - Keep the v4 fixes: remove unused custom ".. _cn_*:" labels and align
>   document-title overlines with their underlines.
> 
> Changes in v4:
> - Remove the unused custom ".. _cn_*:" anchor labels, as suggested by
>   Alex Shi.
> - Fix the document titles whose overline and underline had mismatched
>   lengths (69/34, 35/22, 33/22), and recheck all headings in the series.
> 
> Changes in v3:
> - Fix all "Title underline too short" warnings reported by Sphinx in
>   backporting.rst and deprecated.rst by matching the underline length to
>   the title's display width.
> - In backporting.rst, use the more common translation "向后移植" for
>   "backporting", render "changelog" as "变更日志", and replace the unclear
>   "偶然补丁" with "非必要补丁" for "incidental patches".
> - Align the overlong document-title underlines in all four files.
> 
> Changes in v2:
> - Reformat contribution-maturity-model.rst to align line lengths with the
>   English source and restore the link to the 2021 Maintainers' Summit
>   discussion, as pointed out by Dongliang Mu.
> - Send all four translations as a single patchset instead of separate
>   patches, since they share dependent changes to the process index.rst.
> 
> This series adds Chinese translations for four documents under
> Documentation/process/: the contribution maturity model, deprecated
> interfaces, backporting, and ioctl pitfalls. Index entries are updated
> accordingly.

Next time, put the body of your series above "Changes in vx".

And final side note, your replies have wrong "In-Reply-To" message-ID,
please fix your MUA.

Thanks.

> Yikun Wei (4):
>   docs/zh_CN: Add contribution maturity model translation
>   docs/zh_CN: Add deprecated translation
>   docs/zh_CN: Add backporting translation
>   docs/zh_CN: Add botching-up-ioctls translation
> 
>  .../zh_CN/process/backporting.rst             | 458 ++++++++++++++++++
>  .../zh_CN/process/botching-up-ioctls.rst      | 180 +++++++
>  .../process/contribution-maturity-model.rst   |  79 +++
>  .../translations/zh_CN/process/deprecated.rst | 355 ++++++++++++++
>  .../translations/zh_CN/process/index.rst      |  12 +-
>  5 files changed, 1080 insertions(+), 4 deletions(-)
>  create mode 100644 Documentation/translations/zh_CN/process/backporting.rst
>  create mode 100644 Documentation/translations/zh_CN/process/botching-up-ioctls.rst
>  create mode 100644 Documentation/translations/zh_CN/process/contribution-maturity-model.rst
>  create mode 100644 Documentation/translations/zh_CN/process/deprecated.rst
