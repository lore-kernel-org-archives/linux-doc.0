Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429235;
	b=QAHtrl4aMKl5f1HY/oQJd6fStI+uVbHmwTsC95aLe1uortwXmZkhFtpl6w/aHLD4B/Kp
	 1BtJdFFFIWue9eb7YIabXIwE7S/JyT50o5rpkv20/G/z1MMUexbtU0CWOnp3gmpbIKQeS
	 7wwJTQIibny4vFYNW9LPs/ox4WGAJ5utx2swSyoqgAHVZYcqFaJh26q3pPpD3JHj1pUTg
	 Cn4rBmG7T3Bn7IXOKN0T6h8opgG21PyqWJ7My5KDZwewMy1VoonDH92Ydqw+XadgkKSW1
	 C3ynDGmen6n3mkm2RlL18HDUUygV3NYg9EiCGCcQACrf3kczdWeGnT0avhZnTEXFCFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=u09Cx8Ragox0s0J4xLB9JXvxduwgh4Rt0CdhxBELYpI=;
	b=Uz9PTtQqj+k3QrXCMrxpoMNjNXHfj39Mx5/emKFJnTb0oK3AjzG/gH3SHPZXVr/Xalmx
	 1Wxou+K+lrfJ7fgfSnNKFGWfQUeBdWMO5UzjSy65OD4W+Z9S1M088rzw/3N8GccZ10oIb
	 izUAZPtGQ1FrbMfB1kycKS6Vpqb3qxxL2gv24rHW+mFFiB3/hj1PVYBnf68CPxD88GgcP
	 jA82eClfsvaV/0twN1tVS9Zne4W1s6WGCtRZotSEPpiUpnuvOHi4WL2BFinSf/8iFVDje
	 ZshCkWN07t/AG8wgUGf4WSmK0RyuE2k/6N60Tv7eD+iviMO7YwqSKAGMHtF+/KGvtUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=i+4IBebN;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E10606A329
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 13:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78E10606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=i+4IBebN
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1a2761c69fbso3604080c88.0
        for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 05:53:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797429233; x=1798034033; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u09Cx8Ragox0s0J4xLB9JXvxduwgh4Rt0CdhxBELYpI=;
        b=i+4IBebNuF9mC9pylOxst42YWG/ohYjcTIaTsKL4zdLVIvJSyOw/TZ2kpgyJ/HjJqe
         8QcbFMkOIfcglIKM7fz3eeDLBVc5eWan3JJYhuT7XFIGvxxxM0s/BHqJIz/2ux2y4EU4
         sxTi/3fpq4sZBxBguUKdr/QqyqUscaKdi5UxCFhPsSSxmc732mrC4fHUmQHAzEcApp2q
         EbaNZ8EB9nuVs1kt5BfHN2dwO5SIk+mYkvkfqfcjIVMOPgmkySnhoIAFJ4ZmhsYkHvNE
         SQQUw3U587dmW7A9WCH5fKLyD9N/AqzDPWA3t9WHXBAOcl0R/3H3v7e3phVhI2ak7z92
         3KaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429233; x=1798034033;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u09Cx8Ragox0s0J4xLB9JXvxduwgh4Rt0CdhxBELYpI=;
        b=Qsn341epjX81cx0MUpS33MRrmmcyUFd0guDTLyfHRDICSbQXoFZd9tenrd3jjpFaDZ
         1JKRIeQRUOnGarsR/XLGD+xkDBBIQD3w2dsf6mZDJcsIwxFV4sD0UZ3ZUtirRk/zk47w
         MZ28cGcRGZZ6njfyC7areP0aspGZVK2sQmnP3+o2ZM7cT/F94+rFFADMx/cMoimx3z9v
         SK4vTgoCcVF1pk9ZKafC5toX2fU78d6pkEOZN10t8zIEXv6pWd3ZtwsuvAoKUDkuzTTm
         5Rp/zyzzdqI1ibUNAu9IIs5jBPwoo/lW4402fvkUfzfuAOQdIk3KDawSdXbRWsCuQsSA
         sT9w==
