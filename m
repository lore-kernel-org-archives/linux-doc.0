Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795890468;
	b=FFkviBT6jYsYSMWzvzMW98MWubM2KwtQ2+beHUqEbB8SlLUHqUIQZrXlFzkXvefmaiLu
	 Vl68ZV34eGYA4w7G4XUW7YdNb8xHpNDG4tAhFN4OPZsPSpYVoVCOia6wJyEXAeNVwjY0I
	 i6rWqKG98842ToMdmamVfMG9BtoujERms7DUyr/pznYYic8NHLD90Dbd6PqAKgryJDj8r
	 ul5ciRNMH8hIoUy60B2xpDQyhihW8njcHKrsEEbjIML4ZUMQWg+ZPSxI9ltsJ47gEyJZv
	 a4EhTSEgj1DtczbxsL7g1YvjzjwFm9hn28yLTnUSwImYzYNugksgUqoxTw8t1Ry+/Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795890468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=blzEuNqgIadr6KeAt3Je7rqRIX5fb1fdefZEWhfO2PU=;
	b=ibtilt1owSxk5M713ya0vRzywGscfc2Qq82T1BY1RD1WUvxH4glEkitgJqTxZlKOgEqM
	 gjPHMdyKd6IsUqN2txkiaqE7hWgj4rq2pe4l4ZV1CF+US+H954hX+SBixH6jO1edUoZPA
	 uIfwPPAFDc2B3Wvtd8wqc/q5avKZbaPokEu2ljCjrnIUgq13wUQNbtOGUbqImTBXlzsa5
	 rgpkA5r/6nacjI8SsxT7eEsjlt6/ixZdhYknV9Jyiju3N4jgXAJ0cHrqoxzMFW2jxP7G3
	 1sl7A3EuhmJ+YnOJTBrgsw2FMGgg2FzS0kcbNAyNOr5cbvj/MNJ66uYsvmy+VGRA/Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ShlV13Dm;
	arc=none smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 652FA606A697
	for <linux-doc@vger.kernel.org>; Sat, 28 Nov 2026 18:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 652FA606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ShlV13Dm
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-679a2b5fe87so8271204d50.3
        for <linux-doc@vger.kernel.org>; Sat, 28 Nov 2026 10:27:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795890467; x=1796495267; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=blzEuNqgIadr6KeAt3Je7rqRIX5fb1fdefZEWhfO2PU=;
        b=ShlV13DmPp3DKPxGhrVn1KjSRjBTW4Fpa+vT7u5yW0lWaEnd/PF+7BXy+jctqm6uxe
         M7vlRXdga8hN8wwJ9T503nqrvzwfH9O5FMtuFKXNS92rcH6IhL9mrgY3WVJw2DCKrWK+
         /sy0UCInsbIx9W5LMLxWCE7Jkalp1DRgs//og=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890467; x=1796495267;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=blzEuNqgIadr6KeAt3Je7rqRIX5fb1fdefZEWhfO2PU=;
        b=oLZiFMb6PP5BJ9Lq46b7R4lM7uCLD8NQK9vZixitIdHNtkmrHh4+XKbOjeIqaB23pz
         numaHh3GgCN4xlwPP+mArcMRYA96HyrJO59SxZelji9z4T1YL0lLzG3G9RnJgxpiOJL1
         SgpGiN7Olp5R9tioYCnL+/YHYGXIAEToH9FtSgDO6ucW8OtRjNnA0Ka0hPui82JTnRmE
         lmFfhtFoY0UzTWFoCwixqxxLAAKyozoyYIK/dp2mOW9xAM84Ra75yDSfd2CMqJkgy06j
         CscVMJ5tJV8oKmYcWhk8cuptcG5dbOgwXKOdPiYzkfyeuOey2lhbwu3fzJavGDArLrwK
         EeBw==
