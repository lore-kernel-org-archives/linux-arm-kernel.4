Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D9EA606A327
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 16:10:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gr00bk1g;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YF7LnGAZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=V7zfepHo5oaVi8MCfrKEh2IyyJXyZNBMbWuFCx1ItnM=; b=Gr00bk1g4tqSd7
	m4XYrcFkEFsogEVwJFnTLDacUBE/n/ptZiURmvriiVCH+M50TBd3O7Yp4l5Gm2/KsaeBE4pLh+wKq
	2cz+S6K/xceCITSehhu9Jtl5UKA37/eqGe8i6qRp1TTsuJPLJm3+K/9rB8tghjeB7LepW99Ktv7qC
	6qNONAHfR+PX0KOF01Z37oeYjkPBV0vHy4R27VW7Wuu0trtmMnuZBeWuUdGy/DtZiLjZP6IepYer4
	dypW0O96ZujG8GDrQZiiGVnk24TukQ/DjS4F7Ut7o0Hv1qWhiQci4mxIFKsbwZiDPoE2/ysVs5qQD
	KzI5L3S6EaHgoI/B/KWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgjK-0000000FuIZ-0HYU;
	Thu, 10 Dec 2026 16:10:50 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgjI-0000000FuIT-3T6d
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 16:10:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3282362F96;
	Thu, 10 Dec 2026 16:10:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C13FF1F00A04;
	Thu, 10 Dec 2026 16:10:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919047;
	bh=V7zfepHo5oaVi8MCfrKEh2IyyJXyZNBMbWuFCx1ItnM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YF7LnGAZBRPlqJocpuqbbNappG5XYUyMSaJbWS4tq4oJIbQfQWIvDYckzThB2GahQ
	 aTZB4X463U1E0y/TCN3tM5Ckn3YYriMwYTsnd01AIk+ShqIJMp9Uxhg3iA2nBUGJ0q
	 lVgo7rz1Zqg4BcJuuLYjoBRP1Ij+7FBENx0zCkRKr9Y5zP75Jlo4SZZRcFpM5wpv4X
	 s82r8ZZCtBOcObhExZEhGgNimw3S/UCjKqpIRAMQosgoefGpx1jCxUYaraL6kxEONB
	 RaIZaN5G8hYd8CcZihz+i0W7bG5OTmGEHy395y9ahrsFvuCt+NyrJmL4ZeP9ZPJkCa
	 DXV3h/2FJzcmQ==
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
Subject: Re: [PATCH] arm64: dts: microchip: sparx5: Correct switch "reg-names" entry "devices"
Date: Thu, 10 Dec 2026 16:10:41 +0000
Message-ID: <179691902816.733238.575456973750286982.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208234549.2804894-1-robh@kernel.org>
References: <20261208234549.2804894-1-robh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=openpgp-sha256; l=346; i=conor.dooley@microchip.com; h=from:subject:message-id; bh=Qltm1c7ysexW8MRd3SJJtJUrLOUzX0rVLNAng7wl1dE=; b=owGbwMvMwCVWscWwfUFT0iXG02pJDNlS55kuc0fNuV/X9IT/+t6PB3d0NGzomrL/sLfpypOn7 GsYat4kd5SyMIhxMciKKbIk3u5rkVr/x2WHc89bmDmsTCBDGLg4BWAizScZ/ocp/M/ZHC9Yeqov LSmKa5/16cMHZi/7s/RU180N+Uy/5v5l+F8zn7siUePovqsRHlWfd82TFTCw8fswXda0siKyTjv pNDMA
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

On Tue, 08 Dec 2026 17:45:49 -0600, Rob Herring (Arm) wrote:
> The 2nd "reg-names" entry should be "devices", not "dev". The driver
> doesn't use the names.

Applied to at91-next, thanks!

[1/1] arm64: dts: microchip: sparx5: Correct switch "reg-names" entry "devices"
      https://git.kernel.org/conor/c/1dc04c8ff32f

Thanks,
Conor.

