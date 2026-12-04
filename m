Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796371475;
	b=1YRKb+ZhxyEPtj7uQGCmemPPns+L+HKB2j2QS1oih3KLtx/Ft81HesS3+mABxnelLoHR
	 eoAKCCAYqkQe5gu6mFHmlIl1CXTSG5ssXAJv+1T63uKpY/+RQnGWkcxB4PRPHhBsOkZ33
	 CXGWf+9mRP6Yj4SNQaCdcePGZMZbzlDorwPFZacff0cAy/cEfpnA9atFyJRHIYsdXVxb0
	 2f8QlIe1/5V4D5n2USgSjSKVxHtme/5vhwu/W2aaSXLGwp6yXC49bYDFf/EUx2LgDa+HX
	 0F9glx2g/KC+P7Ijui15rhIiBkcbjvqAXzVVMw59RoGEOfufQt2CIMXl3/nJ8lp8yrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796371475;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dnneI30g/f1PsUGE0f7nzam+nZemtjcAo7/fEveKrQ4=;
	b=v1+VtDKRt76qUTJPydKx2uX3mfQ6oXHQav8KXP3IMS191tVA9OKhmM/yrRBRhc6UZ5zt
	 f83oZ9FQBuu8fS+4e0jDPAFeN9en4LF1ZOcjpi6zgFZ9rvZZ/ndTt1MxtttX79avQ8U/w
	 X27Ac3GJ+bGH3XfjMu/7C6dCvBv5DCGaFVMcJi93D/IudqYx8DmZmdXagytK8JHQl6rhz
	 pqtntPIR820R7enpst5Jjz65y0nmT93xJcrS34ilO96oDXjsC40oRH+n7caR6yS37/xkH
	 RQ+vafsOjuu8tkjbKNle8i0OMMAouzzMSLwnxORaSqPt6vzfneNn34OVJZhKIeAxt+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=pWaMaKJh;
	arc=none smtp.remote-ip=91.218.175.78
Received: from mta0.migadu.com (out-78.mta0.migadu.com [91.218.175.78])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A4C8606A322
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 08:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A4C8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=pWaMaKJh
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=8HqC+6smsf+2apuSKFv2lwQ3nZcfjj+X2RrYvs6FakU=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796371472; v=1; x=1796976272;
 b=pWaMaKJh+XNyyc4OqfBf7QSL8pF2nRZbkRpVfk3j0Oe83eOiWxU1R+NJ4MgStHr3Sonzugb4
 ofSwn6ZEOKcEPd29KUS4KkwE9hc5kK1B8N7SJTa100c1/Hw82H3vu58F00YYWc+25l3ZfwYBIlk
 vw5ZPY152tVQMkOgfaRV5tT8clVneH4WI5hjjJjVtgfbELb/SwyXA09NDkAZNkAPhtpE1tOTS2N
 1mHc4g14z2LFdIOW3G6G8x4pYmVjpeEGdJCReIpPuIo3e7WRlSGjp+jU+jrTyVHpoMI5mwnEgs9
 9XE+lrZS3hp1m6WaRGNzgwTGoiuR32knpHLmjujFKKrCQ==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 913b3683974a7273;
	Fri, 04 Dec 2026 08:04:32 +0000
X-Mizu-Trace-ID: 913b3683974a7273
X-Migadu-Flow: FLOW_OUT
Date: Fri, 4 Dec 2026 16:04:27 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Dongliang Mu <dzm91@hust.edu.cn>
Cc: "wpeterYY@outlook.com" <wpeterYY@outlook.com>,
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>,
	"alexs@kernel.org" <alexs@kernel.org>,
	"si.yanteng@linux.dev" <si.yanteng@linux.dev>
Subject: Re: =?utf-8?B?5Zue5aSNOiBbUEFUQw==?= =?utf-8?Q?H?= v3 0/5]
 docs/zh_CN: add fault-injection Chinese translations
Message-ID: <axJ0C6pVuLnuuBJK@wyuan.org>
References: <SI2PPFCA6543649A166AABA54D11A931F7DDD672@SI2PPFCA6543649.apcprd04.prod.outlook.com>
 <SI2PPFCA6543649062BF777ADE821559142DD672@SI2PPFCA6543649.apcprd04.prod.outlook.com>
 <6baba360-6ee2-4195-91e4-d22c97d3c146@hust.edu.cn>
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
In-Reply-To: <6baba360-6ee2-4195-91e4-d22c97d3c146@hust.edu.cn>

On Mon, Oct 26, 2026 at 06:16:33PM +0800, Dongliang Mu wrote:
> 
> On 10/20/26 8:41 PM, wpeterYY@outlook.com wrote:
> > From: Yikun Wei <wpeterYY@outlook.com>
> > Date: Sat, 17 Oct 2026 19:50:27 +0800
> > Subject: [PATCH v3 2/5] docs/zh_CN: add fault-injection Chinese translation
> > 
> > Translate Documentation/fault-injection/fault-injection.rst into Chinese.
> > 
> > Update the translation through commit fa79e55d4673
> > ("docs: fault-injection: drop reference to md-faulty")
> 
> Replying style cannot be handled by b4 or other kernel tools. Please resend
> this patch series with the title "[PATH RESEND 0/5] XXXX".
> 
> Dongliang Mu

Hi Yikun, it seems this series has been neglected by you, while you do
opened a new series recently.

Any plans to update this series? Or I missed anything, as maybe you
changed your email address so that I can't search precisely.

Thanks.
