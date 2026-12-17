Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF252606A334
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 12:32:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XdSnnQdm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cmWllr+G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=; b=XdSnnQdmA/POHP8wtch0HUsJuo
	kFGAnxkjIkfzs923FwswE2pDDIaIxT/cHpRZSdULbmN03KgJmJ9xJ7TfHeOL9/kB7FJBWIsvWSFcT
	R8ednNhKhKe184g852CRaVSk1kVYNeY4rHM9KtnugD1tDFYsZ67eqIF0YCQN6eXaOgImpG2URh+4E
	8etK1Ne4PURDOcO+4uZNiOm6nyahWUcA99q408EzQ8cJIIzfeA8CRr4DzyKATtgossOpv+D3nPCPR
	X/eKaALKWSp5r4l7ZVVpY1DpTR/UQxSTibl5WwY7zPUdegjgxoPkSYBHeBqmXGeg4IkjFrrjthUwO
	sa52mcdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAeK-0000000Giu6-2zjT;
	Thu, 17 Dec 2026 12:31:56 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAeJ-0000000Gitk-1xTY
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 12:31:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DE6274176B;
	Thu, 17 Dec 2026 12:31:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 197201F00936;
	Thu, 17 Dec 2026 12:31:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510714;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cmWllr+GWNLbed/HbyphfqZzMNdj5ru60kznKo8tA098RbBZBlbfHrAHjru+dQ5il
	 KlHwGvTQYb11de2UWJjFUDli1ddxugsXYMHqABES94Mw2eQye+T4N81RQD8Xj51nCc
	 bFkZbMk1Bnv8EfhddWLPUdtlcNLSKezTliyTM7sfkFiOhS2IQm2OHlQsuPXzj8i3pQ
	 ornnl6/Y1dbd6ouMrtut1oIN7yaWjUoTQ/1dcAUUbHgR2RqFTg+TFOcBpk0gcnl0ms
	 XTOryfOwYujTRR1K6o3qJVdGkTHprl9jrWgTUytQiM5Hpei9/GrC5a6pN32Eu6Up5C
	 r+HDiMXBGMToQ==
From: netdev-bot+sinfo@kernel.org
To: Suraj Gupta <suraj.gupta2@amd.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
 Michal Simek <michal.simek@amd.com>, Russell King <linux@armlinux.org.uk>,
 Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
 Daniel Borkmann <daniel@iogearbox.net>, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, git@amd.com
Subject: Re: [PATCH net v2 0/3] net: xilinx: axienet: Fix teardown after
 failed MDIO setup and open
Date: Thu, 17 Dec 2026 12:31:53 +0000
Message-ID: <179751071366.3303.5414947629185731155@kernel.org>
In-Reply-To: <20261217122704.3807004-1-suraj.gupta2@amd.com>
References: <20261217122704.3807004-1-suraj.gupta2@amd.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.

