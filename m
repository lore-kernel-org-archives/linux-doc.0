Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891883;
	b=BaJR47v0DxT5PeO75OscEWDHCG2Wb36KZ63hrBMmMglSTF4wbmabkIUKHSw3PstiDDj+
	 NQgXKeq5CdlO3lWBCOZrt/5zKSOJl67RTlsAa5hi0o5HncB+7FlXWR92rnWw9RFGk1Hf5
	 U4ZoLYg+nkY9C0DxIYXRYtHStK2f/V8v+7qPNGaaJIsp3FAYLLFaWxYmAmcubfweKgJyc
	 wI8bKO4M1mChRRlHH1T3yHWAZujDhnYmiTmOAJLqD9k4qsvVKFl6XgX0LlIWI780k1Brx
	 6foSs7QmCaMGD7W5wwhxA/+RijGUKFSnCyYAziteNAIc/puKJctxf2ZrgjKoQ45TB1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=buFrn/RF0KLI9z7WGEHO44WCc5pA+QCHEatm43eKn/w=;
	b=fMIMewCWZtg6l6FYGACq1Sz3PMAGev1iYAp+PqeDXqvPLLCvFd5+hfb3/pvdd9vBrAJD
	 KyWhD8xxbHFdav2zVe0fwKuxVW8Oui3UXILxXyScxfad0mxplqIc0MaWIxLxOYXWFlRWP
	 8F2qoXRvtNPNiIqAmD3OmqprR/HYxACBr/krOtofDLpufwXD7I3mWAiwN5VWbPyMOzrnG
	 6DADtOg/9nqhBmFcfmO4iga3zEUr/eBZVmjRlOqia0889gcvQth43eIqIJmLI4vDQ3kFI
	 F6TQkhW0cwFpCOezhVb/RWh7mLWP1YlHXT3W9h5OzdZ7gmGlmNCeq5IzJo/8gMeiRZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="N0/uTnR0";
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D89F6606A31D
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 08:38:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D89F6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N0/uTnR0
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce174c97d2cso192785a12.1
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 00:38:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796891882; x=1797496682; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=buFrn/RF0KLI9z7WGEHO44WCc5pA+QCHEatm43eKn/w=;
        b=N0/uTnR0Pc9geqFaCDpXxedHr1kchAUdiUIYQtpMa56JuD3QGPw9Q/X3c0fXAwDHmJ
         az/KbO72zjbMhatbE9n8u8d+J0jGoEBABV5GoWQ8xqz0tl7nMIg2NfXwC/Vw0vMNritj
         YcX+xL8Ut1tNnzcgDV3zcNye8/PHpmg12Vx6IvNZJX1D6e5ESnTTPPJ1b+Cij74Sz40r
         oKT1q2EjTBOQikl5krVncHAQxdt2oSSzXDBX0fENki9pzTcReVsylGV27a9clhIBZSK6
         0lwW9wOAXUned+XcVSpaCSglKab7ui9ajNnVlb/ka9KhIeo5gnlhSXWAwrE8osgS4T6i
         O86g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891882; x=1797496682;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=buFrn/RF0KLI9z7WGEHO44WCc5pA+QCHEatm43eKn/w=;
        b=QWetP/v4e6PMHRBuTZLPMZeq2t8g+YLfreikUeeRx3okHX/3N4rGE2dl5BTN8piKyj
         1DRVG4Z55BA9aounWBjXEr+rRlB37vNkFvMOqPnvaeNT69avI9gsh3KB111tvgXYrKIz
         qQYC5wmTiXzci+9vOpjU/E3PQSDPp25C0lPzYf4Sjm9KN0i/tSCa48XV+UwfZjikMaTm
         CMB/uzeaRZnPqeanLNbx7zR9PbMMHigr7noi6j2UDDE9OGolMBxm/Z2eJiZg338aBDOb
         LnSrgVQ3FCDmgV/aF8JjRf3/JzsnrqOOwySOZblv2TTHKdTdcleM24Bp+J91sa853Hf+
         n1AQ==
X-Forwarded-Encrypted: i=1; AL+hErGbKy9Uaju9u4yxiq/g2o4z7Ja5IY4ZOka6H+uainvz7YvfI4RrDFjo0q5Qc/WrzTk21+xCDaUaPHo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/iIMjNyaXh7i6CxAV3mPYL/yXcd3ZbcI70y7/Nu/jQXk6VlQOR
	jOumkI71VhmnRaqTstq3y8QkOx8oasUQ9u8sG1GLz+1V5VDzGWd7cX1E
X-Gm-Gg: AZFdTZekszs+v9piTw1fJYybPaYL3wD0kUQ/Vhn7L05w3eWXTusvq39OafBze/uVjx1
	cviei/VbY34gw9kV7oZOsD6ALWTX7U5uG0ZRfUrlT4j3Alf+Qjh1lwP0j8yTj3EABsiVQhbmyBu
	Sdtx2QZO5D3M+vx9vaYlBHUWvCvFb84trCDV6DEQC+qpuXbfMINBDJrHlhjRNfuQR4muOOZI7dn
	2kXtqIAPHAjifdeQyuuHBfFDRcaKJ2IFLjEbMhE8F125AaatfwxVVMmaVqf+E9gQP4y906aSa+u
	/ayn5s/WpMgqMm93kfsQEeAXfatQ7cTYfkdB5oGmQS3GwdUaCln0qxkNbUfRYoxTHdTp+y8nDXE
	BAWRs8xY9JToFDVProSPASOu7h8fhFhvx5Gz0tdgsMj6e/HNkCFhmX1KTg0PnncF4u1RzP+gNig
	uwVcBJave9GeTnzq1UiUH1zdMFJGSTuCiPzUJmI0aSV0WNg1xy2kqrXSrlYqL6rz8+gAIWKvkEA
	2zXX6kbD8iPuTAEFOB11M94sqR9HLqmXj8KxJhJ++XaW1QHfjp1uJrZO+vHk3mEBAOb5IeRGRgK
	Cw5a5E2G1b5TqeKbQIsDlsQSmtttN/FFbQ==
