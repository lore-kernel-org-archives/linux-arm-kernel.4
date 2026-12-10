Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 311E1606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 16:11:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q/OD53YC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gUV0fZlY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LOBVyYrDZio04hWrM9wd48OW4+GJrIYcbaH3ut3+QqQ=; b=Q/OD53YCy5iDh1
	W8+wNZPtJJ5d7S1H/KdyPNZG2cKzTTCNg2qXlsuuMzUwDadslBhUcB/22SR5e1fMBcweDcjMNjAFI
	QA9XaMExrL1+CAv217KeQCYxlskiQ/2YSsbXOqBrH/sxRA6H1R6/v33m9tsnaTGdWGMyOuaHm0UU+
	yBRpNYkzZ8sUCnm0JHjmqOqi9pGB/ujUmA1PuXF3o/NdKgJpFkQoi4aMGsrvvKuSU+azhsgpoM4sA
	9sMZIh/VBuxKyi/FvcSsJmAGS8MEySd+339EN0cEF1lTdB9V5Kt7MJsr5pVkYIRny5qt16lxgnQwu
	Jo2QpdMaLD2CmrdoCcbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgjQ-0000000FuJn-1CB2;
	Thu, 10 Dec 2026 16:10:56 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgjN-0000000FuJL-3ONr
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 16:10:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 437F862F94;
	Thu, 10 Dec 2026 16:10:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3DB31F00A15;
	Thu, 10 Dec 2026 16:10:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919053;
	bh=LOBVyYrDZio04hWrM9wd48OW4+GJrIYcbaH3ut3+QqQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gUV0fZlYnnoNGxGa/a8lxcni5lBR/tOo/BZy0EZ9kwSkBBvEeVhsHp20xXWbWWj3q
	 0n2GNxOBfs9t/zEjXDjN3DtAvwbCwlp2gM+fcyCed/hTpwWiT4MIDAJKAYzfdO8nmI
	 Z1L5UvrMNQs/0+64ai4lKY+9uiaRKfdqBuO7Jc0eFaRBaL7sIILU69jZKX46VQvbgi
	 LS4v8ktNNoRFE4GJmbRjcLqXKkwEHFy8NnlK5uIJb+9UKyYqQljUoctDXiyfhTyjE4
	 oADpeB2dUdxPWGkWTEGQ9mB9fm+CpGaWvrTs96oFAmIAQTv7shgLTxKv9KgrYgfNA9
	 /jH30SKoNgu8w==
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
Subject: Re: [PATCH] arm64: dts: microchip: sparx5: Drop SPI "reg-shift"
Date: Thu, 10 Dec 2026 16:10:43 +0000
Message-ID: <179691902815.733238.4635787205498846342.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208212726.2578180-1-robh@kernel.org>
References: <20261208212726.2578180-1-robh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=openpgp-sha256; l=389; i=conor.dooley@microchip.com; h=from:subject:message-id; bh=jOWHT65WtaBP3zz618r0yFbKqNmwFnLKGjlfNuDiXoI=; b=owGbwMvMwCVWscWwfUFT0iXG02pJDNlS55nfNku7pZySt+ZRl4hftWmy7KUV945xJbhUnnFtN YkL2t3dUcrCIMbFICumyJJ4u69Fav0flx3OPW9h5rAygQxh4OIUgInMXcTwz/LU7ydGm2bb3eQt n5d5LPbCzCaj94pcTXdZGLLuz9nN8ZaR4VPOZi9GrkiNTyYVmf5CeybPnVsTMHdCa2Fk2uSW+Mc TeQA=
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

On Tue, 08 Dec 2026 15:27:26 -0600, Rob Herring (Arm) wrote:
> Remove "reg-shift" from the Sparx5 DesignWare SPI controller node. The
> controller uses reg-io-width and num-cs, but reg-shift is not part
> of the binding.

Applied to at91-next, thanks!

[1/1] arm64: dts: microchip: sparx5: Drop SPI "reg-shift"
      https://git.kernel.org/conor/c/5a13bc608a4a

Thanks,
Conor.

