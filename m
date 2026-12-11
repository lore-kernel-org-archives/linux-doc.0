Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955791;
	b=L18X+uPKvP75qrTE8+/JjzvClAkcL5bhZV/77522RvGhqNScPXc9cGLwFTJc7r7Uw/pa
	 RcjKl4YLtvuSpXQmLW7SKJmt27Tg2RkHiGj2EBfQaacxfRmZNw3XubeKKUmR3/EPND0gx
	 RtU1sDHbMUA9UgrIdqixrF6h9whC8+75nFEPr5XKr9DHC+9VAqxMPJ+9aFu0eGKU8aw16
	 eBgUG+Fz19W9akAYKq9P12c60JPD3+5wqWGb26d9obUFcB/C6XJcubRniMVI4EKeV5bbp
	 PXEwkq/NXBCLoesGfRPErzI0jleHmslzpAiKWl1XIK01rCfOHy1SsOxu2f/nw3jSFaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=EGITtWXn19dJvxOdc434WvbZxLXO5LL71umItyW/AqE=;
	b=Nc/hPs6HnoH6C5x6iNmZ4wtOD67rt6wjfn2TWtVSX28S21a59ib5eJAxoMl3/haW4opj
	 ydGRoHvZHUM8pizoRN6JtRc9BVn/TCD9WHXqzun2JBNOSd2P8Ve9ndutlekB8c/CjBxVM
	 JYF9EMdbgVdQ7BTvkTmINEMDrwPnY1pdVaUDxj5Xp9fDZcPeVg4YJX+Tb9E9xP4k67dBD
	 97LI2hJKPtvfZo3gMjW3c6oJJAvTZDljKpU1ZTCUCTAKLSlEyTAKTIlKI1KbP4bookaqI
	 GLEiCJnYMNchy0wDnTHx+kzdirVsJYo0px94EB7yCmpQdU2G40cfW9PO/N7x6Mfk6Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cu7X0+xl;
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30612606A325
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 02:23:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30612606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cu7X0+xl
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-923c0d7e5edso3495866d6.0
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 18:23:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796955790; x=1797560590; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EGITtWXn19dJvxOdc434WvbZxLXO5LL71umItyW/AqE=;
        b=cu7X0+xlKJ4ILbGR9RdnSNal3f1TvGJ73/xzS8rVjYyGm3y3VHF1VZIrC7b8Z5iZqp
         dOrn0uwL/9hR6l8eBXVUNgnNEjdDK2xHcKGhigEIpYdMhDS848dXe0+HsxAdMoN/Gxzj
         qckcZQv3C7iGiFF/HII0UNFiD4c3eTwHISl8Q+noFmOD+iQhsuKIU1dapSiT360uCFN0
         W0+qkcURmklfyP4tPu+P5sLkNUIwC/vjo8XLD+4x45MHFAfm17GRv7Cpm2PA/L7mTQU1
         P0Sk49zxYy77vwUpKVoy0qFPw0nTJPwT8aZ/jAj88vZhS5aQAouJfy6LRd/sm2W0rXOH
         Cx6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796955790; x=1797560590;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EGITtWXn19dJvxOdc434WvbZxLXO5LL71umItyW/AqE=;
        b=X+F0ZVLMaXycgGcSWmgvpgpJKeUrHinui8caPBiKrq+Wmo+Ut89c6078MK1e5dMn9c
         4a1w6EStGPxcYRjDwW0J1lWeOm1ZVFOdoiWiPCrcq13c0/ox5LZJs+7YrkGRA6uIU2i/
         MLXHAv1FCUiZfmqAzrRMXE6LcTy5F0liOpa8PgFZnYahYTrvRLAKzZ2NIz70nyUzOPhd
         qMGq75O828k2MhMrAoeGFywcbodjUdsSt/hqzDrsdub7VhvKvS24drYz9w9dbllnQlty
         N60+FL+vZjw7zZuObdAmMdqqGm4CnlkUWh7BOnJktqq9C1MOf1U4b/43ebQSOApneJED
         TD7Q==
X-Forwarded-Encrypted: i=1; AL+hErEJQwPgJAi0dr/7WWV1eV+Glf3FBRiu0NU0TqbUkHjFXuHtZ3gHB98y01r83j0eQQXWbm65T30cIOg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZtM7dInQWkHPUJpf/sdRc0O7sYn/T+Ao0li3X/9YtR0bemxgn
	rlVXKuBUramGQno/2nOvfZUeeZ2bj/59J8w9PjbD9C/h2NLJ0zuBnS2BjS6H/921OMvUn0Y7qON
	pjIA1EUxAvg==
