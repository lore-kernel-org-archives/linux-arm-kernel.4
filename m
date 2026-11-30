Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01F87606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 20:39:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cbtzzk1W;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LFKHiCr7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vRjiaKAaA4g7FLm0e1y+q35dxdrZDs2rtc6OgFPAvJo=; b=cbtzzk1Wv9zA9A
	qDgSj4moRph6+XXY9/VQPwrMAhhqPp8BSUkwwSEzIVs73hcDVc4rRaWhPAKJjo3sf0vcaT2jNQMpg
	opfX0MsSrlH/TsTJE5Qh39j7oQu5zc2qjLgnTsHmQ/0+/zCVBzgmnbeo5V2ikWEKRsnGy7oza3hc0
	GD7GXQXCEte/z27A/i5EpfBuASg9blw0sPwLdasEJW+wLTw87VA/VHBFK32UgZ4xOKitEhkqBY1Fv
	iPsM0RReGKmB/lY54sl7yO+Vg5jIEpygCLaWwY6qiiO9fsF2/KoSB5Am1R68D0mI4e8w9FVkOR3GY
	6ySGbovYGJcItnhepB3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY7gQ-00000005mEB-0keV;
	Mon, 30 Nov 2026 20:09:06 +0000
Received: from mgamail.intel.com ([198.175.65.12])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY7gM-00000005mCz-3af1
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 20:09:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796069342; x=1827605342;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=vRjiaKAaA4g7FLm0e1y+q35dxdrZDs2rtc6OgFPAvJo=;
  b=LFKHiCr7nItzbBX6dZZWnNOLDQsz4z0Ni+AOiqxb84L93+oDtBaav0ns
   9zDIeV1bm5dfl5mL5GS29xjhMkXJkEr9W8Au07SPgZuaHM6+G6UT3Xyk7
   MVZPtzPlhUGQqjGBQxHzyLepLHoCL9eWrivjDMNEu13aep/SYcXGkhV3B
   kfyL7ajJ1qlInBy9RIGeyjAr9qjUqwvx4OOJV3oMKK0M1oX3KsDhjK5lV
   zkEuum5tOmTNUDPTFHQMaeT2O5BGmwLs7jH5pjH+pud196E7NuxedRcOb
   mE1E6WPeZnTUgHiMJ9gRZQfqHGv+kjy9KvvVbKr+vMqKu5VIZl+YbqTO9
   A==;
X-CSE-ConnectionGUID: MzNDfBWmTwC5Xq38MojfOA==
X-CSE-MsgGUID: B2eSzL2qTP6dbCHI3fOX8g==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4824825"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4824825"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 12:09:02 -0800
X-CSE-ConnectionGUID: Yx2cdsWOTOKfBszYPXsehQ==
X-CSE-MsgGUID: EWAKUUvoRkG0VNs8YVZVjw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13517824"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by fmviesa001.fm.intel.com with ESMTP; 30 Nov 2026 12:09:01 -0800
From: Daniel Byrne <daniel1.byrne@intel.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Daniel Byrne <daniel1.byrne@intel.com>,
	Vinod Koul <vkoul@kernel.org>,
	Dave Jiang <dave.jiang@intel.com>,
	Fenghua Yu <fenghua.yu@intel.com>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Ludovic Desroches <ludovic.desroches@microchip.com>,
	dmaengine@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/3] dmaengine: drop DMA_COMPLETION_NO_ORDER and DMA_OUT_OF_ORDER
Date: Mon, 30 Nov 2026 12:02:46 -0800
Message-ID: <20261130200246.1903375-1-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <atZpLBovBBsSGHPq@SMW015318>
References: <20261019150632.4026424-4-daniel1.byrne@intel.com> <atZpLBovBBsSGHPq@SMW015318>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_120902_943715_D046376A 
X-CRM114-Status: UNSURE (   9.78  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 19 Oct 2026 19:02:04 +0000, Frank Li wrote:
> Thank you for such cleanup. But I have not understood what means. Does
> DMA_OUT_OF_ORDER will never happen now?
>
> Frank

Yes, it can no longer happen. idxd was the only driver that set
DMA_COMPLETION_NO_ORDER and the only one whose device_tx_status()
returned DMA_OUT_OF_ORDER. Patch 2 makes it answer from the
descriptor's own completion record instead, so after that no provider
sets the capability and none returns the status, and the two values
have no user left. v2's message will reiterate this.

Thanks,
Daniel

