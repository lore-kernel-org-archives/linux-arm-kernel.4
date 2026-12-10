Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9940606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:44:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NkbKuJIC;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=FjqVn3No
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Content-Type:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sNEr2WyB/U17V4cwwoo3ogCzbGKPuyHIJH5iGqs2er4=; b=NkbKuJIC0KaPeT
	l5vAER4cN/kT9lkeb6JiZsQFcKeXCipH4QnVgI2HkaoGkeKOFsMUIJSjb1xmv5IKRWgMy91BBp5ps
	jGiQejwykmJVmOFuy3IrnzJCEs8wOvF0GRhmH0HMcsjh3AUU6pCmFtMH0qUF8K4uZTqRttYHzMmTY
	964xKXzjlalDcXXzhhPWLMG9bkrIpbf+lvNQMb5et4QTHtvsQm1RdL+rOvp1C1RmyqkUEEUiJMs2Q
	XVezXGVfdKbJIOD2yHrINC12+CYpsT9LH+gDJ+bX67kXGjhFVBIO17af+PMIu+dQH3XiOrpgzlVrt
	k3/XJfXhoNS5H/8a/6Qg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdVq-0000000F4e5-3dVP;
	Thu, 10 Dec 2026 12:44:42 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdVn-0000000F4dG-2Zqo
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:44:41 +0000
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70769d6a3;
	Thu, 10 Dec 2026 20:44:34 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: p.zabel@pengutronix.de
Cc: Frank.li@oss.nxp.com,
	mchehab@kernel.org,
	Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] media: coda: Fix potential use-after-free after VDOA removal
Date: Thu, 10 Dec 2026 20:44:33 +0800
Message-ID: <20261210124433.150553-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <508510a91e4b23d5d78f2844edaa0176a0a0d7d2.camel@pengutronix.de>
References: <20261107-0d0c29e10a-media-coda-1@mail.sdu.edu.cn> <av9mwwAmlRoDdU0d@lizhi-Precision-Tower-5810> <AFIAnACwLNbQUd1pcUL4gqo0.3.1795528942002.Hmail.202321181@mail.sdu.edu.cn> <508510a91e4b23d5d78f2844edaa0176a0a0d7d2.camel@pengutronix.de>
Content-Type: text/plain; charset="us-ascii"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25ffbe8fa03a1kunme27d2f8093318
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTh1PVhlIHUNJSUNITx0fQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=FjqVn3NoHkzDg3RCbbVVveYNsTWsVdOu8DpOND3T++J9ixAiSR5glHX5W7jvkPNAH4PhbLEuoPNUPeYSiVga7zPDg7wyTa91BSDxq/ccL/i6rKQV6bf4PATONmAv0ZRLrfwLMdc4c3tAj5B9ZsOAFwlW+vKlQuHWe39SN4s0uyw=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=sNEr2WyB/U17V4cwwoo3ogCzbGKPuyHIJH5iGqs2er4=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_044440_313151_43C83710 
X-CRM114-Status: UNSURE (   4.63  )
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

Hi Philipp,

Thanks for the review. I see your point about the formats exposed
by CODA.

Would you be happy with a device link to unbind CODA first, then
clearing ctx->vdoa under the lock for any contexts still held by
open files? CODA would keep ownership of those contexts until close.
If so, I'll send a v2 without the extra reference count.

Thanks,
Guangshuo

