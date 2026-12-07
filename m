Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7C22606A681
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 19:04:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gIgClI8K;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ch2fvoSf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Kp8u2EHi7uFp4N+7Kwt528Jh8YOytfgV0Iqp6lS0e/g=; b=gIgClI8KmRqHjcEJUq7RP0noBu
	n87jacdHP+vN7MewnoO4B/Gac1G/rhGNd80BbG/eXkMbPIL5LkXOK+sv2drLIHqoXg+XRFIjPw3KG
	/MUe2sG7R5M4tI1RXnqlL5Spb0s+ugOCiLVQEmfAV7cmeV5IEAbNzX1xewCNmBT1Mc4O7DCqYPWZ8
	sGcEytNo3UYkEoGsnwnpy6wUTC320u1Mwg4YUGT3F+14Y2m4IdBCyRUOMZk/gV67FDXkW18z9GBs8
	mIUrK067xH8Buq3aNrzNwE7gf5J6MAhSpndfnyZamptng2f2pSisHsQW7vGV5venrMR3IXt+5w3g5
	f8OM5OLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadyI-00000006yzX-22Cp;
	Mon, 07 Dec 2026 19:01:58 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadyH-00000006yzH-1xwp;
	Mon, 07 Dec 2026 19:01:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 39E6840A37;
	Mon,  7 Dec 2026 19:01:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D6A81F00936;
	Mon,  7 Dec 2026 19:01:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670117;
	bh=Kp8u2EHi7uFp4N+7Kwt528Jh8YOytfgV0Iqp6lS0e/g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ch2fvoSfeHqQ1m6nDtMVE8wmJpxqRw2xq5Hnel0uwZWTN3sczGvbKwbI5xGHBJy6G
	 /YAk9npq/yuUtCZTGjgtq5hNIpmzQt1AwZhdIR9y8sjcH+trUrxO5OIY2yboEV1q16
	 bEAVGbAIWU4skttiAAQdzH2NlxmV8xIWVBdIkKX1s19dyHB3ANGwnsezDu8byIMke2
	 EeDbszMM/RAEjFO2toOI9qkgU6PNeliKKvYOQvykdHkZTDA3OHoirCg02UYulPBAFX
	 pUZ9WBUHiT9RLBEUI43SM2T+LWCS8KFnFhRVLBoqPEZ9n5iDhhXHLtazH4S0GbpXkL
	 0jaMKdJaQD6ZA==
Date: Mon, 7 Dec 2026 13:01:55 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Jonas Karlman <jonas@kwiboo.se>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-rockchip@lists.infradead.org, devicetree@vger.kernel.org,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 1/2] dt-bindings: arm: rockchip: Add ArmSoM Forge1
Message-ID: <179667011465.2468424.11478378790216323991.robh@kernel.org>
References: <20261126192746.1595707-1-jonas@kwiboo.se>
 <20261126192746.1595707-2-jonas@kwiboo.se>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126192746.1595707-2-jonas@kwiboo.se>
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


On Thu, 26 Nov 2026 19:27:44 +0000, Jonas Karlman wrote:
> ArmSoM Forge1 is an industrial-grade product powered by the RK3506J
> triple-core Cortex-A7 application processor. It is specifically designed
> for industrial gateways, HMIs, PLCs, handheld POS devices, and home
> appliance display/control applications.
> 
> Signed-off-by: Jonas Karlman <jonas@kwiboo.se>
> ---
> Changes in v2:
> - Remove unintended use of zero-width space in commit message
> ---
>  Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
>  1 file changed, 5 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


