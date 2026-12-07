Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3980606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 15:38:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3CtNUXam;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AKfCenj7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6JoJIBEDj7aFpDi4cgOtLD5gm2nkdJaVXsG0oGd7/t4=; b=3CtNUXam3NNi9CNMbTiSGo+Wor
	oAx+XCcd05HLlY97uXCS8hG4eLCXTjzp4zzxkUJwZo9GLo7WOtr65fQz/GL/v+Jpwlu0VLTrkaYba
	ezGfn/oJRyfG5seWrrH9P2D+IqImQof0GQpZ+VwEcLioGDfBsZp5vWQt3w0q/s8Pph/TCwI3306Kf
	RqEzkYwjjZaaHQwtaJ9yRtZNqV3SSMyi0DVXp3z6Cknixnv8gfo8mh2mZMfFCZ7C0GjopMshxL6m5
	efAscZUOvBXVNajIcyyL75Xi6mjGMb2564q/cYYcyYYHfzwcWXV55SjbtEDLgXava+upTBjjnLg30
	IBnzj0bg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaanW-00000006FaQ-0EgB;
	Mon, 07 Dec 2026 15:38:38 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaanU-00000006FZT-1mGx;
	Mon, 07 Dec 2026 15:38:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 134BA41A17;
	Mon,  7 Dec 2026 15:38:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9D1A1F0093B;
	Mon,  7 Dec 2026 15:38:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796657916;
	bh=6JoJIBEDj7aFpDi4cgOtLD5gm2nkdJaVXsG0oGd7/t4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AKfCenj7cuHu3wQsEQESRUJ2as2b8HltL2C+f+ojcK4ouX9eUrPsmaWedRy1z9yAk
	 v/A8ieu81gDu8Ua+fJfeb0B6nIjWixJ9YuPISomvfoEhoh1HEeeBdRqrmUi86Lu5St
	 bqHqX82hYNdQCJYyoozzx6aGOYUo7S5bNQxATRpzDSdOVJe4UTYrscjplrP84bzNK6
	 /Kmbm0x6Wybbzu8FL2YWRImY3RknPoB4N8PBvf7zwtxAww6rVpniqHOtUt3l6+WXjG
	 PAGBYhs71soW/GFOpU9XJEbOTgQ5nopysFYrqG9OJ9+MkjS/5QB9BENv009y8Nd4Mm
	 mBwLfkNTQmm0A==
Date: Mon, 7 Dec 2026 09:38:34 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Saeed Nourian <saeednourian82@gmail.com>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Heiko Stuebner <heiko@sntech.de>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-rockchip@lists.infradead.org,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH 1/2] dt-bindings: arm: rockchip: Add Firefly AIO-3588Q
Message-ID: <179665791359.496926.17917058263677790157.robh@kernel.org>
References: <20261125114757.654051-1-saeednourian82@gmail.com>
 <20261125114757.654051-2-saeednourian82@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125114757.654051-2-saeednourian82@gmail.com>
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


On Wed, 25 Nov 2026 15:17:56 +0330, Saeed Nourian wrote:
> The AIO-3588Q is an RK3588 board from Firefly built from an iCore-3588Q
> SoM on a carrier board. Add its compatible next to the other boards
> based on the iCore-3588Q module.
> 
> Signed-off-by: Saeed Nourian <saeednourian82@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/rockchip.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


