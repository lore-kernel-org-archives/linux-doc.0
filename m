Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363862;
	b=YhG7O4Ox3hbUMNjo8fQGANsmvKlv+6KLQrjW8fm0x+/cPNfm5iiS8k6cAnWDeysyy9MQ
	 hZXxIfzLYPHOAJxsRiKLW3QcPYNEg4ODOUTiOgdZs+oWxQKGBojk8J2Aw4wmscDR9tIp7
	 yn8vMAwaIzDTTGbONAyDiSRk0A0XuGk98eSSX2doVLbXTGXostxnzLUb9C2Y6X7XBOqvd
	 n8j6W5RZJeQjQDPsaJ8+0jyEOnJBHmxl/rcwC2/Dsx/FDD/QLwrTBpxX4xxdnZEZtTBt/
	 eoHBhHyuEOz2zT0nItpTqVKWeeDDnApuFhpLtg2TJK8h06h5ywNUqF+GfK6XK1mwWpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=tQ0HnBPPYjS2BnJ47Tfh65TaFYni/teGTAbC5AGuA/A=;
	b=IwgU16e3WdwhjDwP87XYHUHYNR8T5YDrmmpAGOyycCcXMb9Eqy9lZomfbtaEcL7weuFO
	 XSJH1l4AAlAzj1lLvBGDydOS96bJs2p3Ntpcwo2jbZYMF71qO7tzPRn6Zctgyt/9yy1Au
	 k5ROpXLazLJylKQ67T1KrkxtcUrRSB7UbOaQ3okM3iRyFZGM3a1wvNj4S/WM7CWVyR1Jo
	 gOOaSWeVDPZ61akyPOSUXh6LPmPrUZUIXN2hNoantHa+slByvReJ33adDah9J+V+6Yp8v
	 XEity7aJ0bz2DtcapjsyoWlalt/9ds8CaEWY4bOhmZlArsm77sb57GIK3xMLe5/umpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=dSc9w0kt;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 867FB606A324
	for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 19:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 867FB606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=dSc9w0kt
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc36889656so8768305e9.0
        for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 11:44:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797363860; x=1797968660; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tQ0HnBPPYjS2BnJ47Tfh65TaFYni/teGTAbC5AGuA/A=;
        b=dSc9w0ktzbPunTM6LXoicoc+AItVxd1YHTBhABkf+Zx9soDPYeadNQS0/7a9j4o7cX
         qwej7jj/Imiub00rm49gQ+QiQJTduXZavrGOTL90NUiG1t09t+8KTNAq7XzUpZPwzHcl
         YVkqDiMoOmP19bHSJWQvmTtqTu9xz9wGXW0xQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363860; x=1797968660;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tQ0HnBPPYjS2BnJ47Tfh65TaFYni/teGTAbC5AGuA/A=;
        b=HIMZBd+6hTmYUH8FSGhjQO6c4luCVKqlw4Bp7fiMdYLakfF6DYDqUhb5tPpwfjiS9W
         Rc7zZqnvTCxExbyCNMTe7rTNOuA3SfSqNCPkr81P+/WzFodNgwZ64d3htWNRn02XVfh6
         VspCsiZoY1xg/FHfhbWJ0LD87/X0qskFyZWYCLVht1hXt2vQ+3zYEkos54wcecQ93Bgn
         3StE1XJXmf+7nbsiOCTKle4I/deUxsY9014O12m/6czI4CSwq3U4VQ2q5KhtnMYUw/Iv
         gedZjr6pX/Bq9m0jmEcZtF28Fwrfs91latwltmj4zg6YTWrTBvUsHR9KuTo57BoC8S2S
         m8wg==
X-Forwarded-Encrypted: i=1; AL+hErFMzhEMAg/6MQtnexFrRtRzTqPgPppiLtCONcL/xikZapLK8Afub784SyjDh2MmciStwy9FWzLZXNk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsxVA0IF7ltVXuOYz9dRJmu+QCzZcgaTTlIQC0T2taQTpo+6Kd
	pzWAPwMislfkl8ei3zl1ZRNRQVU6Z6WQyTSjx1r0dq07Mztjte0AeWDnF4uMmoA0a+o=
