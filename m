Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32A2C606A323
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 16:29:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=indwLcyn;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=RGgr6Pcm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3wj089gH1NYmhzCxnDyTUgPSJGhM5/g94iaEBn+OzHs=; b=indwLcynhBLsAJjjmRskkmGG1f
	lwisMc8aJLjh7Od5/iiDCpPao3y/54qjhLjrulNQJ94pNv04zUQuMX2nNj0STxh+gyPVl9y25PxSq
	mk7Ys60B6skbtTlepnXjT9plfAZ1Wx45YF/soOv9mqrIU6QKqFZJ0F3a/AgsAUeQYOK5d6DC72w8q
	UmbjWxYhR0bg0hfs2bGIgrXXHfETCw6kDaFNCUf4CUSqgN0U2tdPpvZH4EWrR7421XK9JFs8KXlio
	0SFkRpSzqhSxjSr3cOxpzFJ4TU97pXp3+C6tVpk1dloZ8UoX10vWAdWCBx3j5ZoyREbCbLmw+GbhD
	XElFrQjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXhm4-00000002FA1-2OF4;
	Sun, 29 Nov 2026 16:29:12 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXhm2-00000002F8T-1Fdz
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 16:29:11 +0000
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 566456069;
	Mon, 30 Nov 2026 00:29:05 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: qiang.zhao@nxp.com,
	chleroy@kernel.org,
	leoyang.li@nxp.com,
	linux@rasmusvillemoes.dk,
	timur@kernel.org
Cc: linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] soc: fsl: qe: Disable manual unbind of the interrupt controller
Date: Mon, 30 Nov 2026 00:29:03 +0800
Message-ID: <20261130-7242f82796-u42-0@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa22823832203a1kunme8f6892d4a2c7d
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDQxpCVh0eGhhCTx5DS08fTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=RGgr6PcmyKMOsUjmuoZXwh8JIKLtWQm8gmNHd5jW+8fNK2fiVYuhYBgYZXKXpc8Z8ekqBuefK4ITaxXq/mYZvFc/cUKVePNtxY3G15m2BAXfKXfqeEHfKMaowDQ1WlICfsyvxdNDOeNveyjth1MXKOQFy86AlaeAa3zuNDQkJm8=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=3wj089gH1NYmhzCxnDyTUgPSJGhM5/g94iaEBn+OzHs=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_082910_584731_3B59233B 
X-CRM114-Status: UNSURE (   8.24  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The built-in QUICC Engine interrupt controller leaves its cascaded
handlers and interrupt domain active when manually unbound. Suppress the
sysfs bind and unbind attributes so that they cannot outlive the
controller they dispatch through.

This issue was found by our static analysis tool under development.

Fixes: 4e0e161d3cc4 ("soc: fsl: qe: move calls of qe_ic_init out of arch/powerpc/")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/soc/fsl/qe/qe_ic.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soc/fsl/qe/qe_ic.c b/drivers/soc/fsl/qe/qe_ic.c
index f9fc976a1dd4..71cb44e7d942 100644
--- a/drivers/soc/fsl/qe/qe_ic.c
+++ b/drivers/soc/fsl/qe/qe_ic.c
@@ -466,6 +466,7 @@ static struct platform_driver qe_ic_driver =
 {
 	.driver	= {
 		.name		= "qe-ic",
+		.suppress_bind_attrs = true,
 		.of_match_table	= qe_ic_ids,
 	},
 	.probe	= qe_ic_init,

base-commit: 9592e3c9af2c97cd7220c22ecab97e0875a0f51a
-- 
2.43.0


