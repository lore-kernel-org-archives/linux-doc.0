Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278579;
	b=sco0L3MiTNKznrJXLNA4nireo9uIkqaOhKt0ySg/+OwFLpZqxsLM7S1wyaOOOZ5MFP3N
	 H5AStxBw8jEk+MYz1HM5cWSbv2jJsL83QSwO3uSD0DQZ0Zmjw2HJ9V7nxnqTmWs/ty/25
	 OoGtl5RQncA007pGFIJD8B0jBAzMiFwjfh+OL7YtGZkv8dow5VuNr3WWrfk1h0FJOsjow
	 qfNAq56zjbf0+EOm+kxMbcuFKBsb0/DYS5J8yGjTOE0IsymWUF0v39toR8pL8fUzn/9f/
	 XLqjos89X57ji8FfbpxzIDHTLKIT8D0fI5BtDSQsiMxqUC1nHd53p1h6IkVf28CMFYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/YFWnV8iZbo5O8U99osnA5U8EAbQBpZBJVy7+GS1r9U=;
	b=SEHE/6EqvBUCU5+sUW6Fl6vBzzJNe6pVWj1AaPGpTN/NoB5qyDoEaEXLzOZRI3s407C6
	 E5qu7I7KBPUBpoIaPYMvE/IFWZQO2w9YN208+sYD7aPp8BPRjSmuejXy46AQStbS4REAL
	 aPTNDyCLtEWcRPVdx/5ffNphFkZK3h32fE6UD+DhnmnUG7lGcCz/Q3rgtuMWnF8cJYDJx
	 DgmRhb6/x4J03wrFNR5lGzxl3tTp9BTngv6aITQwfJyDxzuA0dL69PZUP+vvSLFy3cGeG
	 /kM57QeXTJx5jshNbLZRb3FXq0D9YvP4Tb2tUkCXa78WOlnpUAUzOFGnbPbOc6qvOIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n1iZ5Fer;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7442A606A321
	for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 09:49:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7442A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n1iZ5Fer
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f5a104417eso33911515ad.0
        for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 01:49:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278579; x=1798883379; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/YFWnV8iZbo5O8U99osnA5U8EAbQBpZBJVy7+GS1r9U=;
        b=n1iZ5Fer7OY6l3GnQXE1ji0QtqP1ai/DrNFGRdYzXeA4ZxFg8v5mXH98VFerYfzOqY
         JJa3/tugFtpZKRr4flc/KAZPgolbIDuqaQWGtqpzdM5vHZIBBu6eLlfLkOPwuX5c1xrH
         BxAu0zirS2gf3YakVMZ+xTWn45Q/08SGttsb4cQqrP5V33dzEoixNnUDNQPC4uXmiHbS
         bwhHqkjwZXw1Ufh6Rsu+SDfkao5n74X5if0k0a8nLUjKxnyKeJFuDTSeib1Bzh6yEpvL
         3U1kzYFKtNLZSWJ4RZqJGEtD8xjxyGunPtmfBIESeli6JmF0UoE09aPZk9oFODRKuxb1
         9GyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278579; x=1798883379;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/YFWnV8iZbo5O8U99osnA5U8EAbQBpZBJVy7+GS1r9U=;
        b=yBQct/+w6g95YPTeJltUKxF/o8j4kzkajYkS+EftelgkZRc4O1hFBb+TAwDz1wiRmp
         J9sp/NX+KSYHAob1t+3gEp8iC8dKUz4iQU17ifoJrgYIuFwX9sSVZi96cXOcST70sM/u
         2de2y9VQtXhTrg7GzghORO/5A3wwJjy2DmrVGwtmNj6Pfx5nIbjo67nMBACInJuFaw0H
         +xMlxS/B9uEedux9+tro829ax9+YK6rxKrwGobZ2XJJqKRxDo09u5HWs2yVKUisgPJR8
         t1HSCT3NfCI7+3CvOLhrHpJEoid5oRbjNMnX5mPXFs7DdlsyQJuo2Xojh9oomM9bVxnF
         6FWw==
X-Forwarded-Encrypted: i=1; AL+hErFgLco5OPgJpYiW23/PRKOZ5jL0DGgL7CuiqKC4+sB4AatyP4rnguNy3k2eZs5346WX95sRch9ZaUo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVd5BmZt7GcMXi1o4XCAxkU9kmHY23v4i9DfMVyUHPlJhw91i7
	24gi0pSfVDwguYqrxBQLdZRh60VqYpvkFZdge30TCfieprsv/heQvCXn
