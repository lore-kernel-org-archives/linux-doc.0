Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282103;
	b=Lwroe9uUoW8ItxWZ9vJJahphQ/QsbCok+wwDD5nGn2HARtLs7NfVoOHn0F0vlDvvP8AA
	 Eyq4XdRG/N3/l/rsW2L5SMyCYfX/Zgk82wT1MLDL1A6oHeBT4qrxg1bKD/SyDy8xCSUWo
	 00u8QvtCjXinXJ7oI9i7eF3qaLCANvC6F1xJye775vYmqfMkWK9DXOAjffu+Y2Gofe1oV
	 +hFopLV9NcoUHFxgxyW8Sl/KPCpJWb4HxLUmv8h8SJnvUwY7SXE48ISK0jZuL7w6KyWD1
	 wZveUuIIVRSfXhgpJoUmFN/rJU+rzXvPD0zsokHwRvszuoqkwDnO/oxNODZXJYEqwiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=inh6Bqz+mS1OpL/tgV/3sGID05R5W0kuxy35tARxfCQ=;
	b=5gyZ2VFXmw9qnQG4oJ0CKIJSo50OYiAZ1UCsxVeoEnEwSSb5MOJfUZJ2atAPl7ULUjDC
	 1dnXFHAMqsXb0AK998Ph6XsEE2FLw7MZLhJ73zsqQ95AmdO22umn0SaoyRNtYmDbzpIsx
	 pZ+G/IepVeqNhBdoeIozwxpoRzJfnz/TU430UHEh8Gru2A206bDLm8nooPh3LSyXw1idX
	 1GMX2IW5n5V+ROojp2ugvw3fl+E+Suip7VrwjKrxhfsIPpWyIUaJgjy6DtIwLjSrOkUWt
	 pzR5bNZjV+Dz4f4Ytm/HftNTYMIxy7Gbt2DyZBLdhOr5MXXx6iA6+Qn2WZ1SNUhW2GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b="DM9Avp/0";
	arc=none smtp.remote-ip=209.85.214.227
