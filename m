Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A43A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 19:06:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sPWUTpbJ;
	dkim=pass (2048-bit key, unprotected) header.d=c127.dev header.i=@c127.dev header.a=rsa-sha256 header.s=purelymail2 header.b=nh5qnszm;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=BuDjzIfu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0eAReDFvu4FrqlWW4Hg6iEXI5M8rxfQhko/vaMTxXP8=; b=sPWUTpbJ5Ej/bPtIpuPGJjW0Qs
	1wc3/4PWx7xLYKdVoeSixyTWneKeJYh/1N6YonfhPc5Q6aU4MPKFFW97KoH3qPLS5+NjW9Y6v1wsV
	zaill3PhMKsx4HsNhL0OXV5LdYMb5E37Y5HOkQ/NGQw29PGx9seP/BfTTYT95ainbN0GHZvRaVO1A
	ygxcJbVwLNzwLZbaKDxjS1pLjUlax3cGsNmt4QPmUayTilN0LiAd0mWuM5wQ4ysaheZfwy5TF+oFJ
	tnVQm9Gpp5HVhZmJjj9cn83usbktvjjeIPuH+owVM2/G0ZWzpJuC/HBokjMsjf0hDyPD1DNawBVmT
	5smkYyoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcotJ-00000005awG-1Yfj;
	Sun, 13 Dec 2026 19:05:49 +0000
Received: from sendmail.purelymail.com ([34.202.193.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcotH-00000005avY-0fMU
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 19:05:48 +0000
DKIM-Signature: a=rsa-sha256; b=nh5qnszmSl2cjhPXeDSIUl/J/Z/dxPQkQMo1QHOpnt8dJwG1cgBac5yR/jKTBbrkkvYGyP8UdK++bZMfrSn70T1SnMI4eD9mkpVMR7YU0O9faVDXvBFp4xxIj0k7YY/7+sQd36WTtAyWGqs3x0UXPeSZstkdvQy9FN8G2mad0NWOFEXL85ZBrcs4bU4OZ3Qrx1z2siB37KDgjjmtFdxodDZOBNAxR1CjCYHDPwzbLQ49V+VsiSTfAc+Jvrd5T5B/81o8BxID3ksRhGZm6IMchxj2KJ/MSEZoW2WPraX/LzZWeuhUWFnx84zIJHTDaRvXEkv5UEyIDfUlW5UtNd3FdQ==; s=purelymail2; d=c127.dev; v=1; bh=0eAReDFvu4FrqlWW4Hg6iEXI5M8rxfQhko/vaMTxXP8=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=BuDjzIfuVp8xCbCQyCQzOJpzXVVC0YTr56C4EqR1NA27cahm3/0guYJERawNmMEfEY9wIIm7G04HSSJvhC6dcjyX+sKrw8ZFXJf9k2gnMZdaFEJfb8gTSMV36KbhSYpS6/aEYHBF20FOU17TkJBBLu6zsnfzux52tG9/OrJ3YKrNmgMi3o49oDx1SKP/ZFxE2wLMBUyDzSs/y/3lU6yE9yd7XCfb7c/sicL1sZJ3yz9XgUzD7kQo33WK4cd0sNMlIfdoYAr4A8ZaYWwoIOyCw78bBCghebh0on9S+44jLap3JOGJ0IL6QTFkQXSLIF0sG9Mnj6ZsRGaBnQI6BWfMzA==; s=purelymail2; d=purelymail.com; v=1; bh=0eAReDFvu4FrqlWW4Hg6iEXI5M8rxfQhko/vaMTxXP8=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1017243:43747:null:purelymail
X-Pm-Original-To: linux-arm-kernel@lists.infradead.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1866217988;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sun, 13 Dec 2026 19:05:03 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2 1/3] net: stmmac: dwmac4: do not treat TBU as a TX event
Date: Sun, 13 Dec 2026 14:04:43 -0500
Message-ID: <20261213190455.474704-1-contact@c127.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179697795306.3148.7699832858397649768@kernel.org>
References: <20261208173011.28240-2-contact@c127.dev> <179697795306.3148.7699832858397649768@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_110547_296229_173C51B5 
X-CRM114-Status: UNSURE (   7.67  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Should this carry a Fixes: tag?

No. On its own the change has no measured effect, and the series goes
to net-next.

> The message for 1103d3a5531c said "In my tests with GMAC5 this increased
> performance." Could this commit message address that claim?

1103d3a5531c gives no data for that claim, and I have no GMAC4 or GMAC5
hardware to repeat it. TI and the TX coalesce timer still schedule TX
completion.

> Now that TBU no longer adds handle_tx, can dwmac4_dma_interrupt() return
> exactly tx_hard_error because of a latched TPS bit?

Yes, the YT6801 shows it. After an XDP program attach and detach,
DMA_CHAN_STATUS reads 0x0406, with TPS and TBU set. With this patch,
10 attach and detach cycles made 12 stmmac_tx_err() calls from the TX
MSI handler.

> Could the latched TPS be handled here as well? For example, TXSE could
> be enabled, or a stale TPS could be kept from being reported as

v3 counts TPS without returning tx_hard_error. FBE still returns it.
The same test makes no stmmac_tx_err() call.

