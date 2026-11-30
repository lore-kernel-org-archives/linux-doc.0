Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043384;
	b=fJ51n4inx+hfft5JBpHyufHPaMxnzaK/rIsD3I+aKK0Ug/OzizxCt/HlSja6/mQABFiB
	 ZjdLuTXWK46L2NmO8UXB18TpgJq5x4zbTjYLkFSd43O+1ouTvQnqpKdLAn+X4eYdABQ47
	 TwwcVLbphVb6icpZIkZ4nrH1jaZWUpGDusMX/Z1T3rr7BSOMoRQEEbpRMifXf6CyCP0J8
	 BRDGwyVTfPovpp/2Gkt3Xxn6yMlGIKeYkJw0hp4qKTu1H+ux88nYTDkdZRC4+Pa+zOCJ6
	 VBHR4Qq/TeZ+xtzm9UcLzkbiGssIn291ADUZ+nna7QPso8+da+ZsTZ5jCiuj9V4pbaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=k1QSb31p/Oi0Ol4yCEQ0wSUGjt3sXDxBet8NmwbGEgY=;
	b=lY+OP4jVeVgsc6CTbDsLDjN37E84wc5LLI5mlBUkr7LDMZlrwRTK+woCa89w1V8doBZY
	 vM5l0OZxTsk0bR8RAt6uTXuaOoi7a6a7P3tcS2dNYo2uDXjuTzLHEsSJDaTmEeq+wfgnh
	 WVaewuWRIgvCWfYbEu1fWwCtE28daQ+d4RR/oBLJOS3OwTyIq9AAu8HlJxZYeA4ZsI0kf
	 ThQzhrbTvgUg+alpmI0XHvWT9SEdhfiE9Pr6FPI9Pq1ZFBLL+ro2fL849x/qaO2upnMdK
	 xqSi4Up6u0/P9i8hF4aV4s9T+mhZZnuH+aq4lnnyQJ/o5z/0R7ATdeOztVdpz6MlNBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=boPkTMsW;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C3260A3824
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 12:56:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48C3260A3824
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=boPkTMsW
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-49d05d51553so71671125e9.2
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 04:56:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043383; x=1796648183; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k1QSb31p/Oi0Ol4yCEQ0wSUGjt3sXDxBet8NmwbGEgY=;
        b=boPkTMsWy0Co6eEltUHJqJxrVf0e7TJungvLHlG5XnzyGrFzb5zKfg+4ZEl+VuBq2a
         j4A4jPFBKuzO0fCxMiFCtzLUC3V/cj7SWwUfOOHjcdYEW6+zvk9adWNRdl5a4OaaYSqv
         0ozHEw1/NswBm3ryRSO6hJ/Ti+bsWaRbkexTGBe243Khjwf0y+I9sWg24EaEqSPUJ1Ab
         ma8cckbxOv9Q/TQs0w6/v8G9YvoL/WZqVAsKAD7n1lJWx8eK1bzG9MbI0cjwN49DRfQd
         VM/WAnpUTmV3B/LcmpPfYXYr5OyQyKnbnH+EcSTUu9fVAA++1BudGbUcmRiD2+/hMOhW
         093Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043383; x=1796648183;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k1QSb31p/Oi0Ol4yCEQ0wSUGjt3sXDxBet8NmwbGEgY=;
        b=p8KUd5/wHXIQMsja46TiJscE2VvsAr33D7fpbUKHSvyh0O1ln447FNDigy1G68XCjI
         K9dJTJoILq6EPxTnMBpfJ+HLI6mzsmoWohlUw6ylxKDKPlPP5oewTav/mFWcCxO/jYnc
         I1+bHflTYEq5tHn1gyHYSACIsH1O95gvBo4WQPP1r5YU9I8NsD3Foy8YSd4t643lfil5
         Pcefp3u1ZNji4ltnZ/V47kfNsS1cpS6+gbVqrx8Bwtj+NKoSs6i4JrRis4QrC7bSmTWR
         a7VKCRDh4trS+q8vkjJUvkrVY9phLw7NXeLp7DClujwo0sOB6ve27LpsvFC5g4GZwQm9
         Bjew==
X-Forwarded-Encrypted: i=1; AL+hErFIjhig6vf/tgoadBFaMeVQhaEAYrnNUc6eSK8PeM5TxpjXwk8zR+6rbH4P5DgocSiim0nUeMINPvQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/GPKHFa3+n+47r+SZYRm1SSLzJ7a2m47cX15Fmh6l344wMb9PC
	giXNShO/BblP3tNwAjszadtCVn3LqKOPKKOPYN8Nbzaatly04Fb+LfwbiZ/x0szs5uWoP0F3jc+
	J33pz
