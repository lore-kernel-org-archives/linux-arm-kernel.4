Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14C7A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 16:11:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=krPOUsWt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZtwhUJmI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oU+Lvzspwsn79s3jag/HDeqm3tlhzZTQ10b/LEVB1WE=; b=krPOUsWtOPH5dk
	BbQiGUos58i2wIN7u5gcqr4AVjOffYP64o19pqxAgAV9/bYvLtPRlCHrJZXuRNYMuaQj6Ru8JMcbX
	9AGgelm07y644YyWPZLxq1zd9DJgxErJygSkhBAcesO2pZSFgBX/wjzhUMEulUkDpKrs8OCMdVCdq
	BAEWIl/dPfRESdh6dtVwISU3ztIMouMtAQdpehcE69hOO/3Z51Jxq3kulkd9QefGXVTbnPS6OwWt1
	FIWo/UpbweEdmo8cPvliNUPdXryVkdo2Gr0u38vgHkoIESHWwQ/BSl7QrqsLO0LPAxWf+HJ2vozY5
	9LvboL7UI0esv7rNooLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgjQ-0000000FuJd-0kAM;
	Thu, 10 Dec 2026 16:10:56 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgjL-0000000FuIo-18KO
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 16:10:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B48DF62F94;
	Thu, 10 Dec 2026 16:10:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50C8F1F00A07;
	Thu, 10 Dec 2026 16:10:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919050;
	bh=oU+Lvzspwsn79s3jag/HDeqm3tlhzZTQ10b/LEVB1WE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZtwhUJmIbNijS5Z5GNN8t75DpNLYlgcwB4+OYAiQSnra4xo/TS18LRih2Ff8lCZpj
	 pmzfLBJ8sLTfZ1DhQQpSbbwHSa1QkAaMBM0F8Tfj39yUicgVwcSuSeJE9cLPAc/obA
	 J48rsqWcWYKJO9OzyXJA+cwd7wOCbsjGt4zYxXIb2wkE9eDqqJBEZnKiNMG+Wo+5tj
	 d3a7Neuc0sFtF8nEL2TJ3nDX/TDEfqWkxzZxLRLrCgJ4y1M7MYbM6xbAexy2phPbz6
	 MjK6Sf4KeDTTwI++wZf9bjkRI12N83VbLFqKv1xY7iTcRk6g2r4A7gop+88sKbBzi/
	 HWvhzsMcyZ7ow==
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
Subject: Re: [PATCH] arm64: dts: microchip: sparx5: Disable switch nodes by default
Date: Thu, 10 Dec 2026 16:10:42 +0000
Message-ID: <179691902816.733238.15309217339401339115.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208234541.2804592-1-robh@kernel.org>
References: <20261208234541.2804592-1-robh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=openpgp-sha256; l=492; i=conor.dooley@microchip.com; h=from:subject:message-id; bh=glYipCvdaz3rDYCjdvkfSOdzlE7a6NBidSkQvpJr7QY=; b=owGbwMvMwCVWscWwfUFT0iXG02pJDNlS55nfq/idVxI/0Bdmc/XlYuM7Bj+CNmrLNiftvxDQc fMfa9OijlIWBjEuBlkxRZbE230tUuv/uOxw7nkLM4eVCWQIAxenAEzkyDmGfzrue9Y37786I1fd 2GXBwrajqdHVZ/8aG0zfwvXhdfjkgkZGhmvHKt782frs78zYgg2zV87actXVzYlVOujdO1cG/RO 9vawA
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

On Tue, 08 Dec 2026 17:45:39 -0600, Rob Herring (Arm) wrote:
> The SoC switch node is incomplete as it is missing an "ethernet-ports" child
> node which is required. The node is added by the board level .dtsi files.
> Fix the issue by disabling the node by default as disabled nodes don't have
> to be complete.

Applied to at91-next, thanks!

[1/1] arm64: dts: microchip: sparx5: Disable switch nodes by default
      https://git.kernel.org/conor/c/ab8befe7a938

Thanks,
Conor.

