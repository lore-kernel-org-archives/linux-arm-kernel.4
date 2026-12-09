Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 680E1606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 14:58:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SueyBvZ1;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EKmHh//P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KqZWgvbTh1Ok7DYSgpXQakWK1hgXwe9mWkamK3t/TWw=; b=SueyBvZ1+xY9UsGUlSFsMWVJsv
	w0SkKzHRqX7ZLKvnYkrzq/afZEvbu/nKhFCN5A5WiBVPurueKqRXQMsDvbH2A6UAlQTranNO7GQaJ
	vuRDhX+EAHGuasVz9VGDVi+lygwc6pSRsFmWNe7/SGYP2mdxxp8F64BM+DSmWMu98mHXqQzueQ7fy
	2/j5N/U2VioZwdjwPxgnjM8cfIJ3VNjfICYHFTcmyNvkGHb0SL7dYrdFTvPbQO6/EHbbAWtjJSNPB
	S3xhsKrdmBDY+As8uJbZFZOKIrjQC7iDbUCjSeZsZY075G7HsbH9aQnwW/Nu2z7St9tEOqFmjFlhj
	uE5WHfpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJ7N-0000000CMXE-2wFc;
	Wed, 09 Dec 2026 14:58:05 +0000
Received: from [198.175.65.10] (helo=mgamail.intel.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJ7K-0000000CMWm-2Hu7
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 14:58:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796828284; x=1828364284;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=KqZWgvbTh1Ok7DYSgpXQakWK1hgXwe9mWkamK3t/TWw=;
  b=EKmHh//POGaTnWylnxeSGEeFqOavvgOuNxGFm4f9X/Lh+g2D/DO2DQRw
   Y2SbQUQjDXRgm3fJl4x/HigVSp3tolmjw1QYVCScQKk2vt9jvNPwH4dR5
   gnOb4HBLYJz2PCX8TFxqkt9ucyPQxPsEnAg3WRlyFLR7q3mTLpJluBwbG
   p8rExzXcmZKNbZVAUcyOKZhmww+QsQPXC6lZ1hLq+11w5uuQJjtBtyX3H
   9LBHikt8Y10n1aScMCGUfg+p6GqN7tbSIPuCd5gh9VWXUUjCA+2uLkFi4
   Aqb/z1fVuXh+TpbBvRQlCoKe8+BnhcBE28ewpQgezJgOrI8LyUeuV5Fu8
   Q==;
X-CSE-ConnectionGUID: Zfzk4gMyTISpoVQwPhqDGQ==
X-CSE-MsgGUID: LxkgdyYJSfCURml+D8PJmg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5739624"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5739624"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 06:58:02 -0800
X-CSE-ConnectionGUID: TiFDMvPoQTOcoE97NIfqRg==
X-CSE-MsgGUID: IlXKJFwDSuS5rSwNPJG8/w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15690896"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.67])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 06:57:59 -0800
Date: Wed, 9 Dec 2026 16:57:56 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>, Lee Jones <lee@kernel.org>,
	linux-gpio@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>
Subject: Re: [PATCH v2 0/4] gpio: Unify the GPIO controller node check
Message-ID: <axlsdGiciYDpL2JM@ashevche-desk.local>
References: <20261208184412.470788-1-andriy.shevchenko@linux.intel.com>
 <s6a7nuzcqxrlw7qgfogdk5bit45nhuw2naflrmzutw6gzpit63@k4bf4rdks7id>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <s6a7nuzcqxrlw7qgfogdk5bit45nhuw2naflrmzutw6gzpit63@k4bf4rdks7id>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_065802_651875_763CD407 
X-CRM114-Status: GOOD (  15.13  )
X-Spam-Score: -4.2 (----)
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

On Wed, Dec 09, 2026 at 03:26:43PM +0100, Bartosz Golaszewski wrote:
> On Tue, Dec 08, 2026 at 07:35:09PM +0100, Andy Shevchenko wrote:
> > There are handful of drivers perform the same check in different variations
> > over and over with a potential to make subtle mistakes. Unify the check by
> > providing a new helper and convert a few users as an example.
> > 
> 
> Does this series have any dependencies? Sashiko failed to apply it. It
> looks good to me but I'd like the clanker to sign off anyway.

Yes, it was written in the changelog. And seems you applied that dependency
already. Do you know if it's possible to restart Sashiko?

> BTW Linus: is it ok for me to take it through the GPIO tree?

-- 
With Best Regards,
Andy Shevchenko