X-Forwarded-Encrypted: i=1; AL+hErFzMuB8zlwtG0qvrDvGsGhU+nxbWfduG0Lno/7jMdv7rWIP7t6WRLhuE3jd3G2hYCTisCOqYVHPWiI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zFvZg3Lhq0bf/mgv78wUrfd62WeZ3TcolB49BIqeJpKSqa6Fw
	g+2LmrFuJJXQuR1TIykUvqmUMWw9PmTvSPEJaQwfFOrJBQBvhb7r59rgRf+K11g+pxY=
X-Gm-Gg: AZFdTZeTTAI0CrzzhUjhy2C3Jyx/1pmFBNNfrSzytyIqH6Cr2QxKBYYQYkE9rZRV7kM
	4NAoywMS3EMvUZLCdsnAgb75W/yRG+2K/HfnZY3DkQTYmrm2eN2NFa994ZKg11EFsJKX2pxKluf
	DvK9BOQI31ojfsGrkaNfGEDFB3QFFvt8k05fbBnIwrHHojtCDI3j4wR/QES9/d20uhhS5Y8pSpk
	1YkVewJ14Hl7n04PR2zCGeuBpmwJqVScRCKCya92Yj9XiHCFeTMphTWP3JUoYkd8lUkj+Mw6tlZ
	y9UGona4InesBIc0i5qxZB3OSlOoWAQU5phDEbLLpuUB7T7uEuzq2Gn4JFXWw3AVh9KYgOKVHpe
	Uqt1cELM2dFOegLbozmyZUWymyFKc429AzTnGwGh7uu2hvOsy0r6U0Lf5LLyQ3lTbqS9LPLmcTD
	0POzH+gInq8cPJvMlkpuQ4+phW7ypef6TO3ANr08UdAyqCCT5zYruLw9sU93jMB6nTXGJvwaYQH
	AgyKP2adCoymZZstrSPE7bCPLJeVtcYoDR00QRnlwMXjTXmTd3mJVf3VouivLveVz+L53GUn81Q
	rswBjPuWCMfnAjob6Ua/b5aOxJeXguxhSSKag8BVRzvXZK6iLYnuG3S/zNtwDc1XsstslJlG10z
	EZj8qVp1sbHcGTlOtoztIJai8G0Xh0QEHV+eDWBOPwJ/L9tJze0yb9mFfLOnSDOUEwdMfisQVxZ
	Np8shgYBe3aEXs9XyezHnKFjoLvetAf2CF1QSjwDLfpHwHr2XpyO7XvzZApI78F1GdOtseo7N8X
	+ZAnU2O75vE9JUKV1yDMxQ=
X-Received: by 2002:a05:690e:151c:b0:67d:b34c:9f06 with SMTP id 956f58d0204a3-67df449f814mr8018760d50.96.1795890467464;
        Sat, 28 Nov 2026 10:27:47 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67e6aeb61d7sm2519526d50.3.2026.11.28.10.27.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:27:46 -0800 (PST)
Date: Sat, 28 Nov 2026 10:27:44 -0800
Message-ID: <768ef2de1ebf9cea6f1e43027dddaf09d901c2cf.1795857773.git.chris@chrisdown.name>
In-Reply-To: <cover.1795857773.git.chris@chrisdown.name>
References: <cover.1795857773.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 7/7] selftests/liveupdate: Check handover revival, sequence
 and memory stats
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
    Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>,
    Baoquan He <baoquan.he@linux.dev>,
    Jonathan Corbet <corbet@lwn.net>,
    Shuah Khan <skhan@linuxfoundation.org>,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kselftest@vger.kernel.org,
    kernel-team@meta.com,
    Breno Leitao <leitao@debian.org>,
    sashiko-bot@kernel.org
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Extend the handover stats test to cover the new files. On the first
boot, kho/incoming/state should be none, liveupdate_num 0, and both KHO
sizes 0. After the kexec, the handover should be revived and
liveupdate_num should be 1.

