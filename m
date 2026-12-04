Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796361307;
	b=YUlewDJKc08xCShLMwdivrmx6YTXlgH72XzWMW6wfVNDNqT+QRxUNUxJjKVJ8qFANAX3
	 nU2JuQe/Beqzsa/9GkyyRJbxuu/otgNL0U11fPlFV+Liui0aSIqFT4dZU3pesnvLK9Wzo
	 dHcSyTwrW+GQU0kKgckYFnPvnB9i9nK2bMJBVo5XBf2riGCmHMmfnCYx33e5ZVwRYXDpV
	 2xOSwFsH9DQTJr7wCzRP29iWSvkKuaKaIO+87jMoSQF4F/g/0iu6kUl8wiCJQrLLZTlqD
	 /1fiRhRYMsxJOXvIdXjcO3DlWWAofF9K+qbL15vknN7/g/xErKOK7cEVY+fym0QInNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796361307;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2JsmMRyA5xBs6S6rYZxy2s/RRQMet7yHqWahrArZyrQ=;
	b=b2oob9wUOa56sdSNMiguI9hS2tDpn3GR2HspFV31QQhtBymChzVcIsRku+IwpKTgPO6k
	 4DS2s5ojatkCHKrwB9zuGqQLFTPTysprGN9CHLqmuqfIihoq2lm6NqBFoJ/H04XgiKxtI
	 u9x9a8sYgRuNmB8eC4qIThu3yaHQR6vtYnqPXeZtlhJIH8HatgPugxZF9l0hBDIqNXed4
	 saCd2cHG1lIEyz/VwuxLI3WxxheE8PtwRk6CQHfp2nJlQV+XUeicUi4PVqO83MGKx8cBk
	 kQdADIKNpuarDN8yIMltJQStfO2dkHq21Qbr4Dsg8NY9uC7m0F/f/YXibly6kEm0tTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b="CFjJ/NrN";
	arc=none smtp.remote-ip=95.215.58.187
Received: from mta1.migadu.com (out-187.mta1.migadu.com [95.215.58.187])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8E86606A322
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 05:15:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8E86606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=CFjJ/NrN
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=8SxPSgyGaTHvn5yNLydCtA5XxOr8jsbzNOrV11XNLmw=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796361304; v=1; x=1796966104;
 b=CFjJ/NrNY9lKvyNnWF7Vyzswm7Z3Pk4/a1Y/aMBIyRyKEG3Qf6gTR0Ez1iolqAU9BnERqIfO
 iWbV5+q50QyBrtUmLTsxAbx5sfre2VVngGbTUEA4cV4I+PuzhzxNcbeDifICwYxUHks5k2yVXRV
 Gc6NHWv4MvLY2rL96UoDNtufXhsc+1te0oecy2Cb40WzQ6BUyrA2lf0jjIrdqlTJrZQWXsEHTbX
 giO38Pgv+EvxffN5cYZCAIFL/M5Y8rPepwRWFClppc7u/s9XrMivANrU5ab5uOh3b5OCovxQvW7
 5PMu1E/MwJ2xsJB8gnnwC0ExZuzofGkrseZMfv+OfX/kw==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 668593b2ea486e81;
	Fri, 04 Dec 2026 05:15:03 +0000
X-Mizu-Trace-ID: 668593b2ea486e81
X-Migadu-Flow: FLOW_OUT
Date: Fri, 4 Dec 2026 13:14:57 +0800
From: Weijie Yuan <wy@wyuan.org>
To: pavee.zheng@gmail.com
Cc: Alex Shi <alexs@kernel.org>, Yanteng Si <si.yanteng@linux.dev>,
	Dongliang Mu <dzm91@hust.edu.cn>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org
Subject: Re: [PATCH v3] docs/zh_CN: sync process/cve.rst with upstream
Message-ID: <axJMUYRwwjgJKh06@wyuan.org>
References: <20261204-patch-zh-cn-cve-sync-v3-1-8491e53df59b@gmail.com>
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
In-Reply-To: <20261204-patch-zh-cn-cve-sync-v3-1-8491e53df59b@gmail.com>

On Fri, Dec 04, 2026 at 11:33:50AM +0800, Pavee Zheng via B4 Relay wrote:
> From: Pavee Zheng <pavee.zheng@gmail.com>
> 
> Translate the newly added "Getting security fixes" section of
> Documentation/process/cve.rst into Simplified Chinese, preserving the
> upstream :ref: cross-reference targets to process/security-bugs.rst.
> 
> Update the translation through commit a0062a099c40
> ("docs: cve: Describe how security fixes reach users")
> 
> Reviewed-by: Dongliang Mu <dzm91@hust.edu.cn>
> Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
> ---
> The initial Chinese translation draft of the added section was generated
> with an AI coding assistant (Antigravity) and checked against the
> English source. Verified with tools/docs/checktransupdate.py (0 commits
> behind), scripts/checkpatch.pl --strict, and in a Linux container
> (Sphinx 9.0.4) with "make htmldocs" using both
> SPHINXDIRS="process translations/zh_CN" (0 RST syntax warnings) and a
> root Documentation/ build scoped via include_patterns (0 warnings on
> cve.rst; verified both :ref: links resolve to process/security-bugs.html
> in rendered HTML). An unfiltered full-tree "make htmldocs" build was not
> run.
> 
> Sorry for the workflow hiccups in v1/v2 -- this is my first time
> submitting patches to the Linux kernel (using an AI assistant to help
> draft the translation), and I am still getting familiar with the
> conventions. Thank you for your patience and guidance; I will follow
> the docs/zh_CN workflow carefully going forward.

Thanks, welcome.

This patch is now marked reviewed.

https://github.com/kernel-zh/linux-zh_TW/blob/meta/whats-cooking.txt

Thanks.
