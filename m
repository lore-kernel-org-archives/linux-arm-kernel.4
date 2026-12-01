Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB2C0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 18:28:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ABEYLM6t;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aeIxd8dy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vQAh5rvV+VyWcRwEpgp53VcZSfo8U84EoL9P88UqFB8=; b=ABEYLM6tgvlAV4lIYEGJUMQIRg
	wqlCOUnjvYxahuq4R32rv3A3S3Isk3fdsbyd/4gkwXiqiPWwQIBtZls1NqFSLkdGOZHF9rgpgws//
	hVkAWbTGyMXdz+G3fSRyYEpyiMeRPWVAJTyn8cqteERM1Dw9V66p8tHe0ahlLt/FIObBEarU3gtaS
	Jb4m2L+gZqvR4PJGPG7k45nFBKlRjj4/wCQBnn8Ks2Qh7ScFJW+L9411qN+3LcgztSbRaJ0jvkalb
	7t1JGI7Dp4UxnR6CuM5X03+lhI9h5di8uFNrWxdgUyVG9V3y2qlIwKO5m6d1Z2a2tCOcPQCtiSUw2
	ym8bFpag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSaU-000000094Iz-2SP5;
	Tue, 01 Dec 2026 18:28:22 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSaT-000000094IL-2E0j
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 18:28:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EED3C411EC;
	Tue,  1 Dec 2026 18:28:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 012A31F00893;
	Tue,  1 Dec 2026 18:28:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796149700;
	bh=vQAh5rvV+VyWcRwEpgp53VcZSfo8U84EoL9P88UqFB8=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=aeIxd8dyy97pPTUT1eY9T5EobCGOzXZ58QjeUMT84rRzwnJ0e6MIA6v5mH2Gvb+ZX
	 YTYo+G26nIIdydFPOJ7z3O8H2IK3WY53k4NISg+EFG8zH3EgQU/YnV+8KVyM+lMBhD
	 dg3O+0SP0ApMQSICTBTCmSbqyrEIDQhi/odEwHYWVC/ixNxTARe1FzJj0E+xXduGVQ
	 V4gmjxvnwq2aNNwArG9xjKqzhnZOVkkESQkFoCpDBSa8y9ml+0wJ+naNlpOtJSYKbH
	 vnxzQ8T34F5SIaTxDu/a6TqEvbBDEai63bRoApWlZt6xXXcsxgByzagfpIjyD9yAPC
	 NNzo7wDgghGMA==
From: Thomas Gleixner <tglx@kernel.org>
To: Jelly Jia <Jelly.Jia@cixtech.com>, vkoul@kernel.org,
 Frank.Li@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, robin.murphy@arm.com, sboyd@kernel.org,
 bmasney+clk@redhat.com, jbrunet+clk@baylibre.com
Cc: devicetree@vger.kernel.org, cix-kernel-upstream@cixtech.com,
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, Jelly.Jia@cixtech.com,
 linux-clk@vger.kernel.org, joakim.zhang@cixtech.com, radu@rendec.net
Subject: Re: [PATCH v5 2/6] irqchip: Add the Sky1 AUDSS auxiliary interrupt
 controller
In-Reply-To: <20261120053529.371923-3-Jelly.Jia@cixtech.com>
References: <20261120053529.371923-1-Jelly.Jia@cixtech.com>
 <20261120053529.371923-3-Jelly.Jia@cixtech.com>
Date: Tue, 01 Dec 2026 19:28:17 +0100
Message-ID: <87ecc0q2im.ffs@fw13>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 20 2026 at 13:35, Jelly Jia wrote:
> The AUDSS CRU gates eight DMA channel interrupts onto a shared parent line.
> Implement its irqchip, domain and chained handler in an auxiliary driver
> under drivers/irqchip rather than the clock subsystem.
>
> Reuse the parent CRU regmap and firmware node. Retain level/polled child
> flow, explicit disable masking, mapping disposal and powered teardown. Keep
> clock/reset control in the parent. Coordinate the parent IRQ's quiescing
> with runtime PM and noirq system sleep, keeping sleepable power management
> out of hard IRQ callbacks.

My comments on V4 still apply.