X-Received: by 2002:a05:6a21:9098:b0:3fa:cfec:2270 with SMTP id adf61e73a8af0-41c5ac08cb8mr5244736637.14.1796891882162;
        Thu, 10 Dec 2026 00:38:02 -0800 (PST)
Received: from dreamer-R7000P ([52.141.46.75])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17473f884sm3034572a12.20.2026.12.10.00.37.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:38:01 -0800 (PST)
From: Haowen Deng <denghaowen59@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next v3 2/2] selftests/bpf: Cover CO-RE integer type differences
Date: Thu, 10 Dec 2026 16:37:24 +0800
Message-ID: <20261210083724.1489-3-denghaowen59@gmail.com>
X-Mailer: git-send-email 2.56.0.windows.4
In-Reply-To: <20261210083724.1489-1-denghaowen59@gmail.com>
References: <20261210083724.1489-1-denghaowen59@gmail.com>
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

Use long long in the type_based___diff fixture where the BPF program
expects long. On 64-bit targets these have the same size and signedness
but different BTF names.

Include comm in the local task_struct to check that plain char array
elements match across BPF and kernel builds. Also check that neither
signed char nor unsigned char array elements match the kernel's plain
char elements. Testing both makes the check independent of the default
signedness of plain char.

Codex assisted with adding the char regression cases and running the
CO-RE selftests.

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Haowen Deng <denghaowen59@gmail.com>
---
 .../testing/selftests/bpf/prog_tests/core_reloc.c |  2 ++
 .../selftests/bpf/progs/core_reloc_types.h        |  4 +++-
 .../selftests/bpf/progs/test_core_reloc_kernel.c  | 15 +++++++++++++++
 3 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/core_reloc.c b/tools/testing/selftests/bpf/prog_tests/core_reloc.c
index 98b3c5fb1..70c05059f 100644
--- a/tools/testing/selftests/bpf/prog_tests/core_reloc.c
+++ b/tools/testing/selftests/bpf/prog_tests/core_reloc.c
@@ -559,6 +559,8 @@ static const struct core_reloc_test_case test_cases[] = {
 			.comm = "test_progs",
 			.comm_len = sizeof("test_progs"),
 			.local_task_struct_matches = true,
+			.signed_char_task_struct_matches = false,
+			.unsigned_char_task_struct_matches = false,
 		},
 		.output_len = sizeof(struct core_reloc_kernel_output),
 		.raw_tp_name = "sys_enter",
diff --git a/tools/testing/selftests/bpf/progs/core_reloc_types.h b/tools/testing/selftests/bpf/progs/core_reloc_types.h
index 6d758e74b..38d9a3c0a 100644
--- a/tools/testing/selftests/bpf/progs/core_reloc_types.h
+++ b/tools/testing/selftests/bpf/progs/core_reloc_types.h
@@ -14,6 +14,8 @@ struct core_reloc_kernel_output {
 	char comm[sizeof("test_progs")];
 	int comm_len;
 	bool local_task_struct_matches;
+	bool signed_char_task_struct_matches;
+	bool unsigned_char_task_struct_matches;
 };
 
 /*
@@ -990,7 +992,7 @@ struct a_complex_struct___diff {
 		struct a_struct___forward *a;
 		void *b;
 	} x;
-	volatile long y;
+	volatile long long y;
 };
 
 union a_union___diff {
diff --git a/tools/testing/selftests/bpf/progs/test_core_reloc_kernel.c b/tools/testing/selftests/bpf/progs/test_core_reloc_kernel.c
index ee4a601dc..38f145c2c 100644
--- a/tools/testing/selftests/bpf/progs/test_core_reloc_kernel.c
+++ b/tools/testing/selftests/bpf/progs/test_core_reloc_kernel.c
@@ -22,6 +22,8 @@ struct core_reloc_kernel_output {
 	char comm[sizeof("test_progs")];
 	int comm_len;
 	bool local_task_struct_matches;
+	bool signed_char_task_struct_matches;
+	bool unsigned_char_task_struct_matches;
 };
 
 struct task_struct {
@@ -37,9 +39,18 @@ struct mm_struct___wrong {
 
 struct task_struct___local {
     int pid;
+    char comm[16];
     struct mm_struct___wrong *mm;
 };
 
+struct task_struct___signed_char {
+	signed char comm[16];
+};
+
+struct task_struct___unsigned_char {
+	unsigned char comm[16];
+};
+
 #define CORE_READ(dst, src) bpf_core_read(dst, sizeof(*(dst)), src)
 
 SEC("raw_tracepoint/sys_enter")
@@ -109,6 +120,10 @@ int test_core_kernel(void *ctx)
 		comm);
 
 	out->local_task_struct_matches = bpf_core_type_matches(struct task_struct___local);
+	out->signed_char_task_struct_matches =
+		bpf_core_type_matches(struct task_struct___signed_char);
+	out->unsigned_char_task_struct_matches =
+		bpf_core_type_matches(struct task_struct___unsigned_char);
 #else
 	data.skip = true;
 #endif
