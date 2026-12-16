Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432259;
	b=azaUuxLc+ocRJtVELPOndY743SlK8hAu7FFcJl5YYdlxpZCv/ji4z3RgsIWVWKf/uX0V
	 3u6hk7tFo0F2jhy9lqU3WcUyQ91QKebyTgsriPJTbwXtPEoiPRq7e64UE/iW6+kqbjFYS
	 y9DmUaS9AoAZaRFKQuGY9jz5aAzERrieleKrgmyLHvrMzdMJk8lb+YjOQkuDnjpdGiVab
	 TFpCQQD9bQpJygdLi5H6eVRVXTHMGbhUp7pACB+w3iLM22YWUwEKjn5R98wsn6qFBUAs8
	 6zFG88wra7UKFgg02KiAJcyTdIJtARZvl6Elkr9HZW5qNVkJImxoVomnPUzvv18ES1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432259;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=VJJsQ0WoF9DN2dAuLMLDAvtMtm107Xk2YYB6ngrZep0=;
	b=DxtHDb5SQ0wOXstNwH+c64uDuf9ErzC8KcG9lhuLzsQenf14v7vG4UbTQz6LN4YGxD8K
	 Xn3vND+LF2cSn516GrZ+8MmMEyJGLiGVJQxHAoLU9a+IC3va0Wllzn0/hcJeRk1aRMoM5
	 mqDMc+VtJneEvU1UfqyMHCscNCzJNzZfEsrFiEPOBmllzIkVwadTj2lQlMa5vuDkmff6Y
	 n91wUqDmpYlqFBXVg/gLocnNyH/PJVe6jPaz6uK9YmuFd/Voe3YK7wmD2YMA1uGQVzccW
	 EoSl/WzkJobNV/DKkEjc/b5c3Y749etNy4JvB9jsZdeD/DkTK6Me9XEbONLxnm0f8MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QC1iyyvc;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FC53606A31D
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 14:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FC53606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QC1iyyvc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797432257;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VJJsQ0WoF9DN2dAuLMLDAvtMtm107Xk2YYB6ngrZep0=;
	b=QC1iyyvc/XUxouHh0XGJjGsbHKJnWuWvTvixSi6Qu191nQ6T8M1kGuCjyxgMola7Z14Ar5
	+BcCLDZP3/fYFnMYmY6B9HNVjOkUP+vBS49VbAsJFzp+qqq2OFjwQTM5TQV6gPEwF+AM+R
	F2d1v3jpJGpjyF+z6cOh+pXgJxE7uCo=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-111-waa6WZ8RNTKSEuIfZvEMUA-1; Wed,
 16 Dec 2026 14:44:11 +0000
X-MC-Unique: waa6WZ8RNTKSEuIfZvEMUA-1
X-Mimecast-MFC-AGG-ID: waa6WZ8RNTKSEuIfZvEMUA_1797432244
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 865531956044;
	Wed, 16 Dec 2026 14:44:04 +0000 (UTC)
Received: from tglozar-thinkpadt14gen5.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id B034E180047A;
	Wed, 16 Dec 2026 14:44:01 +0000 (UTC)
From: Tomas Glozar <tglozar@redhat.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Tomas Glozar <tglozar@redhat.com>,
	Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	John Kacur <jkacur@redhat.com>,
	Luis Goncalves <lgoncalv@redhat.com>,
	Crystal Wood <crwood@redhat.com>,
	Costa Shulyupin <costa.shul@redhat.com>,
	Wander Lairson Costa <wander@redhat.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH 1/4] Documentation/rtla: Expand main rtla manpage
Date: Wed, 16 Dec 2026 15:41:36 +0100
Message-ID: <20261216144139.352716-2-tglozar@redhat.com>
In-Reply-To: <20261216144139.352716-1-tglozar@redhat.com>
References: <20261216144139.352716-1-tglozar@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

rtla(1) contains a summary of the subcommands of the rtla tool, as well
as a short general description of the tool.

Expand both to make it more informative to new users:

