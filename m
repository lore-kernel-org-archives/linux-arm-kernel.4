Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02C8A606A334
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 17:01:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mOXVBL4E;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Cshz00FG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VEjgr2oIzYa/PfrSfUBFDlc+FQWYnEYePmF4v7n8MZY=; b=mOXVBL4EZ2IlZ3
	admuOOJKXFEWNVBKbNyR07adwWfB/2NpQb2mYBY8hM0uYIyhVDRwrm9Gyw3PG7V0Jl26nxHYkIjJQ
	fIf7/0SmqGh7zmIoX+CNaNrhmXYrBfx4xlNzNxKHuHWC9fltj3plK92hcPeUBpXGJoziMg5ZnAO8R
	47bCm/OqN+zWDTtA5B1lEcbxHyH82ZOIMWqeud9iuwx3iABrVex9cdpmE3o7i8RSLCYzSL/2hVNIa
	m4gHtCItEHQ/MXfdw8922TwlwY0qJ5ivXYrQPdJhDOBYHpVRUxv7VhJV0RnLW7IWARfMRgqrhJHJ9
	5Q+9pUrViuJk2IIgXyPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEqt-0000000HTwO-2N9y;
	Thu, 17 Dec 2026 17:01:11 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEqq-0000000HTvM-3MPy
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 17:01:10 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id A404D1A1B19;
	Thu, 17 Dec 2026 17:01:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 72D5160439;
	Thu, 17 Dec 2026 17:01:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DF5E3103C125F;
	Thu, 17 Dec 2026 18:00:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797526865; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=VEjgr2oIzYa/PfrSfUBFDlc+FQWYnEYePmF4v7n8MZY=;
	b=Cshz00FG0tb8QMJQWSJoLXkE3ENWZb1Vg/eaA5OQD8VYSkKLS9feyKihs8CqK0HXLZcts0
	mDI3yvj36ffJiKvmjnOznrlBswuGFP6TvyYJhwW7/MAqICU9hKkxF8KM0UWKihQm7Qi8ps
	8VnlI3FFhgp4/wRV+YqpJOYVb2H7pOoSURe4tWlrcjpxD1Wb1Jy+lW1A+XD3gByDjfqxUP
	jVU2JFvU2siSBud68FQmb7JKDpIQlYTzMJr9zf4wd7j2BG4r8nhI+g9FkI4X30n83JMbKD
	3N58MlRJ+r/4tm3mF7H2Jc+XZZGUSzwyej9BJZrxBuUAl2FHI81D4TvT4BJxhg==
Message-ID: <68968362-a023-483a-a5a7-64c03a028508@bootlin.com>
Date: Thu, 17 Dec 2026 18:00:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v6 3/5] net: xilinx: axienet: Add 10G/25G (XXV)
 ethernet support
To: Suraj Gupta <suraj.gupta2@amd.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
 Michal Simek <michal.simek@amd.com>, Russell King <linux@armlinux.org.uk>,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 git@amd.com
References: <20261217072114.3620317-1-suraj.gupta2@amd.com>
 <20261217072114.3620317-4-suraj.gupta2@amd.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261217072114.3620317-4-suraj.gupta2@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_090109_013412_5D7C08A1 
X-CRM114-Status: GOOD (  19.13  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/17/26 08:21, Suraj Gupta wrote:
> The AXI Ethernet driver currently supports only the AXI 1G Ethernet IP.
> Add support for the Xilinx XXV Ethernet IP [1], a 10G/25G Ethernet MAC
> with an in-core PCS/PMA driving a high-speed serial transceiver.
> 
> The XXV logic lives in new xilinx_axienet_xxv.c/.h files and is plugged
> in through an axienet_10g25g_config, so the shared paths need no MAC-type
> checks beyond handling 10GBASER/25GBASER in axienet_mac_select_pcs().
> 
> The GT reference clock is optional, as it is usually a fixed oscillator
> that Linux does not model.
> 
> The rate comes from the phy-mode property, because STAT_CORE_SPEED only
> exists on 64-bit AXI4-Stream builds. Runtime rate switching and flow
> control are not supported, so pause is not advertised.
> 
> The link state comes from bit 0 of STAT_RX_STATUS on v3.2 cores and from
> STAT_RX_BLOCK_LOCK on older ones. Both latch low, so pcs_get_state()
> polls the bit for up to 1 ms to report the current state.
> 
> The ethtool -d dump covers only the registers that every build has,
> because the registers of optional features are reserved when the feature
> is absent.
> 
> [1]: https://docs.amd.com/r/en-US/pg210-25g-ethernet
> 
> Signed-off-by: Suraj Gupta <suraj.gupta2@amd.com>
*
[...]

> +static bool axienet_xxv_link_up(struct axienet_local *lp)
> +{
> +	u32 off, mask, val;
> +
> +	/* Cores older than v3.2 lack the RX status bit, so they report the
> +	 * link through PCS block lock.
> +	 */
> +	if (axienet_xxv_ip_is_v3_2(lp->xxv_ip_version)) {
> +		off = XXV_STAT_RX_STATUS_OFFSET;
> +		mask = XXV_STAT_RX_STATUS_MASK;
> +	} else {
> +		off = XXV_STAT_RX_BLOCK_LOCK_OFFSET;
> +		mask = XXV_STAT_RX_BLOCK_LOCK_MASK;
> +	}
> +
> +	/* Both bits latch low: the first read after a link drop returns 0 and
> +	 * re-arms the latch, so poll for the current state rather than
> +	 * trusting a single read.
> +	 */
> +	return !readl_poll_timeout(lp->regs + off, val, val & mask,
> +				   XXV_LINK_POLL_INTERVAL_US,
> +				   DELAY_OF_ONE_MILLISEC);

Why ? You may miss a link down, so mac_link_up() isn't called and you end-up
using the wrong link params. It's important we see these transient link
down, and that's why the status is latched in HW.

Maxime


