Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282134;
	b=5L5ukPFV7zUNNaV7FxpZfxCYkzV+sFD7WKSHgeLGjp/9oDUD/HT6RMDAGgtlkxpWO8/c
	 MqMiQ8NMZrP1eTsAxi6fGwxfnAf/yhZ+46GdHku7daZqDwCB7b2U7FLcnmoAZYzhrdM4Y
	 cEdb/2s/VtIoV1slvaOfnuAsf96FmfYfq1rk5KcM03Drcf4aOC7Ec3t7pDNmO0Lt/Y37M
	 tIUGabk7SsqHlw/A00cRQJs8lfRRPJ9RBQKVLM9RMeoiv0RoNslGO97f3o9z3iKv2byCs
	 p6FGDOkDu0saNmUYvdF5IjKekiHKSwQhuTSGz3+pA2gr+eSYJYWiB+o7aJNDYMSxU3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0hmwfXEA6AUnJauQdxXZwlf2fyINYmXOwMEeG9BpAA4=;
	b=TdegirbUSyJbjYuMnNS2wiRNVUxfplj0aKsS+xXXjQx4o3FUBsu9G6XVpFVO8HeeMiom
	 RHOrBUlGsFwTQAKY0SaJl0tHNACOg6KY3njpx8zevHdnDLteEZUhBqLc3H1XLxoyOSB2w
	 8A/oqnnHkczpChCS1qDkab6Bh67SaOtdFfw4+gGSNF+8E0ATx6usnpdKzaME7Lk2+Ctl8
	 RgWcJvPmxmyKhdsbP7os3+OAbcx6EgCNQT9IPmRflVtxpB7Qs0nmr4ccADWBsmSqW+F0C
	 6PTV9qOa2AWy9kHJfCDXs0O5xree34zycJd2l1hwgzFhp325N1Kzzpz24XaI49BIxoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=Iw2YJoix;
	arc=none smtp.remote-ip=209.85.215.227
