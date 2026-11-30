Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043367;
	b=G60pMD7gbdJMeKuANnJ1cEI5LRLiFBSgLP8PGFuJr0GNGGX89uSJIiE9wymjKWz//OK3
	 ssxnUus1LEn9/sYWbHh9E+r6KbMMQ/rF7axNyh1mwL4r/BY3bHuohba4SRgAifUQ6pZfU
	 GjNosPyqjPmvrLwdGDZDa0kUmXivpaGGF3YPKGH9mXM8961k2+gqqreWkjfypV7Ae/d4K
	 Yf06Q/Wblbjv3DzZWKgg/fqNpCeivKD5xlq05yod2fOIEq3jIkj9y4flwCXOVDD9Gy7hO
	 Iu7co9l/ENC15yFCw9VuFZAv+mhoqHYAoy8+Fo2oXV5vvjTR4A5q/8ut7AC7McX4Tiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=SBB4E1cdIK6ypRojxJrVPdhDpxyA24gDAz038IMcsCE=;
	b=CegXO7+PqLiNFEL6tjH94mgIyrgRkIq0IulZQ9Ka64QLQppGvKgKy5KcHSgkdIN9x3wJ
	 OfcuccRAnZthC17tW5sMKuaGM2rKkpgYtib3mjoiPiMOoRYllJbVHgo22GPLqtmVNkPoQ
	 e9OE2pZ1jRG/2uyQZ5bn6jbSDUdGjVCneXpqLPlBAKErB7Rj9wzFgYleDqz/X4JOOUNBK
	 RXLgAH1D1FAgEphx59g7WWzhdrNW7cefwQ3yGxoJHHS8TNpEib6mLmLL09+MDGBbEBFW3
	 8SnZItUkpASu+TFtATCARGuzrpTk2ReopyZuhx/mMPSMBPcqKeyeeF3oXFCmGQf41qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=h226QoWE;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC3D3606A334
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 12:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC3D3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=h226QoWE
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso9308745f8f.0
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 04:56:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043365; x=1796648165; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SBB4E1cdIK6ypRojxJrVPdhDpxyA24gDAz038IMcsCE=;
        b=h226QoWEvYfwuwVSSjoZPJkWjH2YX3JjHhKzmDn9FejalxeMLWbtFZJQczAWpW31fh
         5rxW8Pb6ovGoPUD1jpInXomLlABj7HeDqJj/YUr3BqBtsJoysT+8VWdKYdo1+txCLVIr
         gagEdqPhDbmbEUjLAD3fdmVw7oOqFK9dBwhoxgqCzCO6BJm0uvI3KNfzYQuJjlh52OV3
         Et9lJBhLVkxVMl1lbilYrReln7DYPGPghkKeM5HdrjguVQHHdlinG2wmE0+akDFo7FaE
         aUT/01ONKmm9gCDSLLvlHepUCtxhMc+MCxJBx9gTPbQwuZn6n7FMcz1qHbxB96mfIAfE
         VIyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043365; x=1796648165;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SBB4E1cdIK6ypRojxJrVPdhDpxyA24gDAz038IMcsCE=;
        b=xscoBNxyAjPoqSrNbzl4F+Dt3GWQFGYR7NUo7Kcdy6go2YoJD7mUHclJD6xtJOsmA/
         C1npLWKuDo5J8qRaOtw8d2kh5pJ0tsTxf066EhQr48Vc960yanEWIYKMmjzbHPTwMWov
         QufjG+omBzT4TDwXj1RYK6YlYNFeJNK1B/f1/Yabpor8UDwFOouHGxkM/7drku9rExkO
         wSDsu296aUzpFR9fn5cAR7t593A/o6O8izoGKyd89UxmUhTgYeIw6zziyzCKJ55GQfLa
         DuN6O3bmGGO1wOtDYflR8TgnoUCDBpLDRSS38rPxwy/2UUwUKMTShOC3fCALy4sg75no
         RG5Q==
