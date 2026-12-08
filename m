Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703471;
	b=dpoirk1/LWtSjPbEgUkNvy18k3uICMZa6qvzXmbsRQdY0NywuN3wULwA8aBO9nlkaAYP
	 YlPAxyqSCrebwDyFKxWqqxK8dsXid5g5Y0yrzYazZSfxfymVJwPDYHyEZGUNwNWXp68gA
	 qFiBgfbinepPIQZZguGAVIUE7vKFSNuEwdSP0nk+4jOqLGv1m34ZYsmRjlKf6bOGEhkSe
	 WOfph8IQWviZ6X0trW1bOiffe2qa6RmgashTreTwD0fQ1jR13csM8StadJKruymoP3MlV
	 nlW1mnDckNTNYX6oUFd7IZFRram3pWKFXT2+XHFhzELpvYSrXWDeYOJqOSx8vWLETZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=VcylO7H+t4X3Ihs3I5paKTflitzr0P03Nj6ScyjgpDQ=;
	b=WZuo+ZFNzFHS+Te+EGqze3+IkIt/N/aNhKN7vu9Bi8Wvjtswu7s1S8fERpsoXP8gsDtw
	 +kMZpiZLm0XQQ4cn192qaGcm27qEvqK75ndRtLOxQgeZc5fuLSbxw0QIfEsPaqW9D/0vk
	 Xd4cSuy128hcB0zySwWx/h3Bg9Qs67njKsiKANIjfK0WqTlaczbSAKv2En1VcVe1AxwqO
	 bVW88SLVwU82Bcqy90A9Qt059rVahASo/ZGG1MFjruaTeEgSpMjPncMoPrLlqlHEybs63
	 dx4r7O8NTLTasOH0nU3V52MunpygkB9+RPX7iwFv1ANS+vq0wla60al+f3iW8lWH7lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r90Kchaa;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F32A606A32F
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 04:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F32A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r90Kchaa
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso1226588b3a.0
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 20:17:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796703470; x=1797308270; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VcylO7H+t4X3Ihs3I5paKTflitzr0P03Nj6ScyjgpDQ=;
        b=r90Kchaa6ZoiH2DQnR6ePd0UfxQcvruKAHdB0ddctPWKHaVtLOy5PFb+oMlOBPTGEN
         xoxIRlr5Aqq5eULMT33do8ch8Dl2gojjYn0O8ctBwamRjSnnlDZXWW8GBL26dQGMcyqA
         wr/D6x6hjJVx5gGVpgYospyxInHW1vl6doVawdRokHGAHjR+cRK1uw+yBFLMZpw+UDrl
         fQfQg1nnm1eNsHgJiHVE5IR6oK3F+zlsiyJl4xkJim8ekmk0r2GH35w438XB66tv0T5B
         05YATOXCmQhh5nBEynN1JN3r1pQalkWaJn/rkz43QMMxGOxzK6qKcyTrS2q5gnIaoYsI
         nG3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703470; x=1797308270;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VcylO7H+t4X3Ihs3I5paKTflitzr0P03Nj6ScyjgpDQ=;
        b=SKHZpDAu6M5ijlurWzq8wFFUKL6+pgDzmZo9fAOMy0vp4j4/fQyvR1F1gEJGbCcMiX
         Bd3521pGgUNMJCtBpyiTJfBWbQWH/BWtjLo4KSYbm134enzpYrplhX5jXCwzBzXjZjGl
         BNdiJzQ+A0Du+GwhOqumkPJ0feU143hC6pHC283s0ylj72O2diqZZUGe7O+WUfbw5nkb
         UJFlKLKu9r/8acSxZn8ZVTo8MTw5SXHY1s2B/tArqbaXGLIQwjGd9+PrcmrRgsvuXo9Y
         UbODRjRW+dfl0sAL4uGaKJliUfwk4JiTaqAfRV869aDBpVsHzjBEu+yHDnrxgANyCU8q
         ka/Q==
X-Forwarded-Encrypted: i=1; AL+hErFy++HpQmR95XYB6yJxlSS3Q8OpCgHpXzgfaJlOrUQT47se5iHeHkdJ/piHdWGqm3jSRy/CywIUaEk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Js0T4jTyez7iHaCJKPqJxpNcVzlXooHlKQJKVBlgphNKef4Lk
	wqPUNFBTdK7N3RZK6g4e86eVvjIY1DFSott4JJxOvrn6SGlazZX46T/I
