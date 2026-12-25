Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.111.35.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798217716;
	b=SDzadDAO+KDrlnTOdO9n42tdvQGwIBem9UmXWFkNTOMm+ydkiT2vT0xDAhdnvANhMyKx
	 1Tf/y71nTMy2Nng9t3WAynK4ceCOVvUCVZReFYNw5GLAHAyVe4A0NjQWuWDgGj6FcDAgH
	 vxNMdc9RcI6fPEx8O40MNrXngN5iSsX035ewbGyAzemfhc0vqQDlonFYF0sabGfeKUTYF
	 jl3AxNSd2rvdiK+QvaPDHtA2br8aBfx3UV3lpopq9bmqIkWF8/rqbsbQ/s4mJTds627jf
	 iMMwGm1kYJf2tmL38gpwt772LiBIqZ5DZZEB586OR1geuVyTvXL0IVly538SiSetQGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798217716;
	h=DMARC-Filter:X-Originating-IP:Received:DKIM-Signature:X-Session-ID:
	 X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+cSnBlb/xnWMM8cynyVE1+yPjr9hCNFzpe9Cj8wAfmQ=;
	b=XY03kFgmKF5aP/fanfh2bn9XbZHhqWTGugnZZyqSHFahRo1dMMDaZKsQt/fe1abuiSzc
	 +DcFn6gUAa2NvQVVGUBSppbCYYRdVVJjxAZllytzoLawKUSy5PsObNPbGVSCU3Dql/Sbk
	 vc+4RiQzDsfXhmvPtoIe1p2Efl/93PBwwAV0NCMU7cOjFUC4SrVlrEOHlpGViVWxhCWwf
	 utTe9ZOpJbr8wBhpz74l/mUcTde+RN1blp6whTyN9igsRGrqoyeEEf9XdX8kmkLPbA780
	 CXV2zdI7QrD1nbKlp1BccSZLVDK7qvKmjwY0QgRIcoGs5a2PwrironQraBURcegszcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=naver.com;
	spf=pass smtp.mailfrom=naver.com;
	dkim=pass header.d=naver.com header.i=@naver.com header.a=rsa-sha256 header.s=s20171208 header.b=crdIGFvT;
	arc=none smtp.remote-ip=114.111.35.100
Received: from cvsmtppost02.nm.naver.com (cvsmtppost02.nm.naver.com [114.111.35.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAEC4606A31A
	for <linux-doc@vger.kernel.org>; Fri, 25 Dec 2026 16:55:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAEC4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=naver.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=naver.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=naver.com header.i=@naver.com header.a=rsa-sha256 header.s=s20171208 header.b=crdIGFvT
Received: from nv1m-hmac-real-3 ([10.174.201.121])
  by cvsmtppost02.nm.naver.com with ESMTP id tGeC6M3GRVC4qpR6gdALpA
  for <linux-doc@vger.kernel.org>;
  Fri, 25 Dec 2026 16:55:08 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=naver.com; s=s20171208;
	t=1798217708; bh=e9KvNxPay/4Y8hS61Pt14DXxKx52bmM37ag8KaBrASU=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=crdIGFvTuzzm3u/+LLwpB9Jjhguw3++OBQg4xFld+jRNzfzjgJ26QjjD85y14nrXV
	 uMIGIfw6NAGDtKvkV+6Lqn7ehDGRPPXwYSkSjAqrrWGGd4OcmZFQvpDHncvGiTckmx
	 wP2i3HWH4qQwynqOwxKfoU/QzEF3o7hvIVqGV6Jd1sn7AHYGjOPTaVXV2yTfbq5RBj
	 7zRcqGU/lqJD8NMzT5FsDFWxqk0ny8m92qzdat9oz5SSPrvq/YdihvyebzYz1NEuRE
	 ytYl8FYEiVgUKEhCPhCkGRIzn40oeGw4jVn7s9brFTIIZRpDpblFoxoTtKqFxcS/at
	 TzTx2oSym6G0A==
X-Session-ID: ChqNl+uJTJWhMWr1QchbzQ
X-Works-Send-Opt: OfFZW408jHmqKBFnM639FBmmjAkYKxKdKxMdFqKlFXwkx0eFjAJYKg==
X-Works-Smtp-Source: YdbwKo2lFqJZ+HmXKAbX+6E=
Received: from localhost.localdomain ([203.234.98.244])
  by cvnsmtp007.nm.naver.com with ESMTP id ChqNl+uJTJWhMWr1QchbzQ
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 25 Dec 2026 16:55:07 -0000
From: Benjamin Jin <jinrudals135@naver.com>
To: alexander.deucher@amd.com,
	christian.koenig@amd.com
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-doc@vger.kernel.org
Subject: [PATCH] docs: amdgpu: fix typo in UALink documentation
Date: Sat, 26 Dec 2026 01:54:16 +0900
Message-ID: <20261225165448.16254-1-jinrudals135@naver.com>
X-Mailer: git-send-email 2.43.0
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

Fix a spelling error in the device-to-device communication description.

Signed-off-by: Benjamin Jin <jinrudals135@naver.com>
---
 Documentation/gpu/amdgpu/ualink.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/gpu/amdgpu/ualink.rst b/Documentation/gpu/amdgpu/ualink.rst
index e15c8621e5a1..9419deeaecda 100644
--- a/Documentation/gpu/amdgpu/ualink.rst
+++ b/Documentation/gpu/amdgpu/ualink.rst
@@ -71,5 +71,5 @@ when necessary.
 Device to Device Communications
 ===============================
 
-Devices communicate via a protocol implemented in firmware.  Mesages sent to a
+Devices communicate via a protocol implemented in firmware.  Messages sent to a
 remote node generate an interrupt on that node for servicing.
-- 
2.43.0

