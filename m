Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796475325;
	b=kHkd2MEh5VA//Xg5JsZLJZAWIZyAVVNIMceFLoEwzlxO0NM43BVi99PStjjHgUqdqeAL
	 6jp+3RPwOulvbTWEsnys14stLYr7fzbJ+f482bku5jjylP5Tbukk+HwFbabIgN4W73AsA
	 WMf9maMr10qBJ3emBCtcwsHfLc3Ln+NqKitx5QlXMZDz+YAsTkezJG/orXCVAcg4RTnYF
	 70ABLIDoctI9FksH7MNcmJt5RI18PmB1I5JlqyZDl062RdmkYuSkg1aQ/T16VN2G1PU+Y
	 2ivA9xSeaZQo74pKTmIAEixVkF867TU83GcRqhF6ITP04uInPZaZKJplygjxKZl4fWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796475325;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zD1TAdVoTYX529xInwTezvb0IrnS6flkU64l/nhWZak=;
	b=fHE3ubnNllP8v/J7cIO2lwhUHSA5+jsA02HvRbElpQUeRHOY/mHTT46foGcHYSN91eME
	 hnEKcOP37PHYMT0K0ikDwfr7Bu1rWDJviYdh96AFLpcyICiMWnOSQcmkHPqzb6QlRYj0x
	 SnVmmXOvCzvNigWo4bL2Bp+kMXQWcIEeQsYrR7vj/UUPW3hewWGrEnMciuCDJPPQT6UC6
	 YTUV763MxZurDltwhhSH9Pr62EH9OWY9GWDflRKtEO1DYig1hkzc0WCHlH24NWmxcIOzi
	 Lu/+qSp8SWy9ga4V7+OEFOEeckepkc/+Uq5AK9IwVCBlOFkZcGfLLguj/oxJ+db82FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LU8M4o3v;
	arc=none smtp.remote-ip=95.215.58.27
Received: from mta1.migadu.com (out-27.mta1.migadu.com [95.215.58.27])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C8D1606A330
	for <linux-doc@vger.kernel.org>; Sat,  5 Dec 2026 12:55:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C8D1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LU8M4o3v
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xxG+IFjU0oTowU7hdTmadIWSyN0eY3ZjX6O5Ybj2K34=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796475323; v=1; x=1797080123;
 b=LU8M4o3v5IAE8zcVE1axMjriHhpDDL8tFAgftedYUc50VttmWe+O5Kn8Hyfy5uepEZL9yUHd
 ys6fC+UtvJqO2Vu9mxt7XwlHOubBEapwoYaFpn5v4KrvGF6SJf1ydA8Z8VPTB9UsIK7xtqOwl+N
 tRpe+56rMyWbfN7wXcRIBSmA=
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a355863bf056dd4c;
	Sat, 05 Dec 2026 12:55:21 +0000
X-Mizu-Trace-ID: a355863bf056dd4c
X-Migadu-Flow: FLOW_OUT
From: Md Haris Iqbal <haris.iqbal@linux.dev>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Christoph Hellwig <hch@lst.de>,
	Jonathan Corbet <corbet@lwn.net>,
	linux-doc@vger.kernel.org,
	Md Haris Iqbal <haris.iqbal@linux.dev>
Subject: [PATCH for-rc 0/3] block: error injection delay fixes
Date: Sat,  5 Dec 2026 13:55:05 +0100
Message-ID: <20261205125510.29717-1-haris.iqbal@linux.dev>
X-Mailer: git-send-email 2.53.0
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

Hi Jens,

Please consider these for the current rc.  They fix the error injection
delay_us option added in 6bd856cc9996 ("block: allow error injection
rules to delay bios").

1: fail a delayed bio if its disk was removed; unbinding sd while a bio
   is delayed oopses without it.
2: clear BIO_ERROR_INJECTED in bio_set_dev(), so it only covers the
   device the bio was delayed on.
3: copy the flag to bio_split() splits, so raid10's discard split isn't
   checked twice.
 
Tested in a VM with null_blk, nvme-loop and scsi_debug.

Claude helped with the fixes and was used to review them.  I went through
all of it and tested it myself.

Md Haris Iqbal (3):
  block: fail a delayed bio if its disk was removed
  block: clear BIO_ERROR_INJECTED when a bio changes device
  block: copy BIO_ERROR_INJECTED to the split in bio_split()

 Documentation/block/error-injection.rst |  6 +++---
 block/bio.c                             |  2 ++
 block/error-injection.c                 | 10 ++++++++--
 include/linux/bio.h                     |  4 +++-
 4 files changed, 16 insertions(+), 6 deletions(-)

-- 
2.53.0