X-Received: from qknrk3.prod.google.com ([2002:a05:620a:9003:b0:947:82e7:f23b])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:3949:b0:93f:5ac:14a0
 with SMTP id af79cd13be357-94ae6df54e4mr166529085a.67.1796955789996; Thu, 10
 Dec 2026 18:23:09 -0800 (PST)
Date: Thu, 10 Dec 2026 21:23:09 -0500
In-Reply-To: <CH0PR02MB78676D7838C3E2A07F368780834B2@CH0PR02MB7867.namprd02.prod.outlook.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202-s2500-mac-phy-support-v13-15-a2908fad2693@onsemi.com>
 <179631999583.3146.12032673410320909910@kernel.org> <CH0PR02MB78676D7838C3E2A07F368780834B2@CH0PR02MB7867.namprd02.prod.outlook.com>
Message-ID: <willemb.1aa76eaa374e4@google.com>
Subject: RE: [PATCH net-next v13 15/15] net: ethernet: onsemi: s2500: Add
 driver support for S2500
From: Willem de Bruijn <willemb@google.com>
To: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>, 
	"netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
Cc: "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net" <davem@davemloft.net>, 
	"kuba@kernel.org" <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>, "robh@kernel.org" <robh@kernel.org>, 
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "conor+dt@kernel.org" <conor+dt@kernel.org>, 
	"parthiban.veerasooran@microchip.com" <parthiban.veerasooran@microchip.com>, "horms@kernel.org" <horms@kernel.org>, 
	"corbet@lwn.net" <corbet@lwn.net>, "skhan@linuxfoundation.org" <skhan@linuxfoundation.org>, 
	"rdunlap@infradead.org" <rdunlap@infradead.org>, 
	"richardcochran@gmail.com" <richardcochran@gmail.com>, "andrew@lunn.ch" <andrew@lunn.ch>, 
	"hkallweit1@gmail.com" <hkallweit1@gmail.com>, "linux@armlinux.org.uk" <linux@armlinux.org.uk>, 
	"edumazet@kernel.org" <edumazet@kernel.org>, 
	"piergiorgio.beruto@gmail.com" <piergiorgio.beruto@gmail.com>, "willemb@google.com" <willemb@google.com>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>, 
	"jerry.ray@microchip.com" <jerry.ray@microchip.com>, 
	"ciprian.regus@analog.com" <ciprian.regus@analog.com>
Content-Type: text/plain; charset="utf-8"

Selvamani Rajagopal wrote:
> > -----Original Message-----
> > From: netdev-bot+sashiko@kernel.org <netdev-bot+sashiko@kernel.org>
> > Sent: Thursday, December 3, 2026 9:47 AM
> > Subject: Re: [PATCH net-next v13 15/15] net: ethernet: onsemi: s2500: Add driver
> > support for S2500
> > 
> > > +
> > > + ret = s2500_set_mac_filter(ndev, addr->sa_data);
> > > + if (ret)
> > > + return ret;
> > 
> > [Severity: Medium]
> > What happens to unicast receive if one of the writes in
> > s2500_write_filter() fails here?
> 
> 
> The error is returned to the caller. Recovery requires further SPI transactions, 
> which may also fail, so we would prefer to keep the current implementation..

Not sure if too paranoid, but seemingly easy mitigation:

This holds only if the SPI bus has permanently failed, not for the
transient -EPROTO echo-mismatch case that oa_tc6_check_ctrl_write_reply()
is designed to detect. Because IFF_LIVE_ADDR_CHANGE is set and
s2500_set_mac_filter() disables slot 0 before issuing four separate writes
in s2500_write_filter(), a transient error on writes 2-5 leaves slot 0
disabled with ADRF still enabled while ndev->dev_addr stays at the old MAC.
Neither s2500_set_rx_mode() nor s2500_open() reprograms slot 0, so unicast
RX stays dead even across ifdown/ifup.

Attempting a best-effort restore of ndev->dev_addr on failure (as sibling
driver lan865x_set_hw_macaddr() already does) and/or programming slot 0 in
s2500_open() is a few lines and cleanly handles transient SPI errors. Note
also that S2500_REG_MAC_ADDRFILTL(0) and S2500_REG_MAC_ADDRFILTH(0) are
adjacent registers (16 and 17) and slot 0's mask never changes after
s2500_init(), so the live update doesn't even need four writes.
