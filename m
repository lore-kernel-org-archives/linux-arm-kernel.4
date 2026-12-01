Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10DD2606A682
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 21:25:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A9j1XFiP;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=UwOQ7Eb1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2SbQse/LdHjJYfAoIVfTABnfeiLRJ5AFAODM+B4l5K4=; b=A9j1XFiP0vkyl2ZuYWDpmfFevk
	hpWMDk4r++lWp/lJ++Lk2PU/i3dQ6/koywiM0MHYa40d3MtpJTGx59kLRCik1zqyUX/LvHuRi9Wuk
	llaMtcjuZxEmo3MLOTWB/kIu7p8t27ou8xG+j1dfNNkF72a7gJLxdKa6q8j8QVIsFds7zkDz7ut5U
	A1w45A3pyJ7NoFVfhm5GoZhpvBBKBbbGCCkhu+WlJTIgvromNH1wGn+ti+IjgTyDB8iblYH9SdJiR
	oXLpBlsQgfalAV7lY3ALB/6PuMuKbMFTtHGQPkDqtgFV06DOOSreeQieQt9hQuOkCSOet2VIp6sLx
	Jj5xNJAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYVLK-00000009TIx-0lGV;
	Tue, 01 Dec 2026 21:24:54 +0000
Received: from pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com ([35.162.73.231])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYVLH-00000009TIV-1wz0
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 21:24:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796160291; x=1827696291;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=2SbQse/LdHjJYfAoIVfTABnfeiLRJ5AFAODM+B4l5K4=;
  b=UwOQ7Eb1chYgrRzE23xA7AQVPum21/Pp40vq4ianY0NSgEuWpj47eplK
   iTiYm42UD59ok/GBqKlNy2fjosvJO2SzzUtL+QOV/8UYmcNDIIrwEctSS
   79QrZEH0I8+1BYfwgqhqZkrbR2A6GrKUPC5sfG8p5sqL8+pdsGoegG8X4
   raLxqlXyuWSVKFACBa9kOrLVRnFyxM/OkZ3JUt4nOHAJx4NZTcnph7AZ9
   ridtQVgzAW1JSAHpUk870zCMFhynhKBIG68BTWB/AtdN76n+QfFV0tQCj
   tOwU5t7mB7x4c6bDtdSG/GUQ1bjlF7otSMtF9mkCO3UdGBTRlHRIhWhxo
   A==;
X-CSE-ConnectionGUID: uk3E31wbRyi4qHqfgJqyPQ==
X-CSE-MsgGUID: nzzr3Q1YRJusOEoYo6lkNw==
X-IronPort-AV: E=Sophos;i="6.27,245,1787011200"; 
   d="scan'208";a="35477503"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 21:24:47 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:7372]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.27.231:2525] with esmtp (Farcaster)
 id b8a66135-9c2e-43b4-b7f6-c0ac9a8a4a55; Tue, 1 Dec 2026 21:24:47 +0000 (UTC)
X-Farcaster-Flow-ID: b8a66135-9c2e-43b4-b7f6-c0ac9a8a4a55
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 1 Dec 2026 21:24:47 +0000
Received: from dev-dsk-patrzhan-2a-52a3f46b.us-west-2.amazon.com
 (172.22.91.11) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Tue, 1 Dec 2026
 21:24:46 +0000
From: Patrick Zhang <patrzhan@amazon.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>, Vincent Mailhol
	<mailhol@kernel.org>, <linux-can@vger.kernel.org>
CC: Pavel Pisa <pisa@cmp.felk.cvut.cz>, Ondrej Ille <ondrej.ille@gmail.com>,
	Harini T <harini.t@amd.com>, Michal Simek <michal.simek@amd.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3 0/2] can: enable NAPI before starting the controller in two drivers
Date: Tue, 1 Dec 2026 21:24:36 +0000
Message-ID: <20261201212436.1669947-1-patrzhan@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261102230339.1260288-1-patrzhan@amazon.com>
References: <20261102230339.1260288-1-patrzhan@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_132451_588765_184AA399 
X-CRM114-Status: UNSURE (   8.07  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -11.9 (-----------)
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
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Marc,

On Mon, 2 Nov 2026 23:03:37 +0000, Patrick Zhang wrote:
> ctucanfd and xilinx_can open the device in the order "start the
> controller and unmask its RX interrupt, then napi_enable()".

Gentle ping on this series. Patch 1 has Acked-by and Tested-by from
Pavel, patch 2 has Reviewed-by from Harini, and the netdev AI review
has no open items on v3. Is there anything else you need from me?

Thanks,
Patrick