restored_size should grow by at least a page each time a memfd is
retrieved or dropped. The memfd in the unclaimed session is retrieved
last, once everything else is done.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../selftests/liveupdate/luo_handover_stats.c | 74 +++++++++++++++++--
 1 file changed, 67 insertions(+), 7 deletions(-)

diff --git a/tools/testing/selftests/liveupdate/luo_handover_stats.c b/tools/testing/selftests/liveupdate/luo_handover_stats.c
index f18df79dda55..850d2fbb1dcd 100644
--- a/tools/testing/selftests/liveupdate/luo_handover_stats.c
+++ b/tools/testing/selftests/liveupdate/luo_handover_stats.c
@@ -10,6 +10,7 @@
 #include <libliveupdate.h>
 
 #define INCOMING_DIR "/sys/class/misc/liveupdate/incoming/"
+#define KHO_INCOMING_DIR "/sys/kernel/kho/incoming/"
 
 #define SESSION_CLAIMED "stats-claimed"
 #define SESSION_UNCLAIMED "stats-unclaimed"
@@ -28,13 +29,13 @@
 /* The first open starts deserialization. */
 static char state_before_open[16];
 
-static void read_incoming(const char *name, char *buf, size_t len)
+static void read_sysfs(const char *dir, const char *name, char *buf, size_t len)
 {
 	char path[128];
 	ssize_t n;
 	int fd;
 
-	snprintf(path, sizeof(path), INCOMING_DIR "%s", name);
+	snprintf(path, sizeof(path), "%s%s", dir, name);
 	fd = open(path, O_RDONLY);
 	if (fd < 0)
 		fail_exit("open %s", path);
@@ -54,6 +55,11 @@ static void read_incoming(const char *name, char *buf, size_t len)
 		buf[n - 1] = '\0';
 }
 
+static void read_incoming(const char *name, char *buf, size_t len)
+{
+	read_sysfs(INCOMING_DIR, name, buf, len);
+}
+
 static void expect_state(const char *state, const char *expected)
 {
 	if (strcmp(state, expected))
@@ -61,13 +67,13 @@ static void expect_state(const char *state, const char *expected)
 				   expected);
 }
 
-static unsigned long long read_number(const char *name)
+static unsigned long long read_number(const char *dir, const char *name)
 {
 	unsigned long long val = 0;
 	char buf[32];
 	char *p;
 
-	read_incoming(name, buf, sizeof(buf));
+	read_sysfs(dir, name, buf, sizeof(buf));
 	for (p = buf; *p >= '0' && *p <= '9'; p++) {
 		if (val > (ULLONG_MAX - (*p - '0')) / 10)
 			break;
@@ -75,19 +81,45 @@ static unsigned long long read_number(const char *name)
 	}
 	if (p == buf || *p)
 		ksft_exit_fail_msg("%s%s reads '%s', not a 64-bit unsigned number\n",
-				   INCOMING_DIR, name, buf);
+				   dir, name, buf);
 	return val;
 }
 
 static void expect_count(const char *name, unsigned long long expected)
 {
-	unsigned long long val = read_number(name);
+	unsigned long long val = read_number(INCOMING_DIR, name);
 
 	if (val != expected)
 		ksft_exit_fail_msg("%s is %llu, expected %llu\n", name, val,
 				   expected);
 }
 
