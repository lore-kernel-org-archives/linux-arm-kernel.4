Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA10B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 14:19:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DSS0pS0e;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=O7l6K14c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lNUnGPN/t6Xm8xvx5xSEX1lu84tbyuK5icQd6F/lK68=; b=DSS0pS0eoWgxlc
	D0XAHQned0BNmfOIeR4OIEs18WFfgSzRWBzdy244sMqz2ZOT/k1QDCEXRoaVwhjPaXQqtYYr4dm4M
	2cW4/EgWfu0NPQMM0Sz21Y15s6GQnucun7yt1J2NbzescSlivxRblwTKMHLqjzNG7qsCsVRtmz1UZ
	4J6jGEBCUqrVdIgGKKEixHp+cCP/62OJYGp5t1HXD8IK8typlKeUTzdTLckKaWCIx28Uh6jZevLur
	uerefJeOXEElid0b4s3gW+fMpQNokX60M8h2/hRvUKdJyHw0RYaGSYwvvGKqmeZm/VZiv44XLNI/Z
	9uY4Et7bsJBFmAWhM+Kw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjf0-0000000FGYc-3TTh;
	Thu, 24 Dec 2026 14:19:14 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjeh-0000000FGRS-1KpC
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 14:18:59 +0000
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 722463e77;
	Thu, 24 Dec 2026 22:18:51 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: radu@rendec.net
Cc: tglx@kernel.org,
	nm@ti.com,
	kristo@kernel.org,
	ssantosh@kernel.org,
	hayashi.kunihiko@socionext.com,
	mhiramat@kernel.org,
	afd@ti.com,
	maz@kernel.org,
	ioana.ciornei@nxp.com,
	alexander.stein@ew.tq-group.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: Re: [PATCH 0/3] irqchip: Remove interrupt domains on driver teardown
Date: Thu, 24 Dec 2026 22:18:51 +0800
Message-ID: <20261224141851.1265657-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <c3d6cdb5b17436413ee894bb109dca5b776c7684.camel@rendec.net>
References: <20261128-f81b700d6c-u38-0@mail.sdu.edu.cn> <c3d6cdb5b17436413ee894bb109dca5b776c7684.camel@rendec.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2a86b445e03a1kunm11782b481d69c8
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHk5NVksYGUJLH01KHUMaS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=O7l6K14czmOXN0dc7ui2iamcIDIIECPTWvtkGZDfB4h+CWADX9hpjWhXRpZrZSF8f0CVQupkNcn1swNNeR/T3FQnhLpcP2P3IV82bo5JjH8CSgeKQ2EgPg9I37e/kLqFTTz2dMH9uo47vbHJt6+tdw+OFXT1/qcWeXbRVmKqjXw=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=lNUnGPN/t6Xm8xvx5xSEX1lu84tbyuK5icQd6F/lK68=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_061855_667158_D9D1D87B 
X-CRM114-Status: GOOD (  13.73  )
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Radu,

On Sat, Nov 28, 2026 at 04:36:52PM -0500, Radu Rendec wrote:
> For irq-ls-extirq.c and irq-uniphier-aidet.c, I think the more
> reasonable fix is to disable unbinding by setting .suppress_bind_attrs
> to true in the driver structure. devm handling still makes sense for
> the reset of the probe function, for rollback on the failure paths; but
> the domain is created last and there's nothing else that can fail after
> that, so there's no need to ever remove it at probe time.
>
> For irq-ti-sci-intr.c, things are different because it's defined as
> tristate in Kconfig, so it can be unloaded. I would do something
> similar to what drivers/irqchip/irq-ts4800.c does in its remove
> function: iterate through the mappings and explicitly remove them,
> before calling irq_domain_remove().

Thanks for the thorough review and explanation.

I have sent a v2 following your suggestions:
- for irq-ls-extirq and irq-uniphier-aidet, set .suppress_bind_attrs =
  true on both built-in platform drivers;
- for irq-ti-sci-intr, since its hierarchical domain is created as a
  tree domain (size = 0) for arbitrary router input numbers rather than
  a fixed linear range, track allocated virqs in an XArray and dispose
  of any remaining mappings via irq_dispose_mapping() in .remove()
  before calling irq_domain_remove().

Best regards,
Guangshuo

