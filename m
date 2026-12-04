Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93D7B606A333
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 12:38:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y8LM3h2b;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NucSqN0u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=; b=y8LM3h2buUDqUuXzYAcodYhpdv
	4X4kd/rYJhjNVe+C3ZsP0Z8yL022SUIwh5wlhWXBdWsac0nxKLT14jc8akK6WVB6C9IJ5BVocdIe2
	gP03yiJ1mDE2eU8KyOwRTGOv82g8svF4JX/b51A8GKez9SZ+o5DhuL0YpPwN5An9+Iyi3fYyz1ggQ
	kYZ5ffI5HFsOnItVwISZd2maGUzb3NiE6O+F+DiZYz0ItSxP7jNpRGmU7CddwAa/20se++s/MxVcO
	NTs+DnCZtPv+C/j+t5b12IlmJWz1qUagjqIxmJ9UvVxlCV/OGTAB/8XDMU6C2eZxmISEhmHuzxX2x
	DHbxGCvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSXq-00000000IjG-2Crq;
	Fri, 04 Dec 2026 12:37:46 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSXP-00000000Ico-1EsJ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 12:37:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DAFCF40B37;
	Fri,  4 Dec 2026 12:37:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DC951F00931;
	Fri,  4 Dec 2026 12:37:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796387838;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NucSqN0urodGpDD9YkPdfSla3itLxkRAGVJ2tGKUYbeX6U8gfCK4ivpBOgOvb+sLF
	 jdzHGLpTosFwmXyK+/MHm9RCa2M74btMa4m0c4SZGYFBDDVpSB38XhBwMIYcr0iG9V
	 EC9V9DUbrx5rwipfjyg0tjs8qJaGa2gAyPC2+Qs+s4V1joKZNtCtTiK1KyCBaBUL6z
	 s8e9PIByP/Loehm2BxGLEal6qZYfiBpeAqleSPKeDzDbC/Pzzw+ireH6/FxdSPmsbH
	 bbQMqv9dF4pBwKxUDEMz4uvqgIWxgEKELpzaqlszbhv6qxnEkQZpBa1YgIcglaE7if
	 uDd8DcJ1hxeOg==
From: netdev-bot+sinfo@kernel.org
To: Daniel Machon <daniel.machon@microchip.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Steen Hegelund <Steen.Hegelund@microchip.com>, UNGLinuxDriver@microchip.com,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Kees Cook <kees+treewide@kernel.org>
Subject: Re: [PATCH net-next] net: sparx5/lan969x: hold mact_lock while using
 a MAC table entry
Date: Fri, 04 Dec 2026 12:37:17 +0000
Message-ID: <179638783768.3305.5743915267181279892@kernel.org>
In-Reply-To: <20261204-sparx5-mact-entry-lock-v1-1-2a438292ba56@microchip.com>
References: <20261204-sparx5-mact-entry-lock-v1-1-2a438292ba56@microchip.com>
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

