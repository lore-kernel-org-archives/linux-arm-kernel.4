Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F413606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 17:03:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1Ku0DhxV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BuZKbquS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Qfgll5HNvxjmZCGwt/N1PDEO9E4r96pq5DlfSlDtnPw=; b=1Ku0DhxVcf0yKgQ/RqraJE4AFl
	JZPMkm4G/WE84KfRbhcP4phGNID0wxFNeWYy4OGQVuxskk0+aNggW/mStL3K7EWJ6eRBI4bfGIq4l
	28HeNpwix62orcprGlVeIFIUCn8GqW7cumCGkJppnRse5Pj/CARBJ15Yl/ZDO+enXaq97bu9yKasJ
	pOSsD2sMGMLfCH6Ras5Lz/iYttI1gfk9VFPX+o33S1FyLL2bzncxXndMC7I9CpFg0lNWIXvUpgjWx
	zO2JjNWObYEFC/neeAg6reDiHZtu+cQMt2DdOCf9LiVWO68uwf3THVgeiRZRuEkGwUqAVdiRfMs8d
	nPUG2JMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac7V-00000006cK8-2YfR;
	Mon, 07 Dec 2026 17:03:21 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac7U-00000006cIA-06cG
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 17:03:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2D4BB60052;
	Mon,  7 Dec 2026 17:03:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B9BC1F00936;
	Mon,  7 Dec 2026 17:03:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662998;
	bh=Qfgll5HNvxjmZCGwt/N1PDEO9E4r96pq5DlfSlDtnPw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BuZKbquSEZ2WugaKgvBj4A/A3Uvjdsh6QqgBZjszG8XdmNY0A1VZVvNpQkv/I/QF1
	 uZ/E2L1JYeGFjVjD/EO9unSLEbvqnsHimF5d6ZDp7Who0CJ6HLxYd0rnktBjrTtNnb
	 pUwjXkfUD/0BNPnR0gz7lyPpKWVBZvnv7LSIYaPZdlcywgb1M+jFmbYKSb/jdnsOib
	 liTqgmp8fxp0XJNyc02qBp80RK60KNfop9+kBnztKKCg7ZcIIIZHz9YQBsR4tg2aAd
	 qZAiyPvrFCTR9W7j4Esp2mwc7FcDQ4JETAhhY3GmDHua56uzAwno+4sedFA/+h4Bbv
	 Ns/SPliU1nTJA==
Date: Mon, 7 Dec 2026 11:03:16 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Gerard Marull-Paretas <gerard@teslabs.com>
Cc: Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	linux-stm32@st-md-mailman.stormreply.com,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	linux-arm-kernel@lists.infradead.org,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Fabien Dessenne <fabien.dessenne@foss.st.com>,
	devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>
Subject: Re: [PATCH] dt-bindings: hwlock: st,stm32-hwspinlock: add mailbox
 cells and interrupt
Message-ID: <179666299634.1007109.8835763286712470402.robh@kernel.org>
References: <20261125135231.98914-1-gerard@teslabs.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125135231.98914-1-gerard@teslabs.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 25 Nov 2026 14:52:31 +0100, Gerard Marull-Paretas wrote:
> Besides locking, releasing a hardware semaphore raises the interrupt of
> each core that enabled it for that semaphore. On multi-core parts
> without an IPCC, such as the STM32H745/H747/H755/H757 (Cortex-M7 and
> Cortex-M4), this is how the cores signal each other, each semaphore
> serving as a doorbell.
> 
> Allow '#mbox-cells', its cell being the semaphore, and the interrupt of
> the semaphores. Each core has an interrupt of its own (HSEM1 for the
> Cortex-M7, HSEM2 for the Cortex-M4 on STM32H747), so a description
> gives the one of the CPU it is for.
> 
> PebbleOS, whose STM32H747 port uses the semaphores as doorbells between
> its two cores, describes and uses these.
> 
> Signed-off-by: Gerard Marull-Paretas <gerard@teslabs.com>
> ---
>  .../bindings/hwlock/st,stm32-hwspinlock.yaml       | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