Received: from mail-pg1-f227.google.com (mail-pg1-f227.google.com [209.85.215.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2821B606A321
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 21:02:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2821B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=Iw2YJoix
Received: by mail-pg1-f227.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so2578204a12.0
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 13:02:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797282133; x=1797886933; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0hmwfXEA6AUnJauQdxXZwlf2fyINYmXOwMEeG9BpAA4=;
        b=Iw2YJoixMkYKVy9a0+cOgsP+fd+teZVK7V0INBLRXgcvVp0SVs3BPGUHTwUp7aX0HV
         APx5N9GYR/tvj9lPxVP15AaDjq9BgfUZf727EUR10P8LYtk4kePnzOO7cPw6OLIaRuGo
         2YiZusY6QQXiVrB7RcjVkuAKIvc1SuvrZDpOKTePZCFjK995LFmBNxpO8Zecr/SWu65G
         gqhUPHBWnDk4US85LrjFq/JsvpOR/RTKBk2BMGD8q9bc2hOmtowE77upopl42cA3dEFw
         +oVI+I8B+/yc+2uRn/3/i0okIOJuMqlIE9Zlt58w4jnc/ON3vUl7ImSXICkBN77HH2oy
         fT7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282133; x=1797886933;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0hmwfXEA6AUnJauQdxXZwlf2fyINYmXOwMEeG9BpAA4=;
        b=oWotMK0gnDo8Zrv8+RAUAn1ZwwlyWReUFB2a3jufBiOEeSwzEbINoVUZ50sLCkwJTn
         +lmyOHPfxqNv/23HJKLMcP6ytzV7dWZmTOsn/ORMc8mFV8Ib2zXJUhI1PgkLU9NX3qcj
         4g5QDctzGbzTKCAZXkjH2+EoEfnC52ObmZ9V7xsteoYAnDIfmwvgsJuoT4HJh/eBg/Ec
         lQdm23lowMs+UeYVvCC56Zgb/HbEaHxox8DodSVu6q+AwBQzBGt9skrbhC1vmKhn600h
         xe6AUummapLgVZaC33lT5JJTqkvd89/MIHQdko9eDcZ3wPoaTUtouOD241uCp7+q+BNo
         +MiQ==
X-Forwarded-Encrypted: i=1; AL+hErEurtPcOq4HmkO+PkrOPwIFfGYgmGREL2CGs5IElh71DeUsYOztmUBoGsbc2I13bJQGJW6zrQJpvUg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGz3igYoeRSVEEnuD1E9tTGCEy209VQOIMnhClQH2icEzexiYo
	XlxXd14P23Jh4izRZ/zZMai6WE8BIRhSTababl+0INiiTlELe/+ZOS2w03XjzsEVXH3UMPcppV5
	gzHhQa9k6cKyK56uTXPRvKfvm8hG+WRW952No
X-Gm-Gg: AZFdTZdoXBd5Nk7VL5X1jsFB6jfatPzGIoFkBVE+0/z9P68IPqWDOzDMVD+pKjxe/F3
	5TrI4YDsncX9KjVV9jlv+9Bc6OnxYIE7Ssjnl5A7i88UvpbxrYKPxrSwhGzkx95COZYvhNMJqQI
	U0He/PNEh3swKAlPdK8KEm5GT11WQgwB8FOvdOLG6WeSHkVYzz107Azi8169nY0VVRV+GkTn9eP
	BcRp+v67D8PdHrlGl5M7dPIHPjDcfN2VrHiajhvavK/92A0/E+fVHLC2Jtwft8QvzodG7P9opSK
	tT1rAb+d6FkxdDrE3BUzX4kZz/x0NcslbNwKDads9Irft88T3mt2xXJMDFEuWWcs46/NLtWl1Iw
	y92M/4ki0PAXTK2UVBADo+JeMwxlk5PPHRmCEUmo=
X-Received: by 2002:a17:90b:4a46:b0:3b0:abb7:3fdc with SMTP id 98e67ed59e1d1-3b8ea01166emr5989036a91.60.1797282133304;
        Mon, 14 Dec 2026 13:02:13 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b92b5b61acsm409234a91.1.2026.12.14.13.02.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:02:13 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 35BB03417A7;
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
Subject: Re: [PATCH v2 17/23] NFS: count an inode's requests by close
 generation
From: Tim Menninger <tmenninger@everpuredata.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
In-Reply-To: <20261211-nfs-write-congestion-v2-17-decc926ca54e@kernel.org>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
 <20261211-nfs-write-congestion-v2-17-decc926ca54e@kernel.org>
Date: Mon, 14 Dec 2026 21:01:31 +0000
Message-Id: <179728209132.3021263.14181561222570164278.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797282098; l=675;
 i=tmenninger@everpuredata.com; s=20261125; h=from:subject:message-id;
 bh=y1wOa6GrhFxKzRodUbjG2tGh8VHovisJutRkFCDw6TA=;
 b=xMDJ8x6E8OxVC0I9sqh2xJDBl/uCk7ZMJo95yHxsS2MrWP26AAoskb3WS7hPfcSS2OFR1aCXJ
 4lO5QQW6MWJCCeEXqaNuukOS5RwkiwcOxQsVHdeJizra4pOIwtRl9hV
X-Developer-Key: i=tmenninger@everpuredata.com; a=ed25519;
 pk=nZPlfTnkwWNTqraxDCv+eNh7JBZRFxAoLY1xeLR6zXI=

On Fri, 11 Dec 2026 09:06:23 -0500, Jeff Layton <jlayton@kernel.org> wrote:
> A later patch makes the return of a write delegation wait until the data
> written before the last close() under the delegation is on the server,
> since close-to-open consistency covers that data. The client keeps that
> data cached past the close(), so to know when it is on the server, count
> the requests that an inode holds, which nrequests counts, in two parts as
> well: those made before the last close() under a write delegation, and
> those made since.
> 
> [...]

Reviewed-by: Tim Menninger <tmenninger@everpuredata.com>

-- 
Tim Menninger <tmenninger@everpuredata.com>
