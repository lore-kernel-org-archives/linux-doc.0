Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578954;
	b=S+j1ZTsbsSkT5byrovJBdbH+yql4z+kjE9Pop1IjNorSmMpYVbwzAdh3nLMqBDIZNhIs
	 8p3Gt8jzyCt3n0q4rWmRtws9Z9Hq0SPYTfdHeiuGjzectv+M9TiMbzIeiPL3OqycCjmuo
	 e9+dbIvIhQAHNqTdknTNhQpjCSLFmvIBba+h/owJ4P1IeEXcFkTV0sss1I4VedQubUEYL
	 ithhms7znnbOSm+qd2U5xWfVfFnKvM3NCn2DVL1SLFKOS72HJglAUZtllMBT5Ew1xhUiz
	 sxxEcvgCS6HVQsIO8XMU0oI+nYrbpZKNosALwbuZuYJkDYi1XqyJ0qi5iEPtFWpQpeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=fSpdFjc7VvWagL/3i8kelJ7GlamXJ1UkHyzH3TgYzsU=;
	b=1Z5D+gYh+ie3FJ2Lk/O35qL+js+UbwRllaFQ9AIIK8Qhf/yjTifTwB9uLWeGoGXGMlnA
	 ROJhyGiEOStcqO6f+g45pyt7g+Fqk9ZTzUHUASX9k0MSXLaW9MvqU9JenFmTT0n6wy7+n
	 1LAJBzlxjqwBSW2JQdDE0dbSDnoi+I3bfU/MWkmzg3VEbkwcMtgfWqoWepBbfDv4wysy0
	 KJNn9D5kM+Su+wL920aB8v29U858NnWHb4D2HwOtoNlmW6tZbwA12f2kWSUL+mHudLNZZ
	 mf6KwqVPBm9Vty9Li6ZihNMkv3cdpzQjVdujvxrerF+qQSH7PT6u+h7AQkXVnu9xY2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZimJP2+L;
	arc=none smtp.remote-ip=209.85.210.198
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DF10606A680
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 07:29:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DF10606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZimJP2+L
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e2baaf7599so1961384b3a.2
        for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 23:29:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797578953; x=1798183753; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fSpdFjc7VvWagL/3i8kelJ7GlamXJ1UkHyzH3TgYzsU=;
        b=ZimJP2+LVAkHPCdrjUJbrd2KHTqX81Bf34/Ws8CzCpmROpT+Tyy6AdevPTKgCwSi90
         MGprCwXiFM9r43UCuJMieJjwmlfD8Vlf50G3zuFiEXP09/URb0wTemqUsnmvVZjJZY6E
         /3S2NGYhFC2L8U/YYzoE8OIg6dySOuPdyGzqobFuWZ2lJ+9pRGE5DqazhkjexMhclqvO
         I05jXWTR8i4psFOVWLCXkjXhNosXpJlpnsAefoRAHRy825l1gw237qNz/cJLGQWVIikM
         1RXTm9PRwXOtqaikcbHAsJlYKVdTkVO1zsKJtGzUEE0VygIQllzpwC3pWtiCQjj8T0lL
         vmGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578953; x=1798183753;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fSpdFjc7VvWagL/3i8kelJ7GlamXJ1UkHyzH3TgYzsU=;
        b=IPdX2AtDNfXlcPqHM3hhFX1J0C+oZ4tzgSqbeKzetwkoCfZ0JsjYUzg1Mck8FgFyDD
         FBC9zA32Pde/ykIc+U+eSWNPiqQUYZx9pU+baux44L6t5Qibd1f3BzKGdrHuwBGW729e
         uaDPeaqXJ5HC0YrJC/IxfDd0Pn2BXv60WqmVyqPwqXZnrQ9rS3BiI/JfLnN/4izKUZW1
         pvjaMTOEUwEoIdwJNUCzRusqZaxbT1CIvp6Jq40jpSmk0Lvhwag44tm7otcumBWEAuy6
         6JHV65eKm9SiaNnk9YSryktvXc1GoXYlSjzxeBIV+OBc4WPmCInxxei/VFsK7Fn4s2NJ
         bOmA==
