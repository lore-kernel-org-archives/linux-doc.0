Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282131;
	b=javYcVzLSpXDKNkcT/zB2K/9IRxZQFZcHKxr7z85NLRnk2ykyy42AljEmhvLzXs8UQMS
	 B+MqLdh+W8uXj4Yi6rsQifnOkejcka/1Y0p3rCJczm9aXuh5grUqScP6Jy/rgJBvRIHwJ
	 vgAN7CnJzdEIuaaLQ7LzjQC2WVfn7/8V1G7fx7QH82q2hHC3r4IiuIhtkoOn8ryHezt83
	 lmluTWcJK8xiEq9sgHeqNJrWQS71RTTJr5DEvMhf/rcgQMVlpFiusLoiZj2lW+8dVkqUs
	 96u4cnnLH1oyGE/nCMQhbwvxqFbAvOtH5vZWABqSid5C7kMMCDcLHjBj98ODc8lAQYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qeFhHkNG7w2vI9SucgFYf2U+qZKLy9KfwMJYuM730GU=;
	b=MDe4MxxzCn5rqS/0iTkCWwV1bnJC6pAvWi19Ruer7XiBoz0qoOe5eG4GD7D6h49YvJfd
	 AAs5I8qjR22w70aezGpKPxnrboEgawQDBUU642TcwzFOEUE655zow/QUurfVMZeCKMSuB
	 pBkggbKxCNk87fVjKLg59MEqoLpn7HyocoQIDjC420NXX7f/2DGHyuJ7UyRzi2TMyZCdb
	 EYoa6mYKifRSrpY4x/SD9cmk7mojLoS33JHfOaofa1kb66As81AECKbevLo3l6vb5DHc2
	 ilE764kmS3Z/dlfmpaJ7EGcZyxjP5zqzjU4vL9S4sEg6eME7R/ZZJClikfzR0Zefy7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=dGgvEZPH;
	arc=none smtp.remote-ip=209.85.214.225
