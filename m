Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 953AB606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 04:49:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e5j72eZv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CPUclOaG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=; b=e5j72eZvWLP7VfvJOsNebV4H/a
	8HrwEI15S9iPaDtxNYNUTp1lisCaniAPcB3W6gP8eog3FZhYtUYEUZ8tKkCGuPBmOxx/n/IKv7dPU
	e+CNuv3mMy8O5AiToPY/ZjZsmG+eJ+TaaIHHS6mCH6otw+u6zhv0BsoKFxm3130nHO9BsXw9r+iWx
	Z2MPOnEocbpd5vaB8X3b01PozQG6x/wvw7W2pfs3ZL5Kydg3bZ/opUVr92ZS+0z99UEz81VqfHKsq
	e7KNBZ3YXQA27mbiCejHxXgV0voxab/YKb9oP1FwcMnADUH7cS3hzl4oXYakKpwC8s9TQ8kOM8HY8
	FBlZNRoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgEHh-0000000COZI-0LTB;
	Wed, 23 Dec 2026 04:49:05 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgEHe-0000000COZ0-0vUg
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 04:49:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F12D6438C0;
	Wed, 23 Dec 2026 04:49:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FBF51F000D9;
	Wed, 23 Dec 2026 04:49:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798001341;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CPUclOaGr1o8TUzB/YqLxnCzMBS8RD8z9/sBp25ta/W1mm2y3+UKBclNtPbxZC7TQ
	 JS73ooqvijQu0v+oOJ7tVnwaPeojiAWtCiGxURkOsvQJmBlED3kv6vvOCYLZhJ5v5j
	 cs1wpaRTBxzEPmoTadHabQBCHmP7SxDlwzqPDQaQ7K/EzUsbcYjZohR5WgTgIQHQFk
	 5cfwA4rr9AWid5AL/dnwlQ5GNLmrm11jzYfsGTFb+cBZZZ86i0ZpPDkO5PzBURJizb
	 b1vSgo4S9+o35SZvW8QIsm673W1tEhrmV4dvJ4OJ3ZBfCfY+qFY33kfjjzlVGgJyO5
	 p4BZDhjC7fJHg==
From: netdev-bot+sinfo@kernel.org
To: Charlie Jenkins <charjenkins@tesla.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Sasha Levin <sashal@kernel.org>, Johan Alvarado <contact@c127.dev>,
 =?utf-8?q?Bj=C3=B6rn_T=C3=B6pel?= <bjorn@kernel.org>, netdev@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] net: stmmac: skip end-of-burst TX IC while the TX timer
 is pending
Date: Wed, 23 Dec 2026 04:49:00 +0000
Message-ID: <179800134056.3287.3766017603369644194@kernel.org>
In-Reply-To: <20261222-stmmac_burst-v1-1-c247e3500dd2@tesla.com>
References: <20261222-stmmac_burst-v1-1-c247e3500dd2@tesla.com>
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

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

