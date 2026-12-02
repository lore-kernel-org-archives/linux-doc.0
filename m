Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205477;
	b=Z0XvSw3YJP4SM9hmcgVo/Z+oeF1RPmBLEDAF3JuHfnIFKuf9HuXFDJ61RkzSZR2Foh0/
	 hCzYQK+BwqXTGwlnsT9GmaxIY/LlQueqLaUItHu+874oWn6bv0OE6MwmZMUKMIcVnmxpM
	 CQxNf0a3ZYGvlnZGVh/tn+u9eDKPtpkufosYoa4vC60BhKj1WkyyxK5VARctXNEISASP6
	 bDLIt0XFT5dhrgnzJIlHpkqGNSGqvjRQFpUo4De2/X4MQn1gbINQyL7OvSkjJfYC1ELRq
	 DODfHbZtv3Z4Xan8pj1TZf396pYKZHyXOHtw4pG75HPb0mtlC+qa0hLhiNPsosXQodw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205477;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=9j9FUn5VOsarjTTiB/95kG/WdJ1F4akPFNCYqNetVx8=;
	b=gNkN1XcW/KmHuIYCC/7r2vmWVTJVD1xgSkxNZ4EWHP/vp6nICdsWYoOpkWCjbM5nk25I
	 Xt9Np1WrSrLN1ryGIcm2vx8eIW1py754gV8nFSSFRDAqYlcHb5Atn3LGueHuxwvM+wlbj
	 jui4bHMz5Kf5tVXDqlhSnvX6nZy+2PHk6m4iaR0kPXkLLpNV5Qni+PagDjFYA7M7Tr36b
	 clVrUozOS1xXcBJZhaGkoRx8juaR/83QJyhlufYMPfIKfpdBvGzs/7o/iSuuaedyfH/9O
	 hqQh1rvRL2AXnGcs5OLfZH5PitsSisGzzpm/EZ3unzOYYbs2XFIQGZbU0RBMUnPP3WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=rQE+AjlC;
	arc=none smtp.remote-ip=91.218.175.25
Received: from mta0.migadu.com (out-25.mta0.migadu.com [91.218.175.25])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B67606A325
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 09:57:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11B67606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=rQE+AjlC
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=cP3FmUOYO6SXOwfq+GzOvMbnNUfgG4tTjBpBNeba9A0=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796205474; v=1; x=1796810274;
 b=rQE+AjlCwJpwiMZAhFab9tnjB4d8XvCyTbMliKHDFXzRJQauyw59qseYf7pxQ6cvr5cREgwe
 AT06J7rDP7zJs8l76bSStZiO1ZhO09/L5G178VIy3ltPd9SEdlLGNQtg4RAuDYN/myR6Qe43Qlx
 ahJHho8zwtIVblz2fnYUSM0mJa1aZTE+pGJ5X/WoeQOZJY7ruGNO6T/E13VkSTML78En+GEnZVJ
 eGvAUVAGSsxzL6jti4NY5l8FF/bHMgK1sKUZlDMVfhYTmxCGWy48lfP5pzx8DCYk1RNTIOxLoAn
 Fb3Gb/Ts3YEPuspkBdkJ8BREKqzeIkjEpuhfvGk8YFZBw==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 16237dc09f6512e1;
	Wed, 02 Dec 2026 09:57:53 +0000
X-Mizu-Trace-ID: 16237dc09f6512e1
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 17:57:44 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Chen-Yu Yeh <chenyou910331@gmail.com>
Cc: alexs@kernel.org, corbet@lwn.net, dzm91@hust.edu.cn,
	si.yanteng@linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 21/25] docs/zh_TW: process: sync howto.rst with the
 English original
Message-ID: <aw_rmI6pg6V5-BY0@wyuan.org>
References: <20261123110217.170025-1-chenyou910331@gmail.com>
 <20261123110217.170025-22-chenyou910331@gmail.com>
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
In-Reply-To: <20261123110217.170025-22-chenyou910331@gmail.com>

On Mon, Nov 23, 2026 at 07:02:12PM +0800, Chen-Yu Yeh wrote:
> The translation is marked "update to
> commit 413e775efaec ("Documentation: fix links to mailing list
> services")", but that commit only changed the mailing list links.  A
> comparison against the current English text shows the rest of the file
> never picked up a number of earlier changes:
> 
> - CC linux-api@vger.kernel.org on user-space interface changes
> - submitting-patches.rst is now a single document, not two
> - the merge window takes patches from linux-next instead of -mm, and
>   after -rc1 the focus is on fixing regressions
> - move the stable trees section back after the mainline tree, make the
>   development process sections subsections as in the original, and add
>   the version numbering and release cadence sentences
> - replace the obsolete bugzilla and reporting-bugs.rst text in "Bug
>   Reporting" and "Managing bug reports" with the current
>   reporting-issues.rst and MAINTAINERS guidance
> - add the missing "I've been working on this for 6 months..." item
> - use the LWN link in the acknowledgements and drop the section title
>   that the original does not have
> 
> Also retranslate sentences whose meaning had drifted: patches reviewed
> "on their technical merits and those alone", the "a bit cheesy"
> etiquette link, and patchwork rendered as "the tool patch".  Fix the
> SPDX hyperlink, the "2)" list item and the closing quote of the Al Viro
> quotation, and localize terminology (設備→裝置, 體系結構→架構,
> 擴展→擴充, 反饋→回饋, 源碼→原始碼, 計劃→計畫, 補丁→修補程式 in the
> changed text, ...).
> 
> update to commit fdd100ee60a0 ("docs: process: use gender-neutral
> pronouns")
> 
> Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>

Looks good in general.

Reviewed-by: Weijie Yuan <wy@wyuan.org>

> ---
>  .../translations/zh_TW/process/howto.rst      | 186 +++++++++---------
>  1 file changed, 97 insertions(+), 89 deletions(-)
