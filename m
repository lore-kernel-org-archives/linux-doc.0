Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354443;
	b=tyfOTy6WXXPNudgPVkx1egD4PXvWzO2U51JVJiI/SniwQNoT4mNoi3YhBloNj0QSlQRz
	 2Lnrpe9u5XNLh+yOEbcO1IG8WcXsbLV+UgXbTijQB+MZmB3Eq5GjkXh/2XyVHNFLmbnHn
	 //JzII/VEgWukl95QDISoRpnxlKtnc8KBddwxniigex1zO81UQm+RH7UruAR5fP1eS1Qe
	 cPT29YZSkM4egKtuHC6i8/o4zg5H+leyfeaheHuFW+g9xK7wXIdgnP/NBO3IX3ZN15YCa
	 SDJQf4AipWakI9MwiIvoxTV6Prdy7ncpdMWnJrtPCzxktaMUVriAKZYrd6B23+wdUWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354443;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=v5y6JVEQ7y2pktwHcIVRBjB6SN8QsdCijPvclcuBtNo=;
	b=BpO3e3bMRNC3rTCIBm1yHFF+bZqXgrglqIb+8E2MXH+QynTBsTiUgvyryfl/CuqJm5xo
	 hItK/MPBsAiujf/XC+IB9uNkDJr60dp2UkX7djvf6WGW99VAC0hClQh9afoQu3vgsjE92
	 PiGupeXwLuYACjct1/fuRllWyuh91ZpdeuraA+unpCt1cWCMtx1Ae7hDOjP4/CKndHEC0
	 8ipodZnT1T5dcJkpUOBaoBQ3Kk0n/M6jGOrR3L9XnliNWp0km/NFcMeA0In3V7jHqYqLL
	 jKRL4OKGHe+EvsvUz3FiUxtWB4czviL6b5UCSDRu3n4AZURHxU+gxbzI40967NegJGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=Hwqer0X0;
	arc=none smtp.remote-ip=91.218.175.182
Received: from mta0.migadu.com (out-182.mta0.migadu.com [91.218.175.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03183606A322
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 03:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03183606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=Hwqer0X0
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Y4OPgovUAE1Odzt8CdzWRkw8ik9pDZtuPd3YN+4xIQg=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796354440; v=1; x=1796959240;
 b=Hwqer0X0Ba9WYps4lEHjo2oN+ko0GLPCOhyOL4aIbc9PMjlFqXAaPG1O3yWBSezOgSdx98Mc
 6PskQ3/YdmU9yC9EqAoi71svBY2X91BHG7zj2W1OcNmogkyjkBpRzSY2FCX8+0dmG5y8d6FBouK
 AWkpohMWLMKBVdfsl11DEtQD9FywCWBT9Y3O0f+Hz8S8HH1wpX5bbhnP2kJwaXlJirp89qZVf45
 4yWfw5I8wH+3FmUovdsgnpZMu61Gx4skdzO344cUPED3JyoG975j7dH+dz+Xo0CLaKW5T+9yA1b
 do7hIEfMjvt2+enO0e4WAbDgyzPvHqW8V+h2OuW+x9ZIw==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f65cdad68d8d6a9f;
	Fri, 04 Dec 2026 03:20:40 +0000
X-Mizu-Trace-ID: f65cdad68d8d6a9f
X-Migadu-Flow: FLOW_OUT
Date: Fri, 4 Dec 2026 11:20:37 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Dongliang Mu <dzm91@hust.edu.cn>
Cc: Pavee Zheng <yanzzp999@gmail.com>, Alex Shi <alexs@kernel.org>,
	Yanteng Si <si.yanteng@linux.dev>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Pavee Zheng <pavee.zheng@gmail.com>, linux-doc@vger.kernel.org
Subject: Re: [PATCH v2] docs/zh_CN: sync process/cve.rst with upstream
Message-ID: <axIxhXgwVFmn31Od@wyuan.org>
References: <20261203-patch-zh-cn-cve-sync-v2-1-365f94316775@gmail.com>
 <5d0a13cc-b5a9-43b8-ae32-27a7ac1eeec6@hust.edu.cn>
 <20261204030815.48907-1-yanzzp999@gmail.com>
 <eb20ae51-70ad-46f8-a93c-6bd5f178d147@hust.edu.cn>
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
In-Reply-To: <eb20ae51-70ad-46f8-a93c-6bd5f178d147@hust.edu.cn>

On Fri, Dec 04, 2026 at 11:15:46AM +0800, Dongliang Mu wrote:
> 
> On 12/4/26 11:08 AM, Pavee Zheng wrote:
> > On Thu, 3 Dec 2026 22:36:53 +0800, Dongliang Mu <dzm91@hust.edu.cn> wrote:
> > > Nit: there is not a base commit in
> > > https://git.kernel.org/pub/scm/linux/kernel/git/alexs/linux.git.
> > > 
> > > Where do you obtain this commit id?
> > (Replying from my backup address as Gmail temporarily blocked my
> > replies from pavee.zheng@gmail.com with 5.7.1.)
> > 
> > Thanks for the review and the Reviewed-by!
> > 
> > Commit 799dd9365531 comes from linux-next (tag: next-20261202).
> > Sorry about that -- I will base future docs/zh_CN patches directly on
> > alexs/linux.git (docs-next).
> > 
> > If you'd like me to rebase and resend a v3 based on alexs/linux.git
> > (docs-next) with your Reviewed-by included, please let me know.
> 
> I think this is better, but not resend. Just send a v3 patch.
> 
> Curiously, which tool add such a commit? b4? git format-patch should not
> output this commit.

Do you mean the template "base-commit:foo change-id:foo"? I think it's
b4 prep. "From: Pavee Zheng via B4 Relay" clearly shows that.

https://b4.docs.kernel.org/en/latest/contributor/prep.html
