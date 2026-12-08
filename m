Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79712606A336
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kiH4eAL6;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=zIElpwkz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ziuoMgc/ey1ywwvVpWNiw5KiP0jnbcZyfomPc/+SfgU=; b=kiH4eAL6xJyuI8
	mT+m2ml/khj8nCZuqmjjrBQVu9pbaxyPOwc2WduMcgoX6gIl8hXl2iIdLg63yCOJiFHD/TEA1x9BH
	j3HDBxW1fPoi91qmBETZM96LLqQwKDoiDtDxm07vdy1sjd8du9GVwWtqWELcAvIWiC0Y13S8nJdBH
	C131TvCf7Slb43WP9yDVBWLp2BV9mkitb6bF0iZG/gK9SjJVS/OM1uQ0R195GTtO8rx3LkFdKQWte
	WrFrJ4qdJ1BWBlpTEqWzeqwfx50pqR6xksP83Hn1nv/Yb6ECIj1KDQ+FEGGvS3RSD9V571gWR9hzM
	V8qNJ6uGQ1yea9zgzqkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawAK-00000009E68-1umW;
	Tue, 08 Dec 2026 14:27:40 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawAH-00000009E4x-3pT2;
	Tue, 08 Dec 2026 14:27:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=ziuoMgc/ey1ywwvVpWNiw5KiP0jnbcZyfomPc/+SfgU=; b=zIElpwkzdu2O9Ndu68HDbZkk+f
	99SYuMY8W/YM7VR5MaqiMtrXF9hJMHz6uRVOAy1BNMdf3Znv48QQOY4F9e75GDziXXatBgdcxWL0v
	umL48V7j4cc/3U4y/pBTLVQ8cDlsuIFysiCRhFdFO4rYdi2DspowPVXqQ+X2IsiEsawryfEK6lAnZ
	RoKech2aLrYlbOGLC5482SEGNmFYG2mYW0tzbNO0SXU7lNQx8JP+3W/94Dhv9kCpJ0P+aiwW0P4me
	qlkJjfzYDjX0dL/9e/B/EvzW4YKke/t62QDaHlULiCwaLnNbMSaMZxyq3pEy47RzYOJS+uXHP1Zf9
	O5jFGB8g==;
From: Heiko Stuebner <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Diederik de Haas <diederik@cknow-tech.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RESEND 0/3] Add support for FriendlyElec NanoPC-T6 Plus
Date: Tue,  8 Dec 2026 15:27:17 +0100
Message-ID: <179674003495.2345310.9202137807295153802.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261104110640.1132917-1-diederik@cknow-tech.com>
References: <20261104110640.1132917-1-diederik@cknow-tech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_062733_956766_DF1590CE 
X-CRM114-Status: GOOD (  11.39  )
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


On Wed, 04 Nov 2026 12:05:03 +0100, Diederik de Haas wrote:
> This serie adds support for the newest member in the NanoPC-T6 series,
> the NanoPC-T6 Plus:
> https://wiki.friendlyelec.com/wiki/index.php/NanoPC-T6_Plus
> 
> The main differences between the NanoPC-T6 Plus and the NanoPC-T6 LTS are:
> - use of LPDDR5 RAM
> - addition of an M.2 B-key connector for a 4G LTE module and a companion
>   NanoSIM card slot.
> - different audio codec (Everest ES8389)
> 
> [...]

Applied, thanks!

[1/3] dt-bindings: arm: rockchip: Add FriendlyElec NanoPC-T6 Plus
      commit: 63fff27f6d0b37b09ccb8e081f1800e6ade95b15
[2/3] arm64: dts: rockchip: Move sound cards to board files for NanoPC-T6
      commit: c95d6b7b0ce910073433dc6b80f672593ef55364
[3/3] arm64: dts: rockchip: Add support for FriendlyElec NanoPC-T6 Plus
      commit: bd0f93580d52299aea79df31ecafd4e5b2f8e79b

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>