X-Forwarded-Encrypted: i=1; AL+hErHDzBHFHLTRvUNNkh63irN+D3JQ2o0xUeLxirQHiqyS+6fHqnjUiK9t346qj1hBJBmSDiTjRRNxTtw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwBfds+GqJuGFv/2pDUZWUM1oVy2zlJigM1+bIqRKcGW95mkZo
	u6zJzSKJEEocb1avCFdA/Ik6PnFFRLuTTD0dThDqd2BsLvlsWtQ/ufbk7pdTu1D3D3U4wsf0mwt
	mPi3WpY8=
X-Gm-Gg: AZFdTZcMas0+VAb5Bmbr10RL4eTH4xWI27Kh0dCiGbSZVFc0qCMoNGiXT65241CSqCM
	egdTGkq6wg6gTByGJKLU+mBs7bBjt23e9rxf3Wv3XCUd+cbhnOxxfe6UNkV4tthwkUIGyJqtjRq
	Pq/nfLvx7qzemY5UKsIakoj4Z2aPgpuswSqP1Cwm8ZKNKy9EEx7X51qlsKCGEwr24fbm7/WAu7/
	FTHO5CucJrFHbkz0gndO3c3okpvLntbQDWcsmz3ND2WLifa7Ix/eF7tUYe1IjgX8q1YdRgKjr3E
	S/4z5drQ7WfxO7tRPARVTfnd3JVSswENTQS9j/yVvifcZD/l+Dyv47Cw6FUAl8i/MVdgfkOfCGH
	tuCiov2VYQo97T+bEB2exCIZDaWPPVFX3FgE/mCg+3qZpF2zpEsSbu3uwFSpyF2SOogQsl7/iaC
	8OaBLVOHdzY86FdPGelu4PysMvVilvWwxU+gIryjsJj98oD9oqq8ZTHvPdAo/Z+h8tfAMLDkN2R
	tpFCgpwcZKW3X6SKCoWs6hXLS5WfhGnfkYjWuCG+rRgd5lubdVgE2Ez9RYpYTurbzWMjLSYk/Ry
	xgX7T22XxeIxkdf2IAdo1pnL2oNw44w6N+eln/KpPxiTyklXrthjEGIiqaeEdePEzUimU8dMY5O
	jSHqslOvE8bhTcrE5DASbNcHB9Ce8yzarxpShqwU8xblLIhgdmNxf7qIdCYZKd+LAMsRjtA==
X-Received: by 2002:a05:701a:cc55:20b0:167:d73a:e994 with SMTP id a92af1059eb24-1b859cca970mr2933793c88.24.1797429233401;
        Wed, 16 Dec 2026 05:53:53 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a59c5sm11214073c88.7.2026.12.16.05.53.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:53:52 -0800 (PST)
Message-ID: <f3de0730-41b5-4d61-9143-e99f032ba392@kernel.dk>
Date: Wed, 16 Dec 2026 06:53:51 -0700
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
Subject: Re: [PATCH v5 00/21] drbd: DRBD 9 rework
To: Christoph Hellwig <hch@infradead.org>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org, Philipp Reisner <philipp.reisner@linbit.com>,
 Lars Ellenberg <lars.ellenberg@linbit.com>, Chuck Lever <cel@kernel.org>,
 kernel-tls-handshake@lists.linux.dev, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>, nvdimm@lists.linux.dev,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
 Donald Hunter <donald.hunter@gmail.com>
References: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
 <179666322281.13885.3137418719651229732.b4-ty@b4>
 <axgM71ja7qe_czQG@linbit.com>
 <1ff5480a-a572-4ca5-bcfb-2a729e361309@kernel.dk>
 <ayKN1cY6Dqw2z1Vm@infradead.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <ayKN1cY6Dqw2z1Vm@infradead.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 6:10 AM, Christoph Hellwig wrote:
> On Tue, Dec 08, 2026 at 07:06:48AM -0700, Jens Axboe wrote:
>> Either way is fine, I'd probably prefer follow-up patches for issues in
>> the committed series, and then when you do v6 at some point we can
>> replace the series wholesale with you having folded in the fixes.
> 
> Eventual wholesale patches would be very useful to get a new full Sashiko
> review.  Right now it has so many complaints that looks valid that it's
> hard to track.

Right, but we get wholesale patches start of every cycle when the new
and updated batch goes in. Mid-cycle, follow-up patches are easier to
deal with for me, and easier on the mailing list too rather than get a
new big dump of patches.

-- 
Jens Axboe
