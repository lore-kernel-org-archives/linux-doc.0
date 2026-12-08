Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765902;
	b=yUC8EqCFGBulKDDfB25GBCDGE6uf3txh9/NUKnYDxeugBeJCGRL6/iy2kn1+UrmAtGkX
	 IdNgewgdTatcG4fRjA5XgsxSasSzPgXfmry/qZEPiXRGduf0JeSYaGYy3nSdDQRSWCUYa
	 dY4jWSqZpeyExE62iF4ifaZ2+ZAKCarh6E1PKmK6hsfzD2s15ELFBqLFxXwtYWJ4WaT7/
	 BS3MsiOH/PYNUPl8N++GboAygYc0TwPbuSgjpQb04v7hu5pStBmVlyXvq80kqXsYOxLCO
	 Nx5U5q0K27xWq/2Of8obF45PpQDdoqYTMrF2pgsXVORfE305VSEfn/xMydd2JHSX4oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=8eSWFdkkaEOMnS7hznSne9EuMnnU7BEuOo6dOAXbWYc=;
	b=JXsC0XITudvcR+WHIDay96HHJlPW7328U2HW3NepcE+FEvlKsfNhgdhdv5/VH+fdKFRm
	 X+7MmoPybCsj0vAlRJ6Wp7LjZ2+UCNla50v55AThqUN/b6dN86+HiZq3nWUXI1IeeVpFC
	 w0u+H5slmkCwEe/JDL2/RVw3iVo31R7Lvs3faFUqb4fdavwMJA1vNcIzgvh20fClusCBi
	 Z5UKbc2LEMwGI6v4NHWi9m/HJe4s6kWl2iOYxhOaEAVnu9YDodW/PougPDAlCpSh2npHt
	 PbvtBYKIXJruspag49gL+6QIDQSHk6QdlNLV6dn9a8V0oyC/ZN7QMcnwjISO8tILIkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rY8hPYol;
	arc=none smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E1E6606A682
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 21:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E1E6606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rY8hPYol
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-679aeeddc6bso330294d50.2
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 13:38:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796765901; x=1797370701; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8eSWFdkkaEOMnS7hznSne9EuMnnU7BEuOo6dOAXbWYc=;
        b=rY8hPYolt4rFpFZOo341xR2Z6pl3sikqVWsYAxICjEMMptKnjPV8LhaZ3/dK7+gRcD
         6EZJYzVsgbpvGe5G/qBI7ai/2pqDW/hpttQJURvqFT8EVafZg26Ob+bYGBVOd4Vi/luK
         4gFCtnczEA+Ok8WlGXIK2uAPMzOpqwCf/EWYQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765901; x=1797370701;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8eSWFdkkaEOMnS7hznSne9EuMnnU7BEuOo6dOAXbWYc=;
        b=sTxgH57qURNi0wG/v+nFO8p3yHHHLePfxV68867cYJsZ4cwdliN0SGMfQJDxLxIXAJ
         sTeuNsFEulEX0W/KJr80xFalWOuz/iUiHZyvzFpJj2y0Z58LNbKetHxJvg9jmQf5JM0e
         VbCGce0z4Pce66nq4auaf4Yyye337kr4ec9+AamV4L6Im+udKhY3NzEC4eXlxEKlTysp
         0k3a7uzJb3wzTXPX3WXGm0pKJucIIqYBxvz1LdzCwP5RQLJ+rUTc8csOW4pFRxH1NK/8
         rTu/9q0IcQc2r1vfojOztQBAqjxVOEShmROUyBLf0fR+o8up7dJHmTeVtUe2L4gYhmcD
         06bw==
X-Forwarded-Encrypted: i=1; AL+hErHogslj8RTIJN7EfDHYr3OYWgvFIXRLrHCZexk/SmwehGajwzGLW54rJy1hFghLcepOy8FifFNbEkI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTEFo+FDjbzP7nEMQaxXiIeXiBF+fmDN1EQm8R5rYDnsNjqTpM
	NJKswJVwbxaGRG9whgRIxnC5RM37BOJTfFBmd/Nb9QkNkpbEayLRNk6/2ptcCmNGvr4=
X-Gm-Gg: AZFdTZetEBxln/vTBRLs8ysk8qh6nzwe+T76vhOwE+4Xc8cGIjdLlXpegAd7RoOA/NR
	zRW/Idk+jUFEhKFyZdb7lj3TQFWC2akvmUP4hsmOZWX1kujdHFdzwlscpJz9TtWP4xo6fDL5Uf9
	4ohwZp5XRV1RAADqNkatpwN4BrOPJ7UcyCYjqSd5X+AKeWJHGbWUl+FNj5oBgaY0/q7HMQkQ36l
	/Fq07KzUoJno8XJ3RvvAQFnHJv3VuxfzDTuQwHOURKbzIzBZkaZkwxwGor8NJBnqI/DR9K4mDEG
	eF+oDDdCW7+GxtjRbwNcpObvroqFwY6loLv50BaaDtiIUp5FQuzNU94+zUzre7XcXOo0a19Xvr7
	eRBCV8Cdv1A4D/sjkkJJOAdvUNnU8vQrcgMXyrRNOeYo7W7H/pNEpTrpatQMQHagY/WWEOEHbJC
	YiUJ0TLWh7xoj95rL08IXwKwFPFeGkXAd9vY0pKWYuAzcNY+ZVmgadgOzCWxwJdpTt4Qciw2jUu
	ROL9hRb4UYiTW80dwYKlDyhDXFLKyCkfecd/SD6mOv8ffT1RgzDGsqFcfJa+X6M8hUkkhDL9y/1
	46echHGC9diJ5nZz7wZQ8hcEShFY9v0XJYmLIHtJ4ZQkyzG+vyqT9vZN6px7Ahr3S6+LUkzsmNk
	rDCP6ohebxwSJifmCoKOCmU/sxKAw6GmEV7h4G7da0G2+HmfTnBxfLmAbI/NCWphU/I2wBZyqBW
	tDTtP2rx2JZJgcEJ1qA1qH7VngXxi2TezAvlu5pEVG6HlZFFDPk9jkTlC5/WNDGSD2RfVmo9EyH
	BN2jhYzk2Dq0qw5YHY=
X-Received: by 2002:a05:690e:484c:b0:67d:bbf9:11d6 with SMTP id 956f58d0204a3-6802dabb855mr111010d50.60.1796765900603;
        Tue, 08 Dec 2026 13:38:20 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cb14e8csm385862d50.23.2026.12.08.13.38.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:38:20 -0800 (PST)
Date: Tue, 08 Dec 2026 16:38:18 -0500
From: Chris Down <chris@chrisdown.name>
To: Baoquan He <baoquan.he@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, linux-doc@vger.kernel.org,
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
 kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] crash: Don't report a misaligned crashkernel
 offset as memory in use
In-Reply-To: <axdes7eMVnwwV0kk@fedora>
References: <cover.1796675686.git.chris@chrisdown.name>
 <aee3971352153a06f24f3c650a1d81d3c8ddec8d.1796675686.git.chris@chrisdown.name>
 <axdes7eMVnwwV0kk@fedora>
Message-ID: <axh4ym1h9uVJWh3q@chrisdown.name>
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

Baoquan He writes:
>Please also take care of non-native native english speaker, I am sure
>they need look it up.

Fair enough :-) I'll use plain wording there in v3, and in the docs patch
too. Thanks for the ack!

Chris
