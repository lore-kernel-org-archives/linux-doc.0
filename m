Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407489;
	b=gvF7uo9L0fftBwZP1ZVZlPKbc6/1QuMQdP5jXlPaOgU93PYh12mu75apGlOZBR0Mk+Y3
	 rw1SYnwE25Jknt9wsnzr8zoQLijx0zO8y8bzky8FNgFodZe1X3fjRh/JkNw6Fsb+uBpQc
	 z0igCQ6u8c6KGk7W/Y4Nty0Q2XK0r7VPgQtVB0FnEohAYymrV+vOcXo8XVCHDPyRvLk8e
	 M0+smvEskJWripqg+UzuFnflw6AfyIwvfv5dbHxkpLo2kpX7zZIScjkY9Kn6U70ggT7a7
	 uVYRJ/2qjcIU2oXXXha70uJ6NnWYV1dhPKWqLzq7tghIamHrQ4D/snnPa8M6DeYYEcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407489;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=8S9TFxrXFtMuvwFmotKY2hLFoGfH8XHwJ2ynRK7N+9c=;
	b=RN4+ks4jXD1YRia18K3Ps7CzJInPz+6R9z8XnQQyGylHHwUS0Qu0IZSc5PeDIHH+G5n4
	 vqOgV4Ubwo7/G+iZmcPCXwLMH5VQVpKWIVIF3x+absJhp204xKma6Ob0cfY/oCeJ7e+yD
	 G/pcGLVpiCK0EfqE+59o2in5wiErB4MvERPLFaX8eoTenqpl0e1NZlDw2QQCtoT9nOYED
	 Bf/TZW6OHnlepK5NQQHIUhO/mn5hC6zgPxKjz0z4ykwlkV0JiG9TAKoBy5u8J0y76igzL
	 o8ZXrx6D3UDahbSQhMpQu+WoQcoR77XX1d5cm3CuXULAtRPD8lD8Oyqn70LZIduIn4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OISofZGl;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AFBB606A31D
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 07:51:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AFBB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OISofZGl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797407487;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8S9TFxrXFtMuvwFmotKY2hLFoGfH8XHwJ2ynRK7N+9c=;
	b=OISofZGlGioDDPO3u/So2Or4r440j2dwPSGgrX+jRoqejanVyMsouLm0ChH2EA7Y2EEf5Q
	A8nuz32PzkNEdBqp8Xkm+EYwVS/BLjokuyGsVg+gok6Q9KjbfYmyFqhtTaM22k9pN00x34
	TWULEzj6x0OkfvqSEIENSDcfhz2fhZU=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-444-bPA6WVo7Nm2zOlyKG16uXw-1; Wed,
 16 Dec 2026 07:51:21 +0000
X-MC-Unique: bPA6WVo7Nm2zOlyKG16uXw-1
X-Mimecast-MFC-AGG-ID: bPA6WVo7Nm2zOlyKG16uXw_1797407479
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A59871956088;
	Wed, 16 Dec 2026 07:51:18 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 510C8180034C;
	Wed, 16 Dec 2026 07:51:13 +0000 (UTC)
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
Date: Wed, 16 Dec 2026 08:51:06 +0100
Message-ID: <20261216075109.3546801-1-poros@redhat.com>
In-Reply-To: <willemb.29c24fa1ebc7f@google.com>
References: <20261207120849.1074905-1-poros@redhat.com> <willemb.22ba7af449c65@google.com> <20261215095452.3030986-5-poros@redhat.com> <willemb.29c24fa1ebc7f@google.com>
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

On Tue, 15 Dec 2026 20:32:58 -0500, Willem de Bruijn wrote:
> The only concern with this is that until now this requires two hardware
> devices, while this series opens it up to pure software. And with that
> no doubt to syzkaller reports.

Agreed, that is the part that changes. With this series alone it still
takes one hardware device. Two dpllsim instances cannot share a clock
id, the second live write fails with EEXIST, and every other DPLL
driver in the tree needs its hardware. It turns into pure software with
the netdevsim support of the follow-up series, which is the combination
I ran.

> I'm not opposed to a small follow-up to avoid a full respin just for this.
> WDYT?

A follow-up works for me, thank you. I will send the "depends on m"
line for dpllsim as soon as the series is in, so that it is there
before the netdevsim patches.

