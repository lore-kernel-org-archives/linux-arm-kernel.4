Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51398606A321
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 18:17:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R0BxNGPZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=joF34vnP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bLcr2EGeunCT3flJMwjZ52SDRT3eSSTdhnWytWhvzh4=; b=R0BxNGPZIK3YRgxk1bV5DtSuwM
	B5r6Xu/gByD9HFj8X2wYqobEeRNn14YY+YJw76f9NrlQ9W3waGZNDPMeehmOWX3k/H0/ogm8fYh7Q
	q4Xjdgbrc6DBkXa9XaXgbUbp/NcT+BUNG7hvmUBXO/EzhOJlFGdvHgrjyDD/5MzLTTuhRZuY0bRVT
	12bxUP6Ed05kAdxO14/Ti7qUwCJPDwHd9VAVCPeqIg+LfrsyLoqU6xCaoVjaOVUFmwcAuihPmsdLg
	S5GgXg4KBuwtwk1iAw6qeQV1vutUo0CB4+Y6wl5j70+NEHzhqQrWnA74iSBsbBaxDDXsElPWzfEH4
	zp6lcAEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAbg-00000008UHp-0WnH;
	Mon, 14 Dec 2026 18:17:04 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAbe-00000008UHc-2zxs
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 18:17:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BF77661D0E;
	Mon, 14 Dec 2026 18:17:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74E051F01564;
	Mon, 14 Dec 2026 18:16:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797272221;
	bh=bLcr2EGeunCT3flJMwjZ52SDRT3eSSTdhnWytWhvzh4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=joF34vnPtbG9eZXhFjP+Oa7A3kH51lom2rGAq2XefMiHFt8MwkISIEPOAAl9hbGeP
	 AzaVI6wVERhLC33vJ3PHfz5Zzu/A6dE0D0sN7Y3rOlU3K870oz7LHJcLWR2EWdh0aa
	 hwyyk7e9vb4ZrnVyAypDHYnvR4NXVq/4jC64WSSAKgQm81raK8z8fWuPYIs/Nn8oBT
	 zHQh7BXGQJ6M1GwDz+zv3SgOxukrROCK0AnmG+oqMCd0i1blTFeePoceKoW3lvANEk
	 O++XVkproFSaNbwOyh6o8fA7/Tm3gXw8nVHGYEg+X/OsnUIVukwVP8/qK8QCIdMgHE
	 AKpzaikup3Xww==
Date: Mon, 14 Dec 2026 18:16:54 +0000
From: Will Deacon <will@kernel.org>
To: Srirangan Madhavan <smadhavan@nvidia.com>
Cc: Conor Dooley <conor@kernel.org>, mark.rutland@arm.com,
	lpieralisi@kernel.org, sudeep.holla@kernel.org, jic23@kernel.org,
	catalin.marinas@arm.com, andre.przywara@arm.com,
	aneesh.kumar@kernel.org, Souvik.Chakravarty@arm.com,
	treding@nvidia.com, jonathanh@nvidia.com, bence.csokas@arm.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: Re: [PATCH v5 2/2] cache: add SMCCC-backed cache invalidate provider
Message-ID: <ayAylhX3Y6nUOp_b@willie-the-truck>
References: <20261021224557.1827361-1-smadhavan@nvidia.com>
 <20261021224557.1827361-3-smadhavan@nvidia.com>
 <20261029-feline-monastery-07bf67308136@spud>
 <3f6f1b81-a696-465d-9a6a-9531aca16a2c@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3f6f1b81-a696-465d-9a6a-9531aca16a2c@nvidia.com>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 11:36:50AM -0800, Srirangan Madhavan wrote:
> On 10/29/26 4:21 PM, Conor Dooley wrote:
> > I acked this on v3, but I don't see it here or a reason for why it
> > isn't. Ultimately, you're only harming yourself but still.
> > 
> > 
> > Unless the arm64 guys pipe up and expect me to take this,
> > Acked-by: Conor Dooley<conor.dooley@microchip.com>
> > because it's so tied to arm architectural stuff.
> > 
> > Cheers,
> > Conor.
> 
> Hi Conor,
> 
> I'm sorry about that, and apologies for the slow reply. I dropped the tags
> on patch 2 in v4 because moving it onto the SMCCC bus changed how the
> provider is discovered and probed. The v4 cover letter noted that, but it
> didn't name your ack and v5 didn't carry the note forward. Thanks for acking
> it again, I'll carry it from now on.
> 
> Will, Catalin: Conor would prefer this to go through arm64, since it is tied
> to the Arm SMCCC interface, and the SMCCC bus it uses came in through the
> arm64 tree. Would you be able to take both patches?
> Let me know which route is better and I'll follow.

I'm not taking this without an ack from the Arm side. I hate that this
spec exists, but if Arm want it implemented then they need to review the
code.

Will

