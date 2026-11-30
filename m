Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 137FC606A69C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 16:10:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=27Yac1ki;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QXJCXvQr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KcKzVnz70p4P1A5puDuD1ROQz5Utf5Gd4ANiXs0QCXM=; b=27Yac1kipy0HwPcLObrdStnQAc
	Q2mcyOE8kpNRVS4uNUqQqeWZXdr4D5M9/c5VnbSvhPsp2Cij3jQ//Cr8tNddLAcY8fZPsyguO/7WW
	eGmb81/CKy4XRyscl0gQa4IStop1w9ceGcIJ/ZAOySUYvcSDukMVpwH9oPSH6uYfBe0C/nnSwJyUS
	F1ZwAcl19fML0trz2D9llLwS2Chg1CUMJDy/FbhsjsbNM1PVs38mtpwO6/7jRs155oiHPuxos5O5b
	n+GvmNvBDRg546gKN1QTJJmoilEERuuQM/F1r9lrK/tljf7X6KP+BvTlmUCmW20W+uMbzsqIjXs+r
	6rBKIUTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3x9-00000005Dzj-3hsD;
	Mon, 30 Nov 2026 16:10:09 +0000
Received: from mgamail.intel.com ([192.198.163.9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3rr-00000005B49-1Ig9
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 16:04:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796054679; x=1827590679;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=KcKzVnz70p4P1A5puDuD1ROQz5Utf5Gd4ANiXs0QCXM=;
  b=QXJCXvQr7biGzp542W5zfg0J11KH7J0CdDOJg8uvaZ8otv95mzp7yMxz
   znuUijLytn+CDWJoKy46izbb1jAApgnrP530X6VTZjmHUGio35/wHj1/2
   VgVX3j4jzmdeizQ2F08ks7g58Ja4TLTPea2SMF6Z+r847sFkCmnnKnxAK
   tuVI7HktbXpnz2xyCGKoRDFgFMuQGt3A1zOiM0SFCcFmv+6RpM+f/C0yu
   BF5k3ExDM2L50x2bYe94u3ZZ09sDNOR2BeCUroegnj+nT/OyvCq+qkxjN
   lNNg7vhmwGdZioUN/BMu4JibnJHn3lxYH4eOswNahXQyYDPdLdKPHsPqD
   A==;
X-CSE-ConnectionGUID: o5F/vr7LQ/SpQiSwHwM2cA==
X-CSE-MsgGUID: qAF5WzIkQla4R++zKMb0aA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4743277"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4743277"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 08:04:37 -0800
X-CSE-ConnectionGUID: 0Y6/ya1RQZidXXTepRSW2w==
X-CSE-MsgGUID: 0B16iPhOSRuUYWL8TaLnKQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13479248"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.117])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 08:04:34 -0800
Date: Mon, 30 Nov 2026 18:04:32 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: "Nagavarapu, Dileep Kumar" <dnagavar@amd.com>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	Conall O'Griofa <conall.ogriofa@amd.com>, linux-iio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	git@amd.com, Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
Subject: Re: [PATCH v5 14/16] iio: adc: xilinx-xadc: Split driver into core
 and platform files
Message-ID: <aw2ekBzaSYsI7ZZW@ashevche-desk.local>
References: <20261110050201.1850399-1-dileepkumar.nagavarapu@amd.com>
 <20261110050201.1850399-15-dileepkumar.nagavarapu@amd.com>
 <avNGcpcemoeE3J7O@ashevche-desk.local>
 <42949fe9-b336-40e7-8a8e-43f6d24da9bc@amd.com>
 <awVzDqxuwsOjoFCi@ashevche-desk.local>
 <f7273b47-0835-4afb-9e45-ddf729f05b8e@amd.com>
 <awXDzR6tSPHh64SZ@ashevche-desk.local>
 <20261129000410.40db836b@jic23-hlaptop>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129000410.40db836b@jic23-hlaptop>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_080439_509910_5BED0F00 
X-CRM114-Status: GOOD (  17.12  )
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 12:04:10AM +0000, Jonathan Cameron wrote:
> On Tue, 24 Nov 2026 19:05:17 +0200
> Andy Shevchenko <andriy.shevchenko@intel.com> wrote:
> > On Tue, Nov 24, 2026 at 10:23:29PM +0530, Nagavarapu, Dileep Kumar wrote:
> > > On 11/24/2026 4:50 PM, Andy Shevchenko wrote:  
> > > > On Tue, Nov 24, 2026 at 04:33:59PM +0530, Nagavarapu, Dileep Kumar wrote:  
> > > > > On 11/10/2026 9:59 PM, Andy Shevchenko wrote:  

...

> > > > > If I remove the 10% similarity threshold from the command,  
> > > > 
> > > > 10% is way too low threshold!  
> > > 
> > > Is it OK to use `-M -C --histogram` (default thresholds) instead?  
> > 
> > Yes.
> 
> No.  This makes it very difficult to see what is actually moving.
> 
> I found the result to be near unreviewable in patch form. I want to
> see stuff disappear from one file and appear in another and -C destroys that.
> So please don't use -C. 

Hmm... My assumption was that -C with the default threshold in this case won't
show anything as copied.

-- 
With Best Regards,
Andy Shevchenko



