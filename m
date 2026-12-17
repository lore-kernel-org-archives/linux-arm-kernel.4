Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0984A606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:43:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FDFD7BFW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NXc7MVHN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5JrAUCEE0QtqHvb2PxlsuKLnRmlLWGWRf12BYaXcgeA=; b=FDFD7BFWGRIfNQuV19tlj+PP9X
	XF4TtpPNXjRR5lFJpSTuSR7Aztk0hgDQvusvx1OS0QcocSlVyrJUNJWFYulCNfOoUO2npSNzZMUjh
	dJ6PNSEZFR9cUi+1F2rhAIyCdJp4BSuwtqcX8fmV3qZ6XB9FwR45vG0PAeDEXv6jNF3A+1BcOwxc2
	Z1UrCH4vDqcyinuMtvl6xhr9II/zRoElAk7JqMi/Y8nA3E3zB27BbcyCd+kOEuEKUKzxXY5qyEYrx
	Zrm5uCMTDdGOsQe1TRDK/j+ystzADbBbkMgkjC/PaX7MgCvcYeF7GkTB/FxA+p15FCC5qxfAZMGZW
	RlmAFwjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGRg-0000000098Q-49kk;
	Thu, 17 Dec 2026 18:43:16 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGRg-0000000098I-1Cly
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 18:43:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 66D0860CF5;
	Thu, 17 Dec 2026 18:43:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCDBC1F000DC;
	Thu, 17 Dec 2026 18:43:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532995;
	bh=5JrAUCEE0QtqHvb2PxlsuKLnRmlLWGWRf12BYaXcgeA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NXc7MVHNejagyo7B5PaGmeCZHbkNZrfO/bEjvOvfNs8Y2LBHu6yvsud832zVJptzD
	 qTSTP1BbHN9u+jNVgg0iMali28jm2IkL8A+++Of1Wf80NQsA5Ci/TYDeaLQQXQZ/jh
	 psCSFriR+nzJbfvFS5jmiiHf/eMQmx7ii3zyOqDftiaUIu9PYw4LcvCGBZH6tdosVo
	 4N3YZYCNNhwo8lim8NFyqfCxmOkdIFe2Xg8uHRraRp8uz5bnw/sv1OfCv7w1xvj1+C
	 FumGTmq4+X8mNwfii8VfQtXVu69uXoqXvX4M8Btc5sd+Mo7diTgtcOPonisnqOqk+l
	 TLDoLRhXY9LpA==
Date: Thu, 17 Dec 2026 12:43:12 -0600
From: Rob Herring <robh@kernel.org>
To: James Clark <jjc@jclark.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>, netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>
Subject: Re: [PATCH net-next v3 1/2] dt-bindings: net: altr,socfpga-stmmac:
 add altr,f2h-ptp-aux-trig
Message-ID: <20261217184312.GA670774-robh@kernel.org>
References: <cover.1797033254.git.jjc@jclark.com>
 <4c662383153b4c2a9045a70d50da90ea60f55743.1797033254.git.jjc@jclark.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4c662383153b4c2a9045a70d50da90ea60f55743.1797033254.git.jjc@jclark.com>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 07:29:03AM +0700, James Clark wrote:
> On Agilex 5, the trigger input that an EMAC uses for external
> timestamps, auxiliary snapshot trigger input 1, comes either from an
> HPS pin or from the FPGA fabric. The ppstrig_sel bit of the EMAC's tsn
> register in the System Manager selects which. Which one is right
> depends on the board's FPGA design. On the Terasic DE25-Nano, the
> trigger can only come from the FPGA.
> 
> Add a boolean property for an EMAC whose trigger input 1 is driven by
> the FPGA design. As the FPGA design is often loaded at run time, the
> property will usually be set by the overlay that goes with the design,
> which has to be applied before the EMAC is probed.

This is somewhat outside the scope of this binding and a problem for the 
OS, but how do you expect that to be handled? Linux has zero support for 
dealing with this and is one major reason why we've never added a 
general userspace interface for applying overlays. The only solution I 
know of is manually control the order of loading modules which isn't 
great.


Acked-by: Rob Herring (Arm) <robh@kernel.org>

> 
> Signed-off-by: James Clark <jjc@jclark.com>
> ---
>  .../devicetree/bindings/net/altr,socfpga-stmmac.yaml   | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml b/Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml
> index a6ffd7b98c1d..83128d962604 100644
> --- a/Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml
> +++ b/Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml
> @@ -133,6 +133,14 @@ properties:
>        Should be the phandle to the emac splitter soft IP node if DWMAC
>        controller is connected an emac splitter.
>  
> +  altr,f2h-ptp-aux-trig:
> +    type: boolean
> +    description:
> +      If present, indicates that the FPGA design drives auxiliary snapshot
> +      trigger input 1 of the EMAC (ptp_aux_ts_trig_i[1], used for external
> +      timestamps). Otherwise, the input is taken from the HPS I/O pin
> +      multiplexer.
> +
>    altr,f2h_ptp_ref_clk:
>      $ref: /schemas/types.yaml#/definitions/phandle
>      description:
> @@ -201,6 +209,8 @@ allOf:
>          interrupt-names:
>            maxItems: 1
>  
> +        altr,f2h-ptp-aux-trig: false
> +
>          dma-coherent: false
>  
>  unevaluatedProperties: false
> -- 
> 2.56.1
> 

