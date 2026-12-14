Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282102;
	b=bQfFldW0yomKh7newW+p5zL2CFzq30Of74N4J6f06Gn/yf2/7XB5MSiz89LScrOwmoNd
	 VdWO/NJKMsmJ8s9TsVcsTxoWXXftqKgSr/GqY1YHWvaedI66KhBUNn/TYwGu+5d4AskaJ
	 XN2fqbRoNiSSxSDrfb+VrVV9QFZsw7myVYYpcLr/NzLwrpOmhsMa6U05sZuCAeMwNX7I3
	 0JmVqdft+rRliQ/R/L9ewJyn7sE6nSiGJ7J3mUuorrK571DBlvMRHK8oIWBi8K0W9Qrrt
	 vzMnSQ3slYIKUCSBLSGDWMgEKLB7r2bsKrekU6aX8IXDGhb56l/Y+QJuDZFyHD0dXOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=bcsVf1nd1yrZw1mcDAofjnA4GacOX96hACGczh/UOn8=;
	b=lyeucelc2zCpT1FqsZwBHqw1iXakTRe7a33r320REfw4B7qZmmnS5uNjAZZ4OINKcswd
	 p/Vyu/h8vLspNjsH1BEFviIwMSAdV8AFr6FkGjBLwNg38/rFf59o/QomH99rwJUWD2XCy
	 ASJJyCu36Gf72ZoNyd8UFk4+hWmrNXJeS1l7mwFC87bhrQ/aiOgxOXnXQUS1+A9U4xwlj
	 3Mu54Ol5XlwngddUU6Vz+sUc0ZY4ZpZrdyMOE4k+QqO+kiVjdNwLQHeNw25dcksV81OPt
	 uomGoy7FkuV+HfJny2cmR32wEF5Ew80FbFeG1DqMMlisz5LD1PyvC8w5hnKkJoEgjVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=qlpnL+8W;
	arc=none smtp.remote-ip=209.85.214.227
