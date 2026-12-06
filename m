Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 167E8606A321
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 17:47:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GQrc8pPo;
	dkim=pass (2048-bit key, unprotected) header.d=c127.dev header.i=@c127.dev header.a=rsa-sha256 header.s=purelymail1 header.b=fsm9gttY;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=MBWRrJts
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=X0PKLvQrW7c6mqXn7mdABE7bUktKUp1tfUJqWPMHPBk=; b=GQrc8pPoQ/ITf8ZQiSk+/6RQ6Z
	qySE29wLJLnOgUol0sDSejm9NxGV9KL58uSsZDYxiFjhWqS7lieaAckX04xyM4OeaS37m7dRQzhN9
	k3YtKUkrDHEtJa5+UB1Vrz5Hu9CE7PBLsrZ33zw8zMGMm6IubDbAj4+0jhYlP8869qrgOkfDOG6hF
	e+vDgJIi62iD4R7PT0PEptB2q6y2t4Vun2dzaPhHfaQaQTsYRP9IU94tjqtLF6GzMpIjLHdgJeFlW
	grKJ11Te3lSAp9IARdVRh8ivasGRMh/vNCrOX6ninM5Qt3PzHAFeBJyVx1nnlmahVIs0zlB9s2Q5/
	+9pf7h8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaGKm-00000003tkH-0VF1;
	Sun, 06 Dec 2026 17:47:36 +0000
Received: from sendmail.purelymail.com ([34.202.193.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaGKg-00000003tjG-3PlS
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 17:47:32 +0000
DKIM-Signature: a=rsa-sha256; b=fsm9gttYhtjWyTboiU+Q0t69rzNxQOng3cdKyCHimWDf1zq7a157vhnttMRJU3ED89t5+lVwLEg5OoVD2cT1F9BRHy5aXF4LGQl3pVjO+8kAyc5EwlgXh84Ah7BDiLHv8UgywYcZyk0V+xij02PDZrurmT17wGvoB/xQiBA+eZPGbozDrWotMrMDO3qYT36oicX+WpzPEmvFzJBDsGj/OSaQb/p6NdOfKBGLN+qAGt5VW6GfVnHIQVt/QEhKPpQ0Bdqhmp+TxqtS06XQopNHpR/cANPIeYg8r8LSV4DHdUr0wnsuSEo3qJY5vHwRgRO3+fr9cBB6W1c7usBrSgps/A==; s=purelymail1; d=c127.dev; v=1; bh=X0PKLvQrW7c6mqXn7mdABE7bUktKUp1tfUJqWPMHPBk=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=MBWRrJtsj+ogjfONBaHonUKIciGdtVzy2e57mXYEzIjHMloBz/5NZyuhCJtLUF8dZn6b7YxAT2f4dicKZqM5Q3FG2AbY71B4NdbmRgAoqFy5vgK11P9qe6NuZW8BRN3va0G9DEIzImTxwbhJcNvqjGT82C4rH0lX6VA8ND+3N3F8qtnU+O4W4dp11Eo0MYFqj0dhgVNqOPc8Jz4z73rowAjFddJhYfoF7Ow2nNrcYZ6VrdaibwtArWBKKu5NgAGDcArIc0u+bcIukWDCCLrgB1a5u476B7BQEdZ3yT5rZMIzWoRKzOmpkGpogTU6yUiDJwNdLYJAMJp/JBqHbns7DA==; s=purelymail1; d=purelymail.com; v=1; bh=X0PKLvQrW7c6mqXn7mdABE7bUktKUp1tfUJqWPMHPBk=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1017243:43747:null:purelymail
X-Pm-Original-To: linux-arm-kernel@lists.infradead.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1849589868;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sun, 06 Dec 2026 17:46:56 +0000 (UTC)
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
Subject: Re: [PATCH net-next 2/3] net: stmmac: add an opt-in MSI vector mask for NAPI
Date: Sun,  6 Dec 2026 12:46:49 -0500
Message-ID: <20261206174651.210536-1-contact@c127.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179650307649.3148.17022466268731706828@kernel.org>
References: <20261204203130.287919-3-contact@c127.dev> <179650307649.3148.17022466268731706828@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_094730_957392_A52E3A2D 
X-CRM114-Status: UNSURE (   8.08  )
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

> What happens here on architectures that provide neither irq_retrigger nor
> CONFIG_HARDIRQS_SW_RESEND?

The event is lost, as you describe. In v2, dwmac-motorcomm sets the flag
only with CONFIG_HARDIRQS_SW_RESEND. Without it, the glue keeps the DMA
mask and INT_MODERATION at 200 us on MSI-X, as today.

> Can a completing TX poll leave DMA_CHAN_INTR_ENA.TIE cleared here?

Yes, the code allows it. On the board, with napi_defer_hard_irqs and
gro_flush_timeout set, I could not trigger it. TIE was set and TX
interrupts arrived after each run. In v2, stmmac_tx_timer() does not
mask TIE while the TX vector is masked.

> This is a pre-existing issue, but is there a napi_disable()/napi_enable()
> path that never reaches stmmac_start_chan_irq()?

With the DMA mask, stmmac_setup_tc_block_cb() leaves RIE cleared the
same way. It is not introduced by this series. v2 limits the
napi_disable() note to open, resume and XSK pool changes.

pw-bot: cr

Best regards,
Johan

