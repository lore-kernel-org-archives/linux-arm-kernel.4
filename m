Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B5BC606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 05:40:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ANy+bynO;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pTt/+Qvj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cwrrPYEIeU9doxL4xJigZadEJCK8MyfU9ACvzMZZHZ8=; b=ANy+bynOpw6DcQxDOcF2Tow8cE
	L3zYcnodWmGnd7j2ZwBwPDiXq8wGRM9hu85Ev0rYxixsCKqI6EKbPmq9ypMqMtpFcvrViRjNzklMz
	iQUA8OPxEJI98X06fddoJ8EvhDfuYtfxV73YICxILiDSLUcG+cpnNkgC0jJXoPdGTYw1cyk650u/p
	5CcBzA1qsB5DLnV/Kse6k8xf+oB7ieD26PiXMOZam7/0/SLdA/bGS/c21fEQEThI8kr28YmcpvCVu
	NwyTZwhgI/ShkhvoR1t0ej2/+MWWKAYdPlsxjWpQsKhAhgsi0QXPay1xUjWGeDi1it1alN+xT38WG
	LmSBmIkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaRSw-00000004fGU-3Qre;
	Mon, 07 Dec 2026 05:40:46 +0000
Received: from m16.mail.163.com ([220.197.31.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaRSs-00000004fFW-0jbE
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 05:40:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=cw
	rrPYEIeU9doxL4xJigZadEJCK8MyfU9ACvzMZZHZ8=; b=pTt/+QvjvFrh49y07i
	pMNUPWPf8mMfO5wEViO1dXzvPIVzkBVO8c54nmxylvalxDdBUm7SFemDtUOCzz6/
	e9twt+SQnmh1a5gflIN0iE+2k3ooRuRAaqPTFZlpGne6csrYteF3z9DC2ALOV7XP
	uMRJLUVyW22aljprQJjGr2sfU=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3n4DIRhZrthygNA--.57008S2;
	Mon, 07 Dec 2026 13:40:26 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: gatien.chevallier@foss.st.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com
Cc: linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH 0/2] bus: stm32: Fix firewall controller registration unwind
Date: Mon,  7 Dec 2026 13:40:21 +0800
Message-Id: <20261207054023.4054360-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3n4DIRhZrthygNA--.57008S2
X-Coremail-Antispam: 1Uf129KBjvdXoW5Kw17Kr47Aw1Dtr4DWw1rWFg_yoWxGwbE93
	yxKFyUCw1qgFykCa9rZFn3X3y8uF4UJ343W3Wjqr18JFyIqF1DGFyUWrW3Ar13ZFs8Gr1I
	qryqyrWfXF17CjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRKSoGDUUUUU==
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7QokkmsWRspkXwAA3b
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_214042_630020_E5AA5B93 
X-CRM114-Status: UNSURE (   5.59  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes stale firewall controller list entries when probe
fails after registration in the STM32 ETZPC and RIFSC drivers.

Patch 1 unregisters the ETZPC controller on probe failure.
Patch 2 unregisters the RIFSC controller on probe failure.

Haoxiang Li (2):
  bus: etzpc: Unregister the firewall controller on probe failure
  bus: rifsc: Unregister the firewall controller on probe failure

 drivers/bus/stm32_etzpc.c |  9 ++++++++-
 drivers/bus/stm32_rifsc.c | 16 +++++++++++++---
 2 files changed, 21 insertions(+), 4 deletions(-)


base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
-- 
2.25.1


