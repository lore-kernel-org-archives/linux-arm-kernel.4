Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E8CB606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 16:56:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LpzjfexG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HnFHWFZUFnemfZR43L0NjwF+twHozSxVfzU1MzPum8E=; b=LpzjfexGdnqT6T
	zLPo4mOPOZjC/DuJBwY4xrkJk/7IUBe+pOn9CLTP1SJzwD7I8rClL98wukA+y1BKfP2iVNsxCnlPD
	RQ9xp1o0Xw900dWhV4/ZH1tVGQw5fmqHl+TFtsfzCYWwYfd2wikUyofNiUc+eTnGJBiUNoBO6yDtr
	aCNzM+uuXj1tghv7BmOJZk+uQcHRQzXJJWzwp6TtiXw/IDa8XEfvUog/W+9dJunpdo2WRFhZ1oSZe
	hsBaJsiZ6GHxPe/oItinbLh1VWfi0Kh60SXpgEA1bgn3xwaK/a8mjBtVMwvtq7YgHkrytCobYJWXs
	7lsT7kxR+tW391FJmbEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKxg-0000000CllX-24FD;
	Wed, 09 Dec 2026 16:56:12 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKxf-0000000CllI-2v0O
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 16:56:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7483A457B8;
	Wed,  9 Dec 2026 16:56:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B99C41F0092B;
	Wed,  9 Dec 2026 16:56:07 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] PCI: uniphier: Tear down legacy interrupts on host
 removal
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: hayashi.kunihiko@socionext.com, lpieralisi@kernel.org, 
 kwilczynski@kernel.org, mani@kernel.org, bhelgaas@google.com, 
 mhiramat@kernel.org, p.zabel@pengutronix.de, robh@kernel.org, 
 linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261130-7242f82796-u44-0@mail.sdu.edu.cn>
References: <20261130-7242f82796-u44-0@mail.sdu.edu.cn>
Date: Wed, 09 Dec 2026 22:26:03 +0530
Message-Id: <179683536385.82809.1150165211496527075.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=495;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=JE3Fa84WntYkJIB6OLiVN0oFtgeziVq2SxTJ/bmLbO0=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrGYgm8aW0ybMdERT0JwtBWFSyocDLV10yVNNgt
 VUz9VvYgBSJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxmIJgAKCRBVnxHm/pHO
 9cgoB/45byKz+jH/M8xUO8HUbU4mJQLxgYISkvUEPJTEmIts9cU0ZI8W0hgYtxe/Nh4uYCoq4aP
 D/T348uFvCR/N98k9mtFXTCDDjWzEN/80Ijhsx2eGtdOqorqf2DKsb3dlwV5kAebkcTJs97b0I3
 UMQZfiUVB+ARetPxHrXe/gRo+yi3bLHAyQ9MaQTgfF0yx2G6zGiXmk5SLkTo9w2vGn4K3nIWFlw
 NvTSnX+Irhi63CB3+FuhzA83rDv7zEHiYUc0Bt4DuhOACCo04wPd+/E0QObdrfdhBKj4WVYtRw7
 BCrQXfRC27astJpMxb76qVSztun3yWEJWGqROebtNkjWlXkA
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-30 00:30 +0800, Guangshuo Li wrote:
> The host driver leaves its chained handler and INTx domain installed
> when host initialization fails or the driver is removed. Detach the
> handler and release the interrupt mappings in the host deinit callback.
> On removal, stop the root bus before releasing the controller resources.
> 

Sorry, this is not recommended. Please see the NOTE section:
https://docs.kernel.org/PCI/controller/pci-controller-drivers.html#remove

- Mani



