Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F383D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 03:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mnP1aOdH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F47Vt+q7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Q4rur2UbmICGdbne+WWbwRFCXvh2w5D++esaU4XrxWM=; b=mnP1aOdH2lodRmQQXKuo0WfH19
	uXfSyIHvLi71c6kvYlskChg9eQjvgXldDE9pbUTj4qQp2BJkoJDix69Nl/7vrwnf8cpVjPuRFXv0a
	xcfXsdfV73QzARUV7VWi4Gx8DuKhSOWwFalO4/E9zifSgRTeOOSLftpk3G0xCPuvtgRZc4zKvvIzM
	VB5lR5xtDChoFnrPAIesvNBUPSedr0oiBgt49xAczDvCJz+SFv97FUMn5gRhT0aB5O7OBvMbH6xe1
	6PQ3WVAj2Dultkl9tNX+OpTMtd10P74ceJdFPsfjyus/YvLHnMsrHiqYpDWDEyduqpmJTP3lknroq
	nmW1s6vw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgZiO-0000000ENry-2W0W;
	Thu, 24 Dec 2026 03:42:04 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgZiN-0000000ENrg-31Sl
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 03:42:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2C92D409C6;
	Thu, 24 Dec 2026 03:42:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F21031F000D9;
	Thu, 24 Dec 2026 03:42:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798083723;
	bh=Q4rur2UbmICGdbne+WWbwRFCXvh2w5D++esaU4XrxWM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=F47Vt+q7SaoXWxnJ83pQWwOq016SxLAnxdNDe5S5WrxdMCLyAU6NWLogWJ5uO6D+F
	 N+0m86e9JtCiNx59gjL1sBfO+JSSRr8vfYhZCwOrpSi9r7OuaVpo3a+uusNb+n9VNY
	 d5TpmYYmum7syw22FsfoxP9z5CmfbsR4MxYBlos1YxZtfW/OOM3AJJgVatiy6fLMbv
	 StnxNuZap7qx+psIFN5w+SJRArOriC8p0YMOXBGYIRFjhNmk3ZKPq841mwtYrUvzqW
	 E5J5rXxU/DsbzjxyByiDHsGan4glR1VbX/JEikIfY6p4utHb7T90pim9jc/qtqVE6J
	 ZPG3Mr14uVTiA==
Subject: Re: [PATCH net-next v7 1/7] net: stmmac: check RX ring space before
 accounting descriptor errors
From: netdev-bot+sashiko@kernel.org
To: james.hilliard1@gmail.com
Cc: netdev@vger.kernel.org, maxime.chevallier@bootlin.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 wens@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org,
 clabbe.montjoie@gmail.com, willemb@google.com, boon.leong.ong@intel.com,
 kuba@kernel.org, cfsworks@gmail.com, o.rempel@pengutronix.de,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Date: Thu, 24 Dec 2026 03:42:01 +0000
Message-ID: <179808372146.179043.4417973051129799128@kernel.org>
In-Reply-To: <20261219-submit-sun8i-rxall-v1-v7-1-7caa457267d8@gmail.com>
References: <20261219-submit-sun8i-rxall-v1-v7-1-7caa457267d8@gmail.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message understates what was broken.

--

net: stmmac: check RX ring space before accounting descriptor errors

This patch moves the next_entry == rx_q->dirty_rx check in stmmac_rx() and
stmmac_rx_zc() so it runs before the RX descriptor is decoded. Before the
patch, a completed descriptor could be decoded on one poll, and its
counters bumped, without cur_rx advancing. The next poll then decoded the
same descriptor again.

> net: stmmac: check RX ring space before accounting descriptor errors
>
> When the RX ring is short of refilled buffers, polling can count the
> same CRC or length error more than once. Both the page-pool and AF_XDP
> paths decode the descriptor, updating the counters, before checking
> whether advancing the consumer would catch the refill index. If the
> check stops the poll, the next poll decodes the same descriptor again.

[Severity: Low]
Is the description in the subject and body narrower than the problem being
fixed?

The repeated decode is this call in stmmac_rx() and stmmac_rx_zc():

    status = stmmac_rx_status(priv, &priv->xstats, p);

The rx_status callbacks don't only count CRC and length errors. They also
update xstats for good frames. For example,
dwmac4_wrback_get_rx_status() in dwmac4_descs.c does this:

    if (rdes1 & RDES1_IPV4_HEADER)
        x->ipv4_pkt_rcvd++;
    if (rdes1 & RDES1_IPV6_HEADER)
        x->ipv6_pkt_rcvd++;
    ...
    if (rdes2 & RDES2_L3_FILTER_MATCH)
        x->l3_filter_match++;

It also updates the PTP message type counters, ip_csum_bypassed, and
error counters other than CRC and length, such as rx_gmac_overflow,
rx_watchdog, ip_hdr_err and the SA/DA filter failure counters.
enh_desc_get_rx_status() and ndesc_get_rx_status() follow a similar
pattern.

On XGMAC, dwxgmac2_get_rx_status() returns before counting anything for
error frames:

    if (unlikely((rdes3 & XGMAC_RDES3_ES) && (rdes3 & XGMAC_RDES3_LD)))
        return discard_frame;

    if (rdes2 & XGMAC_RDES2_L3FM)
        x->l3_filter_match++;
    if (rdes2 & XGMAC_RDES2_L4FM)
        x->l4_filter_match++;

So on that hardware, only good-frame counters were double counted. CRC
and length errors were never affected there.

The code change fixes all of these counters, because the dirty_rx check
now runs before stmmac_rx_status(). Could the subject and commit message
say that every xstats counter updated while decoding the descriptor could
be counted twice, including counters for good frames, and not only CRC or
length errors?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8%40gmail.com

