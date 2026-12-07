Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C36606A695
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 20:38:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zUIy5n70;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HifqFCqj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=j7qeTw34CYXx3HWNvBWb2VnHQN9HGSAckM4iNabo5B0=; b=zUIy5n70XIFXbMrQpHSvwqoqqP
	/kbK5xOMA4OW7jnDVNPJ5Vt+3jKNNU8zduEziI3O05FYqzZ7V52Nf8zS+pb/saZAGg+okRhRuU1mx
	qL+IcFv68MKxVuQTXil0x9HA/pzUakfarFNfgb9KhwJp2t5vnXjsrcnCNZr9RiS9zw9U1JAT9dkWq
	f/fzPX+quaJUuMYql1GmBPhn18gu2fzMKwyGqd2gUUsasQF/TAyRkIMd1jfxB1SV4geKY1wsyfo3H
	3nSBPSCq8cRib9hgixrwmMHeIw7bY+78XhxmU618dwd71baO5Ldsnl+HV9amO942VA2VhJAoblMh4
	FVFRr/6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafTU-00000007FgN-2xGS;
	Mon, 07 Dec 2026 20:38:16 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafTS-00000007Fg3-0MjQ;
	Mon, 07 Dec 2026 20:38:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2FC8A61944;
	Mon,  7 Dec 2026 20:38:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 921011F00A14;
	Mon,  7 Dec 2026 20:38:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796675892;
	bh=j7qeTw34CYXx3HWNvBWb2VnHQN9HGSAckM4iNabo5B0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HifqFCqj1g9J2/2TydK9KynRKekygS346Ba0PXGs0lHZ77BnzyzS1ZbRviY2AAv0B
	 XPrHMQiG+FPOt+996rnP8uvsxtVGlzVkY0OkBWrj+F32nMxwjw59cw33srmEZXbuJV
	 0PvO12dsZryc40c5fCp2FjE/krFcefE+19GbBTvYPRJBNZOL0VpgjqxtELXY9LiZ/1
	 0rHIo+xX7pKfP8PSEmQeDCAOtqYgSLo5Z/n3rfOvRYsncB45KxwxFvibuIchxYYuAw
	 nW+/5U55PtdNXQkcKDf7/txVfUanzzqkW0PwVpeXtNRqh6FMVyVuJfZqUI4cC9yLlK
	 vJYLBZwMRVOsQ==
Date: Mon, 7 Dec 2026 14:38:10 -0600
From: Rob Herring <robh@kernel.org>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/9] dt-bindings: phy: allwinner,sun50i-a64-usb-phy:
 Add Allwinner A733
Message-ID: <20261207203810.GA3287559-robh@kernel.org>
References: <20261130011623.3475209-1-alastair@d-silva.org>
 <20261130011623.3475209-2-alastair@d-silva.org>
 <20261130112408.47846-1-vinicius.eduardo.pedrosa@gmail.com>
 <9b3dc660c6848fff732409000070a22643a5a593.camel@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9b3dc660c6848fff732409000070a22643a5a593.camel@d-silva.org>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 10:07:49AM +1100, Alastair D'Silva wrote:
> 
> On Mon, 2026-11-30 at 08:24 -0300, Vinicius Pedrosa wrote:
> > Hi Alastair,
> > 
> > On Mon, 30 Nov 2026 12:16:15 +1100, Alastair D'Silva <alastair@d-silva.org> wrote:
> > > The A733 USB PHY requires the OTG/PHY register bus clock (bus) in addition
> > > to the two PHY reference clocks.
> > 
> > My A733 PHY binding v2 [1] already adds this compatible with the D1
> > fallback, and Krzysztof acked it. Your patch adds the same compatible
> > without the fallback and requires a third clock.
> > 
> > On my Cubie A7Z, USB1 enumerated at high speed with no bus clock
> > specified in the PHY node. I haven't checked whether CLK_BUS_OTG was
> > left enabled by firmware, so this doesn't establish that the clock
> > is unnecessary.
> > 
> > Is there a manual reference or a test showing that the PHY needs
> > this clock explicitly? Could we keep the D1 fallback when combining
> > the binding changes, if it's still appropriate?
> > 
> > [1] https://lore.kernel.org/r/20261116105544.669029-2-vinicius.eduardo.pedrosa@gmail.com
> > 
> > Thanks,
> > Vinicius
> 
> Hi Vinicius,
> 
> Thanks for pointing out your v2 series. I tested `CLK_BUS_OTG` gating on
> an OrangePi 4 Pro via `/dev/mem` (`0x02003304 BIT(8)`):
> 
> - With `CLK_BUS_OTG = 0`: `phy_ctrl` (`0x04100400`) and `phy_ctl`
>   (`0x04100410`) read `0x0` and writes are dropped. `pmu1` (`0x04200800`)
>   is unaffected.
> - With `CLK_BUS_OTG = 1` (even with `RST_BUS_OTG = 0`): `phy_ctrl` reads
>   `0x40000000`, `phy_ctl` reads `0x00034818`, and writes succeed.
> 
> I also booted your v2 series on the OrangePi 4 Pro without
> `clk_ignore_unused`: `bus-otg` stayed gated off (`enable_cnt = 0`) and
> the onboard USB 2.0 hub on USB1 enumerated at 480 Mbps.
> 
> I will rebase v3 on your v2 binding and keep the `sun20i-d1-usb-phy`
> fallback. Since none of the four A733 boards enable USB0, we can leave
> `CLK_BUS_OTG` for when PHY0/USB0 is used.

No, Vinicius' series should be fixed. We don't want incomplete bindings 
nor patches that don't apply because of dependencies.

Or maybe this is another case of needing a bus/interconnect driver to 
manage bus clocks?

Rob

