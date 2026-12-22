Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF77606A337
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 20:48:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oF/E/UoF;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=q16ZZ19g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=d7mpBOiHxUm4kb9vprXquClWDdZSbOYxuwFgjDXXJIA=; b=oF/E/UoFjWskyj
	vPNaWElXgI2K84RPrYk5x0gVSz5vJQr/M6TnZrNgDat1l4LB6ycjcm8bXQu3LtEC5S44tpf2frfIs
	VOpiyseDpO8wBqUt60if5DNSVIlOsaH7T28jZ0JO6ybL4i6FnfkqjGakranLSeYCZvNy+SOtQyfas
	ug6bAYwgWK/HxWUhw+FTu5uqoVXBZaU7ipKWd+7f/0ZApwJU7/bM4q5BmKnuwi1hX9vy35BbVFyPa
	gbBsuojOxPiNMMdcD7m86CckfOR6GLuq8KVGer3hgkVuiNOjSv1On5z8g2IzhomVxpLv0rgirj8sY
	X+0hW7SidLlfTKzQOEFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6mo-0000000BXJp-3Wzo;
	Tue, 22 Dec 2026 20:48:42 +0000
Received: from pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com ([44.245.243.92])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6ml-0000000BXIf-1lrE
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 20:48:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797972519; x=1829508519;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=d7mpBOiHxUm4kb9vprXquClWDdZSbOYxuwFgjDXXJIA=;
  b=q16ZZ19gGtgHLXCdn+DNJi8Fvd+VKIhPn2Pqgefw09TclNrvrkH9QLwX
   on849PdNslgkjzHtVMAQSXImPPE+VG3C+ZY/oqo80Isnx8bmBQ+xduBfy
   cVBCeuMN0Gnc7o2szrTdZXVakwPXNWklXtzrwJAzDzUtkaYZ5AGGBESxv
   MgII5Us1sN3f42iYb8Xi+TcKXS4zC7nWng/DaEoRiznXQZv7XfVwq6ova
   K6UlL+J6B+eYdEjh62/ISxQj5tG0mJ+I2E5Vto3ycVldO1/yElup8wn53
   EpuLdiQmLStgXAU57H3pMwsnqhNnf0Ms9dXnEXtj/0tdO47XUhoU46EK0
   w==;
X-CSE-ConnectionGUID: MBPiPvHFR+aIzFGWBfQ+lQ==
X-CSE-MsgGUID: /djjgIeNR3m2x7j5QmIylg==
X-IronPort-AV: E=Sophos;i="6.29,121,1794873600"; 
   d="scan'208";a="37239691"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 20:48:36 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:18337]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.11.172:2525] with esmtp (Farcaster)
 id ee10545a-bc09-4a6f-8f3a-b699d91ac654; Tue, 22 Dec 2026 20:48:35 +0000 (UTC)
X-Farcaster-Flow-ID: ee10545a-bc09-4a6f-8f3a-b699d91ac654
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 22 Dec 2026 20:48:35 +0000
Received: from u34cccd802f2d52.amazon.com (10.106.178.20) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 22 Dec 2026 20:48:33 +0000
From: Haris Okanovic <harisokn@amazon.com>
To: Robin Murphy <robin.murphy@arm.com>, Will Deacon <will@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, "Ingo
 Molnar" <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
CC: Haris Okanovic <harisokn@amazon.com>, Alexander Shishkin
	<alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, "Ian
 Rogers" <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, "James
 Clark" <james.clark@linaro.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-perf-users@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v4 0/3] perf: Manage single-CPU PMU affinity in perf core
Date: Tue, 22 Dec 2026 14:48:20 -0600
Message-ID: <20261222204820.602207-1-harisokn@amazon.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209204223.2830795-1-harisokn@amazon.com>
References: <20261209204223.2830795-1-harisokn@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_124839_507124_660AEC36 
X-CRM114-Status: UNSURE (   5.04  )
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Gentle ping on this series.  Any comments or suggestions?

Thanks,

-- 
Haris Okanovic
AWS Graviton

