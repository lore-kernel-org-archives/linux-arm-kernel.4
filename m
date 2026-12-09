Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBD33606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 12:13:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S0qCjNGs;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLBXxlBF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=; b=S0qCjNGsKYPm4RqF8JT4C0lmCF
	YDB7IUNw7B2w3wdfoz4Id34tyRKPeCQwtq97AFV1mQVGa40t9073+NaE7QBeuNN/OUAC4onv/W/ko
	7uXXLOZQ2Uhum2nwBjKpqGSlkixeGGGmc9aJQ3ftvf4TnJG7km4rO5t/DBPkncYKANbkCo1f8VlEl
	LnenO4rlWOl26erfgXNrqtzYG+hKNWGo1IKhQpVeegylqM5B/aNeqxw6O29coj/rqUQi1wJ3XLFRH
	KEs1hmaA12ZlMQIJOE+D6WBMDDhXR6qAO+uy9baTJVipFZvnZG/6oAUB8D1dIGVu52mix9C8hGQvQ
	wfGWZ5iA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGY3-0000000BxVh-053w;
	Wed, 09 Dec 2026 12:13:27 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGY1-0000000BxVa-43kk
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 12:13:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9E6AF43CD2;
	Wed,  9 Dec 2026 12:13:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8A891F0092B;
	Wed,  9 Dec 2026 12:13:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796818405;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QLBXxlBFolfv7zPk7ANtHepHIfM/EQq8D3IwWS0P+m8zxwW7Lj4EniupR44sOB5BU
	 w4rFjF2pCANFVAd9mlTd68pEzH3Fjuxfeu0PwtYnhXxijQeMY8jHJKCWo5T4lXuvF6
	 lLQczpvMQoAC8Fuv4tArBwnspho3bgcQ8k6T30VgmZ4rQ7Ioso4dLwRiPA99AERrk5
	 TB2J+Eom+WZV6isf/9modo/CTSr8bO4ZfjvNxJ6QxCGi450VkE0SZeH3yr0De6XMOG
	 pxaxU7lohe4HXc5Dlq+vfIu1GRfrx7dil+scltj6i8RavaaBh+E4yVXX9/4AjXiISl
	 eMSsssPOa/MOw==
From: netdev-bot+sinfo@kernel.org
To: James Clark <jjc@jclark.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Zxyan Zhu <zxyan0222@gmail.com>, Rohan G Thomas <rohan.g.thomas@altera.com>,
 Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next] net: stmmac: dwmac-socfpga: complete
 cross-timestamp on ATSNS
Date: Wed, 09 Dec 2026 12:13:24 +0000
Message-ID: <179681840417.3307.17961277355622656919@kernel.org>
In-Reply-To: <20261209121054.695949-1-jjc@jclark.com>
References: <20261209121054.695949-1-jjc@jclark.com>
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

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.

