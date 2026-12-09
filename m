Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797588;
	b=PmDQS+X5Vd/4JGpoYsLj1LwJ3j37eyT0YGQanTcdPzwTs//9jE8jPrx+RUC1QmXelhn/
	 W0u8Ft4sxqwUKtyE54vqG8qi1HsxCgblFqGvocFFCuj5DRoRvpR4mXnmE5H4W7q4GvcJJ
	 bf7YNAynLpkKosIViBaQWzu8nM3y4pARRiHpaLv3Rv2fOcAqjLseo+PlGvUToF8g8nQTp
	 36TKhtNMUYEGzq4uFKEugUFHW1FQXb9dOLa3qyDn0VcHjHB3Vljd85T1kx6vZnrjMUi0z
	 b2v7EpQfvr3Qvl7KPR+aNgooSHMlsUQqAO3aKshrbhujpCofHUc9gY5s183CXr1coIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=FZufmeG2DjNQRPk1pFVKmf5e130g84t8WDFEbdWHV7w=;
	b=kQZzusYiM0QWjdy6Ttg6pYniLUBSJIbpOw8sQipb4fLYlnwEG47io461cTZLkI2CKx33
	 ls8HcDiMnHw5K6T+ascePVLG4PLa8biEY2lZIYF2I40zVk1+WEKBdjdXFAg7rTSA/T7qJ
	 VcPWHPNzp3KfE2KEPmZwC41hqcQE13ZUfkkxNJ1Ve/WyQPsFcM7/d9klfnE+5Z0LEwGxw
	 s/RJ3yRkfEJML7g6xlZpJDjyGlgsmI9j4D1bkKwaCUrfspan2xvJHlEsDBHQF8Di7IZ01
	 evHXSKuyVUIXMUQ+/yrP19Pn6HFv+pl1Js7EzYdRigGKrVcypniKQqTyWkVlVFDpdkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bCuf+uBg;
	arc=none smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12D55606A32F
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 06:26:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12D55606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bCuf+uBg
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67db89857abso647945d50.0
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 22:26:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796797587; x=1797402387; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FZufmeG2DjNQRPk1pFVKmf5e130g84t8WDFEbdWHV7w=;
        b=bCuf+uBgS+2EM/bpGPoqIvo9dFKdwP4oNnWF+gYRYAU6BYfghGyhMpVPecjdjwStiZ
         6V9c7ZIwdfHH/1x/0eyxT4l9byBhPJBLB45QtmKl5Zu8h31/0rUnHYJMaEy5a+NLrV/H
         vc/LNwFgrh2NlQjN5Bj6e9hzVcAn64IDhzrYA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796797587; x=1797402387;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FZufmeG2DjNQRPk1pFVKmf5e130g84t8WDFEbdWHV7w=;
        b=ua5lr1NmXGv2EHPLDFwzs959etmAIao8YAJapt1PgB5M0I/Eb4aRsLVv2shnM9KEGv
         LAemiafhiukejYZUFzuh980lrIXtDXyutnXjD4prXvThfbGv8GjiWXurwICHyjZxfpTY
         Kvz6G443OhkaKaskAwF4Pcq7ZM7xVqT8120WNCIeYh460VFhUWyemADoR88vlHhqyP7v
         /9l/DMbIo0w5ov/tYEz9n5oXtsemOhw9XHpu/x1SIPUfJImh2JhX1qHDIbmzcaaRJmPY
         Vslw+WgcDXiMd3Q7oCdJHMWOms2+j47XIXa5+1A5fiuJ9hDc/CcK7tEkZVMurrUjlgTU
         Dx9w==
X-Forwarded-Encrypted: i=1; AL+hErFlPBgqfndTl853xcMfbTJxz2xvO0x2F0EUycNAnuFdI/w6gR9iMDesZFKH+3CrnZykePrCm+anBq4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/CmzIDDYds2sRj0DTkV4ZpAOu9zbcW3OqSzPs3JHsOgu8vwTEe
	oVuW4F6xlO1gIeJrPKVRTJUcvaxkzH9JXG3rMNTf99v/ylHAqNVe4yUD2WIqNwDws40=
