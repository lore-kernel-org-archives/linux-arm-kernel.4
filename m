Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 020A1606A330
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 23:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pnFp4e+S;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=zwN9bhR/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=F8HMpSzCva38+meQwhvQVL3WtY2pgrYPnPpOR1g9Uz0=; b=pnFp4e+SHCg8ET
	YBpfl7HnrbVBj8qQ+/m05L22lLMwNNeTAZucxClvKL1DC1/8/ZjJhEUhsARPEUA8vkVA9ii9lmcb9
	3cvd5E8/yr+PMrOqT+Ewvo1oqMG/eQXmC+lhlEO2HygPiNB2+y5CELCrMxbbRcZOC7s8468ktYDjB
	Y/yNi3ciRUHNa0A2M0QNHpwC0jWS2Qxutf1ac5HdaveozI002ZxaIj74Ifl7y8tqyJxzgW50JsLHr
	FqluEVlORFvO/EDvqP6SAAmfiYpmU+B03VNAXKJG8A5YzkRqZN25ppKgczkxNf58cCRN1IzC+VSVZ
	0Ka9EAigJcqAQiEMIVAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaiLG-00000007kjs-3rua;
	Mon, 07 Dec 2026 23:41:58 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaiL8-00000007kc2-08dh;
	Mon, 07 Dec 2026 23:41:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=F8HMpSzCva38+meQwhvQVL3WtY2pgrYPnPpOR1g9Uz0=; b=zwN9bhR/6ZZeSJz/xbezhLWIV1
	PGYhBD3SgNExPV2UINbWFSPpEyL2vvDPrQnAWT+xco0ke+0R2Tury5Nl/+HdclInOzvv1IkRTG4g4
	0TjcEFaz3Yxx+iWyEWVq9RoMyI/8g9SSX+Kym3i9dL7icesOJ87yXMLXlZ+bnDHE2vE2BIW6sRPQL
	m09WhaUVCS7aWwuNOT7AyiRnn3bHM6UnULYirpK2TNI+vhxxBRmR0TPob7JaKPOnvpnj0CB6AAcBU
	pgH1eCnaHIvXASmryrUpdk3ugaLc7xNpJueCIYCHHLWYHsjicRS0dsT4HpLiosDik7MsUy9W0w4EX
	ObHh38Zw==;
From: Heiko Stuebner <heiko@sntech.de>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Christopher Hoover <ch@murgatroid.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	linux-pm@vger.kernel.org
Subject: Re: (subset) [PATCH 0/4] Add RK3308 TSADC support
Date: Tue,  8 Dec 2026 00:41:20 +0100
Message-ID: <179668688584.2247511.3663706992271420404.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130060147.4048953-1-ch@murgatroid.com>
References: <20261130060147.4048953-1-ch@murgatroid.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_154150_072936_F486A5B9 
X-CRM114-Status: GOOD (  13.66  )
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


On Sun, 29 Nov 2026 22:01:43 -0800, Christopher Hoover wrote:
> The RK3308 TSADC is not supported upstream: there is no compatible, no
> driver data and no node in rk3308.dtsi.  It is an RK3328-style TSADC
> with two channels (channel 0 logic, channel 1 CPU), as in the Rockchip
> vendor kernel.
> 
> Patch 1 adds the compatible to the binding, patch 2 the driver data,
> patch 3 the TSADC node (disabled) and thermal zones to rk3308.dtsi,
> patch 4 enables the TSADC on the Radxa ROCK Pi S.  Patches 1 and 2 are
> for the thermal tree, patches 3 and 4 for the Rockchip tree.
> 
> [...]

Applied, thanks!

[3/4] arm64: dts: rockchip: Add TSADC and thermal zones to rk3308
      commit: 4d773982cf9916686988660cefbceb8dd36f6b02
[4/4] arm64: dts: rockchip: Enable the TSADC on rk3308-rock-pi-s
      commit: eaa63d19b97a5c7e7788afb1a78754ab2c6588a1

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>