X-Forwarded-Encrypted: i=1; AL+hErG1BBY9gJW7NRG9ac7f27fKeB8aVaFVUSbIZvfqupEgpdbXUyexWd0nENPDT7VSag6uRo+P7kG43fo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8lbpBbEqnODUx+C/JwmanlTPhbMakyuY3imSM8w3DaJ/1vLJmP
	iwvFXHl0Tj4cVP4sLt3HB2n8wHWR2StaOuD62g05fnUJQxFAr9odV+vxIMDDvtEAAu8=
X-Gm-Gg: AZFdTZeBfHzLNRNO3s8cBBwHq2sn6IxdTHzsw21sdWkIurhxKZNGB39J9+EWPSxrNB7
	qwSnp8aZVwvhfJIm0A0o5uF8HXdJe4d2AXMnqonpGS+e6QUz8Tad7mOfWKD24cDV689kmu2vBBX
	XFd5JJ58jOCHOslhWpwSLSfJIl0i+G1kH/UD/ekRpFfaHuZsoj3RlpAuzcf8l15Eb4XFJ72CHN0
	+nGxuVxwzJchj2wQExkklgBe65gUMRoXlMVx7bAuBUdhk0n3E0ehHCVhFBMKXN1FR45HHdh6IHh
	rdhTBbkPoqDuNFPiFu/R+bLx/97M1yhb9Yh4Gq5+i3MdrUUwj0P+Ps005X+L9pYfTu7Ne/QfTAk
	ZgRbl6riXo+YGZMlTd/UZEd3uUXGmM08UAYihkiQCVB4w1ViWcTQQW/0YjZlomPUOFdmQyu1EMz
	/pqqzrhs592JQKmGpNHbvK2MZGAbVI3yzAG4/5hwOvr/ZUOUlGKQM0NjMsfQyRhkQnW5eL5R9dP
	rCTwnScefYMgpHf1yav1eX40gVRiWp9CoOym2RRHPB4/lvu3eMYvAZhkHqfEmJ5WCHM7AR1bxBx
	vAHIReh7Ga+2IoBbHQ/hPgwD0F/LtLCM
X-Received: by 2002:a05:600c:848a:b0:4bb:6626:5a25 with SMTP id 5b1f17b1804b1-4bb88813462mr564769215e9.20.1796043365044;
        Mon, 30 Nov 2026 04:56:05 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:04 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:17 +0000
Subject: [PATCH v5 05/19] perf test: cs-etm: Increase window size in
 disassembly test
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-5-f1bcc4d18c9b@linaro.org>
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

When we increase the default timestamp interval in a later commit, less
trace will be recorded. At the moment the amount of trace overflows the
64K buffer, so the exit snapshot trace is what happened at the end of
the process rather than the beginning. With the new default interval,
the entire execution will be contained in one buffer and the first few
samples are always various instruction and data faults. These go to the
kernel so don't result in ranges that can be disassembled.

Increase the window to 6 samples to ensure something with a branch can
be disassembled even with the fault samples.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh b/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh
index d298b18154b2..236c4160e480 100755
--- a/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh
+++ b/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh
@@ -50,7 +50,7 @@ if [ "$(id -u)" == 0 ] && [ -e /proc/kcore ]; then
 	echo "Testing kernel disassembly"
 	perf record -o ${perfdata} -e cs_etm//k --kcore -Se -m,64K -- touch $file > /dev/null 2>&1
 	perf script -i ${perfdata} arm-cs-trace-disasm -- \
-		-d --stop-sample=2 -k ${perfdata}/kcore_dir/kcore 2> /dev/null > ${file}
+		-d --stop-sample=6 -k ${perfdata}/kcore_dir/kcore 2> /dev/null > ${file}
 	grep -q -E ${branch_search} ${file}
 	echo "Found kernel branches"
 else
@@ -62,7 +62,7 @@ fi
 echo "Testing userspace disassembly"
 perf record -o ${perfdata} -e cs_etm//u -Se -m,64K -- touch $file > /dev/null 2>&1
 perf script -i ${perfdata} arm-cs-trace-disasm -- \
-	-d --stop-sample=2 2> /dev/null > ${file}
+	-d --stop-sample=6 2> /dev/null > ${file}
 grep -q -E ${branch_search} ${file}
 echo "Found userspace branches"
 

-- 
2.43.0

