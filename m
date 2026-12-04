Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4837A606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 18:38:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RoBtEDI3;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QIQH+j/9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3f3DWu+kBjRhBUeL3DmNVIkXDTU6J9nubbFkrSNugQQ=; b=RoBtEDI3u4KkkP32dX4CIWm2KJ
	T2+lrRJAoGqU+HdUhEgGJVBNjMNcqZLGjYTtv1zBEI7NIVoEDBRYTEC9F2XZLyuuHMbcINb2Ic2s6
	OENSNk+oFk73ekytxAiSX7ldVdMtuB/vFf+3y3cUQLus6RsRbmN6aI+ioG8Ggnsxw/1AuHSIF/fvM
	g35oJyIMihPVqMxbjlOFRyfRTOX9EgVUPMt3CBQgkXWYbI5hodMPj5ji7qejEKgN9qfsesAXKZNiF
	/6R/oCRXLhVhbXotni982OWFGhBK2hrd64hg1a4ItwRROOD+/wqTFSB6eb76KWOdRvOUPjikdZkhk
	nwQVbvqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYAe-00000001Bdl-1zwS;
	Fri, 04 Dec 2026 18:38:12 +0000
Received: from mgamail.intel.com ([192.198.163.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYAV-00000001BZX-3EhV
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 18:38:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796409483; x=1827945483;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=3f3DWu+kBjRhBUeL3DmNVIkXDTU6J9nubbFkrSNugQQ=;
  b=QIQH+j/9fGLK83XP2FDTUmfft6luvnL3ssfNhGRPmlKRcFEgclaWdVyI
   mjNBc5DfJV06xOiUzzM/rKtr4QJSGPY0+zeYILcUB+ouuuw9rAQLYRXSX
   fbemIpE5e7DVpZdJCm1TEzjkeP6R6QkxAzoHYOeKiAmVqoAa+DAnFi/KM
   D3cxhmLM3JzPO/SmkIJoXwTIj+1sRoDnYKquRUxZssQWh06s+vdBiC3EZ
   UWi95cm+z2OReNH8b+KoRC8+G01HVgBMcvRvsQAdNgcLT6QJcBLIHXdIb
   TP7bzPzVc4tgk+ma+UD3BygnjznK4kOCwwY7a619IlpveviMt7IiC2ToK
   A==;
X-CSE-ConnectionGUID: qDrVY3qCQzisH/QVcPYShA==
X-CSE-MsgGUID: h/Yu7/E9RgqOVUg73FOYiQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5304954"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5304954"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:38:03 -0800
X-CSE-ConnectionGUID: 2a6z4CCyQrStTqMfO9HClQ==
X-CSE-MsgGUID: mpMUwJHiR8COd3xrrdryqA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14713385"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:37:59 -0800
Date: Fri, 4 Dec 2026 20:37:56 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Hanjun Guo <guohanjun@huawei.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>, Leo Yan <leo.yan@arm.com>,
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, driver-core@lists.linux.dev
Subject: Re: [PATCH RFC v2 2/9] ACPI: Introduce IRQ methods for static fwnodes
Message-ID: <axMIhPa77FGt1eA-@ashevche-desk.local>
References: <20261130-acpi-static-table-irq-probe-defer-v2-0-7e854fe7aecd@kernel.org>
 <20261130-acpi-static-table-irq-probe-defer-v2-2-7e854fe7aecd@kernel.org>
 <axMB-AftnQYL0-e6@ashevche-desk.local>
 <CAJZ5v0gF8kUmdECNfvQNqr0sy3i=+rvEXr14LQz4eC=n-PLZYg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAJZ5v0gF8kUmdECNfvQNqr0sy3i=+rvEXr14LQz4eC=n-PLZYg@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_103804_344500_38F6B544 
X-CRM114-Status: GOOD (  14.74  )
X-Spam-Score: -4.3 (----)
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
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 07:21:05PM +0100, Rafael J. Wysocki (Intel) wrote:
> On Fri, Dec 4, 2026 at 7:10 PM Andy Shevchenko
> <andriy.shevchenko@linux.intel.com> wrote:
> > On Mon, Nov 30, 2026 at 09:54:34AM +0100, Lorenzo Pieralisi wrote:

...

> > > +struct acpi_static_irq {
> > > +     u32 gsi;
> > > +     u8 trigger;
> > > +     u8 polarity;
> > > +     const char *name;
> > > +};
> >
> > I see a big potential of reusing this data type elsewhere in the kernel. Can we
> > have it somewhere in acpi.h or close enough and name like struct acpi_gsi?
> 
> It is defined in acpi.h AFAICS.

Oh, Friday — time for relaxation :-) Too much of the patches lately to look at.

> I like your suggestion for the name change though.

-- 
With Best Regards,
Andy Shevchenko