- Clarify that rtla uses ftrace and tracepoints for finding the source
  and properties of real-time latency.

- Add a one or two paragraph description of each rtla tool, together
  with a comparison to purely user space tools in rt-tests.

Also, link all subcommand manpages (rtla-osnoise-top etc.), not only
next-level ones (rtla-osnoise, ...).

Signed-off-by: Tomas Glozar <tglozar@redhat.com>
---
 Documentation/tools/rtla/rtla.rst | 50 ++++++++++++++++++++++++-------
 1 file changed, 40 insertions(+), 10 deletions(-)

diff --git a/Documentation/tools/rtla/rtla.rst b/Documentation/tools/rtla/rtla.rst
index 6df1296b8cc14..84df3d6c6b622 100644
--- a/Documentation/tools/rtla/rtla.rst
+++ b/Documentation/tools/rtla/rtla.rst
@@ -13,25 +13,55 @@ SYNOPSIS
 
 DESCRIPTION
 ===========
-The **rtla** is a meta-tool that includes a set of commands that aims to
-analyze the real-time properties of Linux. But instead of testing Linux
-as a black box, **rtla** leverages kernel tracing capabilities to provide
-precise information about the properties and root causes of unexpected
-results.
+The **rtla** (Real-Time Linux Analysis) tool analyzes real-time properties of
+a Linux system by combining a real-time workload with integrated kernel tracing
+capabilities.
+
+Instead of treating Linux as a black box that opaquely creates latencies in
+the workload, rtla makes use of ftrace and tracepoints to classify the source
+and properties of the latency.
+
+rtla supports both polling and timer/interrupt-based workloads, through the
+**osnoise** and **timerlat** tracers, respectively. See the description of
+its subcommands below.
 
 COMMANDS
 ========
 **hwnoise**
 
-        Detect and quantify hardware-related noise.
+        Detect and quantify hardware-related noise using a kernel thread reading
+        time in a loop with preemption and IRQs disabled.
+
+        The hwnoise tool is similar to rt-tests's hwlatdetect tool. Unlike
+        hwlatdetect, which uses the hwlat tracer, it shares the osnoise tracer
+        with the osnoise tool below.
 
 **osnoise**
 
-        Gives information about the operating system noise (osnoise).
+        Detect, quantify, and categorize operating system noise using a kernel
+        thread reading time in a loop.
+
+        The tracer uses tracepoints to detect IRQs, threads, NMIs, and softirqs
+        interfering with its kernel thread. Time bumps not attributable to
+        either of these traced interferences are counted as hardware noise.
+
+        The osnoise tool is similar to rt-tests's oslat tool.
 
 **timerlat**
 
-        Measures the IRQ and thread timer latency.
+        Measure timer wake-up latency in a loop using a kernel thread or a user
+        thread interacting with the tracer via a file descriptor.
+
+        Latency is given as three numbers: IRQ handler latency, thread switch-in
+        latency, and return from user space latency (if measuring a user
+        workload). The numbers are cumulative, for example, a thread latency
+        number includes the IRQ latency as well.
+
+        Additionally, the tool can pinpoint the cause of a specific latency
+        spike by stopping at a set threshold and analyzing tracepoints from
+        the tail of a captured trace.
+
+        The timerlat tool is similar to rt-tests's cyclictest tool.
 
 OPTIONS
 =======
@@ -39,11 +69,11 @@ OPTIONS
 
         Display the help text.
 
-For other options, see the man page for the corresponding command.
+For other options, see the man pages for the individual **rtla** subcommands below.
 
 SEE ALSO
 ========
-**rtla-hwnoise**\(1), **rtla-osnoise**\(1), **rtla-timerlat**\(1)
+**rtla-hwnoise**\(1), **rtla-osnoise**\(1), **rtla-timerlat**\(1), **rtla-osnoise-top**\(1), **rtla-timerlat-top**\(1), **rtla-osnoise-hist**\(1), **rtla-timerlat-hist**\(1)
 
 AUTHOR
 ======
-- 
2.56.1

