Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99199606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 18:22:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TAjiij0k;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ld7oO8lR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZXPEsCnPsjzbptktEWD3Apauk1CspPPT0vnOJS3O/o4=; b=TAjiij0kHBFDUQgLrla7P7LnM+
	INzVhq6NH5QOWYQwe331B0b4TsgdtJ0NwmTZnHv9dAkzpubUQw5VCwnMZL2XH2/8bapP4x+T2J4YX
	8lT5nXxuweL1Pb0K7BZeR9JRL+6kqP+cVCipl88cTU8S68Vc0CNWO3ZsGii2/hmKWKAiLcZwVh+Ru
	u9Yfv0WmrBXoXqMXimyTxsK+rGQMK8g/rJFaPYT6L+ktEPs9t8K6vM8mAcbcEPxsBUoj4DrJW35U4
	DHVCtRLSSADmtpkXURexwiI6Y2aYwlIlbrTjafCMG/O5E6tdix7ty6vY3ak3ccqD7e/UzAI55XykW
	Z7nJdg3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjKn2-00000000PS3-2ynn;
	Thu, 31 Dec 2026 18:22:16 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjKn1-00000000PRx-2AMq
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 18:22:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 01279402E5;
	Thu, 31 Dec 2026 18:22:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 336D61F000C4;
	Thu, 31 Dec 2026 18:22:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798741334;
	bh=ZXPEsCnPsjzbptktEWD3Apauk1CspPPT0vnOJS3O/o4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ld7oO8lRdcBKLCZUjxCkH3/6JjDuAUxV5F7zk+ZqocP0l49IuESizQ7jqp4BREkpd
	 W2raH5MaBT0n5eCGJ9+urUGbDXNFGXS/K+dltg4tAI9OrFSy/502FfaZsJHw27QI55
	 14fvy/xUYSvy4ZQL9jIoas3bi+aGdp9Rr7zGo9YllT4BPZQGVoXJAuiT17NdBDBOkw
	 22l0Gxi1YXVTyVSDv81Td32BARO5Z5FW/AbgfCdqllI8tQWwZwvkvGBD+MzIXIhJO2
	 aWAKGCyoh/PmAGk0E1h7YQqT28k6V+RMjMO/wqnk4Ei5FpH1XedjLT+0YuELg97DF2
	 TATxuUIsc0qKw==
Date: Thu, 31 Dec 2026 18:22:12 +0000
From: Sudeep Holla <sudeep.holla@kernel.org>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: linux-arm-kernel@lists.infradead.org,
	Sudeep Holla <sudeep.holla@kernel.org>
Subject: Re: [PATCH 2/2] firmware: arm_ffa: Complete notification setup
 before enabling IRQs
Message-ID: <20261231-blazing-dalmatian-of-merriment-d6906b@sudeepholla>
References: <20261230063822.1166374-1-jiangtianfeng@linux.alibaba.com>
 <20261230063822.1166374-2-jiangtianfeng@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261230063822.1166374-2-jiangtianfeng@linux.alibaba.com>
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 02:38:22PM +0800, Jiangtian Feng wrote:
> ffa_init_pcpu_irq() registers cpuhp callbacks before the notifier hash and
> lock are initialized and before partition setup. Since cpuhp_setup_state()
> invokes the startup callback for online CPUs, an SRI or NPI can queue work
> that accesses this state before it is ready.
> 
> Keep request and workqueue initialization in ffa_init_pcpu_irq(), but move
> cpuhp registration to ffa_pcpu_irq_start() after partition and host setup.
> Ensure both an enumerated host and a synthetic host have the internal
> scheduling callback registered before enabling the IRQs.
> 
> If cpuhp registration fails, unregister the partitions so clients can
> relinquish their callbacks, disable and clean up notifications, then
> rebuild the partitions with notifications disabled. Clear notif_enabled
> before core notification cleanup to block new callback registrations. This
> preserves the remaining FF-A functionality without leaving clients waiting
> for IRQs that cannot be delivered.
> 
> Fixes: 1b6bf41b7a65 ("firmware: arm_ffa: Add notification handling mechanism")
> Fixes: 6f47023f7a52 ("firmware: arm_ffa: Setup the partitions after the notification initialisation")
> Fixes: be61da938576 ("firmware: arm_ffa: Allow multiple UUIDs per partition to register SRI callback")
> Qoder, an AI coding assistant, helped analyze the initialization race and
> prepare and validate the fix.
> 

These couple of patches and the other 32-bit mode setting fix indicate some
reordering needed to fix the core race conditions. I need to think.

-- 
Regards,
Sudeep

