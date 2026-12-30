Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647893;
	b=FS9sDxlXzpA6/fjfmGZqsiprud2mSoDKfYVFDZn3HZG7p0vb8O0yqM4KQ5/5yo2egRub
	 yOJaSgLxXZ8Z7ilV007tMVTeGFfjjusCZIwjS/3voKI2nZarzoeVKmnCzo/PKR+m2kbuV
	 aq21do7AS8bD7XW/4l06jVS3v7P0fofgCs1qWHGSITaAHieqPhx4+n2nyd7nqMemunnJM
	 Qir8y78sj7If0WFyPVk/E5Kwq63F2hecAmpDXu6XOJWVYjD3mzT4NWfuSWMWkzE0kPj+Y
	 3zn3MqySZGWJpG2zJD4lpfsWxRGOxxv3yTAVPeiwh8VpFQcCS3S1FoZr3asyvVVUSXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647893;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=ZpyHCRpLA756/fsgh4ah+qIkOyomshqIoKCNOepw+/Q=;
	b=lZdFuoamPAnsD4WjA5/EG2MzyfdT5J6UOB1jmSJ+W/AmAYP6wMJqL2pvm32r1bIOA3vm
	 mEziuEtCUUqn26bmUV7bg9h7TWETVjAJmW1y00VFnMUr3OeSJEOABRWzb+QQ7Xc52aLOE
	 J1+qw4HHQEZUdYvAlzLWN5DmDQkNzpJApu4Mu9HLHdoNhxkVm/WffNdJn+zml7/TBhjdi
	 rVSlr25fMn4tbBaWq+ZoXDDttHvVmmvc+igF1MnX1DxYlT2CT2b1kFip4SrN3K1IJf8CU
	 JEKJlZA6EYAq8lTjSnqfGaLTH7RBYJJAHIyPeTU0TX1Aj0WckY232an9JLbVwpUNsSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Szw4bZFY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6DC5606A683;
	Wed, 30 Dec 2026 16:24:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Szw4bZFY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F32AF1F000DA;
	Wed, 30 Dec 2026 16:24:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798647893;
	bh=ZpyHCRpLA756/fsgh4ah+qIkOyomshqIoKCNOepw+/Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Szw4bZFY1d7dO0DzO7RGJCoLzsosw2RiVxqr5hFozIKUs55zopgcqNAwbzWZq9ueV
	 0m1VXAHa1iFjwQwV8t3SUK7iC7zJg04vSLmKoiUDuRg+L6mHPRbgTtCFqZjlHjvqYy
	 Y4CiRG1hBX2VTUYa017kaZ8Lc1QT/55cNwqIsfAtv4pfA4BmnzVN4P2IRDmd7a+ygb
	 NBhbMw0Wk6oxIq2IicUywa04CxjZaPzCA+2h6CjHxNWYnvHRZK6IL6FZglyGNN05hP
	 Xi/ZY/mIS8DE1Cs3qU7Z6JMl3lsKDhB+YnUd/Qi2oiwyqfmwkill/oYA6FnFg0arNE
	 heXEVpovMSifA==
Date: Wed, 30 Dec 2026 11:24:51 -0500
From: Sasha Levin <sashal@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Eric Biggers <ebiggers@kernel.org>, ksummit@lists.linux.dev,
	linux-doc@vger.kernel.org
Subject: Re: Acceptance criteria for documentation translations
Message-ID: <azUwU0DnG_05Cd1T@laps>
References: <87jykt5gxw.fsf@trenco.lwn.net>
 <20261228235326.GM2550@sol>
 <87cxqk3we8.fsf@trenco.lwn.net>
 <CANiq72nRJYEp0O746ckEYL-9qMMVwwDNU3zhx-TOLphJ3UvbEw@mail.gmail.com>
 <DNXKUM57DP5U.P4N5XX4XX7LB@kernel.org>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <DNXKUM57DP5U.P4N5XX4XX7LB@kernel.org>

On Tue, Dec 29, 2026 at 05:41:33PM -0500, Pasha Tatashin wrote:
>On Tue Dec 29, 2026 at 4:42 PM EST, Miguel Ojeda wrote:
>> On Tue, Dec 29, 2026 at 5:05 PM Jonathan Corbet <corbet@lwn.net> wrote:
>>>
>>> A good translation project, among other things, tries to maintain a
>>> consistent set of technical terms; machine translations can be much more
>>> variable in this regard.
>>
>> I think one could have automated translations (at least LLMs can
>> follow a given style, to some degree), while keeping maintainers in
>> the loop and new people still welcome. For instance, it would still be
>> good to review the most important documents to be accurate, to
>> organize the set of technical terms you mention, to pick the right
>> voice, to sample the automatically translated documents from time to
>> time to find ways to keep improving them, etc.
>>
>> If wanted, one could still know which ones were fully automated / not
>> reviewed by tagging them in the generated output. And, like today, one
>> could still refer to the English original when needed, so it seems
>> like a net win (at least from that angle).
>>
>> In fact, by doing that kind of work, i.e. having an LLM go through
>> docs, it is likely more issues would be found in the English
>> originals, and thus it may be a good way to get improvements to the
>> source too. So we could get a feedback loop. Plus more languages and
>> thus possibly more people involved in general.
>
>I suspect a model performing the translation should be guardrailed to
>focus on accurate translation rather than judging the factual
>correctness of the source. That said, having LLM agents keep the docs
>factually correct is a good idea, though those would probably be the
>same ones that help with implementing or reviewing the code.
>
>From my personal experience, automated translation is very high quality
>nowadays. Keeping the source documents in English (since the critical
>mass of developers understands it), auto-translating them into various
>languages with in-tree guardrails for language-specific quirks and Linux
>terminology, and auto-publishing them on docs.kernel.org would be the
>preferable way to ensure translations do not get out of sync, while
>still giving language maintainers room to manage translation quality.

This makes a lot of sense, and I think that it'll provide our human translators
a way to focus just on the 5% that machine translation doesn't do well.

-- 
Thanks,
Sasha
