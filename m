Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A79606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 00:07:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NzoUZGi8;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=qFaeg05H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DQJA/ICmNe2pjkSgYiKsjoZ5kAXaWtKxGPv0SCOaQSY=; b=NzoUZGi8BI5i0k
	omF9O31Z5E+Bki3Rv7j5dD/R5+UhYJQWg8RWVFnxKvchynR77dzEsGnb5gzjGQJS4mXkXu0ohyecZ
	PsQGhlk7hRfIwZmAnFb28zANYV0cLzqxjJnjAJetcmvWURq8wUdalh2BRAtwmIj0mvv+Wkl7tYo1B
	7oPAvesfeEosNy19+956jMsJqmn3YKGemKuAJaKtA32IZ8HDzJjtK40CrxTu5wV+9LG6b2farFwSz
	1kywLTXD1PcdWx1Ld5+yfdHeVJ5jA2fm+NJn4w7h6m3AubNZ5NbNC+/wHH87YpX4RFc6IQe2uhBYD
	tmnNMwf7oa0DygT6EqGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaik9-00000007nWV-0gBs;
	Tue, 08 Dec 2026 00:07:41 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaik6-00000007nTG-0wFo;
	Tue, 08 Dec 2026 00:07:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=DQJA/ICmNe2pjkSgYiKsjoZ5kAXaWtKxGPv0SCOaQSY=; b=qFaeg05HrucEZuJ1qPV45BxsYt
	DoSv6oMtRGn9RXm9kZk0B7yFJwRG7o0kojG83M4Kb2qZCDTBKfkH34E2tdeNkDTtC2UGqqrZC/bSx
	qvq7eoElrgxJt1H3oANpFroLpiH3HQNM3y5ym4NmJX1mRSugyDRs/qYXzbPduOraTBrDkWyIc2FXB
	HckwZD4WLJXnXEzJ9XaZtewxPfpkjn1qHfkCvJCxpkG0WDO1b5O7hy0hl4Xy10qSLBf7rFX305t2E
	K5FmugGFSuA+3bXN1Ou18MFsz2fAREIeTEaIwKXPwVJaqH9UrNL05UpayDQe+4IwXmW17h2/CVf/Z
	gj0+QgIA==;
From: Heiko Stuebner <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Sylvain LE FLOCH <vantom@protonmail.ch>
Cc: Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] arm64: dts: rockchip: NanoPi Zero2: enable PCIe, fix the microSD sample phase
Date: Tue,  8 Dec 2026 00:41:33 +0100
Message-ID: <179668688567.2247511.5792162878962805757.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205-zero2-dts-v1-0-eb08c4eb5ab3@protonmail.ch>
References: <20261205-zero2-dts-v1-0-eb08c4eb5ab3@protonmail.ch>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_160738_283772_F07C3275 
X-CRM114-Status: UNSURE (   9.36  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 05 Dec 2026 22:45:33 +0100, Sylvain LE FLOCH wrote:
> Two independent changes to the NanoPi Zero2's device tree. Both go in
> rk3528-nanopi-zero2.dts rather than the shared rk3528-nanopi.dtsi: the
> M.2 slot is the Zero2's own, and the sample phase depends on how the
> board routes the microSD lines.
> 
> Patch 1 enables the PCIe controller for the M.2 Key-E slot.
> 
> [...]

Applied, thanks!

[1/2] arm64: dts: rockchip: Enable PCIe for the M.2 slot on NanoPi Zero2
      commit: dcd7267d63f2e54dd86e5794930126ad5d8a4008
[2/2] arm64: dts: rockchip: Fix the microSD's default sample phase on NanoPi Zero2
      commit: 263af02de48bfaa9207234fb77f571d9c630b17c

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>

