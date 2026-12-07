Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629888;
	b=wIousAHaMGma3XjNm7U9TmgDM9lUOJ4ww8jleVsqarToqTIUCynrKqlrLsyl97tqiC7P
	 D0yYhpqYV9BUHIIu92QT7LsJAE1ZcomRyg/VaGylQYlINsaQCwhjaQP7FQ3NRAzbZA0Zv
	 A7bPzAYZ3DrSvJyRR7Zv4qeMO9vCzrgY0gqWpLCLjCeY45IieB5KSwnL3MQPcjFBDMs2S
	 WBRfkvMKk1GISHanU6K3voobDmZFRmtchICnzLr/UmOfVJz7jEvnE973/S/vNOteN8BAG
	 07c4Y4FdtrtCF+bmGNZjYkQZaqf3vjfoUXU7OKZKriUbyoCnCGsTVCxU+fRtiyUX0+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629888;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=Q8svqpqPr8bxHx1idxYow6cEjsqt26ul0as5Zm4CltA=;
	b=nyN+OW3cNNoHmGvWRRWB8ma04vPR4rZOpKvLSG2M4Um9mO2zWaHwg3/g/xan3QkEdd+0
	 GiSmNITdH7/WuwM6OJfJJ0lRD/w1l4vTDHncrvq9MIXOtZpnoYgGW+8IhiaxbpP2voBO1
	 wSFI8QK9Qyr54r3bzx5+3QdFbKJi5hobd79R7D9gXRDFcDSFbfdhiN/3tAkg+0JUCAW2f
	 EBZzILauWW+CtqGGKq3jzgkrWE6Jhl79+cMiEzeoqg6E++D0U33k/7MBvl645crzwOrU3
	 sMpE8UcC/mYAQSY4GY4yi1OuqXlRyqOAmQjxItGA9Z5T4wQ3bx6hA/bgOfuB6c5tE6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WOgfcGoX;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C12BA606A330
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 07:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C12BA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WOgfcGoX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796629887;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Q8svqpqPr8bxHx1idxYow6cEjsqt26ul0as5Zm4CltA=;
	b=WOgfcGoXOI3JC8/kjydQRLXWfU9dth05477NuOR7+8DLFF4KlEzkxzPU7cBu2t1gNw7cBq
	3Gt3pOvvXmPM1FLmvi790z4mrKNdD57U3/M7cpIkxLIZmdFaf7bpVisdgZklfpu2JMEg/C
	7RdsV9SsHUUTupVZzgVyHgRS9cUbYts=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-595-rSP-9zDHOjWH37JFQZTiKQ-1; Mon,
 7 Dec 2026 07:51:21 +0000
X-MC-Unique: rSP-9zDHOjWH37JFQZTiKQ-1
X-Mimecast-MFC-AGG-ID: rSP-9zDHOjWH37JFQZTiKQ_1796629879
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 8F1A71955DC0;
	Mon,  7 Dec 2026 07:51:18 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 8AFF218011F0;
	Mon,  7 Dec 2026 07:51:12 +0000 (UTC)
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
Subject: Re: [PATCH net-next v6 02/14] selftests: dpll: add test library and device lifecycle tests
Date: Mon,  7 Dec 2026 08:51:00 +0100
Message-ID: <20261207075109.961071-1-poros@redhat.com>
In-Reply-To: <179631216428.3146.5011387728926987110@kernel.org>
References: <20261202153223.2725780-3-poros@redhat.com> <179631216428.3146.5011387728926987110@kernel.org>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

Thank you for the review. On the record of the last created device you
are right. dpllsim_delete_device() left the name in
DPLLSIM_CREATED_NAME, so the cleanup handler of a script could remove a
directory someone else had created under the name of a device the run
removed long before. In v7 the name is dropped once
dpllsim_delete_device() reports the device deleted, whether it removed
it or found it gone already. That also covers the early returns of
dpllsim_create_device(), there is no name of a removed device left for
them to keep. A device that could not be removed keeps its name, so
that the cleanup handler tries again.

On the run directory v7 takes both of your suggestions. An existing
directory that is a symlink or belongs to another user is refused, and
so is a symlink in place of the lock file, the script skips. The lock
file is opened for appending, so nothing is truncated should the name
lead elsewhere.

The header of the stress script no longer points at descriptions the
tests do not have.

