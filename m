Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94CC9606A333
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 11:15:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MYCnuyEJ;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=DKHWk2GC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=EKV3Kpf6iULjD5eKvc7PLHqige3kykaCC4zyfOqxrK8=; b=MYCnuyEJ7q4NCoO55GCXJGIxmd
	UhW3S0JtQj5RuRKOedyy6xFi0VHZzvbwIA2bPaC0yU4PVsTUFnt7vK3WlqTGaFuq0jPV3frBNE0J+
	omuWeSY3K2DPt2pazfNyv2aTbzafnWUlL75f3ljDzixUV6pQ3h/iRLiiFrxnk94vXvouzqCsgjgkq
	6t5dSrxCJijonMRg9oDa6sot4kCPkN11JlW2OHetX5n7iUugjpdmQvDbvgohM5+tUoxXm3nO7NXFq
	mBGSYNChRNo1jV7b8kNuEV0/HXICgyht2r6ZjMQ4aajWIohjEoDWtxgAmEy1nQm2UzbGFr8kLDD5r
	9zhDHKbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRFX-000000006xe-3trq;
	Fri, 04 Dec 2026 11:14:47 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRFV-000000006wl-0dne
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 11:14:46 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EBD5914BF;
	Fri,  4 Dec 2026 03:14:35 -0800 (PST)
Received: from e121740.manchester.arm.com (e121740.arm.com [10.33.8.69])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D37DC3F632;
	Fri,  4 Dec 2026 03:14:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796382878; bh=6NPxN7MSh9Qh4AFvcw8Tdv1RH3LX3Sim/lHtPBjFrPE=;
	h=From:To:Cc:Subject:Date:From;
	b=DKHWk2GCzIvGjj+oQP3ZOPAg0p8A5YFhXugRO3L9/xLp09mDMYBZ8jP0THGFZQ+XN
	 v/YGucZmbFA2gpHhQjQ3r96fcXlcMs/8794zbxeiM411yITiA1wvfjDxrU4i5B8XcP
	 sddCIpPeJ3gXHIV5/wPVVy/0xjo6Q3TKmEvs3Lh0=
From: Philip Radford <philip.radford@arm.com>
To: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org
Cc: sudeep.holla@arm.com,
	cristian.marussi@arm.com,
	Philip Radford <philip.radford@arm.com>
Subject: [PATCH v1 0/1] firmware: arm_scmi: Lock powercap state updates
Date: Fri,  4 Dec 2026 11:14:27 +0000
Message-Id: <20261204111428.1004885-1-philip.radford@arm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_031445_254149_DE54E050 
X-CRM114-Status: UNSURE (   6.19  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This patch addresses an SCMI powercap bug reported by Sashiko.

Concurrent sysfs writes could lead to conflicting cached values in a
powercap domain, specifically the enabled and last_pcap values. This patch
adds a mutex lock to avoid this from happening.

Based on v7.4-rc5 and tested on an emulated setup.

Regards,
Phil

Philip Radford (1):
  firmware: arm_scmi: Lock powercap state updates

 drivers/firmware/arm_scmi/powercap.c | 37 +++++++++++++++++++++++++---
 1 file changed, 33 insertions(+), 4 deletions(-)

--
2.34.1


