Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.127
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796355343;
	b=dTS3WKcg2x1LTqLZLrstBgyiDqK+d2hnMeIOO1PJy0O3icNLkK5QazlvnFP+9fO05IxK
	 1wyFOM78oL9NH3kgBoW1oVSDIZkj1VlKHcoIql2Yx/3POtZpciFhraAHk+sn8OepagZw7
	 tLF6DHOkI7GjjgJ18T176emUs9qGpp64R3rj50MpdDgsPAF2oQ3Z6PHS/v43zE3ku+v8K
	 doAT1GkWuwluax5WdXVvJWNvJvQmzliuOi9bX8SDynf21H++h34TdrdwmG+G5r5zuE2KN
	 t7chmAjEPHNFGds627HM80VryHMoQ9/PIiOCzibVJ3x2gozwmnu7nd2eJsxoiKqGp1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796355343;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Az4LBhRbP6JdDPdhVvyCGO0XLskI9DRFvSsTlcL6574=;
	b=nQEE9AapH2ZvvEVnTuox1TzFEb12CH0C69i49xlF1e6mO6UaCTXTYgOHg7kF+tuvE4/Y
	 M5eOdRe0bRdIxqJG65/5F6GKXXJJrIQ1OpfnskQig4aMfG9lq+VkXv/w4MZZGG3d63qX8
	 23zk68y/vp90EYX1stSNDjwSX0l55wD6V1tTgXybYtEWFlD9MzvrkyXcqUbSmPg7ShgzN
	 WjeA3U2EtrebJA35hT9wcrpLakPDg+eWsebTo7RmJbHIJLn4xvU44kUkxUYucyu/Wd14f
	 8e0OehAs5sKDCltsBSF7g0VFgfWO+dJK8rqdNUbamyFfyEZtphb0yQb5omuiZiWufsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=GlQnMlwh;
	arc=none smtp.remote-ip=95.215.58.127
Received: from mta1.migadu.com (out-127.mta1.migadu.com [95.215.58.127])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7EB9606A322
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 03:35:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7EB9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=GlQnMlwh
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=kD4hQKZaGoFLyXYHAoTM66KLQ4yArLkxfD+rj1iQeLY=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796355340; v=1; x=1796960140;
 b=GlQnMlwhZ8/GkDplxEdNRbOhTlIpB+7lFWGPT0AesQPbRPNBC+yAHLiPjLwJ9ZNImoYrYZ14
 0lqO/lHVf8mXzmfNllIVNmGALxS9WnUJhvhq6TXqR2ZYDCMk0rz+I01kPeEoviprs3qz9GVRKYd
 oPyRhZe3CcioARrcvuDIuRslyYOSGeWElh263DmWty3Qi8Njwb+21Ku6JRKFJLI063FULAJKznB
 ofOVtETKcEKR+eXGGBB+MfmlpTPxvTdjKjyLMzp+FwGvZfyxcKdOGfWZSf+MCqo9tgWBS1FRkvS
 +wnE6AHUWPr0ayxkT2EPDOOGSbM5flC1cp1tqz1v4LgNQ==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9388784b96d35db4;
	Fri, 04 Dec 2026 03:35:34 +0000
X-Mizu-Trace-ID: 9388784b96d35db4
X-Migadu-Flow: FLOW_OUT
Date: Fri, 4 Dec 2026 11:35:26 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Dongliang Mu <dzm91@hust.edu.cn>
Cc: Pavee Zheng <yanzzp999@gmail.com>, Alex Shi <alexs@kernel.org>,
	Yanteng Si <si.yanteng@linux.dev>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Pavee Zheng <pavee.zheng@gmail.com>, linux-doc@vger.kernel.org
Subject: Re: [PATCH v2] docs/zh_CN: sync process/cve.rst with upstream
Message-ID: <axI0_qv7pFq7pDnR@wyuan.org>
References: <20261203-patch-zh-cn-cve-sync-v2-1-365f94316775@gmail.com>
 <5d0a13cc-b5a9-43b8-ae32-27a7ac1eeec6@hust.edu.cn>
 <20261204030815.48907-1-yanzzp999@gmail.com>
 <eb20ae51-70ad-46f8-a93c-6bd5f178d147@hust.edu.cn>
 <axIxhXgwVFmn31Od@wyuan.org>
 <85a45354-f3b8-421b-84d8-13f663ffc482@hust.edu.cn>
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
In-Reply-To: <85a45354-f3b8-421b-84d8-13f663ffc482@hust.edu.cn>

On Fri, Dec 04, 2026 at 11:27:51AM +0800, Dongliang Mu wrote:
> 
> On 12/4/26 11:20 AM, Weijie Yuan wrote:
> > On Fri, Dec 04, 2026 at 11:15:46AM +0800, Dongliang Mu wrote:
> > > On 12/4/26 11:08 AM, Pavee Zheng wrote:
> > > > On Thu, 3 Dec 2026 22:36:53 +0800, Dongliang Mu <dzm91@hust.edu.cn> wrote:
> > > > > Nit: there is not a base commit in
> > > > > https://git.kernel.org/pub/scm/linux/kernel/git/alexs/linux.git.
> > > > > 
> > > > > Where do you obtain this commit id?
> > > > (Replying from my backup address as Gmail temporarily blocked my
> > > > replies from pavee.zheng@gmail.com with 5.7.1.)
> > > > 
> > > > Thanks for the review and the Reviewed-by!
> > > > 
> > > > Commit 799dd9365531 comes from linux-next (tag: next-20261202).
> > > > Sorry about that -- I will base future docs/zh_CN patches directly on
> > > > alexs/linux.git (docs-next).
> > > > 
> > > > If you'd like me to rebase and resend a v3 based on alexs/linux.git
> > > > (docs-next) with your Reviewed-by included, please let me know.
> > > I think this is better, but not resend. Just send a v3 patch.
> > > 
> > > Curiously, which tool add such a commit? b4? git format-patch should not
> > > output this commit.
> > Do you mean the template "base-commit:foo change-id:foo"? I think it's
> > b4 prep. "From: Pavee Zheng via B4 Relay" clearly shows that.
> 
> Yes, I rarely use b4 to send patch. It's better for patch review IMO.

Yes, b4 was invented mainly for maintainers at first, and then added
features like this for contributors.

Well, it does simplify the sending process to a certain extent. So
inevitably, you might lose some degree of control over the details.

