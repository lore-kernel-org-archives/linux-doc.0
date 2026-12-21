Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865127;
	b=rbkFBITUXozZYoJjb+BnDo1Kzz/kH6OgYMHehqa1odpeZMe4x0q/kQvJ0r/y28wRbVrE
	 5b3W4txJyW+Sx4cGzXsF1OZ/dZb4PfKr52HML10zNNCzCwpLOPqw/uwZzt/0T7QShGtbC
	 u4NSmDpr9zy+yi05WOLjaL91XhPt5RUpgoAy7NEsedykHbP0yYal9rqzwLPMIVgVHc6lN
	 9w+fR2of1qCznJ3dxvyAAW8efr59apNPeX8rUw1KqVcHP147IUzERxjTS+3joOuZLEE8P
	 yuKrUcbfmYVnp8MUBnrWu0NDXmZrHGAsdSGfUDPXl5fYhGilrkPwUgQkIjIJnXHGI/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865127;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=09eDOUAHGJXn5bu2m+JaTVm/2zCUW9TWWTDHDa7k2Y0=;
	b=bWm8lA+ys/Opvy1uzhjwjaPE2i6bnNQp3TZ6dSbshSo2oaE61HxnHPh8RMlFnN1UXkEr
	 C7Xrabuc5HNR2MNE6y05ymbPwk4o0syqBZxOBW7oj3FeqcAGBEa1hivG6Q5VOZ5ixwr70
	 DX1SlDxswqCT6N6H6PZu+JOnSyT4tI+5NQOdRsVkad1wGVXYoaR1bUL93La3w0wOBHTAg
	 vM/qPS8hIm59igr57EZEsDC4zs34mckEQPf1VFVxjUzFvJzdhGgkJdXW5OnYP4fQp+ROL
	 MS41g1fwm7VRGROzM8UJBr5UcOIEG7EB+vCh5goA7Z4tYRP+88ChpQPgQoMDnOrZq2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=R31VEzoa;
	arc=none smtp.remote-ip=95.215.58.50
Received: from mta1.migadu.com (out-50.mta1.migadu.com [95.215.58.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B64A606A333
	for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 14:58:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B64A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=R31VEzoa
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=umwCKHqt6pB6A2kiwINklRziXCzwNVj6lkLXDVBAbzw=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797865124; v=1; x=1798469924;
 b=R31VEzoaezndAqwQJoHg9uejqSxtOK33aSXite2tQoYPt0YQjFLUhimO7vO/l5rNOtFz2+1J
 FP7PbL6Y+uXZ7h4b8cAUfYUXEtGXXAM9WWtXczpd7yIrrRg095S1ML6MHdANDdWE/X6f4Uky1ad
 oc1cnRXeCBpVvjRKUJozlbOQiuv3Qsfn3rGkqG3VBIKZ3VcsvRo+GlkpVuHA6dNnDGNGOoDvlL0
 VzyZV+GSb4zc5lHBo988GZpFCOmTaB9D5TO4hUie7MfiR4VA4SeL5baYNexk9zU9vDUZSOL3mnt
 sUmrL6931Aftd++99CGgSuJfxBe3iw6T7R7MCLptmXh6Q==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f1f6f15e69976700;
	Mon, 21 Dec 2026 14:58:44 +0000
X-Mizu-Trace-ID: f1f6f15e69976700
X-Migadu-Flow: FLOW_OUT
Date: Mon, 21 Dec 2026 22:58:36 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Yi Dongquan <1050663363@qq.com>
Cc: linux-doc@vger.kernel.org, alexs@kernel.org, si.yanteng@linux.dev,
	dzm91@hust.edu.cn, corbet@lwn.net, chao.liu@processmission.com
Subject: Re: [PATCH 0/4] docs/zh_CN: translate key management documentation
Message-ID: <ayk-nOo96DqwGRWn@wyuan.org>
References: <tencent_04A8CD331A1AEE04D231705EEE3B98D03808@qq.com>
 <tencent_2706883B82F40D5C91BB3F261A8E6C339606@qq.com>
 <ayk6JMxbSZ0D58Ke@wyuan.org>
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
In-Reply-To: <ayk6JMxbSZ0D58Ke@wyuan.org>

On Mon, Dec 21, 2026 at 10:39:37PM +0800, Weijie Yuan wrote:
> > Here are the archived patches, in order:
> > 
> > 1. eCryptfs encrypted keys translation
> > https://lore.kernel.org/all/tencent_03380ECD711A49EED3D2DC705BEE41986008@qq.com/
> > 
> > 2. Keys core documentation
> > https://lore.kernel.org/all/tencent_4A26E904384D77214C641CBB666A0D41F707@qq.com/
> > 
> > 3. Key request documentation
> > https://lore.kernel.org/all/tencent_172CEE05D237708CEEA098193831CDE31A08@qq.com/
> > 
> > 4. Trusted and encrypted keys documentation
> > https://lore.kernel.org/all/tencent_173EF724E96BB83DF74C4C099C80E6738D07@qq.com/
> > 
> > Sorry for the threading issue, and thank you for your review.
> 
> However, "b4" is not happy with current situation. I tried two or three
> ways, seems that there's no way to make "b4 am/shazam" work ideally.
> Now I'm going to do this manually ;-).

My manual am failed at [4/4]. Any ideas?

$ git show --format=reference | head -n 1
28ea7058275e (docs/zh_CN: sync process/cve.rst with upstream, 2026-12-04)

[ Then pipe each email from mutt to "git am -sc3" ]

Applying: docs/zh_CN: add eCryptfs encrypted keys translation
Applying: docs/zh_CN: translate keys core documentation
Applying: docs/zh_CN: translate key request documentation
Applying: docs/zh_CN: translate trusted and encrypted keys documentation
error: sha1 information is lacking or useless (Documentation/translations/zh_CN/security/keys/index.rst).
error: could not build fake ancestor
Patch failed at 0001 docs/zh_CN: translate trusted and encrypted keys documentation

Thanks.
