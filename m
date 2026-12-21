Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830035;
	b=YWbIhCeY45cfR2d62I+tALIkRancck2Fq4itCZ9HiV3RcH/Xw+jeQ7npyd0M/6vNk3dv
	 cHLo+BCt22X2XlFtN9KHKL7ywxl9DUXN3ElR1UO9WXe8sy9uQJRti0PuZfZ8APFBq3Ks8
	 pX2V+yXZN8myg6yv5lPx2RjCSCoKsEMdjUBdjLP/nLc7C+1QarLiLPt75ld0MgKqKIVY4
	 KtAWOyWtySasTrhMV6ZX5tcvoQ0pk6q+FejMYfxP5ySgiNjBn9rjQ62OavE3rR7G+hLVO
	 C4ND6uRAJAHc2sCVE3M+aKwt/1hYSnFKroOZI2ecHliFylaQ987PyoTgF3F6tI8tZOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830035;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3emz2lQfxrbhNnWyK6+vCvJgsb/spR/lVP5AKWcLBWo=;
	b=EJb+ZgIimf0UK9aMqtXGThmVZCmjNE/TIi0xUGnTEZPL85kimVwMIVyXJh/m+wKLpXy6
	 LSYVxMlyck47CW6sbbBWX9ZSMCHpnLUsNLMbVZJ83T92lRqKUcQrkw5Z+pO2o08wtpKeO
	 uGh+q6Ol8CQNrZBSJlZmtqEzv7tgxPqNcNYVsJ/bWfilbiyT2tGW2Nz2Org0OTS9RTLX1
	 l9qMbewvMnro+blJ9nU25jz9fXQjdc+Zgniyqa+iickmvfczAtGXtVgN9mUXSDfydlncv
	 hiLSqiqiyny8q3Vw9zh1t/jHyFAbHjFCLCZTviqfYLT8Wq2lbAaZqotf6a+qXkMuSQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=O4Jpt+uR;
	arc=none smtp.remote-ip=91.218.175.2
Received: from mta0.migadu.com (out-2.mta0.migadu.com [91.218.175.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 699B5606A31A
	for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 05:13:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 699B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=O4Jpt+uR
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=a6cs9UG2XyKTpS4hE1L3ZqftZIIW4LQ4o2B5smUP/HE=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797830032; v=1; x=1798434832;
 b=O4Jpt+uRoVxqVx7hWAhT9lcEkGIVK5/KSDDQd3e1M/m2gaTHcDlFjPZHehmhApLh4TrqAYYY
 4+lDgp8FExmxfPA8rqNKxBjz5EVUH1BTTppsN0SnHdnKDq7E0gEbv7//It3f+D8lmTVulCjolYp
 V/JTjz43kCUzFNYZB53Hnn66o9zOv052oDKdOsWwTsWWbO4IsxPkHqJAeo2fAqtGSR7DnlANQL7
 kvQAIjIyC5VQeOghCtbCVqpjfa7UQ+csOnZ7EbGYTIXrjLkcJ5itJm285CIxYMyi7BF9tkSHaqk
 D7YNnoajUiv+8qzFn7T/+QA8lYdu9CBVs7SCN/aZuOXnQ==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ee7449c531df9465;
	Mon, 21 Dec 2026 05:13:52 +0000
X-Mizu-Trace-ID: ee7449c531df9465
X-Migadu-Flow: FLOW_OUT
Date: Mon, 21 Dec 2026 13:13:49 +0800
From: Weijie Yuan <wy@wyuan.org>
To: YikunWei <YikunWei@126.com>
Cc: alexs@kernel.org, si.yanteng@linux.dev, dzm91@hust.edu.cn,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v6 2/4] docs/zh_CN: Add deprecated translation
Message-ID: <ayi1jZCGFRjxcK_W@wyuan.org>
References: <20261212073757.4-1-YikunWei@126.com>
 <20261219053319.6-1-YikunWei@126.com>
 <20261219053319.6-3-YikunWei@126.com>
 <ayi1IvO8Szh479OU@wyuan.org>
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
In-Reply-To: <ayi1IvO8Szh479OU@wyuan.org>

On Mon, Dec 21, 2026 at 01:12:06PM +0800, Weijie Yuan wrote:
> On Sat, Dec 19, 2026 at 01:33:17PM +0800, YikunWei wrote:
> > From: Yikun Wei <YikunWei@126.com>
> > 
> > Translate Documentation/process/deprecated.rst into Chinese.
> > 
> > Update translations/zh_CN/process/index.rst to reference the new
> > translation and drop the item from the TODOLIST.
> > 
> > Signed-off-by: Yikun Wei <YikunWei@126.com>
> 
> Although it has been a while since I last read this article word by
> word, I still remember that it flowed smoothly and had no major
> issues. So I will no longer nitpick now. Hope this translation could
> help those folks dealing with stable tree, or hope we could get some
> feedbacks from them, as I heard many discussions and grumbles during
> the CLK conference last month.
> 
> Reviewed-by: Weijie Yuan <wy@wyuan.org>

Ouch, I'm replying to a wrong email.

This should go to [PATCH v6 3/4] docs/zh_CN: Add backporting
translation.
