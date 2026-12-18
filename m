Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615874;
	b=hMXCmPjZYpBz1k2VEkCcWO03tLAKrUxLpd1H94utUtagoagmvgF+a6locIl2CDG5+8Sx
	 Fymv8Dm2S0y4SLwMhhJ9jeKf42KAZRI0QVjGJAwbKBRxwk9PgJvPnD6PeZJ1SQ7GLpUdo
	 DfQ4/TDjyR0NU5GCIXt+1I4dSmyUN3Bw1tzq0KSASFPNPI3vsxCs7V5RR9u6yzd0HKcMa
	 NuR3dFzbYUbYmOsamk2eZWnlM3ha8oxTiq3HRvitJ4va8av6Ofvyp90VpBXx+K+fgxmCJ
	 mdDBPnoW8vRwZUrO6pP07mpbr9n93TNkBTOP7xbznQbMYUJYYMKCmecrxILP0XFDoRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=LvZVNghxJrIOzvCoQuSbtPfU/KX/8QcKHs5p6b8h03o=;
	b=Wko5fvPhFsTd3K63VEUgO95n/hQVrMcYRGuSagSLrhON3xJ8lbT01qXOc4KeWLS+B2c8
	 iyGLHuxECL48zPfbiQBFlykKuY1j8MI2FZ0ijZsoJxPzCdqD5lHsddTXjRXaQ35wN8ekG
	 tB51zS0POCJkChBq0Xps7QTA0v3A2jtAxIqvhPN0P8Vg3JLZXuBO5Odc89fzgWK3otLTb
	 67L6hbS0w7HGSAlGpkx+DqY3oTIapIwa4WAJrJtrTEOtnPT9XBqwXx4bX/jad6jt9RkzN
	 6Qz1on9x33WNy/eAK13p706qk6BewLACUbkULQe6kwGRgyiRBJPNfQVWur5TnOnjUyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=MG42jgLY;
	arc=none smtp.remote-ip=209.85.217.100
