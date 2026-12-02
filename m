Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 934FF606A323
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 15:29:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LYqim3ia;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gg2yKBLb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fuSyskK1+rJ7p3VQcv0Li57DvB0Y/ao1ipOQlUwvsy4=; b=LYqim3iaWWeg+PhBEisS5Lsg5/
	CGdtPFQ/4bzx83qLR73I50AQ8UH74ciaHaw+6sfoqkAuN9dBmwq0k1Sdrkw97LVIRg+EaQO0b+uOC
	1NFkY0fp96/ghH0aLFgfx8YbxpJ0xVDLdTdS2c3TVRVj1KTLMIGSwguJM+EeLMSa/ppQhUp8rCv06
	IzJvq7ldbDdKN97VUc/0a4+exIf9IQCBZBBCgwEMB1AevIBGLh5InWoLk+zsnxlr3l2inuN8QXcuY
	kW96LeV7jXENJ6BeGo9goN5habOIMPoulf3hfZNTatZHB2HgXoNoDJrcTRwQIoLsOrV1EEHSOc5ph
	M+cet8XQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmGg-0000000ByAz-2WWJ;
	Wed, 02 Dec 2026 15:29:14 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmGf-0000000ByAk-0Jwb
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 15:29:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 96D1943244;
	Wed,  2 Dec 2026 15:29:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05B231F0089B;
	Wed,  2 Dec 2026 15:29:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796225352;
	bh=fuSyskK1+rJ7p3VQcv0Li57DvB0Y/ao1ipOQlUwvsy4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gg2yKBLbPzJBUSPQ2p5yTcu5zvd5k5T4JCxxjh5vR15oRC35g/q5bw2xDUt103oZd
	 whb72Ujm6v+NyaQP64gb29baaoOJWMIrNS856AzpUA1pfLKCmuzDW0zbblUs64h45P
	 PngMmcMxn9nrOVTEg7UymDecjfzdF41dUzPMeP7wF+XV/ykNE/wrFUq2mGJ4DbpWxj
	 IqPmeK8j+JfQxx7ZmnoKNrdNheyZxnIf4kihlup927vvcLZBG3XK6AatWaDF0sn++Z
	 GRvI1/tYrUkpFuwfPjGLFOYNvVPAhrzsc/ZC2WwL+CCjZ3tXPGf0+sL2sm4qbYXzny
	 9iPsLDLL28l2A==
Date: Wed, 2 Dec 2026 09:29:06 -0600
From: Rob Herring <robh@kernel.org>
To: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Cc: krzk+dt@kernel.org, conor+dt@kernel.org, michal.simek@amd.com,
	arnd@arndb.de, gregkh@linuxfoundation.org, Aravind.Thokala@amd.com,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, git@amd.com
Subject: Re: [PATCH 2/2] dt-bindings: xilinx: Remove description for hwicap IP
Message-ID: <20261202152906.GA2712594-robh@kernel.org>
References: <20261201101002.336643-1-radhey.shyam.pandey@amd.com>
 <20261201101002.336643-3-radhey.shyam.pandey@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201101002.336643-3-radhey.shyam.pandey@amd.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 03:40:02PM +0530, Radhey Shyam Pandey wrote:
> The Xilinx hwicap IP relies on Xilinx Platform Studio and the ISE Design
> Suite, both of which were discontinued years ago.
> 
> Driver support for the controller is removed by the preceding patch. Keep
> the bindings in sync by removing the corresponding Xilinx hwicap
> description.
> 
> Signed-off-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
> ---
>  Documentation/devicetree/bindings/xilinx.txt | 18 ------------------
>  1 file changed, 18 deletions(-)
>  delete mode 100644 Documentation/devicetree/bindings/xilinx.txt

The problem here is you have been removing one device at a time from 
this file. So now we have those spread out in different trees and this 
won't apply for any maintainer. It can be fixed up, but then we'll have 
conflicts. The driver can be removed, but send this again when it 
applies to Linus's tree.

Rob

