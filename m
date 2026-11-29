Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55707606A339
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 18:00:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jW4AFecf;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=2PLHOCom
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4lHWTlPNqwHwWg8u9q6EyCZg4XYG6W1lZUyhFWx6WZ0=; b=jW4AFecfX7G36o
	qHso10QqLZ17ZXm2W8ir1Jx1DaWrYNs0RdTd82WKrxtIf9PJRhD0Ce7A862J0kbmf4g4etX6IH7DA
	aaq52lC/cJRlt1XCsQzMEIH7ciclbq8YBp0EULA7CYRLJlXf6bK5HMNanRoJTwJ4+k5U5xMXTAz8u
	vVvGp52kbaye4+LZn7tCr1tCHPF5SDlJ0n/ganMVrUEnbb+Fe64mEB5VYabGBRUFJvJEEW+0yHi1X
	9IvDLMNy3PhMUgNZU8CP9WRtXlUkIzKqVcwORPNZ3TjvRkkXFq7n/NzZTEWaIVtNwN+bDjOorcfqf
	iLh5ez81bJeEXtIeTE7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXjCP-00000002KRw-0YKD;
	Sun, 29 Nov 2026 18:00:29 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXjCK-00000002KQu-46AR;
	Sun, 29 Nov 2026 18:00:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=4lHWTlPNqwHwWg8u9q6EyCZg4XYG6W1lZUyhFWx6WZ0=; b=2PLHOCommvcabXCCvSL1Zfchkx
	hUPbqYuBDK83fV6v83EbDFTKhnjWNVOfDt0Owo3j7/X2H1M/mXCymCeYWiIErJmVNRrdLzJ65H7gy
	qNVFYwIoN15AzubAH0OTRXarSV8GrbAHWn+Ins2hGwTZYQDLHWnU1HNbPcXNY4ryADJTtyo/C5zpV
	Q0aZiZmKNTwDJ0Fp2ixO/SEZbCKIO65VQ4F8FSX3v8c0Yhw+nMwX57Q0ssVv40TaL2Ci7YzpEG6h0
	ptKpTOMRQOcreLTte88Llnj2tpevHiEW8W97GIDdWPYHlQdVyqEX3hsQV8DvhPI3s+llpyEpECO5c
	Ql7gAFBA==;
From: Heiko Stuebner <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonas Karlman <jonas@kwiboo.se>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Dave Jones <s.dave.jones@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/6] ARM: dts: rockchip: Add Luckfox Lyra boards
Date: Sun, 29 Nov 2026 19:00:06 +0100
Message-ID: <179597519567.476244.3230022640556244049.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261125214421.1580359-1-jonas@kwiboo.se>
References: <20261125214421.1580359-1-jonas@kwiboo.se>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_100026_609292_176CAB25 
X-CRM114-Status: UNSURE (   9.70  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 25 Nov 2026 21:44:12 +0000, Jonas Karlman wrote:
> This series adds initial devicetree for Rockchip RK3506 SoC and initial
> support for Luckfox Lyra board family [1].
> 
> The Luckfox Lyra board family use different RK3506 SoC variants, i.e. Lyra
> and Lyra Plus both use RK3506G2 and Lyra Ultra and Lyra Zero W both use the
> RK3506B variant.
> 
> [...]

Applied, thanks!

[1/6] dt-bindings: soc: rockchip: grf: Add RK3506 compatibles
      commit: f752ed13792eaa2efa42de3d7c4c1643ddffb877
[2/6] ARM: dts: rockchip: Add support for RK3506
      commit: cded8e47d77ac1b19a5c8ba1b4f4fc99245505e2
[3/6] dt-bindings: arm: rockchip: Add Luckfox Lyra boards
      commit: 9ae65871cca64bdca80d19a09334925ae1ea65f6
[4/6] ARM: dts: rockchip: Add Luckfox Lyra and Lyra Plus boards
      commit: 1ab9d2d5f144d221e4ded309c111a92b7a9e2910
[5/6] ARM: dts: rockchip: Add Luckfox Lyra Ultra board
      commit: db7c31e8a3341691fede23df4abc66c6aff37396
[6/6] ARM: dts: rockchip: Add Luckfox Lyra Zero W board
      commit: ad85370024767a4e79ef77e960b32e4e2bcffb68

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>

