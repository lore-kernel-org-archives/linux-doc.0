Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.90
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828010;
	b=dldjfhv5t5sUbAbm6Dvz0XWPLvYLtLd7PSS6rnGgxcxore2E3jl1ExaBeweKXJyZE1uY
	 NuvEEtjKyPQ2cDUgpMLsKXRNGmKL2/1igdUl10VH7rSY0Zp0Z4qhpcrmTyt243gdytxgX
	 JwgCoZ64Pd88IaeO5cZgY82I0MC4P5gyNM8q3lS8lc+J7hH2KiVXk9cV0/W+EImJV0mp9
	 5XoFkrDcUK8rrdBkN7RP5pYxBeJR7v80r9HPzLOmrdhX9usYTDnSACDs158Tl445yuzJE
	 +uzobOEb0nRdR/FQF4SlGFDGOO79kXM2xUATQlf7Qcrr2tU9udu/S8xG8hdmmA/vqig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828010;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=0Ro3VAXec/a/pbycHT0fToOAlhVOsDjNIjxsK6x7Do0=;
	b=bnk4mK1HeSkvIkVE+4qKe93dV8952Az8s6MUwVoSHWJGTAq1HJyMQwib3pPzRFIIOsZF
	 hPcvlP6kq5P1jYg7sA2dT/Q8bhRZ4xdv+5JtOzJMOxs94GtLc0Quzr3O2zad3PUaHYa+g
	 UFQ5lpG3RbHYgx7ys22/bJPxvJN9Xw/+1twWmqj5XCdTOlfIGDYTPqidvT+79QBfioRuJ
	 cd4zf4ZmfwGTYbRC/qUfzmtINFaXVG0qBSnAk7uL2Qfi4L7TdLSJs079mcrVOS5wTLwXC
	 fnCUeinFSc3F+/FcfIUrTn4k6/rQqaWGlN7vDNH2DJHaPfodX/iy9eCrsxZyNkEsrhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JmMjnyEh;
	arc=none smtp.remote-ip=91.218.175.90
Received: from mta0.migadu.com (out-90.mta0.migadu.com [91.218.175.90])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED705606B526
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 14:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED705606B526
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JmMjnyEh
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0Ro3VAXec/a/pbycHT0fToOAlhVOsDjNIjxsK6x7Do0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796828006; v=1; x=1797432806;
 b=JmMjnyEhokuHpcHX4f4fnvid3vzHBwXYsQhhrd8WEoLhJZ5mNRBl88h4HoLhUgx5ZAK6arue
 ohAvzrLvNR/2fon8khpY6+NdK9tqjxIAH+w9xNkIOhZGxe3pMdZmYvDWq913R8Th3cJ6kfoawQ5
 K0epQ/+kZp7lKhaGe00NKPiA=
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 70529c2e5d9e2ff9;
	Wed, 09 Dec 2026 14:53:26 +0000
X-Mizu-Trace-ID: 70529c2e5d9e2ff9
X-Migadu-Flow: FLOW_OUT
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b869ea8224so13056a12.0
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 06:53:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG+ESRo+s3LsxlsCGOvDjJKTSu9SDIFiuirY6OGP5G2J01pfEwmM7FRv1PS9cD/9RBd++6TWW7S+h4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMdK6+/oMnEXC/6RI+adP0quNcX0ow0iZI+fs2KfEYuTxCwftc
	X1CKLCbgrh8MTx6qLxC6w31TMraUEpE4yHkDpSszaRlkmMvxXa1n0jIBDIexbxT9mZmS2D3nVjg
	VvgO7o7V1ZQcGPPkia81A4dF4TBhc+nT29JHY9n4c
X-Received: by 2002:a05:6402:23c3:b0:6bb:c9ea:bb82 with SMTP id
 4fb4d7f45d1cf-6beed037b27mr45821a12.2.1796828005496; Wed, 09 Dec 2026
 06:53:25 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260928152507.2116110-1-fuad.tabba@linux.dev>
 <20260928152507.2116110-3-fuad.tabba@linux.dev> <axlmAlb8ILqZKDph@gremlin>
In-Reply-To: <axlmAlb8ILqZKDph@gremlin>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Wed, 9 Dec 2026 14:52:48 +0000
X-Gmail-Original-Message-ID: <CA+EHjTwRxpe_8dWhuLfrGWf2Q3s1Yn12Bx8ZKgTd3fLk8F3MgQ@mail.gmail.com>
X-Gm-Features: Aa3M54qgXjQcVNAtotTtPZ4YAQCe7LBzmv6_zN4oN1EoiE3llxn1LVy0z4IPU7g
Message-ID: <CA+EHjTwRxpe_8dWhuLfrGWf2Q3s1Yn12Bx8ZKgTd3fLk8F3MgQ@mail.gmail.com>
Subject: Re: [PATCH v1 02/10] KVM: arm64: nv: Don't WARN on an invalid VTCR_EL2
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Jing Zhang <jingzhangos@google.com>, Karl Mehltretter <kmehltretter@gmail.com>, kvm@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Lorenzo,

On Wed, 09 Dec 2026 14:40:56 +0000, "Lorenzo Stoakes (ARM)"
<ljs@kernel.org> wrote:
[...]
> I think Mark said he wanted you to split this up, but since this is easily
> repro, could you possibly prioritise this one and send it out separately as
> a single fixup at least to address this since it's quite easily repro?
>
> Feel free to add:
>
> Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
>
> To it.

Thanks a lot for testing this and for the review. I'll send this patch
on its own soon, and the rest of the series in the next cycle.

Cheers,
/fuad
