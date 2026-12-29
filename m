Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584095;
	b=SeAzaGrRKxs2jgrAnjGkBtvzHOI1UgPQufGX3fSULUzB+dnEWkOIcpzJLEkPsqCAZdJz
	 YUXzBizPE4W1fUNRD2W1x0eOef1gTVtjkremoo4l0V7zxX240YgCGp545AWHIAzLoiFNI
	 Nm6ngm788x9Z+nax7c2Tm3FrRntA1pOt881zxHOzhDKaza4/3VlDQIU4WCCetT6O7Onxm
	 G9ApmBro9IxT7FDyMb0O1grSGDxYtDLFVKmAxKoxdmg4lcXc0xahBQBAyJo2OLuX2jTu7
	 QvH6sj5jSrxFIK/TlpBQACdG9SB8YdtmMulvWKyHX2P//PLVIB9MsYAI1nIr2/UXFOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584095;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=fuDgx31jkL71s1tAYT2h/odqskrRp5vHE2IEvfR96Xg=;
	b=kApihUcTHqh7zUZPdALL1Z/XA9ioMzxGlLOXdd9EAkpGSwJu7bpghv+LoxJScmdXzQWu
	 khp4WM57LxBuEv55esTJNkTVidl0QDDs2/3WyxlNO6d+cRSSpLYRZxMQ68APFsKhDqUwe
	 9O8HYJdgqLgdeUdT75qEvkWicyGVQddHybeHJw0jfe02loh8xBlbdtud6GoL1alrLwW9Q
	 mwhDJ9sVj7RCY3a/pdsoLVPQpnwSrms0XkpNdG9g3VC7uWuHwdGCXWo9LDLKmBNv7vG0t
	 4uCR8kXeLkDnA1Y2E3ZUhJSZyw9/nt+2thfsL7MRSOlQVPMLwU4TCyyFzN/ND0VHfwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TPe6eiG4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5559E606A335;
	Tue, 29 Dec 2026 22:41:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TPe6eiG4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93FB01F000D9;
	Tue, 29 Dec 2026 22:41:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798584094;
	bh=fuDgx31jkL71s1tAYT2h/odqskrRp5vHE2IEvfR96Xg=;
	h=Date:Cc:Subject:From:To:References:In-Reply-To;
	b=TPe6eiG4r9SDf/Q/40DCXQggMhMhvYf8PYCocbmNCkdlBPdyJCv46rNgFgn3ADCmq
	 M7kjmSLrAgokMMSTtcyPhA+AcydGEApblVy6c6T+hbr1Vlju00kKuYWve3zS68Cz4u
	 t/AflZlJsYv8A8wHuqU2pFtrhoxhLZqsl4xZZLO4h41NrVKjKZ0tsrAqxT+NzSurab
	 j6CPT5MU8CcH1XlAmieW4FieNnqkZoj9CalhhsyWF2OA+K9pg94LI4fnoXfxcsTYhk
	 G0tqJK9UgBhsCblmKwskzu2Sfr1vJqQ37U1Qde/wzyIFz2QDTN0a7nm8SG2qekgcVO
	 nQSJfbv/S+gXA==
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 29 Dec 2026 17:41:33 -0500
Message-Id: <DNXKUM57DP5U.P4N5XX4XX7LB@kernel.org>
Cc: "Eric Biggers" <ebiggers@kernel.org>, <ksummit@lists.linux.dev>,
 <linux-doc@vger.kernel.org>
Subject: Re: Acceptance criteria for documentation translations
From: "Pasha Tatashin" <tatashin@kernel.org>
To: "Miguel Ojeda" <miguel.ojeda.sandonis@gmail.com>, "Jonathan Corbet"
 <corbet@lwn.net>
X-Mailer: aerc 0.22.1-11-g2477b438ad1f-dirty
References: <87jykt5gxw.fsf@trenco.lwn.net> <20261228235326.GM2550@sol>
 <87cxqk3we8.fsf@trenco.lwn.net>
 <CANiq72nRJYEp0O746ckEYL-9qMMVwwDNU3zhx-TOLphJ3UvbEw@mail.gmail.com>
In-Reply-To: <CANiq72nRJYEp0O746ckEYL-9qMMVwwDNU3zhx-TOLphJ3UvbEw@mail.gmail.com>

On Tue Dec 29, 2026 at 4:42 PM EST, Miguel Ojeda wrote:
> On Tue, Dec 29, 2026 at 5:05=E2=80=AFPM Jonathan Corbet <corbet@lwn.net> =
wrote:
>>
>> A good translation project, among other things, tries to maintain a
>> consistent set of technical terms; machine translations can be much more
>> variable in this regard.
>
> I think one could have automated translations (at least LLMs can
> follow a given style, to some degree), while keeping maintainers in
> the loop and new people still welcome. For instance, it would still be
> good to review the most important documents to be accurate, to
> organize the set of technical terms you mention, to pick the right
> voice, to sample the automatically translated documents from time to
> time to find ways to keep improving them, etc.
>
> If wanted, one could still know which ones were fully automated / not
> reviewed by tagging them in the generated output. And, like today, one
> could still refer to the English original when needed, so it seems
> like a net win (at least from that angle).
>
> In fact, by doing that kind of work, i.e. having an LLM go through
> docs, it is likely more issues would be found in the English
> originals, and thus it may be a good way to get improvements to the
> source too. So we could get a feedback loop. Plus more languages and
> thus possibly more people involved in general.

I suspect a model performing the translation should be guardrailed to
focus on accurate translation rather than judging the factual
correctness of the source. That said, having LLM agents keep the docs
factually correct is a good idea, though those would probably be the
same ones that help with implementing or reviewing the code.

From my personal experience, automated translation is very high quality
nowadays. Keeping the source documents in English (since the critical
mass of developers understands it), auto-translating them into various
languages with in-tree guardrails for language-specific quirks and Linux
terminology, and auto-publishing them on docs.kernel.org would be the
preferable way to ensure translations do not get out of sync, while
still giving language maintainers room to manage translation quality.

--=20
Pasha
