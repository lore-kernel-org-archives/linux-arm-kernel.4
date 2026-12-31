Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCED7606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 21:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=frenNvL1;
	dkim=pass (2048-bit key, unprotected) header.d=c127.dev header.i=@c127.dev header.a=rsa-sha256 header.s=purelymail2 header.b=MIkInq8y;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=iSF0lUaW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=I3Pok/5Csm4qLKmkEi1thCPvRYJF9TYGPu2cQozWOzc=; b=frenNvL15c6SZA
	f1tqNwgQJk/WLeT8o80mHiFfoSC3QF1fxf6Vw82GQMilwhehl84PuTDRkbP2c/CeLLbu8l1Z74JoW
	el2MmXg0/wwCi6tJC/RyGLbeT9LRM0pFSkUVwkGZROURKDNfuaH6HdgpDNcc9BEDxfQCGonVa0mNe
	STwxAoAnaQrHL24LBPx+LoDgnG+hNLb02b/9itqdRcEl29lZFDmRWFRl6Kiwu84J2qc/9VkHGrk9Z
	IWaqumovcNCeZ1ay0AyF2WqXsuzT/qNvdB4ttko/WJzwUtqSA4tddYFMdgFiodQB+434Fyei2MwtQ
	As6gebqdA8UvgG+cx4HQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjNtp-00000000ZCz-2lgT;
	Thu, 31 Dec 2026 21:41:29 +0000