X-Gm-Gg: AZFdTZfTOmYZJgAsH+QhUoTkv6Rb9AT3E8Bz2+leoGP0CxpjBwp04jIrzoFuH061rK0
	A8L8q+8iCoWeqDUSnGlXh2JOVN6KFfgfZTxmkmkvl1iBHjwMUUpRnfGXAfxIoOyeMHb5trGB9mo
	KALVW6x9ChrSQ+YH0tUuqjdDaEEGujWVCNbPq7ykc4byJGtetA58fXdrqnzETYIB78BAgMrxFKp
	8/Ix6qVs6Hi49pZNWLVrAKvUo+mRU/Vp/2/ePjZr5TtvdnlgwPOhjFskhG42VXzevJw3ZQIRME8
	bpTzlhONNtU82PL5xOxRoKsEELEENMs09hDkFxzUwdXT2cZlJ/vWletBZPUO5re28GnS+gWMCzK
	mxk6SvQQaaM141TxR0UwaKQ1u4OkllgTP08QcUtPNH075R/qKHW6eV2fgnDTJFxQfZBzQtnlyVu
	fcWIycwhfv0cXojyvSFfiAuO2uPRJC7q/DsQnMKULKalK3IidpNZWb/4sJSD7+mZnHOD7CrE1Cu
	XmShO9J7NG4nCahLAP/G+BGrj70H1hjRAkUedaEM6FpVZ52RuvkBJPKzTtCWkctxPfPB2dO5V2L
	xQab2QxEbFE4PnsI4JJtcESP/fynwgsbVrpXJ8Me1yPW7pu5905Ki9pKDTUc0DwwkVX8EBORahh
	xB2z7P/tHfMklGQYYTLY8bK66B98ZTDM4eRQtK1jz2nziWGavFaGWEhtJmir08g5aerlvzdg9lN
	lxJrJniqBjG8ODYkOcrUbPWH0SU5ZwrjF7d+KyiHcvD5P2tYG3jG6Yn/66+5oBRT0lRmKmYxJCJ
	+15IV/uh63wNcwhw+DOqXZSokjmdYaXqEC0InAabtc=
X-Received: by 2002:a05:600c:1c29:b0:4bd:906b:7e12 with SMTP id 5b1f17b1804b1-4bd936b1f01mr348675e9.21.1797363859959;
        Tue, 15 Dec 2026 11:44:19 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9287041fsm9735505e9.1.2026.12.15.11.44.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:44:19 -0800 (PST)
Date: Tue, 15 Dec 2026 19:44:17 +0000
Message-ID: <cover.1797363782.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH net-next v3 0/4] netconsole: give the console of each target a
 unique name
To: Breno Leitao <leitao@debian.org>,
    Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    Willem de Bruijn <willemb@google.com>,
    Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Gustavo Luiz Duarte <gustavold@gmail.com>,
    Simon Horman <horms@kernel.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-kselftest@vger.kernel.org,
    netdev@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    pmladek@suse.com,
    john.ogness@linutronix.de,
    printk@lists.linux.dev,
    kernel-team@meta.com,
    Andy Shevchenko <andriy.shevchenko@intel.com>,
    sashiko-bot@kernel.org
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

0d97bae9abbe ("netconsole: register one console per target") calls the
console of a target netcons_<target name>, but only 15 characters of
that fit and a target made through configfs always has index 0, so
targets whose names start with the same seven characters all register
a console with the same name and index. At the moment that only means
that /proc/consoles can't tell them apart, but with the per-console
loglevel series [0] applied on top, the second such target fails to get
its directory in /sys/class/console, and the replay trigger planned for
netconsole [1] would go by the same names.

Patch 1 leaves the target name out of the console name, as Gustavo
suggested. Every console is called netcons_ and takes its index from an
IDA which all targets share, so the consoles are netcons_0, netcons_1
and so on.

Patch 2 adds a read-only console_name attribute to each target, since
the console of a target can then no longer be guessed from the name of
the target, and patch 3 documents it.

Patch 4 adds a selftest which enables two targets and checks that
/proc/consoles lists the console of each of them once. Breno, this no
longer keeps the names you chose in 0d97bae9abbe, so please do tell me if
you'd rather keep the target name in them.

This is based on net-next, since 0d97bae9abbe isn't in mainline yet.

v3:

- Call every console netcons_ and take its index from an IDA shared by
  all targets, instead of looking for a free index for each console
  name (Gustavo)
- Add console_name to configfs and document it (Gustavo)
- Make the selftest find the console of each target through
  console_name
- Exit the selftest with EXIT_STATUS, since shellcheck warns about
  ksft_pass (Willem)

v2:

- Find the index in a single pass over the targets, and fail mkdir with
  -ENOSPC once a console name has no index left (Sashiko)
- Use Link: tags for the references in patch 1 (Andy)

v2: https://lore.kernel.org/r/cover.1796594604.git.chris@chrisdown.name
v1: https://lore.kernel.org/r/cover.1796410817.git.chris@chrisdown.name

[0]: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.1764272407.git.chris@chrisdown.name
[1]: https://lore.kernel.org/r/at84qygscue8crQi@gmail.com

Chris Down (4):
  netconsole: give the console of each target a unique name
  netconsole: show the console of a target in configfs
  docs: netconsole: document console_name
  selftests: netconsole: check that targets get distinct console names

 Documentation/networking/netconsole.rst       |  8 +++
 drivers/net/netconsole.c                      | 42 ++++++++++-----
 .../selftests/drivers/net/netconsole/Makefile |  1 +
 .../net/netconsole/netcons_console_name.sh    | 54 +++++++++++++++++++
 4 files changed, 92 insertions(+), 13 deletions(-)
 create mode 100755 tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh


base-commit: 078098e3d3c79b629bcc59bec0ee7f3f260b4d93
-- 
2.56.1

