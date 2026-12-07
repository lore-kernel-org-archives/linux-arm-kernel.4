Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C5FF606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 20:12:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1CwVWQ8P;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TyAQLV/w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wIi5Bx+XlVNTeWLI7TXylrCHKACC9AzgROjaX/g8pYk=; b=1CwVWQ8Ph52sYdKtUrU8t5cO9x
	gG4XxgginPgW+hJRUh3veJbEeX+rdzjR7fZjzoIXuCDh5UhdLy0NiSvPkuPXTrLaDMzELvzZh7DTC
	LTBjo/sjyM7tM0ADdYobl4d0zCemeNmgmF+1ufUsFUNnr/RDEAhR4b+aL/ISuMQgKW4B0xiOvOQmc
	TssvUm88oyqKuxkmJsRB3+DdQ4xA6GYyGf4K1Y9uIiOgt9RpcafnTr4XkFktPMJNRFCd0Rqv9cFc5
	MUy6YUfwF2Tew8XdHUujYzjQ8fhg91aOh5VOdj23P38Z6Npp+jy9RJGeIyYahrnFRnYeXFURSfYUr
	bsXO4MfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf4V-00000007BAJ-2vRO;
	Mon, 07 Dec 2026 20:12:27 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf4P-00000007B7S-3pbc
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 20:12:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4531A62040;
	Mon,  7 Dec 2026 20:12:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B16F11F00936;
	Mon,  7 Dec 2026 20:12:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674341;
	bh=wIi5Bx+XlVNTeWLI7TXylrCHKACC9AzgROjaX/g8pYk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TyAQLV/wxRZnTaFnJXxkdyZUHhmy1JWGGH/RaazBp3Sp0UXGF3fOakxSM6LziAHkH
	 GOidW3coZaeXXk98IjvfG9wDgDOELV1bpQI9UV73QePFT55G6YYr6xHtBLTOjaIQnW
	 DarDBuPVEPLXp9kWXXsFP7+HsqcoUAtB+5i6127808xmqnFqlO6DFl+8F4m42tzHtx
	 aZXfU1g3p59LI/JmcSD+Et4mlP7FCffbRsuuR8yX/Q6xh1xY+tEBbZrMoYC2n1Bnij
	 JZDpEHwcU+e9SEBvRKx7ZfR7cWPd8la5pfyzaBAuC8eRTwQDDPYLKAdEuUqftZEWpm
	 2y15+pt5AsWWA==
Date: Mon, 7 Dec 2026 14:12:18 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Rajan Yadav <rajanyadav0307@gmail.com>
Cc: Andre Przywara <andre.przywara@arm.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org,
	Paul Kocialkowski <paulk@sys-base.io>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	Samuel Holland <samuel@sholland.org>, linux-kernel@vger.kernel.org,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Chen-Yu Tsai <wens@kernel.org>
Subject: Re: [PATCH v2 2/4] dt-bindings: arm: sunxi: Add KickPi K5C
Message-ID: <179667433804.3016786.6977060993961930314.robh@kernel.org>
References: <20261128-k5c-dt-v1-v2-0-eac2647049cd@gmail.com>
 <20261128-k5c-dt-v1-v2-2-eac2647049cd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128-k5c-dt-v1-v2-2-eac2647049cd@gmail.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 28 Nov 2026 17:32:56 -0600, Rajan Yadav wrote:
> KickPi K5C is a Single Board Computer with Allwinner A133 SoC.
> Add its compatible.
> 
> Signed-off-by: Rajan Yadav <rajanyadav0307@gmail.com>
> ---
> Changes in v2:
> - rebased on next-20261127
> - moved AI note from commit message below "---" line
> 
> Anthropic's Claude Code (Opus 5.5) added the 5 YAML lines in v1.
> For v2 it rebased the patch onto next-20261127 and ran checkpatch,
> dt_binding_check and dtbs_check.
> I reviewed the code line by line, ensuring correctness and purpose
> of change.
> ---
>  Documentation/devicetree/bindings/arm/sunxi.yaml | 5 +++++
>  1 file changed, 5 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