Received: from mail-pl1-f225.google.com (mail-pl1-f225.google.com [209.85.214.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8199A606A31D
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 21:02:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8199A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=dGgvEZPH
Received: by mail-pl1-f225.google.com with SMTP id d9443c01a7336-2f03920c477so494425ad.2
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 13:02:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797282130; x=1797886930; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qeFhHkNG7w2vI9SucgFYf2U+qZKLy9KfwMJYuM730GU=;
        b=dGgvEZPHu/xYlvcBB04OSOPSIH5Q5zoJ8EAcpcvQ84voIZwI7vnqIlDICRlFks133M
         2uA/BWdJ22qMPd+6NBrxvfKLFElKquTFNSzyuVMfN9pr8xU274ONsTzZZtjtA/L8rWuY
         rstnufkaTL/43EiRdW/W4b/coOB52KfflZ3AIFJP1KpD1wG9PDC8Yl+PASz8BsafNFVz
         rrjT0XN9htcyrIPOauIrCx1TZl3A97pyYYwGAD9G4cGre9935b5pEtOJs8n7c5EnNd5g
         5qM/0zrca+BACNOhJfPkopGcpDwIn0NavAuHNlV1rpsuN83nCyR4YRZZ3AXETollTuWL
         ydPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282130; x=1797886930;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qeFhHkNG7w2vI9SucgFYf2U+qZKLy9KfwMJYuM730GU=;
        b=IPnnrOJhjQrESyWU7eTISVifxLoZQmy2Yz7JVb1LRdhK2dM7riYz2lpvquiZzlacTF
         QbKAqtz21ez/1vYh+tPEnr/rlLPeNs33vXo4i1V8fEUM87xEZRAAo2+sSKhWO3dWa1DM
         8gKU8CymR6paGvfphKXDihcuDEDesMUAGPNkenU9nfWBUUB1TNLRZq1rqDpJzk57vyR9
         ihZcAdUZDbdqssYIKkn6Ck6ILqpHiH+RhpicgdcdlHeyIxyI6ZG8IY39pl9AgZ4NHB2p
         V2QNOmrPHiJldSFr3hlLQPfgO7yH1aR3JzO8ZhxNVRrMb2XFPSjHJtCS93XRy54O/R4v
         Q/ig==
X-Forwarded-Encrypted: i=1; AL+hErGpb8Ot8G0RiLRvxKf8kTK+LD5ZlbFgNof8HFWSoUAOqE13gi5twh2TmyypIfUIFhd6ML2lEK+J8Ko=@vger.kernel.org
X-Gm-Message-State: AB4q+uEE0obAq2PaAE+5RcQimrkZj6CK6FJCEBGPleZ4GwC9KDeegXdy
	v+rriOYYlALYmtWEj4ZueiYBM6qJ44edZeRzoL0FhuHeqn7Zy+QjHMuB90v0qZ+X0BMMRtTxQaI
	uABB9bSFHMf8xvFpDvD2ElkFtyzcu1rl6lKkx
X-Gm-Gg: AZFdTZf/vu3vuKWyhmmduDkQNgnPfsAigff7UZvAKp907oeoMwgHfFnpCarTeiyHXtL
	JyHvh86kylWYoENpRwBsRUtvAYGeMqc1NlNsJS36cURaNYw/IIKtw+4nCbfZ0UetoyM/ercCEFu
	O1OVwA4TVCeNqNETG+8ciqoObAzZixW25D7o84KDSN7hwTzQg4vrP6tJoMOntHpnbAxUnxGbTNd
	f8zDWdWg+B7Y0jBXIfpb9Dl2GcNY/8FBQR6S4fmRJB4KCocF0yNJTAqnv8f1+mzBITUNmZ3ZwzF
	U3FOv/KiwYDvjveY2/B1Rem30ODW4yiIJJdqUMeUWjXD/IwYkbJnHckBGZMEBnRkx7oVF3yZKpn
	9lOBhfCEeB1C2hKnhrEgdir9XPoqsuqUZuN4jkJE=
X-Received: by 2002:a17:903:1b4e:b0:2f0:6576:280f with SMTP id d9443c01a7336-2f4a9295d9fmr63408425ad.19.1797282129684;
        Mon, 14 Dec 2026 13:02:09 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f4b3b82de3sm3493235ad.41.2026.12.14.13.02.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:02:09 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 16140340D59;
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
Subject: Re: [PATCH v2 05/23] NFS: move write congestion state to struct
 nfs_client
From: Tim Menninger <tmenninger@everpuredata.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
In-Reply-To: <20261211-nfs-write-congestion-v2-5-decc926ca54e@kernel.org>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
 <20261211-nfs-write-congestion-v2-5-decc926ca54e@kernel.org>
Date: Mon, 14 Dec 2026 21:01:31 +0000
Message-Id: <179728209129.3021263.3264178198213911335.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797282098; l=786;
 i=tmenninger@everpuredata.com; s=20261125; h=from:subject:message-id;
 bh=CDU22bZ3BFi07WuqfpQklbSoVLRDdz5HPaqmNrLgS/M=;
 b=j4qOJkzpaPlFxYI5TGSAeeKtg0nNIX8Lvudsk+5YIAB5NXZJXYiTQXigJmNGU/u4ELS6fg4np
 9X7kHV0oSazDeGm8Ev6yFb8KRXg063nl5gXo4sc4PmSAD8PGXJOrphl
X-Developer-Key: i=tmenninger@everpuredata.com; a=ed25519;
 pk=nZPlfTnkwWNTqraxDCv+eNh7JBZRFxAoLY1xeLR6zXI=

On Fri, 11 Dec 2026 09:06:11 -0500, Jeff Layton <jlayton@kernel.org> wrote:
> The write congestion count, flag and waitqueue live in struct
> nfs_server, one per superblock. Two mounts of the same server get
> separate nfs_server structs that share one nfs_client and one RPC
> transport, yet each gets a full nfs_congestion_kb budget, so the
> effective limit on a server grows with the number of mounts.
> 
> Move the state into a struct nfs_write_congestion embedded in struct
> nfs_client, so that every mount sharing a client shares the budget.
> This also gives pNFS data server clients a place for their own state,
> which a later patch uses.
> 
> [...]

Reviewed-by: Tim Menninger <tmenninger@everpuredata.com>

-- 
Tim Menninger <tmenninger@everpuredata.com>
