Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798502008;
	b=islhVSkfmW0wG82Clzgf7cUP6fLVfrmJvup/mEWg7r8aSXisUT9M2ZoIo2qBUxuVOyko
	 4EOp6RZnqmsusO9f+TnIg56JPB5V26zt9vYHTJmVRrz4DZkI9t+n80iogVxqCOnT4Gn6J
	 q9VcSJs2eoEssUR5GUaEsywaBIEC2AsLGcPsth2mjafA67DQ1ixLcMAjPXo8XD5x5m2HJ
	 PjT3eZosdtadpQDgpyfuKm7DbH+o4dnmg0jgg5EEfQaTrwtE5gRlBSfpOtqtYjTVyrzmi
	 iRY5h2JaZIK0yob8nJJ6SKp4JQl4sdT/ts950njetTOz7v/FlBk0H6NSiQtywetbNOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798502008;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zkyWKVgSx/AL7StPY009QHqVkBfDDk6lqF2NZzu/uX4=;
	b=bEWSNAZzyBuO1OBZEUOe0CJGKLHQDqzGhXyTuU7MzQeLRbbsQkbeYPbkBTzxFilRFHLf
	 1aO2pDp8SR7OZf26wAD+s8Bt0RSWA5IvklRwWYurKH/1U6dzWTa8r9WrGTgfKH1FZS/wI
	 dwL2sn6iZ9yD/Hw+vTjM+QM4jIdGzOiKSbSuW5zYXyVGhBXtsmogoGCXZnoo3uiDRSOAs
	 GyynUar9OP7MM8ruxb9n+HNEzq9DtEl0Yg0b6UtTSetfC9YnI04/93w6gjyaf9XuFD5W9
	 TXR5r/zO9/HC/pmDV8FjSv4rafMRSEuNtONhkiWimcYIQUY7XCvtw47I5ljmGZc/fAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BngmLHRg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A7D606A31F;
	Mon, 28 Dec 2026 23:53:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BngmLHRg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3D041F000D9;
	Mon, 28 Dec 2026 23:53:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798502007;
	bh=zkyWKVgSx/AL7StPY009QHqVkBfDDk6lqF2NZzu/uX4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BngmLHRgtrm+LhG3xTBXbfCaQRXWh9hAACqcVCFVe3RZ+9CKAbRjuTWnLx5OCJ5MS
	 rkVI0tkrrjpPig60j0liOP+TwPNfnabKLH2Bjb98pq8b0u6BI4Z9T0WgC17X/Tcjl3
	 A1RD4Af/bXiAFfkMxZrkXSeYGgijJuRzSdgbpytqTvDmEyzJ6gJvzMvwqt5qA8N7OH
	 HTtzXJWqJGAc7xIgA4lraS4tUPXDID28HrPxZOdFyaFfl7IIDjBggFhJLJucFsTrMc
	 Wf5OqfCBEkNtpa48fs/BQYwuY2XLkuKDKNcBmw6DJqboCvVayxc/tawxZUjq7WpKeR
	 kmBqtlrttFrjA==
Date: Mon, 28 Dec 2026 15:53:26 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Jonathan Corbet <corbet@lwn.net>
Cc: ksummit@lists.linux.dev, linux-doc@vger.kernel.org
Subject: Re: Acceptance criteria for documentation translations
Message-ID: <20261228235326.GM2550@sol>
References: <87jykt5gxw.fsf@trenco.lwn.net>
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
In-Reply-To: <87jykt5gxw.fsf@trenco.lwn.net>

On Mon, Dec 28, 2026 at 12:43:55PM -0700, Jonathan Corbet wrote:
> The kernel documentation includes translations into Italian, Japanese,
> Korean, Portuguese, Spanish, and two variants of Chinese; that list has
> been relatively static for some time.
> 
> In the last few weeks, there have been proposals to add translations to
> Arabic, Hindi, Turkish, and Vietnamese.
> 
> I have been supportive of translation efforts in general.  They help to
> bring developers into our community, both through the translation
> efforts themselves and by making the documentation more accessible to
> the vast majority of earthlings for whom English is not a native
> language.
> 
> Whether these new translations should be accepted, though, is not
> entirely obvious to me.  A translation effort that brings together a
> community that works to create high-quality documents using consistent
> terminology in the target language brings value to the kernel.  Somebody
> who just uses an LLM to crank out a bunch of text in a different
> language brings little that cannot be had by anybody with a web browser
> now.  That kind of translation just seems like a way to fill
> Documentation/ with low-quality text that quickly goes obsolete.
> 
> Of course, telling the difference for a fledgling translation project is
> anything but easy.
> 
> So I'm looking for thoughts on how new documentation translation efforts
> should be judged so that these new projects can be treated consistently
> and fairly.  Which hoops - if any - should a translation effort have to
> jump through before being added to the mainline?

I think translations only belong in-tree if:

- They are maintained by real people at a higher quality than machine
  translations.

- They are kept up-to-date for every kernel release (since documentation
  changes fast, and out-of-date docs are actively harmful).

- There is a clear and effective policy that regular kernel patches only
  update the authoritative English copy, leaving
  Documentation/translations/ strictly to the translation maintainers.

  (Maybe that's already the policy.  However, in practice lots of
  patches update both the original and translations.  Clearly, people
  are spending time on it anyway.)

It's a very high bar, especially considering how good machine
translations have gotten.  I'm not sure the existing translations meet
it, let alone new ones being submitted with LLM assistance.

- Eric
