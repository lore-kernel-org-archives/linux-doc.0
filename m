Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275189;
	b=w206t3N9elg+pMbEN63oK+w6G3PP6E7zPN7N8qXUP26XSe4azmtHfnD5qxeQra7ghEa/
	 77FMrWci5yKzLSeIJD7YjuOf/fQkj3eixBYUnApfSdMKxIvR1ymXcfJhMjvie84ONkFtn
	 p3ISzm+5qMhcOhsdwfBwLyupmUvhOyVX1jtBwrNd8ROXYeGrX9lwTg3PKGJusf7Vjul4i
	 aFqiyTay/0UP8HN836rJZHlFduYQaI3H6ABHB0eKBAMGVHnt6VPibhqN+j7QZO6N1uZuS
	 Nl1caa+7uSEqxMUg8xQUPm5iRlMpe21Z9sTLln+uCTzCRUbidkUr3bQqKRBuhfedx+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=gcYT4CI3yFOqQaunYEME2wgU4mhp37MacdbMnHic2s4=;
	b=d0CS0sgby0moLC6NHgf4sppBCk04o9VGbhyEAK34iEQ2YeDht5KkaASVxQ8QansIG1Hi
	 aipAKc0mtN8bQChhnZb6rzwXVhbAVZZyV8OCDeULk9ctjIM/uQGxMmnakxpPnQzK3EuJj
	 /Zd92EyoDBO4+h08cGxL4aCW2kxQ1RvlID/bnN8y9POkFVAYql+LBML7gDzNA1s3+mU1x
	 tLqPhcncVj3uUjXlJu52tbsl8eimnpKawOldRMf98XAQEp+tHBGzfBPCWoXipo0jNUjJ5
	 cdmzqRh7XOyyI9dRwX2UjDPwkD/e3rlc03BBqhUlVcYgbU3D017wNx6tdndJuobbLlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vipinsh.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oCBGg3RF;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 457F7606A697
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 19:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 457F7606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vipinsh.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oCBGg3RF
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71b270fa756so1866eaf.1
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 11:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797275188; x=1797879988; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gcYT4CI3yFOqQaunYEME2wgU4mhp37MacdbMnHic2s4=;
        b=oCBGg3RFftZizfqvHYKtOyi+6jUo0kmaIx3BrYWo67YvBHWmz6P/65jjXRu4kZl62b
         0gOoWVIk6Eaxq+KSqcumWIeEvFHRS56soEmMEdMjWfzxeupjTcjOEGVjbiBOIWT6ClXa
         nCiCsUtfsk58EcX3sR/uAEz7XZQ1w70WT+zbu4/LlALfOYoIb/4mhlCrO9ORo+zMSwiY
         jGS4HtQqduD57X52MMBvWCPP0G9JhNKddPNLlWJM7JFp2hFbRpeoQmk/i1vlLjwclxFj
         xg1KVZTO7zUu5R15ZGijr7qQFci2JYR+ne8BTA0gR/2y9Pyt1jo3gyuTGRDQxnfH1+HP
         Mr4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275188; x=1797879988;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gcYT4CI3yFOqQaunYEME2wgU4mhp37MacdbMnHic2s4=;
        b=GvqoKNMvxuQFh48EVHP/6KWlNEqG7KsG3CY4eUyyRC5AGF1MmAn7+9SlDkGRCGpWZ5
         ku8B8svSoriLDG9VsXaN8rBqQtxcPiuxlslpA1ypoZtJ/qtZ0UI+koQXp/lizPWc0joh
         P0cltbRoVC1JPMNDqtlR2fypOQJkxS6wasD7JPQGrUHu/HfRdGTgKwDbC9rEKeAPPutL
         fof/MjoBSzqmuwNZ4VZgQQhnk9DHiz61Ncabtq/KqM7c9JXvt9LAvNwaDRqbez/y5pol
         hpxHgF8zi8viz9Il9FlrwuJMbOwcnFZr0lJcnT4MiOqpPMMV4IhZ9QrLpCGOYPL+9r6W
         ldcA==
X-Forwarded-Encrypted: i=1; AL+hErGMTGFHAj681edSrs2IivxQpxJCrz5wANRTkbVaonoBFamaPAlLtOxASQI9zJ9n2LWqBtSaRDj6KvM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+IMVgM4Bq+oZpKvauhToIhmyUVcEn/2Xxi5z0dgi7ugpJHZiod
	JqC1qTzIECWd2r5O5vzBnJ/2Lc1C/hW0FgRnfEeoiYQZ3zEjIcVE1y7RjlDPmu10PtHimr8KsdI
	LQaKZjR7rOw==
X-Received: from iokk11-n2.prod.google.com ([2002:a05:6602:830b:20b0:9c4:1f4b:e117])
 (user=vipinsh job=prod-delivery.src-stubby-dispatcher) by 2002:a4a:e70b:0:b0:71b:cf7c:6062
 with SMTP id 006d021491bc7-71c6b61545emr3637294eaf.69.1797275188017; Mon, 14
 Dec 2026 11:06:28 -0800 (PST)
Date: Mon, 14 Dec 2026 11:06:12 -0800
In-Reply-To: <20261214-vfio-selftests-config-v1-0-bab31945668e@google.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214-vfio-selftests-config-v1-0-bab31945668e@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261214-vfio-selftests-config-v1-2-bab31945668e@google.com>
Subject: [PATCH 2/2] vfio: selftests: Document kernel configuration fragments
From: Vipin Sharma <vipinsh@google.com>
To: David Matlack <dmatlack@google.com>, Alex Williamson <alex@shazbot.org>, Shuah Khan <shuah@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
	Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="utf-8"

Documentation/driver-api/vfio-selftests.rst describes how to pick and set
up devices and run the suite, but does not mention how to configure a
kernel with the required VFIO and IOMMU options.

Add a "Kernel Configuration" subsection under "Running Tests" documenting
tools/testing/selftests/vfio/config and the architecture-specific
fragments, along with how to merge them via scripts/kconfig/merge_config.sh
or "make kselftest-merge".

Signed-off-by: Vipin Sharma <vipinsh@google.com>
---
 Documentation/driver-api/vfio-selftests.rst | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/Documentation/driver-api/vfio-selftests.rst b/Documentation/driver-api/vfio-selftests.rst
index 06e1e70f4416..936babeb84fa 100644
--- a/Documentation/driver-api/vfio-selftests.rst
+++ b/Documentation/driver-api/vfio-selftests.rst
@@ -24,6 +24,24 @@ Running VFIO selftests requires a device bound to the ``vfio-pci`` driver.
 There are scripts in ``tools/testing/selftests/vfio/scripts/`` to help with
 setting one up.
 
+Kernel Configuration
+--------------------
+
+The kernel configuration options required to run VFIO selftests are listed in
+``tools/testing/selftests/vfio/config`` along with architecture-specific
+fragments (``config.x86_64``, ``config.aarch64``).
+
+To merge them into an existing ``.config``, run:
+
+.. code-block:: sh
+
+    scripts/kconfig/merge_config.sh .config \
+        tools/testing/selftests/vfio/config \
+        tools/testing/selftests/vfio/config.$(uname -m)
+
+Alternatively, ``make kselftest-merge`` merges the config fragments for all
+selftest targets, including VFIO.
+
 Picking a Device
 ----------------
 

-- 
2.56.1.987.g2ec0ab4260-goog

