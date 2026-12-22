Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939678;
	b=1Y089dXAQRCQ0MJPtVdwKGbuwH1b3RKOR4YJ27DU90CTl109rR2T0LsVDC/o+byqQPVe
	 0BAyzBmQWivTTk8l24py/F0lUr54xGOKk/zETM3FVLlbDyryph9s3c2B5O5B2e9T/xKsr
	 K3wUPVf+YOTyuU4uiPC9gVUtyGpmI/6FHR3gvW3+8jD35HIpFjrcPIkzafUuZFb86cRdW
	 7KjjhOBUbc54aA499V0ft175lg/9u+2v9Kn10pd9QPlvTvQXdbzQlRL4RK+Kvj7BOxvEe
	 7duw72+j9Tg4EakkUAbz78VIfZx2kKl6ZLTe25uNoOIyc7LoIkQ4qNOiyEERsJ5KwGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939678;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nKxouYUSgWmoEaEfNvapxyfBs79cren4nEYJNaAo+P4=;
	b=sHU9hX1QnirZNjO5abrVfWVoBrPfy2zHySQRI1NhrwsgT7YRLlTGBbPNzLSpug7ZO4uD
	 sa66LybhkKLpq+sgINBBJhfe4/zdDHhZD/jOVTDDs7A9YfVZPb2jNuT9oKnE9C2d9TC9p
	 AJAlwl9UuHf98grZMn0FF3C62dhNd3E6WXV5lHL6FWai69EXxA6SEDw+zWseAVIOEcDuU
	 QVggC4etbHfuUL3dd1hVpMbJmzJmGcNH4FWexvEmPxrdbM3CDIpPJFtGfPrTFGxkM3Tpj
	 4AUYaCJzMrDPOC4ki58KP9FuN6r2V815gHO5uQWohgjilsqHzXI1jUnOk5c5+hQQHJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=LhsdYLei;
	arc=none smtp.remote-ip=91.218.175.210
Received: from mta0.migadu.com (out-210.mta0.migadu.com [91.218.175.210])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 631FC606A33C
	for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 11:41:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 631FC606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=LhsdYLei
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=2igIFv63bbjgJDuNoRPeG3r3SWqb4BtNud1IVmZEj/w=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797939675; v=1; x=1798544475;
 b=LhsdYLeis+Uz6okNL7aHKliW9jTvC3ZNgw9BGMiCUrYBq0HGGWpgcNXbu1+JmgdFWz2IagLX
 LNRsxa/IaoWS64VUK/hsjxmC4yrgLwBx8vkOjCcVl0n6oKFtaNGaAGuNo8Qkabnxdh1rxk95OF2
 VDST6MxOvW7WUkn1GnD5AdEmQQ4kew91pVbyJWuT8jiMNRbAIrXHEdyIIm8LMgOwgrBbGxxExv1
 NCnS7rd4lEnzgs8dTiunxHRALlair6su8I/kIZ1lVeJxTQNfww0MYvnaBnFrEegbXYFh46rWDLg
 IMeNBUWOBhoGrff2ec2zqmRDY89XesUJWpGa204+yNa6Q==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3fd0da1cbe27bc99;
	Tue, 22 Dec 2026 11:41:15 +0000
X-Mizu-Trace-ID: 3fd0da1cbe27bc99
X-Migadu-Flow: FLOW_OUT
Date: Tue, 22 Dec 2026 19:41:10 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Yi Dongquan <1050663363@qq.com>
Cc: alexs@kernel.org, si.yanteng@linux.dev, dzm91@hust.edu.cn,
	corbet@lwn.net, linux-doc@vger.kernel.org,
	chao.liu@processmission.com
Subject: Re: [PATCH v2 4/4] docs/zh_CN: translate trusted and encrypted keys
 documentation
Message-ID: <ayph1unr9DOjXYf4@wyuan.org>
References: <ayop013CeasKjI0Y@wyuan.org>
 <tencent_E60E0D0B777CE947B82E771FCC241CF0E607@qq.com>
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
In-Reply-To: <tencent_E60E0D0B777CE947B82E771FCC241CF0E607@qq.com>

On Tue, Dec 22, 2026 at 04:43:29PM +0800, Yi Dongquan wrote:
> Hi Weijie,
> 
> > Sphinx complains:
> 
> Thanks for catching this. I reproduced the warning when building the
> English and Chinese pages together. Both pages used kernel-doc to
> register struct dcp_blob_fmt.
> 
> I switched the translation to literalinclude for the C definition and
> translated the field descriptions. The combined build now passes with
> -W. I'll send the complete series as v3.

Thanks, v3 is threaded as expected :-).
