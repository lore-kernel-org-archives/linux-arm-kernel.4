Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18EF6606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 17:47:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t/E4uqm7;
	dkim=pass (2048-bit key, unprotected) header.d=c127.dev header.i=@c127.dev header.a=rsa-sha256 header.s=purelymail1 header.b=W2zipdp9;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=VhgFgnLS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8iQv9LqUHNOdB3HQwb/c4ZDWGxhzYfKNqouUwJWMiuM=; b=t/E4uqm7VGW0sxZtPCHMWHAJ3b
	556Iruy9MC4LyT4iNXlac45fjw6TvTcwI1t/XA2jR18hbHlxCUt67wyD4xRKDigf5JViAZRTQbAsJ
	fX+SymZwUq77u8tDtKJUvTuPzfL2dKQdMle/xnm9y7QYSMFMsNR6Dvk/6IhIkt3eYUM6F3K8cd20J
	3aHbjK8/g+Y5rFkFxbpNASV9cPLkbHtxGlyGEMnBDIIKKMjupQn6C1Do4o4ll5eq+wcMcRCRPHK5z
	fd5hAdY2OEMQL4hVAwCtCyl80BEP3HpSc8BRAFmZeq3JySuE6Ko0kWsW8awSISW2yaPC0rs+ONLbC
	tACwOGMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaGKj-00000003tjr-014R;
	Sun, 06 Dec 2026 17:47:34 +0000
Received: from sendmail.purelymail.com ([34.202.193.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaGKg-00000003tjF-3Pnn
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 17:47:32 +0000
DKIM-Signature: a=rsa-sha256; b=W2zipdp9e2JOS6AJangtaURy/bXOqOeD9UUvBzthGN+Yar9Ob4+ArbO56BcNtf6uasXbLkmIkDH2RJJtFzG+CK3+Ei9B410dYJrjpoFYOHcVjLAPi64nSNKO8eWCYO+13isz3MK+MN0C7ihivi+tageHQLyoK5yjQYxBcdw+1R42fogIlAY3iRzaDY3KtrGj/kSMhX93FwBoNfxPKBih3Gy4xJLAjumsWlqoYin0ySbya935J9U82AvNMOMBEuvLGRncyLpm6fY54bN2edbC8s/nWfzlKmAOVqaoko3879ajPTtqwf33TSMp9ZgmRTlZ7uFolQxS1R0S8/1VJaLM6g==; s=purelymail1; d=c127.dev; v=1; bh=8iQv9LqUHNOdB3HQwb/c4ZDWGxhzYfKNqouUwJWMiuM=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=VhgFgnLSJSr6Xr0aXW4Sg5czWsd8+k/g2RpGgLzqMOzGMHGyjTShZwRN1+9fehIN+5gpm8f0zSzVeOF5vBy7jkQP9UQCNntsRmEQa0fjD82IzqE4R+ElsHZfmqJZG1BnmL3Xi3BoMj2RcstiH0WNSrAO62zPdoDQ/2ImFDEKV74VZuTWZjFpw80/gZGqbJWyBK8vMRzlLr15mJF2tnfLXvXj9I+HNdbze8xADqyNqFuDK01DrzAI28dG+7kOjbDEs+wIZJX56WCkyR7f+sEUTCk1YxP0zzWv6m6TSWJ4iGOZdyNVjmNW0KGNq+jowYY/pLyXcCbvvANVnedr+bhA8Q==; s=purelymail1; d=purelymail.com; v=1; bh=8iQv9LqUHNOdB3HQwb/c4ZDWGxhzYfKNqouUwJWMiuM=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1017243:43747:null:purelymail
X-Pm-Original-To: linux-arm-kernel@lists.infradead.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 194611009;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sun, 06 Dec 2026 17:46:58 +0000 (UTC)
From: Johan Alvarado <contact@c127.dev>
To: netdev-bot+sashiko@kernel.org
Cc: kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	davem@davemloft.net,
	andrew+netdev@lunn.ch,
	maxime.chevallier@bootlin.com,
	me@ziyao.cc,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	zhangfeionline@gmail.com
Subject: Re: [PATCH net-next 3/3] net: stmmac: motorcomm: mask the MSI vector during NAPI
Date: Sun,  6 Dec 2026 12:46:50 -0500
Message-ID: <20261206174651.210536-2-contact@c127.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179650307775.3148.9488581232461008381@kernel.org>
References: <20261204203130.287919-4-contact@c127.dev> <179650307775.3148.9488581232461008381@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_094730_957032_7D78373A 
X-CRM114-Status: UNSURE (   9.19  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Can small-packet TX regress on single-MSI systems?

No. With a single MSI, 64-byte UDP TX was 71.9-78.9 kpps before and
76.4-78.9 kpps with the series (5 interleaved runs). v2 adds the row to
the single-MSI table and keeps INT_MODERATION at 0 with a single MSI.

> Does the vector mask depend on the IRQ core replaying an interrupt
> that arrives while the vector is disabled?
[...]
> This is related to the stmmac_tx_timer() comment above, but the
> outcome is worse. Can TIE end up cleared for good once the vector mask
> is in use?

Both fixed in v2, see my reply to 2/3.

> Does this cover every NAPI scheduler that masks the DMA channel
> interrupt?

Only stmmac_tx_timer() and the shared interrupt mask the DMA channel
interrupt when they schedule NAPI. The shared interrupt never uses the
vector mask.

> Could this account for the remaining "TX poll gaps per run ... 14-298"
> in the after column?

> With MULTI_MSI_EN and NAPI_MASK_MSI_VEC both set, could stmmac_tx_timer()
> call stmmac_napi_mask_irq(priv, chan, DMA_DIR_TX) instead?

No. With stmmac_tx_timer() using the vector mask, the gaps per run were
8-291, and 7-291 with the DMA mask (5 interleaved runs each). 64-byte
UDP TX and ping did not change. v2 keeps the DMA mask in
stmmac_tx_timer() and leaves TIE alone while the TX vector is masked.

Best regards,
Johan

