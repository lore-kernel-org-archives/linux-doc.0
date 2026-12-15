Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363871;
	b=3CO6s4chTEh495jahKwrdGFjg0/Xd1EE41mwvfTw6XClozXZRXoPwYDcZiEllWOlgj52
	 YVUo24mwNc+wOC/YSHRXz8HOlEVW1L56VJjilSuuIrNUm4Yhq4sFBqI45kRxwwnUMFCsa
	 j8R229R/6kToGfGMrNmemVvd7G+FHW5yY7MqZqkMok7R00sJcmrsr97D8uBT0JVlOSL4j
	 qYxJwN8MX35yZHivq6/OSNemdl8Xdfz1tcxf5AGJf02OkOZpLCDrfjTlJMjL8F78+85y9
	 14iknih1jcve51YVhl16rv1JHj/YA1UUMkIfgVE4CKUq7TTXq3j+bcdOBwwGJgvtO4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=mrqUJzBldtADkBqe+0nSoeG96pHHJZChp4RAtR7ltoE=;
	b=I70844gw4lTutdHsp3p/vJcixdIrZrfYKd0vAxfZQhHlPddOcTdqEEqwF6NMqn9Hok5M
	 g9scuA4CMDLzT/9xoJLbV7gZQqqM3Mj/v5HjGw3fY9MHOaTbpYz+96rQhcQIiDKRKZEBI
	 fd9BZHcZ+46uKrFzQm/Qxib8hZc0yHfiBc9l+ovgck6tH04tPFbRUh7nslxX3DTTm+rsp
	 PhMrdWeLdFshLaTQFKMntApMgbQAlEIMU3kqTE39KabYgiDgku+zHFD53zZVbshMh8I0E
	 DVPY2PIqGrkGBCatz7iHaUaAS86Sw/lbwL/vN54NufZT6xJt/dyAcDdz7kV0FjwxP9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=g0Dnfo85;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E410B60A261B
	for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 19:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E410B60A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=g0Dnfo85
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a9be758734so773160f8f.1
        for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 11:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797363869; x=1797968669; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mrqUJzBldtADkBqe+0nSoeG96pHHJZChp4RAtR7ltoE=;
        b=g0Dnfo85oLD1LjOQlRXIbVc33a7VhtMpACpzK0uEiX9CbZhUWJz9KdT9YBOhHIoWiK
         37Z1jroL6Zd4kVhDfi5ZVPEOlfh7JM6cDSkcVOcutsDAx7xE0CE/tlEz4G3p1+PjPu7n
         XqHDafOxFJmCZ+/Vxa0vFKb6A0KJkqRtPHLLU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363869; x=1797968669;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mrqUJzBldtADkBqe+0nSoeG96pHHJZChp4RAtR7ltoE=;
        b=23SyP/GF7Fo9scHpIFa+3QM7+l+pStm0IkISBAHRIqx3GkDTHiFNXiT6nqAG/kO5bM
         Bdq6EoBq9djOouRoGlNDq08ZfRoIJbjpbbR6KTNE+htGs7RQTBUOlgbF8aNe/fN32EFZ
         THqpFlTAdWKZO4IVBy9zw8jJkiVO7xqwaf69D7VJ3ESf4HywZ06DNEYbrHwInUl1idZk
         1SR6aMZdjgxauopQDuXUs9DtC/+43bIJBtMF5W00Qw4CKWGrOpgXXeDnqJZeLzCCddv3
         tv3MCqGig/JwaiY0E+JqEngOzormqFtYSgpTwrXprz07NX/TlJ/G/wNxcNJqQQyoLrbO
         SELQ==
X-Forwarded-Encrypted: i=1; AL+hErHcYTpGYdAjE6jJRBPKx4HMBr59r6GkCLZJLh2KYrYwZMyqyxEKu+R07Tct6u58uoI4q/Cgvg4Knm8=@vger.kernel.org
X-Gm-Message-State: AB4q+uExUvHDH9GK+qamOi/QSz+AFyOvdmA+KPwpzF5WCppP+DaY6IEM
	xYraMXqPipGFT7mX6dQy4D2G+fopxoPEtEsA/32PPhNixy6PBi6ZLZLnw74dF/WtOMw=
X-Gm-Gg: AZFdTZdhD6MUBfISV4aPkk1V4xjqg0SkguUI5GQOvvdHLEB6azkD/K5cyfb9CP2dvjZ
	lJL6vTLXBYtY2Xt8lVB4Li5VoU4d5oGgxpg+TzESowd5QBDYCU/zLWYPMlPFQxmGLCvtAQULqhh
	B/jQOYTw00Tt/bavhTlMh/64X/IviktdW9X4rfdiAheLgwTBWzr/jA+InOifQuysyKEvJygEFhH
	rDRxpbfI0h8+9GYovrOS/3hxzFdLOd0VSyqavEDEJnzZix2KcVdg4zoUqKk/eMug1sEUm/8WSAK
	i38zKqrlMaXMXnE2fVZ+doBVo/SV3cm0gxEQzxJwWKYLx8eXVWp6aKOOv/x3InxmouKm9NoGs6M
	h1Sd1uGh232nH9gWDS6jM+uSBVwDpzilq4PIv2zwtSFTWv9nqRodGFHR83rpx8VAREsbjPU6/XX
	0pGMTicd3zccZboLFTDvYNlAN+w/3tGZrT3DkyuKRwk+uEB07wLJxjvtAfTKm5GzBk2wm0c9Wfd
	ORlf6CKIcR68js8Gox+hS4v3baXsXCFInlqNcPAIvvksTYlaRU2pDITDdyayF2GoKQiKzn2uzt9
	F3haehd0yofQJVad+P9bvX+PMLycstpbAjsNByLW0PAgqVBrZmhqELY/pNrtgSJfWjNpNmofo9C
	WR4zvBz+On1KFT5A8972ko6eFm7tPKVpVHz8AKaZNpAV4uHWy7TrOX22nN05fBavklQ4JlIOckv
	VOOdBEJlUeItCTCRCbaVqmsmhkauBgjJuucIKZ3Veigk4dFBM4SzkoEnKBTMsrbhOhCplk+nWBD
	qPn37zhny6X4jjY0bzeAXQt5C1jyu4sVxCplApzRb1D
