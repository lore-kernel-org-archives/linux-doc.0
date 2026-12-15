Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328530;
	b=sP0alpSrYvCnSfwqhQB/4Q1qJa22VwdSgTmYvtQPYi+3PM6c76xW3uUOMwcKW27OCyko
	 tz1VlY9KLsi+pvFwYUv7QW4N1DmLAVBGB3SE+lv+LQ3GiaxhUBQycpxQYuYHEeBUrcSPh
	 lmOXRelO3EhfjBnlEh8ajLdkAQ3HYnc05XoPROtqY5vMxzo4ha4ZUJBwswc8xasvJQGmY
	 KBo1aKlF90+/x/FS4CxmmwTBWM6e7JzOtzcZOKiYLa6yOjML0CPIsNkTXZ44xbktkCtcW
	 LzM3tro1kpmT7whj+YkD/icphRXWVSmaLxJV1vhlg8NxR2tBYUOthfzO+0h9dyuzmLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328530;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=hOizo0wwPt/kENOt81XuBpFsXH1tt7RA9Ns17kPOTGE=;
	b=OZtWfHTTnG6JR25+KOcED7znuec9VPmRrhA+mcqb8fXrdbZttPd65J4pkXjJVK9JZuzc
	 p7fj/muKLJ6Diptogx8nEJPJm2FVgm3thoPUFYcZfG+xunXD+0Nqjj1L0iC9YV/XxMOmU
	 e3xkfJnXf4OSPGN6+g0Dtiv7VBbKbySSHUsPkIJiBUS09zvsWa3FmHTPcCXDdpmAW1rDd
	 dvNWlWtT/i6wNnTKvZVycTyYnyMWU4jj8sHA5WY1sLgotdHjcEiUj+nW2slbtsTDQ8nqa
	 EWSZ9E1icwipykHZs9P4rfrC5BAJolCyanP0AeQL6ESzPAM4v7JBcF3Xa5up+Oyrwag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=C40nKs0u;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C97606A327
	for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 09:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58C97606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=C40nKs0u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797328529;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hOizo0wwPt/kENOt81XuBpFsXH1tt7RA9Ns17kPOTGE=;
	b=C40nKs0u+zQgm4Iy7zB/Iyl/3wAC0PlbQvT+ZGqduS1uFmda/AM6njGtUFe0s+8l/FXr7d
	vemHx3zG7EYRSiiJtVY3CLokV4MZzLskzboaAFPDiJj6xXWgaUJtXDp5qEJ89nyqbJChKj
	8mIi95uTg1ohoU43kw0fG88jqD0Alcg=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-344-tSB7rURWNMmsVOdr7q13nA-1; Tue,
 15 Dec 2026 09:55:23 +0000
X-MC-Unique: tSB7rURWNMmsVOdr7q13nA-1
X-Mimecast-MFC-AGG-ID: tSB7rURWNMmsVOdr7q13nA_1797328521
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 5DB14195C5BC;
	Tue, 15 Dec 2026 09:55:21 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id EC68D428;
	Tue, 15 Dec 2026 09:55:16 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: Willem de Bruijn <willemb@google.com>
Cc: Petr Oros <poros@redhat.com>,
	netdev@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Shuah Khan <shuah@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Jani Nikula <jani.nikula@intel.com>,
	Vadim Fedorenko <vadim.fedorenko@linux.dev>,
	Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Ivan Vecera <ivecera@redhat.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next v7 00/14] dpll: add a simulated DPLL device driver
Date: Tue, 15 Dec 2026 10:54:51 +0100
Message-ID: <20261215095452.3030986-5-poros@redhat.com>
In-Reply-To: <willemb.22ba7af449c65@google.com>
References: <20261207120849.1074905-1-poros@redhat.com> <willemb.22ba7af449c65@google.com>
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

On Mon, 14 Dec 2026 19:55:52 -0500, Willem de Bruijn wrote:
> Please address or rebut Sashiko's unanswered findings, in
> particular the High-severity built-in device collision in
> dpll_device_get() (patch 1/14), the THIS_MODULE dpll_priv type confusion
> (patch 7/14), and the configfs cleanup races in patches 2/14 and 13/14.

They are answered now, each in reply to its review mail.

The findings on patches 1 and 7 are one, two built-in drivers with the
same clock id share a dpll_device. I ran it and it does happen. It
comes from the key of the DPLL core though, and a clock id set by
userspace is in the tree already, zl3073x has a devlink parameter for
it. It needs root writing the clock id of another device on purpose. I
would leave the series as it is.

The two in the selftests are windows I keep. On patch 2 the order the
review suggests has a window of its own, in which a signal leaves a
device of the run behind, I tried both orders. On patch 13 the removal
by name is there for a killed worker, which cannot report what it
created.

> Has this series received feedback from DPLL maintainers yet?

Yes. Jiri Pirko asked on v1 why configfs and not debugfs, and gave an
Acked-by for the set on v2 [1]. Ivan Vecera reviewed v2, v3 and v5, and
over those versions every patch got his Reviewed-by. I dropped the tags
again from each patch that the AI review rounds changed afterwards, so
v7 carries only his Reviewed-by on patches 5, 7 and 9. Vadim and
Arkadiusz have not commented so far.

[1] https://lore.kernel.org/netdev/au3HhHt5LD5scvn1@FV6GYCPJ69/

