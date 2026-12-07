Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9724F606A333
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 23:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TUOPakyG;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=xF9+AMff
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bcv6dndvVq8UavdQCQIUptFrMLKwk/TVjXM2c8Mc/7s=; b=TUOPakyGFAGpPF
	O0OW7IejtmOtXQ8asq6phQW+5P5grmnbkib0ouf5wPUXb0YCbK3rDTn8Q2OvdxchduMZUlNxY1KC2
	NlSCHjDCteGyBwoPfM84tbfmdhKkyYbsGB00cNM8ax8k32H/CfFSAYA1cSI4J/fVkRjzFGHa3mWxv
	ZtM0qht+6y9f7KT1z0zo1T+Hi5xgaqeoo6SonyoQ2fxZg1+wQSBbiBRvFN7sHSX1ajvl2z5PVy1Hi
	6X98e3L8mvfMwGjuwFDhr32TDzlWOsZXoFDF+tmnqcJUGpSrbWOxi/8l5EnqMF6z6P7Mo7bLq/br4
	7BwseO0Je4J+Be/Uo5lw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaiL9-00000007kdU-38bY;
	Mon, 07 Dec 2026 23:41:51 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaiL7-00000007kc1-1GO9;
	Mon, 07 Dec 2026 23:41:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=bcv6dndvVq8UavdQCQIUptFrMLKwk/TVjXM2c8Mc/7s=; b=xF9+AMffk5100LZAldlMGxSbuU
	618NVdneC0idJ1Bp/F21k6mt+sBBMmCQxRcG8U+3tgY/FTUEnOuVgWzEnjkvFyqWMWiTvZokNc+/o
	wqgQjh2h3V8EUt9tTzfg9ZvmGPStfvO7ZAUuuJqdRLKbXefvudVEbY5iYkXLlxkzmBD+Lll2D6D1B
	VeB6pkxtEmVk6+QaFsaQgZGUEtrYcw/bgUJfZWsqLDHMWNrOSf5YlcU8uWbUdKFQgs0jCa8qzLpNj
	NXQSZOOiRAX/d/1Hbc9yvlWvdfO77J73lDLsgxtXzIUkaSWn8Wf66jIXFE7QpsT7RyrBDJqPCzzt9
	kbhS/z4Q==;
From: Heiko Stuebner <heiko@sntech.de>
To: Coia Prant <coiaprant@gmail.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v13 0/3] arm64: dts: rockchip: add RK3568 XPCS nodes and enable SGMII on Photonicat
Date: Tue,  8 Dec 2026 00:41:21 +0100
Message-ID: <179668688566.2247511.14353727313770950839.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261123165703.667564-1-coiaprant@gmail.com>
References: <20261123165703.667564-1-coiaprant@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_154149_340642_9EC5BEA4 
X-CRM114-Status: GOOD (  10.83  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 24 Nov 2026 00:57:00 +0800, Coia Prant wrote:
> This series adds the RK3568 XPCS node, describes the RGMII PHY LEDs on
> the Ariaboard Photonicat, and enables the SGMII LAN port on the same
> board.
> 
> Changes since v12:
> 
> - Move the XPCS reference clock from the SoC dtsi to the Photonicat
>   board dts (Heiko).
> - Set rockchip,sgmii-mac-sel = <0> now that the PHY binding has landed
>   in linux-next.
>   https://patchwork.kernel.org/series/1180426/
> 
> [...]

Applied, thanks!

[1/3] arm64: dts: rockchip: rk3568: add XPCS node
      commit: 30c01ae7b44bbc0c6ecf7673f77e7e221e1233d3
[2/3] arm64: dts: rockchip: rk3568-photonicat: add RGMII PHY LEDs
      commit: 148717bceaa24991ede8560f76457e55aed6319d
[3/3] arm64: dts: rockchip: rk3568-photonicat: enable SGMII LAN port
      commit: e977e7f4647222de3c528b9a5abd86d74e53bfe4

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>