X-Received: by 2002:a05:600c:8b5c:b0:4bd:8c73:a94 with SMTP id 5b1f17b1804b1-4bd92d0cd6bmr4815735e9.7.1797363869253;
        Tue, 15 Dec 2026 11:44:29 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm511358f8f.28.2026.12.15.11.44.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:44:28 -0800 (PST)
Date: Tue, 15 Dec 2026 19:44:26 +0000
Message-ID: <a804b138861822123456f462451096d3edf69e97.1797363782.git.chris@chrisdown.name>
In-Reply-To: <cover.1797363782.git.chris@chrisdown.name>
References: <cover.1797363782.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH net-next v3 4/4] selftests: netconsole: check that targets get
 distinct console names
To: Breno Leitao <leitao@debian.org>,
    Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    Willem de Bruijn <willemb@google.com>,
    Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Gustavo Luiz Duarte <gustavold@gmail.com>,
    Simon Horman <horms@kernel.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-kselftest@vger.kernel.org,
    netdev@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    pmladek@suse.com,
    john.ogness@linutronix.de,
    printk@lists.linux.dev,
    kernel-team@meta.com,
    Andy Shevchenko <andriy.shevchenko@intel.com>,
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

Add a test which enables two targets whose names start with the same
seven characters, reads the console_name of each and checks that
/proc/consoles lists that console exactly once.

It fails with the first patch of this series reverted, when the
console is still called netcons_<target name>:

    # ./netcons_console_name.sh
    FAIL: /proc/consoles lists console netcons_q3GAf8B0 of target q3GAf8B_alpha 2 times

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../selftests/drivers/net/netconsole/Makefile |  1 +
 .../net/netconsole/netcons_console_name.sh    | 54 +++++++++++++++++++
 2 files changed, 55 insertions(+)
 create mode 100755 tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh

diff --git a/tools/testing/selftests/drivers/net/netconsole/Makefile b/tools/testing/selftests/drivers/net/netconsole/Makefile
index c7972a40babf..0a689d75aed4 100644
--- a/tools/testing/selftests/drivers/net/netconsole/Makefile
+++ b/tools/testing/selftests/drivers/net/netconsole/Makefile
@@ -9,6 +9,7 @@ TEST_INCLUDES := \
 TEST_PROGS := \
 	netcons_basic.sh \
 	netcons_cmdline.sh \
+	netcons_console_name.sh \
 	netcons_fragmented_msg.sh \
 	netcons_overflow.sh \
 	netcons_resume.sh \
diff --git a/tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh b/tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh
new file mode 100755
index 000000000000..ce6bff4d5461
--- /dev/null
+++ b/tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh
@@ -0,0 +1,54 @@
+#!/usr/bin/env bash
+# SPDX-License-Identifier: GPL-2.0
+
+# Author: Chris Down <chris@chrisdown.name>
+
+set -euo pipefail
+
+SCRIPTDIR=$(dirname "$(readlink -e "${BASH_SOURCE[0]}")")
+
+source "${SCRIPTDIR}"/../lib/sh/lib_netcons.sh
+
+PREFIX=$(mktemp -u XXXXXXX)
+TARGETS=("${PREFIX}_alpha" "${PREFIX}_beta")
+
+function cleanup() {
+	local T
+
+	for T in "${TARGETS[@]}"
+	do
+		cleanup_netcons "${NETCONS_CONFIGFS}/${T}"
+	done
+	do_cleanup
+}
+
+modprobe netdevsim 2> /dev/null || true
+modprobe netconsole 2> /dev/null || true
+
+# Check for basic system dependency and exit if not found
+check_for_dependencies
+# Remove the namespace, interfaces and netconsole targets on exit
+trap cleanup EXIT
+# Create one namespace and two interfaces
+set_network
+
+for T in "${TARGETS[@]}"
+do
+	create_dynamic_target "extended" "${NETCONS_CONFIGFS}/${T}"
+done
+
+# /proc/consoles starts each line with the name and the index of a console
+for T in "${TARGETS[@]}"
+do
+	NAME=$(cat "${NETCONS_CONFIGFS}/${T}/console_name")
+	NR_CONSOLES=$(awk -v con="${NAME}" '$1 == con' /proc/consoles | wc -l)
+
+	if [ "${NR_CONSOLES}" -ne 1 ]
+	then
+		echo "FAIL: /proc/consoles lists console ${NAME} of target ${T}" \
+			"${NR_CONSOLES} times" >&2
+		exit "${ksft_fail}"
+	fi
+done
+
+exit "${EXIT_STATUS}"
-- 
2.56.1