Received: from sendmail.purelymail.com ([34.202.193.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjNtm-00000000ZCT-1rk1
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 21:41:27 +0000
DKIM-Signature: a=rsa-sha256; b=MIkInq8y0FwJ5zn6cq+pENJsrRE7RpCx6DgQFypIsrylw95QpmczSseSY1tjk4U05o8TdzkyKAZIS1S7gWJGOQ+4jTCt4qN342gckU7zYs1/AdH+5L9Uov7lHUwygCJV0EjiqNYWey0ZkJxTlAqkljttk9qexDKMAavj7YBgbpXbK0L8eOsSXifcSAFnUaA3bjApiDV3ylI8j4JxmCDK2+4mDeYNJpx37bR3Mo0KJ3nCX8kfWm5nLUge6csCXqTqYNzEyQ8WwVoRlXLObALbuyBzEbV95wr7qvoCCl7Bk65S8+yQ1y/Pz1LFt2Til5YrXT9P8dnkPnvdzHJ/AH5ToQ==; s=purelymail2; c=relaxed/simple; d=c127.dev; v=1; bh=OZJ2K6vK/eyLiS/rqr0RVUkp0nY0cvpQi/HE+gpaaYw=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=iSF0lUaW427STIRbGcSCX9PdzPMz7lc9nOulvR5AEeIQc19qpjmLUt3LkHUvC68tIxPj2gM9GdfZTzNPLa/Ob1YC3ZJSAOYqNuFTru1UUPIdCd2VhmK43NwlmF5KzwA93kFOywZGX+tb5Yhv9i86KQOcpXcfGnOfEoZpoqy/60roREeUS7HId5wJDj1grUqE0WvLp5ao5SlPlYJUBwvHXbDPFL4JHppXiRk7QFP6GmolRkIkOMCqN/psAPCBpqLST59HTJrNpMiwhP9s6oJnDcqzFwb7sfnmH1lw7UQFkIJoBi2ijY6OkTDj+GdQ6NyMP2+gih/dfnJ3D+hR8Jw/kg==; s=purelymail2; c=relaxed/simple; d=purelymail.com; v=1; bh=OZJ2K6vK/eyLiS/rqr0RVUkp0nY0cvpQi/HE+gpaaYw=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1017243:43747:null:purelymail
X-Pm-Original-To: linux-arm-kernel@lists.infradead.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 2037728403;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Thu, 31 Dec 2026 21:40:42 +0000 (UTC)
From: Johan Alvarado <contact@c127.dev>
To: charjenkins@tesla.com,
	maxime.chevallier@bootlin.com
Cc: contact@c127.dev,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	sashal@kernel.org,
	bjorn@kernel.org,
	ansuelsmth@gmail.com,
	muhammad.nazim.amirul.nazle.asmade@altera.com,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] net: stmmac: skip end-of-burst TX IC while the TX timer is pending
Date: Thu, 31 Dec 2026 16:40:33 -0500
Message-ID: <20261231214038.2141232-1-contact@c127.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <azMj_XBWnBpxETun@LUSHFWLN903JX.teslamotors.com>
References: <20261222-stmmac_burst-v1-1-c247e3500dd2@tesla.com> <4667e6e5-410f-42d3-bd69-99060647f0ee@bootlin.com> <azMj_XBWnBpxETun@LUSHFWLN903JX.teslamotors.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_134126_583582_6609F366 
X-CRM114-Status: GOOD (  18.46  )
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Charlie, Maxime,

On Tue, Dec 29, 2026 at 03:07:44AM +0000, Charlie Jenkins wrote:
> On Wed, Dec 23, 2026 at 11:53:20AM +0100, Maxime Chevallier wrote:
> > I haven't tested BBR with this series though, but it'd make sense to lower
> > the default timer to 1ms alongside this change.
>
> Yes the 1ms default seems reasonable alongside this patch. I don't appear to
> get the BBR slowdown on my hardware (Tesla FSD SoC) so if you can test it that
> would be great.

I tested it on the board from d21a374995df, an Orange Pi 5 Pro (RK3588S,
YT6801 with dwmac-motorcomm, 1 Gbit/s).

With the default tx-usecs of 5000 the slowdown is back. One BBR flow at
25 ms RTT sends 17 Mbit/s with the patch and 800 Mbit/s without it. On a
real 20 ms path it is 14 against 389 Mbit/s. (3 runs each, on an earlier
test build than the table below.) The timer started by one burst is
still queued after its IC has cleaned the ring, and the next burst waits
for that timer. With 8 BBR flows or with TSO off there is no loss at
25 ms.

1000 us is much better, and 500 us is better than 1000 us for BBR:

                               without        with the patch
  tx-usecs                        5000    1000     500     250
  BBR, 0.4 ms RTT, Mbit/s          868     836     850     836
  BBR, 5 ms RTT, Mbit/s            856     796     870     853
  BBR, 25 ms RTT, Mbit/s           771     752     769     769
  BBR, 5 ms RTT, wakeups/s        1691    1343    2161    3826
  TCP 1-byte request/response/s   3321    3274    3168    2981
  UDP 64-byte 47 kpps, wakeups/s 20935    2890    4655    6867
  UDP 1472-byte, 8K sndbuf, kpps  67.2    11.3    19.1    36.5

These are medians of 6 to 8 runs for BBR, 8 to 18 for request/response
and 3 to 5 for UDP. Wakeups are TX interrupts plus txtimer expiries.
Over all my BBR runs at these RTTs, the patch loses 5.3% at 1000 us (36
runs, 95% interval 4.3% to 6.1%) and 1.1% at 500 us (44 runs, -0.1% to
2.2%).

Could you use 500 us as the default in the next version? It keeps most
of the UDP saving. 250 us is no better for bulk TCP and has a lower
request/response rate. A sender with a small buffer sleeps until the
timer expires, which is the drop in the last row.

I tested this only on the YT6801, I have no other stmmac hardware.

The sender is iperf3 on the board. The kernel is 7.3.6 with an unposted
v3 of my YT6801 series [1], and the IC condition of the patch is behind
a module parameter. The TX interrupt moderation of the YT6801 was set to
0. At the mainline 200 us, the 47 kpps test has about 3700 wakeups/s
without the patch. The 0.4 ms RTT is a plain LAN, the other two add
netem delay to the received ACKs.

[1] https://lore.kernel.org/netdev/20261208173011.28240-1-contact@c127.dev/

Best regards,
Johan

