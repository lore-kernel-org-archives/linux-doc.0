Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797528676;
	b=D7eLENL6due4lK2Ha9Sj2eGBdS/5eOnFyhkDdl75ZeEH3gi0+IAvIdwkeVZba44cKMPR
	 sZTRG1RdkXjtBU5Pco6l8Dt4yEEJTNBP4hrWBtRf2774EIfNc3npNe4XgarZnnO5Q/scu
	 wXf+4zUIyMyk48XBcclM8iauKGX9xrPaTN6wS/2pwXGYaRsbKC/9RZ0dDXhKWtoMQMr6o
	 uEXukZQW61AQD6BY4fNKJia9iANu2+ParVkreZgLaWJ7UgRs8NUY4BujRvOzddpKT5vYr
	 rmpZlLjhjweA0gOFg8qeW1wAFV3wsVC0oF+BoxfLizHPzE+otwzrtdqalmbf11odk6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Uub2/sByDTyi9QidMpZQAFmijsW/tLD6cWUaCvmqzMI=;
	b=st1zkaNP3uB3dzByz9p0Ug1We5vJmdzVgn2ts0izlx9RHSGaKu+0VOVbZyO0qBUUQFWd
	 uQ2L0w6e8F5sXJStop4Fy/Yx9cXfFKiWxq776MhQIZds6iJZ0RvTZaEjDYeqSO7LGiJLK
	 LSodZixE6tLhd/IqzS/sCBalvau+IGRkPxaqH8S+w9suRJDU/ZWA5EYJtqyb/2L5gZ/Rj
	 ZGAgwce6agO1X9cbrRY+XQ2XGw4AT0SjMU3C3IOEZ7i1QJmoQUCf016WJmILOJeYaHKv/
	 zkcO+aOI2j8ISql2Q5UGv4fefvYL6OxPAPXj+Oum3KDU/FgmiyNV9q1dDvyi9iLnIZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aoCJVjth;
	arc=fail smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 592B1606A698
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 17:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 592B1606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aoCJVjth
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c525b413cceso190407466b.1
        for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 09:31:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797528675; cv=none;
        d=google.com; s=arc-20260327;
        b=BK71jOZDrbt+B0BbTG2OOkYF61D8U9bEh9qoWAzmoH4Bt/3+wHEvM4QksuayVVkQj9
         RlXsDUgOswDnZdwDGilOC/FVAXbK8MrLV8zDXb+RgO/pdR+OmG+v8DbgWQD+uQpHl1JS
         6qinjviIIpZC5qtTl+Q7AFwq586XV73MW8PFwbyK2b5NXLmp1AmXMwypzDwL/6dOsXvk
         zd608INWXfLJUQN0nuqD9c6IA0zmnVZb52QVtjMm8tX8vGmMqCaZZJng46LDJh4E++hW
         V+2YKvrvzTF7jFp19rHYEo4TwiaBB1tOE3C4/coGSUm468qQhq7RtcJK21lQovJ6Ezoi
         ejfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Uub2/sByDTyi9QidMpZQAFmijsW/tLD6cWUaCvmqzMI=;
        fh=7dJDPxsHezI+5eMBtRmLA9NoBfQbzpRwmjHcnhprlWM=;
        b=aTBHHVpUMW22rARiXt5TLAk3PjCObL5AkAUdWx+H1LjhphsAsxnULilBt9srjVFRIe
         ufV9w7s+f49OoOlAUZH3JFq9RFBBUZmXM10YJGyirC/gfPjgcQxmA7F06NkZ+CYfIjjn
         jyjQeXUjJWQ+1mHMDSpQ2XFnCC6gK3eK8tYOuia1nZenAIi2vIJTCR4lwWuiTbx9A9Vk
         Rd5KaZhOIxTSNdj5fJfHRqBVCMBRxFvFSQEqqjWFhr2CM6UtuA/TLLMslq3rP//uCRM4
         eOT1QhyIz3IAbJcZaooJmR0C2gtRX7Hj+96bWEtO9JTFjlcWVmwh5nDH45V0RbbAn5gu
         PFkg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797528675; x=1798133475; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Uub2/sByDTyi9QidMpZQAFmijsW/tLD6cWUaCvmqzMI=;
        b=aoCJVjth0aRjRB/KNE0rrh5sQQqMc4Cje1w4+vybNHP6T33FCLGL2PUmInlhIb4H8D
         hptcbWlNxAzE8Z/CaWPyPmwUCc8NSitEvC8k+HUV9Vxc1h2k+BKc9HuC+zoVq42TNJCN
         B27gb68Ac2RuRWYwiPwyVmhRitmKGyCYTDe0AEPH5MTWW27LVjLpvvNGZ1IvlHi/Vohn
         q/skAdBm/qHfZQ2FkrUTMiEMPVrATy8N+22d675iiS+LKTYIQuaqE7X3uhW0uqmYxgHX
         4lxnwL2K2c8a3CXKnx/TDZWX9Av8WZsqxr7W7/Y6Er0h5r5YX2vb5xPVk7LfvEsjv98h
         VQng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528675; x=1798133475;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uub2/sByDTyi9QidMpZQAFmijsW/tLD6cWUaCvmqzMI=;
        b=L2gmJhMWE4IFsVJQrt1bSEl+qANXMyU82vhRD1T3+OPJxbxwGIxGKMlwLdtpWklUjm
         y+UkhrDCnnIdkz0Xi6qlY3a4MPKMHzAONDTjIA7tep8APVs1zg7q0dcLClhaMMXOt3HA
         DAl2EIfPqBQ77kiWFxtdf1ethR7fF07GZaFp6YcA5Pir/45H20FO+I/IkoVlbqpgPNxK
         bwyawu0/9zr6g1edveQsA6JtO/mDgmeG0VtzohqQb37k4cM2ocL1B1TwkWSxtRoTkIhK
         LKXBuYM5vST+4UDKDs3+Auoi3BXCne7g8bhW9uKnaMeVxbxKShZzoN7gzBYb2XVNQkJ9
         Z1sQ==
