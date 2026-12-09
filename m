Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 726F0606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 08:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jq35rXNT;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J+iTnDY3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MgwrGiwDZr8Oqz5ahyy309d+SyMOHJhn20COSPTM9Nk=; b=jq35rXNTZydb8QNDVy8t9sygSu
	/Bzbq2diXE47PJD9vT4UFFkbfzgbEckZVsHxyfH+8spky67BW2V5D0kE0wD1MPWsp1DTiwVJW+1q0
	yWESY9qS85N6wQZIgmbAW3p9s5QwQk2UlKvjtqVMvHhSvoC6yctkcTWEPlmJQvr9rWrVj1MSZbwh6
	3hvvDNW3sSLuAfQqqjrl59mvK6MCE9lz6ne4Fu/n7qTXeSVasUU9dnoUBJ01w/xuNJOO4iGR2k414
	xTTDxZotkckz6T1cc64RNRVWsRVwQwNGwk+7T6+hac3wRMJL7LSigXxhZKLNWIsj4VOtJ2pfibv7w
	nW3LJBkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbD5y-0000000BFs2-23iH;
	Wed, 09 Dec 2026 08:32:14 +0000
Received: from mgamail.intel.com ([192.198.163.18])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbD5v-0000000BFrL-3VVu;
	Wed, 09 Dec 2026 08:32:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796805133; x=1828341133;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=MgwrGiwDZr8Oqz5ahyy309d+SyMOHJhn20COSPTM9Nk=;
  b=J+iTnDY3aODwpear0u4oD/DTJld+2nAx6BBQu0T1B3nZ6akiHn352/UN
   qE/6akUpgzlUd+//NtUYgnfjOQ6WxPsogmF6VLfmWSuNRopJ0vSoSBgo2
   egBn/z6Wqpww9kpproa0s1AgXYnyCs0NcYhbtoloUTN44JMQnL4f983UE
   ISbAL5PtQ1FE0h9AT1yxtLn7DiqW7UJOARXddv2CC85lxVv4bhE99JkIS
   X3pQ5dvRVxsbua/XsrOSOGzTGeOgE8anE12FJ1ls1w5hGdwsfzbAUOVzd
   WoyVgBFHkmDFf7cIBCdskHdvI+s6F+McuwF7swV5ztudppboTSjBpS5F1
   w==;
X-CSE-ConnectionGUID: jg8GZu2IT4qgHBITL2d2Og==
X-CSE-MsgGUID: 3PickB1kQJ+kBo8A8VpWPQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5768686"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5768686"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 00:31:00 -0800
X-CSE-ConnectionGUID: fIzHXSQmTSq3ErnajWHe8w==
X-CSE-MsgGUID: gALRXPpuTFKDODcTKws10Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15542673"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa007.fm.intel.com with ESMTP; 09 Dec 2026 00:30:57 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id EB4A999; Wed, 09 Dec 2026 09:30:54 +0100 (CET)
Date: Wed, 9 Dec 2026 09:30:54 +0100
From: "mika.westerberg@linux.intel.com" <mika.westerberg@linux.intel.com>
To: Chunfeng Yun =?utf-8?B?KOS6keaYpeWzsCk=?= <Chunfeng.Yun@mediatek.com>
Cc: "konrad.dybcio@oss.qualcomm.com" <konrad.dybcio@oss.qualcomm.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"westeri@kernel.org" <westeri@kernel.org>,
	"gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	"YehezkelShB@gmail.com" <YehezkelShB@gmail.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"sven@kernel.org" <sven@kernel.org>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"andreas.noever@gmail.com" <andreas.noever@gmail.com>,
	"matthias.bgg@gmail.com" <matthias.bgg@gmail.com>,
	"linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>
Subject: Re: [PATCH v4 04/14] thunderbolt: Encapsulate router device type
 checks in switch.c
Message-ID: <20261209083054.GJ210128@black.igk.intel.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
 <20261205083342.4009278-5-chunfeng.yun@mediatek.com>
 <20261209060341.GA210128@black.igk.intel.com>
 <bd64cbecfe17d1db8440445426681edc36fd9310.camel@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <bd64cbecfe17d1db8440445426681edc36fd9310.camel@mediatek.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_003211_925339_DC633355 
X-CRM114-Status: GOOD (  18.26  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 08:11:52AM +0000, Chunfeng Yun (云春峰) wrote:
> Hi,
> 
> On 三, 2026-12-09 at 07:03 +0100, Mika Westerberg wrote:
> > > 
> > > 
> > > --- a/drivers/thunderbolt/switch.c
> > > +++ b/drivers/thunderbolt/switch.c
> > > @@ -2397,6 +2397,20 @@ const struct device_type tb_switch_type = {
> > >  	.pm = &tb_switch_pm_ops,
> > >  };
> > >  
> > > +/**
> > > + * tb_to_switch() - Return a router pointer from a device
> > > + * @dev: Device to check
> > > + *
> > > + * Return: Pointer to &struct tb_switch if @dev is a router, %NULL
> > > otherwise.
> > > + */
> > > +struct tb_switch *tb_to_switch(const struct device *dev)
> > 
> > This should be without const because we return non-const pointer.
> 
> There is build warning when remove const:
> 
> switch.c: In function 'tb_switch_uevent':
> switch.c:2331:45: warning: passing argument 1 of 'tb_to_switch'
> discards 'const' qualifier from pointer target type [-Wdiscarded-
> qualifiers]
>  2331 |         struct tb_switch *sw = tb_to_switch(dev);
>       |                                             ^~~
> 
> will leave it unchanged.

Or I would prefer to do the change and then in this single place use
container_of_const()?

> 
> Thanks
> > 
> > > +{
> > > +	if (tb_is_switch(dev))
> > > +		return container_of(dev, struct tb_switch, dev);
> > > +
> > 
> > 

