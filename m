Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62CB3606A6BE
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 21:38:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eDeYJU8i;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=N8CVhkxe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cg2z+HcuDFJd0HeaobR80wcmsvwOeInwt4tc4rWcSt8=; b=eDeYJU8iH3dD0S
	xnarCoRiNlrJ24/DZ1ZAlQodrN9rWHNvYA8tnx5Z3qaBKXg0n5K0UqvEVmYMfuvnMwQ1MwytVega9
	tP8paBZQYAmQoZU5fFfTsYMmkSSUikTXHFxkiZ/sYfejG9ej39rjp5xnJ+Rr0KNnFFYLvFPTYww34
	+P6iDNDzyCgMWj+IJkjYmdk8MlL59szNCPmjUpHlqzSveCiWBRU2nBeq2t1MVp/KAneyt2P2weqT5
	OGfVyXT/DGZPMJc28Ff/DtGi49nliJ95tgQTuZYfk2uRhwXetJ0LBaKKUJg48OKuQa9dhpvMLjCFU
	75lnTUO4w/JJjnxwesiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2t9-0000000AR89-2D5B;
	Tue, 08 Dec 2026 21:38:19 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2t4-0000000AR4N-2WaQ;
	Tue, 08 Dec 2026 21:38:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=cg2z+HcuDFJd0HeaobR80wcmsvwOeInwt4tc4rWcSt8=; b=N8CVhkxe5q75oCYlu7tK9c0LmN
	3PRuGyRRYsVECpjnpr1d3iQn2ka/274rduSmj+qM2nOU0cguahPtjr0gLjcsW73o5rWRlQC3eAQZm
	oPOQCDqBFrBuXMhfXw446Y7kNOO4SZ75unGBt934MIS47guX953Bh6lF8z5cwd22zKjv+EtLSkrJ1
	6bOJdL8614tuMhqXo+hMgJBho4gXaV1AhVCaspi3keKf6bGoZKIgj5joFQRDt30aI0sju75pw8mTE
	1Ae1+tHHPcwqKBZRGTgHaqbJQNCBkiCOuszFJp/T4QzphjM0/kyZ4pIE9oJ2xtwjP/SttF61Tu76f
	t4tyZKxg==;
From: Heiko Stuebner <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arun Iyengar <aiyengar1990@gmail.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] arm64: dts: rockchip: Orange Pi 5/5B ethernet, SPI NOR supply and USB-C DP
Date: Tue,  8 Dec 2026 22:37:57 +0100
Message-ID: <179676587327.2470885.4121775995722439201.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261111-opi5-dts-v2-0-821f666418a6@gmail.com>
References: <20261111-opi5-dts-v2-0-821f666418a6@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_133814_664043_3AE1DE49 
X-CRM114-Status: GOOD (  12.80  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 11 Nov 2026 07:19:48 +0000, Arun Iyengar wrote:
> Three device tree changes for the Orange Pi 5 and 5B:
> 
> 1. The YT8531C PHY on gmac1 is described as "rgmii-rxid" with a MAC TX
>    delay copied from the vendor kernel; the PCB adds no delay, so the
>    correct description is "rgmii-id" (as the Orange Pi CM5 already
>    uses), with both delays in the PHY.
> 2. The SPI NOR flash gets its real 1.8 V supply instead of a dummy
>    regulator.
> 3. The USB-C port gets DP Alt Mode: the FUSB302 connector advertises
>    the DisplayPort alternate mode and the graph links the connector,
>    the USBDP PHY and the DP0 controller. It uses only bindings already
>    in mainline.
> 
> [...]

Applied, thanks!

[1/3] arm64: dts: rockchip: use rgmii-id for the Orange Pi 5/5B ethernet PHY
      commit: 1d7fd33c469f5ac4d428e0caf996c596b5da2c05
[2/3] arm64: dts: rockchip: add the SPI NOR flash supply on Orange Pi 5
      commit: 31b24143c5fece7097117be7f91cff6deaa47495
[3/3] arm64: dts: rockchip: Add USB-C DP AltMode for Orange Pi 5/5B
      commit: a261983746bf90b8be01a18605862b2ecb23ea4f

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>

