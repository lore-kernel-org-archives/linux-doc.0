Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796067097;
	b=rvTgfjimPFgmrvhn7Pc7I005va7vZ58ApaZje4RPVKWzspSlGZ1JilwPb6cFTTKCpw7D
	 iO2nFfXYTCtUj2Itlt9KiinjWMM7uRxJdT9JPSP8xDAJCBea4jXiQABg9dBO4kqU6k00X
	 02KyzCDTkwPmRp40YTUPskeRG3C2g0cFnR7so7JR/DBotHuvKzFARFsgdK68+eS5tATbS
	 9HeIHdScB5YruPMl0hdtBUSmLPmoNOzw8HDpTvWqkXabb9EdaxdJqM1Bjniva4H25Ft34
	 QzxIZfxLw9BNq6G9kvGIx6W0UjgwmSfKZ00+JpPsSCh1TNu0B42ZLreZ1p6c0aK2ccA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=pok4aZtiqMkroXERo3yq4Hchelj4HliucfIAG1w+DUo=;
	b=3+66u153Li8GZUnU0k9MUfeCR+cMaA3LVEMpXuPDhiJwqJJn+fT1VKWpreA+IdrEAitk
	 YFOfcHnwSnJSmDycfB0YxaiLZOtbkzH1SeTv69FlaMDeJP/V7DHjzOLlJD0qcOFUb/1aN
	 zsvKtFfdWeBeRLaj8LT9M215eQdAQmWT4gPtsC23RyXuU9xugIoAsDSVViNQ+1Uq2/6zE
	 9vEooQppMuPtWKMg8u79AXr0/IeBrcTOxTvTOWlR4jeCRD0MwZIi4RwJR3QGzjvAtELCj
	 13CDrD+2WOXHy1fDcmzWP3+bgzX6qEpMRO1ieQ8MZbVUVedlhkYVI3fdNjng0LeKajA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PEuEelGy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745BB606A327
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 19:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 745BB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PEuEelGy
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67da3d03263so11004870d50.1
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 11:31:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796067096; cv=none;
        d=google.com; s=arc-20260327;
        b=TyhyAMyI9vUGDBX7Ty8o+L/kO45LDIcXvwKI/wYDqB/IWhjvwxEA3zg9JavPvd5tup
         WSbNLODj2TmPNkbvCWE5olQa623Xn1DNGT3GbmAURMWR0iDSzZyKAhHBrMBelX2qi1I1
         ZXOrEoIFRaomC9BnDwQX+TirFs5ySHvzcCAKIuc8OJqpljuTBsShvDTGPyNA0VCfniq5
         Pck0TUz4adKlR1LuknmU/DW/WqKuJ5xUChoYdBfnQjbOVdNVQHKDjdd6tvHwcNgnOm1S
         YVpi3Bj/reGTD4asHnWS1ZIoC3pPUBF8oXIV9Y9DK38LO2JLkgwqipOLqyE6OUvp4i81
         7azA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=pok4aZtiqMkroXERo3yq4Hchelj4HliucfIAG1w+DUo=;
        fh=sVCbYPiwsw0LKSpIXVQFvTzjlkC2DQ6KnOhCeBlJ6DE=;
        b=qZSOqJSXotTg5WrNjCZQnUNCd9idIokyyQEd0Zn7jkydl3BLn8+Movfp5+88F3W9aT
         LREojSzdb0dfvbh87LFmScDhqaw3W6RyEL9WpnUdITbuoTpaSNgqZXzXv95hKKkBkYuv
         lFGJyqb+QvY44l48ikkmBHn0Swf1qGsNR2SK0sYOpe4YmTPd9zZD5A96hnoWq+wUfvUK
         HoN9oHtP3R7wmTNIdlKN05pqjQOb0d7nMcsUzMyGM6cV17Vo2qOwOQCXhFcR+7yETgzU
         imqWp8PcUVjgR++w5X77OAtoCu7fLB+Gw61bEoLbX1htVyhBpTqxw45j1E0HbyA7q+qR
         6VAw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796067096; x=1796671896; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pok4aZtiqMkroXERo3yq4Hchelj4HliucfIAG1w+DUo=;
        b=PEuEelGyXhdRAar8PDfzmPiPpttUiLyIHdESDupTaUaL5FSCegYgYm2BXuecJnMctm
         19aIV3rP4VzftmgFgClKDsH4WZUzlmNdQgdj4xR8ehwuNNAhdIoEBES162etW3e8+N8f
         X75z/JYcBT6QlRW+LcSjPkKatHc+u8TYj7dqjZ9A/1llGxLN/9jzDbxb2ttnvIpDQxc3
         DyAnJKlxFjB4tk+NtX+j8ayDn+nSSjLA1SDTRfcUA0Pqz8NdjKrvBxKeCtsp4S0YXcKF
         D4q3rkRrj8mLH2ph3PSjS++d0ANH8jzgBRxF5+Tj5uNGlMZUiXOBHxHxRI7yR9MfunPG
         KRMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067096; x=1796671896;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pok4aZtiqMkroXERo3yq4Hchelj4HliucfIAG1w+DUo=;
        b=ba/iPW2vMKcRB/Ak+A3bQYzabS6eDMOXgmtjjfeQ6zTAaYNmcXE6A5XsUrHJ5hMB5U
         nB3kl6NdKn6CekTSg/uvFyGhxHHfHDBflbBZyRDbl51NA78nTklqmQvd9xv8teDDAPfE
         TvnYaWfMpQucrC3Yaeoohfj2+jDw8JxSkXYlqj6CWkL0XALN59mCy7RlCIQPvk+A6G6z
         DDKBSg8lrOIMuwVd/wvg1Gm4oJOPY3JWLTy6WgMoLTXS65dImu1rMNBtsE2oXOfQs1ij
         Usc2rU+4VwxcGeW6r/8GlbqdSKZT9nXzrkFO8CAV5dAcl13VIBhSFXdSEMwfh14D+ygU
         Sq4g==
