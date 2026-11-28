Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795909546;
	b=08t+TVSfOddbXTQLjqFzyX87f1utoijkP4PLBBaIvUBqn24OW0QPuyglxsfuBFNsGGg3
	 BJEW/1nd5FQSVZ2unAThZtoNMO0HNMcUEnDy9v0LzmnI9AeqZX4ySiD0So2Q144Zclm4x
	 Q6wQWrXX6Cw9cQfEo9C4bqNKq7ssFTAPtpKkMpygE/5fMeNIvPyewlBJcasUgVv20hGbK
	 57sPFCvONV6D54fxga98HCvtXQQsmdVmDCx5Hf6kGsfroOUhexmtt4LhyvMUnqOsX1bj0
	 YGMFpzgFsWCnWRiZ0V1DtQf2XzHGpcDo/VGKkfqQtvHeXItnyeZioI6Z2bUsz+f0KxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795909546;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=KqMChXX0afifKnDmMYIoSWjgn/FfOFDUPNwZASXyklE=;
	b=oYAfVvxcdmu23GNfKmHwewImZCdoBxPCxhmxBuinJ8H+WljB3nbrrUc21T5Msd9aONQS
	 sNNavO92Ft1O66PPjVPfy8/QzzcNZ9QEF0jBc7XnDcRdw3eGlWLcjyCFXPaXvBvQnWL35
	 K2roll+NnaOigUQx2x6OSmMRItF1jIHme6qa43WnIadjLFw/jACaHWWuTkMwSLOm+kxi0
	 CHIEBrKiY86OVfPwLCwR/X1CtoC/woXVPJQt/zXjzvmelf/diP6CqG9xpV7nV25gBL+aC
	 6L9vxNA1xpKvIGeZodBA1nBo1VV753oOX/fZYPovUDT5btvgftDSzPCwFIlNC15/QNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ha2wUf2F;
	arc=none smtp.remote-ip=91.218.175.76
Received: from mta0.migadu.com (out-76.mta0.migadu.com [91.218.175.76])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D05F8606A323
	for <linux-doc@vger.kernel.org>; Sat, 28 Nov 2026 23:45:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D05F8606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ha2wUf2F
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=evUIFWoWb/8hwxJ4Zvnu/VLLju1lQr6pMUa4D02e/lo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795909543; v=1; x=1796514343;
 b=ha2wUf2Ft1ZbQ24BCWuriqrtn9n4yOpq7M7DY8s8nqQFwM+vGcj1eKNgbldrIaw59f1J8adH
 lDNjP/6eB2b9Cmw0/hSDvtxsCWEalfGEQ/EWsfYblMUWvc6cBgc75HIUOGOaQ5r8TiWF5KQpri+
 OkX4YKqMui3GvNLN+Lp8Uw78=
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 081f3a0d992fc730;
	Sat, 28 Nov 2026 23:45:42 +0000
X-Mizu-Trace-ID: 081f3a0d992fc730
X-Migadu-Flow: FLOW_OUT
Message-ID: <cf79bbbd-12c3-4e42-bf08-daaee2616071@linux.dev>
Date: Sun, 29 Nov 2026 07:45:39 +0800
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 25/27] Docs/mm/damon/design: update for user report
 support
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>,
 Shuah Khan <skhan@linuxfoundation.org>, damon@lists.linux.dev,
 linux-doc@vger.kernel.org, linux-mm@kvack.org,
 Aveline Noir <jm5905938@gmail.com>, Lian Wang <lianux.mm@gmail.com>
References: <20261124153636.91854-1-sj@kernel.org>
 <20261124153636.91854-26-sj@kernel.org>
Content-Language: en-US
From: Enze Li <enze.li@linux.dev>
In-Reply-To: <20261124153636.91854-26-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/11/24 23:36, SJ Park wrote:
> Update DAMON design document for the newly aded user_report type data
> attribute reports.
> 
> Reviewed-by: Aveline Noir <jm5905938@gmail.com>
> Reviewed-by: Lian Wang <lianux.mm@gmail.com>
> Signed-off-by: SJ Park <sj@kernel.org>

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze
