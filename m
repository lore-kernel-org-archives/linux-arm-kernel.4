Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D05A6606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 10:26:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PAQI8Gnc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=4GuhsUI+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PFybAZzx6wGr8xyTWe+IWRGGjpQPYC40d18s4CB8TLQ=; b=PAQI8GncCQvy8tZj50dYIZc428
	59IH2YJ7fCYFm1oJnDN6b9o/8zBO40CnHX3r3zbeftED9I6tJkld1X2YWbbfVP7eRm0p7w+jSxeN8
	KC7cqS84cHl6vANiX+nQH8ZtKi7rD83DCIFqZotQa6My1MT86E5WSNRqmuu3XhwN6YehC7PvJrPy6
	eZgoKq+tLlqZLLMNlckS80zS1XYblpOBqSp6G7+JzLS5U+FLTgNnruT2/HQ/8Vbd0CSjs4sGCUaoO
	SJ3rbcp4hRnzGt6fgWXvOtT68mp96E+uf/3EmCGUOGR9zni/gFYaSCfgDPpxpm3usvpDqg9jczjxP
	LugK9Hjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhOyO-0000000HJnF-2pUU;
	Sat, 26 Dec 2026 10:26:00 +0000
Received: from vps0.lunn.ch ([156.67.10.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhOyL-0000000HJmn-0F9W;
	Sat, 26 Dec 2026 10:25:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=PFybAZzx6wGr8xyTWe+IWRGGjpQPYC40d18s4CB8TLQ=; b=4GuhsUI+WQqx0MKCvhwfKRmiE4
	BhjlfoP16YL7ZROt4e2JmjeNk1n9rlUKNRKVIosow4Rcb1op10i0LjwBVihL2vOEJCEyGGivQy5aL
	bj1EefM2ag6ejAff2kC6ENFVXRDGMUsRARJFhLRpyx/3gzYe1MfBDzUFW3jrzmXiZVhk=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xhOxr-0077Sg-19; Sat, 26 Dec 2026 11:25:27 +0100
Date: Sat, 26 Dec 2026 11:25:27 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Qijun Xie <xqjun0315@gmail.com>
Cc: maxime.chevallier@bootlin.com, netdev@vger.kernel.org,
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, biao.huang@mediatek.com,
	matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next] net: stmmac: mediatek: unwind bulk clocks on
 RMII clock failure
Message-ID: <de4529fc-c94f-47ef-b90a-fcb796bfd126@lunn.ch>
References: <20261226065342.379750-1-xqjun0315@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261226065342.379750-1-xqjun0315@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_022557_143714_AF95A85E 
X-CRM114-Status: UNSURE (   9.97  )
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
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 26, 2026 at 06:53:42AM +0000, Qijun Xie wrote:
> mediatek_dwmac_clks_config() enables the bulk clocks before enabling
> the optional internal RMII clock. If the latter fails, probe returns
> the error directly and the runtime resume path only unwinds stmmac_clk
> and pclk. The bulk clocks remain prepared and enabled in either case.
> 
> Disable and unprepare the bulk clocks before returning the RMII clock
> error.
> 
> An AI coding assistant found this during code review. A local x86-64
> QEMU kernel harness ran both versions of the callback with four or
> five bulk clocks and a mock RMII clock registered with the common
> clock framework. After injecting -EIO in RMII prepare or enable, a
> successful retry and disable left each bulk clock with an enable
> count of one before the fix and zero afterwards.
> 
> Build-tested the driver with W=1 on arm64. No MediaTek hardware tests
> or kernel selftests were run.
> 
> Made with an AI coding assistant, reviewed by the submitter.
> 
> Fixes: 4fe3075fa699 ("stmmac: dwmac-mediatek: re-arrange clock setting")
> Signed-off-by: Qijun Xie <xqjun0315@gmail.com>

https://www.kernel.org/doc/html/latest/process/maintainer-netdev.html#development-cycle

merge window.

    Andrew

---
pw-bot: cr