X-Gm-Gg: AZFdTZfGxw/Lt92nP0S1CMkwQLbnCpRKEPZe8OI9OppChN6CCG2ULoTfezF+8GtZBjc
	xBk86BHj6Oo45y4BMnCgGpaSr1+ORmJkPjXkTGlI53uiVUZQoB/ts3fIKX3yKFM7hL709wvrx3w
	e5azn8QVRQx5fFZ0+8UP+UQkd2+o7ESb15Jh3pMtMh5JW1+yfn/thVmImBQxQqnCnijaoJ+lcva
	xkq4jjVotdi1wd85mKTCfDrddMhH99P6uElsneL1n8rA1iBG7AzP9ITXtTRU8/IaXV4stFVcFLU
	K2ytjgwLbJWoRVfDQO7ny4NOqUA+UCUwrG5qXdoPrkbd1vh3QPs/J5OO8ovj8MbP99eFot7968c
	NnPMkNQbdkz8VY49HQ3Q+LEyJT0QDhePeuaLExcSWR55GjDdxa199AmdURuOg6KRlXxEFxJYvUw
	WWxkzu+0eaqdVm22XAAlqYUoAoF5HNXUQm3kXyRuzg/6lEGwozcWzeCgonfkapytLo7Wp453Kl3
	+3JqKG2Zjcdbm2pTeWx74d52co7LhizsBGkzDdOn4c06fnUuYB/it3Unt909LGuSI1RvpU0ZTOE
	QuzP8nlhPjhII8LpeqQi3zit9fjer68kPqfFWRRQlCHF4Q4rLkpXWg+tw70eADigI5an9T2FEU3
	S0ukWuVeKJPy1vKq+47fbCD9VOkKi6D/Ha1EIecufEDhTQdzo14sxiu83bwmaq6sG45Vmw3B56z
	jDnSoTcr/B4fMYFiIemLIorUx0YLumnQTy+WnzhBi4qaI2vFtBrRtlhQhZ/HxRFvWj3crY5B81a
	A8vdJtRyDAz9lZ0eWg=
X-Received: by 2002:a05:690e:1909:b0:67d:b8a9:2569 with SMTP id 956f58d0204a3-6802daddb48mr656099d50.86.1796797587044;
        Tue, 08 Dec 2026 22:26:27 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cadb6a3sm910875d50.9.2026.12.08.22.26.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:26:25 -0800 (PST)
Date: Wed, 09 Dec 2026 01:26:22 -0500
Message-ID: <cover.1796791543.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 0/2] docs: coding-assistants: Tell assistants to search the
 lists for an earlier fix
To: Jonathan Corbet <corbet@lwn.net>,
    workflows@vger.kernel.org
Cc: Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    w@1wt.eu,
    sashal@kernel.org,
    arighi@nvidia.com,
    rostedt@goodmis.org,
    tj@kernel.org,
    konstantin@linuxfoundation.org,
    ljs@kernel.org,
    laurent.pinchart@ideasonboard.com,
    kernel-team@meta.com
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

coding-assistants.rst currently does not tell an assistant to check whether
a fix has already been posted, and thus an assistant that follows it can
end up writing a fix that is already on the list. That happened recently
with a sched_ext fix, which was applied and then had to be promptly backed
out [0].

Patch 1 changes the procedure's steps to "#." so that Sphinx numbers them.
Without it, adding a step means renumbering every step after it, which
buries the actual change in the diff. The rendered page doesn't change.

Patch 2 is the real patch to tell the assistant to check for prior art.

v2:
- Use curl against lore.kernel.org instead of lei, which is unlikely to be
  installed, and document the useful search prefixes (Konstantin).
- Use b4 mbox --minimize to keep the thread small in the model's context,
  with a curl fallback if b4 is missing (Konstantin).
- Fix a typo in the patch 1 commit message.
- Carry Lorenzo's Reviewed-by on both patches. Patch 2 changed quite a lot,
  so Lorenzo, please say if you want to look again.

v1: https://lore.kernel.org/r/cover.1796704776.git.chris@chrisdown.name

[0]: https://lore.kernel.org/r/20261204093507.424049cf@gandalf.local.home

Chris Down (2):
  docs: coding-assistants: Let Sphinx number the bug procedure's steps
  docs: coding-assistants: Tell assistants to search the lists for an
    earlier fix

 Documentation/process/coding-assistants.rst | 48 +++++++++++++++++----
 1 file changed, 39 insertions(+), 9 deletions(-)


base-commit: a0ead7121d71c55e27bf89e312f26903315c3864
-- 
2.56.1

