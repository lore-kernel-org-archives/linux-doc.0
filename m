Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328521;
	b=lFsEKbeIlllxDiHMf1qsIePHPSAu7FHdVCMfLQqM87W6AkTvtNvsSbpUulb1z3oEJ8St
	 Jqwdo7VDlFXPYtEiQZD6GaQdQgmeM/Ci37CtuU2uiBny/Kx/+hVpFzN6bqWwEj3IcLZuP
	 NboEV9ISC0yjbgjIhHFiXrQe2SLiYAvy3zVOtzuJNecCrupZNmyQs1zjy17sEl0hwKAvh
	 mNG82/EdWREHPafzEK5ZAS+Vxkw9PajssluYN7kV7B6pLKq8bl4kppFpjNyu6mEOhkKbZ
	 8RQ7TQg0VQq8mCxtNo+WBHY22v+Pu7Lo6aOsfmPaM8qxnra6VHKRrv0ofDZHqgvHG2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328521;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=r318oXUCaqs9EOhdUzbol8lQ3wHWO2SIYE9VBaHHDHM=;
	b=cN92heLnQZhSKBwYTi8WVEibLeMC9Lx4FH+R6iiLgmemytj9Pc2CfSfeqlFztVmKJmrI
	 CoUrLiTZvqwqZywpLmhfc6WwmgXJsndEL/t3cNvlnf8DMGjDUwWSnvF/htp0ZwQ8SM0Hx
	 s+bCknSj222O5fRkH4gD0PzQhYoJfqnPDmIDgMjqjBaeViKppRqqCqvlsdnp3+vVkAhCA
	 p/yHYp+z6ZTIzMfK165sQqH7HgP6+QQ3E2KLCsjtg9Ub4AZYWFp0arHAJ8FwbprwCNQCz
	 i0OP7ekfjSjNHWMa5yJ/Xy4Sw2GA919xyjL8branDoXM2BNUMZ5uscfgEBslzvvX/kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZqINrNi2;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D957606A324
	for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 09:55:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D957606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZqINrNi2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797328519;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=r318oXUCaqs9EOhdUzbol8lQ3wHWO2SIYE9VBaHHDHM=;
	b=ZqINrNi2xMrObmPy9uAxG5xU0zWY3T5f9Eisscy/oiL0wmOW9q+KA/6/LLCaku0D6lXygS
	WVC21qcB1leVPAwmbQlw3uBbW3ep5pVfjbha+9dlh64I9gtPQr1666ItYdJxukwU2v4iVz
	JQExZ8Errq08xpraLXL5C8KTXe9YWYU=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-502-mEwqv6BfMnC05CHjVmWpCA-1; Tue,
 15 Dec 2026 09:55:14 +0000
X-MC-Unique: mEwqv6BfMnC05CHjVmWpCA-1
X-Mimecast-MFC-AGG-ID: mEwqv6BfMnC05CHjVmWpCA_1797328512
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id C19E2195609D;
	Tue, 15 Dec 2026 09:55:11 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id C1529420;
	Tue, 15 Dec 2026 09:55:06 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: netdev-bot+sashiko@kernel.org
Cc: Petr Oros <poros@redhat.com>,
	netdev@vger.kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	shuah@kernel.org,
	rdunlap@infradead.org,
	jani.nikula@intel.com,
	vadim.fedorenko@linux.dev,
	arkadiusz.kubalewski@intel.com,
	jiri@resnulli.us,
	ivecera@redhat.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next v7 07/14] dpll: dpllsim: Add support to get/set priority on input pins
Date: Tue, 15 Dec 2026 10:54:49 +0100
Message-ID: <20261215095452.3030986-3-poros@redhat.com>
In-Reply-To: <179686146032.3148.9507926800455684344@kernel.org>
References: <20261207120849.1074905-8-poros@redhat.com> <179686146032.3148.9507926800455684344@kernel.org>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

On Thu, 10 Dec 2026 00:11:00 +0000, netdev-bot+sashiko@kernel.org wrote:
> This problem was not introduced here, but the new prio callbacks make
> it easier to reach, so I am raising it on this patch.

This is the finding from patch 1 once more, the dpll_device that two
built-in drivers with one clock id end up sharing. I answered it there.
It comes from the key of the DPLL core, and the clock_id devlink
parameter of zl3073x leads to the same lookup.

> How do you want to handle this? One option is to restrict DPLLSIM to
> being a module, which gives it a unique module pointer. Another is to
> have live refuse a clock_id the dpll core already knows about. Would
> either of those work for you, or did you have something else in mind?

Neither, for the reasons in the reply to patch 1. This patch stays as
it is.

