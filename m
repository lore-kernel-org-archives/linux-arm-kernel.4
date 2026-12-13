Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B40E606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 19:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qNfrc60v;
	dkim=pass (2048-bit key, unprotected) header.d=c127.dev header.i=@c127.dev header.a=rsa-sha256 header.s=purelymail2 header.b=g2lD1Y+7;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=0fxATFbw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QbhEta7Rff6HxkNO20pAEokRgRqxB6+h4LH27Z4JpiM=; b=qNfrc60vQ0pomBs2YkzCr5rlqj
	uJ87mDkEMagjaDUArQXV3TCgC9tE3nKwkIEKF4KbmQbZGTFQm58m6qtcG3G9Ls6k37BWKWXcGPCBv
	tUq2Fu5dzpBG20Vvy0KnUGV6uwO9HWe6PvIF5d0odfwnqG//nCsvEhjx2cvGiYrkzSYchc9gWlICp
	FUcLkwdNWm33523f5C0fhvHJxcqtIZX/P7Zm37dfaQM3/hDaY9UvPDyfw/QR7lo4MgGCurVPizHkS
	SvmHIhm+ZLIcfEUaQR+lRKUeIRNPOzgM6ED7E77L2xulFGFYasoi9cT/YmsQxD4HH6aG6ifc2iMTg
	a6WjEfBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcotT-00000005axw-24vG;
	Sun, 13 Dec 2026 19:05:59 +0000
Received: from sendmail.purelymail.com ([34.202.193.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcotH-00000005avb-2AZQ
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 19:05:48 +0000
DKIM-Signature: a=rsa-sha256; b=g2lD1Y+7P3CESP9Bu0rWEHEZKZPncYqRh/Sk5TGV4bEyZJyusNUTIYp3rRj82NoV/mdOAiAIamjfSFhTx6vqpBWlwOUnZc2O327eshLytBLe0RK2xYTBTGtXyOd4yYmhcp7ZeskknNfsIRPIgHOdAdTS4x6u8tc0oU1sPKtFG7YZFmrrsKK5W1W42f/nuinhEo8RaSUDVs5yo/inipxrBe5R4vQoU9vVnt0yxsRVs/0IkSqXpMslCBKKKprfpSwTXcNg0j4sis5hh8xnWdFEAK7BGvfhTfUCYEirJZRdBNX1ncuiBz9abvJ31OL92GrDXDZ5cRKEaXsTwVGcNgnI9A==; s=purelymail2; d=c127.dev; v=1; bh=QbhEta7Rff6HxkNO20pAEokRgRqxB6+h4LH27Z4JpiM=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=0fxATFbwAkTgr5xqx6Jq8CWhFWIbqqvRc82gt3M8p33HiSEUW144SVA2WP2zhCKQs8V4QChHfCJmUW8n9qaVZcxE26WTk001T4r9dNtq5Aa5sQ47JHKzhkmfNeV00vXRQ8fR8/APdoz5ev7mjClGqy/aoS3d00dd3BPbf6D2SrxN1QaTngzpBvGOFTwjPN/8jtr9yfZJDK3IdL49szrt1G0myFAUtzX+mT5Sjgk3VwS2lOa/lXfqXFSpHVP0o5/KL2lcbqRdNRES8oWsaPloqmzuCgpFv9trzbzdu8b0s1yQT35wQ1YM0V6Qea5RjHyO+ZpyUQP7ICkgNvFRnoQUDQ==; s=purelymail2; d=purelymail.com; v=1; bh=QbhEta7Rff6HxkNO20pAEokRgRqxB6+h4LH27Z4JpiM=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1017243:43747:null:purelymail
X-Pm-Original-To: linux-arm-kernel@lists.infradead.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1771008619;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sun, 13 Dec 2026 19:05:05 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2 2/3] net: stmmac: add an opt-in MSI vector mask for NAPI
Date: Sun, 13 Dec 2026 14:04:44 -0500
Message-ID: <20261213190455.474704-2-contact@c127.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179697795458.3148.16732561185032363175@kernel.org>
References: <20261208173011.28240-3-contact@c127.dev> <179697795458.3148.16732561185032363175@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_110547_639208_BEA8BA7E 
X-CRM114-Status: GOOD (  10.66  )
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

> Can this leave RIE cleared in DMA_CHAN_INTR_ENA permanently?

Yes, for RX and TX. v1 has the same fall-through.

> Should the already-masked case return without touching the DMA mask?

Yes. In v3, stmmac_napi_mask_irq() returns without touching the DMA mask
when the flag is set, and stmmac_tx_timer() masks the TX vector through
it. With the flag, no NAPI scheduler clears RIE or TIE.

> Is there a napi_disable()/napi_enable() cycle that this doesn't cover?

stmmac_setup_tc_block_cb() leaves RIE cleared the same way with the DMA
mask. The vector stays disabled where RIE stayed cleared before. It is
not introduced by this series.

> Can the TX coalesce timer still hit the YT6801 behaviour that the commit

Yes. With the flag, v3 masks the TX vector from stmmac_tx_timer() too.

> The shared-MSI path (DMA_DIR_RXTX in stmmac_napi_check(), used by the
> motorcomm single-MSI fallback) also keeps the DMA mask. A later patch in
> the series scopes that path out.

A single MSI has no per-channel vector to mask. Patch 3 covers that mode
with the moderation change only, in its own table.

> This isn't a bug, but could this define document when the flag is safe to

Only dwmac-motorcomm sets the flag, and it checks
CONFIG_HARDIRQS_SW_RESEND. dwmac-s32 and dwmac-socfpga do not set it.

pw-bot: cr

