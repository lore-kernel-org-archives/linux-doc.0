Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797224925;
	b=isIq7Al5yFfuNHt5xMfxqrPZbEqRIJLjr92y7/9vaCoorH1eElTPPlCmuLhOXEIc+9KJ
	 41zleWYxC+RzAUNLio8N6l+1uy6OFFM+MVj4apY4SsxRfhC1+kA+pxnrDL/zMPMgVe0tx
	 AKOu9afb6jzt4DI8ia9bmxkv+QlLZfMo1Saq95n/K80G8DvU9rkYEMTaizvdyIURg3irv
	 UW8YqLtPkYjEGOWrWIvDYjM/8AkCFfRC1WQ4xhrG77ZAXhShIKxSYKLCTbt2MjCfaH80P
	 yWagraorl8y3XNr0PQunfzzQNWt5O7dnDJbFCs+VfYmRbBllmkMglePIn3pYhC5P3Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797224925;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Envelope-From;
	bh=Ap4JbjBB9Ag/18uVvmschPJSNobrBQoYI3AcOwBpG9c=;
	b=xiLj+UIDRKVEh1Cdur6UB4DNOTlYSAwejM1XNpOxerrE+IU9fHVwAXWLZ0MMwfho8Nl1
	 WFoec6I1J3uGuY0qPUI6o70u8vsA+whd34lWMamTaW6ltZrZs5fQhoBBePXye0XiekXQS
	 Cyra+KOerso5nOGKiaKuPN0Sd1hf9i2es2kBguuXEXnZAJrLBkEitGMyRLnzEd9NnTIuM
	 yvr/xbfRPg/Bl8PvrRfxu6jkmYoz2E/PVdt5duSnOa0nVBOV0UAPvXUO5GoGT7gRMbnwV
	 1okqQFnmD3YnlK/p6BVkDq3sjUTOSBrBTgLRS1CKBYmFOdhRZarH3uD9T6Nln2UikSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=gNzogWCh;
	arc=none smtp.remote-ip=198.54.127.139
Received: from out-2z4y-a139.jellyfish.systems (out-2z4y-a139.jellyfish.systems [198.54.127.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC32606A32C
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 05:08:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AC32606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=gNzogWCh
Received: from fedora (ec2-52-197-241-54.ap-northeast-1.compute.amazonaws.com [52.197.241.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jnp9C4n25z8sWP;
	Mon, 14 Dec 2026 05:08:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1797224898;
	bh=Ap4JbjBB9Ag/18uVvmschPJSNobrBQoYI3AcOwBpG9c=;
	h=From:To:Cc:Subject:Date:From;
	b=gNzogWCh3p5vwY78iaP+PSBsy9EpyWMWLoH52E2uNuHgCwbCsGuxaNi2wTJSuCH1G
	 0Fv+J9Den8Nd0PiyNnlRdReFqoIThXpHy+67f/kQbKmfjucJNlxYWM8HmFFlMZ1Ud3
	 UQm/KBrgFB9onywFxe0xSpSdmvw7DDIzHjtqn/LhzX5cTaMUvN4at5IAUZayRUGiZE
	 JF2cEqlCOobtraEb0wVcarTjnMMUn48el5qZOC0h3VS6oQZnTEtDKqIWiWjld/ntzT
	 LDaAvy+lr8gyiyZUQIRQxwpKQxb/kdseYOOSo/ARfruCRjy3K3AjKWw0N9dAat4sJg
	 +gGj7bmB8SYJQ==
From: Tianyi Chen <hi@tychen.cc>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: hi@tychen.cc,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] docs: tracing: Explain how uprobes handle file replacement
Date: Mon, 14 Dec 2026 14:08:08 +0900
Message-ID: <20261214050808.2913602-1-hi@tychen.cc>
X-Mailer: git-send-email 2.56.1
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
X-Envelope-From: hi@tychen.cc

Renaming a byte-for-byte copy over a probed executable leaves the
listing in uprobe_events unchanged, but running the copy does not
trigger the probe. Re-enabling the event makes no difference.

Explain when the kernel looks up the pathname, why a hard link to the
original can still trigger the probe, and how to trace the replacement.

Assisted-by: LLM
Signed-off-by: Tianyi Chen <hi@tychen.cc>
---

Notes:
    On 7.3.8 and a 7.4-rc5 build, re-enabling the event kept tracing
    the old file. Recreating it picked up the replacement.

 Documentation/trace/uprobetracer.rst | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/Documentation/trace/uprobetracer.rst b/Documentation/trace/uprobetracer.rst
index 01f6a78..b4ccd68 100644
--- a/Documentation/trace/uprobetracer.rst
+++ b/Documentation/trace/uprobetracer.rst
@@ -18,6 +18,16 @@ current_tracer. Instead of that, add probe points via
 However unlike kprobe-event tracer, the uprobe event interface expects the
 user to calculate the offset of the probepoint in the object.
 
+The kernel looks up ``PATH`` when you define a probe. Uprobes match mappings
+by inode and file offset, so running the same executable through a hard
+link can also trigger the probe.
+
+If you rename a different file over ``PATH``, ``uprobe_events`` still shows
+the same pathname, but the probe applies to mappings of the old file.
+The kernel does not look up ``PATH`` again when you re-enable the event.
+To trace the replacement, define a new probe at the appropriate offset
+in the new file.
+
 You can also use /sys/kernel/tracing/dynamic_events instead of
 uprobe_events. That interface will provide unified access to other
 dynamic events too.