Received: from mail-pl1-f227.google.com (mail-pl1-f227.google.com [209.85.214.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB7D8606A322
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 21:01:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB7D8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=DM9Avp/0
Received: by mail-pl1-f227.google.com with SMTP id d9443c01a7336-2f49f3fe7fbso411595ad.2
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 13:01:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797282102; x=1797886902; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=inh6Bqz+mS1OpL/tgV/3sGID05R5W0kuxy35tARxfCQ=;
        b=DM9Avp/0GlPa7t+iAJzDxXZF5V7AoWWys4/5joF9MNLltlG3K7rMs2lpkorEdVh7w7
         9SJWh9SEmOFsyJAjq939gBhNRI6dn+DrdBXdJ0ccZmMfpBorpNiAQ+jUe57Cxuw1wDF0
         wcQ90F3JnXM1RqncTKmN3CjpeAi2ZFhJ+5FZ1tWiNguOrw/fvjKm7SPHTnn+pumY497n
         PVDLUksD4WXK624kJMqXjNE1GhS/4RTeUrw5r1GOU6IsrFV0udWMB43l7bud8FIyIMBl
         TIVmDTYDK6GNG31+oOjFT9bt2TvnaIjImgs+FNkOTQCur0IzSrZMyU6XKefQqKHZ4S5A
         qm2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282102; x=1797886902;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=inh6Bqz+mS1OpL/tgV/3sGID05R5W0kuxy35tARxfCQ=;
        b=WIgtiqypzIycTNH37UTNSUFLbQYAsSyccbJSJxbUEaVhJ0bwBW0UHjEeh7GB6k+pRU
         unRRtDbFaiCSR2OROh+v+ZzyZyOlhrOvNpaGnt+uJonNSNzAV/L7mPDhB7u+SEWXUzFO
         PzD8ZvMH/CiXPrs3R5++FSiS7E2hzl2bK8sDW/S3r6nyUdyafdAAv5BXdQfrhroved/D
         ZfVY4M/Vi50lm7gYPQtgl8wnE3kV8Yx2Actjf1dJn61UUO2MRif30do4r5Fczj6ljz3j
         +DJgfyG6tlNMglcaiQ6VJMZ+oDQdE9rxj3ztE6p0rnXppzdglx83a4/KVh3DjNyXUkc/
         BwKw==
X-Forwarded-Encrypted: i=1; AL+hErFYWXGmJTs5iGBPRuqMK7npzSIdQAZoJiLH2YaPQvitLYnfO/rQlzWLHJlBlGfN9Mx7y5d5quV0r7c=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/ZafgGSThjb1iGxuI9tjnlxfKSblSxSbTw1n/TJyRmtRMQr45
	0D5RcUAGxVvJb3XjMB0dlU18Y+CCTXnFvReyaKyOMkmjbrN+xZsPQuSrUmsGf0s8g8BsgEWnMJq
	7racvwKhhta4q5hYy36EPH74szu+Dvr+4n6vm
X-Gm-Gg: AZFdTZeiIl5bdhA5GGs5hOD0SHC+R2C7Dr6SnZ9gG2aWQoUz6oC5vnVFNMpY+ZJLKuv
	k2hrIQJSkBxdk9YgjgCAJQkvLXJ7eM2nW4gVnmRaVOZuklG9ObIRVWD/VL4trkomycIR9K+hU3b
	GNzxBxH6BDUr9nk2KuaBDftsfwJ3JNqcm1doTqxE02lFhF0gDN7jUHb0R1aF5jIGA5SbZm+9JN8
	LsyYVskO7xB0fUyWjoSHiIwAcdq6BJLuwci2/QirHSX4Ho4bjfy26AHQyZ8EmrDI7JEwG5cAy6R
	acR6NSHxBZIAk4aOBljVoh0eekH5FIc308JizkbmSKQdZ6mRkjTIYNo23d9ZhpM1qIs/fu7D2/L
	HFfd9FjxWSaLZ1buJanJgTAklgdae85aOGvFx/xo=
X-Received: by 2002:a17:902:e750:b0:2db:3b35:1ac6 with SMTP id d9443c01a7336-2f504420c36mr1060275ad.5.1797282102246;
        Mon, 14 Dec 2026 13:01:42 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f4b3b71b8csm3575715ad.35.2026.12.14.13.01.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:01:42 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 3072C3416D1;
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
Subject: Re: [PATCH v2 14/23] NFSv4: give a held delegation back when
 REMOVE or RENAME gets NFS4ERR_DELAY
From: Tim Menninger <tmenninger@everpuredata.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
In-Reply-To: <20261211-nfs-write-congestion-v2-14-decc926ca54e@kernel.org>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
 <20261211-nfs-write-congestion-v2-14-decc926ca54e@kernel.org>
Date: Mon, 14 Dec 2026 21:01:31 +0000
Message-Id: <179728209132.3021263.1697446814083394598.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797282098; l=591;
 i=tmenninger@everpuredata.com; s=20261125; h=from:subject:message-id;
 bh=2Qu+fPYocle1gKPyJVlUTBgLMhWpyRw/a5khN0cb31Q=;
 b=6UrJDbqCt/msOc2XMB1EZcf+S4ii+x+vYLj2rDKoV1O/kTc3orDuJU1aPJyosQi9rAowkvZK7
 koSfWXMVoqyB4yqe7Daf8VfDG+YgwBKVAsMXy63kGDOVImtcA94EMJS
X-Developer-Key: i=tmenninger@everpuredata.com; a=ed25519;
 pk=nZPlfTnkwWNTqraxDCv+eNh7JBZRFxAoLY1xeLR6zXI=

On Fri, 11 Dec 2026 09:06:20 -0500, Jeff Layton <jlayton@kernel.org> wrote:
> knfsd hasn't recalled a delegation from the client whose own operation
> conflicts with it since v5.8, but older servers, and maybe others, do.
> Such a server answers a REMOVE, or a RENAME over the file, with
> NFS4ERR_DELAY until the delegation comes back. If the client holds that
> delegation over the operation, with nfs4_inode_hold_delegation(), the
> retries never succeed.
> 
> [...]

Reviewed-by: Tim Menninger <tmenninger@everpuredata.com>

-- 
Tim Menninger <tmenninger@everpuredata.com>
