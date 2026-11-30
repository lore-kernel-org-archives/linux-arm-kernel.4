Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 019C5606A320
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 13:01:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GoWnwew+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=CadjulD5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FSeruKpcq/5TWSq9bhfaUYkE+uSC/1/8kjcDXRBKDag=; b=GoWnwew+VWJpTA4iZVyOgBfW/G
	xRNJcK4AHwvovHK4cOGN8cAZqpmm4R8BMHRSXIptYa8EPU1oCeS56mqmzrjGiglhy1cRPGYWAfzgT
	BG8HDESih/gTH9CKTiueVkxA2rp2r7FvgKx4tPB/LL844urIWDNyv6xNmpaE+QRqCwQyOZTWwFPCX
	EpJuZe1K4Hw0H8vzj/QGCMBlCoX5MVzOUV++4DWByRLivdckixVyHo1ws4U+BOs+Y7b8T4hmI1GRp
	3PQM7VAVE3qPsysmfTuaiUR/58MnOABoZ8BxCg7mz9vHC01BM2vaSZI7XCBJMniJRSvnS5/2s2JMq
	3ohbyAHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY10k-00000004bSe-1yJa;
	Mon, 30 Nov 2026 13:01:38 +0000
Received: from vps0.lunn.ch ([156.67.10.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY10M-00000004bNU-04rZ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 13:01:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=FSeruKpcq/5TWSq9bhfaUYkE+uSC/1/8kjcDXRBKDag=; b=CadjulD513q/RW0H4sI8LOquYV
	4vRUu5YkoghhkHLrA07TYRJp8FbC5IgQpKTZFlETkGg0/aUwis442Q9uOxLx0FkcUIGRTn/SqF+8J
	h7U5Ih+VqMeZl02GQ0M07YWi9F0gkM0OnP/+eKQm75K+TTJzIr3A8xWqWjqvfV9VDBfw=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xY10E-002Mh9-I6; Mon, 30 Nov 2026 14:01:06 +0100
Date: Mon, 30 Nov 2026 14:01:06 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: zhaofeng2 <zhaofeng2@cmss.chinamobile.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] soc: dove: fix OF node leaks in dove_init_pmu()
Message-ID: <f5ca44b3-eddb-452d-9085-612959c15640@lunn.ch>
References: <20261127074219.1188-1-zhaofeng2@cmss.chinamobile.com>
 <20261130033828.1607-1-zhaofeng2@cmss.chinamobile.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130033828.1607-1-zhaofeng2@cmss.chinamobile.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_050114_055813_36FE8764 
X-CRM114-Status: GOOD (  13.62  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 11:38:28AM +0800, zhaofeng2 wrote:
> From: Zhao Feng <zhaofeng2@cmss.chinamobile.com>
> 
> dove_init_pmu() takes two OF node references: np_pmu via
> of_find_compatible_node() and domains_node via of_get_child_by_name().
> On success np_pmu is transferred to the long-lived pmu_data
> (pmu->of_node), but several paths leak references:
> 
> - missing domains node: np_pmu is leaked;
> - pmu allocation failure: np_pmu and domains_node are leaked;
> - of_iomap() failure: both are leaked (pmu is freed, dropping the
>   only holder of the np_pmu reference);
> - success: domains_node is never released after the child-node
>   loop.
> 
> Drop the references on all these paths.  The np_pmu reference on the
> success path stays with pmu->of_node, which lives for the lifetime
> of the system.
> 
> Fixes: 44e259ac909f ("ARM: dove: create a proper PMU driver for power domains, PMU IRQs and resets")
> Signed-off-by: Zhao Feng <zhaofeng2@cmss.chinamobile.com>

Who does this bother?

https://www.kernel.org/doc/html/latest/process/stable-kernel-rules.html

Please drop the fixes tag.

	Andrew

