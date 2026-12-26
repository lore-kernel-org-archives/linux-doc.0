Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278573;
	b=M1C8sz17tOA3WGo77Gj6g1vNSMtmYQjU5KBswD9LzirCePb6ui8PTc5V0xNXwD5+WELj
	 g9R/+egSUSQqnpbAh0tH4l3x0wQHRNj+687is7PThy3ScA7cTrgTIWkZLwU635wrlotND
	 AkJKWIH8Q1THwGRX+QqkNX6Q0zvTlPGj4w6emYboEUzDJBZGwxtFR5P5e8y5Y7FffrIH4
	 JJmJad/+ZiIHC/ReclPreVl/9KQ2rk9keY+AmSmA7D2E+twkNrp/xnM8nhuIHCaLncLUT
	 QSCNohvUj2Vi/+pSpdO1fOxWzFdcvRfZe52zEDrYzvHIikWgsKXSVLdn8OZDwOeLkeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VDfiDj6wi0jRUi7Cu18lSSexZNTTuyKAo1TKfn7OxL8=;
	b=44tu9AP+HYFndRqfqypbY0P8SlKda6l48sim0xGzLT8Exff7kgPWN5c8Pu/yA4LVqhcJ
	 LNJw0eBq71r8c7nG0ViHNSlJfGlA/vvdrMs+ScfORw6lk4AXcfh4dMyG3QrWyHyJmvw2/
	 1KuLeCICifzqVGuiHv7L3vqLXhcCDeZHlYxqgwCY7g1yqGypvGpo3/TXD4i7sLODPiZpD
	 jMOUpnJ8k3aQXpVUi2gezglAV+heXSazdME79TWz1R3yDDrJH2lH3Es2pKF/+TvtTxMKF
	 jytn2gAyBZgbwbL6VVNeNtyQ4OU2pQKT+5nn+sDDtYowDs3I68s5ZFBmL8bgzODL7bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Q9+hA/PQ";
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57D42606A320
	for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 09:49:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57D42606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q9+hA/PQ
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f59c999af7so28730445ad.2
        for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 01:49:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278573; x=1798883373; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VDfiDj6wi0jRUi7Cu18lSSexZNTTuyKAo1TKfn7OxL8=;
        b=Q9+hA/PQ8EqtON77ootE4HWa1pbOYMlYC58WrStv1vTW4lW8/rzTxxLSw+6thZBT4p
         +Sms3BTfeZrJMYUtUiWOSLuNc/Q1dlJhwf+MtoF94N2eGQnb7wo/gaJMbC3rWH2nksG5
         mXV+NXxUQUwdIHzZAGjQxtlAlh+/KX8/Adnl/VWukb2gUHNCmmVcu6RFXV+d2piqVa0S
         d/+y/5vP3DgRq0bNV0M0SEEp3FQY1GQHe4T/nL/y+XmdxoAVJ1VptYKe/8zuoOF25M7K
         0vfD1ZezBVvIosz/NJVMyQkLe6SLJ2M2U8ul0a+OGf+NcoznNJQeGcblTouHUdlCm4QU
         E+/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278573; x=1798883373;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VDfiDj6wi0jRUi7Cu18lSSexZNTTuyKAo1TKfn7OxL8=;
        b=hRYMQ+3N0okoqbCAyiEY5AaITu3uu9tljbF4RTdTKuMrUNrkZ15gDevhDEEP76n4gL
         HNxa9TxzmDjj0d9B9G5vulFAXYFlTozVyiNxP35LCgpbAqAvJ2qTU0/d9k5BoUrCpzLh
         t2qcuknW8YX0MXf0iKDaFDdJY6HC4XNHXP1GC+LDKRqVmLBZHnj9qpnVHsxHm5dRARpG
         Vlw9Q+UfkxKAB7Oo7fTGPtK/cDIf7QI35OXZTI9D9VazKQaubutulMpYh5tLBFvKoIDC
         lD1GTN9wFLSHStRZV9UU88kd097JwM+DF5znm2esZj510Izt9oMS9nwmMOyzUEoeXWOz
         ETkQ==
X-Forwarded-Encrypted: i=1; AL+hErGRVbqvBZaolTtLTTS8Ub2q5hmn1Ec1QMi1a82Te8XdUHjXRiQTll+1vKfqDubHybWEqhlYlYLBWf4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFknjYFmr8HtHrZG1oyGGeQFqBQ55SRfeVCOmqnrkFnU2yqVL/4
	qS1Y3zCbCxm7TePbJDoYCNiZLvs6S6bwRFVPVftxPA+SaH6++hv1QbNq
