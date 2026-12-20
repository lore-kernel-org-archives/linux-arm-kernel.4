Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61352606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 07:50:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iyggrQmw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TifeJxeC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jl5R8+dywJy5AKppMzmISlQ7qqGU7AJfv403paTq4j4=; b=iyggrQmwNbpXCFAh20Ata0swl4
	PQXjMN9EDi1Wm/hMkpAGZgUZwhCCafzb6RwuI83nGWG4Tc8Sxkxg3eR8xg4Cu8PWBImTFkCe9VwZf
	6+FVBuYra7ghbhCxgvI758idT1Te5cbnZ67cKq3V5xxLjDpYHjT5DEF16bXnsA4yzvALtKEu+fC35
	azcCVxDlZQAl0FfKzPAK1hyl5PzAgmqI1iNAo9zAOjoMDyPnCUnTaq7tBNpCWa3KTgB3JtKET0Rvq
	D0kgr5fHbdH324Md9gWsqrbzc5tfdVYqs3qrOAjDo9ih8HC1MMSRbG9wvvFae9T55a46xdtCrfoud
	EuN3qQqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfBgq-00000005p9B-1kvm;
	Sun, 20 Dec 2026 07:50:44 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfBge-00000005p5x-1WGi;
	Sun, 20 Dec 2026 07:50:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 806C5601C7;
	Sun, 20 Dec 2026 07:50:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E4BE1F000DA;
	Sun, 20 Dec 2026 07:50:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797753031;
	bh=jl5R8+dywJy5AKppMzmISlQ7qqGU7AJfv403paTq4j4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TifeJxeCRCyR40LOMmwDUpG41FCoz4IQvb4spyK6LaszLhQ1fjND+AxEAuTDkCtVg
	 rtYDm5MPteGMTCSViUCjmBxMO+t//7Yy2kXUPOIEZZrAsxFqFGUnfVmnxEj5IoVpsB
	 kdxx3U8q9m75lGJbInKE12uXqDzY3dPb8LRrKxtu8LrhotMobqU+9EvUVCqprQnFRg
	 h3ogClnqTlw9MHmGWwc8Fqob+Su6ZgsKTGV6U6jmlQEzp3vcZd3M+a64TaAkqgu59Y
	 yVEY92mrFwlpUSelFmOyWNW8DJx73IB7nhF0EO5kp77JldXAn3AlKa5Y01CQU5tC+n
	 ZggIAT2eLH9gA==
Subject: Re: [PATCH net-next v8 5/7] net: dsa: mt7530: mmio: Impl
 AIROHA_GE_SOC_PHY for Airoha SoC
From: netdev-bot+sashiko@kernel.org
To: ansuelsmth@gmail.com
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, hkallweit1@gmail.com,
 linux@armlinux.org.uk, daniel@makrotopia.org, dqfext@gmail.com,
 SkyLake.Huang@mediatek.com, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, joey@tinyisr.com, naseefkm@gmail.com,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Date: Sun, 20 Dec 2026 07:50:29 +0000
Message-ID: <179775302969.3147.7121287826662374537@kernel.org>
In-Reply-To: <20261216065812.1788737-6-ansuelsmth@gmail.com>
References: <20261216065812.1788737-6-ansuelsmth@gmail.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The series is not bisectable: one intermediate commit drops the
  Airoha PHY driver from Airoha configs.

--

net: dsa: mt7530: mmio: Impl AIROHA_GE_SOC_PHY for Airoha SoC

This commit adds "imply AIROHA_GE_SOC_PHY" to NET_DSA_MT7530_MMIO. The
GE SoC PHY code is now split into separate Mediatek and Airoha configs,
and the right one is picked from the PHY driver's depends rule.

> diff --git a/drivers/net/dsa/Kconfig b/drivers/net/dsa/Kconfig
> index 5af8bc1a4dce3..0bfc521b7dd8b 100644
> --- a/drivers/net/dsa/Kconfig
> +++ b/drivers/net/dsa/Kconfig
> @@ -56,6 +56,7 @@ config NET_DSA_MT7530_MMIO
>  	depends on NET_DSA_MT7530
>  	depends on HAS_IOMEM
>  	imply MEDIATEK_GE_SOC_PHY
> +	imply AIROHA_GE_SOC_PHY

[Severity: Low]
Should this imply be folded into the earlier commit "net: phy: mediatek:
split Airoha code to dedicated source"? Without it, that commit is a
bisection regression for Airoha and EcoNet configs.

That earlier commit adds a new symbol in drivers/net/phy/mediatek/Kconfig:

config AIROHA_GE_SOC_PHY
	tristate "Airoha SoC Gigabit Ethernet PHYs"
	depends on ARM64 || ECONET || COMPILE_TEST
	depends on ARCH_AIROHA || ECONET || COMPILE_TEST

It has no default, and at that commit nothing selects or implies it. The
same commit also restricts MEDIATEK_GE_SOC_PHY to
"(ARCH_MEDIATEK && NVMEM_MTK_EFUSE) || COMPILE_TEST".

Before the split, "imply MEDIATEK_GE_SOC_PHY" here turned on the Airoha
PHY support automatically. NET_DSA_MT7530_MMIO is the driver that binds
"airoha,en7581-switch", "airoha,an7583-switch" and
"econet,en7528-switch".

At the split commit, defconfig or olddefconfig on an ARCH_AIROHA or
ECONET config leaves AIROHA_GE_SOC_PHY=n, so airoha-ge-soc.o is not
built. The internal PHYs of the EN7581/AN7583/EN7528 switch then fall
back to the Generic PHY driver.

This commit fixes that, and the final state of the series is correct.
Only builds of that one intermediate commit are affected.

>  	help
>  	  This enables support for the built-in Ethernet switch found
>  	  in the MediaTek MT7988 SoC.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216065812.1788737-1-ansuelsmth%40gmail.com

