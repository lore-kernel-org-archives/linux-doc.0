Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282104;
	b=HwcYhylIksuomGvfQEJWGK0GHuPAqlGgEZgmByapgxpQrRXPq4zMmm3apKQDFjUpRShb
	 UNpJE81ILf8q6lr7dTfu9pCwjIndyqAS4XTxEHfTfbkZV5Aj+9PtoehbXUHq7Tap9vbvW
	 sKeusSLqJiGUeAIc5Dylew1LOQohgaetmGYoK1q4g8JLqM8OrwQw32CCHXLuswRPgd4Ly
	 b7hDaT7VozIDXSuyyxSHDwKeFec8KRKVLjxYhji+vH//pj9SsvjhE3kWNCAykFlaqNVVd
	 fUjrovqG5pB9CIr0tgrkv9I+yb3JoGdEqOTXuSBW5aVgZ4cuCnBV23om5B06ov1Aheg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BVUFuNiZXI3Mye9F3y9CfaMZOJrgtNV+Ks3fXo44/lI=;
	b=L/+AHjIkkKGjvwyC6DU5A94GJpPoEP7P54ME1/M9kjeKZMujepMERpf4vl8leNKANRDr
	 0GZEyV/t4bF6hIVVEHWj9pQR6nzlxt3DFIsF+ykQNhJFGjr1h14xZO4Q8MM0jUFX9t7F+
	 1oolBEE7VZAy2hMo0dBNqc6vkWaBuFuKNZl8kuHX8X2esxW4vNzjvWbQ/c4bArh7KlNg5
	 KFQzxSqBEoN7VGnLTb/UvLQxcXcmi7KDEi6PFEMgZx10wyLFuzVtzbNHSxuNPyR+lb7V2
	 NahbhFocHFuVleD/yty8v2DRoOaef1kSJ6dsMQXC5vCMjDQuvYw6RopGYmzsyr6yECg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=WgVB5zLW;
	arc=none smtp.remote-ip=74.125.82.228