X-Gm-Gg: AZFdTZfeT8UvlrDvKTGKLJN40IcQT8iC3L08kW38Rz9Z4BE1CHmA/VXxojQxZHbA1P1
	ONcacWeOvAsVKmR8gGWFIUJiWh2ho8JyEc1NjdnQxzy8Us0kI1QsAUHMXoEuPd1fmRUOWNlhnJh
	0OUNfpPGco+U//10lKk+jJZ4asu9DGkbEe9nUodR8v22YSSNAw2ZjdMsLdZLyySkJe8gBmYva0N
	rKsInonglDWAIBPuigLzftOzNuUdMAotalmRWs32R+5c1vOtt4wJijuv/rSv/JA6KjtEY9AN4yQ
	Ajnybl4A5gKqusPK5Cwsk2dVunpyvqMnqjRd5a5itp2dIEaTplwGl3MaO58bdBngaDaiYBsne6A
	Q6kn/DcwWqFGSwdG3fbUR24FX7e56R6+BfZedUVBehaK7XsKtqtfuNLBqEFkTRdXWuvdiCZ+b3u
	3NhBb5+/ydOc7ki2h2QtkYqSmtsIE6awbdkQ48hJJJmWQkOckeDojKTXsYL6ShsLSZu7BXx9wQH
	QrfIYivvPhjiWUjx8g0zpgXf/WXuxBK+BEL7qREh+zR9F/Yxn9JQzkML2kj21q7KlR+Nvv2/cn7
	kj2ftTf9MvZXNh3XX3zxc7ASaRlC2R8ws4Hq+5+2Te0fqv5Ac1Vn+Q==
X-Received: by 2002:a05:600c:3547:b0:4a2:a6e:80f5 with SMTP id 5b1f17b1804b1-4bb888098bfmr680328275e9.11.1796043382750;
        Mon, 30 Nov 2026 04:56:22 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:22 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:31 +0000
Subject: [PATCH v5 19/19] perf test: cs-etm: Increase snapshot size
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-19-f1bcc4d18c9b@linaro.org>
References: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
In-Reply-To: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
To: Leo Yan <leo.yan@linux.dev>, Adrian Hunter <adrian.hunter@intel.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@arm.com>, 
 Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>, 
 linux-arm-kernel@lists.infradead.org, coresight@lists.linaro.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Arnaldo Carvalho de Melo <acme@redhat.com>, linux-doc@vger.kernel.org, 
 James Clark <james.clark@linaro.org>, John Garry <john.garry@linux.dev>
X-Mailer: b4 0.16.0

AUX maps require at least two pages, so for machines with 64K pages,
128K is the minimum.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh b/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh
index 236c4160e480..404317c2b96f 100755
--- a/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh
+++ b/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh
@@ -48,7 +48,7 @@ branch_search='[[:space:]](bl|b(\.(eq|ne|cs|cc|mi|pl|vs|vc|hi|ls|ge|lt|gt|le|al)
 ## Test kernel ##
 if [ "$(id -u)" == 0 ] && [ -e /proc/kcore ]; then
 	echo "Testing kernel disassembly"
-	perf record -o ${perfdata} -e cs_etm//k --kcore -Se -m,64K -- touch $file > /dev/null 2>&1
+	perf record -o ${perfdata} -e cs_etm//k --kcore -Se -m,128K -- touch $file > /dev/null 2>&1
 	perf script -i ${perfdata} arm-cs-trace-disasm -- \
 		-d --stop-sample=6 -k ${perfdata}/kcore_dir/kcore 2> /dev/null > ${file}
 	grep -q -E ${branch_search} ${file}
@@ -60,7 +60,7 @@ fi
 
 ## Test user ##
 echo "Testing userspace disassembly"
-perf record -o ${perfdata} -e cs_etm//u -Se -m,64K -- touch $file > /dev/null 2>&1
+perf record -o ${perfdata} -e cs_etm//u -Se -m,128K -- touch $file > /dev/null 2>&1
 perf script -i ${perfdata} arm-cs-trace-disasm -- \
 	-d --stop-sample=6 2> /dev/null > ${file}
 grep -q -E ${branch_search} ${file}

-- 
2.43.0

