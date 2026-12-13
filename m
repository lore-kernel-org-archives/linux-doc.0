Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179796;
	b=BT4czZq9MiE3++wObsgEeYHjxALrGUW9hGxXNmUFgb6Ba4s+pTAloStTuk+uIHqLNZKI
	 kug8/h5OmNLNpdgKTa7vncDFdISDtBubjNfuSBFAQFyI7Ua79GJSIISLEAz6D5JmKaLwQ
	 zTKYdgdk1bHWGGj0Ss823R6QNddrpd95WAL/7sZaUX5FMtsD/YKUZA7Gi8a5k1ADwQI1w
	 pDXmJ84SyRAU8odbkQNaHoM1PNdT0bjaHa4htcTNalrXBilT4WdfyNK95G1wOt4Rw+04Y
	 a7DTdxDJdzBJpRRJS/rZPWzeZ9zDcxjY6AocdLNw8m2E5DhmrSZxZbeUK5TdZNiWPpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179796;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ge5+h7tdmXUXgHCXkYX4JWqtxN/sg8RI/f6Ob31QFGI=;
	b=lLFUOOwkP4LuCIwMsHKztOjX5vRb2uuqeSq+xc9uzmA97eaL8zroRL9pXzCKFrR9q2Gs
	 Nvziqh5dnVysRtoq0YVnIiEnT5yLqmVU8NBE/QJcs8ibGpNnYvqqJm0VTo1w6ve/ulkNg
	 z1UFm+Huj3vSu76FPIgmY5dyH0X3U8BxlZwSWewq29ge5ucfQdiHNk0Up/WV+NAEDdeTI
	 L1ZdajhWITCb1nbr784UsZVNuFS9zVCUGzeTdU1C5wR+ke6aCq+fB92n2ojhYEKlgxliZ
	 PSOU1Lm21508h+IjNbIvXBhkhkUogmBuDVTYXOunMZW2gxl6Hte4DGNvYIrkb0ob7lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iCCW8OVP;
	arc=none smtp.remote-ip=91.218.175.195
Received: from mta0.migadu.com (out-195.mta0.migadu.com [91.218.175.195])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5C67606A327
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 16:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5C67606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iCCW8OVP
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ge5+h7tdmXUXgHCXkYX4JWqtxN/sg8RI/f6Ob31QFGI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797179793; v=1; x=1797784593;
 b=iCCW8OVPPr9GkFiI+YdLF5ZYrYR/C2B56rlpDMnaBlBqMDNt4MjmpRY8cl0FRrVQVuOGDnk1
 V58TEueUqaFUK716UUsoRczMWk9+oj/Nkclvm4qCDyzOdIzAKQZWQ6PCwLTFwG7LVDYct4phC0z
 S4fbCdhVemxjAdjhjN5gCh3w=
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b0caa2bbb1187ea7;
	Sun, 13 Dec 2026 16:36:33 +0000
X-Mizu-Trace-ID: b0caa2bbb1187ea7
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: diaa.hanna@tutamail.com
Cc: Jonathan Corbet <corbet@lwn.net>,
	Linux Doc <linux-doc@vger.kernel.org>,
	Mostafa Saleh <smostafa@google.com>,
	Fuad Tabba <fuad.tabba@linux.dev>
Subject: Re: Proposal: Initiating an Arabic Translation of Linux Kernel Documentation
Date: Sun, 13 Dec 2026 16:36:29 +0000
Message-ID: <20261213163629.3947803-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <P8MJBJV--F-9@tutamail.com>
References: <P8Hr5S5--F-9@tutamail.com> <87ik1322sh.fsf@trenco.lwn.net> <P8MJBJV--F-9@tutamail.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Diaa,

On Tue, 08 Dec 2026 20:30:54 +0000, diaa.hanna@tutamail.com wrote:
[...]
> As for the shortage of Arabic reviewers, I am not entirely sure how
> this could be addressed.

I've been working on an Arabic translation. The first page,
process/howto.rst, is practically ready, with right-to-left support for
the HTML output. I'm waiting for the next cycle, and I'll post it after
the merge window, in January.

My father, who's done professional translation work, reviewed it, and
he's happy to edit and review future pages too. Mostafa Saleh (CCed)
has volunteered to review it too.

I'll Cc you when I post it. It would be great if you could have a look
at it as well.

Cheers,
/fuad
