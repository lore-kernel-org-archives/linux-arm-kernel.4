Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3596C606A687
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 20:11:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EVgtlvOk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9Qeq4xZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=q3FWkKC18WSIPROaBiQhjvw7dsfef/YYHOVSljBAnZI=; b=EVgtlvOkG/1XARSESGHVw+qVja
	+0pHdo6o3mEIoOJEu0Ob9oNGel+R9h9FIr5+4IiW4TW1oC+28Iy3Y2HDMoHmkTYfwFfWsvLlUvl6s
	5zZc8nK9nh3YXSJGaKK8L4/1GazgBw4shelKVUhqtUq86zTBpTtdybvqi50hh4dHwjZsnSRavEyUX
	H4MMlXAI0yQHMMSQCJF7zKmQ6H5cnVpXjKXRrdDYE84QHrq0J4MIh59a0ssyG7cVjoszNqpVd57iv
	wD1Ut9pVqiJeBSlIxsN3FAai+Y6ANsQ8c7+QM1N8eAjOToqnZVAJjkph0n86/NiNyIBTxCAJaqeTR
	K/c9g7TQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf35-00000007AeJ-0EyM;
	Mon, 07 Dec 2026 20:10:59 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf33-00000007Adl-3ssU
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 20:10:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A751D43450;
	Mon,  7 Dec 2026 20:10:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 523D41F0093B;
	Mon,  7 Dec 2026 20:10:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674257;
	bh=q3FWkKC18WSIPROaBiQhjvw7dsfef/YYHOVSljBAnZI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=m9Qeq4xZ6lOgWp/60kOAe5q+1pwmjpVXV+JolOZfeYXrgmmhgxxTXvDupexPPxEET
	 0dQdd5nC5Kpc2LSTw19y68cTtpYAWxAKU38I6w8rW0ezHB4uDV2yHRLVBor1d2xGoo
	 aimAtdTdzbznwntATwwx51q33mawlDWDSU/2WdQZ5kV0mFKFkXkcYtBvPEdYSItt7O
	 ju6mPyhSLW+RdkV+dWmFYPOS/Vs5MpA9Ec23SEqX2HfkYIycDJcqgX/ZtrUlt0XjAz
	 h3q3BfId/AAlQSocA3gswxosFZ4uNzAkdFpcFN51u+j/Hm2GyzLDtjA4RH58j6u7Cs
	 0qgOaLTYPHiMg==
Date: Mon, 7 Dec 2026 14:10:55 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Samuel Holland <samuel@sholland.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>, Chen-Yu Tsai <wens@kernel.org>,
	devicetree@vger.kernel.org,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, netdev@vger.kernel.org,
	linux-sunxi@lists.linux.dev, Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>, Eric Dumazet <edumazet@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Maxime Ripard <mripard@kernel.org>
Subject: Re: [PATCH net-next] dt-bindings: net: sun8i-emac: Require the
 mdio-mux node on H3 and V3s
Message-ID: <179667425542.3003996.1530337714048656295.robh@kernel.org>
References: <20261128-sun8i-emac-mux-required-v1-1-187490b1aa45@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128-sun8i-emac-mux-required-v1-1-187490b1aa45@gmail.com>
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


On Sat, 28 Nov 2026 19:00:43 +0000, Arun Iyengar wrote:
> Commit 0569929d9799 ("dt-bindings: net: sun8i-emac: Convert the binding
> to a schemas") dropped the mdio-mux requirement for H3 and V3s, but the
> driver fails the probe without the node. Restore it.
> 
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
> ---
> Found by Sashiko [1]. dt_binding_check is clean, dtbs_check of the in-tree
> H3/H5/V3/V3s/S3 DTBs is unchanged, and an orangepi-pc DTB without the
> node now fails. Developed with Claude (Anthropic); I reviewed it.
> 
> [1] https://lore.kernel.org/r/179551897695.3135.144965187993855310@kernel.org
> ---
>  Documentation/devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml | 3 +++
>  1 file changed, 3 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