X-Forwarded-Encrypted: i=1; AL+hErFkoecUxWJA4cmVfdEkbsu3qjS7ZW163wp6Qsyhkv9l2xJ2XtXWmCxHAx3pPAFcDyu/Sh+AyUoOU8o=@vger.kernel.org
X-Gm-Message-State: AB4q+uESFtla1Wsydkk/6Rln2dzWdKotTxqIr3DEnFwxfX4zHPV0BU2R
	/tzi//OwVJh41ffw9PSvUf1/xktgXqBhRJwgl5yGsAQn/1RXhKrRc+de8qayR3b8KKDNsPPfmd8
	JmkRMsr7nsPDrs6Po4bpP9g==
X-Received: from pfbmy26-n2.prod.google.com ([2002:a05:6a00:6d5a:20b0:8e1:650:7daf])
 (user=cchihchien job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:929e:b0:8ef:2a3a:cfaf with SMTP id d2e1a72fcca58-8f22c5d3bb0mr1060595b3a.44.1797578953152;
 Thu, 17 Dec 2026 23:29:13 -0800 (PST)
Date: Fri, 18 Dec 2026 07:28:35 +0000
In-Reply-To: <20261218072840.122022-1-cchihchien@google.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218072840.122022-1-cchihchien@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218072840.122022-9-cchihchien@google.com>
Subject: [PATCH 8/9] PCI: Protect Device Control 2 Register with RMW locking
From: "Chih-Chien(CC) Chien" <cchihchien@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Lukas Wunner <lukas@wunner.de>, Logan Gunthorpe <logang@deltatee.com>, 
	Dongdong Liu <liudongdong3@huawei.com>, Vidya Sagar <vidyas@nvidia.com>, 
	Smita Koralahalli <Smita.KoralahalliChannabasappa@amd.com>, Jacob Moroni <jmoroni@google.com>, 
	Logan Odell <loganodell@google.com>, linux-kernel@vger.kernel.org, 
	"Chih-Chien(CC) Chien" <cchihchien@google.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

PCI_EXP_DEVCTL2 holds independent controls on a Root Port, including
PCI_EXP_DEVCTL2_LTR_EN and PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN, that can be
updated concurrently via read-modify-write accessors.  For example,
clearing PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN on a Root Port during hot-remove
below a Switch Downstream Port can race with pci_bridge_reconfigure_ltr()
setting PCI_EXP_DEVCTL2_LTR_EN on the same Root Port during a sibling
function reset (which does not hold pci_rescan_remove_lock).

Add PCI_EXP_DEVCTL2 to the locked cases in
pcie_capability_clear_and_set_word() so RMW updates to Device Control 2
are serialized under dev->pcie_cap_lock, matching commit 04af8a399fa4
("PCI: Protect Link Control 2 Register with RMW locking").

Signed-off-by: Chih-Chien(CC) Chien <cchihchien@google.com>
---
 Documentation/PCI/pciebus-howto.rst | 1 +
 include/linux/pci.h                 | 1 +
 2 files changed, 2 insertions(+)

diff --git a/Documentation/PCI/pciebus-howto.rst b/Documentation/PCI/pciebus-howto.rst
index 9cc133ccdeec..a25fae05623f 100644
--- a/Documentation/PCI/pciebus-howto.rst
+++ b/Documentation/PCI/pciebus-howto.rst
@@ -219,6 +219,7 @@ RMW Capability accessors (pcie_capability_clear_and_set_word(),
 pcie_capability_set_word(), and pcie_capability_clear_word()) protect
 a selected set of PCI Express Capability Registers:
 
+* Device Control 2 Register
 * Link Control Register
 * Root Control Register
 * Link Control 2 Register
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 8b0c6d0d7efc..353221062493 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -1413,6 +1413,7 @@ static inline int pcie_capability_clear_and_set_word(struct pci_dev *dev,
 						     u16 clear, u16 set)
 {
 	switch (pos) {
+	case PCI_EXP_DEVCTL2:
 	case PCI_EXP_LNKCTL:
 	case PCI_EXP_LNKCTL2:
 	case PCI_EXP_RTCTL:
-- 
2.98.0.rc1.299.g237ac43ce3-goog

