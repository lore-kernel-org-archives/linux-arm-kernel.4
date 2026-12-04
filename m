Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21885606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 19:17:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w2D+j/db;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=rzHMzFSF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AXpsNrvfsp6BPXElwTz14Tj/BzFVdel8KD9S+kshoWU=; b=w2D+j/dbmpMVfIX7vfCA8B1CiW
	+NiZh+/un7ouo97tjfSD48d/h1ksnBCbJ4yc65+NfIu2lYwSXIoEO858YxaOfTwullxeylm5c/7v6
	1ZXBEJWrGIlQWgODwNRtCLSOsPZwLr68ADerewqBR3nvKeImiCoHGWL+1USRLRbw29OzN8Kj2FahM
	lQcD6//rbB+95GenoSquMXO2IYB2fP0FZCRYgiPmug3gJIORRQWbx+XcrbJIpPMU7KyzixjwHiVRK
	aMI+ep7Q8gMaAmo7Ds+tb5yjCwdZQfRU3F93r+EJPDazObKnao8HiQC1npa66bc+dQ22jKsXzuSA/
	KbqV/PkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYmC-00000001GAa-2t38;
	Fri, 04 Dec 2026 19:17:00 +0000
Received: from vps0.lunn.ch ([156.67.10.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYlu-00000001G8N-32hS
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 19:16:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=AXpsNrvfsp6BPXElwTz14Tj/BzFVdel8KD9S+kshoWU=; b=rzHMzFSFFAdVO+4juhCpwPZf0A
	NwB8GW7Ao1gNeUidkhxJA6e5zJjpF6bxKG66RKCOKN8S8nynLxO9mhX47uoUQN65SwwzqoyrGeAcp
	Xej6aJyzChF9jRk56zLDeTPI2xvAiwVg14SJzPt8X0r2mM54M+JeMZVwoA3qu5O0MubY=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xZYls-003ILB-4O; Fri, 04 Dec 2026 20:16:40 +0100
Date: Fri, 4 Dec 2026 20:16:40 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: zhaofeng2 <zhaofeng2@cmss.chinamobile.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] soc: dove: fix OF node leaks in dove_init_pmu()
Message-ID: <03978b55-4d87-4436-b0f1-6943408571ba@lunn.ch>
References: <20261130033828.1607-1-zhaofeng2@cmss.chinamobile.com>
 <20261201015950.949-1-zhaofeng2@cmss.chinamobile.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201015950.949-1-zhaofeng2@cmss.chinamobile.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_111654_048693_E964AF8A 
X-CRM114-Status: GOOD (  12.23  )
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
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 09:59:49AM +0800, zhaofeng2 wrote:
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
> Signed-off-by: Zhao Feng <zhaofeng2@cmss.chinamobile.com>

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew

