Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155456;
	b=yWOYCUSWnUj9UtBXBG3tpznVdfGxB5sVd+Nb0Xs8WI8kOkUoR52ys1LfrylGXVTF4hP8
	 Zw4AquQM43c7mHwZyrud5XXmjZrRd579KZB96ny/4CttRindVIjS7BauTJf52d65zrkFv
	 4C2f/dA7wP7QJk/sE17UIjvglqsOYjqN8t7OU7LaJh0plv3+W1iidTZD3PCzOLQ4vv9/0
	 tSRFlwMQK+fgyEvD56MJw81XXGplqNW+vhtacV3v4dMueTH4JmqOoQcWiGAj2zi068UHm
	 eanuopShvZMeqplkhsg7FwSTyBd2ahXKG95ZoFuXXPG2uPullBcswocs4/sF0wYOraQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155456;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KAnI7Nf+JxA+r73WHZkJxD893ZzWyKjpBfFOh3Osan0=;
	b=sbHKZnSBpcDLTHwknyja1dN+gGRzd2y1UbtvMPXk8YwjprQl42mD21QqyCzaej9zAK87
	 VJEvP7o6nzlSLuKxcWxTrBks8vdFm9NmnRfkK86SGVhvKaCv+cRcfdunm5AfxxIomZp6Y
	 bgG+4OJ02DYwEImWtMv2NgVwTLEbRDRmhw6p+vBq6V6yovhhq0OfRxgSmDAsGt6gJPGlC
	 NQ0s8lfFByf+MBweCFCXrFiOHHMDulOTmwyoHjep8EANhm67h5mU4dvSkVgNV/FsIKQ3I
	 zlYTAZtvbNs8Iv3WEEKLvzsIA9KhxRZENqJENgOJvagIJ/ErFnVYyqTXBmQ86lvoOuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAgVBbBc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4493606A31A;
	Tue,  1 Dec 2026 20:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAgVBbBc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C4A41F00897;
	Tue,  1 Dec 2026 20:04:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796155455;
	bh=KAnI7Nf+JxA+r73WHZkJxD893ZzWyKjpBfFOh3Osan0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dAgVBbBcbbC0KA2nQFq1KyvTriiQ7lD9vJ4T1Rp4rMdRp4tOPIjsK3/7AmVBhSUJp
	 Xmv+3lSvRp77jZvFUDst/wgu+/XRXRfyJB5Cfzbva2tMVurPFKjqMfzS0SBPlz1y0z
	 YlGbIAMJX20s3XnTolz88APzgg3DnIos8C1FjGHC4w/iD85NAn2LVu//xt5ZU5LqhX
	 livGEXnXdK2XEdFRvNsRiK0ye9S7FkPWBD/73nYpomiXYKAvusq3dBE9Bs5Imyn6LI
	 /T1dRkWKDxWp5cVpCeW7ECw4XcZD5c6gDx12C9kgl0kto0VIn64CT0FwjPV/nHSLSn
	 kTjrncOl9dCPA==
Date: Tue, 1 Dec 2026 14:04:12 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Ioana Ciornei <ioana.ciornei@nxp.com>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>, linux-doc@vger.kernel.org,
	Shuah Khan <skhan@linuxfoundation.org>, devicetree@vger.kernel.org,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Vinod Koul <vkoul@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
	Alex Shi <alexs@kernel.org>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-phy@lists.infradead.org,
	Manivannan Sadhasivam <mani@kernel.org>
Subject: Re: [PATCH] dt-bindings: phy: Delete old 'phy-bindings.txt' bindings
 file
Message-ID: <179615545211.3044529.852801467793834835.robh@kernel.org>
References: <20261119092429.2414671-1-ioana.ciornei@nxp.com>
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
In-Reply-To: <20261119092429.2414671-1-ioana.ciornei@nxp.com>


On Thu, 19 Nov 2026 11:24:29 +0200, Ioana Ciornei wrote:
> The generic PHY provider and consumer properties ('#phy-cells',
> 'phy-supply', 'phys' and 'phy-names') are already described by the
> phy-provider.yaml and phy-consumer.yaml schemas in the dt-schema
> repository, which are applied to all nodes. The old free-form
> Documentation/devicetree/bindings/phy/phy-bindings.txt file therefore
> only duplicates them.
> 
> Delete the file and remove or update the dangling references to it in
> the remaining binding documents and in the PHY driver-api documentation.
> 
> Signed-off-by: Ioana Ciornei <ioana.ciornei@nxp.com>
> ---
>  .../phy/nvidia,tegra124-xusb-padctl.yaml      |  2 +-
>  .../phy/nvidia,tegra186-xusb-padctl.yaml      |  2 +-
>  .../phy/nvidia,tegra194-xusb-padctl.yaml      |  2 +-
>  .../phy/nvidia,tegra210-xusb-padctl.yaml      |  2 +-
>  .../devicetree/bindings/phy/phy-bindings.txt  | 72 -------------------
>  .../devicetree/bindings/phy/phy-miphy28lp.txt |  2 +-
>  .../bindings/phy/renesas,usb3-phy.yaml        |  1 -
>  .../bindings/phy/rockchip,inno-usb2phy.yaml   |  2 -
>  .../pinctrl/nvidia,tegra124-xusb-padctl.txt   |  3 +-
>  .../bindings/usb/nvidia,tegra-xudc.yaml       |  1 -
>  .../bindings/usb/ti,keystone-dwc3.yaml        |  1 -
>  Documentation/driver-api/phy/phy.rst          |  4 +-
>  .../translations/zh_CN/driver-api/phy/phy.rst |  4 +-
>  13 files changed, 12 insertions(+), 86 deletions(-)
>  delete mode 100644 Documentation/devicetree/bindings/phy/phy-bindings.txt
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

