Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829930;
	b=bWQ7rdtb6dJni0VpFMTmMbMd9Gj8ppEg2KppYgBUNDQ+EMvgiku+pJ9/WdlP/eB+J4hE
	 La2uDiWZOu4TppVzFaknvoMBOUNl+8d5x+RqMj7H8LbGVWJ7cPNputNH/ML2MgtMe1+e7
	 4QzIKbpsx1yIrUP6zByNIXxjSdj2xqDSNu456pOu8Ya0pLQXmT4k3Yc0WuHpJzxiCkMEO
	 IFsB2LJSsEDgfH4m1KukYJzMTL8NpxdhtjWQZJpyQ8+SM0LkUi5glEcyzvXi58U2rH1qS
	 ySsaqJJM0TqzFdmazqPgjYBDyzZ9B1Me0u819vNfv4gMszhRIz8Fox2rvVZU0IONsJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829930;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TStalI1d9Umwp5DxZh+jI5fGNDVJ9FYcc1Ctz8MTbaw=;
	b=raDoQzI1xsOGOIjmRtUFWIBIRd8qlf9w4AFeApVjIivalB0a2hbHHEbbtZg3feseu/o6
	 ClSdrENBSeONBsvLLM7rKa8IcVU6jcMT/PC83YnhaMjNXqegQ2Ea0z60FZICjZ/crqVFN
	 Cte/swTmhWLGc2TYkkFhycYQnecAnnhlL459yCKfvdF5fO6hCj8W21B98O6vQlZhRE7u5
	 m86fLAdrIjO2yFFGXf0Iomm6JdiePeBIx+9CX+Qd+opMQCOw83oFB0WqUYSkOC+m6yioJ
	 QuOLAuBrjv+J7Vetz1sYrPRBk/M2Ut/T/hGXcfhoRFz9mSeBf4bR6wUCXfrhmhulZgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=rrp8bKhP;
	arc=none smtp.remote-ip=95.215.58.144
Received: from mta1.migadu.com (out-144.mta1.migadu.com [95.215.58.144])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 765A4606A33C
	for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 05:12:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 765A4606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=rrp8bKhP
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=NrEcwME+116JLbHgkDfzPF5wt2j17Tb3nvVIaPw9Ubw=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797829927; v=1; x=1798434727;
 b=rrp8bKhPmDdAkgGaxn9PDOQPBlmq7cG2i2DVGAsz3CburwAJZ5xY57ufgPXjoP6jCjYdark2
 USi3HE4QMBESBMFjKNbM8fN8YLapePbR/iL5PbW+L7q/QxQ9aVacwz747TI6P2jLZktiUsQLn0/
 ZJCWb+MmAkMCaldGScvJeD2jREYbx9WrLc4ShAueSZXxDFS67zWsVCH/BH89U5Y/tCPiH7pEuBJ
 CYWYwVFu8YdnYm2CtDuKe3Uk1QRrLdHs/t7L5g1FQBtwk/rU88j+398PAhxboofKPgsg56Cz/zt
 BVk9NswjIPEb3hM7nYcJV+Jy2jQVjoHdT0h0RMQmgb/5Q==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id eda0852ce569eb03;
	Mon, 21 Dec 2026 05:12:05 +0000
X-Mizu-Trace-ID: eda0852ce569eb03
X-Migadu-Flow: FLOW_OUT
Date: Mon, 21 Dec 2026 13:12:02 +0800
From: Weijie Yuan <wy@wyuan.org>
To: YikunWei <YikunWei@126.com>
Cc: alexs@kernel.org, si.yanteng@linux.dev, dzm91@hust.edu.cn,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v6 2/4] docs/zh_CN: Add deprecated translation
Message-ID: <ayi1IvO8Szh479OU@wyuan.org>
References: <20261212073757.4-1-YikunWei@126.com>
 <20261219053319.6-1-YikunWei@126.com>
 <20261219053319.6-3-YikunWei@126.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261219053319.6-3-YikunWei@126.com>

On Sat, Dec 19, 2026 at 01:33:17PM +0800, YikunWei wrote:
> From: Yikun Wei <YikunWei@126.com>
> 
> Translate Documentation/process/deprecated.rst into Chinese.
> 
> Update translations/zh_CN/process/index.rst to reference the new
> translation and drop the item from the TODOLIST.
> 
> Signed-off-by: Yikun Wei <YikunWei@126.com>

Although it has been a while since I last read this article word by
word, I still remember that it flowed smoothly and had no major
issues. So I will no longer nitpick now. Hope this translation could
help those folks dealing with stable tree, or hope we could get some
feedbacks from them, as I heard many discussions and grumbles during
the CLK conference last month.

Reviewed-by: Weijie Yuan <wy@wyuan.org>

> ---
>  .../translations/zh_CN/process/deprecated.rst | 355 ++++++++++++++++++
>  .../translations/zh_CN/process/index.rst      |   6 +-
>  2 files changed, 360 insertions(+), 1 deletion(-)
>  create mode 100644 Documentation/translations/zh_CN/process/deprecated.rst
