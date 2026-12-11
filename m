Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B994606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 04:02:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DphZTD/1;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=kKJivBUX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BVksKicf4qYWhHDPzNU/hepQfa6O9FuQQBZ4L2bjs1E=; b=DphZTD/1VvOT+hmIubWHfnz6cS
	KeWyVJFeGNf9btP4DnEsHlhxaxeV8KgoVRw2VGSAS8Lmn/0CHFLh+A+ztFuJF5SfaPF8kVJTD5/Ik
	tTKHYGQ+MkiTF2lCxk/s/ELhlOIaO40gv3KfdqVPpKWqQEJGbNUI+qkdUkzyqzHQp2UfXzfbk/h+4
	tRs54wnQeoC+TX9/0hQASF4pTaqGhWMBVgBFbTylngxSW2KhIfIpPQkOexHAdbIJP105ZUaxuITI1
	twLbHHgCimtVtZI93TXa80Vd9PZodQduOt+eGMp3n/nUgnX0pg6RcJwPQot7YmbSmg9YhZAiisWB2
	b4XAUPaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbrph-0000000HEc3-1Bfk;
	Fri, 11 Dec 2026 04:02:09 +0000
Received: from canpmsgout12.his.huawei.com ([113.46.200.227])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbrpZ-0000000HEZ7-2rpc
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 04:02:03 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=BVksKicf4qYWhHDPzNU/hepQfa6O9FuQQBZ4L2bjs1E=;
	b=kKJivBUXRe6eszqhNsHRMjMpgDu5M3vweF2sce4yrJ7HBSV7Vjg9EwagFHlgiI3e0G1tw+xSG
	U2+f/lFwXbBwtDzy4yuSMqz3DSwHxiBJm2I+gw6WLQEfwIrtUS5t1et9W+RHoBpzlMCklzS/uZ7
	9otLss36LcqiVv/i3wYzBFU=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jlwqD6DRFznTbX;
	Fri, 11 Dec 2026 12:01:12 +0800 (CST)
Received: from dggpemr500015.china.huawei.com (unknown [7.185.36.12])
	by mail.maildlp.com (Postfix) with ESMTPS id BF9A44057C;
	Fri, 11 Dec 2026 12:01:52 +0800 (CST)
Received: from whupemq500014.china.huawei.com (7.152.184.187) by
 dggpemr500015.china.huawei.com (7.185.36.12) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 12:01:52 +0800
Received: from DESKTOP-8RFUVS3.china.huawei.com (10.174.178.219) by
 whupemq500014.china.huawei.com (7.152.184.187) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 12:01:45 +0800
From: Zenghui Yu <yuzenghui@huawei.com>
To: <linux-arm-kernel@lists.infradead.org>, <kvmarm@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>
CC: <maz@kernel.org>, <lpieralisi@kernel.org>, <tglx@kernel.org>,
	<radu@rendec.net>, <sascha.bischoff@arm.com>, <oupton@kernel.org>,
	<fuad.tabba@linux.dev>, <joey.gouly@arm.com>, <seiden@linux.ibm.com>,
	<suzuki.poulose@arm.com>, <wangzhigang17@huawei.com>, Zenghui Yu
	<yuzenghui@huawei.com>
Subject: [PATCH v4 0/2] irqchip/gic-v5: Replace the dead linear IST ID cap with a build-time check
Date: Fri, 11 Dec 2026 12:01:39 +0800
Message-ID: <20261211040141.213-1-yuzenghui@huawei.com>
X-Mailer: git-send-email 2.23.0.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 whupemq500014.china.huawei.com (7.152.184.187)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_200201_908415_A6C8C96C 
X-CRM114-Status: UNSURE (   7.90  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The linear IST size cap in gicv5_irs_init_ist_linear() is dead code: the
table is at most 256KB, well below KMALLOC_MAX_SIZE. Remove the cap and
enforce the maximum possible size at build time instead. Patch #1 moves the
ISTE/IST size helpers to the shared header so the driver can use them.

* From v3 [1]:
  - fix a comment typo
  - make the comment generic
  - (hopefully) this is the final version

[1] https://lore.kernel.org/20261208130904.643-1-yuzenghui@huawei.com

Zenghui Yu (2):
  irqchip/gic-v5: Move the ISTE/IST size helpers to the shared header
  irqchip/gic-v5: Replace the dead linear IST ID cap with a build-time
    check

 arch/arm64/kvm/vgic/vgic-v5-tables.c |  4 ---
 drivers/irqchip/irq-gic-v5-irs.c     | 39 +++++++++++++---------------
 include/linux/irqchip/arm-gic-v5.h   |  5 ++++
 3 files changed, 23 insertions(+), 25 deletions(-)

-- 
2.33.0