X-Gm-Gg: AZFdTZe6kg9/+mIAPMMXXh3GuaJ16ixP2n+Vqx7f5msT8e2VEidhqvP3iBtM7VuzZR+
	nB/xUOzfVAb3MAdxsMrj7k6Zn11YfkovSCGIk+cqyBPVvI1UfbtQNwhY5dM8vfkrd+siobZUq85
	lokGn2lQvuihlCdSXKhmA6j3Qb3ZXA+Igq+E7apYlG0UFQy61ju8Jh5TBcP35yHgWtj+gfOWvAR
	TP0NFPsa9Lub6sFOWFQbaR80D+dBhoI5uHu46SgURhxcIjDw6RAy99UC05+tav9W1Bndt4P9YQy
	QeWMlMQ34ve75ry5nc1vBZXl0e+2zB+TfZWNGOebmUM0QbKtDusL+49+L0C7d8aLtYRA7ehGFJu
	Dmx+bThUyv/+L2L8+9XG7quUVmYntnZMIjHkQqkxHgS+0y8OqxfT4JgvPFESobK0U1qYzZ4zF9V
	Qh1gs9uN2uMwoyhFhIsAzTVtylYvjYnmWix3M/9E/RqFzWnrwnMHbcaio8vPEnzHyhM0W9cy+SV
	EUVBgUGr2MZO+B2MEXgIymZ3ZT9SavHli2Kr+z1pNlB1AaMV1EXlFl9c6IFgG1A11DJ/YM8DQFZ
	XTluSK3H14MbtksZjXuzaoxFAzdJfdY8gcUGXogfvHoNOPTIF00uVpb9GrMJQQXEaSY9NkUZ/vJ
	faNugGBFVoJ7Qh8tHk9byj162i5yCaDrlZ+D/11zcJzQqvBL6RMiCHaSWV0WgTcdc
X-Received: by 2002:a17:902:d4c4:b0:2ef:da34:7573 with SMTP id d9443c01a7336-2f765888986mr105689245ad.13.1798278578792;
        Sat, 26 Dec 2026 01:49:38 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.49.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:49:38 -0800 (PST)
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
Subject: [PATCH v3 14/17] rcutorture: Test NMI summary field validation
Date: Sat, 26 Dec 2026 17:48:02 +0800
Message-ID: <20261226094805.1081268-12-kunwu.chan@gmail.com>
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

A malformed summary must fail the check rather than pass.  Check
summary field syntax, sample totals and callback counts, including
decimal values beyond awk's exact numeric range.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../rcutorture/bin/kvm-recheck-nmi-test.sh    | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
index 6d170bd64e096..30cb68094e296 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
@@ -76,6 +76,47 @@ srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=0 callbacks=1
 srcud-torture:--- End of test: SUCCESS
 EOF
 
+check missing-callback-count 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check duplicate-field 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2 calls=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check malformed-counter 1 calls <<'EOF'
+srcud-torture: NMI coverage: reads=broken samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check negative-counter 1 readers <<'EOF'
+srcud-torture: NMI coverage: reads=100 samples=-1 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check invalid-too-old-flag 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=2 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check excess-object-samples 1 readers <<'EOF'
+srcud-torture: NMI coverage: reads=1 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+
+# Adjacent integers across awk's double-precision boundary.
+exact_count=9007199254740992
+next_count=9007199254740993
+check large-callback-count-match 0 calls <<EOF
+srcud-torture: NMI coverage: reads=0 samples=0 too-old=0 calls=$next_count callbacks=$next_count
+srcud-torture:--- End of test: SUCCESS
+EOF
+check large-callback-count-mismatch 1 calls <<EOF
+srcud-torture: NMI coverage: reads=0 samples=0 too-old=0 calls=$exact_count callbacks=$next_count
+srcud-torture:--- End of test: SUCCESS
+EOF
+check large-sample-count-exceeds-reads 1 readers <<EOF
+srcud-torture: NMI coverage: reads=$exact_count samples=$next_count too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+
 if test "$nfailed" -ne 0
 then
 	exit 1
-- 
2.43.0
