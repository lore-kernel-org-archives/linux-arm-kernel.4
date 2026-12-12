Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEF23606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 20:02:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TqOaX7EP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=owQgZJl/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=baqNrBxKzjRgczxH8bn/oXAlywYUmSieEcOTYP5ffqU=; b=TqOaX7EP75sQIO
	wbUuPoVIYc1Y61wgBWKXkIvbDQp8IfN4kxyDMGDjAbOlw0zbgjgd4FIgP4t4k/sx1omhLHWI7Cc41
	th1AFs3d6a9T90EXU29gMdLBm7XHTPm7qrk6PaFVNWyVu5X9GYO8pmYU3et3bxB5OHNn7/r9mv2MF
	LhS4byXjcV2wxbNDICZPPBhBtpisDK0BC0fNpxSlSFunDqQ9dQpsCEiRLIxZOG7m6N/4jVPDWyMXt
	VBBfVnY7pgS6MnPT2AhC8XpJgkVq2mz/IEam1Hr3lfzyOtcC8MoHVqhb3wRoul17/M/E9IOWErMAg
	aXYiqZ5SEmhBBR2rYm3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcTIf-00000003ZiX-1sAp;
	Sat, 12 Dec 2026 20:02:33 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcTId-00000003ZiP-3qy2
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 20:02:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7C55645358;
	Sat, 12 Dec 2026 20:02:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DE7F1F0156A;
	Sat, 12 Dec 2026 20:02:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797105751;
	bh=baqNrBxKzjRgczxH8bn/oXAlywYUmSieEcOTYP5ffqU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=owQgZJl//P3ATfxhE3jrsAbzi0mestJL+7qHg98Nm4oO+ROG6ftRtkXDVXHhshiAQ
	 DKeKi4NlGwJbeVC9MBuYxLkBdZbc/7rlEcJKZmyU4ut0I6tkh/lSVSY29svS6Ti0c/
	 8O4VbjjEJGaYdNEYRDDffak5qNiu6J/cLKMo3Ox1TBUF/L4mjI2UU1UX0oZNKEM5ob
	 7GnihY5NYSg5eptjN3udsHcrsVx5kUgj+M7GZGt5EprK0PTwfmSLcZoc4djmYbwYpV
	 asv5Of6vPwsS8DYaNU8SlOQmaa6GNCoDfK2d4BpwgXBwi1w1Hk0xxAkgyjt+tvnDQq
	 lR8p62LwgrRbw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Cristian Marussi <cristian.marussi@arm.com>,
	arm-scmi@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.1.y] firmware: arm_scmi: Roll back partial protocol table registration
Date: Sat, 12 Dec 2026 15:02:03 -0500
Message-ID: <2026-12-12-1-daily-reply-0019@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212-scmi-61-v1-1-554a2aa1fa3f@certik.com>
References: <20261212-scmi-61-v1-1-554a2aa1fa3f@certik.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [PATCH 6.1.y] firmware: arm_scmi: Roll back partial protocol table registration
>
> commit 2224b622260ba590ab56ea1585d6bf7610be25b2 upstream.

Queued for 6.1, thanks.

-- 
Thanks,
Sasha

