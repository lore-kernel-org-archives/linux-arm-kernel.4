Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FE53606A329
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Sps1/ylk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANNdwIqS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VZJlLrHZNaUKq+F8t3qHat/e58m3Y9jPaqrFQOl5nrc=; b=Sps1/ylk2UAeA+
	sgKnZG+c73Xy5SbMdjnJC5SpD+NXT2tmqAyFpt1Y5DfHCYpXzEzDUqAKPaT/1g7vaaQp0vCTkoarE
	gwi2S1Ow31DOK6XyqCHmmwtF7PqX5sJjVz9078p3aVg1mwr1qdm+2rr6ebQTRnkE6DkN4UdIg7O5v
	0pO6KIyR3ich6f4sBhStPcW3YoQxxcVpFNHcUuHvIlguHF8A33z4PvpSszDF3EKdqKd1BSUAfYf6V
	BU1LzYZCv0qpl2p3z330gPke8hlP4xoxPJRnBb8sHBNrxWUf48/e23C+UMts62E+R+wxFh7dO4Jad
	5c4OIT/aegyqsX+0p5Jw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRnl-0000000AWRn-102z;
	Tue, 15 Dec 2026 12:38:41 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRna-0000000AWNM-46xQ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:38:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6CB97623EE;
	Tue, 15 Dec 2026 12:38:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5EDB1F00936;
	Tue, 15 Dec 2026 12:38:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338310;
	bh=VZJlLrHZNaUKq+F8t3qHat/e58m3Y9jPaqrFQOl5nrc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ANNdwIqSuP6ULlONK4gwMdzzP6FBbDfQJZwC2fRnqJZRd+6TjjslN84lbSyd/Ai7Y
	 iuuRd1QIuiJBJAcNTwWo6Yp91qfpOTjQc/GsR55Bl9VJ3GVgF3+dAOIA4gVM0fBvAB
	 6WTWBwa5ZBja2bgpeEoo9lvLop8K960XTXejNBWA3U6P2e3dfttMMTEewtGjlpAl8m
	 9zEjbrtxqQZqjlPZnzyUzTrpCcMD8NKZpPiLWadeW+QcvZ4fnXM2jzUzfkeYb+XiK9
	 VURGzyNXPpvxxMFtyQWKPuU1V8rWlGya2S5YzJT+2FrHzSS5Q0rku4nXvISW6VDohV
	 ixlQTcVkxBATQ==
From: Vinod Koul <vkoul@kernel.org>
To: dmaengine@vger.kernel.org, "Jeff C. Jensen" <kernel@nullptr.com>
Cc: Frank Li <Frank.Li@kernel.org>, Michal Simek <michal.simek@amd.com>, 
 Suraj Gupta <suraj.gupta2@amd.com>, 
 Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>, 
 Alex Bereza <alex@bereza.email>, 
 Folker Schwesinger <dev@folker-schwesinger.de>, 
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261115-xilinx-dma-work-v2-0-681ed00c15a1@nullptr.com>
References: <20261115-xilinx-dma-work-v2-0-681ed00c15a1@nullptr.com>
Subject: Re: [PATCH v2 0/3] dmaengine: xilinx_dma: Fix AXI DMA descriptor
 ring ordering
Message-Id: <179733830630.276377.1428119797461492879.b4-ty@kernel.org>
Date: Tue, 15 Dec 2026 18:08:26 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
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
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sun, 15 Nov 2026 19:43:03 -0800, Jeff C. Jensen wrote:
> This series fixes descriptor handling problems in the AXI DMA driver
> that I ran into while streaming from programmable logic into a single
> S2MM channel on a Zynq-7020.
> 
> Patches 1 and 2 are small fixes to the preparation paths. A transfer
> whose entries are all zero length built a descriptor with no segments,
> and the cyclic period count could be truncated on 64-bit builds.
> 
> [...]

Applied, thanks!

[1/3] dmaengine: xilinx_dma: Reject transfers that map no data
      commit: 0dce3ce985e86f62a2b73cb7ed193f3d7a951277
[2/3] dmaengine: xilinx_dma: Fix cyclic period count truncation
      commit: e93c9b0d5f7d731bf15ea7835ede1c633cd1f282
[3/3] dmaengine: xilinx_dma: Allocate AXI DMA segments in ring order
      commit: 2b6e4a69e43061bccff1e697578cf2b7c2f03058

Best regards,
-- 
~Vinod



