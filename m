Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200758;
	b=z7hs8PFYRNPoZtkcdqvgdRApRXwRiTtyCJuKgBLhiVq10XVAY67BnKiCmQZKneZbE+3p
	 WVm8buGDlfOFetnwj/wVBqV+QoIG7Vc8I/klYJfEnD0luw0sbvzk8ProN81gU8iAqYkNm
	 xiTRqoX3LQgRGBdO9y1I++LbfVdwjlNNhfXa4WIN7N3cJ8Xohn3RwBIbRtjVEQvYSCYK3
	 ztdC+hAfah5xd/ZGtOvzp/QyCknjbc3Inb2x6bE9sei1MrCWzJWaM1mv6NsomGOj+vGr8
	 D5UuY9l6yT741T4CucDUvbB5Kn+fyVQ0tAxli5ZTJ3Od9HFyxXhlqR7WvY9UtFavUkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200758;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=cW+oURLm+e5Bv5Ra8pyMfTk6Z8b4G8T0G5lbVwpbBKM=;
	b=q94EB+nqXnHyV2qA1JaH0eGTZ3FcbQ63bs2n/29NrsF/kBjYGo9xAHS88d/GZN8meyAj
	 SJDrUee7C3S2itZNAq/EQx9eu8fasUe1Eg3NQ3lM0fyujXEh6xxNqmeM04ZkjBZiiwglE
	 zl8Z3HhT+xPPjxIqsGvIN4nSXX0kry5EDbxamp7GYpj8N3fxmcS6+/Ulvejwkx9WHpy9o
	 BycfO5gm7Wv7qcl87r2GeBJ2KL39oHDYQPX+jNkzdsXiwdSxfROWh++QsodhbPbz8Hdqj
	 yhoruWPhY0DtvFivCaL7ufvDyqixz60iTEi3oIRbKxU4wZ92PH1TAiqA/guvRXQeOdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=KQmvOwNP;
	arc=none smtp.remote-ip=95.215.58.209
Received: from mta1.migadu.com (out-209.mta1.migadu.com [95.215.58.209])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2516C606A322
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 08:39:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2516C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=KQmvOwNP
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=A8niubG6kQgxEQcb5MOGxLnXABPWDQoSCCUwNaTWlDU=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796200756; v=1; x=1796805556;
 b=KQmvOwNPdLHwD86ZCOL+t9FqB8tM361MDpa309Vmxn3P3ours7N1P3Hp8CAf3UCPwrr2QcO/
 yf8r5mOjReo9ROTXQyNtNCFkCJa6KCj3YbNEYbz0q6ry77FIqYZepwUZAV7mtrQp7YaSD9WuP8z
 P+9M4bGG2uNN1675d94hcmKaMZNfQcdokcKSXobJWPKY1+53a3TOO5zx2AgVLuIPrivQVbEiknr
 HkfKgZRx286V9YmLTtQHofVIgAfO2UqK1nzvGNP64LU/A9/ICVGKpbwWppMZyAIsmBDiilIZEEK
 zJmDCb4R4B+OR71oxEey+gT8S8hhW7WSptPLGY0giNRxA==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 68a491eedd9ae06f;
	Wed, 02 Dec 2026 08:39:15 +0000
X-Mizu-Trace-ID: 68a491eedd9ae06f
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 16:39:11 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Chen-Yu Yeh <chenyou910331@gmail.com>
Cc: alexs@kernel.org, corbet@lwn.net, dzm91@hust.edu.cn,
	si.yanteng@linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 09/25] docs/zh_TW: process: sync code-of-conduct.rst
 with the English original
Message-ID: <aw_ZL6VVmuHZqSqj@wyuan.org>
References: <20261123110217.170025-1-chenyou910331@gmail.com>
 <20261123110217.170025-10-chenyou910331@gmail.com>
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
In-Reply-To: <20261123110217.170025-10-chenyou910331@gmail.com>

On Mon, Nov 23, 2026 at 07:02:00PM +0800, Chen-Yu Yeh wrote:
> The translation carried no "update to commit" marker.  A
> section-by-section comparison against the current English text shows
> that every section is present, including the conduct@kernel.org contact
> from commit f3f76d640141 ("Code of Conduct: Change the contact email
> address") and the Interpretation section from commit f7e585843217 ("Code
> of Conduct: Provide links between the two documents"), but the text was
> still a mechanical conversion of zh_CN:
> 
> - fix leftover mainland terms (內核, 社區, 項目, 代碼, 信息, 文檔, 通過,
>   在線/離線, 帳戶) and use 為 instead of 爲
> - retranslate items whose meaning had drifted: "commits" (承諾),
>   "ethnicity" (rendered as 種族 like "race"), "socio-economic status"
>   (split into two items), "empathy", "unwelcome sexual attention or
>   advances", "physical address", "official" project e-mail address and
>   social media account, and "online or offline event"
> - restore "appropriate to the circumstances" in the Enforcement section
> - restructure the Responsibilities sentence so that "inappropriate,
>   threatening, offensive, or harmful" qualifies the behaviors for which
>   a contributor may be banned
> 
> update to commit f3f76d640141 ("Code of Conduct: Change the contact
> email address")
> 
> Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>

Looks good.

Reviewed-by: Weijie Yuan <wy@wyuan.org>

Thanks.

> ---
>  .../zh_TW/process/code-of-conduct.rst         | 54 +++++++++----------
>  1 file changed, 27 insertions(+), 27 deletions(-)
