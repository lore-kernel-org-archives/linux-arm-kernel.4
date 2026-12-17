Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E85606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 19:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4ipzxoIR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hN/3FKqK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=g3oAmxPsdYYCkFKEXbS/XLX2KacFNMdjw8UKtuBnbVI=; b=4ipzxoIRLIxDAZ
	9uhtOrVf3K/vypPrlgVU7C4jcd0ULU4J+bElqK/fufiK0LpUc8tn84URVy6bGz6g+eZ1pOFGhF7cS
	cATriLg4p1692gs/Wo8GUtrystBwachmXWnVdqJFdwkAeO6J9cKUHbf+IveHeuIyd9OkLkEBtNzb1
	rbPVFrOJwcvEV/XMZ3+RHF3kz3ykcLSOfn3jqSpG6gIukvocifOGcC9zRNvPR4rbD08FFuRzZ35wx
	6N92DcYTuE1E5dikr1WOZl5lTpG+Ww5ADwRpsKlYJ/mfPvdiKIWn74gwK+IeuOw2l/snNmLhzddK5
	yYjK7Y3RYiE+8EOVu5cw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHCl-00000000GVW-01Un;
	Thu, 17 Dec 2026 19:31:55 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHCk-00000000GVL-1q5J
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 19:31:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B7E65620DE;
	Thu, 17 Dec 2026 19:31:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0BF01F000DA;
	Thu, 17 Dec 2026 19:31:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535913;
	bh=g3oAmxPsdYYCkFKEXbS/XLX2KacFNMdjw8UKtuBnbVI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=hN/3FKqKSs7STrN09cRbfSsHSt+KvJgSvPfpXJjoyXIx1i08Ifb6O/o5fgw9RVW5X
	 TicDJFlOiQrlTBSPViu7GAic1WYeZjVau3xO4Ly2vaLUYXDTXJ6aAer4Dkwqs39emt
	 U5RnPRImeBUtBROE2ma69NtrE+SOMhIFC3E9BqelTOKMDK5JpSxUkUGgiuUlcIeiD9
	 EzBarQPcuvo7gDiXdbxjUNxnpvcyo0mWCTldWRCLzKmv802/uCj4jsda9k6Gi8XDRe
	 3jymGEsIABrinA3hIugsWt9oks2/rFzZ1ESPvYRdjwHlAKFxN6CCdskYAqbqO7Y1qz
	 L4O6DC8LanjAQ==
Date: Thu, 17 Dec 2026 11:31:52 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Luke Dashjr <luke@dashjr.org>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon
 Horman <horms@kernel.org>, Breno Leitao <leitao@debian.org>, Gustavo Luiz
 Duarte <gustavold@gmail.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH net 1/1] net: stmmac: use plain TX queue lock in the
 NAPI poll
Message-ID: <20261217113152.1f664bc3@kernel.org>
In-Reply-To: <50dd925f-88ad-4ee7-9171-9c77fe42c6b4@dashjr.org>
References: <4083b9a1-a447-4dde-a377-4aafd41bd182@dashjr.org>
	<50dd925f-88ad-4ee7-9171-9c77fe42c6b4@dashjr.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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

On Wed, 2 Dec 2026 19:03:53 -0500 Luke Dashjr wrote:
> Subject: [PATCH net 1/1] net: stmmac: use plain TX queue lock in the NAPI poll

FTR this doesn't apply.