X-Gm-Gg: AZFdTZdF82A2kdqBQgJlxUaPoxuhEqPgvvBI94AqbRd8dESJU+iBhXIoqywoAeYMUld
	J63F92tkKUm1oZd9xxA3MzI5jlsC6qHKV7I9fefx0YhpEKxSwAROYCGi3qOeSO93+4NVtNcGTei
	7rjK9hbIkoKiVi1uHLWwq+rsD3IfshbUorhNX71gFGOhGrr2WZfHOpE2E7mH4hC9MtGfSgy2Xmz
	K6HIPBw0aKx4FcgHZHvD7x6XQRAWtPj3OcrJIRBe7/KEiW6DYff4ZsFnZ3ZUhmZp9ew2oEG+IiF
	V+ZL43+EW2WnqTQApyduVxkBLXMJ+LXsFgSK1qlNqtTGrMzG0bnto8ce3wiMgCmsXTHXvYf1Nop
	0uaPst1qR24K5aARwWPJEscd+/AmpajnjUPVfnJcaNTp82abb7N6MC1EpKcKNAaAojO+aH2vvAd
	RSjranIl/xR0MyL8y/WAoaDBAK5KJA91dPQkKqXvuTzYGMRnMiI3iz2lYLEYrgWMMVR9Q7gp1q4
	vtmW9l9EZ7B9c8M/T+agj5KhDjGQlRd2ZLFKrqs25pEuuGmuwXwDxw87eqwrbGM6o93LhnLBwL9
	HWHlOX7FkYEHiFxo7gEEIrb9L1bHIilDzSYBeWJnEC8pfWP5THIMjnbOLm42AC0lj0wetlB2i90
	y1uKxNL2gJ5wgEwn+viEuCEPRvdLcPbs2+Jc=
X-Received: by 2002:a05:6a00:2d87:b0:8e2:80ca:5330 with SMTP id d2e1a72fcca58-8e280ca5516mr3811675b3a.5.1796703469809;
        Mon, 07 Dec 2026 20:17:49 -0800 (PST)
Received: from localhost ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1c8744120sm2672773b3a.28.2026.12.07.20.17.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 20:17:49 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 04:17:48 +0000
Message-Id: <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com>
Cc: "Aaron Tomlin" <atomlin@atomlin.com>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Andrii Nakryiko" <andrii@kernel.org>, "Arnd
 Bergmann" <arnd@arndb.de>, "Daniel Borkmann" <daniel@iogearbox.net>,
 "Daniel Gomez" <da.gomez@kernel.org>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Jonathan Corbet" <corbet@lwn.net>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Luis Chamberlain" <mcgrof@kernel.org>, "Martin KaFai
 Lau" <martin.lau@linux.dev>, "Nathan Chancellor" <nathan@kernel.org>,
 "Nicolas Schier" <nsc@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>,
 "Randy Dunlap" <rdunlap@infradead.org>, "Sami Tolvanen"
 <samitolvanen@google.com>, "Shuah Khan" <shuah@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Stephen Brennan" <stephen.s.brennan@oracle.com>, <bpf@vger.kernel.org>,
 <linux-arch@vger.kernel.org>, <linux-debuggers@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kbuild@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-modules@vger.kernel.org>
In-Reply-To: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 07, 2026 at 05:03 PM Stephen Brennan <stephen.s.brennan@oracle.com> wrote:
> Since this extra BTF data is not expected to be frequently used, we need
> a way to have it enabled without costing much system memory. We use the
> same tristate approach as was introduced for BTF inline call site info:
> a new "vmlinux.global" sysfs file is created. The data itself can be
> built-in, or built as a module which is loaded on demand.

Let's put the VARs into .BTF.inline instead.
vmlinux.inline is loaded on demand already.
Then no need for the 2nd tristate, ko, ELF section and sysfs file.
The kernel code doesn't change, and the next kind of debug info can go
there too.

Also drop DATASECs. kallsyms has the addresses.
Without the offsets there is nothing to dedup, nothing overlaps, and
kallsyms can stay where it is.

The cost: a debugger that needs only the VARs loads 11.6 MiB more.
The name .inline doesn't fit then. It's new in 7.4, so it can still be
renamed. The diff doesn't do that.

It replaces the whole series:

diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index 1d35a99..caad9e7 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -430,7 +430,7 @@ config DEBUG_INFO_BTF_MODULES
 	  Generate compact split BTF type information for kernel modules.
 
 config DEBUG_INFO_BTF_INLINE
-	tristate "Provide information about inline sites in BTF"
+	tristate "Provide information about inline sites and variables in BTF"
 	default n
 	depends on DEBUG_INFO_BTF && PAHOLE_HAS_INLINE && SYSFS
 	select DEBUG_INFO_BTF_MODULES if MODULES
@@ -439,7 +439,7 @@ config DEBUG_INFO_BTF_INLINE
 	  These sections contain split BTF relative to the kernel or module BTF
 	  and are made available in /sys/kernel/btf with a ".inline" suffix.
 	  The information describes inline locations and how to retrieve their
-	  associated parameters.
+	  associated parameters. It also has the types of global variables.
 
 config MODULE_ALLOW_BTF_MISMATCH
 	bool "Allow loading modules with non-matching BTF type info"
diff --git a/scripts/Makefile.btf b/scripts/Makefile.btf
index 8cd8c88..7c2513a 100644
--- a/scripts/Makefile.btf
+++ b/scripts/Makefile.btf
@@ -24,7 +24,7 @@ pahole-flags-y						+= --lang_exclude=rust
 
 btf-inline := $(CONFIG_DEBUG_INFO_BTF_INLINE)
 ifneq ($(btf-inline),)
-btf-inline-feat := inline
+btf-inline-feat := inline,global_var
 pahole-flags-$(call test-ge, $(pahole-ver), 132) += --btf_features=$(btf-inline-feat)
 endif
 
diff --git a/tools/bpf/resolve_btfids/btf_colors.c b/tools/bpf/resolve_btfids/btf_colors.c
index 5d307d7..5f61d27 100644
--- a/tools/bpf/resolve_btfids/btf_colors.c
+++ b/tools/bpf/resolve_btfids/btf_colors.c
@@ -126,6 +126,9 @@ int btf_split_by_color(struct btf *src, const __u8 *colors,
 	for (i = start_id; i < type_cnt; i++) {
 		if (colors[i] != BTF_COLOR_LOC)
 			continue;
+		/* VARs are enough, kallsyms has the addresses */
+		if (btf_is_datasec(btf__type_by_id(src, i)))
+			continue;
 		err = btf__add_type(inline_btf, src, btf__type_by_id(src, i));
 		if (err < 0)
 			goto out;
diff --git a/tools/bpf/resolve_btfids/main.c b/tools/bpf/resolve_btfids/main.c
index 919b301..1ea5671 100644
--- a/tools/bpf/resolve_btfids/main.c
+++ b/tools/bpf/resolve_btfids/main.c
@@ -1787,7 +1787,12 @@ static bool keep_in_base_btf(struct object *obj, const struct btf_type *t)
 	case BTF_KIND_LOC_PARAM:
 	case BTF_KIND_LOC_PROTO:
 	case BTF_KIND_LOCSEC:
+	case BTF_KIND_VAR:
 		return false;
+	case BTF_KIND_DATASEC:
+		/* The verifier needs percpu variables only */
+		name = btf__name_by_offset(obj->btf, t->name_off);
+		return !strcmp(name, ".data..percpu");
 	default:
 		/*
 		 * Ordinary types stay in base btf even if only inline records use them.
@@ -1809,11 +1814,12 @@ static int color_btf(struct object *obj, __u8 *colors)
 	worklist = malloc((type_cnt - start_id ?: 1) * sizeof(*worklist));
 	if (!worklist)
 		return -ENOMEM;
-	/* First, mark all types reachable from LOC BTF entries. */
+	/* First, mark all types reachable from LOC BTF entries and variables. */
 	for (i = start_id; i < type_cnt; i++) {
 		const struct btf_type *t = btf__type_by_id(btf, i);
 
-		if (!btf_is_locsec(t) && !btf_is_loc_proto(t) && !btf_is_loc_param(t))
+		if (!btf_is_locsec(t) && !btf_is_loc_proto(t) && !btf_is_loc_param(t) &&
+		    !btf_is_var(t) && !btf_is_datasec(t))
 			continue;
 		btf_mark_reachable(btf, i, BTF_COLOR_LOC, colors, worklist);
 	}

pw-bot: cr
