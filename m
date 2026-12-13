Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A27606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 11:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jXwZG341;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ijL1LKKG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=; b=jXwZG341NiDcVa8puaRXZO3fPo
	CkFiZB92J95fYUbjjANuvGigQXgFNixuS3x6dIrY+DQq2X1vL5heLAWalqLJ+J7cCzJTyMvLtDqWQ
	lwYzFDJqgpw5klIXwSoxhZDOaFlZ5OTI2C/acmKy4/TTMiVoIv6NoNv3hgrhJCw/f0YwvGxJqvaFl
	j9fR5Q5iyvIOH7aTLRF9g+PybPqFMQPC3XLCMF6MG0oDBvD/GcLhBUSAuJx5dfISEL2SybNzA3o3M
	ti3pEzv/NkCbU3T1fD/iKbDHW9d97DkyA216G03sI3w8Qi8FmJcCTEVQOkYjqaqZ3eD56ZLJWvAKn
	xztgSuAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchok-00000004iiU-48xr;
	Sun, 13 Dec 2026 11:32:39 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchoj-00000004iiN-2h03
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 11:32:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B4A7460008;
	Sun, 13 Dec 2026 11:32:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3F6E1F00936;
	Sun, 13 Dec 2026 11:32:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797161556;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ijL1LKKGOT8VRJzeefwLEGv75jKe3oL8ZuNkbELQwd9HjoEbbBXG1uR3FQ+YaKQaF
	 0wG7ivMV/91Li9z+xEM8CnJA9cRrTYgQwr9OBb7n15aS8dT+NenPBEl7jp+UGv3A4F
	 /JG9E0K8f3oUykG+vyn6YuVuztz1HkMG5Y/f9oXxfd2YI/ypxNLItSFTY9shVVMyq/
	 alIv99/hMo3AcH99tEw7TfnAKs1Aclmvi8Qr+4LvEF8WsxKB6kI/zzN+t69b+uYQSk
	 a5Hoa6G1gLV//bmPrk80M/LPYcgSLCmmKpA35CElXk3S0CSFBkmaDa/tGjPI1ldtVW
	 hntpGG20Jph+g==
From: netdev-bot+sinfo@kernel.org
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, Arun Iyengar <aiyengar1990@gmail.com>,
 David Laight <david.laight.linux@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Subject: Re: [PATCH net v2 0/2] net: stmmac: Align DMA buffer sizes to 16 bytes
Date: Sun, 13 Dec 2026 11:32:35 +0000
Message-ID: <179716155522.3294.6822873796231973674@kernel.org>
In-Reply-To: <20261213112607.477267-1-wens@kernel.org>
References: <20261213112607.477267-1-wens@kernel.org>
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.

