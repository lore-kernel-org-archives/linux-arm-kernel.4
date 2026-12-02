Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D10AA606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 17:09:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fQReN0Yc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nlOpTIgh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=; b=fQReN0YcaJIUwQhHj1tJIdtc/6
	UKVVOXdAmiWt6w7rg22pOg6rfhVdvC9NRc7fqLu0ykgJq5H8JDMNmWACSq75WI1CEZwSFguw8BdWS
	HvzWqrFOMWGkutsINXoS/yS99TOPdhQ86EAsi4wyrUMyUca7CzHLcF+19v32XprGhJhWjMDjgZdF5
	YiQnysfaomMvsWZS2owPfIhhh7l1bOqCK5v+aP8tB2EYmdq9FziBMxwH7C5MB3P6ZAneIM8SQ3iTM
	7C6GpXOh1gbfc5is5d85XSRVbBtmDjbEq43GNmRnTfLU8Wl0LkDycJ739LcsZqFsaFpXyCeiC/1Xr
	36Y47F9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnp5-0000000CJpr-38P8;
	Wed, 02 Dec 2026 17:08:51 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnp4-0000000CJpj-2cyL
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 17:08:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 038A94409E;
	Wed,  2 Dec 2026 17:08:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16AB81F00896;
	Wed,  2 Dec 2026 17:08:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796231329;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nlOpTIgh4tjjhZDFzdEOvsaqS5WzsqF+yzhlmLNuF1zH+MthmfjmT7lCgU+pxFAbW
	 XxfNHdM34Th9ZUwM64PMEE0vQCN6u2iIGHSqbZFz/2W7S78fta7cy02FV7z/hRFp7P
	 sg8HDLY2xeNV4sBpMQ+aNlalfrJscqAMPxyx2mwTdKmARV/QGLlMuGeFgCjM4kj+jw
	 GNZegWR/weK1stxx1pau5YLMYRbGOXy10lu5B2FL1HLo29VZWq6SIRew4SQ8PTudt1
	 Ou1aMlGq4WEOWfcuIFJCCbdL5ID8NnXeQ7GSm+lKLx2eFg8Lo9Ts18zwIEtW5FOm/9
	 MP+IlVog4UTbQ==
From: netdev-bot+sinfo@kernel.org
To: Savvas Etairidis <setairidis@gmail.com>
Cc: netdev@vger.kernel.org, Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, saet@hms.se,
 Andre Pribil <andpr@hms.se>, Bela Scholtes <besc@hms.se>,
 Michail Georgios Etairidis <miet@hms.se>
Subject: Re: [PATCH net] net: stmmac: hold the MDIO bus lock during the MAC soft reset
Date: Wed, 02 Dec 2026 17:08:48 +0000
Message-ID: <179623132864.3305.11683167786055454986@kernel.org>
In-Reply-To: <20261202170439.2911343-1-setairidis@gmail.com>
References: <20261202170439.2911343-1-setairidis@gmail.com>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

