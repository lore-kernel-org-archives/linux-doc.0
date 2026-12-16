Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392416;
	b=vPwEPRQrrcnscUWDibzp0XA45DioS0YjzWsURBF2wtmZWDo2cY5/x0EBNh0P7A6k5Nc8
	 xDk+AHAF7kB9rPAGDy8gWk7tmnR+tSsIVqI5upkVOPSCC+eDHJ1wIAjz/s4+s+XtOo3yc
	 gHh4hmzkQQ/CtMC+k13WSugmxLzUqIZHq0Kb4GMODzZGufdo5VkqYTfeOtQ/nRY28oNeI
	 nXhQpS9C90vvJP06oYzr9XHUy2j97GUIX/zcQAbDYg3bSU8nb/K5FzlaAI9dqBYHvfDLV
	 tz9yfSCBF9CVVQH1v8fEmrY51PRMyvE1G2U67xqy5aA5FXWjw+r3/5LulCeUSp77XuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rNql0SrA+NnaZH8a5tIAPZUV1B3swxJYTji5aFMfFFo=;
	b=RkXssoUTe/5nc3155uAcY+jHrQrcztyI7mu5+N9Qi1QIzv1FgIPC3KVxlnQ0i0IuxPsn
	 B1tnJ0aPaAiYvkJnn9cmigapSs0q+WzUKkvpMYjo9pl6ZP8CX66ejsqyjv35rPKPj1aBR
	 y0aODPW9jWkfOoCA8Dld6hhnf9meVhB31jPYCFSTDIQXrCVyXj2pNXdyRCfe3xtjDnIe7
	 s6t4L0OVBTy62WBCaz0wE7sncQqyk+ho6pLKsQsmOwxOYBDBUW17xSsa8dqZyAjXJw9dG
	 wmuu4emhJrczubpacU/1T15CZMCH9wryJxXQKEHxZ3YoQ0igaYODm0RY8RlX8S2wDcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jbir68XR;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20403606A684
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 03:40:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20403606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jbir68XR
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ccca948203aso736344a12.3
        for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 19:40:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797392415; x=1797997215; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rNql0SrA+NnaZH8a5tIAPZUV1B3swxJYTji5aFMfFFo=;
        b=jbir68XRpVcVdQK4Mc2HiF0m9j+paWIrUbkNaOAnq2XJCuFIlDMtlbVQRuw+tTgvkN
         awncgSqwvCGAkf8Gg9uL9/4yB1SAMybEEtnXqrSe8hCEi9VyDh92hqnmz7BsAXto9Nqr
         +9iPcsXlHhQAu9IqLEe5Rb62x4BKpqCoKkR4Om9pIUbtERzEMOpNgoS6LsY/P/BvlM1/
         vnNbw0cPC/zXd4PDesbrqem1FOOAfQZCfMDvrufc7Udf7mIkhLVv9zMZnIw6U2FX4EFJ
         CDVtnj7Dc5rnG7gIwR5UrmwJXz94LhYCmJsRPp/FrDB4YO4p492iD1AyqJAxkaOw2uX9
         xIXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392415; x=1797997215;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rNql0SrA+NnaZH8a5tIAPZUV1B3swxJYTji5aFMfFFo=;
        b=p5Y2noE8npNTCa0vHlvQvAtNNlzXsAiuWu6nKtSWP9dXOvjNtCTRh+3/i+/IDa5OcW
         DMExrkT4Fixbu6yy1udDa812ERZcP5Pt4iQBgBzsKbJfuZEfO5P0i6Bt54bYPhuoD6xv
         IOP+xHY8rJT/iQ7CYcLECmBi/2k+F7RZlQWs8/Z73QoS25vdahB8FsRvy9QQuNEGlwCH
         m4Z9PfBINyV7KTodEqsMAco3RQzSoTQHo8jZ6Bhq2eLbgzo4Cfb0hCENvzUrZtRUZw/O
         Un0wFYEFpqDETEWy4gvOoLs+be3IaoAUt1LwmrXUxAZfUdgJtkEpOe+ts/qd2AT9UHbr
         lquA==