X-Forwarded-Encrypted: i=1; AL+hErEG5NaTg4sl1N5XXtnrNSNlByfeYISOFeqBZ6L/dsWAmEI/Ug4GUtrmxvHUCV9rij//yuXC4UoWiQQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ7Dm8a4ZcBP844ZBJ7RLb6kK5RTZOVriAao0n+IDN8VBxv0vE
	romRTc8+yieF5SeExl+TnyrLkNoFtkiHBAkce/8mUFkEOHe9WQPbAr0CSTDySzPDstIYdAZlUiw
	K5mzsDK9LFbEWd5Y+nos4goczXbBC0C57Qw+Knp1i
X-Gm-Gg: AZFdTZetjsiUEp85ADX5NJ0VvP+BRAxAYhouLLnPCEUxsfw6GOSBqqM9Bgt2lH+b5ng
	Cta4+6N/gAcFtaVPPzhqRYmO/9u2jViIGhRGHmu6SZFEYFI5Nk+u2TppirwWqczYggmi2XXGj27
	SJA/1uWPvdb6C67naCszOeZJlCtyUd1oZlG46wxNnsyFlVqxWDd4FvkD6ddwmDeVzoYiuVaJs5O
	I+VN+mQtGHln51IfgHKX3f+IGcWWNwqX/piDx4m1QUEbhIOS+GpiVILKxbtiTYD/9GrVmfxQ14I
	DFrJYrPv1+jxJ/8U/896lj4Fz0S3DYMMgT4DC824rom6wuIxZ6x026RJr2PF9+JUyZBe/hICCmH
	vq73aFkgpg0CAERzbbZzzC8fTuEgC5h0TBtZvVqmZw3pKcpx9d9WfwNeFPh4AYB6tlU/jk93fLK
	gJEHoKtiFD1+sj
X-Received: by 2002:a17:907:3f9b:b0:c55:8918:ef26 with SMTP id
 a640c23a62f3a-c56a375b3c9mr187453466b.36.1797528674005; Thu, 17 Dec 2026
 09:31:14 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com>
 <CAEf4BzZKN-dtQ1xzByrDY9HUwWzkcLTQ5MKk9kUAS9r3Y1WtfA@mail.gmail.com>
 <CAG2Kctpx=dB6SvS812Ex+u20MhYqExMHu=jAb+0ix14L3=8HMw@mail.gmail.com>
 <20261210-unbeschadet-vagabunden-trugbild-319ad196026e@brauner> <CAEf4BzbVhQRvc4B8CWjnKKrnRf=vVy2ANmSgsCoA471Ha_2gwA@mail.gmail.com>
In-Reply-To: <CAEf4BzbVhQRvc4B8CWjnKKrnRf=vVy2ANmSgsCoA471Ha_2gwA@mail.gmail.com>
From: Samuel Wu <wusamuel@google.com>
Date: Thu, 17 Dec 2026 09:31:02 -0800
X-Gm-Features: Aa3M54o3g6DF4GvVrw2E5FnHAiw6ydfxfp_fhsxOUdOQMZh0hhl9mnYaFdQxXJM
Message-ID: <CAG2KctpD8h8vZjAhQ8SiQ9eMXJvxTjN435d2GhrP-0oMvtt6GQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/10] kallsyms: Add KALLSYMS_QUERY_BY_NAME
 and KALLSYMS_QUERY_BY_ADDR ioctls
To: Andrii Nakryiko <andrii.nakryiko@gmail.com>, Christian Brauner <brauner@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	John Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, david.laight.linux@gmail.com, 
	pmladek@suse.com, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, bpf@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 10:27=E2=80=AFAM Andrii Nakryiko
<andrii.nakryiko@gmail.com> wrote:
>
> On Thu, Dec 10, 2026 at 2:35=E2=80=AFPM Christian Brauner <brauner@kernel=
.org> wrote:
[...]
> >
> > Let's split it instead. Please rebase 1-6 and 8 onto vfs-7.5.procfs and
> > I'll take them through the vfs tree. The rest can go via bpf-next once
> > the kernel side is in mainline.
>
> yeah, works for me, thanks!

Hi Christian,

Friendly ping- I split and rebased patches 1-8 onto vfs-7.5.procfs in
v5 here (includes patch 7 since selftests/proc includes
tools/include/uapi/linux/fs.h):

https://lore.kernel.org/all/20261211013215.2443888-10-wusamuel@google.com/

Thanks!
Sam