Received: from mail-vs1-f100.google.com (mail-vs1-f100.google.com [209.85.217.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97804606A333
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 17:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97804606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=MG42jgLY
Received: by mail-vs1-f100.google.com with SMTP id ada2fe7eead31-7dad1e3e649so636082137.1
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 09:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797615872; x=1798220672; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LvZVNghxJrIOzvCoQuSbtPfU/KX/8QcKHs5p6b8h03o=;
        b=MG42jgLYxffQWhsOnFsWnYrglCk+NZBPXpno7gxthvFV8X7RFay/TEETmpqLER5vf2
         dk3aEFz4vf1RCAGtKP1W9snLXQaS3NcFfiFgekdO6osH3qw+4pkS1h3LodB2hkqGF97s
         xG9rs9krAUrzpm4o7/spaEnBZ9Lby0Ei4fttGpB1aXv2KJWPsND1GqLD2YCDIp3Pv102
         6oWiu4kXm7cyPcdvzBTlzV/hopHvbWIqLlP3nUcLq9TC1qHd0IUbXRCu4H61NRhbUSYi
         B9OLgavMw7mwZfAhCGw7vb/qquu/r/zd6nehtOnKt4nWZ9wgx+G5wxyzJUVp3q241oKY
         lRoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797615872; x=1798220672;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LvZVNghxJrIOzvCoQuSbtPfU/KX/8QcKHs5p6b8h03o=;
        b=WL8J4QIAUmyaEV/+peh1l9yvVo5t+bOFOb6z8TcZv5je3go081zQYehUAKzXMOdSyJ
         wLdN/xxSonclsMY1k0fa6IBbI0TXYxWT36S7j2QIvhplBH2kzV5yBKYNBN3bv0GDmcp3
         AdbfMzbNhkLAxcflnzBl25mcghsM4n8y9D9nNa/G2ByYf25BwAYmC+a7PD5xU2jmHnwu
         cOz9+0J40Lt0ycW4zPF+khokOzo3XmCfR95osj/2RMabWvMdaEO7AICTyeqWoyHJ3ub/
         yNs54eDwHOMEJVItY+mru3+0fs+l7/mMgL2qiSy4JbHN/qA31RneRLJJkppdG2Vr7Mk/
         qZVw==
X-Forwarded-Encrypted: i=1; AL+hErF3q3sxgGt5gfDbbofEchqDkQ4e8k6+hgULBE/6gUBP7rpMsY0XWqjKW7ocC2LA8XgeEqFHTm8r958=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3Db12yCnaNSd0BeaELrHrpTIjLjybj74KnDgebNIEMifnrbHf
	WMAcfxTJ86rGPaH3L3D3YwXR9IXhT+rjymX3JzPbD7KxYolGvtJfzq50m9uq2HibZNp2zzYsqeY
	N2yeLH+fAisHGUDHLkg1pVh7EaLOg5lctCFii
X-Gm-Gg: AZFdTZeQNsJXtrNoOasp/88uIdKNHx0wLULy9BdIbclqtw923PcJZFdxEnsv3vtfNpJ
	IwIZe+6EHi3ynjXB5JzJU0KxWC4OIW7OlFORdB1UOmi2FDD0Z2am58rsDLggm6jxL36llMi4DEB
	u6tVYV5+/FagILLO5LYuGARu89MqhplR4gy9361AmUUZg5Plqi2r4pxonYp/FKhCTphmkHW93s8
	Q/rdHFUoSEuZXxvvS+qRd88oq7ZCFagwqN7MY9qyhCE/fNYKMifmypQxA17c9u2VvU1Ety5/GhK
	kwrYYJVp3is4gbpfCC0CI2bop7yj38rnlSzrBKUrP+8OKFoYumRXqipZ2CaHbrO3Tg6NT0aMqXL
	a4LQAuzTJX2FMqq+lRqxErwQNg3H7J3TFmAviE0DxPDSVGu+c6g==
X-Received: by 2002:a05:6102:9d8:b0:7a1:f980:e934 with SMTP id ada2fe7eead31-7dd6c1bcb98mr2800995137.16.1797615872521;
        Fri, 18 Dec 2026 09:44:32 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-9a1952526f2sm357295241.8.2026.12.18.09.44.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:44:32 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id A3ED8340622;
	Fri, 18 Dec 2026 09:44:01 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 05/26] NFS: charge write congestion at RPC
 submission, per target client
From: Tim Menninger <tmenninger@everpuredata.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Tim Menninger <tmenninger@everpuredata.com>, 
 Gary Kim <gakim@janestreet.com>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
In-Reply-To: <20261218-nfs-write-congestion-v3-5-1da701b0b38a@kernel.org>
References: <20261218-nfs-write-congestion-v3-0-1da701b0b38a@kernel.org>
 <20261218-nfs-write-congestion-v3-5-1da701b0b38a@kernel.org>
Date: Fri, 18 Dec 2026 17:43:58 +0000
Message-Id: <179761583896.1466430.2826544958742379147.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797615841; l=695;
 i=tmenninger@everpuredata.com; s=20261125; h=from:subject:message-id;
 bh=urtIgDTDBS6NenIqrS+Wkcv5iCPIu3K0G6JvZsCK4ro=;
 b=kuWtwBNQqcukf2ba3nipKtNVbxDG5aKzYP/Uug2z5MkBxj+zHHFUd/IuzjEqWDH/xOKIku1Xs
 IT1nY1ayqYnAtVazJcl+iXK1wEuEV7t3JvhV6h7oSYSwG7qSbKeEq2z
X-Developer-Key: i=tmenninger@everpuredata.com; a=ed25519;
 pk=nZPlfTnkwWNTqraxDCv+eNh7JBZRFxAoLY1xeLR6zXI=

On Fri, 18 Dec 2026 07:46:14 -0500, Jeff Layton <jlayton@kernel.org> wrote:
> Write congestion is accounted per folio: the count goes up in
> nfs_do_writepage() when the folio is marked for writeback and down
> when writeback ends. That has two problems.
> 
> First, the count goes up before the request is sent. Requests queued
> in a pageio descriptor are counted even though they are not in flight,
> so throttling inside the writeback loop is not safe: N writers whose
> queued requests together exceed the OFF threshold could all wait and
> never be woken.
> 
> [...]

Tested-by: Tim Menninger <tmenninger@everpuredata.com>

-- 
Tim Menninger <tmenninger@everpuredata.com>