X-Gm-Gg: AZFdTZdbQKEkBcaDh8AJwZnqzoLKjM0XgKnRoADQfqcAxZI+i701M6byyv3880KOQjO
	/XJnqA/2gqbfcmfV9mOYjyigvXgtDfLBPqiuXoM6gepBDqOo+8fHIGXN/U1gP0B22RzAtkzUHEs
	KVERSpDxZ7tYnWzTO0H2SVZGJkbnSDldG4f4nn/cqBGXbNcfi2w0atAXsq9zFe8XS1wU+t9yQwn
	wdBvibAPohxFzGyhIrRn48O7oAUJ+xF+VhaYVT9SquPwEosC86LFVPQ0EvNeByj0hgsm0i5AcGT
	XGJgJVoJEfdEPfgPTasRGZ61gHGS+4ErjRGHVualvhEvEmf6ls9d6UVFhfGlP0GZlCbXhXEl4Em
	lKdeLcBOPjYYvorecQ59UyDwiVJTec/E8/dJ/3z9Zvp16Gw5/rMgXzIicil0f4mMEopwaSDbW2p
	ccytNNxuBZ5PXiGUbhUMPEpRpy9xOlQCuF/5qF1yNbFU8phx0jpCdDVHGbGGrR4z9FVUlmWTnAl
	et/LIeYhyF+VHqTUyyagU7h2QugTfXtNdfWeNqsbIH+amvGAlvjw17JUL5n+G5F+j40l0YkyxWB
	hlvZavy7DBMpWydElUXWaUuVxDV2lT8bHlDT/SujLBijtMR6iaFJ+X0vLxgaCdCSMzEotbmQ02F
	/AkZGjeHjyViY6IBgy8h8FXxpc3TarS6IkUhoYO7QsbROgs402KG8bcC8Fr/DbYgp
X-Received: by 2002:a17:902:f687:b0:2f4:984d:5746 with SMTP id d9443c01a7336-2f7720fd602mr121862705ad.8.1798278572669;
        Sat, 26 Dec 2026 01:49:32 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.49.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:49:32 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: "Paul E . McKenney" <paulmck@kernel.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>,
	Josh Triplett <josh@joshtriplett.org>,
	Joel Fernandes <jfern@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Puranjay Mohan <puranjay@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	rcu@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v3 13/17] rcutorture: Test NMI coverage result classification
Date: Sat, 26 Dec 2026 17:48:01 +0800
Message-ID: <20261226094805.1081268-11-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226091355.1070781-1-kunwu.chan@gmail.com>
References: <20261226091355.1070781-1-kunwu.chan@gmail.com>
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

Test the NMI checker against synthetic console logs in readers, calls
and both modes. Cover unexercised paths, readers that
did not sample an object, too-old object samples and callback counts
that disagree after cleanup.

Stop if the test cannot write a fixture or open its output file.
Either failure can otherwise look like an expected checker failure.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v3
  - Handle an empty TMPDIR or one starting with a dash, matching the
    writer-progress selftest.

Changes in v2
  - Abort if writing a fixture or opening the checker output fails.

 .../rcutorture/bin/kvm-recheck-nmi-test.sh    | 83 +++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100755 tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
new file mode 100755
index 0000000000000..6d170bd64e096
--- /dev/null
+++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
@@ -0,0 +1,83 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0-only
+# Run the NMI coverage checker against synthetic console logs.
+# Usage: kvm-recheck-nmi-test.sh
+#
+# Author: Kunwu Chan <kunwu.chan@gmail.com>
+
+bindir="$(dirname "$0")"
+t="$(mktemp -d -- "${TMPDIR:-/tmp}/kvm-recheck-nmi-test.XXXXXX")" || exit 1
+trap 'rm -rf -- "$t"' EXIT
+nfailed=0
+ntested=0
+
+check () {
+	local name="$1" expected="$2" mode="$3" actual output_fd
+	ntested=$((ntested + 1))
+	cat > "$t/console.log" || exit 1
+	exec {output_fd}> "$t/output" || exit 1
+	bash "$bindir/kvm-recheck-nmi.sh" "$t" "$mode" >&"$output_fd" 2>&1
+	actual=$?
+	exec {output_fd}>&-
+	if test "$actual" -ne "$expected"
+	then
+		echo "FAIL: $name returned $actual, expected $expected"
+		cat "$t/output"
+		nfailed=$((nfailed + 1))
+	fi
+}
+
+check covered 0 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check no-nmi 4 both <<'EOF'
+srcud-torture: NMI coverage: reads=0 samples=0 too-old=0 calls=0 callbacks=0
+srcud-torture:--- End of test: SUCCESS
+EOF
+check callbacks-only-not-readers 4 both <<'EOF'
+srcud-torture: NMI coverage: reads=0 samples=0 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check readers-only-not-callbacks 4 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=0 callbacks=0
+srcud-torture:--- End of test: SUCCESS
+EOF
+check no-object-sample 4 readers <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=0 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check readers-only 0 readers <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=0 callbacks=0
+srcud-torture:--- End of test: SUCCESS
+EOF
+check callbacks-only 0 calls <<'EOF'
+rcu-torture: NMI coverage: reads=0 samples=0 too-old=0 calls=2 callbacks=2
+rcu-torture:--- End of test: SUCCESS
+EOF
+check too-old 1 readers <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=1 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check too-old-in-calls-mode 1 calls <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=1 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check missing-callback 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=1
+srcud-torture:--- End of test: SUCCESS
+EOF
+check missing-callback-without-readers 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=0 samples=0 too-old=0 calls=2 callbacks=1
+srcud-torture:--- End of test: SUCCESS
+EOF
+check excess-callback 1 calls <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=0 callbacks=1
+srcud-torture:--- End of test: SUCCESS
+EOF
+
+if test "$nfailed" -ne 0
+then
+	exit 1
+fi
+echo "PASS: $ntested NMI coverage checker cases"
-- 
2.43.0