X-Forwarded-Encrypted: i=1; AL+hErGkwr5jKjDIJEqKESsMNNHBi9NgCPU7EO8Ma3mbgw/5nX8aQodg9UqJxWJrLmC3pNl0x0RZd7YsJRU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Bt30oF+fkbqT2Y7C43mDKHtY5zd5fOeqBCl2ZctHOzRdLeAtO
	jkgEEf/r9F7vyVWwLqEk8LJir6tGudPgsFbwiebTS6DLwjHhjR0YDLPAUZ3YgxFizAmNoOhv53O
	2Z8NSGjEjyB8aXNoikCas3jTDmL7Qp37tyNW3g2cu
X-Gm-Gg: AZFdTZfZ0KG6g3E55c8Zm0s3vMS0mIG26FTZnmvmJQ8k8BVdwhOVsgLIo3cJebGCIs2
	KPwbtDlIWpD9IEPVEOH8YpLOF30T6yn90R4DCwQX7sEQ6e1dTFX2a8HdqpplZwVmikKI3R3Z3kF
	ezzE+q9PpOi3SRNpQFgrv5yPKztp2hvItBK7qY22VG8nTwkt9se8W3QpjvDwGdDa7UwfmDSaCLd
	fY5euSQpQhu5OV6GMq8mQVzc6AsV7TbI44yP2ICTnaSvSyfQweVkRcA9hSIy7JiPI8+qQBmQiEz
	EaY12iiu/5VibuanLA9yjmHSPrce7FxWi9ZdeG8rynCvd5cx4bYbLWK91QQAsa+401ijYvDPAOO
	7Ob/dcfQQj7J4tF/HKqvYkmdMpuYVbRKQBjsM
X-Received: by 2002:a05:690e:1444:b0:67d:b8a9:2575 with SMTP id
 956f58d0204a3-67df43f279cmr12117246d50.30.1796067096469; Mon, 30 Nov 2026
 11:31:36 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Andy Lutomirski <luto@amacapital.net>
