Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CE42606A320
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 14:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xkqg6I2M;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=exStWpjt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3M6KnHXeKmNn0jcPshbtE06d6QocgODBgSKaKgtzwks=; b=xkqg6I2MjGxLo3
	o5+BZfncC37ZkI4FAHRxw8raGgg2r7gPkYDQBs+p0RAec6r+4HYFE41qmDfeb93K1aqLswzceTvpw
	T5m8VgARQ54chxAGCnK1xOcEWcd9aWbJ9HjTjZAvQhLTA5cxvgkUemoUIjf4vkR08BqgEGmDIN3Ej
	jJgO8UCBpjChNxQQN9zRYrsuBh7w3R80k55Z9gA1C6DGGKIbAFQCb14uH345/kzkYMLW+2rynP5xK
	qW9nQWvjX3Tf/22gcmE9qbFDFB/NHxd2Ulrdt8rPSCpf6Xc9S+dVzoXxTezCneezF637TFR9EhyCA
	10m2eylZu9/0rbnVJADg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjf1-0000000FGZ0-0IDs;
	Thu, 24 Dec 2026 14:19:15 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjel-0000000FGSP-38Ty
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 14:19:01 +0000
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 722463e93;
	Thu, 24 Dec 2026 22:18:55 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: afd@ti.com
Cc: radu@rendec.net,
	tglx@kernel.org,
	nm@ti.com,
	kristo@kernel.org,
	ssantosh@kernel.org,
	hayashi.kunihiko@socionext.com,
	mhiramat@kernel.org,
	maz@kernel.org,
	ioana.ciornei@nxp.com,
	alexander.stein@ew.tq-group.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: Re: [PATCH 2/3] irqchip/ti-sci-intr: Remove the interrupt domain on unbind
Date: Thu, 24 Dec 2026 22:18:54 +0800
Message-ID: <20261224141854.1265683-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <48cd4ebb-ed92-4c67-9c1c-65a38ffe34e4@ti.com>
References: <20261128-f81b700d6c-u38-0@mail.sdu.edu.cn> <20261128-f81b700d6c-u38-2@mail.sdu.edu.cn> <48cd4ebb-ed92-4c67-9c1c-65a38ffe34e4@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2a86b516003a1kunmbd929e5f1d69d3
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCQ0lDVktKQkIfSRlLSklCSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=exStWpjtux6H3yZK50uyAfPWaXcMkz48QS352yLvL441KiSouCvSipdOfTkVuaEVMYlSL53OZl4j9tMtAXvPR4J0nnQU4eU6mv1Slp9Yek2lDmfUOriPp9kimc88MMgSpcHtO4OSWk3TURF8xA+SWZyRFbYO7eteXG1ak6f5oKM=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=3M6KnHXeKmNn0jcPshbtE06d6QocgODBgSKaKgtzwks=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_061900_049262_CBA08BBD 
X-CRM114-Status: UNSURE (   8.05  )
X-CRM114-Notice: Please train this message.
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

Hi Andrew,

On Thu, Dec 03, 2026 at 10:32:09AM -0600, Andrew Davis wrote:
> The domain is setup with `irq_domain_create_hierarchy()`, which is just a wrapper
> around `irq_domain_instantiate()` which already has a devm_ version, maybe we
> could use a devm_ version of the create hierarchy wrapper too.
>
> Although `devm_irq_domain_instantiate()` probably causes the same issue that Radu
> pointed out that it leads to most users not properly iterating through the mappings
> to remove them first.

Right, irq_domain_remove() alone still triggers the non-empty
revmap_tree warning and leaves any active mappings behind.

In v2 I added a .remove() callback in irq-ti-sci-intr that disposes of
tracked virq mappings via irq_dispose_mapping() before calling
irq_domain_remove().

Best regards,
Guangshuo

