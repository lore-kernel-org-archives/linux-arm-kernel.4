Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 073E4606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 02:56:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z9Fe5P/A;
	dkim=pass (1024-bit key) header.d=hj-micro.com header.i=@hj-micro.com header.a=rsa-sha256 header.s=default header.b=fhLa/+5S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=P/fxoRTjAm/fToQWegbRO0EbP9FyGWpI+lJn4jejTNw=; b=Z9Fe5P/AvbG1jI
	1qu8W1IDGtwqnrD9mYnFIh2Pq88kU+oTwuTGUt7bp7Lge9M1dxjWw8IwgUOeLnrW9TyUITgn8YqcD
	cR5gffwwJEjyRrNvhLzNU5nSTcaI83bTmpJ2dkrU136B/vhKzXKV1C+1oWVPzuH+D0+NeRk1vx7kh
	hhBuh8aBr1BxBj70QSDK+FnaDUByfg3nYIGB/ZuzYYZNBKC0j8RSg89VuePQzqYlD4bJe35ULAfkE
	ltsFgmjiRVTnmcFl8OD07Fb85QTuZqtKz//foWaAkeRh7SDqF0Pgq367fHVJVZFpVOZymEEIIZjtS
	yA+dP4nNcPlHXqoWOaXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOu4-00000004TmP-0GNb;
	Mon, 07 Dec 2026 02:56:37 +0000
Received: from mail-m160236535.xmail.ntesmail.com ([160.236.53.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOtv-00000004TjC-2lbh
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 02:56:34 +0000
Received: from 1clarkelill.hj-micro.com (unknown [122.224.241.34])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fed6e4d4;
	Mon, 7 Dec 2026 10:56:15 +0800 (GMT+08:00)
From: Hongnan Li <clarke.li@hj-micro.com>
To: james.morse@arm.com,
	ben.horgan@arm.com,
	andre.przywara@arm.com
Cc: reinette.chatre@intel.com,
	fenghuay@nvidia.com,
	srivathsa.rao@oss.qualcomm.com,
	jonathan.cameron@oss.qualcomm.com,
	gshan@redhat.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] arm_mpam: Share error IRQ actions among MSCs
Date: Mon,  7 Dec 2026 10:56:15 +0800
Message-ID: <20261207025615.1155394-1-clarke.li@hj-micro.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261126020029.686144-1-clarke.li@hj-micro.com>
References: <20261126020029.686144-1-clarke.li@hj-micro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa24e6e37c909d6kunm8456087434fbdc
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSRhDVk0ZHx1KSh8aGBkdSFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUlVSUlPVUlPSlVIT1lXWRYaDxIVHRRZQVlPS0hVSk
	tISkpCTFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=fhLa/+5SIAfgj10ccljUU6ghu0MaQ8MR4J7PV65lDtj5aj8GZEwQwaqQTWbH+HOGLdfZ7890XLOabE0H7Lh05Ygle1QtWowo6VSCnqXoZhZLhnM9v3HzdGmdQSdxWeCc2SuYgW/A4ubVKk/9iR3XvFd16r1CRxaJ5lvWfqmLQZw=; c=relaxed/relaxed; s=default; d=hj-micro.com; v=1;
	bh=P/fxoRTjAm/fToQWegbRO0EbP9FyGWpI+lJn4jejTNw=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_185629_071793_B57A5A70 
X-CRM114-Status: UNSURE (   8.12  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

A gentle ping on this RFC from 26 November, just to make sure it did not
get lost in the current MPAM/resctrl traffic:

  https://lore.kernel.org/linux-arm-kernel/20261126020029.686144-1-clarke.li@hj-micro.com/

The question I would most like an answer to is the one at the end of the
commit message: whether the driver should support platforms where more
than 64 MSCs share a single error interrupt, and if so, whether collapsing
the per-MSC IRQ actions into one action per shared Linux IRQ looks like a
reasonable direction.

If the conclusion is that such platforms are out of scope, that is a
perfectly good answer - we can simply drop the series. Otherwise I am
happy to rebase, split or rework it whichever way you prefer; I will bring
it up to the latest tag before any resend.

Thanks,
Hongnan

