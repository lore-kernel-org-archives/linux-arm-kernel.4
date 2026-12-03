Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4DCA606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 17:41:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IgcTw109;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Du8wS/Hm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rSw5njdm+a9mf2I/zSU8RQJdcpCUz4Zj7+N1cnHFJe8=; b=IgcTw109lIyCdh8vwv0bIv3Dsr
	+qnO9tMs570ylQ3IIKuBdE04c/cEcbrlZI80cONRKDyNs3YHau2TW8GHN3Z2vgajj9qM9/Mw4trZ+
	cxjxqKUhPh+6RZYwX4vkIy/a3AGqs3lCUNBnS2A3Mt6Wbyrqhs4QQ2eRhhKGIvHdiI3Dt4mLfk71U
	CwJxZHNWIm+wkUFU3fS4L6z6aRoQ7AeAtUxFRWh1vefyOOuhoHHl57HnJE6lgJeoPZgwB5ehmA+aZ
	3I5kBjuAFCQbKSq9T1b9WJxuVyhacRKQh1Zzz8mqxhxrpYscWgPBDYBcQHecT9sn/c8a8pXoEWKNb
	qV/W1aKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAo1-0000000FTtZ-2qiQ;
	Thu, 03 Dec 2026 17:41:17 +0000
Received: from mgamail.intel.com ([198.175.65.15])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAnz-0000000FTt7-0UxT
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 17:41:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796319675; x=1827855675;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=rSw5njdm+a9mf2I/zSU8RQJdcpCUz4Zj7+N1cnHFJe8=;
  b=Du8wS/HmAphXGoY3j6Q89NYmPbLBGLBKLQciGXdpnETw6np0kebflhgH
   nygdesV7s1j25oNwVuIupc86Pt5SK53FzLd2lO9bHfZf+0BpQZbWY2JbH
   IFZkKI8ErRa4W28ZiR3DFS1ebM159OQ9x3ccrZdOPjuZcypHK2F2KnHJd
   jq/68UoIjRgzaNbAZqZjWCkMUSJ5b9wb3smWOV94jNHMFND2PpwH2eNvy
   oDGG6dendxjmhVjAU4wJUN8FA04bjaZsswirLqgosjaDFAaDBnzTCi8Ty
   vUmpsw5KGvCHQ6YIUaXyG1dZ5XiA/83dzOud2eRlWU4PqoMOjc4yQ6reZ
   w==;
X-CSE-ConnectionGUID: VwIRRz7CSGSUXFW70VqMzA==
X-CSE-MsgGUID: E/iRIHO0RyK8IKN0NA6YnQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5286530"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5286530"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:41:10 -0800
X-CSE-ConnectionGUID: zxp3Clr3Qu2qEVIbLEAlBw==
X-CSE-MsgGUID: 3YMfnEOPStiew3dGh5cTFw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15629565"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:41:07 -0800
Date: Thu, 3 Dec 2026 19:41:05 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: "Shih-Yuan Lee (FourDollars)" <fourdollars@debian.org>,
	Mark Brown <broonie@kernel.org>, Lukas Wunner <lukas@wunner.de>,
	Daniel Mack <daniel@zonque.org>,
	Haojian Zhuang <haojian.zhuang@gmail.com>,
	Robert Jarzmik <robert.jarzmik@free.fr>, linux-spi@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v17 5/6] spi: pxa2xx-pci: restore LPSS private register
 state across S3 resume
Message-ID: <axGpsdx7JlObLsFd@ashevche-desk.local>
References: <20260930160629.1822-1-fourdollars@debian.org>
 <20260930160629.1822-6-fourdollars@debian.org>
 <20261001041301.GC176164@black.igk.intel.com>
 <CAAT15mPZnOd+kmZv-SuM6QHTqT_s5aDAs8j9Re6PnbuLWtytWg@mail.gmail.com>
 <20261202132821.GY953667@black.igk.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261202132821.GY953667@black.igk.intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_094115_375922_E1F53504 
X-CRM114-Status: GOOD (  11.69  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 02:28:21PM +0100, Mika Westerberg wrote:
> On Wed, Dec 02, 2026 at 07:15:25PM +0800, Shih-Yuan Lee (FourDollars) wrote:
> > On Thu, Oct 1, 2026 at 12:13 PM Mika Westerberg
> > <mika.westerberg@linux.intel.com> wrote:

...

> Okay thanks for sharing. Yeah in this case it would be good if you could
> somehow take advantage of the LPSS code on the MFD side.

Not that one, the drivers/acpi/x86/lpss.c.

-- 
With Best Regards,
Andy Shevchenko



