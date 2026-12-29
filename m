Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561269;
	b=AFoSo9amd4/bguJPdk6jQ6EPCCBWFdZdKPzbv0Ovh6AKL9XtwN7mik7mTGW85hbZp60D
	 v+yyC74/16cdLMgYkUKbEuuaU1aS1oCBjCOqkaMatBC/O6Gb98xhBikrHZxBkYMYdDsNB
	 EJmb5x20MIsAz38zqKkqI7JUpgbqE1p7Tzf7SF70wXWKhN0GvKRLoEHsJ7u8UiFGgfowu
	 OVbOv2a2zocsZQmQIdZOQFBDSQCSy/7AsRlTtA8eRiBK7DHHlyL3REUcPsqNxCLmWxrju
	 k8E2b8BCukWRqrHFmkyMQddzrL9t5v8XPwTkGOO8eYhXTSfzpKeLueZmEMj3ZcVRFrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=AX6aO4BahSbvEmuIgty7byDggffncQXejJO5neaOTxg=;
	b=RnDXQrjkLwDREVeLg5tPq9H4RC9w1JtBQaRUFhfRw94W4MwLDO4kSFATjFv+YBBZTdiI
	 caeiMGrWSVx8WTG1ZWp8yH62WAuCXW+rJMxUpuN6uVDH+LFUrrVNH2epVIfUYYg301lID
	 gKetEDamDyaWqPj3rTSgbBFaXqciu/E3UFWFVYcQFr8Ybsnh/zFAdpd0sSbL9JWCZ/qFx
	 CM1Ss/v0MwmGDWXbX5gxpIOcBlqg+BNbu1hIAImyH2+nxmMaOjmF8iwaK6B/BGNV+87ME
	 QgIpSoYNLcbRlA5oiIu4ChJTMxzSSzjtYQ7iH2bKSbe/CuZsh8Vpl+5UlBSEVo5iLsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=eXM7icrG;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 800B2606A691
	for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 16:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 800B2606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=eXM7icrG
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so1829932f8f.0
        for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 08:21:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798561268; x=1799166068; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=AX6aO4BahSbvEmuIgty7byDggffncQXejJO5neaOTxg=;
        b=eXM7icrGL7vNUzfs+jMIttuXgYG+aPHrw4e3QhKoyjSvGveXnSl5c8wA9YJB+NCN+w
         FvYb/eTZ7Q0TL6O5N6RDcVBDTvmBMCWGb8bs7/m2XQHWX4Y5ONeM79sWwf1Ic3CXR+Pt
         x/U8y8caq19mh4hu3reDBIpnx7Q/Pj36bVaGM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561268; x=1799166068;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AX6aO4BahSbvEmuIgty7byDggffncQXejJO5neaOTxg=;
        b=faxu2sxDS7UAQZLPz941HWfjxwK+2RAH//rY4O4i3MwnIRFo5wlkTtJz4dkfjNTCj+
         9tc0tWmhSuPNWFHBsJytqP2EzzmatHM0stT9BjtRIjaKBaIJK69BTMSpALVj8PDQoRMl
         4lGXda5LU4gfty3iTiQdTAoxunxkj6VWYuefpNybgRgbvzyaq1FQw2MHDti3Jjj5IknR
         EdYJ4v1zEzSEOiHkRGrVqGWVRrPZEUdbnW6WC0C6ZqOgMMdYc9YMFx4oQMMGTaIq6RpF
         QwJ4TSLxAWXqWelykyor+bxGmnb+KofTxu/9OUHywfgVcjs2qqXt8IST6FwQBFSuUgNg
         JxOQ==
X-Forwarded-Encrypted: i=1; AL+hErEm1Z9IbQ329OkjfmpNrpu18HnR3uvNP4RGNLTG9EMRbUNBdWIdESeIHR4/+kK4HKZyawhFXeKy52s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGB67HWCLug/bkHDWz6ACg2sWMTP2BmwvuDlE8WHmBm7NV3H7/3
	XJ+sqAolVfe/ssj5r4jp7OyEeNtbdql9s1nvaJGP85hnA3Tzoe2e0+HX6RwVTSEkYsI=
