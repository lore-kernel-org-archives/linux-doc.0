Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523146;
	b=ONC+QvakR633ge3d/0cXTP/FvgVYk3eckjsQyxbLw1GtevLEQa4y0ZpeGbkedXEoMDTR
	 9gNDVGCV2kGvY8WBnB99W1mvcrb05fOwzkys8nzosSnpFr7Y93hL3s5WD8TDiYDIKSomQ
	 ZAp99fhUwke3cDkDenWHCPvpVvsZKSJEfTW6YFJySdWtvxietmVQl4ith3XQiqjSxuvY2
	 24f+Nm/e9LXd40OU1oJ2OaYKc4PureKtI/DWpI74OXV7tFxP5K4QJg4/Uh69vV+YT50gU
	 iF29+w0iYO87EWD42fuaGGBgdzB2Ap3a+Hda3mEwirCzSC0lWXpa3KqgJJzIqLOPqyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523146;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=xsgEL2O3rVj/cV2UDPZnrAhqmX8YlDX5CBRdrWU0tic=;
	b=mvr1vtfaWkplhlOtdi696h8Lr0NHDWe8Jb2uKbbGMsb9epZ3NuterFUZgy2qw3F0sUfh
	 ur7PS/dmGLYDrBJ5aWeujcBffdrrlNwh3r63mcbcpMrTpjmzw50gZcNTASTKZPUnDmGFe
	 w53EkRmTTzijc8yI2Vl8FzEAv3Q/fQzKWfo6c7Hw5xQVYcmjliXZYF7GAQm8Cx2a0PO1S
	 3MQpudItbmp2Y/czd6i8SsVHmALue33vPdkHWB8ByB92CXri/UCgqK03LLmhg41XIo6Pq
	 s6UaSB/aeUp34Nt15cyMkrbW4mnFxSOZOidgZXisrdAG2X0CEsn+4vKvUFRizXk3pww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=QYD6RviU;
	arc=none smtp.remote-ip=91.218.175.206
Received: from mta0.migadu.com (out-206.mta0.migadu.com [91.218.175.206])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 448B5606A32C
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 15:59:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 448B5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=QYD6RviU
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=h4hjunZUJSQ+lHKnCROplgoBFVlwF6by6qLMzxT+s14=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797523142; v=1; x=1798127942;
 b=QYD6RviUQ1HxTzi7nBRGMZbBCXBDMxfR2/Bc/9PsI9epnW4huhkZ23Q+YlqCI6qjw6ZrJ0N3
 ZV4vOEoaNZbK1eyazoCPNP+mC70KbfmhzmpwtHf6LbOqTqsctCmx3o74lYsKIH4cMHwc0B0NDCl
 WWhgoKZsuzWTemvYjDCojtUY3GPtcvlkhFpzUxpbtMnypqwaqv6z+RowWWqx7VM8elCXkXBY50C
 +zkD6zRqVAoObZ0v3UJdIVjTTvoTTdEfXS0hWHrimoQtdE9SqngWyCqYyBRwzJisvlaVJ27yXyo
 khHN8wzvnZRP9mAlzbEmjK4zK2eTALl479CpoKmZJiGYw==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id aa18a3aa84255608;
	Thu, 17 Dec 2026 15:59:02 +0000
X-Mizu-Trace-ID: aa18a3aa84255608
X-Migadu-Flow: FLOW_OUT
Date: Thu, 17 Dec 2026 23:58:48 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Ronghan Yu <dDostalker@foxmail.com>
Cc: alexs@kernel.org, si.yanteng@linux.dev, chao.liu@processmission.com,
	dzm91@hust.edu.cn, corbet@lwn.net, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] docs/zh_CN: translate
 admin-guide/perf-security.rst
Message-ID: <ayQGuL7fvOtK8J5I@wyuan.org>
References: <20261215172340.944876-1-dDostalker@foxmail.com>
 <20261217154935.111292-1-dDostalker@foxmail.com>
 <tencent_A38B491C4C139399835835E0F2FBC8BA0807@qq.com>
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
In-Reply-To: <tencent_A38B491C4C139399835835E0F2FBC8BA0807@qq.com>

On Thu, Dec 17, 2026 at 11:49:34PM +0800, Ronghan Yu wrote:
> Translate Documentation/admin-guide/perf-security.rst into Simplified
> Chinese and link it from the security section of the admin guide.
> 
> Translate through commit a15cb2c16584
> ("doc/admin-guide: fix spelling mistake: "perfomance" -> "performance"").

Ah sorry, a tight schedule today so that haven't had a chance to say
this yet, and also from Sashiko:

: Will tools/docs/checktransupdate.py recognize this tracking line?
: get_origin_from_trans_smartly() only matches "update to commit <hash>"
: and "Update the translation through commit <hash>", so this line is
: ignored and the script falls back to its author-date heuristic.
: Using "Update the translation through commit a15cb2c16584 (...)" lets
: the script track the English revision instead of misreporting staleness.

I think sashiko is right.

Other comments from Sashiko I haven't had a chance to look at, too, but
feel free to take a look:

https://sashiko.dev/#/patchset/tencent_332270864CCE67F063AF8027EEF5EAFE2D09%40qq.com
https://sashiko.dev/#/patchset/tencent_A38B491C4C139399835835E0F2FBC8BA0807%40qq.com

Thanks.

> 
> The author reviewed the draft. Codex helped format the documentation
> and check technical details. Verified with a full "make cleandocs &&
> make htmldocs" build without new warnings or errors.
> 
> Signed-off-by: Ronghan Yu <dDostalker@foxmail.com>
> ---
> Changes in v2:
> - Fix missing verb, comma, duplicated words, typo ("安全的" -> "安全地"),
>   and spacing issues in perf-security.rst.
> - Run a full "make cleandocs && make htmldocs" build to verify.
> ---
>  .../translations/zh_CN/admin-guide/index.rst  |   3 +-
>  .../zh_CN/admin-guide/perf-security.rst       | 299 ++++++++++++++++++
>  2 files changed, 301 insertions(+), 1 deletion(-)
>  create mode 100644 Documentation/translations/zh_CN/admin-guide/perf-security.rst
