Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE38E606A327
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 16:11:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kc1/fRkx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S43mTnHv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ye/3ND4qCEaJn/wzcXBtKZhzGX+QOiCMQhzZUK6TCPc=; b=kc1/fRkxwbMCru
	m+IRiOo/KyT5dbipq0Y7ZfempUgwOi7+psI5b3kxPhvisoetTCrH5SleOOnS4oOzdgEnE5EjVvWkJ
	vofp60I7FWG0LL0sAAeM0xPDFqXvNIbmCMHZqL7B+8A6rAgsZNTbScj1qpLVGy057nN9GNCur45hJ
	462p1DxXAnW3OHuakqVHll9v23onYZ98kyaO3dcve4duen5kC0OR1Gle6Yr7Ays1Et3y7fNeoPD05
	8/VnAXaf0ZVXvDoB4Lb0nhMbXGctMRmsklv68/Pv1p5PkilahAj9DnA6/2h13dD5334rrOdejyesZ
	c4Sd/WvuDOYYdKwkC1+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgjb-0000000FuNy-1iZA;
	Thu, 10 Dec 2026 16:11:07 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgjR-0000000FuKI-0gSa
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 16:10:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9AF89436C4;
	Thu, 10 Dec 2026 16:10:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 628E11F0092B;
	Thu, 10 Dec 2026 16:10:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919055;
	bh=ye/3ND4qCEaJn/wzcXBtKZhzGX+QOiCMQhzZUK6TCPc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S43mTnHvdcCZiANfvD/6JwFGsCEWvAIw6v6o3fd9zAcuaL0V1qWZ//h0H9inYIYIg
	 KAOJMYUhFlLVJJLw1rpS+jwumcZ2/3YckCjNPLYGH1lGJmY8U3ZBYZ1NBvxttltzLO
	 THifdOPE2Rz6I2dwQpnqxAa4rcOjJUjH9uCQcv1FhYY4NTT9FpHQOWZppExPuLDa0B
	 HFaYE32tKOdVk8jbYSqIqRvZ+ihOVCVBQvRuQ+/7eWn9y40ItXlPRsAQyuLUXhzi4v
	 IoTOhxOLvs64ui1yvbPq8HVS/dOIxzmdt45sVA2z4W5iu8b/qFO4Z9iCX0uWm5PXdX
	 maLbGToMDyXdw==
From: Conor Dooley <conor@kernel.org>
To: Conor Dooley <conor@kernel.org>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Steen Hegelund <Steen.Hegelund@microchip.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	UNGLinuxDriver@microchip.com,
	"Rob Herring (Arm)" <robh@kernel.org>
Cc: Conor Dooley <conor.dooley@microchip.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: microchip: sparx5: Fix spi-mux mux control
Date: Thu, 10 Dec 2026 16:10:44 +0000
Message-ID: <179691902815.733238.9580080345762496664.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208212715.2577794-1-robh@kernel.org>
References: <20261208212715.2577794-1-robh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=openpgp-sha256; l=326; i=conor.dooley@microchip.com; h=from:subject:message-id; bh=tBasDHaJycOLbpRDJZuma1T0DFRzippplMLJOtgnuuc=; b=owGbwMvMwCVWscWwfUFT0iXG02pJDNlS55kT8058vTPjVPqCH7zxh6/N1twRt3UDc/W22yvud f+OrRS+0lHKwiDGxSArpsiSeLuvRWr9H5cdzj1vYeawMoEMYeDiFICJPOBh+CvDW7nqvUCBa2VW qiNrjXt/mm1DkPKb7jzB/WJGi+d2tDIy7Nl5w06Wa1mbtsHZt3dlf+6/xayWE9iTcu+mmus8RwY pdgA=
X-Developer-Key: i=conor.dooley@microchip.com; a=openpgp; fpr=F9ECA03CF54F12CD01F1655722E2C55B37CF380C
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Conor Dooley <conor.dooley@microchip.com>

On Tue, 08 Dec 2026 15:27:14 -0600, Rob Herring (Arm) wrote:
> The "mux" provider for spi-mux mux-controls has 0 arg cells, so drop the
> erroneous 0 cell.

Applied to at91-next, thanks!

[1/1] arm64: dts: microchip: sparx5: Fix spi-mux mux control
      https://git.kernel.org/conor/c/69403e63323d

Thanks,
Conor.