Received: from mail-dy1-f228.google.com (mail-dy1-f228.google.com [74.125.82.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F34A606A32C
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 21:01:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F34A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=WgVB5zLW
Received: by mail-dy1-f228.google.com with SMTP id 5a478bee46e88-3874cf36e63so5924462eec.0
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 13:01:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797282103; x=1797886903; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BVUFuNiZXI3Mye9F3y9CfaMZOJrgtNV+Ks3fXo44/lI=;
        b=WgVB5zLWquTnMzZBMrC4oRl0EtwAcGftsKx9CPbqdumjh99FMLnV7+u+fNHYpK0Yv+
         aabp8olwpG68VCwFslWnSajnYk2RaC/bmFMc198xP7AQmkCpa3iVF+W8YSCsuoGCM7Py
         yl+KuBr4P4cfJvm+33JJd2MXTfB5tcrJfrpyPsyLa6D+2nd2dv9HxXcCOoQjDsOyDbOt
         RAG5UQUOLZRrrvGc1ae5VGh0V7mNAFOpXaHIGRC8E3PVcPLR5nvG6+f5qC6HP78+kePp
         yFK+Y1S1ZggcdP5tgEQ92c2m8evpXjmXDRt+1w8iS6pzVyFZwDZxKc1iHoy5QqchrSLZ
         UTQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282103; x=1797886903;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BVUFuNiZXI3Mye9F3y9CfaMZOJrgtNV+Ks3fXo44/lI=;
        b=rf/uHT02UBdI6y1DSDorKvgwcReoPv6HtaBRpx4D9SZSpCe2uvE0rAecdAUQpF9Adp
         F+SPHGHKdYhM8Ln9exrhCM1wG6/K8asNh3HfD4wC2eEyO6+QXcwxbU4OIvBf+IpXghmG
         jTdCg5mhnCD9VkrXKD1CDKgrlv7RsK7AMa8uHTR5Zs/rjtJVLanIXitWOh1hnaef3B3Z
         lKEHed8j49mCE7rrKt5LeRUw8cUNo3dFXW3LhWyuKa5hfJXSuNe8CHsk0k/O9XH8pUTF
         748cBdRBrtWq3VvtAsAKajO9mAGaSKtx2xTAbebrlH9OZyAN2iGPNE4B1diusHmcDm6b
         doVQ==
X-Forwarded-Encrypted: i=1; AL+hErEPnbJrZX89+NG5b3RenJNnwMThs4gvzs6SkEBI9zeFGKNxEzxgS2M5AtFqRbuLPYbSaCxCuWhguiU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvGh8m+vyzg0WCQybGL52CLmPC3WGJDQ79nHQR5TdeH0EloaVB
	iawlV7sP3CBUOoz6145//PGen+tVzmcnCdkf3Jaw3iBKyXgPK0NqmsVf7pnIxy0w+CtYtx36S8w
	3wiwZHxWfi5rWznX0TLXfQuQSViudb3VlcywY
X-Gm-Gg: AZFdTZcWWwVCoKfbqlzJmwT9azrEpDZGuZePXzWDmoPIBuua+3/GKpyFLOtDy1FuXSq
	iV9QOqdltVufUkDc0Veeli+2PqdYiImhXifW02A7N6yzzSwvczopQe2m9k+Yg+zalEjrMw57YOP
	tilH+ljmpKhzG6DbfhxLc5v6CWlHoVsxLwxIAnFalkcywE/yaR/5PKs2/gXQO5Mk4oS0eRiTHrM
	i6NWKNFTGmTCupkT9PXD19qwoLb7YUiphD/k6rTXRAm0EmzJtZt82Y9cds0PCKQxFNJrwBNsIbW
	/FXucrpY7I9Ka2tPymKTQYoDdyef9ajEJXlWC2YkOkbRwqioiEyFM280vJpUkG4gUaf7BEoXPsF
	RKLFx+mzmLHfVU7os8oee705xwFdbDqPI1J1U9TQ=
X-Received: by 2002:a05:7300:8184:b0:36c:b7b4:407e with SMTP id 5a478bee46e88-389fc953506mr9069923eec.22.1797282102987;
        Mon, 14 Dec 2026 13:01:42 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-389f76ad6bbsm966685eec.10.2026.12.14.13.01.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:01:42 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 4035634180E;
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
Subject: Re: [PATCH v2 19/23] NFS: add nfs_flush_notify()
From: Tim Menninger <tmenninger@everpuredata.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
In-Reply-To: <20261211-nfs-write-congestion-v2-19-decc926ca54e@kernel.org>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
 <20261211-nfs-write-congestion-v2-19-decc926ca54e@kernel.org>
Date: Mon, 14 Dec 2026 21:01:31 +0000
Message-Id: <179728209144.3021263.14145783729329973431.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797282098; l=1119;
 i=tmenninger@everpuredata.com; s=20261125; h=from:subject:message-id;
 bh=KEKN8yoC7uenJ2V4TsV/hpzalENsVkNNUw1s7PLO+Lg=;
 b=XyCzCJbSegqHn/lxmD1HcMB9HRABnKYSnodxmUCqr/bgC89cMn3vQagzlFWWx44nnWuCexPTN
 Z/L3ITjs6j1DpD8MnaDug092Eq58RNecNeYNZ7itAsTyt42SCo+0XZ9
X-Developer-Key: i=tmenninger@everpuredata.com; a=ed25519;
 pk=nZPlfTnkwWNTqraxDCv+eNh7JBZRFxAoLY1xeLR6zXI=

On Fri, 11 Dec 2026 09:06:25 -0500, Jeff Layton <jlayton@kernel.org> wrote:
> The next patch makes the return of a write delegation wait until the
> data written before the last close() under the delegation is on the
> server, without making anything sleep for it: not the state manager,
> which handles the recovery of every other file of the client, and not
> a worker, which an unreachable server could tie up.
> 
> Add nfs_flush_notify() for that. It starts writeback of the file from
> the nfs_flush_async() work item, as nfs_flush_async_start() does, and
> sets NFS_INO_WB_NOTIFY on the inode. Once nfs_requests_before_close()
> reaches 0, so all the data written before the last close() is on the
> server, written FILE_SYNC or committed, a new ->writeback_done() rpc op
> is called, once. That may happen before nfs_flush_notify() returns, if
> the data is on the server already, and it happens wherever the last such
> request goes, so ->writeback_done() mustn't sleep.
> 
> [...]

Reviewed-by: Tim Menninger <tmenninger@everpuredata.com>

-- 
Tim Menninger <tmenninger@everpuredata.com>
