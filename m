Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328525;
	b=tO1Ml4C6MhfS3hq0lzLjhzX/f6MzydNyY8QPXndA9Z/Wrs0oKl/vqdA59YLeGbDYqytk
	 UJqFs5VazrSwB2V7PQebHAwT/gVdlT7zrV3WxuaA3Y4yTiWVO/vDJPW8ZSeipxJBaWMXt
	 kN/RnG3B5WLtnX5KrZRIjLmetrCP8mdTV8XmSrQWiioiXz7YIq93rEVNHa22SyFFacFGP
	 MCSoKtLJMt9BxCfwZEkoT2idyKlfULWpRqw1jfmlVidA5Sx+SwQjtKQn5yvlsmQ8bX//w
	 DTIn/5eFI5yGLJS5u+000ONLWF+/IthVvrWk5uAoEcBUlqZzHKmBccpewxMKskBWgHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328525;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=3cgtzLbEWakl7V3U8ehWvRL9Mfw3LH5pb9L89CJRGGQ=;
	b=4V5Ah/f54ruOcQD5Q6erN/3Iy6FcXi4xHKqFgMzc0JlvHdtBZkWGU12g8BoRFLsf3q2r
	 xKKczBn93hQYQZTqGEjWv7PuZnAoa39mK5CLKfjHePzPyUWA0StXvg4y7Zs4uC0KOlbko
	 HG0ezYHJmLvBZEP7zt7s5innasPaiEMgpBS5z7FVuH6MtZytKQb4TU0Byd7C3Z3HvBs15
	 qx/37o28ek0032/FhPblMmjN49l3z3anK0zXPYLeiDYLhzQjsDcS9b/7DRHwAVbDyVUcw
	 KDDAhdCHZR7okawEd0k7T14B7044IkwYUkbbBX/4lMyS59TOYW/zEUH4oMluWKu86ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Dw/oroj4";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E853E606A331
	for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 09:55:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E853E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Dw/oroj4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797328523;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3cgtzLbEWakl7V3U8ehWvRL9Mfw3LH5pb9L89CJRGGQ=;
	b=Dw/oroj4fOCiAT7WLr/+TUkBBpwWBMOxPcRiSfk2OMIp6bhbClZQHJYqfV0k0S2OHsge5p
	teCnxLCw3e1JnCh52ENkEUdfet3GAyrPVuzjEXZPs2PUisKz5+wYhFf5P60vy1YErZ6MBk
	SsT+rE9w5+8BfLKsnzf1Fp6SHtfqa8Y=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-22-NrQXF4cwNSW33DOUF9bW5w-1; Tue,
 15 Dec 2026 09:55:19 +0000
X-MC-Unique: NrQXF4cwNSW33DOUF9bW5w-1
X-Mimecast-MFC-AGG-ID: NrQXF4cwNSW33DOUF9bW5w_1797328517
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 9096519560B3;
	Tue, 15 Dec 2026 09:55:16 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 27D9F421;
	Tue, 15 Dec 2026 09:55:11 +0000 (UTC)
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
Subject: Re: [PATCH net-next v7 13/14] selftests: dpll: add concurrency stress tests
Date: Tue, 15 Dec 2026 10:54:50 +0100
Message-ID: <20261215095452.3030986-4-poros@redhat.com>
In-Reply-To: <179686146381.3148.4397975251465755465@kernel.org>
References: <20261207120849.1074905-14-poros@redhat.com> <179686146381.3148.4397975251465755465@kernel.org>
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

On Thu, 10 Dec 2026 00:11:03 +0000, netdev-bot+sashiko@kernel.org wrote:
> Could this sweep remove a dpllsim device that belongs to someone else?
>
> delete_worker_devices() deletes every $STRESS_DEV_PREFIX<base + i>, for i
> in 1..STRESS_WORKER_ITERATIONS, by name alone. The only ownership check is
> worker_names_free(), and the parent runs it once, before the fork.

Only one that sits under a name out of the range the run reserved for
its workers. The names are st<clock-id>, the clock ids come from an
allocator that starts at 96000 + RANDOM, the range is checked to be
free before the fork, and the lock in /run keeps a second run of these
tests out. Something that creates exactly such a name while the test
runs is using the names of the test. The netdevsim tests do not guard
against that either, ethtool-common.sh removes netdevsim$NSIM_ID in its
cleanup, with NSIM_ID=$((RANDOM % 1024)) and no check of who created
the device.

> Would it work to sweep only the workers that failed or were killed? Another
> option is to have each worker report back the names it created and could
> not remove.

The sweep is there for the worker that was killed, and that one cannot
report anything, its devices can only be found by name. Sweeping only
the workers that failed would keep exactly that removal by name, so the
question stays the same. No change here.

> The workers are jobs of this shell, and cleanup() already uses jobs -p.
> Would signalling them by jobspec (kill %N) close the window instead of
> narrowing it?

This is the window the comment above pid_running() and the changelog
describe. The kernel hands out pids in a cycle, so a pid reused between
two adjacent shell commands takes a wrap of the whole pid space in that
time. I leave it as it is.