Date: Mon, 30 Nov 2026 11:31:23 -0800
X-Gm-Features: Aa3M54rj6RGojO49SgiXSP_2-zkb2g5ubFsZHJUbtaW9Pa2HF2zEsbJU30zucG0
Message-ID: <CALCETrVHsA8uW3sPiR2x6oucq-be9eqB_QZSvK3=s8qUF2MiLg@mail.gmail.com>
Subject: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
To: Christian Brauner <brauner@kernel.org>, selinux@vger.kernel.org, apparmor@lists.ubuntu.com
Cc: Andy Lutomirski <luto@kernel.org>, "Hallgrimur H. Gunnarsson" <halg@google.com>, Serge Hallyn <sergeh@kernel.org>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>, Kees Cook <kees@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>, 
	Linux FS Devel <linux-fsdevel@vger.kernel.org>, 
	LSM List <linux-security-module@vger.kernel.org>, 
	Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev, 
	keyrings@vger.kernel.org, 
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, 
	"open list:KERNEL SELFTEST FRAMEWORK" <linux-kselftest@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 5:39=E2=80=AFAM Christian Brauner <brauner@kernel.o=
rg> wrote:
>
> But I really really want to merge CLONE_NO_NNP. But please call it
> CLONE_CLEAR_NNP from the other thread. I merged CLONE_NNP for v7.1 and
> it sets no_new_privs on the child, so CLONE_NO_NNP right next to it is
> going to be confusing.

I agree on the name.

I looked at the code.  I think that the core functionality would be
quite straightforward (like ten minutes total writing the patch and
some more to test it a bit).  But there are two messes:

- apparmor has this thing:

commit 9fcf78cca198600b27c44b4e50f00f8af3927f17
Author: John Johansen <john.johansen@canonical.com>
Date:   Sun Oct 8 18:26:19 2017 -0700

    apparmor: update domain transitions that are subsets of confinement at =
nnp

    Domain transition so far have been largely blocked by no new privs,
    unless the transition has been provably a subset of the previous
    confinement. There was a couple problems with the previous
    implementations,

I'm concerned that the whole mechanism is unsound with CLONE_CLEAR_NNP:

1. ctx->nnp is a single label, but in a CLONE_CLEAR_NNP world it's
possible for a task to set nnp more than once and to have labels that
are not logically subsets of each other at the times of both
enablements.

2. As noted by the comments in the code, it fails to actually capture
the enablement of nnp -- it captures the first exec after enabling
nnp.  But one could set nnp, then set a malicious seccomp policy, then
CLONE_CLEAR_NNP, and then exec and change labels, thus compromising
the new label (but only scoped to a new userns).

I'm honestly not convinced that #1 is an actual problem.  #2 is,
although it's arguably a fixable bug in the code.

One solution to both would be to disallow CLONE_CLEAR_NNP by an
apparmor-confined task.  Maybe this is a good enough solution to make
CLONE_CLEAR_NNP useful.


selinux: The logic seems to all be in check_nnp_nosuid and its call
sites in selinux_bprm_creds_for_exec.  This has a similar issue to
apparmor's but without the exec complication.  A malicious confined
task can set nnp, set a malicious seccomp policy, unshare and clear
nnp, and then compromise a label where the policy did not intend to
grant permission to transition to that label under nnp conditions.


The problem is that my proposed apparmor solution doesn't apply
cleanly to selinux, as there is no kernel-level concept of an
"unconfined" domain as far as I know.  There is a "permissive" domain,
but I don't think existing policies use it for the unconfined domain.


Anyway, here's a concrete proposal:

We add a new LSM hook clear_nnp.  The logic that one may only use it
when unsharing userns goes outside LSM (because there is nothing in
the hook that indicates that userns is being unshared, so it can't go
in commoncap).  Apparmor implements it by only allowing unconfined
tasks to do it (and apparmor devs are welcome to change this policy if
it becomes useful).  selinux adds an actual new policy
PROCESS2__CLEAR_NNP.

Open question for selinux experts: does this need a policycap at all
or is the handle_unknown mechanism adequate? Should the existing
selinux_policycap_nnp_nosuid_transition be checked?

--Andy
