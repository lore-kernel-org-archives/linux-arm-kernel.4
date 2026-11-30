Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20513606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 14:50:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZsUlOA3Z;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=QNEqVntO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=S7pD4bzN/lzUou2+nmKvbZuXRGplkSlhv+nSusLM2Eo=; b=ZsUlOA3ZsPfP5awbMvoqV/ssJv
	Pfvknjnj0FFRKZa8R2uhrZZuR2vQe2+72u/hEbRLGGiMiq2eAX9Aqv4VzWlG7FTCq3GxlwOr/jcUh
	RA7JujmRmyCs/KgouYQjTe3A1CUJGkRRFrXE/gpwvMAnYhL3Jm1lq4fXiuStVTOvQoD/7BlLFcHW1
	1LXrOGX7wLbdANBKIqWTCV32tIqvtqXhKs48WDiZgY/Pym+54Nncy2hDIKXfyE13qo6riCTQKAGI/
	OBsQiI2v8lhMZo7XnVyiVwCOlBf5Sr92fmYEu0CQzdGNdd/iA8PwiYx97yGigllrhvPPOJd6Udsgi
	ywhRsdcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2hj-00000004wzI-1hyu;
	Mon, 30 Nov 2026 14:50:07 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2hT-00000004wtv-2gDJ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 14:49:52 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0CB9D152B;
	Mon, 30 Nov 2026 06:49:43 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id F17783F7D8;
	Mon, 30 Nov 2026 06:49:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796050185; bh=uGwuuY4jaU6ueULDiD8spWlzKm/+SYCfAWaTCDWsH+4=;
	h=From:To:Cc:Subject:Date:From;
	b=QNEqVntOX650VKHYxc9irEuRO/3wxu3rw8C/8eOfFyYBuv+Iqh54prfXoHhN0we/J
	 d6wBw09fFGeBSflCs9GZnR53cQ/Y2RPEdGuqrANsZGwnhutXGguPmCOObKvg28qzvQ
	 2jcE4OE2lL31b3PmjO7U8oohCyXm0TDtEdCphExQ=
From: Cristian Marussi <cristian.marussi@arm.com>
To: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org
Cc: sudeep.holla@kernel.org,
	philip.radford@arm.com,
	lui2012qwq@gmail.com,
	Cristian Marussi <cristian.marussi@arm.com>
Subject: [PATCH v3 0/3] SCMI Power Control fixes
Date: Mon, 30 Nov 2026 14:49:21 +0000
Message-ID: <20261130144924.343166-1-cristian.marussi@arm.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_064951_723959_CDFEE695 
X-CRM114-Status: UNSURE (   9.38  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

A small series with a few fixes for Sashiko-reports.

Patch 1/2 is a fix to a possible deadlock already posted on the list.

Patch 2/2 is a rework aiming at fixing some unbind-time issues flagged
by Sashiko around ABBA deadlocks and missing unregistration of the reboot
notifiers.

Patch 3/3 is really a fix for an old bug that has always been there and
still not reported: no need to register a reboot notifier if we are not
going into shutdown/reboot.

Based on sudeep/for-next/arm_fw/updates that sports the new directory
layout drivers/firmware/arm/scmi/

Thanks,
Cristian

Cristian Marussi (3):
  firmware: arm_scmi: Avoid deadlocks between reboot notifier and
    forceful work
  firmware: arm_scmi: Rework SCMI Power Control driver removal
  firmware: arm_scmi: Ensure no reboot notifier is registered on suspend

 .../firmware/arm/scmi/scmi_power_control.c    | 108 +++++++++++++++---
 1 file changed, 94 insertions(+), 14 deletions(-)

-- 
2.54.0