X-Gm-Gg: AZFdTZfddfVYU1SOy5/sJNcE9YRTrZ2R43msfFOQp+kS14k5/R8mCaoVADpV1L5dwaN
	nW64G3iQ/xijpBPfXydUuqRlocquQiyTsKuv5V6XUQPXAOwMXEqz+nRsRxoOcxs9CUlpq2A+o88
	dPanrpmXeLfhbvcz73oQTzkAXvK86pigNKgbAny9XjGc9o6UywvaOFO8ULgq1etuJByzuc4vBlt
	0sDwwO2SIoUGt2B7QplpGPfWroJmJDIY9MYlGDVWOuEbTRWpOQtoqahzkC9/1cAlZ2DcdnozJmm
	U7MXk30+PGqOkAfMEmDy8v6VnCzmvA+A0eUKrZSWCI4xwlblx3wG1j6BRdJ7uHP6s5AVfJFgTge
	DftkBPQKhZwsjhdhBY/xEGAdcNvX7nPIrZipUnUyc7R857rCjvU4nayAC7zLy/LpsBJLUnTeLbr
	NyJr6WNe17cZUyynTF91MjbI/hBLB5MS8gUMtMscgDFqowTkdlCMrmaGKsmTXIOqpDIaOpealD2
	zCJ8eCgjdrMIRHZEJFNOi+ofzcOm6dNxoDbT0mAA29GV9o2ZLxmu4Xiw7kw7vfUvROZctQZNxde
	nUuiCmockUlllxe9hY30yeSsnos6x0XpXM3x6QSEhkN+cYR6OYApDIwh8RV/tXb6xi6cKiRPa1m
	h+NqXOztmhOZTUZzkvzGb1bJ5dfXXE7CiiizSUEdWwF1tTl7a5jbvkd1F1pA0yq8tN7WneJjrp0
	KR0109X0dI4SFd0xwohnVkAM10DaUot2/llR0pHpnDu+013+Z6OmfE3iRa3LnusOpQcW5GqL/is
	EdwEatcI/x8
X-Received: by 2002:a05:600c:354c:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bdcf8cf479mr417143155e9.19.1798561267773;
        Tue, 29 Dec 2026 08:21:07 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm580215715e9.13.2026.12.29.08.21.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:21:07 -0800 (PST)
Date: Tue, 29 Dec 2026 16:20:58 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
	liveupdate@lists.linux.dev, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v4 8/8] selftests/liveupdate: check handover revival,
 sequence and memory stats
Message-ID: <7cbfd56fd2dc29b37778acb3338fc5a4cb944e1e.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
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
In-Reply-To: <cover.1798561164.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Extend the handover stats test to cover the new files. On the first
boot, kho/incoming/state should be none, liveupdate_num 0, and both KHO
sizes 0. After the kexec, the handover should be revived and
liveupdate_num should be 1.

restored_size should grow by at least a page each time a memfd is
retrieved or dropped. The memfd in the unclaimed session is retrieved
last, once everything else is done.

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../selftests/liveupdate/luo_handover_stats.c | 78 ++++++++++++++++---
 1 file changed, 69 insertions(+), 9 deletions(-)

diff --git a/tools/testing/selftests/liveupdate/luo_handover_stats.c b/tools/testing/selftests/liveupdate/luo_handover_stats.c
index 4c23ad0c140d..8e6ca20448b8 100644
--- a/tools/testing/selftests/liveupdate/luo_handover_stats.c
+++ b/tools/testing/selftests/liveupdate/luo_handover_stats.c
@@ -10,6 +10,7 @@
 #include <libliveupdate.h>
 
 #define LUO_DIR "/sys/kernel/liveupdate/"
+#define KHO_INCOMING_DIR "/sys/kernel/kho/incoming/"
 
 #define SESSION_CLAIMED "stats-claimed"
 #define SESSION_UNCLAIMED "stats-unclaimed"
@@ -34,13 +35,13 @@ static struct {
 	unsigned long long files;
 } before_open;
 
-static void read_luo(const char *name, char *buf, size_t len)
+static void read_sysfs(const char *dir, const char *name, char *buf, size_t len)
 {
 	char path[128];
 	ssize_t n;
 	int fd;
 
-	snprintf(path, sizeof(path), LUO_DIR "%s", name);
+	snprintf(path, sizeof(path), "%s%s", dir, name);
 	fd = open(path, O_RDONLY);
 	if (fd < 0)
 		fail_exit("open %s", path);
@@ -60,6 +61,11 @@ static void read_luo(const char *name, char *buf, size_t len)
 		buf[n - 1] = '\0';
 }
 
