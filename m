Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321201;
	b=HoguxTTHWQ5PRUtJT1tqcS4y+mSkhGCIzWDJgk/2GSzMrRj/N4vW0PwgXsOJSt5VkHdc
	 /C8QXXOeAgRcrBk7v+t4qXPmV1+t4bMzx6G5QfgIMWW+hlm0KzvQqtjW9T05fAsZvBpgj
	 36xn+F0iWCSKEYuBifxdpsvXygw+kAjf8N7q08NshTZBxwx46JwWuj/FtE5LqI9g/k/Ra
	 kAwGHuo9+3PJwVlARnmzAg/XLt+cJKuDM/KbYKpwNjLuu3hWoV7dWnlB1w7T3G2d5QQZP
	 S6dIKj+BXO1n6bybKZWmFdRFKx1jWU1LCChAxpn9e/TJimUCQtn/spMiaN9OqmyFkKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321201;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=JsamnA/93blXE9WwVMiDld/Gnc8IqSippdWCKXdRBKE=;
	b=dyyCnWobl41tfeTroThsQtuspoG8N8iJ3ln2Alxl8LvKOve9wh8GQoHsHo1Whcs1RRw+
	 5Zt5sC8cx9ZnSinf9PG1nYHsPwDFAtnQOUK/ARhOiCtDTzYX4T903tLDyfmNZxIyhTnSl
	 SjQNXUr5HPOw/tToKR7QKa9FrDY22VQL85yB9A6YGjNMpkeTn0K6kFDhC7K7ckhtwjNOQ
	 iy7sPZH7UJaWVixKCqSV9qfWlNY1SYCvtVQmA0gRJMZRnpZFlUAsCFp2W9KJhS3edp4mb
	 8175HIMgzM5fZO3JNEYY8LfmBEwxAti4RkZFj6Icv50SvdTyb3au0bmooGOOfe6QjEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ayofyiRv;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7569606A322
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 18:06:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7569606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ayofyiRv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796321201;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=JsamnA/93blXE9WwVMiDld/Gnc8IqSippdWCKXdRBKE=;
	b=ayofyiRvoPNsitDza5kDubcZ4tRwEVznNOiG+bGiJfxHxws8LUwNdHoEOYj3Yh2HWEAI7H
	b8RLj5m2k4c6svKcQjnIKmeovsqF1jx7o7D8bP9EcE+n7dVACn4SiD9m/H/b+4qvnw2Ex1
	3ngiGYxL1oRYvOXyG3hGd1oUBx2ZXxM=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-106-mZBX9BIAPt6KRZIGOrryqA-1; Thu,
 3 Dec 2026 18:06:36 +0000
X-MC-Unique: mZBX9BIAPt6KRZIGOrryqA-1
X-Mimecast-MFC-AGG-ID: mZBX9BIAPt6KRZIGOrryqA_1796321194
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id B449B18FE25B;
	Thu,  3 Dec 2026 18:06:33 +0000 (UTC)
Received: from ivecera-thinkpadp16vgen1.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 3E24D3002D0F;
	Thu,  3 Dec 2026 18:06:29 +0000 (UTC)
From: Ivan Vecera <ivecera@redhat.com>
To: netdev@vger.kernel.org
Cc: Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Min Li <min.li@microchip.com>,
	Vadim Fedorenko <vadim.fedorenko@linux.dev>,
	Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
	linux-doc@vger.kernel.org
Subject: [PATCH net-next 0/3] dpll: zl3073x: add device reset via devlink reload
Date: Thu,  3 Dec 2026 19:06:24 +0100
Message-ID: <20261203180627.215256-1-ivecera@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

The ZL3073x chips can reboot the firmware and reload the whole
configuration from flash. This series exposes this full device reset
through the devlink 'fw_activate' reload action. As the reset affects
the whole chip, devlink is used rather than the per-DPLL netlink
interface.

Patch 1 factors the HW register sequence used by
zl3073x_flash_mode_leave() to reset the device CPU into a reusable
helper. Patch 2 makes the driver fetch the device state on every start,
as a reset changes it. Patch 3 adds the 'fw_activate' reload action and
documents the supported reload actions.

Ivan Vecera (3):
  dpll: zl3073x: factor device CPU reset into a helper
  dpll: zl3073x: always fetch device state on start
  dpll: zl3073x: add device reset via devlink reload

 Documentation/networking/devlink/zl3073x.rst | 25 ++++++
 drivers/dpll/zl3073x/core.c                  | 91 +++++++++++++++-----
 drivers/dpll/zl3073x/core.h                  |  8 +-
 drivers/dpll/zl3073x/devlink.c               | 81 ++++++++++++-----
 drivers/dpll/zl3073x/flash.c                 | 79 ++++-------------
 5 files changed, 172 insertions(+), 112 deletions(-)


base-commit: fe4597b13a535ebf999053d2ed9993ec534be192
-- 
2.56.1

