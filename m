Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6423E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 17:53:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EkL28VHz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrVWz7lb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=; b=EkL28VHzeib1gtKDP1RRLWd7RZ
	wG/iScvmERhAz1QM3JOyJF+dcwNl9OPfBWL8JzngSlkVJOazmS8UEqkK5Q/GHricys3+z5V9NcrbV
	fKOEmXmsJ/XcJmPCWZDsVze+qjfdBuWBhwmLEt6fx4d2mK6AzDr5dfkLoVEeXQyDMJxRwuRvA7Y50
	w3MEDUDtzKGWsK3ZdyLsZB7o2EypJoF4kSMIdLI484wdEkqTQ8jkRni+j5aqMUVgK5mRsWT5xuAEr
	XtminfiUb0EjmeBFLUz2X7BUZs3c2Vcj21bRAJmE9CDGNwZWPGiBsoroT2ENaMsS8NJ7Bl0M7SyHq
	brQOgLjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLrR-0000000CuiW-0OjP;
	Wed, 09 Dec 2026 17:53:49 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLrP-0000000CuiI-0w6B
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 17:53:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4AC21611E2;
	Wed,  9 Dec 2026 17:53:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34DEE1F0092B;
	Wed,  9 Dec 2026 17:53:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796838826;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TrVWz7lb1s6qLzA4LiMpbpJMGHcwPQ3Jit6hrfrTJsRIofaFaWrgpPFYxlqpMGaJN
	 tYs/DoGbmFtWZe+w8paH4KwCwfMZRMYJBZRoQ/N3zDdjN12p0N0oUKANwNzRE6iIya
	 LHPOz3YlHMpCqYFGjzGp7jEHCPtP0JrRrtOhZtvghuhPtuPgEljYZCb2rlCaKIXyCA
	 RhikO99ZcxWytEYOQDpiJI5SyRe+k8ISaAACUfFOQXqcIUwT9gElRY6SgaIKUsUUvs
	 mwdnh+uX2ri5sIY2teKFMzHHbs9ETxHFyjFYnS2Dkh+ZD8WFjVpIJp9kkTwhngmlZe
	 +Ysa5x5pCxoEw==
From: netdev-bot+sinfo@kernel.org
To: Suraj Gupta <suraj.gupta2@amd.com>
Cc: netdev@vger.kernel.org, kuba@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch,
 radhey.shyam.pandey@amd.com, michal.simek@amd.com, linux@armlinux.org.uk,
 linux-arm-kernel@lists.infradead.org, shubhrajyoti.datta@amd.com,
 daniel@iogearbox.net, andybnac@gmail.com, git@amd.com
Subject: Re: [PATCH net 0/4] net: xilinx: axienet: Fix teardown after failed
 MDIO setup and open
Date: Wed, 09 Dec 2026 17:53:44 +0000
Message-ID: <179683882472.3307.5028609831300828627@kernel.org>
In-Reply-To: <20261209174554.547951-1-suraj.gupta2@amd.com>
References: <20261209174554.547951-1-suraj.gupta2@amd.com>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