X-Forwarded-Encrypted: i=1; AL+hErH3l9bbZj366E27T5xi6zrGp7GTAk0lMGeZjAvsL2DBt7gbwUTW6J+XnFo9LetWWO4sWhyi/gam2wc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKa4J/A9REJmV6VHjS7qGU1oDp6GAsWIWsW483GKVwZv8XrSiU
	xwSSNyrfpr+k5uITvv2xcMhhOOWyud6/vh/+hrSCJWDNqaVTKPXbloay
X-Gm-Gg: AZFdTZd8rbiWAKI52E+l63nAQ8gjk16k910At/C7KIMQtyGlTgOpGLHlxsqXpkM7xDl
	G+IE2i4br5dG7AIwdfNoM+X2ZhugoryKHDSHoUPohYEXKKpZnbVB7p/JXetbEcaGvSVpq2pN0Tn
	4Xl6rdaRRaerP/E+Dua2rxhC+JbuzEATWX7yGJ3Vp3lz+ytCfaXpz3ZOuqXZBqDdAp/ydDK25Yy
	vKXsT6oBnI63QOya5wc3oV7Ouy4Rf0wbfA22XgcXJ/Q3EHX5NMv2lMD1AgrEIB6Anv1Qkl6kpgo
	rvVJPF5k0KAKm8UbD5ReDfOXaWPeQekCry4NzFdi47slxOplHXHQPIMI0FcNklRqkLdM2zJQUxV
	KsAxDHx50pCFck//+/nGvBtyMDa5BYK2PJXLoGB1ZTVZG1B2Auwz5DP07f7KWOBGW96JhpnFwdD
	i3maMj/Jli0lVT5T6ACxGeGlCc4qp7/HUK3KJavv/d6pajbIM0qsfmNMj+vJgAsPCbf1C/MstZG
	RU0eIpha4a+xle6qY/LzD8poMxTr3B9R7U2UwmblxXIrlL5oObsRUcEjw0FiTP9Ln0r18YNctOY
	kMtF2Zrn0bstaLORzazPXc83JrrB/MDjiHRebb+pYxlWRyfbqkE=
X-Received: by 2002:a17:90b:590d:b0:3b8:b7c8:a857 with SMTP id 98e67ed59e1d1-3b945ea0f13mr1270664a91.1.1797392415401;
        Tue, 15 Dec 2026 19:40:15 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ed91esm6895503a91.7.2026.12.15.19.40.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:40:15 -0800 (PST)
From: "ping.li" <leeonion.muyu@gmail.com>
X-Google-Original-From: "ping.li" <ping.li@horizon.auto>
To: ruanjinjie@huawei.com
Cc: Ping Li <leeonion.muyu@gmail.com>,
	ben.horgan@arm.com,
	james.morse@arm.com,
	reinette.chatre@intel.com,
	tony.luck@intel.com,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH 00/12] fs/resctrl: Support mba_MBps on MPAM
Date: Wed, 16 Dec 2026 11:40:10 +0800
Message-Id: <20261216034010.2738288-1-ping.li@horizon.auto>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130032447.3400694-1-ruanjinjie@huawei.com>
References: <20261130032447.3400694-1-ruanjinjie@huawei.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Ping Li <leeonion.muyu@gmail.com>

Hi Jinjie,

> The MBA software controller (mounted with -o mba_MBps) takes an
> absolute target in MiB/s and adjusts that percentage based on the
> MBM counters sampled once per second.

From the goal's point of view this looks great: users do not need to
care what each step of the underlying knob means - they just get a
concrete bandwidth number.

Our concern is the convergence. Since the loop rides the 1s MBM
worker, when the throttle target is small, approaching it seems to
take a long time - while writing MBW_MAX to the MSC directly makes
the limit take effect at the us/ms level in hardware.

So I wonder whether the driver could instead be told what resctrl's
100% represents on the hardware, through the device tree or similar
means. For example, if 100% is 200GB/s, a user writing 20GB/s with a
16-bit MBW_MAX would simply put 65535 * 10% (about 6553) into the
register.

Thx and BRs,
Ping
