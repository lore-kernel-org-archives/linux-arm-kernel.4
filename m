Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D63A9606A696
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 21:38:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wtlV8QBZ;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=GKsuPcp8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yngg83nRb/iQ34sx3qPR2L0Fs2OlZN+I8d+nZFTNHRU=; b=wtlV8QBZxR0wHg
	XfxU/lnBhBr6Bb7f4XGeJQJpipCpfVh2ROEHKg0CD/3FlWXgpEbntpQkTPKbq+JBqUDoJwsc/2F0u
	kKbZglIdpVxZhdKd7y0oLSH8F72GldtLHbg2BmgybuGYA8aTnd4uwPBRpfIjCa18l8Qrr/dktZVnS
	SMTzF4EaDSwEJdPbOZjyaH5EFPgeElklDL/u/N7NQYb6yK7+k/NBfaF0dkKLyYkOl6CalX/nZFHIS
	CGmmvazFrURiuvpJ3mYpBuCvZ3/NnlsJzyiaO/dXXO2y31VTY22qVmceDdSX5XTwBldlzQ27E9M7q
	/w2yUs4/HyHsRNBBI+7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2tH-0000000ARGj-0u8b;
	Tue, 08 Dec 2026 21:38:27 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2t5-0000000AR4r-31ul;
	Tue, 08 Dec 2026 21:38:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=yngg83nRb/iQ34sx3qPR2L0Fs2OlZN+I8d+nZFTNHRU=; b=GKsuPcp8nZiCH6eM0KNYdzqv+v
	rGiURAkxXvW0If3kbBMPuUdH2RljecKEXJIf1gHwtNkee3dXunmwM57aadm6aMfjFIYw5q+2NlaiX
	r8isablukAX1aQu+dkb5lbMaVuEhrZGcbIOwuI5Qjg0I41KQFNXUrhPzcBCwVDysVSpl2cWJszGLd
	nI8hZKxRq51nDcovnKt78SeIOh02m5Uz71up4NPUzdWUp2Pd65fwcDPEEKx48iR8zBMD2wFMStdPJ
	KAEWcppYsKdZ9d1pkCeLup2dO6VLY9RiHKqJaEikrlmwNUJNGMB6PM3mJuAL5+wQRLe+Ho/K+3k7x
	m8TXclig==;
From: Heiko Stuebner <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ricardo Pardini <ricardo@pardini.net>
Cc: Heiko Stuebner <heiko@sntech.de>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Zhangqun Ming <north_sea@qq.com>
Subject: Re: [PATCH v3 0/2] arm64: dts: rockchip: Add Seeed Studio reComputer RK3576 Dev Kit
Date: Tue,  8 Dec 2026 22:37:59 +0100
Message-ID: <179676587329.2470885.15699957467255258804.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205-rk3576-recomputer-devkit-v3-0-eafd1788c36c@pardini.net>
References: <20261205-rk3576-recomputer-devkit-v3-0-eafd1788c36c@pardini.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_133817_067688_CD7721A6 
X-CRM114-Status: GOOD (  11.74  )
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


On Sat, 05 Dec 2026 18:44:39 +0100, Ricardo Pardini wrote:
> The Seeed Studio reComputer RK3576 Dev Kit is a single board computer
> built around the Rockchip RK3576.
> 
> The DT follows Seeed's public schematic [1].
> 
> The USB-C CC controller is an Awinic AW35615, a FUSB302-compatible part,
> described as fcs,fusb302 (as in the vendor DT). The port is source only.
> The USB-C port uses the same graph as the RK3576 EVB1: usbdp_phy with
> mode-switch/orientation-switch, DP0 on VP1. DP alt mode was tested with
> an Apple USB-C to HDMI adapter in both orientations, including hot
> flips, with USB 3.0 on the adapter at the same time, and together with
> HDMI. That needs Sebastian's pending dwc3 glue [2], usbdp part3 [3] and
> dw-dp [4] series.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: arm: rockchip: Add Seeed Studio reComputer RK3576 Dev Kit
      commit: c23ef4026e1d2b27fd275d7d3469cac1d1039df6
[2/2] arm64: dts: rockchip: Add Seeed Studio reComputer RK3576 Dev Kit
      commit: 3130811628a9e030116ea98c9802da48f3a0ba19

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>

