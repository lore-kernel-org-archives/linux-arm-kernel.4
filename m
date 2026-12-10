Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27617606A338
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 08:58:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Yq3HDsyD;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S2ipN8Xm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OtmSDZW8qy4L97s/8IarOVgr3uKehOO5R3EMfeeqx6A=; b=Yq3HDsyDP+WOngSsWAxtmlDEo4
	hupIEO4ZLx0KUZQaW1DxNhdq9N453QgA6zA6dpCOPqE65M7jYW0gyYeoJZPbykwqrv+IROEQ/iTTg
	HFv5aLLTdTCySziVREiYNvOFpGdQKAFLdxodmvLiVL2MXbDPlkbK47Z8ukrovfLtfnn7RUJK3GSa4
	uQIA5XrXP4WTiTmjQ3UEYpblR3VWT1OKbzsVxQdlnx+P8b2LPl/pxHLKuVqLODy0iUm3KtgFrfcMC
	crWiluznECJqWBsbSpWVdwvjp6Ca5k2j+ikUHSWK5NGvbis/DBtuC8GDwVHrV3SIl+u7/kSXdIpQs
	JCZ649pA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZyO-0000000EFb1-3yqt;
	Thu, 10 Dec 2026 08:57:56 +0000
Received: from mgamail.intel.com ([198.175.65.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZyI-0000000EFYt-3T64
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 08:57:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796893071; x=1828429071;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=OtmSDZW8qy4L97s/8IarOVgr3uKehOO5R3EMfeeqx6A=;
  b=S2ipN8Xmq0uv11Qoe3qUaOhc7LQQA7ivFv1Qu0YXoZp3XGsLGEhiEJ5T
   wkkwK89Gdrf+TUgMiWFXRlfJpb3cLX7GgT24rIYn4CyMn/rQGYxWwTE0Z
   qWKvWmHOzqs044DhOu0/hPMwTwysJNsd+BQ5SQsztwrXe6gQOAZcCZhZC
   ol7Rr2XGPpERiZXF9nIPGvD8rmCkx493w5tIOvqhQ5QehZnUR2m3xPRzM
   ISBJsfMT46RAHiafPG/IE+4uV4Jx+8CES85+LckFJ1zbujnMT7E2B/XzN
   b3jFcmEzH702Gd49Fei9IgbiNAUcmvhvasR94XyAdGzXE5KMmqMjUv1a1
   A==;
X-CSE-ConnectionGUID: +j1fjI4ZQECliHUOnkJ7+Q==
X-CSE-MsgGUID: ZF8ZpATkT6mMnal01CpKxQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5788543"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5788543"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 00:57:50 -0800
X-CSE-ConnectionGUID: a/R4jskqQQuyZ9W7Ktjeyg==
X-CSE-MsgGUID: 3psIiVGOShKE63c6wxhRJQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15559783"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 00:57:47 -0800
Date: Thu, 10 Dec 2026 10:57:45 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>, Lee Jones <lee@kernel.org>,
	linux-gpio@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>
Subject: Re: [PATCH v2 0/4] gpio: Unify the GPIO controller node check
Message-ID: <axppidbfBJ6fZN4S@ashevche-desk.local>
References: <20261208184412.470788-1-andriy.shevchenko@linux.intel.com>
 <s6a7nuzcqxrlw7qgfogdk5bit45nhuw2naflrmzutw6gzpit63@k4bf4rdks7id>
 <axlsdGiciYDpL2JM@ashevche-desk.local>
 <3gmbzyws2milstwis7eqjzef6ynbjnielvhmn7a25t6r5do35s@2zk4b7agffig>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3gmbzyws2milstwis7eqjzef6ynbjnielvhmn7a25t6r5do35s@2zk4b7agffig>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_005750_932667_37E118AE 
X-CRM114-Status: GOOD (  19.68  )
X-Spam-Score: -5.0 (-----)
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 04:16:07PM +0100, Bartosz Golaszewski wrote:
> On Wed, Dec 09, 2026 at 04:57:56PM +0200, Andy Shevchenko wrote:
> > On Wed, Dec 09, 2026 at 03:26:43PM +0100, Bartosz Golaszewski wrote:
> > > On Tue, Dec 08, 2026 at 07:35:09PM +0100, Andy Shevchenko wrote:
> > > > There are handful of drivers perform the same check in different variations
> > > > over and over with a potential to make subtle mistakes. Unify the check by
> > > > providing a new helper and convert a few users as an example.
> > > 
> > > Does this series have any dependencies? Sashiko failed to apply it. It
> > > looks good to me but I'd like the clanker to sign off anyway.
> > 
> > Yes, it was written in the changelog. And seems you applied that dependency
> > already. Do you know if it's possible to restart Sashiko?
> >
> 
> Arguably it wasn't written very clearly ("based on"?). I suggest using
> b4 dependencies.
> 
> And no, I didn't know I can restart Sashiko. How do I do it?

It seems no button for that, need to send a new version.


-- 
With Best Regards,
Andy Shevchenko



