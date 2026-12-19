Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 376F9606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 16:02:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L0soYwB5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DfbFyOLv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kJtXp249ZZA82lslunS0oABssh7/r5Ct6+WPBqoYpWU=; b=L0soYwB5C7I2fc
	qP4hkK1dbJ2CamCgtDM7MAo331R/PI525uYYE6r5875Er3u48BcT4YpHEAQU1D7ahUA+yrVyz8WyI
	asRRyXYqsLc6jjkvWwV3FzLInzkA1x90ZOO2R0Krvybflu4JubEUCP4TkaRz9gaxMGwuh8U1ZGZjn
	NR6BOavFgT+rM6dXwt4C8/iOKHCNQXxMx2IPmUxcKHz3FKmc4oJMawJ2yVeve730z/mA/5bBuiaGE
	QewUzJSf7a8EdoPwqO2SlZQ0WP90YrafLOL31bTS53/+bsB1yt5+mLjc2YfqycyH9qkl7GSycH34B
	/7DcjwJ+n2hBB1a4CH1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewse-0000000567N-0i2m;
	Sat, 19 Dec 2026 16:02:02 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewsc-0000000567A-2AD6
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 16:01:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F3CA043A22;
	Sat, 19 Dec 2026 16:01:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BE611F000D9;
	Sat, 19 Dec 2026 16:01:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797696113;
	bh=kJtXp249ZZA82lslunS0oABssh7/r5Ct6+WPBqoYpWU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DfbFyOLvf56sA4luBGh/nMPFzLPqCqQMBKvzgzMIhK0C+sWWktKbvmdfcem7b771V
	 ++6enzhBdRd1Ai5DTWaX4LUfd20kjv1aXJjr3jg7lWaQUNNvT+44yeHWZSvU0089YE
	 0FvMpx1IsbIwaWFFG5BG1/LdnfDXMSFxdCyM5vGYP1mBwFzg4VjU2Qgvtpwnqp2HuY
	 UyiecqCI4JOI9DbJHUZVac+bbtfkxfm+qH6Tv4MVO455MfG5y/S/tu6/FVEoBINpia
	 kQHvRXcnnuxW7LCLtGPUKXIlwqAU6l2gefsW0xhPg+Bn53LvWdvVteCIHAYxV0PTZP
	 QngajeyH5zIcg==
From: Sasha Levin <sashal@kernel.org>
To: Russell King <linux@armlinux.org.uk>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ARM: allocate the signal page at boot
Date: Sat, 19 Dec 2026 11:01:52 -0500
Message-ID: <20261219160152.4152524-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261116180458.3432038-1-sashal@kernel.org>
References: <20261116180458.3432038-1-sashal@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ping?

-- 
Thanks,
Sasha