Received: from mail-pl1-f227.google.com (mail-pl1-f227.google.com [209.85.214.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E32606A32F
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 21:01:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57E32606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=qlpnL+8W
Received: by mail-pl1-f227.google.com with SMTP id d9443c01a7336-2f046b0adc0so472955ad.1
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 13:01:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797282102; x=1797886902; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bcsVf1nd1yrZw1mcDAofjnA4GacOX96hACGczh/UOn8=;
        b=qlpnL+8WWT8MnXOJbFKNO+bPcuHOcUxqtQ6mvr3qyLQYsKyRm9EcM+ZTtvglZy/Y5C
         GGiGCqVkBpizd9TcUwYRkzn1lU+JXCHhsEkEZt2qxb4Gw17Fp93qMPMt5L7+CaEFgykx
         HNfCHIvBNT7KwHTLGC296cZx4vCxT/nfGBc3fUSGupwVHprsuN7ANIqeLMUe75wEFXeG
         FmjtBr7HOFEkCsO8T81itjWPhWekjItzGSrzRVkA3dsOZezF4eVUEpDY5Z8KwvgXtyEn
         VMycrZlPtK/b+NxrMoHKmy90YL+jkre5PgE3fzXePA9H8fueiwh4+oN2xSy0TIbwT1ke
         YhNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282102; x=1797886902;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bcsVf1nd1yrZw1mcDAofjnA4GacOX96hACGczh/UOn8=;
        b=zX/P/QLrII5jx3mp2VYID9Noiaj3KQWIerBmg5g2eX2PxRCAVaC2E0dr4b3uUpfAs1
         3+iOMveD5KC3C+8ZcVr6mjgPBBXHss0JFXaY9QtLdf2f+RViI7OZG75iSgQPmbsqJtqj
         Ve6XZcasH4kHwk6oyFipq8C3kOohh9n0mS1KpDbt2C0CPJH5JpXobcwlfBXcOBFkLrHb
         0/S4ujPbvGWCCVhvVdz3Rpj6AxH5a9L9qeo0S6Sub6BMzGl0uoXXvu6Y4FyZPqMvqHvc
         SVlwu0sWfnxWPEQ840qqA0Ab33LJOVM9dlsx3RMA5y7ZdJygTb2T9L7olij2FFAUcu3/
         Cfcg==
X-Forwarded-Encrypted: i=1; AL+hErECk61v4y5ntwDqBSjji8fii5M0J4p/8aT5cbMDuSvSYO9Uia0H50AIWgRW1Y3Mw9MmNKy3eI6JVZo=@vger.kernel.org
X-Gm-Message-State: AB4q+uETxNkGHfNjO+5xkycvQ7hrkV43BajQkQi+jMdIw8NeQe01h+Lo
	Kyg3s0f1ZAMw5mJ+j5jhyKx4qyvpLmCbqzyscWS3xnQBetc/1L6J1mche2blIpXBCXrUURUo6iz
	zny2mdq9L+JzJ9m1NSJNeIVCkg09prRTgeHeo
X-Gm-Gg: AZFdTZdNy8J/8qqLtMaCdqUDeDlGxGedCZniUSgrc+EE/4+YwRwLxEPFH+U2Ro6A611
	rgGP/dzk6A+nYK/MrysKWTNTq1BFox0RzrvivFRV6Ke2BhKIGemJh6RoNjnVz3KC+NxAjK4rC10
	ykNOjYZx1kUbcATcIycrMSIhhNtXHlBaIA7H5oNeJnlLQcYJ/24dd58iv+Y1/WhgKhLVEvjUFfD
	ypuUQinPymU9cRa7QpaYeCD5KfPurjF645voAjBvwj7uCy3BA86iijPtWe3VxpOIjKTUSH+lq2B
	CqpvU7qSKPkGbi0dpHJ1z1n8o/aMfJj8SxHCjMD3f6vbwb7WRzD17mTRBazbaRGazR7lyHY5tO6
	V5lr7/o+nTeWXxyDjC9nyiZQ/07UXIyfNOTeKlsU=
X-Received: by 2002:a17:903:2ac4:b0:2f0:3618:f170 with SMTP id d9443c01a7336-2f5047d640emr506705ad.66.1797282101446;
        Mon, 14 Dec 2026 13:01:41 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f4b30b5555sm3502125ad.23.2026.12.14.13.01.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:01:41 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 25AA33416AD;
	Mon, 14 Dec 2026 13:01:39 -0800 (PST)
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
Subject: Re: [PATCH v2 08/23] NFS: document write congestion control and
 nfs_congestion_kb
From: Tim Menninger <tmenninger@everpuredata.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
In-Reply-To: <20261211-nfs-write-congestion-v2-8-decc926ca54e@kernel.org>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
 <20261211-nfs-write-congestion-v2-8-decc926ca54e@kernel.org>
Date: Mon, 14 Dec 2026 21:01:31 +0000
Message-Id: <179728209131.3021263.14331967912615212976.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797282098; l=736;
 i=tmenninger@everpuredata.com; s=20261125; h=from:subject:message-id;
 bh=PMKzu7uvTVquGOZqckZ+Gxkg3HtXfOOvbv7REEAaD60=;
 b=2AnaG1X+nedTks2TNgd7waFrzlCTeoyQbrY+vAir9LZPp7owizLKKQhJUE9ryhpmI+n7VeF3Q
 ho3IeosK2IlBXascjVLAj3MUQZ9aXmmnrYD9mWXj453np75H6X+tT3v
X-Developer-Key: i=tmenninger@everpuredata.com; a=ed25519;
 pk=nZPlfTnkwWNTqraxDCv+eNh7JBZRFxAoLY1xeLR6zXI=

On Fri, 11 Dec 2026 09:06:14 -0500, Jeff Layton <jlayton@kernel.org> wrote:
> nfs_congestion_kb has never been documented, and the previous patches
> changed what it means. It used to bound the number of pages under
> writeback per mount, which made it a bound on memory pinned by NFS
> writeback. It now bounds the bytes in WRITE RPCs outstanding to each
> nfs_client, and each pNFS data server has its own nfs_client. With
> pNFS the total in flight can reach (number of data servers) times the
> limit, so the sysctl now sets a per-server queue depth; the VM's dirty
> limits still bound the total.
> 
> [...]

Reviewed-by: Tim Menninger <tmenninger@everpuredata.com>

-- 
Tim Menninger <tmenninger@everpuredata.com>