+static void read_luo(const char *name, char *buf, size_t len)
+{
+	read_sysfs(LUO_DIR, name, buf, len);
+}
+
 static void expect_state(const char *state, const char *expected)
 {
 	if (strcmp(state, expected))
@@ -67,13 +73,13 @@ static void expect_state(const char *state, const char *expected)
 				   expected);
 }
 
-static unsigned long long read_number(const char *name)
+static unsigned long long read_number(const char *dir, const char *name)
 {
 	unsigned long long val = 0;
 	char buf[32];
 	char *p;
 
-	read_luo(name, buf, sizeof(buf));
+	read_sysfs(dir, name, buf, sizeof(buf));
 	for (p = buf; *p >= '0' && *p <= '9'; p++) {
 		if (val > (ULLONG_MAX - (*p - '0')) / 10)
 			break;
@@ -81,19 +87,45 @@ static unsigned long long read_number(const char *name)
 	}
 	if (p == buf || *p)
 		ksft_exit_fail_msg("%s%s reads '%s', not a 64-bit unsigned number\n",
-				   LUO_DIR, name, buf);
+				   dir, name, buf);
 	return val;
 }
 
 static void expect_count(const char *name, unsigned long long expected)
 {
-	unsigned long long val = read_number(name);
+	unsigned long long val = read_number(LUO_DIR, name);
 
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
 static void expect_counts(unsigned long long retrieved,
 			  unsigned long long dropped)
 {
@@ -118,8 +150,8 @@ static void read_before_open(void)
 	}
 
 	read_luo("incoming/state", before_open.state, sizeof(before_open.state));
-	before_open.sessions = read_number("incoming/sessions/count");
-	before_open.files = read_number("incoming/files/count");
+	before_open.sessions = read_number(LUO_DIR, "incoming/sessions/count");
+	before_open.files = read_number(LUO_DIR, "incoming/files/count");
 }
 
 static void expect_before_open(const char *state, unsigned long long sessions,
@@ -145,6 +177,10 @@ static void run_stage_1(int luo_fd)
 
 	ksft_print_msg("[STAGE 1] Checking state on a cold boot...\n");
 	expect_before_open("none", 0, 0);
+	expect_count("incoming/liveupdate_num", 0);
+	expect_kho_state("none");
+	if (kho_size("preserved_size") || kho_size("restored_size"))
+		ksft_exit_fail_msg("KHO sizes aren't 0 on a cold boot\n");
 
 	create_state_file(luo_fd, STATE_SESSION_NAME, STATE_MEMFD_TOKEN, 2);
 
@@ -178,11 +214,16 @@ static void run_stage_1(int luo_fd)
 
 static void run_stage_2(int luo_fd, int state_session_fd)
 {
-	int claimed_fd, err, mfd, stage;
+	int claimed_fd, unclaimed_fd, err, mfd, stage;
+	unsigned long long restored;
 
 	ksft_print_msg("[STAGE 2] Checking state before and after the first open...\n");
 	expect_before_open("pending", 3, 4);
 	expect_counts(0, 0);
+	expect_count("incoming/liveupdate_num", 1);
+	expect_kho_state("revived");
+	if (!kho_size("preserved_size"))
+		ksft_exit_fail_msg("kho/incoming/preserved_size is 0\n");
 
 	restore_and_read_stage(state_session_fd, STATE_MEMFD_TOKEN, &stage);
 	if (stage != 2)
@@ -197,6 +238,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 	if (claimed_fd < 0)
 		fail_exit("luo_retrieve_session for '%s'", SESSION_CLAIMED);
 
+	restored = kho_size("restored_size");
 	mfd = restore_and_verify_memfd(claimed_fd, MFD_RETRIEVED_TOKEN,
 				       MFD_RETRIEVED_DATA);
 	if (mfd < 0)
@@ -204,6 +246,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 			  MFD_RETRIEVED_TOKEN);
 	close(mfd);
 	expect_counts(2, 0);
+	restored = expect_more_restored(restored);
 
 	mfd = restore_and_verify_memfd(claimed_fd, MFD_RETRIEVED_TOKEN,
 				       MFD_RETRIEVED_DATA);
@@ -225,6 +268,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 	close(claimed_fd);
 
 	expect_counts(2, 1);
+	expect_more_restored(restored);
 
 	ksft_print_msg("[STAGE 2] Finishing the state session...\n");
 	if (luo_session_finish(state_session_fd) < 0)
@@ -233,6 +277,22 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 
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
2.98.0