+static void expect_kho_state(const char *expected)
+{
+	char state[16];
+
+	read_sysfs(KHO_INCOMING_DIR, "state", state, sizeof(state));
+	if (strcmp(state, expected))
+		ksft_exit_fail_msg("kho/incoming/state is '%s', expected '%s'\n",
+				   state, expected);
+}
+
+static unsigned long long kho_size(const char *name)
+{
+	return read_number(KHO_INCOMING_DIR, name);
+}
+
+static unsigned long long expect_more_restored(unsigned long long prev)
+{
+	unsigned long long restored = kho_size("restored_size");
+
+	if (restored < prev + getpagesize() ||
+	    restored > kho_size("preserved_size"))
+		ksft_exit_fail_msg("restored_size went from %llu to %llu\n",
+				   prev, restored);
+	return restored;
+}
+
 static void expect_counts(long retrieved, long dropped)
 {
 	char state[16];
@@ -111,6 +143,10 @@ static void run_stage_1(int luo_fd)
 	expect_state(state_before_open, "none");
 	expect_count("sessions", 0);
 	expect_count("files", 0);
+	expect_count("liveupdate_num", 0);
+	expect_kho_state("none");
+	if (kho_size("preserved_size") || kho_size("restored_size"))
+		ksft_exit_fail_msg("KHO sizes aren't 0 on a cold boot\n");
 
 	create_state_file(luo_fd, STATE_SESSION_NAME, STATE_MEMFD_TOKEN, 2);
 
@@ -144,11 +180,16 @@ static void run_stage_1(int luo_fd)
 
 static void run_stage_2(int luo_fd, int state_session_fd)
 {
-	int claimed_fd, mfd, stage;
+	int claimed_fd, unclaimed_fd, mfd, stage;
+	unsigned long long restored;
 
 	ksft_print_msg("[STAGE 2] Checking state before and after the first open...\n");
 	expect_state(state_before_open, "pending");
 	expect_counts(0, 0);
+	expect_count("liveupdate_num", 1);
+	expect_kho_state("revived");
+	if (!kho_size("preserved_size"))
+		ksft_exit_fail_msg("kho/incoming/preserved_size is 0\n");
 
 	restore_and_read_stage(state_session_fd, STATE_MEMFD_TOKEN, &stage);
 	if (stage != 2)
@@ -163,6 +204,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 	if (claimed_fd < 0)
 		fail_exit("luo_retrieve_session for '%s'", SESSION_CLAIMED);
 
+	restored = kho_size("restored_size");
 	mfd = restore_and_verify_memfd(claimed_fd, MFD_RETRIEVED_TOKEN,
 				       MFD_RETRIEVED_DATA);
 	if (mfd < 0)
@@ -170,6 +212,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 			  MFD_RETRIEVED_TOKEN);
 	close(mfd);
 	expect_counts(2, 0);
+	restored = expect_more_restored(restored);
 
 	ksft_print_msg("[STAGE 2] Finishing '%s'...\n", SESSION_CLAIMED);
 	if (luo_session_finish(claimed_fd) < 0)
@@ -177,6 +220,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 	close(claimed_fd);
 
 	expect_counts(2, 1);
+	expect_more_restored(restored);
 
 	ksft_print_msg("[STAGE 2] Finishing the state session...\n");
 	if (luo_session_finish(state_session_fd) < 0)
@@ -185,6 +229,22 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 
 	/* Finishing the state session must not drop anything. */
 	expect_counts(2, 1);
+	restored = kho_size("restored_size");
+
+	ksft_print_msg("[STAGE 2] Retrieving the memfd in '%s'...\n",
+		       SESSION_UNCLAIMED);
+	unclaimed_fd = luo_retrieve_session(luo_fd, SESSION_UNCLAIMED);
+	if (unclaimed_fd < 0)
+		fail_exit("luo_retrieve_session for '%s'", SESSION_UNCLAIMED);
+	mfd = restore_and_verify_memfd(unclaimed_fd, MFD_UNCLAIMED_TOKEN,
+				       MFD_UNCLAIMED_DATA);
+	if (mfd < 0)
+		fail_exit("restore_and_verify_memfd for token %#x",
+			  MFD_UNCLAIMED_TOKEN);
+	close(mfd);
+	close(unclaimed_fd);
+	expect_counts(3, 1);
+	expect_more_restored(restored);
 
 	ksft_print_msg("\n--- HANDOVER STATS TEST PASSED ---\n");
 }
-- 
2.56.1

