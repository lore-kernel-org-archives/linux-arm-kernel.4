Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 386DA606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 22:44:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hp9dHLYU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7m9EcJl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TJsA/f6P9c4ZNnHzkX18KWOOcbrz8IODOpuc1utzDZg=; b=hp9dHLYUbv9XlS
	8bgq7u/Yaj1NysrpXFrwB7KMQbGTpIRnQ4ZPBecf+RhlDmQ84GZCNYADx3ZNLBf0mh3tCZX2jhAyH
	0E05zc48TuD14+RcXqtGvh9WrlD7QKWK+bfe+QcmBhxbQ/AKn4wC7zC4AHdvCFMTHEaaXJiH1rvCn
	k1L3TtzXaCYfl0KemXuf7JwYx2u5gv33SBX6O+tsCBHJmIhXM3UzwtaiG1VbrCFZOLI0t+cPOFR2m
	q6yFSq8KsRLp0HpjOTGTVBqhj6bZ2bfDyTIVlAK9UShAHiULTvgCe8fQr2UR/a4BMT7FMPEwWiB8U
	W/78bO4w4DAmCv/HNThw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg8aY-0000000BkVA-2yNT;
	Tue, 22 Dec 2026 22:44:10 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg8aX-0000000BkUj-0ldJ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 22:44:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E788B60D27;
	Tue, 22 Dec 2026 22:44:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 163D81F000D9;
	Tue, 22 Dec 2026 22:44:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797979447;
	bh=TJsA/f6P9c4ZNnHzkX18KWOOcbrz8IODOpuc1utzDZg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=E7m9EcJlyhQ+2j7c3dlx4MbYQcbdjQ3z9tSKm09/f1cE6WMDQfRgSQZlhiZYbiTNr
	 VqmioiX3uL/NyhYGGT7DI02borCgHlp1aaMmkJ6Q1U3k5BHLdG3tBxIvGWfjLUvcxY
	 OILy1GxbimCnx5JG1RYGrw+KLdjBGHk7iAmrbGRucjxsAHwDeQaMfV9Np0OSJ0K7Yc
	 njb98Rz/e1aSLkRUBYo9+bRhZa4FtH39DDzCSPfbcvzT7h2jklPGI0i9xaIpCQRaEU
	 pEimYdBR+sYant3MgNVCpLlXWjB6ppyujk46uTjQzaRWj8SY23D0/flSS9vsmnlHWO
	 CDieBTeZ0CeRQ==
Date: Tue, 22 Dec 2026 14:44:06 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev-bot+sinfo@kernel.org, Maxime Chevallier
 <maxime.chevallier@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Maxime Coquelin
 <mcoquelin.stm32@gmail.com>, Alexandre Torgue
 <alexandre.torgue@foss.st.com>, Alexei Starovoitov <ast@kernel.org>, Daniel
 Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev
 <sdf@fomichev.me>, Ong Boon Leong <boon.leong.ong@intel.com>,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 bpf@vger.kernel.org
Subject: Re: [PATCH net v3] net: stmmac: bound XDP TX buffers to the
 descriptor length limits
Message-ID: <20261222144406.278e8e8c@kernel.org>
In-Reply-To: <ayEEX-6Dr-4Mw2F_@lore-desk>
References: <20261215-stmmac_xdp_tx_unmap_fix-v3-1-31bc456967ff@oss.qualcomm.com>
	<179732471391.3294.17878501813801075374@kernel.org>
	<ayEEX-6Dr-4Mw2F_@lore-desk>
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 10:11:59 +0100 Lorenzo Bianconi wrote:
> >  - Whether the issue was actually triggered, or is only theoretical
> >    (e.g. found by LLM and not proven at runtime). If it was triggered
> >    please include the symptoms, like the stack trace or kernel messages.  
> 
> This is a real issue reported by sashiko

You're not really answering the question.

The patch no longer applies
-- 
pw-bot: cr

